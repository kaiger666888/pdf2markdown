**Document Title** Specification of Manifest

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 713

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

2 of 270

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 270

writing from the publisher.

**Table of Contents**

4 of 270

[1 Introduction](#page-7-0) 8

[2 Big Picture of Manifest Definition](#page-15-0) 16

[3 Application Design](#page-19-0) 20

[3.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.2 Software Component](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.3 Data Type](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.1 Overview](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.2 ApplicationDataType](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.2.1 String Data Type](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [3.3.2.2 Associative Map Data Type](#page-25-0) . . . . . . . . . . . . . . 26 [3.3.2.3 Attributes of SwDataDefProps](#page-30-0) . . . . . . . . . . . . . 31 [3.3.3 ImplementationDataType](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [3.3.3.1 String Data Type](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [3.3.3.2 Vector Data Type](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [3.3.3.3 Associative Map Data Type](#page-42-0) . . . . . . . . . . . . . . 43 [3.3.3.4 Attributes of SwDataDefProps](#page-46-0) . . . . . . . . . . . . . 47 [3.3.4 BaseType](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [3.3.4.1 Bitfield](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.3.4.2 Enumeration](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51

[3.4 Service Interface](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [3.4.1 Overview](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [3.4.2 Compatibility of Service Interfaces](#page-55-0) . . . . . . . . . . . . . . . 56 [3.4.3 Namespace](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [3.4.4 Error Handling](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [3.4.5 Service Interface Data Type Mapping](#page-60-0) . . . . . . . . . . . . . 61 [3.5 Service Interface Mapping](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [3.6 Service Interface Element Mapping](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [3.6.1 Overview](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [3.6.2 Service Interface Event Mapping](#page-71-0) . . . . . . . . . . . . . . . . 72 [3.6.3 Service Interface Field Mapping](#page-73-0) . . . . . . . . . . . . . . . . 74 [3.6.4 Service Interface Method Mapping](#page-75-0) . . . . . . . . . . . . . . . 76 [3.6.5 Service Interface Application Error Mapping](#page-77-0) . . . . . . . . . 78

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[2.1 Design vs. Deployment](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 About Manifest](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.3 Serialization Format](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.4 Scope](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.5 Manifests described in this Document](#page-17-0) . . . . . . . . . . . . . . . . . . 18

[1.1 Modeling Approach](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 The Term Service](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.4 Document Conventions](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.5 Requirements Tracing](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.7 Communication Endpoint for Application](#page-79-0) . . . . . . . . . . . . . . . . . 80 [3.7.1 Overview](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [3.7.2 Port Prototype Props](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [3.7.3 Port Prototype ComSpec](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [3.7.3.1 Queue Length](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [3.7.4 Transport Layer Independent InstanceId](#page-85-0) . . . . . . . . . . . . 86 [3.8 Adaptive AUTOSAR Application](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [3.9 Serialization Properties](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[4 Diagnostic Mapping](#page-100-0) 101

[5 Application Manifest](#page-117-0) 118

[6 Service Instance Manifest](#page-133-0) 134

[7 Machine Manifest](#page-179-0) 180

[A Examples](#page-197-0) 198

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

5 of 270

[A.1 Service Instance Deployment by Service Interface Mapping](#page-197-1) . . . . . . 198 [A.2 Service Instance Deployment by Service Interface Element Mapping](#page-199-0) . 200 [A.3 Definition of Startup Configuration](#page-203-0) . . . . . . . . . . . . . . . . . . . . . 204 [A.4 Service Instance Mapping](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . 207

[7.1 Network connection](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [7.2 Service Discovery Configuration](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . 188 [7.2.1 SOME/IP Service Discovery Configuration](#page-188-0) . . . . . . . . . . 189 [7.3 Hardware Resources](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [7.4 Machine States](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [7.5 Adaptive Autosar Module and Platform Configuration](#page-194-0) . . . . . . . . . . 195 [7.5.1 OS Module configuration](#page-196-0) . . . . . . . . . . . . . . . . . . . . 197

[6.1 Service Interface Deployment](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . 134 [6.1.1 SOME/IP Service Interface Deployment](#page-136-0) . . . . . . . . . . . . 137 [6.1.2 User Defined Service Interface](#page-144-0) . . . . . . . . . . . . . . . . . 145 [6.2 Service Instance Deployment](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . 148 [6.2.1 SOME/IP Service Instance Deployment](#page-152-0) . . . . . . . . . . . . 153 [6.2.1.1 Provided Service Instance](#page-153-0) . . . . . . . . . . . . . . . 154 [6.2.1.2 Required Service Instance](#page-169-0) . . . . . . . . . . . . . . . 170 [6.2.2 User Defined Service Instance Deployment](#page-177-0) . . . . . . . . . . 178

[5.1 Overview](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [5.2 Startup Configuration](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [5.3 SOME/IP Serialization Properties](#page-127-0) . . . . . . . . . . . . . . . . . . . . . 128

[4.1 Overview](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [4.2 Diagnostic Data Mapping](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [4.3 Diagnostic Software Mapping](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . 106 [4.4 Diagnostic Event to Port Mapping](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [4.5 Diagnostic Operation Cycle to Port Mapping](#page-111-0) . . . . . . . . . . . . . . . 112 [4.6 Diagnostic Enable Condition to Port Mapping](#page-113-0) . . . . . . . . . . . . . . 114 [4.7 Diagnostic Storage Condition to Port Mapping](#page-115-0) . . . . . . . . . . . . . . 116

[A.5 Radar and Camera ServiceInterface example](#page-211-0) . . . . . . . . . . . . . . 212

[B.1 Reference to a DataPrototype in a CompositionSwComponentType](#page-218-1) . . 219 [B.2 Modeling of InstanceRefs](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . . 223

[B General Modeling](#page-218-0) 219

[C Mentioned Class Tables](#page-233-0) 234

[D History of Constraints and Specification Items](#page-260-0) 261

[E Splitable Elements in the Scope of this Document](#page-268-0) 269

[F Variation Points in the Scope of this Document](#page-269-0) 270

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

6 of 270

[the Document](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 262 [D.1.1 Created Constraints](#page-261-1) . . . . . . . . . . . . . . . . . . . . . . . 262 [D.1.2 Created Specification Items](#page-263-0) . . . . . . . . . . . . . . . . . . . 264

[D.1 Constraint History of this Document according to the original version of](#page-261-0)

**References**

<span id="page-6-0"></span>[1] Software Component Template

<span id="page-6-1"></span>[2] Layered Software Architecture

<span id="page-6-3"></span>[4] Standardization Template

<span id="page-6-4"></span>[5] Generic Structure Template

<span id="page-6-7"></span>[8] Diagnostic Extract Template

<http://www.iso.org>

<span id="page-6-8"></span>[9] System Template

7 of 270

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-6-6"></span>[7] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

AUTOSAR\_TPS\_DiagnosticExtractTemplate

AUTOSAR\_TPS\_SystemTemplate

<span id="page-6-9"></span>[10] Specification of ECU Resource Template

AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-6-2"></span>[3] Reference Model for Service Oriented Architecture 1.0

<https://www.oasis-open.org/committees/download.php/19679/soa-rm-cs.pdf>

<span id="page-6-5"></span>[6] ISO/IEC 14882:2011, Information technology – Programming languages – C++

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-0"></span>**1 Introduction**

tion [1.2.](#page-8-0)

*platform*.

This document contains the specification of the so-called the *Manifest* on the *AUTOSAR adaptive platform*. A description of the overall modeling approach can be found in section [1.1.](#page-7-1) A reference to the definition of the term *service* is given in sec-

The term *Manifest* is used in this specification in the meaning of a formal specification of configuration content. Please find a more detailed description of the term and the

Please note that the content of the document (despite the name) extends to the description of design elements necessary to develop software for the *AUTOSAR adaptive*

The design-related modeling mainly is focused on the development of application software on the *AUTOSAR adaptive platform* as well as the connection between applica-

Section [5](#page-117-0) represents that counterpart to section [3](#page-19-0) on deployment level, it describes the

Section [6](#page-133-0) provides a detailed description of how service-oriented communication shall

The *AUTOSAR adaptive platform* has been introduced when the *AUTOSAR classic platform* was already a stable and well-established standard in the automotive domain.

And yet, the *AUTOSAR adaptive platform* is no successor of the *AUTOSAR classic platform*. Both platforms complement each other for specific use cases that can be

In this situation, two possible approaches for modeling on the *AUTOSAR adaptive*

to advertise the fact that the two platforms have different purposes.

• The *AUTOSAR adaptive platform* is based on different principles than the *AUTOSAR classic platform*, and hence the modeling approach could also **decouple from the canon of the AUTOSAR classic platform as much as possible**

<span id="page-7-2"></span><sup>1</sup>The description of the design elements may be moved to other model-related documents in the

But for the time being, there is a coexistence of manifest-related and design-related model elements

— AUTOSAR CONFIDENTIAL —

Section [7](#page-179-0) describes the options for configuring a machine by means of a *manifest*.

in section [3](#page-19-0) and section [4.](#page-100-0)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

implications for the *AUTOSAR adaptive platform* in section [2.](#page-15-0)

tion and diagnostics and is described in detail[1](#page-7-2)

content of the so-called *application manifest*.

better implemented by one or the other platform.

be configured on *manifest* level.

<span id="page-7-1"></span>**1.1 Modeling Approach**

*platform* could have been taken:

future.

8 of 270

in this document.

Consequentially, even if specific model elements have clear counterparts in the respective other platform, use a different terminology to not confuse the users of

• Despite the undeniable differences between the two platforms, there is still a significant number of striking similarities that strongly encourage the **usage of existing modeling concepts** from the *AUTOSAR classic platform*, especially from the specification of the AUTOSAR Software-Component Template [\[1\]](#page-6-0), as

Consequentially, the conclusion is to use the identical meta-classes for similar purposes on both platforms. It will then be necessary to extend some of the affected meta-classes platform specific where applicable and add constraints that

Without further ado, the modeling approach for the *AUTOSAR adaptive platform* fol-

This means, for example, that a piece of application software on the *AUTOSAR adaptive platform* shall be represented by an [SwComponentType](#page-92-0). This includes the definition of [CompositionSwComponentType](#page-93-0)s that in turn aggregate [SwComponentPro](#page-251-0)[totype](#page-251-0)s typed by e.g. (in case of the *AUTOSAR adaptive platform*) [AdaptiveAp-](#page-20-0)

This also means that an [AtomicSwComponentType](#page-236-0) used on the *AUTOSAR adaptive platform* shall **not** aggregate [AtomicSwComponentType](#page-236-0).[internalBehavior](#page-236-1)

The reuse of existing model-elements for the definition of the meta-model for the *AUTOSAR adaptive platform* has the side effect that the descriptions of existing model elements may contain references to technical details that only make sense on the

After all, the model elements were created when only the *AUTOSAR classic platform*

These references shall be taken with a grain of salt. It is expected that readers can abstract from those details and extract the aspects of these model elements that create

It is essential to keep in mind that the term *service* is frequently used within this docu-

This usage has its reasons despite the fact that the meaning of the term *service* on the *AUTOSAR adaptive platform* collides with other meanings used within AUTOSAR.

In summary, the following meaning of the term *service* exist in the scope of AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

because the latter is reserved for usage on the *AUTOSAR classic platform*.

relevance for the description of the *AUTOSAR adaptive platform*.

ment in particular and the *AUTOSAR adaptive platform* in general.

clarify the platform-specific usage of the mentioned extensions.

both platforms.

much as possible.

lows the second alternative.

*AUTOSAR classic platform*.

<span id="page-8-0"></span>**1.2 The Term Service**

existed.

9 of 270

[plicationSwComponentType](#page-20-0)s.

• The Term *service* is used in the layered software architecture [\[2\]](#page-6-1) to denote the highest layer of the AUTOSAR software architecture that interacts with the application. In this context, model elements like [ServiceSwComponentType](#page-250-0), [Swc-](#page-108-0)[ServiceDependency](#page-108-0), [ServiceNeeds](#page-250-1), or [PortInterface](#page-245-0).isService have

• The term *service* is used to express that information is related or required in a workshop where a car is **serviced**. In this context, *service-only diagnostic trouble*

• The term *service* is used to describe the handling of **diagnostic services**, e.g. UDS service *ReadDataByIdentifier*, for the communication between a diagnostic

• the term *service* is used in the meaning defined by the **service-oriented architecture** (SOA) [\[3\]](#page-6-2). This meaning has the strongest relation to the usage of the

The following table contains a list of abbreviations used in the scope of this document

been created on the *AUTOSAR classic platform*.

tester and a diagnostic stack on an (AUTOSAR) ECU.

term *service* on the *AUTOSAR adaptive platform*.

along with the spelled-out meaning of each of the abbreviations.

ISO International Standardization Organization

OEM Original Equipment Manufacturer

POSIX Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

API Application Programming Interface

ATP AUTOSAR Template Profile

DTC Diagnostic Trouble Code ECU Electrical Control Unit

*codes* (DTC) are defined.

<span id="page-9-0"></span>**1.3 Abbreviations**

*Abbreviation Meaning*

ID Identifier IO Input/Output

ARXML AUTOSAR XML DM Diagnostic Manager

IP Internet Protocol

NV Non-Volatile

10 of 270

LAN Local Area Network MAC Media Access Control NM Network Management

OS Operating System PDU Protocol Data Unit

RAM Random Access Memory

*Abbreviation Meaning*

ROM Read-Only Memory SD Service Discovery SDG Special Data Group

SWC Software Component

TTL Time to Live

TCP Transport Control Protocol

UDS Unified Diagnostic Services

UML Unified Modeling Language URI Uniform Resource Identifier

XML Extensible Markup Language

UDP User datagram Protocol

VFB Virtual Functional Bus VLAN Virtual Local Area Network

XSD XML Schema Definition

VSA Variable Size Array

<span id="page-10-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

tool.

11 of 270

SOME/IP Scalable service-Oriented MiddlewarE over IP

**Table 1.1: Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-246-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-246-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

*Class* **AUTOSAR**

*Base* ARObject

introductio

n

12 of 270

XML documents.

Documentation

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

Block

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

*Note* Root element of an AUTOSAR description, also the root element in corresponding

adminData [AdminData](#page-234-0) 0..1 aggr This represents the administrative data of an

arPackage [ARPackage](#page-233-1) \* aggr This is the top level package in an AUTOSAR

Autosar file.

Point.shortLabel

and legal notes.

**Table 1.2: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

model.

**Tags:** xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

0..1 aggr This represents an introduction on the Autosar file.

**Tags:** xml.sequenceOffset=20

vh.latestBindingTime=blueprintDerivationTime

It is intended for example to rpresent disclaimers

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[\[TPS\\_MANI\\_01039\]](#page-79-2) [\[TPS\\_MANI\\_01040\]](#page-79-3) [\[TPS\\_MANI\\_01052\]](#page-80-1) [\[TPS\\_MANI\\_01053\]](#page-82-1)

[\[TPS\\_MANI\\_01001\]](#page-51-2) [\[TPS\\_MANI\\_01004\]](#page-56-1) [\[TPS\\_MANI\\_01005\]](#page-56-2) [\[TPS\\_MANI\\_01006\]](#page-56-3) [\[TPS\\_MANI\\_01007\]](#page-55-1) [\[TPS\\_MANI\\_01033\]](#page-53-0) [\[TPS\\_MANI\\_01034\]](#page-54-0) [\[TPS\\_MANI\\_01035\]](#page-55-2)

[\[TPS\\_MANI\\_01037\]](#page-103-1) [\[TPS\\_MANI\\_01038\]](#page-105-1) [\[TPS\\_MANI\\_01048\]](#page-109-1) [\[TPS\\_MANI\\_01049\]](#page-111-1) [\[TPS\\_MANI\\_01050\]](#page-113-1) [\[TPS\\_MANI\\_01051\]](#page-115-1)

[\[TPS\\_MANI\\_01012\]](#page-119-1) [\[TPS\\_MANI\\_01013\]](#page-121-0) [\[TPS\\_MANI\\_01014\]](#page-122-0) [\[TPS\\_MANI\\_01015\]](#page-123-0) [\[TPS\\_MANI\\_01017\]](#page-125-0) [\[TPS\\_MANI\\_01041\]](#page-125-1) [\[TPS\\_MANI\\_01045\]](#page-119-2) [\[TPS\\_MANI\\_01046\]](#page-120-0) [\[TPS\\_MANI\\_01059\]](#page-123-1) [\[TPS\\_MANI\\_01061\]](#page-122-1)

[\[TPS\\_MANI\\_01057\]](#page-80-2)

[\[TPS\\_MANI\\_01055\]](#page-58-1)

[\[TPS\\_MANI\\_01060\]](#page-103-2)

[\[TPS\\_MANI\\_01011\]](#page-117-2)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

Requirements against this document are exclusively stated in the corresponding re-

The following table [1.3](#page-12-1) references the requirements specified in the corresponding requirements document and provides information about individual specification items

<span id="page-12-4"></span>**[RS\_MANI\_00001]** Adaptive AUTOSAR Application [\[TPS\\_MANI\\_01008\]](#page-87-1) [\[TPS\\_MANI\\_01009\]](#page-88-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-12-1"></span>**Requirement Description Satisfied by**

<span id="page-12-5"></span>**[RS\_MANI\_00004]** Support of application design [\[TPS\\_MANI\\_01010\]](#page-89-0)

capabilities of an application

required services in an

and UML tags of the class are also denoted here.

field.

([\[4\]](#page-6-3)).

13 of 270

ventions of the standard.

<span id="page-12-0"></span>**1.5 Requirements Tracing**

quirements document.

that fulfill a given requirement.

<span id="page-12-3"></span>**[RS\_MANI\_00002]** Declaration of provided and

<span id="page-12-2"></span>**[RS\_MANI\_00003]** Specification of service

<span id="page-12-6"></span>**[RS\_MANI\_00005]** Configuration of diagnostic

<span id="page-12-8"></span>**[RS\_MANI\_00007]** Configuration of application

deployment

startup behavior

<span id="page-12-7"></span>**[RS\_MANI\_00006]** Support of application

application

interfaces

Traceability ([\[4\]](#page-6-3)).

[\[TPS\\_MANI\\_03036\]](#page-133-2) [\[TPS\\_MANI\\_03037\]](#page-134-0) [\[TPS\\_MANI\\_03038\]](#page-134-1) [\[TPS\\_MANI\\_03039\]](#page-135-0) [\[TPS\\_MANI\\_03070\]](#page-129-0) [\[TPS\\_MANI\\_03071\]](#page-129-1) [\[TPS\\_MANI\\_03072\]](#page-129-2) [\[TPS\\_MANI\\_03073\]](#page-130-0) [\[TPS\\_MANI\\_03074\]](#page-130-1) [\[TPS\\_MANI\\_03075\]](#page-130-2) [\[TPS\\_MANI\\_03101\]](#page-96-0) [\[TPS\\_MANI\\_03103\]](#page-97-0) [\[TPS\\_MANI\\_03104\]](#page-97-1) [\[TPS\\_MANI\\_03105\]](#page-97-2) [\[TPS\\_MANI\\_03106\]](#page-97-3) [\[TPS\\_MANI\\_03107\]](#page-97-4)

[\[TPS\\_MANI\\_03001\]](#page-149-0) [\[TPS\\_MANI\\_03002\]](#page-154-0) [\[TPS\\_MANI\\_03003\]](#page-154-1) [\[TPS\\_MANI\\_03004\]](#page-157-0) [\[TPS\\_MANI\\_03007\]](#page-160-0) [\[TPS\\_MANI\\_03008\]](#page-160-1) [\[TPS\\_MANI\\_03009\]](#page-160-2) [\[TPS\\_MANI\\_03010\]](#page-161-0) [\[TPS\\_MANI\\_03022\]](#page-171-0) [\[TPS\\_MANI\\_03023\]](#page-172-0) [\[TPS\\_MANI\\_03024\]](#page-172-1) [\[TPS\\_MANI\\_03049\]](#page-172-2)

[\[TPS\\_MANI\\_03000\]](#page-150-0) [\[TPS\\_MANI\\_03100\]](#page-85-1)

[\[TPS\\_MANI\\_03032\]](#page-177-1) [\[TPS\\_MANI\\_03045\]](#page-145-0) [\[TPS\\_MANI\\_03046\]](#page-146-0) [\[TPS\\_MANI\\_03047\]](#page-146-1) [\[TPS\\_MANI\\_03048\]](#page-147-1) [\[TPS\\_MANI\\_03102\]](#page-98-0)

[\[TPS\\_MANI\\_01000\]](#page-15-4) [\[TPS\\_MANI\\_01019\]](#page-17-1)

[\[TPS\\_MANI\\_01016\]](#page-25-1) [\[TPS\\_MANI\\_01018\]](#page-37-1) [\[TPS\\_MANI\\_01027\]](#page-25-2) [\[TPS\\_MANI\\_01028\]](#page-42-1) [\[TPS\\_MANI\\_01029\]](#page-32-1) [\[TPS\\_MANI\\_01030\]](#page-35-0) [\[TPS\\_MANI\\_01042\]](#page-39-0) [\[TPS\\_MANI\\_01043\]](#page-39-1) [\[TPS\\_MANI\\_01044\]](#page-43-0) [\[TPS\\_MANI\\_01047\]](#page-22-1) [\[TPS\\_MANI\\_01062\]](#page-50-1) [\[TPS\\_MANI\\_01063\]](#page-50-2)

[\[TPS\\_MANI\\_01002\]](#page-64-0) [\[TPS\\_MANI\\_01003\]](#page-67-0) [\[TPS\\_MANI\\_01022\]](#page-66-0) [\[TPS\\_MANI\\_01024\]](#page-71-1) [\[TPS\\_MANI\\_01025\]](#page-73-1) [\[TPS\\_MANI\\_01026\]](#page-75-1) [\[TPS\\_MANI\\_01032\]](#page-64-1) [\[TPS\\_MANI\\_01058\]](#page-77-1)

[\[TPS\\_MANI\\_03035\]](#page-179-1) [\[TPS\\_MANI\\_03052\]](#page-184-0)

[\[TPS\\_MANI\\_03035\]](#page-179-1) [\[TPS\\_MANI\\_03065\]](#page-189-1)

[\[TPS\\_MANI\\_03096\]](#page-195-0) [\[TPS\\_MANI\\_03098\]](#page-196-1)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[\[TPS\\_MANI\\_03108\]](#page-97-5)

[\[TPS\\_MANI\\_03061\]](#page-157-1)

[\[TPS\\_MANI\\_01020\]](#page-15-5)

[\[TPS\\_MANI\\_03053\]](#page-185-0)

[\[TPS\\_MANI\\_03064\]](#page-188-1)

<span id="page-13-5"></span>**[RS\_MANI\_00008]** Service interface deployment to a

<span id="page-13-7"></span>**[RS\_MANI\_00009]** Service instance configuration on the network-level

<span id="page-13-3"></span>**[RS\_MANI\_00011]** Instantiation of provided and

<span id="page-13-6"></span>**[RS\_MANI\_00014]** User defined transport layer mechanisms

<span id="page-13-0"></span>**[RS\_MANI\_00015]** Definition of the nature of a manifest

<span id="page-13-1"></span>**[RS\_MANI\_00016]** Usage of data types specifically

platform

<span id="page-13-2"></span>**[RS\_MANI\_00017]** Specification of the mapping of

<span id="page-13-8"></span>**[RS\_MANI\_00018]** Network connections of the machine

<span id="page-13-12"></span>**[RS\_MANI\_00019]** Service discovery message

<span id="page-13-9"></span>**[RS\_MANI\_00020]** Hardware resources of the machine

14 of 270

Service Interfaces

exchange configuration

<span id="page-13-11"></span>**[RS\_MANI\_00022]** Adaptive Platform configuration [\[TPS\\_MANI\\_03035\]](#page-179-1)

<span id="page-13-10"></span>**[RS\_MANI\_00021]** Description of machine states [\[TPS\\_MANI\\_03035\]](#page-179-1) [\[TPS\\_MANI\\_03066\]](#page-192-1)

<span id="page-13-4"></span>**[RS\_MANI\_00023]** Adaptive Module configuration [\[TPS\\_MANI\\_03035\]](#page-179-1) [\[TPS\\_MANI\\_03056\]](#page-90-0)

— AUTOSAR CONFIDENTIAL —

application

required services in an

on the AUTOSAR adaptive

transport layer mechanism

[\[TPS\\_MANI\\_03002\]](#page-154-0) [\[TPS\\_MANI\\_03003\]](#page-154-1) [\[TPS\\_MANI\\_03004\]](#page-157-0) [\[TPS\\_MANI\\_03007\]](#page-160-0) [\[TPS\\_MANI\\_03008\]](#page-160-1) [\[TPS\\_MANI\\_03009\]](#page-160-2) [\[TPS\\_MANI\\_03010\]](#page-161-0) [\[TPS\\_MANI\\_03011\]](#page-164-0) [\[TPS\\_MANI\\_03012\]](#page-164-1) [\[TPS\\_MANI\\_03013\]](#page-165-0) [\[TPS\\_MANI\\_03014\]](#page-165-1) [\[TPS\\_MANI\\_03015\]](#page-165-2) [\[TPS\\_MANI\\_03016\]](#page-166-0) [\[TPS\\_MANI\\_03017\]](#page-167-0) [\[TPS\\_MANI\\_03018\]](#page-168-0) [\[TPS\\_MANI\\_03019\]](#page-168-1) [\[TPS\\_MANI\\_03020\]](#page-169-1) [\[TPS\\_MANI\\_03021\]](#page-170-0) [\[TPS\\_MANI\\_03022\]](#page-171-0) [\[TPS\\_MANI\\_03023\]](#page-172-0) [\[TPS\\_MANI\\_03024\]](#page-172-1) [\[TPS\\_MANI\\_03025\]](#page-173-0) [\[TPS\\_MANI\\_03026\]](#page-174-0) [\[TPS\\_MANI\\_03027\]](#page-175-0) [\[TPS\\_MANI\\_03028\]](#page-175-1) [\[TPS\\_MANI\\_03029\]](#page-176-0) [\[TPS\\_MANI\\_03030\]](#page-177-2) [\[TPS\\_MANI\\_03031\]](#page-177-3) [\[TPS\\_MANI\\_03040\]](#page-137-0) [\[TPS\\_MANI\\_03041\]](#page-137-1) [\[TPS\\_MANI\\_03042\]](#page-138-0) [\[TPS\\_MANI\\_03043\]](#page-139-0) [\[TPS\\_MANI\\_03044\]](#page-140-0) [\[TPS\\_MANI\\_03049\]](#page-172-2) [\[TPS\\_MANI\\_03050\]](#page-139-1) [\[TPS\\_MANI\\_03051\]](#page-141-0) [\[TPS\\_MANI\\_03057\]](#page-143-0) [\[TPS\\_MANI\\_03059\]](#page-169-2) [\[TPS\\_MANI\\_03061\]](#page-157-1) [\[TPS\\_MANI\\_03067\]](#page-140-1) [\[TPS\\_MANI\\_03068\]](#page-141-1) [\[TPS\\_MANI\\_03069\]](#page-141-2) [\[TPS\\_MANI\\_03070\]](#page-129-0) [\[TPS\\_MANI\\_03071\]](#page-129-1) [\[TPS\\_MANI\\_03072\]](#page-129-2) [\[TPS\\_MANI\\_03073\]](#page-130-0) [\[TPS\\_MANI\\_03074\]](#page-130-1) [\[TPS\\_MANI\\_03075\]](#page-130-2)

[\[TPS\\_MANI\\_03101\]](#page-96-0) [\[TPS\\_MANI\\_03102\]](#page-98-0) [\[TPS\\_MANI\\_03103\]](#page-97-0) [\[TPS\\_MANI\\_03104\]](#page-97-1) [\[TPS\\_MANI\\_03105\]](#page-97-2) [\[TPS\\_MANI\\_03106\]](#page-97-3) [\[TPS\\_MANI\\_03107\]](#page-97-4) [\[TPS\\_MANI\\_03108\]](#page-97-5)

<span id="page-14-1"></span>**[RS\_MANI\_00024]** SOME/IP transport layer

mechanisms

<span id="page-14-0"></span>**[RS\_MANI\_00025]** Definition and configuration of serialization

15 of 270

**Table 1.3: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-15-0"></span>**2 Big Picture of Manifest Definition**

Despite the name, this document contains the description of model elements that are clearly bound to a *design* workflow **and** model elements that have a strong relation to

Model elements discussed in this document are either related to *design* or *deployment*,

Model elements that are related to *deployment* will be used in models that are uploaded to a target platform, see [\[TPS\\_MANI\\_01000\]](#page-15-4). These model elements are mainly described in sections of this document where the term "Manifest" is part of the section

In the absence of a more precise definition, model elements related to *design* can be

The structure of the document maps to the division between *design* and *deployment* such that the *design* aspect is mostly described in sections [3](#page-19-0) and [4.](#page-100-0) Chapters [5,](#page-117-0) [6](#page-133-0) ,

This chapter shall clarify the definition of the term [Manifest](#page-15-6) in the context of the

**[TPS\_MANI\_01000] Definition of the term [Manifest](#page-15-6)** d A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an *AUTOSAR adaptive platform* product and which is uploaded to the *AUTOSAR adaptive platform* product, potentially in combination with other artifacts (like binary files) that

It is important to stress the fact that the usage of a [Manifest](#page-15-6) is indeed strictly limited to the *AUTOSAR adaptive platform* and that there is no use case to port the concept

One aspect that the definition of a [Manifest](#page-15-6) has in common with other AUTOSAR

**[TPS\_MANI\_01020] Serialization format of the [Manifest](#page-15-6) in AUTOSAR** d The stan-

— AUTOSAR CONFIDENTIAL —

<span id="page-15-6"></span>Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

dardized serialization format of [Manifest](#page-15-6) content in AUTOSAR is ARXML.

contain executable code to which the [Manifest](#page-15-6) applies. c*[\(RS\\_MANI\\_00015\)](#page-13-0)*

<span id="page-15-1"></span>**2.1 Design vs. Deployment**

there is no overlap between the two groups.

identified by not being related to *deployment*.

and [7](#page-179-0) focus on *deployment*-related content.

the *deployment* aspect.

<span id="page-15-2"></span>**2.2 About Manifest**

<span id="page-15-4"></span>*AUTOSAR adaptive platform*.

to the *AUTOSAR classic platform*.

<span id="page-15-3"></span>**2.3 Serialization Format**

16 of 270

<span id="page-15-5"></span>model content is the standardized serialization format.

title.

«binary» Application1Executable

Consequently, [Manifest](#page-15-6) model content can be validated against the AUTOSAR XML

An important consequence of [\[TPS\\_MANI\\_01020\]](#page-15-5) is that there is no limitation to just

Content may be distributed among several physical files according to the rules given in

«manifest» Application1Service.arxml

**Figure 2.1: Example usage of several manifest files within one software delivery**

<span id="page-16-1"></span>**[TPS\_MANI\_01021] Serialization format of [Manifest](#page-15-6) content on a machine** d The serialization format used to actually upload a manifest on a machine may be freely

However, the content and semantics of the original ARXML [Manifest](#page-15-6) needs to be

It can be expected that in many cases the best option for the upload of the [Mani](#page-15-6)[fest](#page-15-6) will still be ARXML because a custom format obviously has to support the full

Please note that the meta-model foresees the existence of references from manifest-

These references are created for the sake of clarity but it is not mandatory that the

In terms of the AUTOSAR modeling approach, this translates to a decoration of these references with the stereotype atpUriDef. More information can be found in [\[5\]](#page-6-4).

If the referenced meta-classes contain information that is relevant for the manifest level then this information is replicated on the manifest level (such that the manifest-level

As mentioned before, the usage of a [Manifest](#page-15-6) is limited to the *AUTOSAR adaptive platform*. This does not mean, however, that all ARXML produced in a develop-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

model does not have to rely on the availability of design-level information).

the specification of the AUTOSAR Generic Structure Template [\[5\]](#page-6-4).

Schema. c*[\(RS\\_MANI\\_00015\)](#page-13-0)*

Application1

chosen by a platform supplier.

complexity of the [Manifest](#page-15-6) meta-model.

related meta-classes to design-related meta-classes.

content of the reference actually needs to be resolvable.

**fully preserved**. c*()*

<span id="page-16-0"></span>**2.4 Scope**

17 of 270

one "manifest file" a.k.a. "the manifest".

«manifest» Application1Startup.arxml

ment project that targets the *AUTOSAR adaptive platform* is automatically considered

In fact, the *AUTOSAR adaptive platform* is usually not exclusively used in a vehicle

A typical vehicle will most likely be also equipped with a number of ECUs developed on the *AUTOSAR classic platform* and the system design for the entire vehicle will therefore have to cover both ECUs built on top of the *AUTOSAR classic platform* and

**[TPS\_MANI\_01019] [Manifest](#page-15-6) content may apply to different aspects of the** *AUTOSAR adaptive platform* d [Manifest](#page-15-6) content can apply to different aspects of the model. At the moment, [Manifest](#page-15-6) content can roughly be divided into three focus

• Application-related [Manifest](#page-15-6) content describes all aspects of the deployment of an application, including - but not limited to - the startup configuration and the

• Machine-related [Manifest](#page-15-6) content describes the deployment of just a machine, i.e. without any application (including platform modules, see [\[TPS\\_MANI\\_01009\]](#page-88-0))

• Service instance-related [Manifest](#page-15-6) describes how service-oriented communication is bound to endpoints in the application and (in some cases) platform soft-

In principle, the term [Manifest](#page-15-6) could be defined such that there is conceptually just

This does not seem appropriate because it became apparent that manifest-related model-elements exist that are relevant in entirely different phases of a typical develop-

This aspect is taken as the main motivation to subdivide the definition of the term

**Application Manifest** This kind of [Manifest](#page-15-6) is used to specify the deploymentrelated information of applications running on the *AUTOSAR adaptive platform*.

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

to support the integration of the executable code onto the machine.

Please find more information regarding this topic in section [5.](#page-117-0)

A [Application Manifest](#page-17-2) is bundled with the actual executable code in order

one "manifest" and every deployment aspect would be handled in this context.

<span id="page-17-1"></span>those created on top of the *AUTOSAR adaptive platform*.

configuration of service-oriented communication

<span id="page-17-0"></span>**2.5 Manifests described in this Document**

running on the machine.

<span id="page-17-2"></span>[Manifest](#page-15-6) in three different partitions:

a [Manifest](#page-15-6).

project.

areas:

ware.

ment project.

18 of 270

c*[\(RS\\_MANI\\_00015\)](#page-13-0)*

<span id="page-18-0"></span>**Service Instance Manifest** This kind of [Manifest](#page-15-6) is used to specify how service-

that implements the respective usage of service-oriented communication.

<span id="page-18-1"></span>**Machine Manifest** This kind of [Manifest](#page-15-6) is supposed to describe deployment-

The temporal division between the definition (and usage) of different kinds of [Mani](#page-15-6)[fest](#page-15-6) leads to the conclusion that in most cases different physical files will be used to

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Please find more information regarding this topic in section [6.](#page-133-0)

Please find more information regarding this topic in section [7.](#page-179-0)

However, as with all kinds of ARXML content, this is not a binding rule.

stance of the *AUTOSAR adaptive platform*.

store the content of the three kinds of [Manifest](#page-15-6).

lying transport protocols.

*adaptive platform*.

19 of 270

oriented communication is configured in terms of the requirements of the under-

A [Service Instance Manifest](#page-18-0) is bundled with the actual executable code

related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an *AUTOSAR*

A [Machine Manifest](#page-18-1) is bundled with the software taken to establish an in-

<span id="page-19-0"></span>**3 Application Design**

cation software on the *AUTOSAR adaptive platform*.

*adaptive platform* (section [3.3\)](#page-21-0)

This chapter describes all design-related modeling that applies to the creation of appli-

This also extends to extensions of existing modeling used on the *AUTOSAR classic*

• Definition of a dedicated subclass of [SwComponentType](#page-92-0) for the *AUTOSAR*

• Definition of data types specifically for the *AUTOSAR adaptive platform* (sec-

• Service interface as the pivotal element for service-oriented communication (sec-

• Service interface mapping as a mediator between internal and external commu-

• Aspects of the service-oriented communication from the inside of a software-

• Adaptive AUTOSAR application as a starting point for the transition towards the

In principle, it would be possible to directly take over the definition of e.g. [Applica-](#page-235-0)

However, this would complicate the formulation of constraints regarding the existence of model elements (for example: data types, as explained in section [3.3\)](#page-21-0) that are ex-

Therefore, the [AdaptiveApplicationSwComponentType](#page-20-0) is defined as a represen-

The Existence of the [AdaptiveApplicationSwComponentType](#page-20-0) allows for a convenient way (see [\[constr\\_1492\]](#page-90-1)) to lock out most kinds of software-component defined for the *AUTOSAR classic platform* from the usage on the *AUTOSAR adaptive platform*.

The clarification of the opposite direction (i.e. an erroneous use of an [AdaptiveAp-](#page-20-0)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[tionSwComponentType](#page-235-0) for the usage on the *AUTOSAR adaptive platform*.

tation of software-components on the *AUTOSAR adaptive platform*.

*platform*, e.g. the introduction of new values of the attribute [category](#page-243-0).

In particular, this section of the document focuses on the following aspects:

<span id="page-19-1"></span>**3.1 Overview**

tion [3.3\)](#page-21-0)

tion [3.4\)](#page-51-0)

20 of 270

nication (section [3.5\)](#page-63-0)

component (section [3.7\)](#page-79-0)

deployment (section [3.8\)](#page-87-0)

<span id="page-19-2"></span>**3.2 Software Component**

clusive to the *AUTOSAR adaptive platform*.

[plicationSwComponentType](#page-20-0)) is less obvious.

In other words, it may be possible to use a [AdaptiveApplicationSwComponent-](#page-20-0)[Type](#page-20-0) within a [System](#page-257-0) as some sort of overall design model for software on both the

This aspect, however, is not clarified so far nor is a restriction in place that prohibits [AdaptiveApplicationSwComponentType](#page-20-0) to appear in the context of a [System](#page-257-0).

*Note* This meta-class represents the ability to support the formal modeling of application

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

**Tags:** atp.Status=draft; atp.recommendedPackage=AdaptiveApplicationSw

**Table 3.1: AdaptiveApplicationSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::AdaptiveInternal

AtomicSwComponentType used on the AUTOSAR adaptive platform.

**Table 3.2: AdaptiveSwcInternalBehavior**

— AUTOSAR CONFIDENTIAL —

Please note that the model of internal behavior in this case, in stark contrast to the

\* aggr This represents the collection of

AdaptiveInternalBehavior.

**Tags:** atp.Status=draft

SwcServiceDependencys owned by

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* This meta-class represents the ability to define an internal behavior of an

situation of the AUTOSAR classic platform, is very minimal.

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

0..1 aggr This aggregation represents the internal behavior

the AUTOSAR adaptive platform.

<span id="page-20-1"></span>**Tags:** atp.Status=draft

<span id="page-20-0"></span>of the AdaptiveApplicationSwComponentType for

software on the AUTOSAR adaptive platform. Consequently, it shall only be used on

*AUTOSAR classic platform* **and** the *AUTOSAR adaptive platform*.

Later versions of this specification may fix the missing regulation.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

*Class* **AdaptiveApplicationSwComponentType**

the AUTOSAR adaptive platform.

[Referrable,](#page-248-0) [SwComponentType](#page-92-0) *Attribute Type Mul. Kind Note*

ComponentTypes

[AdaptiveSwcInt](#page-20-1) [ernalBehavior](#page-20-1)

*Class* **AdaptiveSwcInternalBehavior**

**Tags:** atp.Status=draft

[SwcServiceDep](#page-108-0)

[endency](#page-108-0)

*Attribute Type Mul. Kind Note*

Behavior

*Base* ARObject

<span id="page-20-2"></span>serviceDep endency

21 of 270

internalBe havior

The specification of data types on the *AUTOSAR adaptive platform* follows the same pattern as the counterpart on the *AUTOSAR classic platform*: data types are defined

In the context of this document, the focus is on the discussion of [Application-](#page-22-2)

In general, most of the concepts regarding the definition of data types can be taken

However, some aspects are specific to the *AUTOSAR adaptive platform* and are consequently discussed in the scope of this document rather than the specification of the

One of the aspects that could be taken over from the *AUTOSAR classic platform* is the

Although the utility of initial values is certainly limited on the *AUTOSAR adaptive platform*, there is an opportunity to utilize the definition of initial values in the context of the

The full range of the modeling of [ApplicationDataType](#page-22-2)s that is supported on the *AUTOSAR classic platform* can directly be used on the *AUTOSAR adaptive platform*

In addition to the [ApplicationDataType](#page-22-2)s supported on the *AUTOSAR classic platform*, there are further [ApplicationDataType](#page-22-2)s that - while in principle also available on the *AUTOSAR classic platform* - are primarily used on and designed for the

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

on different levels of abstraction that complement each other.

over from the existing specifications on the *AUTOSAR classic platform*.

[DataType](#page-22-2)s and [ImplementationDataType](#page-33-0)s.

AUTOSAR Software Component Template [\[1\]](#page-6-0).

so-called [Field](#page-54-1)s (see [\[TPS\\_MANI\\_01034\]](#page-54-0)).

definition of initial values.

<span id="page-21-2"></span>**3.3.2 ApplicationDataType**

*AUTOSAR adaptive platform*.

as well.

22 of 270

<span id="page-21-0"></span>**3.3 Data Type**

<span id="page-21-1"></span>**3.3.1 Overview**

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-22-0"></span>**3.3.2.1 String Data Type**

*binding*.

23 of 270

PackageableElement, [Referrable](#page-248-0)

[mentationDataType](#page-33-0)s on the *AUTOSAR adaptive platform*.

[mentationDataType](#page-33-0) please refer to section [3.3.3.1.](#page-34-0)

*AUTOSAR adaptive platform* is concerned.

[gory](#page-243-0) [STRING](#page-35-1) are summarized in Figure [3.1.](#page-23-0)

shall be ignored. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-22-2"></span>it should be used whenever something "physical" is at stake.

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

[AutosarDataType,](#page-237-0) CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 3.3: ApplicationDataType**

While the handling of data types that represent textual strings is very similar with respect the definition of [ApplicationDataType](#page-22-2)s on the *AUTOSAR classic platform* and the *AUTOSAR adaptive platform*, special regulations apply on the level of [Imple-](#page-33-0)

For more information about the modeling of string data types on the level of [Imple-](#page-33-0)

For the sake of consistency, this chapter summarizes the modeling of [Application-](#page-22-2)[DataType](#page-22-2)s for the modeling of data types that represent textual strings as far as the

The meta-classes used to define an [ApplicationPrimitiveDataType](#page-24-0) of [cate-](#page-243-0)

Please note that thanks to the usage of programming languages with richer data types than plain C, the implementation of an [ApplicationPrimitiveDataType](#page-24-0) of [cat](#page-243-0)[egory](#page-243-0) [STRING](#page-35-1) on the *AUTOSAR adaptive platform* is predefined for a given *language*

<span id="page-22-1"></span>**[TPS\_MANI\_01047] Existence of [SwRecordLayout](#page-257-1) for an [ApplicationPrimi](#page-24-0)[tiveDataType](#page-24-0) of [category](#page-243-0) [STRING](#page-35-1)** d For the usage of an [ApplicationPrimi](#page-24-0)[tiveDataType](#page-24-0) of [category](#page-243-0) [STRING](#page-35-1) on the *AUTOSAR adaptive platform*, the existence of [ApplicationPrimitiveDataType](#page-24-0).[swDataDefProps](#page-237-1).[swRecordLayout](#page-255-0)

Please note that [\[TPS\\_MANI\\_01047\]](#page-22-1) intentionally does not forbid the existence of [SwRecordLayout](#page-257-1) because the same [ApplicationPrimitiveDataType](#page-24-0) of [cat-](#page-243-0)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

SwTextProps + arraySizeSemantics :ArraySizeSemanticsEnum

+swTextProps 0..1

SwBaseType

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+baseType 0..1

AtpBlueprint AtpBlueprintable BaseType

«atpVariation» SwDataDefProps

+ additionalNativeTypeQualifier :NativeDeclarationString [0..1] + displayFormat :DisplayFormatString [0..1]

+ swAlignment :AlignmentType [0..1]

:SwCalibrationAccessEnum [0..1] + swImplPolicy :SwImplPolicyEnum [0..1] + swIntendedResolution :Numerical [0..1] + swInterpolationMethod :Identifier [0..1] + swIsVirtual :Boolean [0..1]

+ swValueBlockSize :Numerical [0..1]

+ stepSize :Float [0..1]

+ swCalibrationAccess

«atpVariation»

+ swFillCharacter :Integer [0..1]

«atpVariation» + swMaxTextSize :Integer

<span id="page-23-0"></span>**Figure 3.1: Specification of textual strings**

— AUTOSAR CONFIDENTIAL —

[egory](#page-243-0) [STRING](#page-35-1) could rightfully be used **on both** the *AUTOSAR adaptive platform* and

0..1

+swDataDefProps

the *AUTOSAR classic platform*.

ApplicationPrimitiveDataType

SwRecordLayout

ValueSpecification + shortLabel :Identifier [0..1]

ApplicationValueSpecification + category :Identifier

24 of 270

ApplicationDataType

AutosarDataType

AtpBlueprint AtpBlueprintable

ARElement

+swRecordLayout

+invalidValue 0..1

0..1

ARElement AtpType

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties

calibration parameters.

ArraySizeSema nticsEnum

*Attribute Type Mul. Kind Note*

*Class* **SwTextProps**

*Base* ARObject

arraySizeS emantics

swFillChar acter

25 of 270

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-24-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base* [ARElement,](#page-233-2) ARObject, [ApplicationDataType,](#page-22-2) AtpBlueprint, AtpBlueprintable, Atp

<span id="page-24-1"></span>**Table 3.4: ApplicationPrimitiveDataType**

*Note* This meta-class expresses particular properties applicable to strings in variables or

baseType [SwBaseType](#page-48-1) 0..1 ref This is the base type of one character in the string.

— AUTOSAR CONFIDENTIAL —

Classifier, AtpType, [AutosarDataType,](#page-237-0) CollectableElement, [Identifiable,](#page-242-0) Multilanguage

1 attr This attribute controls the semantics of the

ImplementationDataType.

Support of SAE J1939.

ApplicationDataType.

arraySizeSemantics.

**Tags:** xml.sequenceOffset=40

Integer 0..1 attr Filler character for text parameter to pad up to the

**Tags:** xml.sequenceOffset=30

maximum length swMaxTextSize.

arraysize for the array representing the string in an

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for

In particular this baseType denotes the intended encoding of the characters in the string on level of

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as filler character.

The usage of the fill character depends on the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* A primitive data type defines a set of allowed values.

Referrable, PackageableElement, [Referrable](#page-248-0)

Note the size in bytes depends on the encoding in

**Tags:** vh.latestBindingTime=preCompileTime

*Attribute Type Mul. Kind Note*

<span id="page-25-0"></span>**3.3.2.2 Associative Map Data Type**

*AUTOSAR classic platform*. c*()*

for attribute. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

[DataType](#page-27-0).

[DataType](#page-27-0)[1](#page-25-4)

be applicable

26 of 270

.

Integer 1 attr Specifies the maximum text size in characters.

**Table 3.5: SwTextProps**

<span id="page-25-2"></span>**[TPS\_MANI\_01027] Semantics of [ApplicationAssocMapDataType](#page-27-0)** d An [Ap](#page-27-0)[plicationAssocMapDataType](#page-27-0) represents an associative data structure, i.e. a data structure where so-called *key*s (formalized as [ApplicationAssocMap-](#page-27-0)[DataType](#page-27-0).[key](#page-27-1) that are in turn typed by an [ApplicationDataType](#page-22-2)) are associated with *value*s (formalized as [ApplicationAssocMapDataType](#page-27-0).[value](#page-27-2) that are also in

<span id="page-25-3"></span>**[constr\_3349] Usage of [ApplicationAssocMapDataType](#page-27-0) is limited** d The usage of an [ApplicationAssocMapDataType](#page-27-0) is limited to the context of [AdaptiveAp](#page-20-0)[plicationSwComponentType](#page-20-0)s and [CompositionSwComponentType](#page-93-0)s defined in the context of an [Executable](#page-89-1), i.e. such a data type shall not be used on the

[\[constr\\_3349\]](#page-25-3) is a formal approach to express that an [ImplementationDataType](#page-33-0) of

**[TPS\_MANI\_01016] Category of [ApplicationAssocMapDataType](#page-27-0)** d The value [ApplicationAssocMapDataType](#page-27-0).[category](#page-243-0) shall be set to ASSOCIATIVE\_MAP

Figure [3.2](#page-26-0) depicts an example of the structure of an [ApplicationAssocMap-](#page-27-0)

As can be deduced from looking at Figure [3.2,](#page-26-0) the concept of an [Application-](#page-22-2)[DataType](#page-22-2) of [category](#page-243-0) MAP shall not be confused with an [ApplicationAssocMap-](#page-27-0)

<span id="page-25-4"></span><sup>1</sup>On the other hand, both concepts of a "map" are justified in their respective "community" and choosing to name one of these very different in order so reduce overall potential confusion would probably not

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-25-1"></span>[category](#page-243-0) [VECTOR](#page-37-2) shall only be used on the *AUTOSAR adaptive platform*.

turn typed by an [ApplicationDataType](#page-22-2)). c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

the corresponding baseType.

**Stereotypes:** atpVariation

xml.sequenceOffset=20

swMaxTex tSize

ApplicationAssocMapDataType

Key<sup>1</sup> Value<sup>1</sup>

Key<sup>2</sup> Value<sup>2</sup>

Key<sup>3</sup> Value<sup>3</sup>

Key<sup>4</sup> Value<sup>4</sup>

......

......

*form*

the overall data structure.

to the client programmer).

identical content.

defined.

27 of 270

<span id="page-26-0"></span>Key<sup>n</sup> Value<sup>n</sup>

**Figure 3.2: Example [ApplicationAssocMapDataType](#page-27-0) on the** *AUTOSAR adaptive plat-*

There are a number of technical implications on the usage of an associative data structure at run-time, e.g. that the content of each *key* shall be unique within the context of

On the other hand, it is totally no problem if content on the value-side contain duplicates, e.g. two unique [key](#page-27-1)s are associated with [value](#page-27-2)s that have a completely

However, these aspects have no implication on the formal model of the [Applica-](#page-27-0)

The modeling of the [ApplicationAssocMapDataType](#page-27-0) is somewhat minimalistic and motivated mainly be the fact that data types for both key and value need to be

There is no assumption how the structure of an implementation of an associative map may look like. For example, in C++ (which is currently the only supported language binding on the *AUTOSAR adaptive platform*) the straightforward way to use an associative map is to utilize the container std::map (where the implementation is opaque

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[tionAssocMapDataType](#page-27-0) and are therefore not considered in this document.

ApplicationCompositeElementDataPrototype

DataPrototype

ApplicationAssocMapDataType

ApplicationAssocMapElement

+value 1 +key 1

AtpBlueprint AtpBlueprintable ApplicationDataType

*Class* **ApplicationAssocMapDataType**

*Attribute Type Mul. Kind Note*

<span id="page-27-1"></span>key [ApplicationAsso](#page-28-0)

<span id="page-27-2"></span>value [ApplicationAsso](#page-28-0)

28 of 270

[cMapElement](#page-28-0)

[cMapElement](#page-28-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

+type 1

{redefines atpType}

ApplicationCompositeDataType

«isOfType»

0..1

+swDataDefProps

<span id="page-27-0"></span>+ dynamicArraySizeProfile :String [0..1]

ApplicationRecordDataType ApplicationArrayDataType

*Note* An application data type which is a map and consists of a key and a value

**Figure 3.3: Formal model of [ApplicationAssocMapDataType](#page-27-0)**

**Tags:** atp.Status=draft; atp.recommendedPackage=ApplicationDataTypes *Base* [ARElement,](#page-233-2) ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-22-2) Atp

**Table 3.6: ApplicationAssocMapDataType**

— AUTOSAR CONFIDENTIAL —

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-237-0) Collectable Element, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

> 1 aggr Key element of the map that is used to uniquely identify the value of the map.

1 aggr Value element of the map that stores the content

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

associated to a key.

«atpVariation» SwDataDefProps

ARElement AtpType

AutosarDataType

ApplicationPrimitiveDataType

*Class* **ApplicationAssocMapElement**

<span id="page-28-0"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

**<APPLICATION-ASSOC-MAP-DATA-TYPE>**

**<SHORT-NAME>**MyKey**</SHORT-NAME>**

**<SHORT-NAME>**MyValue**</SHORT-NAME>**

**</APPLICATION-ASSOC-MAP-DATA-TYPE>**

**<APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**keyType**</SHORT-NAME>**

**<APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**valueType**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE>**

<span id="page-28-2"></span>by means of [\[constr\\_1488\]](#page-28-2).

29 of 270

**<SHORT-NAME>**MyAssociativeMap**</SHORT-NAME>**

[DataType](#page-27-0).

<span id="page-28-1"></span>ing [3.4.](#page-45-0)

**<KEY>**

**</KEY> <VALUE>**

**</VALUE>**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

*Note* Describes the properties of the elements of an application map data type.

*Base* ARObject, ApplicationCompositeElementDataPrototype, AtpFeature, AtpPrototype, [DataPrototype,](#page-238-0) [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

**Table 3.7: ApplicationAssocMapElement**

Listing [3.1](#page-28-1) provides a sketch of the modeling of an example [ApplicationAssocMap-](#page-27-0)

The corresponding definition of [ImplementationDataType](#page-33-0)s can be found in List-

**Listing 3.1: Example for the definition of an [ApplicationAssocMapDataType](#page-27-0)**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**keyType**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**valueType**</TYPE-TREF>**

The initialization of an [ApplicationAssocMapDataType](#page-27-0), however, needs to be clarified because it would (using a combination of [RecordValueSpecification](#page-248-1) and [ArrayValueSpecification](#page-235-1)) in general be technically possible to define a number

In order to keep this element of uncertainty out of the AUTOSAR standard, the initialization of a [DataPrototype](#page-238-0) typed by [ApplicationAssocMapDataType](#page-27-0) is clarified

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

of differently structured [ValueSpecification](#page-260-1)s that are semantically identical.

Figure [3.8](#page-44-0) contains the corresponding graphical representation of the model.

**[constr\_1488] Initialization of a [DataPrototype](#page-238-0) typed by an [ApplicationAs](#page-27-0)[socMapDataType](#page-27-0)** d A [DataPrototype](#page-238-0) typed by an [ApplicationAssocMap-](#page-27-0)[DataType](#page-27-0) shall only be initialized by an [ApplicationAssocMapValueSpecifi-](#page-30-1)

As already mentioned, there is a semantic requirement that the *key* elements of an *associative map* need to the unique in the context of one *associative map* container.

Obviously, the model has no influence on what happens at run-time. On the other hand, there is an implication onto the initialization of an [ApplicationAssocMapDataType](#page-27-0),

<span id="page-29-0"></span>**[constr\_1489] Uniqueness of [ApplicationAssocMapValueSpecifica](#page-30-1)[tion](#page-30-1).[mapElementTuple](#page-30-2).[key](#page-30-3)** d The value of all [mapElementTuple](#page-30-2).[key](#page-30-3) elements in the context of a given [ApplicationAssocMapValueSpecification](#page-30-1) shall be

ConstantSpecification

ARElement

ValueSpecification

+valueSpec 1

ApplicationAssocMapElementValueSpecification

**Figure 3.4: Formal model of the initialization of an [ApplicationAssocMapDataType](#page-27-0)**

— AUTOSAR CONFIDENTIAL —

CompositeValueSpecification

ApplicationAssocMapValueSpecification

+mapElementTuple 0..\* {ordered}

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ shortLabel :Identifier [0..1]

+key 1 +value 1

[cation](#page-30-1). c*()*

see [\[constr\\_1489\]](#page-29-0).

unique. c*()*

\* aggr This aggregation represents the initial values for

ApplicationAssocMapValueSpecification.

1 aggr This aggregation represents the initialization of the

1 aggr This aggregation represents the initialization of the

AssociativeElementValueSpecification.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AssociativeElementValueSpecification.

<span id="page-30-1"></span>the elements of the

**Table 3.8: ApplicationAssocMapValueSpecification**

*Note* This meta-class represents the ability to define the initialization of the elements of an

key part of an

value part of an

**Table 3.9: ApplicationAssocMapElementValueSpecification**

<span id="page-30-5"></span>**[constr\_1478] [SwDataDefProps](#page-252-0) applicable to [ApplicationDataType](#page-22-2)s exclusive to the** *AUTOSAR adaptive platform* d A complete list of the [SwDataDefProps](#page-252-0) and other attributes and their multiplicities which are allowed for a given [category](#page-243-0) is

A consequence of [\[constr\\_1478\]](#page-30-5) is that the Table [3.10](#page-31-0) shows only the values of [cat](#page-243-0)[egory](#page-243-0) that are limited to the *AUTOSAR adaptive platform*. For all other values of [category](#page-243-0) that are also supported on the *AUTOSAR classic platform* please refer to a similar table contained in the specification of the Software Component Template [\[1\]](#page-6-0).

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

<span id="page-30-4"></span>**Tags:** atp.Status=draft

*Class* **ApplicationAssocMapValueSpecification**

ApplicationAssocMapDataType.

**Tags:** atp.Status=draft

[ApplicationAsso](#page-30-4) [cMapElementV](#page-30-4) [alueSpecificatio](#page-30-4)

[n](#page-30-4)

*Base* ARObject

<span id="page-30-3"></span>key [ValueSpecificati](#page-260-1) [on](#page-260-1)

value [ValueSpecificati](#page-260-1) [on](#page-260-1)

shown in table [3.10.](#page-31-0) c*()*

31 of 270

<span id="page-30-2"></span>mapElem entTuple (ordered)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

*Base* ARObject, CompositeValueSpecification, [ValueSpecification](#page-260-1)

*Class* **ApplicationAssocMapElementValueSpecification** *Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

ApplicationAssocMapDataType.

**Tags:** atp.Status=draft

<span id="page-30-0"></span>**3.3.2.3 Attributes of SwDataDefProps**

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to define the initialization of an

> **Attribute Existence per Category**

> > **[ASSOCIATIVE](#page-43-1)\_MAP**

**Elem.**

**[ApplicationAssocMapDataType](#page-27-0)**

**[ApplicationAssocMapElement](#page-28-0)**

<span id="page-31-0"></span>**Attributes of SwDataDefProps Root**

**[annotation](#page-252-2)** x x \*

**[displayFormat](#page-253-2)** x x 0..1

**[key](#page-27-1): [ApplicationAssocMapElement](#page-28-0)** x 1 **[value](#page-27-2): [ApplicationAssocMapElement](#page-28-0)** x 1

**Table 3.10: Allowed Attributes vs. [category](#page-243-0) for [ApplicationDataType](#page-22-2)s**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**[additionalNativeTypeQualifier](#page-252-1)**

**[implementationDataType](#page-253-3)**

**[swBitRepresentation](#page-254-1) [swCalibrationAccess](#page-254-2) [swCalprmAxisSet](#page-254-3) [swComparisonVariable](#page-254-4) [swDataDependency](#page-254-5) [swHostVariable](#page-254-6) [swImplPolicy](#page-254-7)**

**[swIntendedResolution](#page-255-1) [swInterpolationMethod](#page-255-2)**

**[swPointerTargetProps](#page-255-4) [swRecordLayout](#page-255-0) [swRefreshTiming](#page-255-5) [swTextProps](#page-256-0) [swValueBlockSize](#page-256-1)**

**[valueAxisDataType](#page-256-3)**

**Other Attributes below the Root Element**

**[swIsVirtual](#page-255-3)**

**[unit](#page-256-2)**

32 of 270

**[baseType](#page-252-3) [compuMethod](#page-253-0) [dataConstr](#page-253-1)**

**[invalidValue](#page-253-4) [stepSize](#page-253-5) [swAddrMethod](#page-253-6) [swAlignment](#page-254-0)**

<span id="page-32-0"></span>**3.3.3 ImplementationDataType**

[tionDataType](#page-33-0).[category](#page-243-0) are not supported:

scope of a single process or even machine.

so-called *container data-types*.

c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

*classic platform*.

c*()*

arrays.

C++ vector.

33 of 270

• DATA\_REFERENCE

• FUNCTION\_REFERENCE

<span id="page-32-1"></span>**[TPS\_MANI\_01029] Usage of [ImplementationDataType](#page-33-0)** d A subset of the modeling of [ImplementationDataType](#page-33-0)s that is supported on the *AUTOSAR classic plat-*

In addition to the supported values of [category](#page-243-0) on the *AUTOSAR classic platform*, it is possible to use further values that are exclusive to the *AUTOSAR adaptive platform*.

<span id="page-32-2"></span>**[constr\_1479] No support for certain values of [ImplementationDataType](#page-33-0).[cat](#page-243-0)[egory](#page-243-0)** d On the *AUTOSAR adaptive platform*, the following values of [Implementa-](#page-33-0)

For explanation of the existence of [\[constr\\_1479\]](#page-32-2), the utilization of formalized data types on the *AUTOSAR adaptive platform* (currently) extends entirely to communication, there is no description of internal values as it is done extensively on the *AUTOSAR*

The usage of pointers (which is what the mentioned two values of [category](#page-243-0) represent) is not safe for the purpose of communication that extends potentially beyond the

It should be noted that the modeling of variable-size arrays on the *AUTOSAR classic platform* has an intrinsic complexity because the programming language C that is used on the *AUTOSAR classic platform* does not provide a **native** support for variable-size

The *AUTOSAR adaptive platform*, on the other hand, supports the implementation of software using the programming language C++ [\[6\]](#page-6-5). This language comes with built-in

These container data-types are used to type **objects** (as opposed to a plain piece of data, as used in C), and this fact can be taken to significantly simplify the modeling of existing semantics that is more complex on the *AUTOSAR classic platform*, e.g. the already mentioned variable-size array can be much easier modeled with an underlying

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*form* can directly be used on the *AUTOSAR adaptive platform* as well.

*Class* **ImplementationDataType**

<span id="page-33-2"></span>dynamicAr raySizePro

<span id="page-33-1"></span>subElemen t (ordered)

symbolPro

typeEmitte

ps

r

34 of 270

file

<span id="page-33-0"></span>correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

[Implementation](#page-34-1) [DataTypeEleme](#page-34-1)

[nt](#page-34-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

[AutosarDataType,](#page-237-0) CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

String 0..1 attr Specifies the profile which the array will follow in

data type.

[SymbolProps](#page-57-0) 0..1 aggr This represents the SymbolProps for the

**Table 3.11: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

NameToken 0..1 attr This attribute is used to control which part of the

type definitions.

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

\* aggr Specifies an element of an array, struct, or union

*Class* **ImplementationDataTypeElement**

swDataDefProps.

a local declaration:

size

ArraySizeHandli

ArraySizeSema nticsEnum

[Implementation](#page-34-1) [DataTypeEleme](#page-34-1)

[SwDataDefProp](#page-252-0)

ngEnum

[nt](#page-34-1)

[s](#page-252-0)

<span id="page-34-0"></span>**3.3.3.1 String Data Type**

arraySizeH andling

<span id="page-34-2"></span>arraySizeS emantics

subElemen t (ordered)

swDataDef Props

35 of 270

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

<span id="page-34-1"></span>used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-34-3"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0)

MultilanguageReferrable, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

defines the size of an array and declares that this ImplementationDataTypeElement represents the

**Tags:** vh.latestBindingTime=preCompileTime

nested declaration (i.e. without using "typedefs").

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

type of each single array element.

0..1 attr The way how the size of the array is handled in case of a variable size array.

0..1 attr This attribute controls the meaning of the value of

\* aggr Element of an array, struct, or union in case of a

**Stereotypes:** atpVariation

the array size.

0..1 aggr The properties of this

**Table 3.12: ImplementationDataTypeElement**

The new programming language options for implementing software on the *AUTOSAR [a](#page-33-0)daptive platform* open new ways to define a string data type on the level of [Imple-](#page-33-0)

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataTypeElementt.

[mentationDataType](#page-33-0) that are less complex than the necessary steps that have to be

For more details about how strings could be used on the *AUTOSAR classic platform*, please refer to the specification of the AUTOSAR Software Component Template [\[1\]](#page-6-0).

In addition to what is supported on the *AUTOSAR classic platform*, the *AUTOSAR adaptive platform* offers a new value of attribute [category](#page-243-0) of [Implementation-](#page-33-0)

<span id="page-35-1"></span>**[TPS\_MANI\_01030] [ImplementationDataType](#page-33-0) of [category](#page-243-0) STRING** d An [Im](#page-33-0)[plementationDataType](#page-33-0) of [category](#page-243-0) STRING represents a container data type for

AUTOSAR demands that the C++ binding of an [ImplementationDataType](#page-33-0) of [cat](#page-243-0)[egory](#page-243-0) STRING is always implemented by a std::string. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

It is still possible to define an encoding for a string data type according to [\[TPS\\_MANI\\_01030\]](#page-35-0) implemented by a std::string, for any encodings other than

**[constr\_1475] [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) is limited** d The usage of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) is limited to the context of [AdaptiveApplicationSwComponentType](#page-20-0)s and [CompositionSwCompo-](#page-93-0)

[\[constr\\_1475\]](#page-35-2) is a formal approach to express that an [ImplementationDataType](#page-33-0) of

The example depicted in Figure [3.5](#page-36-0) contains the definition of both an [Applica](#page-22-2)[tionDataType](#page-22-2) as well as the definition of the corresponding [Implementation-](#page-33-0)

The latter obviously becomes significantly lighter to model thanks to the restriction that, as far as the C++ language binding is concerned, an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) shall only be implemented on the basis of a std::string (as

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-35-2"></span>ASCII a dedicated library to process the string content would be required.

[category](#page-243-0) [STRING](#page-35-1) shall only be used on the *AUTOSAR adaptive platform*.

[nentType](#page-93-0)s defined in the context of an [Executable](#page-89-1). c*()*

taken on the *AUTOSAR classic platform*.

<span id="page-35-0"></span>[DataType](#page-33-0): [STRING](#page-35-1).

[DataType](#page-33-0).

36 of 270

expressed by [\[TPS\\_MANI\\_01030\]](#page-35-0)).

a sequence of characters.

MyString :ImplementationDataType

category = STRING

dataTypeMap :DataTypeMap

MyStringApplicationDataType : ApplicationPrimitiveDataType category = STRING

+applicationDataType +implementationDataType

swDataDefProps :SwDataDefProps

swTextProps :SwTextProps

baseType :SwBaseType

+baseType

+swTextPropse

+swDataDefProps

<span id="page-36-0"></span>baseTypeDefinition : BaseTypeDirectDefinition baseTypeEncoding = UTF-8

[ImplementationDataTypeElement](#page-34-1) in the role [subElement](#page-33-1). c*()*

be clarified by the [SwBaseType](#page-48-1) are already clarified sufficiently.

data type in the scope of the [ApplicationPrimitiveDataType](#page-24-0).

refer to an [SwBaseType](#page-48-1) in the role [baseType](#page-252-3). c*()*

37 of 270

**Figure 3.5: Example of the model of a string with ASCII encoding**

<span id="page-36-1"></span>**[constr\_1485] No [subElement](#page-33-1) for [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1)** d [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) shall not aggregate an

This is also the reason why the [ImplementationDataType](#page-33-0) does not need to refer to an [SwBaseType](#page-48-1). With the restriction to use std::string all aspects that could

<span id="page-36-2"></span>**[constr\_1486] [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) and [SwBase-](#page-48-1)[Type](#page-48-1)** d If an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) aggregates [Sw-](#page-252-0)[DataDefProps](#page-252-0) in the role [swDataDefProps](#page-237-1) then the [SwDataDefProps](#page-252-0) shall not

Another aspect of the example is that it defines the intended encoding of the modeled

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+baseTypeDefinition

This reflects the plausible intention of the creator of the [ApplicationPrimitive-](#page-24-0)[DataType](#page-24-0) to take control of the underlying encoding and not leave this decision to the

There is another case where the language binding to C++ offers new ways of implementing semantics that requires significantly more effort on the *AUTOSAR classic*

<span id="page-37-2"></span><span id="page-37-1"></span>**[TPS\_MANI\_01018] [ImplementationDataType](#page-33-0) of [category](#page-243-0) VECTOR** d For a C++ binding, an [ImplementationDataType](#page-33-0) of [category](#page-243-0) VECTOR (which can be taken as the equivalent of a variable-size array) shall always be implemented as a

This means that an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) that holds any data-type other than a further [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) can be taken as the *AUTOSAR adaptive platform* equivalent of an [Implementation-](#page-33-0)[DataType](#page-33-0) of [category](#page-243-0) STRUCT that has attribute [dynamicArraySizeProfile](#page-33-2) set

On a related note, the companion to an [ApplicationArrayDataType](#page-37-3) that does not define attribute [dynamicArraySizeProfile](#page-37-4) (which means that the array data type is supposed to have a fixed size) can still be an [ImplementationDataType](#page-33-0) of [category](#page-243-0) ARRAY that is implemented by means of either a std::array or a C-style

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* An application data type which is an array, each element is of the same application

*Base* [ARElement,](#page-233-2) ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-22-2) Atp

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-237-0) Collectable Element, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

String 0..1 attr Specifies the profile which the array will follow if it

routine.

**Table 3.13: ApplicationArrayDataType**

— AUTOSAR CONFIDENTIAL —

is a variable size array.

1 aggr This association implements the concept of an

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

corresponding model of an [ImplementationDataType](#page-33-0).

<span id="page-37-0"></span>**3.3.3.2 Vector Data Type**

*platform*: the so-called variable-size array.

std::vector. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

to the value VSA\_LINEAR (see [\[1\]](#page-6-0)).

*Class* **ApplicationArrayDataType**

*Attribute Type Mul. Kind Note*

<span id="page-37-3"></span>data type.

<span id="page-37-5"></span>element ApplicationArray Element

array in C++.

<span id="page-37-4"></span>dynamicAr raySizePro

file

DynamicDataArrayImplLinear :ImplementationDataType

payloadDim1Element : ImplementationDataTypeElement

swDataDefProps :SwDataDefProps

uint16 :ImplementationDataType

category = VALUE

<span id="page-38-0"></span>Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+implementationDataType

category = TYPE\_REFERENCE

+subElement

+swDataDefProps

category = VECTOR

**[constr\_1476] [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) is limited** d The usage of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) is limited to the context of [AdaptiveApplicationSwComponentType](#page-20-0)s and [CompositionSwCompo-](#page-93-0)

[\[constr\\_1476\]](#page-37-5) is a formal approach to express that an [ImplementationDataType](#page-33-0) of

An [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) carries the intrinsic semantics that it (bar any limitations set by the used implementation of the C++ runtime) can grow

This technically corresponds to a setting of attribute [dynamicArraySizeProfile](#page-33-2) to the value VSA\_FULLY\_FLEXIBLE. In other words, it would not make sense and only lead to confusion if in a concrete model the value of attribute [dynamicArray-](#page-33-2)[SizeProfile](#page-33-2) would be set to anything else than the value VSA\_FULLY\_FLEXIBLE.

DataTypeMapping :DataTypeMap

**Figure 3.6: A one-dimensional vector**

— AUTOSAR CONFIDENTIAL —

+applicationDataType +implementationDataType

[category](#page-243-0) [VECTOR](#page-37-2) shall only be used on the *AUTOSAR adaptive platform*.

[nentType](#page-93-0)s defined in the context of an [Executable](#page-89-1). c*()*

DynamicDataArray\_Linear :ApplicationArrayDataType dynamicArraySizeProfile = VSA\_LINEAR

DynamicDataArrayDim1 :ApplicationArrayElement

arraySizeHandling = AllIndicesSameArraySize

PrimitiveDataElementType : ApplicationPrimitiveDataType

+type

arraySizeSemantics = variableSize maxNumberOfElements = 5

+element

category = ARRAY

category = VALUE

category = VALUE

39 of 270

indefinitely.

**[constr\_1506] [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) shall not define [dynamicArraySizeProfile](#page-33-2)** d An [ImplementationDataType](#page-33-0) of [category](#page-243-0)

In order to channel the definition of [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VEC-](#page-37-2)

<span id="page-39-0"></span>**[TPS\_MANI\_01042] Definition of a linear [ImplementationDataType](#page-33-0) of [cat](#page-243-0)[egory](#page-243-0) [VECTOR](#page-37-2)** d A **linear** [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) shall aggregate one [ImplementationDataTypeElement](#page-34-1) which defines the details of the "payload" of the [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2). c

Figure [3.6](#page-38-0) contains an example model of a [ImplementationDataType](#page-33-0) of [category](#page-243-0)

For comparison, the diagram also shows the corresponding [ApplicationAr](#page-37-3)[rayDataType](#page-37-3) that has attribute [dynamicArraySizeProfile](#page-33-2) set to the value

Note that the fragment represents only a sketch that concentrates on the most important model elements needed to exemplify the definition of a (semantically) **linear**

As expected, the usage of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) is not limited to one dimension. As a matter of fact, the full range of possible values of attribute [dynamicArraySizeProfile](#page-33-2) (as explained in [TPS\_SWCT\_01607]) can be

<span id="page-39-2"></span>**Listing 3.2: Example for the definition of a linear [ImplementationDataType](#page-33-0) of [cate-](#page-243-0)**

— AUTOSAR CONFIDENTIAL —

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ ArrayExamle\_VSA\_Linear/uint16**</IMPLEMENTATION-DATA-TYPE-REF>**

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[VECTOR](#page-37-2) shall **not define** attribute [dynamicArraySizeProfile](#page-33-2). c*()*

A corresponding ARXML fragment can be found in Listing [3.2.](#page-39-2)

**<SHORT-NAME>**DynamicDataArrayImplLinear**</SHORT-NAME>**

**<SHORT-NAME>**payloadDim1Element**</SHORT-NAME>**

[ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2).

[TOR](#page-37-2) the following rules shall apply:

*[\(RS\\_MANI\\_00016\)](#page-13-1)*

VSA\_LINEAR on the left side.

**<IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VECTOR**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

<span id="page-39-1"></span>**</IMPLEMENTATION-DATA-TYPE>**

**<IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<CATEGORY>**TYPE\_REEFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

[VECTOR](#page-37-2).

used.

**[gory](#page-243-0) [VECTOR](#page-37-2)**

**<SUB-ELEMENTS>**

**</SUB-ELEMENTS>**

**[TPS\_MANI\_01043] Definition of a rectangular [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2)** d A (semantically) **rectangular** [ImplementationDataType](#page-33-0) of

• The [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) shall aggregate one [ImplementationDataTypeElement](#page-34-1) where attribute [category](#page-243-0) is set to the

• The [ImplementationDataTypeElement](#page-34-1) of [category](#page-243-0) [VECTOR](#page-37-2) shall aggregate one further [ImplementationDataTypeElement](#page-34-1) which defines the details of the "payload" of the [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2).

Figure [3.7](#page-41-0) contains an example model of an [ImplementationDataType](#page-33-0) of [cate-](#page-243-0)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[category](#page-243-0) [VECTOR](#page-37-2) shall have the following structure:

[gory](#page-243-0) [VECTOR](#page-37-2) that corresponds to [\[TPS\\_MANI\\_01043\]](#page-39-1).

value [VECTOR](#page-37-2).

c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

DynamicDataArrayImplRectangular : ImplementationDataType

payloadDim1Element :ImplementationDataTypeElement

payloadDim2Element :ImplementationDataTypeElement

uint16 :ImplementationDataType

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

swDataDefProps :SwDataDefProps

category = VALUE

**Figure 3.7: A two-dimensional vector with different dimension values**

For comparison, the diagram also shows the corresponding [ApplicationAr](#page-37-3)[rayDataType](#page-37-3) that has attribute [dynamicArraySizeProfile](#page-33-2) set to the value

— AUTOSAR CONFIDENTIAL —

+implementationDataType

category = TYPE\_REFERENCE

+subElement

+swDataDefProps

category = VECTOR

DataTypeMapping :DataTypeMap

+applicationDataType +implementationDataType

+element +subElement

category = VECTOR

DynamicDataArrayDim2Element : ApplicationArrayElement

DynamicDataArrayDim2 :ApplicationArrayDataType

dynamicArraySizeProfile = VSA\_LINEAR

+element

+type

DynamicDataArrayDim1 :ApplicationArrayElement

DynamicDataArray\_Rectangular : ApplicationArrayDataType

dynamicArraySizeProfile = VSA\_RECTANGULAR

arraySizeHandling = allIndicesDifferentArraySize

arraySizeSemantics = variableSize

maxNumberOfElements = 3 category = ARRAY

category = ARRAY

arraySizeHandling = AllIndicesSameArraySize

<span id="page-41-0"></span>PrimitiveDataElementType : ApplicationPrimitiveDataType

A corresponding ARXML fragment can be found in Listing [3.3.](#page-42-2)

+type

arraySizeSemantics = variableSize maxNumberOfElements = 4

category = VALUE

category = ARRAY

category = VALUE

VSA\_RECTANGULAR on the left side.

Note that the fragment represents only a sketch that concentrates on the most important model elements needed to exemplify the definition of a **rectangular** [Implemen-](#page-33-0)

<span id="page-42-2"></span>**Listing 3.3: Example for the definition of a rectangular [ImplementationDataType](#page-33-0) of**

**<SHORT-NAME>**payloadDim2Element**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**" IMPLEMENTATION-DATA-TYPE"**>**/ ArrayExamle\_VSA\_Linear/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

The companion to [ApplicationAssocMapDataType](#page-27-0) on the level of [Implementa-](#page-33-0)

However, the rules presented in the following paragraphs have been designed to align

To support this approach a new value of [category](#page-243-0) for [ImplementationDataType](#page-33-0)

Since the [category](#page-243-0) value MAP is already taken it is consequently necessary to define a new value that represents the nature of an associative map data type appropriately. This value of [category](#page-243-0) is defined in [\[TPS\\_MANI\\_01028\]](#page-42-1), along with its translation

<span id="page-42-3"></span><sup>2</sup>which is currently the only supported language binding on the *AUTOSAR adaptive platform*

— AUTOSAR CONFIDENTIAL —

.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**<SHORT-NAME>**DynamicDataArrayImplRectangular**</SHORT-NAME>**

**<SHORT-NAME>**payloadDim1Element**</SHORT-NAME>**

**<IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</IMPLEMENTATION-DATA-TYPE-ELEMENT>**

[tionDataType](#page-33-0) could in principle be modeled in various ways.

with an implementation using an std::map on C++[2](#page-42-3)

**</IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<CATEGORY>**VECTOR**</CATEGORY>**

[tationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2).

**<CATEGORY>**VECTOR**</CATEGORY>**

**<SUB-ELEMENTS>**

**</SUB-ELEMENTS>**

<span id="page-42-0"></span>**3.3.3.3 Associative Map Data Type**

**</SUB-ELEMENTS> </IMPLEMENTATION-DATA-TYPE>**

is necessary.

<span id="page-42-1"></span>into code.

43 of 270

**[category](#page-243-0) [VECTOR](#page-37-2)**

**<IMPLEMENTATION-DATA-TYPE>**

**<SUB-ELEMENTS>**

<span id="page-43-1"></span>**[TPS\_MANI\_01028] [ImplementationDataType](#page-33-0) of [category](#page-243-0) ASSOCIATIVE\_MAP** d An [ImplementationDataType](#page-33-0) of [category](#page-243-0) ASSOCIATIVE\_MAP (can be taken as the equivalent of an associative container data structure) shall always be imple-

<span id="page-43-2"></span>**[constr\_1477] [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) is limited** d The usage of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIA-](#page-43-1)[TIVE\\_MAP](#page-43-1) is limited to the context of [AdaptiveApplicationSwComponentType](#page-20-0)s and [CompositionSwComponentType](#page-93-0)s defined in the context of an [Executable](#page-89-1),

[\[constr\\_1477\]](#page-43-2) is a formal approach to express that an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) shall only be used on the *AUTOSAR adaptive plat-*

The modeling of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) needs to be expressive enough to allow for deriving all necessary information for the

As a design principle, container data types do not reveal their inner structure to the application programmer, and therefore there is no point in trying to regulate the modeling of such an [ImplementationDataType](#page-33-0) with the goal to mock a std::map as closely

That said, the conclusion of this observation is that the regulation of the modeling of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) can be as simple

<span id="page-43-3"></span>Consequently, [\[constr\\_1487\]](#page-43-3) as well as [\[TPS\\_MANI\\_01044\]](#page-43-0) implement this approach.

**[constr\_1487] Number of [subElement](#page-33-1)s of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1)** d An [ImplementationDataType](#page-33-0) of [category](#page-243-0) [AS-](#page-43-1)[SOCIATIVE\\_MAP](#page-43-1) shall have exactly two [subElement](#page-33-1)s. Their semantic meaning is

<span id="page-43-0"></span>**[TPS\_MANI\_01044] Structure of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1)** d An [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIA-](#page-43-1)

• The **first** [ImplementationDataTypeElement](#page-34-1) aggregated by [Implementa](#page-33-0)[tionDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) shall represent the role that corresponds to [ApplicationAssocMapDataType](#page-27-0).[key](#page-27-1) and define the respec-

• The **second** [ImplementationDataTypeElement](#page-34-1) aggregated by [Implemen](#page-33-0)[tationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) shall represent the role that corresponds to [ApplicationAssocMapDataType](#page-27-0).[value](#page-27-2) and define the

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

i.e. such data type shall not be used on the *AUTOSAR adaptive platform*. c*()*

mented as a std::map for a C++ binding. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

*form*.

language binding.

as possible.

as possible.

defined by [\[TPS\\_MANI\\_01044\]](#page-43-0). c*()*

tive data type details.

c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

44 of 270

respective data type details.

[TIVE\\_MAP](#page-43-1) shall have the following structure:

> keyElement : ImplementationDataTypeElement category = TYPE\_REFERENCE

uint16 :ImplementationDataType

category = VALUE

+swDataDefProps

MyMap :ImplementationDataType

+subElement +subElement

swDataDefProps :SwDataDefProps swDataDefProps :SwDataDefProps

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+implementationDataType

category = ASSOCIATIVE\_MAP

+implementationDataType

valueElement : ImplementationDataTypeElement category = TYPE\_REFERENCE

uint8 :ImplementationDataType category = VALUE

valueDataTypeMap :DataTypeMap

+applicationDataType +applicationDataType +implementationDataType

+type +implementationDataType

<span id="page-44-0"></span>keyDataTypeMap :DataTypeMap

**Figure 3.8: Example of the model of an associative map**

The ARXML fragment listed in Listing [3.4](#page-45-0) corresponds to the model sketched in Figure [3.8.](#page-44-0) The modeling of the corresponding [ApplicationAssocMapDataType](#page-27-0) can

Please note the order of definition of [ImplementationDataTypeElement](#page-34-1)s in List-

— AUTOSAR CONFIDENTIAL —

+implementationDataType

+swDataDefProps

The regulations made by [\[TPS\\_MANI\\_01044\]](#page-43-0) are implemented in the example modeling of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) that can be

myDataTypeMap

found in Figure [3.8.](#page-44-0)

MyAssociativeMap :ApplicationAssocMapDataType

value : ApplicationAssocMapElement

+value

valueType : ApplicationPrimitiveDataType category = VALUE

category = ASSOCIATIVE\_MAP

+applicationDataType

key : ApplicationAssocMapElement

+key

keyType : ApplicationPrimitiveDataType category = VALUE

be found in Listing [3.1.](#page-28-1)

ing [3.4.](#page-45-0)

45 of 270

+type

Please note further that the fragments represents only a sketch that concentrates on the most important model elements needed to exemplify the definition of an [Imple-](#page-33-0)

This is significant for the semantics of the overall data type definition, as specified by

<span id="page-45-0"></span>**Listing 3.4: Example for the definition of an [ImplementationDataType](#page-33-0) of [category](#page-243-0)**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**

[mentationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1).

[\[TPS\\_MANI\\_01044\]](#page-43-0).

**[ASSOCIATIVE\\_MAP](#page-43-1)**

**<SUB-ELEMENTS>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**MyMap**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</IMPLEMENTATION-DATA-TYPE>**

**<IMPLEMENTATION-DATA-TYPE>**

**</IMPLEMENTATION-DATA-TYPE>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**uint8**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </IMPLEMENTATION-DATA-TYPE>**

**</SUB-ELEMENTS>**

46 of 270

**<CATEGORY>**ASSOCIATIVE\_MAP**</CATEGORY>**

**<IMPLEMENTATION-DATA-TYPE-ELEMENT> <SHORT-NAME>**keyElement**</SHORT-NAME> <CATEGORY>**TYPE\_REEFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</IMPLEMENTATION-DATA-TYPE-ELEMENT> <IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<SHORT-NAME>**uint16**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**valueElement**</SHORT-NAME> <CATEGORY>**TYPE\_REEFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

[category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) also has its drawbacks.

uint16**</IMPLEMENTATION-DATA-TYPE-REF>**

uint8**</IMPLEMENTATION-DATA-TYPE-REF>**

Admittedly, the simplistic approach to modeling an [ImplementationDataType](#page-33-0) of

In a clear departure from the situation on the *AUTOSAR classic platform*, the structure [o](#page-260-1)f such an [ImplementationDataType](#page-33-0) does not reflect the structure of a [Value-](#page-260-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[Specification](#page-260-1) needed to initialize a corresponding [DataPrototype](#page-238-0), as already

<span id="page-46-1"></span>**Listing 3.5: Example for the definition of [DataTypeMap](#page-63-1)s for the definition of an associa-**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-ASSOC-MAP-DATA-TYPE"**>**MyAssociativeMap**</APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**

Finally, the [DataTypeMap](#page-63-1)s depicted in Figure [3.8](#page-44-0) can be found in Listing [3.5.](#page-46-1)

MyMap**</IMPLEMENTATION-DATA-TYPE-REF>**

TYPE"**>**keyType**</APPLICATION-DATA-TYPE-REF>**

TYPE"**>**valueType**</APPLICATION-DATA-TYPE-REF>**

<span id="page-46-2"></span>**[constr\_1474] [SwDataDefProps](#page-252-0) applicable to [ImplementationDataType](#page-33-0)s exclusive to the** *AUTOSAR adaptive platform* d A complete list of the [SwDataDef-](#page-252-0)[Props](#page-252-0) and other attributes and their multiplicities which are allowed for a given [cate-](#page-243-0)

A consequence of [\[constr\\_1474\]](#page-46-2) is that the Table [3.14](#page-47-0) shows only the values of [cat](#page-243-0)[egory](#page-243-0) that are limited to the *AUTOSAR adaptive platform*. For all other values of [category](#page-243-0) that are also supported on the *AUTOSAR classic platform* please refer to a similar table contained in the specification of the Software Component Template [\[1\]](#page-6-0).

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

uint16**</IMPLEMENTATION-DATA-TYPE-REF>**

uint8**</IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**MyDataTypeMappingSet**</SHORT-NAME>**

described in section [3.3.2.2.](#page-25-0)

**<DATA-TYPE-MAPPING-SET>**

**<DATA-TYPE-MAPS>**

**<DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP>**

<span id="page-46-0"></span>**3.3.3.4 Attributes of SwDataDefProps**

**</DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

[gory](#page-243-0) is shown in table [3.14.](#page-47-0) c*()*

47 of 270

**tive map data type**

> **Attribute Existence per Category**

**Element**

**[ImplementationDataType](#page-33-0)**

**[ImplementationDataTypeElement](#page-34-1)**

**[STRING](#page-35-1)**

**[VECTOR](#page-37-2)**

**[ASSOCIATIVE](#page-43-1)\_MAP**

<span id="page-47-0"></span>**Attributes of SwDataDefProps Root**

**[annotation](#page-252-2)** x x \* \* \*

**[swRefreshTiming](#page-255-5)** x x 0..1 0..1 0..1

**[subElement](#page-33-1): [ImplementationDataTypeElement](#page-34-1)** x x 1 2

**Table 3.14: Allowed Attributes vs. [category](#page-243-0) for [ImplementationDataType](#page-33-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**[subElement](#page-33-1).[arraySizeSemantics](#page-34-2)** x x **[subElement](#page-33-1).[arraySize](#page-34-3)** x x

**[dataConstr](#page-253-1)** x x 0..1 **[displayFormat](#page-253-2)** x x 0..1 0..1 0..1

**[invalidValue](#page-253-4)** x x 0..1

**[baseType](#page-252-3)** x x

**[additionalNativeTypeQualifier](#page-252-1)**

**[implementationDataType](#page-253-3)**

**[swBitRepresentation](#page-254-1) [swCalibrationAccess](#page-254-2) [swCalprmAxisSet](#page-254-3) [swComparisonVariable](#page-254-4) [swDataDependency](#page-254-5) [swHostVariable](#page-254-6) [swImplPolicy](#page-254-7)**

**[swIntendedResolution](#page-255-1) [swInterpolationMethod](#page-255-2)**

**[swPointerTargetProps](#page-255-4)**

**[swPointerTargetProps](#page-255-4)**.**[swDataDefProps](#page-256-4)**

**[swPointerTargetProps](#page-255-4)**.**[functionPointerSignature](#page-256-5)**

**[swIsVirtual](#page-255-3)**

**[swRecordLayout](#page-255-0)**

**[valueAxisDataType](#page-256-3) Other Attributes**

**[swTextProps](#page-256-0) [swValueBlockSize](#page-256-1)**

**[unit](#page-256-2)**

48 of 270

**[compuMethod](#page-253-0)**

**[stepSize](#page-253-5) [swAddrMethod](#page-253-6) [swAlignment](#page-254-0)**

Some implications on the usage of data types only occur in the context of the [SwBase-](#page-48-1)

In other words, there are cases where the data types on the level of [Application-](#page-22-2)[DataType](#page-22-2) and [ImplementationDataType](#page-33-0) are identical on both the *AUTOSAR*

Nevertheless, a different modeling is indicated on the level of the [SwBaseType](#page-48-1)/[Base-](#page-48-2)[TypeDirectDefinition](#page-48-2) (i.e. in the binding to the actual programming language

*Note* This meta-class represents a base type used within ECU software.

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, [BaseType,](#page-237-2) Collectable

Element, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=80

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

bits.

— AUTOSAR CONFIDENTIAL —

BaseType is encoded, e.g. in an ECU within a

<span id="page-48-2"></span>**Table 3.15: SwBaseType**

<span id="page-48-1"></span>**Tags:** atp.recommendedPackage=BaseTypes

<span id="page-48-0"></span>**3.3.4 BaseType**

*Class* **SwBaseType**

[Type](#page-48-1) resp. the [BaseTypeDirectDefinition](#page-48-2).

*adaptive platform* and the *AUTOSAR classic platform*.

used to implement one of the respective platforms).

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base* ARObject, BaseTypeDefinition

BaseTypeEnco dingString

baseType Encoding

baseType Size

maxBaseT ypeSize

49 of 270

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

base type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into a header file. For

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

example

Results in

as a typedef by RTE.

COM and MCM systems.

**Tags:** xml.sequenceOffset=120

baseTypeSize.

**Table 3.16: BaseTypeDirectDefinition**

A prominent example for this kind of implication is the definition of a [nativeDecla-](#page-49-1)

On the *AUTOSAR classic platform*, support for bitfields and enumeration is possible by

However, the language C does not provide portable implementations enumerations or bitfields and thus any bitfields and enumerations can only be implemented by means

— AUTOSAR CONFIDENTIAL —

[ration](#page-49-1) for a primitive type that implements an enumeration or a bitfield.

BaseType with

**Tags:** xml.sequenceOffset=100

0..1 attr This attribute describes the declaration of such a

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring ImplementationDataTypes will not be generated

If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and

This is required to ensure the consistent handling and interpretation by software components, RTE,

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

memAlign ment

<span id="page-49-1"></span>nativeDecl aration

<span id="page-49-0"></span>**3.3.4.1 Bitfield**

50 of 270

using specific kinds of [CompuMethod](#page-237-3)s.

of plain integer data objects.

NativeDeclarati onString

This changes on the *AUTOSAR adaptive platform*, here it is possible to use native ways for the implementation of a bitfield, i.e. it is possible to set the value of [nativeDec-](#page-49-1)

<span id="page-50-1"></span>**[TPS\_MANI\_01062] [ImplementationDataType](#page-33-0) to generate a C++ enum** d On the *AUTOSAR adaptive platform*, it is possible to define an [ImplementationDataType](#page-33-0) that refers to a [CompuMethod](#page-237-3) of [category](#page-243-0) TEXTTABLE and use this [Implementa-](#page-33-0)

<span id="page-50-2"></span>**[TPS\_MANI\_01063] Sharing of [ImplementationDataType](#page-33-0) with enumeration semantics** d It is possible to share an [ImplementationDataType](#page-33-0) according to [\[TPS\\_MANI\\_01062\]](#page-50-1) between the *AUTOSAR classic platform* and the *AUTOSAR adaptive platform* if the [ImplementationDataType](#page-33-0) (via [SwDataDefProps](#page-252-0)) does not re-

In other words, the [ImplementationDataType](#page-33-0) shall be of [category](#page-243-0) TYPE\_REFERENCE and (via [SwDataDefProps](#page-252-0)) refer to another [Implementa](#page-33-0)[tionDataType](#page-33-0) that has a [shortName](#page-248-2) that is identical with a [shortName](#page-248-2) of a

<span id="page-50-3"></span>**[constr\_1508] [BaseTypeDirectDefinition](#page-48-2).[nativeDeclaration](#page-49-1) shall not be set to the value enum** d For any given [ImplementationDataType](#page-33-0), the actual value of the attribute [swDataDefProps](#page-237-1).[baseType](#page-252-3).[baseTypeDefinition](#page-237-4).[nativeDec-](#page-49-1)

Rationale for the existence of [\[constr\\_1508\]](#page-50-3): the attribute [nativeDeclaration](#page-49-1) is needed for the specification of the integral C++ data type used for the specification of

Note that the usage of attribute [SwDataDefProps](#page-252-0).[additionalNativeTypeQual](#page-252-1)[ifier](#page-252-1) is not required for achieving "native" enum semantics in the generated data

On the contrary, the usage of this attribute may potentially complicate the sharing of [ImplementationDataType](#page-33-0)s between the *AUTOSAR classic platform* and the

Please note further that the definition of an enum is only possible for [CompuMethod](#page-237-3)s that represent "pure" enumeration semantics. In cased of a "mixed" semantics (e.g. [CompuMethod](#page-237-3) of [category](#page-243-0) SCALE\_LINEAR\_AND\_TEXTTABLE) it will be necessary to fall back to the generation of symbols in the source code that represent the enumer-

The details of how an enum data type shall be generated out of the formal definition of

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[tionDataType](#page-33-0) to generate a native C++ enum out of it. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

fer to a [SwBaseType](#page-48-1) where attribute [nativeDeclaration](#page-49-1) exists.

platform data type. c*[\(RS\\_MANI\\_00016\)](#page-13-1)*

[laration](#page-49-1) shall **not** be set to the value enum. c*()*

an [ImplementationDataType](#page-33-0) are explained in [\[7\]](#page-6-6).

[laration](#page-49-1) to std::bitfield<8> for this purpose.

<span id="page-50-0"></span>**3.3.4.2 Enumeration**

the enumeration.

*AUTOSAR adaptive platform*.

type.

ators.

<span id="page-51-0"></span>**3.4 Service Interface**

of elements, i.e. it is possible to mix

<span id="page-51-2"></span>**[TPS\_MANI\_01001] Meaning of [ServiceInterface](#page-53-1)** d Meta-class [ServiceIn](#page-53-1)[terface](#page-53-1) inherits from [PortInterface](#page-245-0) and allows for a heterogeneous aggregation

The purpose of this modeling is to embrace the concept of service-oriented communication [\[3\]](#page-6-2) and better support this paradigm for communication on the *AUTOSAR adap-*

Please note that, in terms of semantics, the [ApplicationError](#page-59-0) represents sort of a second-class citizen (that only makes sense in the presence of [ClientServerOper-](#page-55-3)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

• aggregation of [VariableDataPrototype](#page-54-2) in the role [event](#page-53-2) with

• aggregation of [ClientServerOperation](#page-55-3) in the role [method](#page-53-4) (with

• aggregation of [ApplicationError](#page-59-0) in the role [possibleError](#page-53-5))

[ation](#page-55-3) in the role [method](#page-53-4)) in the scope of the [ServiceInterface](#page-53-1).

• aggregation of meta-class [Field](#page-54-1) in the role [field](#page-53-3) with

**within the same** [ServiceInterface](#page-53-1). c*[\(RS\\_MANI\\_00003\)](#page-12-2)*

More information can be found in section [3.4.4.](#page-58-0)

<span id="page-51-1"></span>**3.4.1 Overview**

*tive platform*.

PortInterface

ServiceInterface

«atpSplitable»

{ordered}

+namespace 0..\*

e

«atpVariation»

<span id="page-52-0"></span>**Figure 3.9: Modeling of the [ServiceInterface](#page-53-1)**

<span id="page-52-1"></span>**[constr\_1483] Applicability of a [ServiceInterface](#page-53-1)** d The applicability of a [Ser](#page-53-1)[viceInterface](#page-53-1) shall be limited to the *AUTOSAR adaptive platform*, i.e. a [Servi](#page-53-1)[ceInterface](#page-53-1) shall only be taken to type a [PortPrototype](#page-246-0) if the latter is aggregated by an [AdaptiveApplicationSwComponentType](#page-20-0) or by a [CompositionSwCompo-](#page-93-0)

Please note that on the *AUTOSAR adaptive platform* there are use-cases for the utilization of a [ServiceInterface](#page-53-1) **without** the existence of a corresponding [Port-](#page-246-0)

— AUTOSAR CONFIDENTIAL —

[Prototype](#page-246-0). For more explanation, please refer to [\[TPS\\_MANI\\_01032\]](#page-64-1).

+event 0..\*

SymbolProps

ImplementationProps + symbol :CIdentifier

Referrable

VariableDataPrototype Field

DataPrototype AutosarDataPrototype

«atpVariation» Tags: atp.Status = draft vh.latestBindingTime = blueprintDerivationTim

> + hasGetter :Boolean + hasNotifier :Boolean + hasSetter :Boolean

«atpVariation»

0..\* +field

+initValue 1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ValueSpecification + shortLabel :Identifier [0..1]

AtpStructureElement Identifiable

[nentType](#page-93-0) defined in the context of an [Executable](#page-89-1). c*()*

53 of 270

ClientServerOperation

«atpVariation»

+method 0..\*

*Class* **ServiceInterface**

<span id="page-53-2"></span>event [VariableDataPr](#page-54-2) [ototype](#page-54-2)

<span id="page-53-4"></span>method [ClientServerOp](#page-55-3) [eration](#page-55-3)

<span id="page-53-7"></span>namespac e (ordered)

<span id="page-53-5"></span>possibleErr

<span id="page-53-6"></span>*[\(RS\\_MANI\\_00003\)](#page-12-2)*

54 of 270

have an [initValue](#page-54-3). c*()*

update of the [event](#page-53-2) from the server.

or

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

<span id="page-53-1"></span>collection of methods, events and fields.

[Interface,](#page-245-0) [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

<span id="page-53-3"></span>field [Field](#page-54-1) \* aggr This represents the collection of fields defined in

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Port](#page-245-0)

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

definition of a hierarchical namespace applicable for the generation of code artifacts out of the

**Tags:** atp.Splitkey=shortName; atp.Status=draft

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

defined in the context of the enclosing

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

definition of a ServiceInterface.

**Stereotypes:** atpSplitable

[SymbolProps](#page-57-0) \* aggr This represents the SymbolProps used for the

[ApplicationError](#page-59-0) \* aggr This represents the collection of ApplicationErrors

**Table 3.17: ServiceInterface**

<span id="page-53-0"></span>**[TPS\_MANI\_01033] Semantics of [ServiceInterface](#page-53-1).[event](#page-53-2)** d An [event](#page-53-2) represents an update to a piece of data. The server decides when to send this update and

The occurrence of an [event](#page-53-2) is transmitted from a server to one or more client(s). c

**[constr\_1494] Initial value for [event](#page-53-2)** d An [ServiceInterface](#page-53-1).[event](#page-53-2) shall **not**

For the client, the only way to get access to the value of an [event](#page-53-2) is to receive an

— AUTOSAR CONFIDENTIAL —

makes sure that the [event](#page-53-2) has full control over the value.

ServiceInterface.

As mentioned in [\[constr\\_1494\]](#page-53-6), the Server always has full control over the value of the [event](#page-53-2) and when it is sent to clients. Therefore, the definition of an [initValue](#page-54-3) is not

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table 3.18: VariableDataPrototype**

<span id="page-54-0"></span>**[TPS\_MANI\_01034] Semantics of [ServiceInterface](#page-53-1).[field](#page-53-3)** d A [field](#page-53-3) represents a piece of data hosted by a server that is accessible to one or more client(s)

Clients can optionally receive notifications of changes of the [field](#page-53-3)'s value. c

If a [field](#page-53-3) defines [hasGetter](#page-54-4) = True then the client may access the value of the [Field](#page-54-1) at any time and at its own discretion. It is therefore necessary that the [Field](#page-54-1) always has a valid value because the client would have no way to distinguish an unde-

*Note* This meta-class represents the ability to define a piece of data that can be accessed

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-236-2) [DataPrototype,](#page-238-0)

<span id="page-54-4"></span>hasGetter Boolean 1 attr This attribute controls whether read access is

<span id="page-54-5"></span>hasNotifier Boolean 1 attr This attribute controls whether a notification

<span id="page-54-6"></span>hasSetter Boolean 1 attr This attribute controls whether write access is

— AUTOSAR CONFIDENTIAL —

<span id="page-54-1"></span>with read and/or write semantics. It is also possible to generate a notification if the

foreseen to this field.

foreseen to this field.

semantics is foreseen to this field.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**[constr\_1495] Initial value for [field](#page-53-3)** d A [field](#page-53-3) shall have an [initValue](#page-55-4). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

[Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

value of the data changes.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

<span id="page-54-2"></span>that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-236-2) [DataPrototype,](#page-238-0)

[Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

necessary.

*Class* **VariableDataPrototype**

<span id="page-54-3"></span>initValue [ValueSpecificati](#page-260-1) [on](#page-260-1)

via *get* and/or *set* accessors.

fined from a defined value.

<span id="page-54-7"></span>*[\(RS\\_MANI\\_00003\)](#page-12-2)*

*Class* **Field**

55 of 270

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

1 aggr Specifies initial value(s) of the Field.

\* aggr An argument of this ClientServerOperation

**Tags:** vh.latestBindingTime=blueprintDerivation

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** atpVariation

<span id="page-55-3"></span>**Table 3.19: Field**

<span id="page-55-2"></span>**[TPS\_MANI\_01035] Semantics of [ServiceInterface](#page-53-1).[method](#page-53-4)** d A [method](#page-53-4) represents a function that is executed by and in the scope of a server on request of one or

Time

**Table 3.20: ClientServerOperation**

<span id="page-55-1"></span>**[TPS\_MANI\_01007] Atomic unit of service discovery** d As far as the application level is concerned, the atomic unit for **service discovery** on the *AUTOSAR adaptive*

The question of compatibility of [PortInterface](#page-245-0)s is discussed in full detail in the

However, this compatibility consideration is based on the assumption that communication ends are associated with each other up-front (by means of [SwConnector](#page-251-1)s) and

On the *AUTOSAR adaptive platform*, the situation is entirely different. The actual counterparts of required and provided services are identified based on information that is contained **exclusively in the deployment** description (i.e. by means of the assign-

Each transport layer mechanism (e.g. SOME/IP) may define own compatibility rules. Therefore for each individual transport layer an own impact assessment on the compatibility needs to be performed whether the changed service interface has an incom-

— AUTOSAR CONFIDENTIAL —

[ApplicationError](#page-59-0) \* ref Possible errors that may by raised by the referring operation.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0)

MultilanguageReferrable, [Referrable](#page-248-0)

*platform* is the [ServiceInterface](#page-53-1). c*[\(RS\\_MANI\\_00003\)](#page-12-2)*

specification of the Software Component Template [\[1\]](#page-6-0).

can be analyzed offline with respect to compatibility.

<span id="page-55-0"></span>**3.4.2 Compatibility of Service Interfaces**

ment of service instance identifiers).

patible representation on this transport layer.

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-59-1)

[rototype](#page-59-1)

<span id="page-55-4"></span>initValue [ValueSpecificati](#page-260-1) [on](#page-260-1)

more client(s). c*[\(RS\\_MANI\\_00003\)](#page-12-2)*

*Class* **ClientServerOperation**

argument (ordered)

<span id="page-55-5"></span>possibleErr

or

The definition of a [ServiceInterface](#page-53-1) has a direct impact on the code of an appli-

Without going into too much detail at this point, it is necessary to support the definition

The namespace shall be used to encapsulate source code related to the [ServiceIn](#page-53-1)[terface](#page-53-1) and thus avoid name clashes with the content of other definitions of [Servi-](#page-53-1)

In principle, the definition of the namespace around a concrete [ServiceInterface](#page-53-1) could be derived from the structure of [ARPackage](#page-233-1)s in which the definition of the [Ser](#page-53-1)[viceInterface](#page-53-1) is contained. However, this approach puts some constraints of the

The same [ServiceInterface](#page-53-1) may be used in different projects that may or may not

This placement of the same [ServiceInterface](#page-53-1) in potentially different package hierarchies would lead to the definition of different namespaces, and thus the necessity to create or generate the code representing the [ServiceInterface](#page-53-1) **plus** the code that

One way to overcome this potential issue is to attach a dedicated namespace definition

**[TPS\_MANI\_01004] Semantics of [ServiceInterface](#page-53-1).[namespace](#page-53-7)** d The aggregation [ServiceInterface](#page-53-1).[namespace](#page-53-7) shall be used to define the namespace to be used for the source code that corresponds to the given [ServiceInterface](#page-53-1). c

<span id="page-56-2"></span>**[TPS\_MANI\_01005] The definition of the namespace of a [ServiceInterface](#page-53-1) may follow a hierarchical pattern** d The namespace of a [ServiceInterface](#page-53-1) may follow a hierarchical pattern, as supported by many modern programming languages.

The separator between the elements of the hierarchical namespace definition depends

The model only defines the elements of the hierarchical namespace pattern. c

As the consequence of the ability to define a hierarchical namespace, the aggregation [ServiceInterface](#page-53-1).[namespace](#page-53-7) is qualified as being ordered. This means that the order of individual elements to the collection of [namespace](#page-53-7)s has a semantical

<span id="page-56-4"></span><sup>3</sup>This means that the definition of a namespace a::b is semantically different from the definition of a

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

on the used programming language and is not explicitly defined in the model.

<span id="page-56-0"></span>**3.4.3 Namespace**

[ceInterface](#page-53-1)s.

package structure.

*[\(RS\\_MANI\\_00003\)](#page-12-2)*

*[\(RS\\_MANI\\_00003\)](#page-12-2)*

.

<span id="page-56-3"></span>relevance[3](#page-56-4)

57 of 270

namespace b::a.

uses this definition again and again.

to the definition of the [ServiceInterface](#page-53-1) itself.

<span id="page-56-1"></span>This approach is documented in Figure [3.9.](#page-52-0)

cation on the *AUTOSAR adaptive platform*.

of a *namespace* in the context of a [ServiceInterface](#page-53-1).

demand the usage of a specific *different* package structure.

**[TPS\_MANI\_01006] Ordered definition of [ServiceInterface](#page-53-1).[namespace](#page-53-7)** d In a hierarchical definition of [ServiceInterface](#page-53-1).[namespace](#page-53-7) the order of [namespace](#page-53-7) fragments shall be maintained in the translation of the namespace to source code.

In other words, the first [namespace](#page-53-7) fragment shall appear first, followed by the second

<span id="page-57-1"></span>**Listing 3.6: Example for the definition of a namespace for a given [ServiceInterface](#page-53-1)**

[namespace](#page-53-7) fragment, and so on. c*[\(RS\\_MANI\\_00003\)](#page-12-2)*

**<SHORT-NAME>**MyServiceInterface**</SHORT-NAME>**

**<SHORT-NAME>**first**</SHORT-NAME>**

**<SHORT-NAME>**second**</SHORT-NAME> <SYMBOL>**myCompany**</SYMBOL>**

**<SHORT-NAME>**third**</SHORT-NAME> <SYMBOL>**software**</SYMBOL>**

RTE source code.

*Base* ARObject, ImplementationProps, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

ing name space in e.g. C++ would look like sketched in Listing [3.7.](#page-57-2)

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic

**Table 3.21: SymbolProps**

The Listing [3.6](#page-57-1) exemplifies the statement made by [\[TPS\\_MANI\\_01006\]](#page-56-3), i.e. the result-

**Listing 3.7: Resulting namespace for the example [ServiceInterface](#page-53-1)**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-57-0"></span>name that is conform to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential subject to a name clash on the level of

**<SYMBOL>**com**</SYMBOL>**

**<SERVICE-INTERFACE>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

*Class* **SymbolProps**

**</NAMESPACES> </SERVICE-INTERFACE>**

<span id="page-57-2"></span><sup>1</sup> namespace com {

<sup>5</sup> } <sup>6</sup> } <sup>7</sup> }

58 of 270

4

<sup>2</sup> namespace myCompany { <sup>3</sup> namespace software {

**<NAMESPACES>**

Identifiable

ApplicationError + errorCode :Integer

+possibleError

+possibleError

0..\*

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..\*

AutosarDataPrototype

+errorContext 0..\*

ArgumentDataPrototype

+ serverArgumentImplPolicy :ServerArgumentImplPolicyEnum [0..1]

<span id="page-58-0"></span>**3.4.4 Error Handling**

«atpVariation» Tags: atp.Status = draft vh.latestBindingTime = blueprintDerivationTime

«atpVariation» Tags: vh.latestBindingTime = blueprintDerivationTim

e

<span id="page-58-3"></span>error indication.

59 of 270

<span id="page-58-1"></span>**[TPS\_MANI\_01055] Semantics of [ServiceInterface](#page-53-1).[possibleError](#page-53-5)** d The [ServiceInterface](#page-53-1) aggregates [ApplicationError](#page-59-0) in the role [possibleError](#page-53-5)

Please note that [constr\_1108] also applies for the possible values of [Application-](#page-59-0)

**[constr\_1491] Reference to [ApplicationError](#page-59-0)** d A [ServiceInterface](#page-53-1).[possi](#page-55-5)[bleError](#page-55-5) referenced by a given [ClientServerOperation](#page-55-3) shall be owned by the

One problem that the definition of [ApplicationError](#page-59-0) by itself doesn't really solve is that the information returned back to the caller in case of an error is extremely limited.

By definition, the **caller cannot rely on the value** of [out](#page-60-1)-arguments if an error occurs.

It is, however, considered crucial that the caller has the ability to obtain further information about the nature of an error from the call of a given [ClientServerOperation](#page-55-3).

The existence of [ApplicationError](#page-59-0).[errorContext](#page-59-3) fixes this problem.

ServiceInterface

PortInterface

AtpStructureElement Identifiable

+ direction :ArgumentDirectionEnum

**Figure 3.10: Modeling of [ApplicationError](#page-59-0) on the** *AUTOSAR adaptive platform*

By this means it is **possible to formally identify operation arguments that will have a valid value** if the call to the respective [ClientServerOperation](#page-55-3) returns with an

**[TPS\_MANI\_01056] Semantics of [ApplicationError](#page-59-0).[errorContext](#page-59-3)** d [Argu](#page-59-1)[mentDataPrototype](#page-59-1)s referenced in the role [ApplicationError](#page-59-0).[errorContext](#page-59-3) are used to convey context information about a given error scenario back to the caller.

— AUTOSAR CONFIDENTIAL —

\* {ordered}

«atpVariation»

ClientServerOperation

+argument

«atpVariation» +method 0..\*

in order to allow for the definition of application-level errors. c*[\(RS\\_MANI\\_00003\)](#page-12-2)*

same [ServiceInterface](#page-53-1) that also owns the [ClientServerOperation](#page-55-3). c*()*

<span id="page-58-2"></span>[Error](#page-59-0).[errorCode](#page-59-2) on the *AUTOSAR adaptive platform*.

to the corresponding error symbol. Note that for error codes certain ranges are predefined (see

Comment=Reserved for AUTOSAR adaptive

\* ref This reference identifies out arguments that shall have a meaning (even) if an error occurs.

**Tags:** atp.Status=draft; atp.Status

<span id="page-59-1"></span>1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

> If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

argument prototype.

arrays.

**Table 3.23: ArgumentDataPrototype**

— AUTOSAR CONFIDENTIAL —

*Class* **ApplicationError**

<span id="page-59-3"></span>errorConte

xt

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

AUTOSAR software component.

*Attribute Type Mul. Kind Note*

of the associated [ClientServerOperation](#page-55-3). c*()*

[type](#page-59-1)s where attribute [direction](#page-59-4) is set to [out](#page-60-1). c*()*

*Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Class* **ArgumentDataPrototype**

<span id="page-59-4"></span>direction [ArgumentDirecti](#page-60-2) [onEnum](#page-60-2)

serverArgu mentImplP olicy

60 of 270

[ArgumentDataP](#page-59-1)

[rototype](#page-59-1)

*Note* This is a user-defined error that is associated with an element of an AUTOSAR

<span id="page-59-2"></span>errorCode Integer 1 attr The RTE generator is forced to assign this value

<span id="page-59-0"></span>interface. It is specific for the particular functionality or service provided by the

platform

**Table 3.22: ApplicationError**

Therefore, if an error occurs then [ArgumentDataPrototype](#page-59-1)s referenced in the role [ApplicationError](#page-59-0).[errorContext](#page-59-3) shall (in contrast to [ArgumentDataProto](#page-59-1)[type](#page-59-1)s **not** referenced in this role) have a valid value upon termination of the execution

<span id="page-59-5"></span>**[constr\_1493] [ArgumentDataPrototype](#page-59-1) referenced in the role [Application-](#page-59-0)[Error](#page-59-0).[errorContext](#page-59-3)** d The reference to [ArgumentDataPrototype](#page-59-1) in the role [ApplicationError](#page-59-0).[errorContext](#page-59-3) is **only** supported for [ArgumentDataProto-](#page-59-1)

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-236-2) [DataPrototype,](#page-238-0)

RTE specification).

.

*Enumeration* **ArgumentDirectionEnum**

Types

*Note* Use cases:

*Literal Description*

the caller.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

inout The argument value is passed to the callee but also passed back from the callee to

**Table 3.24: ArgumentDirectionEnum**

An important step in the workflow of implementing software on the *AUTOSAR adaptive platform* is the creation of a code-based representation of a [ServiceInterface](#page-53-1) to

This creation of a code-based representation is usually automatized and will be executed by a code generator. This code generator needs an input from the model. The main input for this purpose is obviously the definition of the [ServiceInterface](#page-53-1) itself.

However, this is not sufficient. The designer of a [ServiceInterface](#page-53-1) is free to use [ApplicationDataType](#page-22-2)s for the specification of the details of the [ServiceInter-](#page-53-1)

It is therefore necessary to provide the definition of an [ImplementationDataType](#page-33-0) for each of the used [ApplicationDataType](#page-22-2). In the meta-model, this correspon-

However, from the methodological point of view it is considered inappropriate to let

<span id="page-60-3"></span><sup>4</sup>For more background regarding the definition and use of meta-class [DataTypeMappingSet](#page-62-0) please

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

dence is implemented by means of the meta-class [DataTypeMappingSet](#page-62-0)[4](#page-60-3)

[ServiceInterface](#page-53-1) directly refer to one or more [DataTypeMappingSet](#page-62-0)(s).

signature looks like eventually.

arguments.

in The argument value is passed to the callee.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

<span id="page-60-0"></span>**3.4.5 Service Interface Data Type Mapping**

make it accessible for the application code.

[face](#page-53-1).

refer to [\[1\]](#page-6-0).

61 of 270

<span id="page-60-1"></span>out The argument value is passed from the callee to the caller.

<span id="page-60-2"></span>• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function

• Arguments in BswModuleEntry already determine a function signature, but the direction is used to specify the semantics, especially of pointer

For clarification, this would mean that the mapping of [ApplicationDataType](#page-22-2) to [ImplementationDataType](#page-33-0) becomes an integral part of the definition of the [Ser](#page-53-1)[viceInterface](#page-53-1) although the mapping itself does not really contribute to the actual

As a consequence, the [ServiceInterface](#page-53-1) would have to be updated whenever the

But since the definition of [ServiceInterface](#page-53-1)s are usually considered very stable a frequent update for the mere purpose of acknowledging a change in the data type

In this concrete case, the described problem can be circumvented by the definition of a mapping class that refers to both a [ServiceInterface](#page-53-1) and a [DataTypeMap](#page-62-0)[pingSet](#page-62-0) and therefore create the correspondence without the need to update the

Although the prelude into this chapter suggests the existence of a meta-class that maps a [ServiceInterface](#page-53-1) to one or more [DataTypeMappingSet](#page-62-0)(s) the actual

In the future, there could be further kinds of [PortInterface](#page-245-0)s beside the [Servi-](#page-53-1)

Consequently, the name of the meta-class created for this purpose is [PortInter-](#page-62-1)

PortInterfaceToDataTypeMapping

+portInterface 1 +dataTypeMappingSet 1..\*

**Figure 3.11: Modeling of [PortInterfaceToDataTypeMapping](#page-62-1)**

<span id="page-61-0"></span>**[constr\_1507] PortInterfaceToDatatypeMapping is only applicable to [Ser](#page-53-1)[viceInterface](#page-53-1)** d [PortInterfaceToDataTypeMapping](#page-62-1).[portInterface](#page-62-2) shall

— AUTOSAR CONFIDENTIAL —

ARElement AtpBlueprint AtpBlueprintable AtpType

PortInterface

ARElement AtpBlueprint AtpBlueprintable DataTypeMappingSet

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ARElement

semantics of the [ServiceInterface](#page-53-1).

mapping between data types changes.

meta-model is designed with a broader focus.

[ceInterface](#page-53-1) that need to fulfill the same use case.

mapping is not acceptable.

[ServiceInterface](#page-53-1).

[faceToDataTypeMapping](#page-62-1).

only refer to a [ServiceInterface](#page-53-1). c*()*

*Class* **PortInterfaceToDataTypeMapping**

Mappings

[ngSet](#page-62-0)

*Class* **DataTypeMappingSet**

[DataTypeMappi](#page-62-0)

dataTypeM appingSet

<span id="page-62-2"></span>portInterfa

dataTypeM

modeRequ estTypeMa

ap

p

63 of 270

ce

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

the scope of a single PortInterface.

the level of ImplementationDataType.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

ModeRequestT

ypeMap

*Note* This meta-class represents the ability to associate a PortInterface with a

<span id="page-62-1"></span>DataTypeMappingSet. This association is needed for the generation of header files in

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceToDataType

[PortInterface](#page-245-0) 1 ref This represents the reference to the applicable PortInterface

<span id="page-62-0"></span>**Table 3.25: PortInterfaceToDataTypeMapping**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

**Table 3.26: DataTypeMappingSet**

— AUTOSAR CONFIDENTIAL —

[DataTypeMap](#page-63-1) \* aggr This is one particular association between an

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

1..\* ref This represents the reference to the applicable

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

Comment=Reserved for adaptive platform

Comment=Reserved for adaptive platform

dataTypemappingSet

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

*Class* **DataTypeMap**

*Base* ARObject

application DataType

implement ationDataT

ype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents the relationship between ApplicationDataType and its

1 ref This is the corresponding ApplicationDataType

ImplementationDataType.

1 ref This is the corresponding

**Table 3.27: DataTypeMap**

Please note that, according to [\[TPS\\_MANI\\_01007\]](#page-55-1), the [ServiceInterface](#page-53-1) becomes the single basis for both VFB-based and *external* (i.e. using communication

This concept is in stark contrast to the approach on the *AUTOSAR classic platform* where different model elements are used for the VFB-level ([PortInterface](#page-245-0)) and the

The usage of different model elements optimally supports the existence of different

In other words, design of communication on the network level may be subject to different design restrictions, e.g. keep the bus load caused by service discovery manage-

Opposed to that, designers on the VFB level may want to define interface granularity

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

network-level ([SystemSignal](#page-259-0), [ISignal](#page-239-0), and [ISignalIPdu](#page-241-0)).

granularity for VFB-based vs. network-based communication.

able by defining coarse-grained communication packages.

<span id="page-63-1"></span>implementing ImplementationDataType.

*Attribute Type Mul. Kind Note*

[ApplicationData](#page-22-2)

[Implementation](#page-33-0) [DataType](#page-33-0)

<span id="page-63-0"></span>**3.5 Service Interface Mapping**

[Type](#page-22-2)

networks) communication.

to achieve maximum reusability.

Identifiable

ARElement

PortInterface

ServiceInterfaceMapping

+interfaceMapping 0..\*

+sourceServiceInterface 1..\* +compositeServiceInterface 1

ServiceInterfaceMappingSet

ServiceInterface

**Figure 3.12: Modeling of the [ServiceInterfaceMapping](#page-67-1)**

<span id="page-64-0"></span>**[TPS\_MANI\_01002] Semantics of meta-class [ServiceInterfaceMapping](#page-67-1)** d In

• [ServiceInterface](#page-53-1)s explicitly designed for VFB-based communication and

• [ServiceInterface](#page-53-1)s explicitly designed for network-based communication

<span id="page-64-1"></span>**[TPS\_MANI\_01032] Usage of [ServiceInterfaceMapping](#page-67-1)** d The ability to apply a

• It is possible to derive a dedicated [AdaptiveApplicationSwComponentType](#page-20-0) that implements the mapping functionality. A [SwComponentPrototype](#page-251-0) derived from this so-called *facade* software-component would expose [PortPrototype](#page-246-0)s

Other [SwComponentPrototype](#page-251-0)s could then "connect" to the [PortProto](#page-246-0)[type](#page-246-0)s typed by [ServiceInterface](#page-53-1)s referenced in the role [sourceServi-](#page-67-2)

The [PortPrototype](#page-246-0) typed by the [ServiceInterface](#page-53-1) referenced in the role

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[compositeServiceInterface](#page-67-3) is used for external communication.

— AUTOSAR CONFIDENTIAL —

order to sort out a potentially different motivation between the definition of

• (fine-grained) [ServiceInterface](#page-53-1)s for the VFB-communication to

• (coarse-grained) [ServiceInterface](#page-53-1)s for network communication.

meta-class [ServiceInterfaceMapping](#page-67-1) is available to map

[ServiceInterfaceMapping](#page-67-1) can be used in two different ways:

for each of the [ServiceInterface](#page-53-1)s.

c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

[ceInterface](#page-67-2).

• It is also possible to configure the communication middleware to offer or require a service typed by the [ServiceInterface](#page-53-1) referenced in the role [composite-](#page-67-3)

A configuration of the relevant ids for this scenario is possible as part of the

Figure [3.13](#page-65-0) summarizes the idea behind the creation of a *facade* software-component. The latter is able to "bundle" the communication of different [PortPrototype](#page-246-0)s owned

In other words, elements event1 owned by SWC1 and event2 owned by SWC1 are combined into one [ServiceInterface](#page-53-1) used to type one [PortPrototype](#page-246-0) of the

From the communication-related outside point-of-view, SWC3 acts like a facade to the "inner structure" created by SWC1 and SWC2 that is, by way of the existence of SWC3,

R

R

**Figure 3.13: Concept of a facade software-component**

— AUTOSAR CONFIDENTIAL —

by potentially different [SwComponentType](#page-92-0)s for external communication.

Interface1 Event: event1

Event: event2 Interface3

SWC3

Event: event1, event2

P

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Interface2

<span id="page-65-0"></span>P

P

[ServiceInterface](#page-67-3).

Application Manifest.

*facade* software-component.

SWC1

SWC2

66 of 270

c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

abstracted away.

CompositeServiceInterface :ServiceInterface

+event +event

event2 : VariableDataPrototype

event1 : VariableDataPrototype

ServiceInterface1 : ServiceInterface

ServiceInterface2 : ServiceInterface

+sourceServiceInterface +sourceServiceInterface +compositeServiceInterface

ServiceInterfaceMapping :ServiceInterfaceMapping

implicit mapping

implicit mapping

<span id="page-66-1"></span>**Figure 3.14: Example for the application of a [ServiceInterfaceMapping](#page-67-1)**

<span id="page-66-0"></span>**[TPS\_MANI\_01022] Concept behind [ServiceInterfaceMapping](#page-67-1)** d The concept behind the definition of a [ServiceInterfaceMapping](#page-67-1) is that **all elements** of the [sourceServiceInterface](#page-67-2) are required to have a **counterpart of the same kind** ([ServiceInterface](#page-53-1).[event](#page-53-2), [ServiceInterface](#page-53-1).[field](#page-53-3), or [ServiceIn-](#page-53-1)

Please note that the creation of a [ServiceInterfaceMapping](#page-67-1) is considered an atomic step, it is unlikely that such a [ServiceInterfaceMapping](#page-67-1) is partially created

After all, there are mutually exclusive ways to specify the mapping, and any creator of a partial mapping of [ServiceInterface](#page-53-1)s could not be sure which of the alternatives apply for a specific pairing of one [ServiceInterface](#page-53-1) with another without already knowing the other [ServiceInterface](#page-53-1) (in which case the mapping can already be

Therefore, there is no need to set the lower multiplicity of the references to [Servi-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[terface](#page-53-1).[method](#page-53-4)) and with the identical [shortName](#page-248-2). c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

The regulation stated in [\[TPS\\_MANI\\_01022\]](#page-66-0) is exemplified in Figure [3.14.](#page-66-1)

event2 : VariableDataPrototype

event1 : VariableDataPrototype

+event +event

and then later finished by a different party.

completed).

67 of 270

[ceInterface](#page-53-1) to 0.

*Class* **ServiceInterfaceMapping**

**Tags:** atp.Status=draft

*Class* **ServiceInterfaceMappingSet**

Mapping

*Attribute Type Mul. Kind Note*

<span id="page-67-1"></span>Mapping

<span id="page-67-3"></span>composite ServiceInte rface

<span id="page-67-2"></span>sourceSer viceInterfa

elementMa pping

interfaceM apping

68 of 270

ce

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

composite of several other ServiceInterfaces.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Note* Specifies one ServiceInterfaceMapping that allows to define that a ServiceInterface is

[ServiceInterface](#page-53-1) 1 ref This represents the composite ServiceInterface.

[ServiceInterface](#page-53-1) 1..\* ref ServiceInterface that is mapped into the

**Table 3.28: ServiceInterfaceMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 3.29: ServiceInterfaceMappingSet**

<span id="page-67-0"></span>**[TPS\_MANI\_01003] Limitation of the applicability of [ServiceInterfaceMap](#page-67-1)[ping](#page-67-1)** d The applicability of the [ServiceInterfaceMapping](#page-67-1) is limited to cases where the [shortName](#page-248-2)s of the elements of the [compositeServiceInterface](#page-67-3) are **unique**

As already indicated, the meta-class [ServiceInterfaceMappingSet](#page-67-4) has been defined as a container for both [ServiceInterfaceMapping](#page-67-1)s as well as the [Servi-](#page-71-2)

— AUTOSAR CONFIDENTIAL —

in the context of the [compositeServiceInterface](#page-67-3). c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

[ceInterfaceElementMapping](#page-71-2) introduced in section [3.6.](#page-68-0)

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceMappingSets

\* aggr This represents the collection of

\* aggr This represents the collection of

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ServiceInterfaceMappingSet.

ServiceInterfaceElementMappings aggregated at

the ServiceInterfaceElementMappingSet

ServiceInterfaceMappings owned by the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* This meta-class represents the ability to aggregate a collection of

ServiceInterfaceElementMappings.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

[ServiceInterface](#page-71-2) [ElementMappin](#page-71-2)

[ServiceInterface](#page-67-1)

[Mapping](#page-67-1)

[g](#page-71-2)

**Tags:** atp.Status=draft

<span id="page-67-4"></span>**Tags:** atp.Status=draft

composite ServiceInterface.

ARElement

Identifiable

ServiceInterfaceElementMapping

ServiceInterfaceMappingSet

Identifiable

facade software-component or the configuration of the middleware.

<span id="page-68-0"></span>**3.6 Service Interface Element Mapping**

aggregate a [field](#page-53-3) with the [shortName](#page-248-2) field1.

+interfaceMapping 0..\* +elementMapping 0..\*

**Figure 3.15: Modeling of the [ServiceInterfaceMappingSet](#page-67-4)**

Note that the [ServiceInterfaceMapping](#page-67-1) is not an up-front association (by means

As stated in [\[TPS\\_MANI\\_01032\]](#page-64-1), the [ServiceInterfaceMapping](#page-67-1) allows for the derivation of a facade software-component or a proper configuration of the communi-

The compatibility between the [sourceServiceInterface](#page-67-2)s and the [composite-](#page-67-3)[ServiceInterface](#page-67-3) is achieved by an adequate transformation implemented in the

Thus, connecting [ServiceInterface](#page-53-1)s (or parts of them) via [ServiceInter](#page-67-1)[faceMapping](#page-67-1)s is not constrained by any compatibility rules apart from the ones stated

The existence of the [ServiceInterfaceMapping](#page-67-1) leaves the question about how [ServiceInterface](#page-53-1)s where elements have non-matching [shortName](#page-248-2) can be

The answer to this question is provided by the ability to create an element-wise map-

Figure [3.16](#page-69-0) provides an example of how such a mapping on element basis looks like. Note that, in this example, both ServiceInterface1 and ServiceInterface2

This configurations disqualifies the scenario from the application of the [ServiceIn](#page-67-1)[terfaceMapping](#page-67-1), as of [\[TPS\\_MANI\\_01003\]](#page-67-0). The element-wise mapping, however, is able to work around the existence of the [shortName](#page-248-2) field1 in both "source" [Ser-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

of [SwConnector](#page-251-1)s) between communication ends in the sense of section [3.4.2.](#page-55-0)

ServiceInterfaceMapping

cation middleware.

in [\[TPS\\_MANI\\_01022\]](#page-66-0).

<span id="page-68-1"></span>**3.6.1 Overview**

ping of elements of the same kind.

[viceInterface](#page-53-1)s quite nicely:

mapped.

• ServiceInterface1.field1 is mapped to CompositeServiceInter-

• ServiceInterface2.field1 is mapped to CompositeServiceInter-

event1 :VariableDataPrototype field1 :Field

 -- - -

-- - -

leftEvent :VariableDataPrototype

+event

EventMapping1 : ServiceInterfaceEventMapping

+sourceEvent

+targetEvent

+event

<span id="page-69-0"></span>-- - -

 -- - -

event2 :VariableDataPrototype field1 :Field method :ClientServerOperation

**Figure 3.16: Example for a mapping of elements of [ServiceInterface](#page-53-1)**

— AUTOSAR CONFIDENTIAL —

+event +field +method

The formal modeling of the individual mappings is described in section [3.6.](#page-68-0)

+sourceField

+targetField

FieldMapping2 : ServiceInterfaceFieldMapping

CompositeServiceInterface :ServiceInterface

+field

leftField :Field

+field

FieldMapping1 : ServiceInterfaceFieldMapping

+field

+sourceField

+targetField

rightField :Field method :ClientServerOperation

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

MethodMapping : ServiceInterfaceMethodMapping

+method

+targetMethod

+sourceMethod

face.leftField

face.rightField

rightEvent : VariableDataPrototype

+source

EventMapping2 : ServiceInterfaceEventMapping

+sourceEvent

70 of 270

+targetEvent

Please note that it is **not intended** to mix a mapping of [ServiceInterface](#page-53-1)s with a

In other words, as soon as a mapping between two [ServiceInterface](#page-53-1)s exists, it is not supported that a mapping between elements of the same pair of [ServiceInter-](#page-53-1)

**[constr\_1482] Mapping of service interfaces vs. mapping of service interface elements** d In order to establish a mapping between a given pair of [ServiceInter-](#page-53-1)

• the given pair of [ServiceInterface](#page-53-1)s is referenced by a [ServiceInter](#page-67-1)[faceMapping](#page-67-1), where one [ServiceInterface](#page-53-1) is referenced in the role [sourceServiceInterface](#page-67-2) and the other [ServiceInterface](#page-53-1) is referenced

**–** an [event](#page-53-2) aggregated by one of the given [ServiceInterface](#page-53-1)s is referenced by a [ServiceInterfaceEventMapping](#page-72-0) in the role [sourceEvent](#page-72-1) and one [event](#page-53-2)s aggregated by the other given [ServiceInterface](#page-53-1) is referenced by the same [ServiceInterfaceEventMapping](#page-72-0) in the role [tar-](#page-72-2)

**–** a [field](#page-53-3) aggregated by one of the given [ServiceInterface](#page-53-1)s is referenced by a [ServiceInterfaceFieldMapping](#page-74-0) in the role [sourceField](#page-74-1) and one [field](#page-53-3)s aggregated by the other given [ServiceInterface](#page-53-1) is referenced by the same [ServiceInterfaceFieldMapping](#page-74-0) in the role [tar-](#page-74-2)

**–** a [method](#page-53-4) aggregated by one of the given [ServiceInterface](#page-53-1)s is referenced by a [ServiceInterfaceMethodMapping](#page-76-0) in the role [sourceMethod](#page-76-1) and one [method](#page-53-4)s aggregated by the other given [ServiceInterface](#page-53-1) is referenced by the same [ServiceInter-](#page-76-0)

Of course, it is possible that the same [ServiceInterface](#page-53-1) is referenced by mappings to elements and mappings to entire [ServiceInterface](#page-53-1)s. The limitation formalized

A mapping between elements of [ServiceInterface](#page-53-1)s is modeled by means of a

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

subclass of the abstract meta-class [ServiceInterfaceElementMapping](#page-71-2).

[faceMethodMapping](#page-76-0) in the role [targetMethod](#page-76-2).

in [\[constr\\_1482\]](#page-70-0) always applies to a **pair** of [ServiceInterface](#page-53-1)s.

<span id="page-70-0"></span>[face](#page-53-1)s exists. This important restriction is formalized by [\[constr\\_1482\]](#page-70-0).

[face](#page-53-1)s, at most **one of** the following alternatives can exist:

in the role [compositeServiceInterface](#page-67-3).

[getEvent](#page-72-2).

[getField](#page-74-2).

c*()*

71 of 270

• an arbitrary mixture of the following options exists:

mapping of elements of a [ServiceInterface](#page-53-1).

*Class* **ServiceInterfaceElementMapping (abstract)**

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

<span id="page-71-2"></span>Mapping

[ceInterfaceElementMapping](#page-71-2)s.

of the [ServiceInterface](#page-53-1) to 0.

<span id="page-71-0"></span>**3.6.2 Service Interface Event Mapping**

that different party.

completed).

72 of 270

ServiceInterface.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

*Note* This abstract meta-class acts as base class for the mapping of specific elements of a

**Table 3.30: ServiceInterfaceElementMapping**

[ServiceInterfaceElementMapping](#page-71-2)s are aggregated by a [ServiceInter](#page-67-4)[faceMappingSet](#page-67-4) that – in principle – allows for an arbitrary grouping of [Servi-](#page-71-2)

Please note that the creation of a [ServiceInterfaceElementMapping](#page-71-2) is considered an atomic step, i.e. it is unlikely that such a [ServiceInterfaceElementMap](#page-71-2)[ping](#page-71-2) is partially created, handed over to a different party and then later finished by

After all, there are mutually exclusive ways to specify the mapping, and any creator of a partial mapping of [ServiceInterface](#page-53-1)s could not be sure which of the alternatives apply for a specific pairing of one [ServiceInterface](#page-53-1) with another without already knowing the other [ServiceInterface](#page-53-1) (in which case the mapping can already be

Therefore, there is no need to set the lower multiplicity of the references to elements

<span id="page-71-1"></span>**[TPS\_MANI\_01024] Semantics of [ServiceInterfaceEventMapping](#page-72-0)** d Metaclass [ServiceInterfaceEventMapping](#page-72-0) has the ability to map a [ServiceInter](#page-53-1)[face](#page-53-1).[event](#page-53-2) referenced in the role [sourceEvent](#page-72-1) explicitly to another [ServiceIn-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[terface](#page-53-1).[event](#page-53-2) referenced in the role [targetEvent](#page-72-2). c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

ServiceInterfaceEventMapping

ServiceInterfaceElementMapping

+elementMapping 0..\*

ServiceInterfaceMappingSet

<span id="page-72-0"></span>VariableDataPrototype

+sourceEvent 1 +targetEvent 1

**Figure 3.17: Modeling of the [ServiceInterfaceEventMapping](#page-72-0)**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

are mapped to each other by the ServiceInterfaceMapping.

*Note* This meta-class allows to define a mapping between events of ServiceInterfaces that

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceInterfaceElement](#page-71-2)

**Table 3.31: ServiceInterfaceEventMapping**

The explicit mapping implemented by [ServiceInterfaceEventMapping](#page-72-0) does **not**

— AUTOSAR CONFIDENTIAL —

1 ref Reference to an event that is contained in the source ServiceInterface.

1 ref Reference to an event that is contained in the composite ServiceInterface.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Class* **ServiceInterfaceEventMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

require equal [shortName](#page-248-2)s on both sides of the mapping.

Mapping

[Mapping](#page-71-2)

[ototype](#page-54-2)

[ototype](#page-54-2)

[VariableDataPr](#page-54-2)

[VariableDataPr](#page-54-2)

<span id="page-72-1"></span>sourceEve

<span id="page-72-2"></span>targetEven

nt

t

73 of 270

AutosarDataPrototype

ARElement

Identifiable

> CompositeServiceInterface : ServiceInterface

It is also possible to map a given [event](#page-53-2) of a given [ServiceInterface](#page-53-1) multiple times in different roles to the [ServiceInterface](#page-53-1) that aggregates the [targetEvent](#page-72-2), as

**Figure 3.18: Example for the application of a [ServiceInterfaceEventMapping](#page-72-0)**

Please note that the mapping of one [sourceEvent](#page-72-1) to different [targetEvent](#page-72-2)s does

It only means that the [sourceEvent](#page-72-1) will be used in different roles, as specified in the deployment. For more explanation, please find an example of how the role-based

<span id="page-73-1"></span>**[TPS\_MANI\_01025] Semantics of [ServiceInterfaceFieldMapping](#page-74-0)** d Metaclass [ServiceInterfaceFieldMapping](#page-74-0) has the ability to map a [ServiceInter](#page-53-1)[face](#page-53-1).[field](#page-53-3) referenced in the role [sourceField](#page-74-1) explicitly to another [ServiceIn-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[terface](#page-53-1).[field](#page-53-3) referenced in the role [targetField](#page-74-2). c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

ServiceInterfaceEventMapping1 : ServiceInterfaceEventMapping

<span id="page-73-2"></span>+sourceEvent +targetEvent

mapping of elements of [ServiceInterface](#page-53-1)s works in Figure [A.5.](#page-203-1)

ServiceInterfaceEventMapping2 : ServiceInterfaceEventMapping +sourceEvent +targetEvent

> event11 : VariableDataPrototype

> event10 : VariableDataPrototype

+event

+event

exemplified by Figure [3.18.](#page-73-2)

**not** represent a *fan-out* of any kind.

<span id="page-73-0"></span>**3.6.3 Service Interface Field Mapping**

ServiceInterface1 : ServiceInterface

event1 : VariableDataPrototype

+event

ServiceInterfaceFieldMapping

ServiceInterfaceElementMapping

+elementMapping 0..\*

ServiceInterfaceMappingSet

Field

<span id="page-74-0"></span>+ hasGetter :Boolean + hasNotifier :Boolean + hasSetter :Boolean

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

*Note* This meta-class allows to define a mapping between fields of ServiceInterfaces that

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceInterfaceElement](#page-71-2)

<span id="page-74-2"></span>targetField [Field](#page-54-1) 1 ref Reference to a field that is contained in the

**Table 3.32: ServiceInterfaceFieldMapping**

The explicit mapping implemented by [ServiceInterfaceFieldMapping](#page-74-0) does **not**

— AUTOSAR CONFIDENTIAL —

[Field](#page-54-1) 1 ref Reference to a field that is contained in the source ServiceInterface.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

composite ServiceInterface.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

are mapped to each other by the ServiceInterfaceMapping.

*Class* **ServiceInterfaceFieldMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

require equal [shortName](#page-248-2)s on both sides of the mapping.

Mapping

[Mapping](#page-71-2)

<span id="page-74-1"></span>sourceFiel

d

75 of 270

**Figure 3.19: Modeling of the [ServiceInterfaceFieldMapping](#page-74-0)**

+sourceField 1 +targetField 1

AutosarDataPrototype

ARElement

Identifiable

> CompositeServiceInterface : ServiceInterface

It is also possible to map a given [field](#page-53-3) of a given [ServiceInterface](#page-53-1) multiple times in different roles to the [ServiceInterface](#page-53-1) that aggregates the [targetField](#page-74-2), as

**Figure 3.20: Example for the application of a [ServiceInterfaceFieldMapping](#page-74-0)**

Please note that the mapping of one [sourceField](#page-74-1) to different [targetField](#page-74-2)s does

It only means that the [sourceField](#page-74-1) will be used in different roles, as specified in the deployment. For more explanation, please find an example of how the role-based

<span id="page-75-1"></span>**[TPS\_MANI\_01026] Semantics of [ServiceInterfaceMethodMapping](#page-76-0)** d Metaclass [ServiceInterfaceMethodMapping](#page-76-0) has the ability to map a [ServiceIn](#page-53-1)[terface](#page-53-1).[method](#page-53-4) referenced in the role [sourceMethod](#page-76-1) explicitly to another [Servi](#page-53-1)[ceInterface](#page-53-1).[method](#page-53-4) referenced in the role [targetMethod](#page-76-2). c*[\(RS\\_MANI\\_00017\)](#page-13-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

field11 :Field

+field

+field

field1 :Field field10 :Field

+targetField +sourceField

ServiceInterfaceFieldMapping1 : ServiceInterfaceFieldMapping

<span id="page-75-2"></span>ServiceInterfaceFieldMapping2 : ServiceInterfaceFieldMapping +targetField +sourceField

mapping of elements of [ServiceInterface](#page-53-1)s works in Figure [A.5.](#page-203-1)

exemplified by Figure [3.20.](#page-75-2)

**not** represent a *fan-out* of any kind.

<span id="page-75-0"></span>**3.6.4 Service Interface Method Mapping**

ServiceInterface1 : ServiceInterface

+field

ServiceInterfaceMethodMapping

ServiceInterfaceElementMapping

+elementMapping 0..\*

ServiceInterfaceMappingSet

<span id="page-76-0"></span>ClientServerOperation

+sourceMethod 1 +targetMethod 1

**Figure 3.21: Modeling of the [ServiceInterfaceMethodMapping](#page-76-0)**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

*Note* This meta-class allows to define a mapping between methods of ServiceInterfaces that are mapped to each other by the ServiceInterfaceMapping.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceInterfaceElement](#page-71-2)

**Table 3.33: ServiceInterfaceMethodMapping**

The explicit mapping implemented by [ServiceInterfaceMethodMapping](#page-76-0) does

— AUTOSAR CONFIDENTIAL —

**not** require equal [shortName](#page-248-2)s on both sides of the mapping.

*Class* **ServiceInterfaceMethodMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Mapping

[Mapping](#page-71-2)

[eration](#page-55-3)

[eration](#page-55-3)

[ClientServerOp](#page-55-3)

[ClientServerOp](#page-55-3)

<span id="page-76-1"></span>sourceMet hod

<span id="page-76-2"></span>targetMeth

od

77 of 270

AtpStructureElement Identifiable

1 ref Reference to a method that is contained in the

1 ref Reference to a method that is contained in the composite ServiceInterface.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

source ServiceInterface.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ARElement

Identifiable

> CompositeServiceInterface : ServiceInterface

It is also possible to map a given [method](#page-53-4) of a given [ServiceInterface](#page-53-1) multiple times in different roles to the [ServiceInterface](#page-53-1) that aggregates the [target-](#page-76-2)

**Figure 3.22: Example for the application of a [ServiceInterfaceMethodMapping](#page-76-0)**

Please note that the mapping of one sourceMethod to different targetMethods

It only means that the sourceMethod will be used in different roles, as specified in the deployment. For more explanation, please find an example of how the role-based

<span id="page-77-1"></span>**[TPS\_MANI\_01058] Ability to create a mapping of [ApplicationError](#page-59-0)s aggregated in the role [possibleError](#page-53-5)** d Apart from the "first-class citizen" of a [Ser](#page-53-1)[viceInterface](#page-53-1), i.e. [event](#page-53-2), [method](#page-53-4), and [field](#page-53-3), there is also the ability to create a mapping of [ApplicationError](#page-59-0)s aggregated in the role [possibleError](#page-53-5). c

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

method11 : ClientServerOperation

method10 : ClientServerOperation +method

+method

ServicInterfaceMethodMapping1 : ServiceInterfaceMethodMapping

+sourceMethod +targetMethod

ServicInterfaceMethodMapping2 : ServiceInterfaceMethodMapping

mapping of elements of [ServiceInterface](#page-53-1)s works in Figure [A.5.](#page-203-1)

<span id="page-77-0"></span>**3.6.5 Service Interface Application Error Mapping**

<span id="page-77-2"></span>+targetMethod +sourceMethod

[Method](#page-76-2), as exemplified by Figure [3.22.](#page-77-2)

does **not** represent a *fan-out* of any kind.

ServiceInterface1 : ServiceInterface

method1 : ClientServerOperation

*[\(RS\\_MANI\\_00017\)](#page-13-2)*

78 of 270

+method

ARElement

Identifiable

Identifiable

ServiceInterfaceMappingSet

ServiceInterfaceElementMapping

+elementMapping 0..\*

ServiceInterfaceApplicationErrorMapping

<span id="page-78-0"></span>ApplicationError

ServiceInterfaces that are mapped to each other by the ServiceInterfaceMapping.

[ApplicationError](#page-59-0) 1 ref This reference represents the source end of the

[ApplicationError](#page-59-0) 1 ref This reference represents the target end of the

ApplicationError mapping.

ApplicationError mapping

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

Comment=Reserved for adaptive platform

Comment=Reserved for adaptive platform

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ errorCode :Integer

**Figure 3.23: Modeling of the [ServiceInterfaceApplicationErrorMapping](#page-78-0)**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ServiceInterface

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceInterfaceElement](#page-71-2)

**Table 3.34: ServiceInterfaceApplicationErrorMapping**

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class allows to define a mapping between possibleErrors of

*Class* **ServiceInterfaceApplicationErrorMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Mapping

[Mapping](#page-71-2)

sourcePos sibleError

targetPossi bleError

79 of 270

+sourcePossibleError 1 +targetPossibleError 1

<span id="page-79-0"></span>**3.7 Communication Endpoint for Application**

As mentioned in [\[TPS\\_MANI\\_01007\]](#page-55-1) the [ServiceInterface](#page-53-1) is a model element

More specifically, it is used to define a *class* of service communication that can be used

In other words, it is possible to define model-elements that represent a concrete service communication endpoint for service communication, typed by a [ServiceInterface](#page-53-1).

This concrete model-element can directly be taken over from the *AUTOSAR classic platform*: the [PortPrototype](#page-246-0). Specifically, the *AUTOSAR adaptive platform* utilizes

The service-oriented communication does **not** support the concept of a communication endpoint that is both required and provided. This motivates the existence of [\[con-](#page-79-4)

**[constr\_1473] No support for PRPortPrototype** d A [ServiceInterface](#page-53-1) shall not be referenced by a PRPortPrototype in the role providedRequiredInter-

<span id="page-79-2"></span>**[TPS\_MANI\_01039] Representation of provided service** d A **provided service** shall be modeled by means of an [PPortPrototype](#page-245-1) that is typed by a [ServiceInter-](#page-53-1)

<span id="page-79-3"></span>**[TPS\_MANI\_01040] Representation of required service** d A **required service** shall be modeled by means of an [RPortPrototype](#page-248-3) that is typed by a [ServiceInter-](#page-53-1)

Please note that the utilization of service discovery on the *AUTOSAR adaptive platform*

As a consequence, it is in general not possible to use [AssemblySwConnector](#page-236-3)s to model a pre-defined relation between two communication endpoints modeled as

Independent of the issue described above, it is still necessary to provide means for

• The [PortPrototype](#page-246-0) itself (i.e. as a whole) may need to be customized, independently of the kind or number of elements aggregated by the corresponding

• The usage of elements of the corresponding [ServiceInterface](#page-53-1) may need to be configured for a given [PortPrototype](#page-246-0). This aspect is discussed in sec-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

For more background regarding the rationale of [\[constr\\_1473\]](#page-79-4), please refer to [\[1\]](#page-6-0).

means that opposite communication ends **are by design not known upfront**.

[ServiceInterface](#page-53-1). This aspect is discussed in section [3.7.2.](#page-80-0)

configuration of a given [PortPrototype](#page-246-0) on different levels:

as a *type* for the creation of concrete service communication endpoints.

[PPortPrototype](#page-245-1) as well as the corresponding [RPortPrototype](#page-248-3).

<span id="page-79-1"></span>**3.7.1 Overview**

<span id="page-79-4"></span>[str\\_1473\]](#page-79-4).

face. c*()*

[face](#page-53-1). c*[\(RS\\_MANI\\_00002\)](#page-12-3)*

[face](#page-53-1). c*[\(RS\\_MANI\\_00002\)](#page-12-3)*

[PortPrototype](#page-246-0)s.

tion [3.7.3.](#page-82-0)

80 of 270

related to service communication.

<span id="page-80-0"></span>**3.7.2 Port Prototype Props**

[Props](#page-81-1), sketched in Figure [3.24.](#page-81-2)

role [portPrototypeProps](#page-247-0). c*()*

"multiple-instantiation semantics".

else as a search for a specific ID.

[tiationBehavior](#page-81-3) is warranted.

81 of 270

id results in just a single offer. c*[\(RS\\_MANI\\_00002\)](#page-12-3)*

<span id="page-80-2"></span>*[\(RS\\_MANI\\_00002\)](#page-12-3)*

As mentioned before, in some cases a qualification of the semantics of [PortProto](#page-246-0)[type](#page-246-0)s is necessary. For this purpose, AUTOSAR typically defines a *props* class of

In particular, [PortPrototype](#page-246-0) aggregates the abstract meta-class [PortPrototype-](#page-81-0)[Props](#page-81-0), that in turn starts an inheritance tree of derived meta-classes that have the

One example for this approach is the definition of the meta-class [RPortPrototype-](#page-81-1)

<span id="page-80-3"></span>**[constr\_3359] [RPortPrototypeProps](#page-81-1) are related only to [RPortPrototype](#page-248-3)s** d The [RPortPrototypeProps](#page-81-1) shall be aggregated only by a [RPortPrototype](#page-248-3) in the

<span id="page-80-1"></span>**[TPS\_MANI\_01052] Semantics of [RPortPrototypeProps](#page-81-1).[portInstantia](#page-81-3)[tionBehavior](#page-81-3)** d The attribute [RPortPrototypeProps](#page-81-1).[portInstantiationBe](#page-81-3)[havior](#page-81-3) adds the ability to define whether a given [RPortPrototype](#page-248-3) can have a

This means that the [RPortPrototype](#page-248-3) exists only as a single model-element but can have a collection-semantics in the implementation of the software-component. c

**[TPS\_MANI\_01057] Semantics of [RPortPrototypeProps](#page-81-1).[searchBehavior](#page-81-4)** d The value of the attribute [RPortPrototypeProps](#page-81-1).[searchBehavior](#page-81-4) clarifies whether the search for a corresponding offer shall be done as a search for "any" or

Typically, a search for "any" results in a collection of offers while the search for a given

Please note that a search for "any" does not necessarily mean that [\[TPS\\_MANI\\_01052\]](#page-80-1)

Even if a search for "any" is executed it may still be intended to select just a **single offer** from the result of the search. Therefore, the simultaneous existence of [RPort-](#page-81-1)[PrototypeProps](#page-81-1).[searchBehavior](#page-81-4) and [RPortPrototypeProps](#page-81-1).[portInstan-](#page-81-3)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

applies, i.e. that the [RPortPrototype](#page-248-3) is supposed to assume array semantics.

some kind. The same approach applies in this situation as well.

ability to qualify sub-classes of [PortPrototype](#page-246-0) accordingly.

RPortPrototypeProps + portInstantiationBehavior :PortInstantiationBehaviorEnum [0..1]

0..1 attr This attribute specifies how many proxy instances may be created at this RPort.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 attr This attribute is used to specify the search

behavior.

**Table 3.36: RPortPrototypeProps**

— AUTOSAR CONFIDENTIAL —

«enumeration» SearchBehaviorEnum searchForAny searchForId

PortPrototypeProps

+ searchBehavior :SearchBehaviorEnum [0..1]

«enumeration» PortInstantiationBehaviorEnum

<span id="page-81-2"></span>**Figure 3.24: Modeling of the [RPortPrototypeProps](#page-81-1) for [RPortPrototype](#page-248-3)**

*Note* This meta-class represents the ability to define a further qualification of semantics of

<span id="page-81-1"></span>**Table 3.35: PortPrototypeProps**

<span id="page-81-0"></span> single multiple

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

+portPrototypeProps

0..1

AtpBlueprintable AtpPrototype

PortPrototype

AbstractRequiredPortPrototype

RPortPrototype

*Class* **PortPrototypeProps (abstract)**

sub-classes of PortPrototype.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Base* ARObject

<span id="page-81-3"></span>portInstanti ationBehav

<span id="page-81-4"></span>searchBeh avior

82 of 270

ior

*Class* **RPortPrototypeProps**

*Note* PortPrototypeProps for a RPort.

[PortInstantiation](#page-82-2) [BehaviorEnum](#page-82-2)

[SearchBehavior](#page-82-3)

[Enum](#page-82-3)

**Tags:** atp.Status=draft *Base* ARObject, [PortPrototypeProps](#page-81-0)

*Attribute Type Mul. Kind Note*

*Enumeration* **PortInstantiationBehaviorEnum**

<span id="page-82-2"></span>PortPrototype.

*Literal Description*

*Enumeration* **SearchBehaviorEnum**

*Literal Description*

<span id="page-82-0"></span>**3.7.3 Port Prototype ComSpec**

are described in this chapter.

83 of 270

searchFor Any

**Tags:** atp.Status=draft

multiple Multiple proxy instances may be created at this port.

**Tags:** atp.EnumerationValue=1 single A single proxy instance is created at this port

**Tags:** atp.EnumerationValue=0

application's point of view.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

This value represents the intention to search for "any"

searchForId This value represents the intention to search for a dedicated Id.

*Note* This enumeration describes different option for the instantiation behavior of a

<span id="page-82-3"></span>**Table 3.37: PortInstantiationBehaviorEnum**

*Note* This meta-class allows for the definition of a dedicated search behavior from the

**Table 3.38: SearchBehaviorEnum**

<span id="page-82-1"></span>**[TPS\_MANI\_01053] Usage of ComSpecs on the** *AUTOSAR adaptive platform* d The aspect of further qualification of elements of the [ServiceInterface](#page-53-1) used to type given [PortPrototype](#page-246-0) is implemented by means of ComSpecs, i.e. specific sub-

However, the support for ComSpecs on the *AUTOSAR adaptive platform* only covers a

The details about supported attributes of either a [RPortComSpec](#page-247-1) or [PPortComSpec](#page-245-2)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

classes of the abstract meta-classes [RPortComSpec](#page-247-1) and [PPortComSpec](#page-245-2).

**limited selection** of attributes of a specific ComSpec. c*[\(RS\\_MANI\\_00002\)](#page-12-3)*

Describable

0..\* +transformationComSpecProps

.

TransformationComSpecProps

<span id="page-83-0"></span>**3.7.3.1 Queue Length**

AutosarDataPrototype VariableDataPrototype

[dReceiverComSpec](#page-84-0).[queueLength](#page-84-1). c*()*

It is necessary to provide means to configure the queue length of the reception of an [event](#page-53-2) on a case-by-case basis. In other words, even two "adjacent" [event](#page-53-2)s within

<span id="page-83-2"></span>**[TPS\_MANI\_01054] Definition of the queue length of an [event](#page-53-2)** d The definition of the queue length of an [event](#page-53-2) shall be modeled by means of the attribute [Queue-](#page-84-0)

PortPrototype

the same [RPortPrototype](#page-248-3) may need a different handling of the queue length.

RPortComSpec

+requiredComSpec 0..\*

AbstractRequiredPortPrototype

«atpVariation»

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Receiver-specific communication attributes (RPortPrototype typed by

+dataElement

1

*Class* **ReceiverComSpec (abstract)**

*Base* ARObject, [RPortComSpec](#page-247-1)

84 of 270

<span id="page-83-1"></span>SenderReceiverInterface).

*Attribute Type Mul. Kind Note*

ReceiverComSpec

QueuedReceiverComSpec + queueLength :PositiveInteger

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ maxNoNewOrRepeatedData :PositiveInteger [0..1] + syncCounterInit :PositiveInteger [0..1]

+ maxDeltaCounterInit :PositiveInteger [0..1] + usesEndToEndProtection :Boolean [0..1]

**Figure 3.25: Modeling of the [queueLength](#page-84-1) on the** *AUTOSAR adaptive platform*

1 ref Data element these attributes belong to.

values 2 and 3, but not 4.

increments the tolerance by 1.

behavior of a received counter.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

PositiveInteger 0..1 attr The maximum amount of missing or repeated

PositiveInteger 0..1 attr Number of Data required for validating the

\* aggr This references the

Boolean 0..1 attr This indicates whether the corresponding

<span id="page-84-0"></span>**Table 3.39: ReceiverComSpec**

PositiveInteger 1 attr Length of queue for received events.

**Table 3.40: QueuedReceiverComSpec**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Note* Communication attributes specific to queued receiving.

*Base* ARObject, [RPortComSpec,](#page-247-1) [ReceiverComSpec](#page-83-1)

*Attribute Type Mul. Kind Note*

protection.

values of two consecutively received valid Data, i.e. how many subsequent lost data is accepted. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with

Note that if the receiver does not receive new Data

at a consecutive read, then the receiver

**Tags:** vh.latestBindingTime=preCompileTime

under normal communication conditions.

Data which the receiver does not expect to exceed

consistency of the counter that shall be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected

TransformationComSpecProps which define port-specific configuration for data transformation.

dataElement shall be transmitted using end-to-end

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

PositiveInteger 0..1 attr Initial maximum allowed gap between two counter

dataEleme

maxDeltaC ounterInit

maxNoNe wOrRepea tedData

syncCount erInit

transforma tionComSp ecProps

usesEndT oEndProte ction

<span id="page-84-1"></span>queueLeng

th

85 of 270

[VariableDataPr](#page-54-2)

Transformation ComSpecProps

*Class* **QueuedReceiverComSpec**

[ototype](#page-54-2)

nt

RPortPrototypeProps + portInstantiationBehavior :PortInstantiationBehaviorEnum [0..1]

PortPrototypeProps

+ searchBehavior :SearchBehaviorEnum [0..1]

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+instanceIdProps

0..1

<span id="page-85-0"></span>**3.7.4 Transport Layer Independent InstanceId**

AtpPrototype

PortInterface

ARElement

TransportLayerIndependentInstanceId

+instanceId 0..\*

ServiceInterface

[ceInterface](#page-86-1). c*[\(RS\\_MANI\\_00011\)](#page-13-3)*

«isOfType»

TransportLayerIndependentIdCollectionSet

+ instanceId :String

+serviceInterface 1

[dentInstanceId](#page-86-0). c*()*

86 of 270

[PortPrototype](#page-246-0)s.

element as well.

the Instance Identifier.

The usage of a [PortPrototype](#page-246-0) is one way to define a service communication endpoint as described in chapter [3.7.1.](#page-79-1) But as an alternative there is also the possibility to define a communication endpoint without the usage of software-components and

The [TransportLayerIndependentInstanceId](#page-86-0) represents to some extent a "port without the software-component". For this reason it contains similar configuration properties as a [PortPrototype](#page-246-0) and therefore aggregates the [PortPrototypeProps](#page-81-0)

Such a transport layer independent [TransportLayerIndependentInstanceId](#page-86-0) can be used in the ara::com proxy class resp. skeleton class generation to define

**Figure 3.26: Transport Layer Independent InstanceId**

<span id="page-85-1"></span>**[TPS\_MANI\_03100] Transport layer independent [TransportLayerIndepen](#page-86-0)[dentInstanceId](#page-86-0)s** d The [TransportLayerIndependentInstanceId](#page-86-0) represents a Service Instance of the [ServiceInterface](#page-53-1) that is referenced in the role [servi-](#page-86-1)

<span id="page-85-2"></span>**[constr\_3358] Usage of [PortPrototype](#page-246-0) and [TransportLayerIndependentIn](#page-86-0)[stanceId](#page-86-0) to define the same Service Instance is not allowed** d A provided or required service shall be modeled either by a [PortPrototype](#page-246-0) as defined by [\[TPS\\_MANI\\_01039\]](#page-79-2) and [\[TPS\\_MANI\\_01040\]](#page-79-3) or by a [TransportLayerIndepen-](#page-86-0)

*Class* **TransportLayerIndependentIdCollectionSet**

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Class* **TransportLayerIndependentInstanceId**

*Note* Collection of transport layer independent ServiceInstanceIds.

InstanceId

CollectionSets

[ndependentInst](#page-86-0)

instanceId [TransportLayerI](#page-86-0)

[anceId](#page-86-0)

InstanceId

[Referrable](#page-248-0)

[ops](#page-81-0)

[PortPrototypePr](#page-81-0)

<span id="page-86-2"></span>instanceId Props

<span id="page-86-1"></span>serviceInte rface

87 of 270

Instance Identifier.

PortPrototype name.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransportLayerIndependentService

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 3.41: TransportLayerIndependentIdCollectionSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransportLayerIndependentService

*Note* This element defines a transport layer independent ServiceInstanceId that can be

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) MultilanguageReferrable,

instanceId String 1 attr This attribute defines a transport layer

used in the ara::com proxy class resp. skeleton class generation to define the

Please note that this ServiceInstanceId is an alternative to the fully qualified

element.

[ServiceInterface](#page-53-1) 1 tref Reference to the ServiceInterface that is

**Table 3.42: TransportLayerIndependentInstanceId**

Please note that examples in chapter [A.4](#page-206-0) are showing the usage and binding of

— AUTOSAR CONFIDENTIAL —

<span id="page-86-3"></span>[TransportLayerIndependentInstanceId](#page-86-0) to a transport layer.

**Tags:** atp.Status=draft; atp.recommendedPackage=TransportLayerIndependentId

\* aggr Transport Layer independent ServiceInstanceId.

independent ServiceInstanceId.

alternative to a PortPrototype in case that a component model is not used. It contains the same configuration properties as a PortPrototype and therefore aggregates the PortPrototypeProps

TransportLayerIndependentInstanceId.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr TransportLayerIndependentInstanceId is an

**Tags:** atp.Status=draft

**Stereotypes:** isOfType **Tags:** atp.Status=draft

instantiated with the

<span id="page-86-0"></span>**Tags:** atp.Status=draft

**[constr\_3360] [RPortPrototypeProps](#page-81-1) are related only to [TransportLay](#page-86-0)[erIndependentInstanceId](#page-86-0)s representing a consumer Service Instance** d The [RPortPrototypeProps](#page-81-1) shall only be aggregated by a [TransportLayerIndepen](#page-86-0)[dentInstanceId](#page-86-0) in the role [instanceIdProps](#page-86-2) that represents a consumer Service

This section contains the description of the formal modeling of the concept of an "application" itself. For this purpose, the meta-class [AdaptiveAutosarApplication](#page-87-2)

**[TPS\_MANI\_01008] Semantics of [AdaptiveAutosarApplication](#page-87-2)** d Meta-class [AdaptiveAutosarApplication](#page-87-2) represents the unit of distribution of application software for the adaptive platform towards an integration step, i.e. application software developers shall pass the results of their work in the form of an [AdaptiveAu-](#page-87-2)

*Note* This element describes a collection of executables that forms an Adaptive AUTOSAR

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-87-3"></span>version String 0..1 attr Version of the Adaptive Autosar Application

<span id="page-87-4"></span>executable [Executable](#page-89-1) 1..\* ref Reference to executables that are contained in the

**Table 3.43: AdaptiveAutosarApplication**

— AUTOSAR CONFIDENTIAL —

<span id="page-87-2"></span>Application. This corresponds to the definition of Application in SWS Execution

**Tags:** atp.Status=draft; atp.recommendedPackage=AdaptiveAutosarApplications

Adaptive Autosar Application.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

[tosarApplication](#page-87-2) to the integration workflow. c*[\(RS\\_MANI\\_00001\)](#page-12-4)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

Instance. c*()*

<span id="page-87-1"></span>has been created.

88 of 270

<span id="page-87-0"></span>**3.8 Adaptive AUTOSAR Application**

*Class* **AdaptiveAutosarApplication**

Management.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

ARElement

ARElement

AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

AdaptiveAutosarApplication

Executable

+executable 1..\*

RootSwComponentPrototype

«isOfType»

1 {redefines atpType}

SwComponentType

**Figure 3.27: Modeling of the [AdaptiveAutosarApplication](#page-87-2) and [Executable](#page-89-1)**

In general, an [AdaptiveAutosarApplication](#page-87-2) may not be limited to the actual application level (i.e. conceptually located *above* the middleware), it is also supported to define an [AdaptiveAutosarApplication](#page-87-2) that actually represents a part of the

A possible example for this kind of application could be a Diagnostic Manager (DM).

<span id="page-88-0"></span>**[TPS\_MANI\_01009] Standardized values of [AdaptiveAutosarApplica](#page-87-2)[tion](#page-87-2).[category](#page-243-0)** d The following values of attribute [AdaptiveAutosarApplica-](#page-87-2)

• APPLICATION\_LEVEL: the [AdaptiveAutosarApplication](#page-87-2) represents software on the application level (i.e. conceptually located *above* the middleware).

<span id="page-88-1"></span>• PLATFORM\_LEVEL: the [AdaptiveAutosarApplication](#page-87-2) represents software on the platform level (i.e. conceptually located *on the level of* the middleware).

Both the meta-class [AdaptiveAutosarApplication](#page-87-2) and the meta-class [Exe-](#page-89-1)

The format and content of these version specifications is not constrained by the AUTOSAR standard, i.e the content of attribute [version](#page-87-3) can be defined in custom

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+rootSwComponentPrototype 0..1

+applicationType

concrete implementation of an *AUTOSAR adaptive platform*.

[tion](#page-87-2).[category](#page-243-0) are standardized by AUTOSAR:

[cutable](#page-89-1) provide the ability to define a [version](#page-87-3).

c*[\(RS\\_MANI\\_00001\)](#page-12-4)*

89 of 270

+ version :String [0..1]

+ version :String [0..1]

ways and the AUTOSAR standard does **not** make any assumptions on how different

**Tags:** atp.Status=draft; atp.recommendedPackage=Executables *Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module

TimeValue 0..1 attr This attribute describes the minimum timer

by the Executable.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Executable.

**Table 3.44: Executable**

Each [AdaptiveAutosarApplication](#page-87-2) can refer to 1..\* [Executable](#page-89-1)s. For practical purposes, this relation can be translated to "[AdaptiveAutosarApplication](#page-87-2)

In contrast to a potential modeling of this relation as an aggregation, however, the reference-based approach supports the existence of the same [Executable](#page-89-1) in the collection [AdaptiveAutosarApplication](#page-87-2).[executable](#page-87-4) of several [AdaptiveAu-](#page-87-2)

**[TPS\_MANI\_01010] Root element for a hierarchical software-component** d [Executable](#page-89-1) aggregates meta-class [RootSwComponentPrototype](#page-92-1) in the role [rootSwComponentPrototype](#page-89-2) to provide a root element for an arbitrarily nested hierarchy of software-components represented by the reference [RootSwComponent-](#page-92-1)

Please note that the aggregation of [RootSwComponentPrototype](#page-92-1) by [Executable](#page-89-1) is the basis for the applicability of an instanceRef reference into the hierarchy

— AUTOSAR CONFIDENTIAL —

of software-components that represent the functionality of the [Executable](#page-89-1).

and/or platform implementation.

0..1 aggr This represents the root SwCompositionPrototype

contrast to a direct reference of a

0..1 ref Reference to a set of serialization properties that are defined for ServiceInterfaces of the

resolution (TimeValue of one tick) that is required

of the Executable. This aggregation is required (in

SwComponentType) in order to support the definition of instanceRefs in Executable context.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

values of [version](#page-87-3) are compared to each other.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

version String 0..1 attr Version of the executable.

[Prototype](#page-92-1).[applicationType](#page-92-2). c*[\(RS\\_MANI\\_00004\)](#page-12-5)*

*Note* This meta-class represents an executable program.

<span id="page-89-1"></span>PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

[RootSwCompon](#page-92-1) [entPrototype](#page-92-1)

[Transformation](#page-95-1) [PropsToService](#page-95-1) [InterfaceMappin](#page-95-1)

[gSet](#page-95-1)

consists of 1..\* [Executable](#page-89-1)s".

<span id="page-89-0"></span>[tosarApplication](#page-87-2)s.

90 of 270

*Class* **Executable**

minimumTi merGranul arity

<span id="page-89-2"></span>rootSwCo mponentPr ototype

transforma tionPropsT oServiceInt erfaceMap pingSet

This modeling approach is similar to the modeling of a [System](#page-257-0) on the *AUTOSAR*

<span id="page-90-0"></span>**[TPS\_MANI\_03056] Optionality of [Executable](#page-89-1).[rootSwComponentPrototype](#page-89-2)** d The aggregation [Executable](#page-89-1).[rootSwComponentPrototype](#page-89-2) has been made optional in order to support the implementation of *platform modules* that do not utilize any service oriented communication and don't require any further formalization. c

**[constr\_1492] [SwComponentType](#page-92-0) referenced as [Executable](#page-89-1).[rootSwCompo](#page-89-2)[nentPrototype](#page-89-2).[applicationType](#page-92-2)** d Any [SwComponentType](#page-92-0) referenced in the role [Executable](#page-89-1).[rootSwComponentPrototype](#page-89-2).[applicationType](#page-92-2), or used to type a [SwComponentPrototype](#page-251-0) nested inside the [SwComponentType](#page-92-0) referenced in the role [Executable](#page-89-1).[rootSwComponentPrototype](#page-89-2).[applicationType](#page-92-2) shall **only** be either a [CompositionSwComponentType](#page-93-0) or an [AdaptiveApplication-](#page-20-0)

The example depicted in Figure [3.28](#page-91-0) exemplifies the statement of [\[constr\\_1492\]](#page-90-1). The example shows a component hierarchy that consists of [SwComponentPrototype](#page-251-0)s that are excursively typed by either a [CompositionSwComponentType](#page-93-0) or an [Adap-](#page-20-0)

While the left part of Figure [3.28](#page-91-0) resembles the modeling in the meta-model, the right part uses a simplified notation to give an idea how the nested definition of software-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*classic platform*.

<span id="page-90-1"></span>*[\(RS\\_MANI\\_00023\)](#page-13-4)*

[SwComponentType](#page-20-0). c*()*

components could look like.

91 of 270

[tiveApplicationSwComponentType](#page-20-0).

Executable

RootSwComponent Prototype

[Type](#page-92-2).

foreseen.

92 of 270

tion of the program.

rootSwComponentPrototype

applicationType

*classic platform*) way less subject to a strict separation.

CompositionSwComponentType

P R

R

R R R P

<span id="page-91-0"></span>**Figure 3.28: Example of the possible structure of an [Executable](#page-89-1)**

An obvious consequence of [\[constr\\_1492\]](#page-90-1) is that no software-component that could be used on the *AUTOSAR classic platform* is allowed on the *AUTOSAR adaptive platform*, i.e. in the context of a [Executable](#page-89-1).[rootSwComponentPrototype](#page-89-2).[application-](#page-92-2)

Software-components on the *AUTOSAR adaptive platform* are mainly defined by their interaction with the outside world by means of [PortPrototype](#page-246-0)s typed by [Servi](#page-53-1)[ceInterface](#page-53-1)s. The definition of an internal behavior, with a minor exception, is not

This lack of internal structure, in combination with decisions made regarding the scope of the generation of header files, leads to a situation where the implementation of a software component in source code is (in comparison to the situation on the *AUTOSAR*

In other words, there is no real motivation to implement software-components separately from each other. It would be possible, although not encouraged, to implement all software-components of a given executable program directly within the Main() func-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ComponentPrototype1 (CompositionSwComponentType)

(AdaptiveApplicationSwComponentType)

(AdaptiveApplicationSwComponentType)

ComponentPrototype3

ComponentPrototype4

ComponentPrototype5

ComponentPrototype2 (CompositionSwComponentType)

(AdaptiveApplicationSwComponentType)

*Class* **RootSwComponentPrototype**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

<span id="page-92-1"></span>components within an Executable.

VariableDataPrototypes, etc.).

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[Referrable](#page-248-0)

[ype](#page-92-0)

[SwComponentT](#page-92-0)

*Class* **SwComponentType (abstract)**

[Referrable](#page-248-0)

ds

ConsistencyNee

<span id="page-92-2"></span>application Type

consistenc yNeeds

93 of 270

*Note* The RootSwCompositionPrototype represents the top-level-composition of software

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including PortPrototypes, PortInterfaces,

<span id="page-92-0"></span>**Table 3.45: RootSwComponentPrototype**

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

\* aggr This represents the colelction of

SwComponentType.

Point.shortLabel

Point.shortLabel

**Stereotypes:** atpVariation

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

1 tref This SwComponnetType acts as the Type of the RootSwComponentPrototype.

> **Stereotypes:** isOfType **Tags:** atp.Status=draft

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

port [PortPrototype](#page-246-0) \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

— AUTOSAR CONFIDENTIAL —

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

0..1 aggr This adds a documentation to the SwComponentType.

variationPoint.shortLabel

xml.sequenceOffset=-10

unitGroup UnitGroup \* ref This allows for the specification of which

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

software-components can be created.

[Referrable,](#page-248-0) [SwComponentType](#page-92-0) *Attribute Type Mul. Kind Note*

component [SwComponentP](#page-251-0) [rototype](#page-251-0)

94 of 270

**Table 3.46: SwComponentType**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn

SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical structures of

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

RTE.

are typed by SwComponentTypes) as well as SwConnectors for primarily connecting

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

UnitGroups are relevant in the context of

<span id="page-93-0"></span>referencing SwComponentType.

\* aggr The instantiated components that are part of this composition. The aggregation of

aware: if the conditional existence of

SwComponentPrototype is subject to variability with the purpose to support the conditional

SwComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by the

existence of a SwComponentPrototype. Please be

The aggregation is marked as atpSplitable in order to allow the addition of service components to the

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier for filling the internal structure.

ECU extract during the ECU integration.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

vh.latestBindingTime=postBuild

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=swComponentDocumentation,

swCompon entDocum entation

SwComponentD ocumentation

*Class* **CompositionSwComponentType**

establish a connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType. Details are

The aggregation of SwConnectors is subject to variability with the purpose to support variant data

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with

ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

AssemblySwConnectors between ApplicationSwComponentTypes and

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

not impacting compatibility.

**Stereotypes:** atpSplitable

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=dataTypeMapping

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

\* ref Reference to the ConstantSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the used ApplicationDataTypes in

be applied for initValues of PPortComSpecs and

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the

ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponentTypes.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is

**Tags:** atp.Splitkey=constantValueMapping

refined by subclasses.

connector [SwConnector](#page-251-1) \* aggr SwConnectors have the principal ability to

constantVa lueMappin

dataTypeM apping

95 of 270

ConstantSpecifi cationMappingS

[DataTypeMappi](#page-62-0)

et

[ngSet](#page-62-0)

g

flow.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

\* aggr This allows to define instantiation specific

instance specific scheduling.

Point.shortLabel

**Table 3.47: CompositionSwComponentType**

In Adaptive Autosar the serialization code is generated out of the service description

The meta-class [TransformationPropsToServiceInterfaceMapping](#page-96-1) defines the serialization for a [ServiceInterface](#page-53-1) and provides the necessary serialization

The existence of a [TransformationPropsToServiceInterfaceMapping](#page-96-1) demands the existence of serialization code that is linked with the application component

**Tags:** atp.Status=draft; atp.recommendedPackage=TransformationPropsToService

<span id="page-95-1"></span>ServiceInterface.

**Tags:** atp.Status=draft

\* aggr Mapping that assigns serialization properties to a

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 3.48: TransformationPropsToServiceInterfaceMappingSet**

— AUTOSAR CONFIDENTIAL —

properties for RTE Events, in particular for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel, variation

vh.latestBindingTime=codeGenerationTime

instantiatio nRTEEven tProps

InstantiationRT EEventProps

<span id="page-95-0"></span>**3.9 Serialization Properties**

object file to an application binary.

transforma tionPropsT oServiceInt erfaceMap ping

96 of 270

InterfaceMappingSets

[Transformation](#page-96-1) [PropsToService](#page-96-1) [InterfaceMappin](#page-96-1)

[g](#page-96-1)

*Attribute Type Mul. Kind Note*

PackageableElement, [Referrable](#page-248-0)

and is compiled and executed in the application context.

*Class* **TransformationPropsToServiceInterfaceMappingSet**

*Note* Collection of TransformationPropsToServiceInterfaceMappings.

settings with the [TransformationProps](#page-260-2) element.

ARElement

Executable + buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

*Class* **TransformationPropsToServiceInterfaceMapping**

**Tags:** atp.Status=draft

[Transformation](#page-260-2)

[Props](#page-260-2)

TransformationPropsToServiceInterfaceMapping

+serviceInterface 0..1 +transformationProps 0..1

TransformationPropsToServiceInterfaceMappingSet

*Attribute Type Mul. Kind Note*

Identifiable TransformationProps

ApSomeipTransformationProps

+ sessionHandling :SOMEIPTransformerSessionHandlingEnum [0..1]

ARElement

0..\* +transformationPropsToServiceInterfaceMapping

0..1

*Base* ARObject

<span id="page-96-3"></span>serviceInte rface

<span id="page-96-2"></span>transforma tionProps

> PortInterface ServiceInterface

**of an Executable**

97 of 270

+ alignment :PositiveInteger [0..1] + byteOrder :ByteOrderEnum [0..1]

+ sizeOfArrayLengthField :PositiveInteger [0..1] + sizeOfStructLengthField :PositiveInteger [0..1] + sizeOfUnionLengthField :PositiveInteger [0..1] + sizeOfUnionTypeSelectorField :PositiveInteger [0..1]

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

*Note* This meta-class represents the ability to associate a ServiceInterface with

TransformationProps. The elements of the referenced Service Interface will be serialized according to the settings defined in the TransformationProps.

[ServiceInterface](#page-53-1) 0..1 ref This represents the reference to the applicable ServiceInterface.

**Table 3.49: TransformationPropsToServiceInterfaceMapping**

+transformationPropsToServiceInterfaceMappingSet

<span id="page-96-1"></span>**Tags:** atp.Status=draft

Serialization properties.

**Tags:** atp.Status=draft

UserDefinedTransformationProps

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Figure 3.29: Association of serialization properties with a ServiceInterface in the context**

<span id="page-96-0"></span>**[TPS\_MANI\_03101] SOME/IP serialization** d The [ApSomeipTransformation-](#page-98-1)[Props](#page-98-1) meta-class that is referenced by the [TransformationPropsToServiceIn](#page-96-1)[terfaceMapping](#page-96-1) in the role [transformationProps](#page-96-2) provides the ability to define a

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the reference to the applicable

SOME/IP serialization for a [ServiceInterface](#page-53-1) that is referenced by the [Transfor](#page-96-1)[mationPropsToServiceInterfaceMapping](#page-96-1) in the role [serviceInterface](#page-96-3). c

**[TPS\_MANI\_03103] Default size for all array length fields** d The attribute [sizeO](#page-98-2)[fArrayLengthField](#page-98-2) of [ApSomeipTransformationProps](#page-98-1) referenced by [Trans](#page-96-1)[formationPropsToServiceInterfaceMapping](#page-96-1) in the role [transformation-](#page-96-2)[Props](#page-96-2) defines the size of a length field generated by SOME/IP in front of all available arrays defined in the [ServiceInterface](#page-53-1) that is referenced by the [Transfor](#page-96-1)[mationPropsToServiceInterfaceMapping](#page-96-1) in the role [serviceInterface](#page-96-3). c

**[TPS\_MANI\_03104] Default size for all structure length fields** d The attribute [sizeOfStructLengthField](#page-98-3) of [ApSomeipTransformationProps](#page-98-1) referenced by [TransformationPropsToServiceInterfaceMapping](#page-96-1) in the role [transforma](#page-96-2)[tionProps](#page-96-2) defines the size of a length field generated by SOME/IP in front of all available structures defined in the [ServiceInterface](#page-53-1) that is referenced by the [TransformationPropsToServiceInterfaceMapping](#page-96-1) in the role [serviceIn-](#page-96-3)

<span id="page-97-2"></span>**[TPS\_MANI\_03105] Default size for all union length fields** d The attribute [sizeO](#page-98-4)[fUnionLengthField](#page-98-4) of [ApSomeipTransformationProps](#page-98-1) referenced by [Trans](#page-96-1)[formationPropsToServiceInterfaceMapping](#page-96-1) in the role [transformation-](#page-96-2)[Props](#page-96-2) defines the size of a length field generated by SOME/IP in front of all available unions defined in the [ServiceInterface](#page-53-1) that is referenced by the [Transfor](#page-96-1)[mationPropsToServiceInterfaceMapping](#page-96-1) in the role [serviceInterface](#page-96-3). c

**[TPS\_MANI\_03106] Default size for all union type selector fields** d The attribute [sizeOfUnionTypeSelectorField](#page-98-5) of [ApSomeipTransformationProps](#page-98-1) referenced by [TransformationPropsToServiceInterfaceMapping](#page-96-1) in the role [transformationProps](#page-96-2) defines the size of a type field generated by SOME/IP in front of all available unions defined in the [ServiceInterface](#page-53-1) that is referenced by the [TransformationPropsToServiceInterfaceMapping](#page-96-1) in the role [servi-](#page-96-3)

<span id="page-97-4"></span>**[TPS\_MANI\_03107] Default alignment for all dynamic [DataPrototype](#page-238-0)s** d The attribute [alignment](#page-98-6) of [ApSomeipTransformationProps](#page-98-1) referenced by [Transfor](#page-96-1)[mationPropsToServiceInterfaceMapping](#page-96-1) in the role [transformationProps](#page-96-2) defines the padding for alignment purposes that will be added by SOME/IP after the serialized data of all variable data length data elements defined in the [ServiceInter](#page-53-1)[face](#page-53-1) that is referenced by the [TransformationPropsToServiceInterfaceMap-](#page-96-1)

<span id="page-97-5"></span>**[TPS\_MANI\_03108] Default Byte Order for all [DataPrototype](#page-238-0)s** d The attribute [by](#page-98-7)[teOrder](#page-98-7) of [ApSomeipTransformationProps](#page-98-1) referenced by [Transformation-](#page-96-1)[PropsToServiceInterfaceMapping](#page-96-1) in the role [transformationProps](#page-96-2) defines the Byte Order in the serialized data stream resulting from the [ServiceInterface](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[ping](#page-96-1) in the role [serviceInterface](#page-96-3). c*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

<span id="page-97-0"></span>*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

<span id="page-97-1"></span>*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

<span id="page-97-3"></span>*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

98 of 270

[terface](#page-96-3). c*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

[ceInterface](#page-96-3). c*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

<span id="page-98-1"></span>serialized data stream. The alignment is specified

that is referenced by the [TransformationPropsToServiceInterfaceMapping](#page-96-1)

Please note that more details about [ApSomeipTransformationProps](#page-98-1) can be found

in the role [serviceInterface](#page-96-3). c*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00025\)](#page-14-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [TransformationProps](#page-260-2)

<span id="page-98-6"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

<span id="page-98-7"></span>byteOrder ByteOrderEnum 0..1 attr Specifies the byte order of data in the serialized

in Bits.

data stream.

communication.

dynamic-size arrays.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

**Table 3.50: ApSomeipTransformationProps**

<span id="page-98-0"></span>**[TPS\_MANI\_03102] UserDefined serialization** d The [UserDefinedTransforma](#page-99-0)[tionProps](#page-99-0) meta-class that is referenced by the [TransformationPropsToServi](#page-96-1)[ceInterfaceMapping](#page-96-1) in the role [transformationProps](#page-96-2) provides the ability to define a User defined serialization for a [ServiceInterface](#page-53-1) that is referenced by the

— AUTOSAR CONFIDENTIAL —

SOME/IP message.

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

referenced dataPrototype in case of an Array. It describes the size of the length field (in Bytes) that will be put in front of the Array in the SOME/IP message. In contrast to Classic AUTOSAR this attirbute defines the value for both, fixed-size and

referenced dataPrototype in case of an Struct. It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

in chapter [5.3.](#page-127-0)

sessionHa ndling

<span id="page-98-2"></span>sizeOfArra yLengthFie

<span id="page-98-3"></span>sizeOfStru ctLengthFi

<span id="page-98-4"></span>sizeOfUnio nLengthFie

<span id="page-98-5"></span>sizeOfUnio nTypeSele ctorField

99 of 270

ld

eld

ld

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

SOMEIPTransfo rmerSessionHa ndlingEnum

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[TransformationPropsToServiceInterfaceMapping](#page-96-1) in the role [serviceIn-](#page-96-3)

Please note that [UserDefinedTransformationProps](#page-99-0) is derived from meta-class [Identifiable](#page-242-0) and therefore has the ability to describe special data ([sdg](#page-235-2)) by which it is possible to define custom structural extensions of an AUTOSAR model in a generic

[terface](#page-96-3). c*[\(RS\\_MANI\\_00014,](#page-13-6) [RS\\_MANI\\_00025\)](#page-14-0)*

*Class* **UserDefinedTransformationProps**

*Note* UserDefined serialization properties.

<span id="page-99-0"></span>**Tags:** atp.Status=draft

100 of 270

*Attribute Type Mul. Kind Note* – – – – –

way. For more information about special data please refer to [\[5\]](#page-6-4).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [TransformationProps](#page-260-2)

**Table 3.51: UserDefinedTransformationProps**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-100-0"></span>**4 Diagnostic Mapping**

that is also used on the *AUTOSAR classic platform*.

diagnostic protocol content and the application software.

models on both platforms in a uniform fashion.

connected as the service discovery unfolds.

• [DiagnosticServiceDataMapping](#page-105-2)

• [DiagnosticServiceSwMapping](#page-107-0)

• [DiagnosticEventPortMapping](#page-111-2)

• [DiagnosticOperationCyclePortMapping](#page-113-2)

• [DiagnosticEnableConditionPortMapping](#page-114-0)

• [DiagnosticStorageConditionPortMapping](#page-116-0)

The configuration of diagnostics on the *AUTOSAR adaptive platform* will typically be done by creating a Diagnostic Extract by means of the Diagnostic Extract Template [\[8\]](#page-6-7)

Therefore, concepts within the Diagnostic Extract should be similarly applicable to

It can even be safely expected that a given Diagnostic Extract can be divided into parts that apply for ECUs build on top of the *AUTOSAR classic platform* and parts that apply to ECUs built on top of the *AUTOSAR adaptive platform* that all belong to the same

In terms of applicability to this document, the part of the Diagnostic Extract that is relevant in this context is the mapping between the definition of information related to

Following the pattern of communication on the *AUTOSAR adaptive platform*, interaction between the application software and the platform module for diagnostics (the so-called

This raises the question how the communication ends on both application and platform software get together in the course of a service discovery. This issue can be addressed by utilizing modeling concepts existing in a Diagnostic Extract on the *AUTOSAR adap-*

Specifically, by formally modeling the relation between the Diagnostic Manager and specific endpoints in the application software it is possible to configure the serviceoriented communication in a way that ends that are supposed to be connected are

The meta-classes that need to be considered for this purpose are in the following list:

In order to exemplify the approach, The diagram depicted in Figure [4.1](#page-101-0) describes a very simplistic situation where **one** [event](#page-53-2) contained **in one of two** different [PPortProto](#page-245-1)[type](#page-245-1)s exposed by an [AdaptiveApplicationSwComponentType](#page-20-0) is accessed by

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Diagnostic Manager) is also using service-oriented communication.

<span id="page-100-1"></span>**4.1 Overview**

vehicle.

*tive platform*.

Diagnostic Manager

Data Element

DiagnosticDataIdentifier

Data Element

Data Element

Data Element

the Diagnostic Manager on the *AUTOSAR adaptive platform* with the purpose of

DiagnosticServiceData Mapping

Interface1 Field: A

**Figure 4.1: Example data exchange for diagnostic purpose**

In this situation, the Diagnostic Manager obviously needs to be aware which of the two available [event](#page-53-2)s has to be accessed in particular. In other words, the service discovery settings of the Diagnostic Manager need to be clear about which of the

The process of configuring the Diagnostic Manager's service discovery settings accordingly can be assisted by the existence of (in this case) a [DiagnosticSer](#page-105-2)[viceDataMapping](#page-105-2) that formally identifies the applicable [event](#page-53-2) in the context of the

Of course, the specifics of the [PortPrototype](#page-246-0) on the side of the Diagnostic Manager need to be derived from the configuration (in this case, the definition of a [Diag](#page-105-3)[nosticDataElement](#page-105-3) owned by a [DiagnosticDataIdentifier](#page-102-0)) of the external behavior of the diagnostic stack on the *AUTOSAR adaptive platform*, as described by

A further kind of mapping that is necessary to enable diagnostics on the *AUTOSAR adaptive platform* comes with slightly more complexity. In this case use-cases are implemented that may or may not involve several communication ends (in the form of

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

R

adding the value to e.g. a DID response telegram.

P

<span id="page-101-0"></span>P

two available [PortPrototype](#page-246-0)s to connect to.

a corresponding Diagnostic Extract [\[8\]](#page-6-7).

enclosing [PortPrototype](#page-246-0).

[PortPrototype](#page-246-0)s).

102 of 270

Application Software Component

*Class* **DiagnosticDataIdentifier**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

DiagnosticPara

DiagnosticSupp ortInfoByte

[type](#page-246-0)s in specific roles to a given use-case.

*adaptive platform* as well.

meter

dataEleme

represents

supportInfo Byte

103 of 270

Vin

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

<span id="page-102-0"></span>is fully specified regarding the payload at configuration-time.

**Tags:** atp.recommendedPackage=DiagnosticDataIdentifiers *Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticAbstractDataIdentifier,

didSize PositiveInteger 0..1 attr This attribute indicates the size of the

*Note* This meta-class represents the ability to model a diagnostic data identifier (DID) that

DiagnosticCommonElement, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

Point.shortLabel

Boolean 0..1 attr This attributes indicates whether the specific

**Table 4.1: DiagnosticDataIdentifier**

The response to this situation on the *AUTOSAR classic platform* has been the definition of the [SwcServiceDependency](#page-108-0) that allows for associating several [PortProto-](#page-246-0)

Although (thanks to the existence of the [ServiceInterface](#page-53-1)) the need for involving different [PortPrototype](#page-246-0)s in the implementation of a given use case has slightly gone down, there is still enough motivation to keep using this pattern on the *AUTOSAR*

For example, one benefit of this approach over a seemingly more straightforward implementation to refer to a [PortPrototype](#page-246-0) directly is the ability to let several [Port-](#page-246-0)[Prototype](#page-246-0)s (where e.g. some may represent server functionality, and the rest could

Figure [4.2](#page-103-3) provides a visual explanation of how this kind of diagnostic mapping to

— AUTOSAR CONFIDENTIAL —

represent client functionality) in concert in order to implement a given use case.

model elements on the *AUTOSAR adaptive platform* works.

identification.

1..\* aggr This is the dataElement associated with the DiagnosticDataIdentifier.

vh.latestBindingTime=postBuild

DiagnosticDataIdentifier.

0..1 aggr This attribute represents the supported

information associated with the DiagnosticDataIdentifier.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dataElement, variation

DiagnosticDataIdentifier represents the vehicle

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Diagnostic Manager

DiagnosticEvent

R

ServiceInterface

shortName: DiagnosticMonitor method: SetEventStatus

<span id="page-103-3"></span>**Figure 4.2: Example mapping to associate a [PortPrototype](#page-246-0) with a [DiagnosticEvent](#page-110-0)**

<span id="page-103-1"></span>**[TPS\_MANI\_01037] Diagnostic data mapping on the** *AUTOSAR adaptive platform* d The diagnostic data mapping on the *AUTOSAR adaptive platform* is created by means of meta-class [DiagnosticServiceDataMapping](#page-105-2) that maps a [Diagnos](#page-105-3)[ticDataElement](#page-105-3) to a [DataPrototype](#page-238-0) referenced in the role [mappedApDataEle-](#page-105-4)

<span id="page-103-2"></span>**[TPS\_MANI\_01060] Use cases for the application of [DiagnosticService-](#page-105-2)[DataMapping](#page-105-2)** d [DiagnosticServiceDataMapping](#page-105-2) shall only be used where access to data is free of side-effects. This is the case for [field](#page-53-3)s and, at least with

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DiagnosticEventPortMapping

Application Software Component

SwcServiceDependency

DiagnosticEventNeeds

RoleBasedPortAssignment role: DiagnosticMonitor

<span id="page-103-0"></span>**4.2 Diagnostic Data Mapping**

respect to the value, [event](#page-53-2)s. c*[\(RS\\_MANI\\_00005\)](#page-12-6)*

[ment](#page-105-4). c*[\(RS\\_MANI\\_00005\)](#page-12-6)*

104 of 270

P

> «atpVariation» Tags: vh.latestBindingTime =

postBuild

Identifiable

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DiagnosticParameter + bitOffset :PositiveInteger

«atpVariation,atpSplitable»

+dataElement 1

«atpVariation,atpSplitable» +dataElement 1..\*

DiagnosticAbstractDataIdentifier DiagnosticDataIdentifier + didSize :PositiveInteger [0..1] + representsVin :Boolean [0..1]

DiagnosticDataElement + arraySizeSemantics :ArraySizeSemanticsEnum [0..1] + maxNumberOfElements :PositiveInteger [0..1]

**Figure 4.3: Modeling of the diagnostic data mapping**

Please note that the [DiagnosticServiceDataMapping](#page-105-2) can be applied on models on the *AUTOSAR adaptive platform* because the mapping target is a [DataPrototype](#page-238-0) that is aggregated by a [ServiceInterface](#page-53-1) in the context of a [PortPrototype](#page-246-0).

In other words, the [DiagnosticServiceDataMapping](#page-105-2) applies for the mapping to

**[constr\_1496] [DiagnosticServiceDataMapping](#page-105-2).[mappedApDataElement](#page-105-4) shall only refer to specific sub-classes of [DataPrototype](#page-238-0)** d A [DiagnosticService-](#page-105-2)[DataMapping](#page-105-2).[mappedApDataElement](#page-105-4) shall only refer to an [event](#page-53-2) or a [field](#page-53-3) or a

Please not that the existence of [\[constr\\_1496\]](#page-104-0) is a direct consequence of the existence

In particular, [\[constr\\_1496\]](#page-104-0) prevents the creation of a [DiagnosticService-](#page-105-2)[DataMapping](#page-105-2) to a [ArgumentDataPrototype](#page-59-1). In the diagnostic context, [Argu](#page-59-1)[mentDataPrototype](#page-59-1) are mainly used in the argument list of the sub-functions of

— AUTOSAR CONFIDENTIAL —

<span id="page-104-0"></span>an [event](#page-53-2) or [field](#page-53-3), **or even to an element of** an [event](#page-53-2) or [field](#page-53-3).

[DataPrototype](#page-238-0) owned by an [event](#page-53-2) or a [field](#page-53-3). c*()*

diagnostic routines which are rarely free of side-effects.

DiagnosticMapping

DiagnosticCommonElement

ARElement

DiagnosticServiceDataMapping

AtpPrototype

DataPrototype

+mappedApDataElement 0..1 +diagnosticDataElement 1

«instanceRef»

of [\[TPS\\_MANI\\_01060\]](#page-103-2).

*Class* **DiagnosticServiceDataMapping**

SenderReceiverInterfaces.

*Attribute Type Mul. Kind Note*

[DiagnosticData](#page-105-3) [Element](#page-105-3)

*Class* **DiagnosticDataElement**

diagnostic DataEleme

<span id="page-105-4"></span>mappedAp DataEleme

mappedDa taElement

arraySizeS emantics

maxNumb erOfEleme

swDataDef Props

106 of 270

nts

nt

nt

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

software-component. This kind of service mapping is applicable for the usage of

Mapping, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

[DataPrototype](#page-238-0) 0..1 iref This represents the dataElement in the application

[DataPrototype](#page-238-0) 0..1 iref This represents the dataElement in the application

the array size.

PositiveInteger 0..1 attr The existence of this attribute turns the data

<span id="page-105-3"></span>**Table 4.2: DiagnosticServiceDataMapping**

*Note* This meta-class represents the ability to describe a concrete piece of data to be taken

**Table 4.3: DiagnosticDataElement**

<span id="page-105-1"></span>**[TPS\_MANI\_01038] Diagnostic software mapping on the** *AUTOSAR adaptive platform* d The diagnostic software mapping on the *AUTOSAR adaptive platform* is created by means of meta-class [DiagnosticServiceSwMapping](#page-107-0) that maps a [DiagnosticServiceInstance](#page-238-1) to a [SwcServiceDependency](#page-108-0) referenced in the

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::DiagnosticExtract::CommonDiagnostics

into account for diagnostic purposes.

*Attribute Type Mul. Kind Note*

ArraySizeSema nticsEnum

[SwDataDefProp](#page-252-0)

<span id="page-105-0"></span>**4.3 Diagnostic Software Mapping**

[s](#page-252-0)

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

**Tags:** atp.Status=draft

<span id="page-105-2"></span>1 ref This represents the applicable payload that

the role mappedDataElement.

is accessed for diagnostic purpose.

0..1 attr This attribute controls the meaning of the value of

many elements the array can take.

0..1 aggr This property allows to specify data definition

instance into an array of data. The attribute determines the size of the array in terms of how

properties in order to support the definition of e.g. computation formulae and data constraints.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

corresponds to the referenced DataPrototype in

software of an adaptive AUTOSAR application that

software that is accessed for diagnostic purpose.

role [mappedSwcServiceDependencyInExecutable](#page-108-1) respectively a [Diagnostic-](#page-105-3)

As depicted by Figure [4.4,](#page-106-0) the application of a [DiagnosticServiceSwMapping](#page-107-0) on the *AUTOSAR adaptive platform* requires the existence of a [SwcServiceDepen](#page-108-0)[dency](#page-108-0), defined in the context of an [AdaptiveApplicationSwComponentType](#page-20-0) (see

AdaptiveSwcInternalBehavior

+internalBehavior 0..1

+serviceDependency 0..\*

AdaptiveApplicationSwComponentType

SwcServiceDependency

<span id="page-106-0"></span>**Figure 4.4: Modeling of internal behavior for the modeling of [DiagnosticSer-](#page-107-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpStructureElement Identifiable ServiceDependency

SwComponentType

[DataElement](#page-105-3) in the role [diagnosticDataElement](#page-107-1). c*[\(RS\\_MANI\\_00005\)](#page-12-6)*

section [3.2\)](#page-19-2).

**[viceSwMapping](#page-107-0)**

DiagnosticMapping

DiagnosticCommonElement

ARElement

DiagnosticSwMapping

DiagnosticServiceSwMapping

**Figure 4.5: Modeling of the diagnostic software mapping**

<span id="page-107-2"></span>**[constr\_1499] Target [SwcServiceDependency](#page-108-0) of [DiagnosticServiceSwMap](#page-107-0)[ping](#page-107-0).[mappedSwcServiceDependencyInExecutable](#page-108-1)** d Any particular [SwcSer](#page-108-0)[viceDependency](#page-108-0) that is referenced in the role [DiagnosticServiceSwMap](#page-107-0)[ping](#page-107-0).[mappedSwcServiceDependencyInExecutable](#page-108-1) shall **only** be aggregated in

+diagnosticDataElement 0..1 +mappedSwcServiceDependencyInExecutable 0..1 +serviceInstance 0..1

the role [serviceDependency](#page-20-2) by an [AdaptiveSwcInternalBehavior](#page-20-1). c*()*

*Note* This represents the ability to define a mapping of a diagnostic service to a

**Tags:** atp.recommendedPackage=DiagnosticServiceMappings

*Package* M2::AUTOSARTemplates::DiagnosticExtract::ServiceMapping

DiagnosticDataElement + arraySizeSemantics :ArraySizeSemanticsEnum [0..1] + maxNumberOfElements :PositiveInteger [0..1]

*Class* **DiagnosticServiceSwMapping**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

> [DiagnosticData](#page-105-3) [Element](#page-105-3)

<span id="page-107-1"></span>diagnostic DataEleme

108 of 270

nt

AtpStructureElement Identifiable ServiceDependency SwcServiceDependency

<span id="page-107-0"></span>software-component or a basic-software module. If the former is used then this kind

Mapping, DiagnosticSwMapping, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

0..1 ref This represents a DiagnosticDataElement required

to execute the respective diagnostic service in the

context of the diagnostic service mapping,

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

of service mapping is applicable for the usage of ClientServerInterfaces.

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

— AUTOSAR CONFIDENTIAL —

«instanceRef»

DiagnosticServiceInstance Identifiable

0..1 ref This is supposed to represent a reference to a

become the target of a reference.

0..1 ref This represents the ability to refer to an

0..1 iref This represents the ability to point into the

rootSoftwareComposition)

0..1 iref This represents the ability to point into the

of the rootSoftwareComposition)

0..1 ref This represents the service instance that needs to

\* aggr Defines the role of an associated data object of

\* aggr Defines the role of an associated port of the same

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=assignedPort, variation

vh.latestBindingTime=preCompileTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** vh.latestBindingTime=preCompileTime

the same component.

component.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

**Stereotypes:** atpVariation

**Tags:** atp.Status=draft

<span id="page-108-0"></span>**Table 4.4: DiagnosticServiceSwMapping**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Service

*Note* Specialization of ServiceDependency in the context of an SwcInternalBehavior. It

atomic software component to a given ServiceNeeds element. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) ServiceDependency

allows to associate ports, port groups and (in special cases) data defined for an

component hiearchy.

BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency

AtomicSwComponentType that is available without the definition of how it will be emebdded into the

component hiearchy of an adaptive AUTOSAR model (under possible consideration of the

component hiearchy (under possible consideration

be considered in this diagnostics service mapping,

mappedBs wServiceD ependency

mappedFla tSwcServic eDepende ncy

<span id="page-108-1"></span>mappedSw cServiceD ependency InExecutab

mappedSw cServiceD ependency InSystem

serviceInst ance

assignedD

assignedP

109 of 270

ata

ort

le

BswServiceDep endencyIdent

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[DiagnosticServi](#page-238-1) [ceInstance](#page-238-1)

*Class* **SwcServiceDependency**

*Attribute Type Mul. Kind Note*

RoleBasedData Assignment

RoleBasedPort Assignment

Mapping

[endency](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

the ServiceNeeeds and a PortGroup, for example to request a communication mode which applies for communication via these ports. The referred PortGroup shall be local to this atomic SWC, but via the links between the PortGroups, a tool can evaluate this information such that all the ports linked via this port group on the same ECU can be

PortGroup 0..1 ref This reference specifies an association between

found.

[ServiceNeeds](#page-250-1) 1 aggr The associated ServiceNeeds.

<span id="page-109-0"></span>**4.4 Diagnostic Event to Port Mapping**

[viceDependencyInExecutable](#page-111-4). c*[\(RS\\_MANI\\_00005\)](#page-12-6)*

«atpVariation»

+ agingAllowed :Boolean

+ eventKind :DiagnosticEventKindEnum + prestorageFreezeFrame :Boolean

**Table 4.5: SwcServiceDependency**

<span id="page-109-1"></span>**[TPS\_MANI\_01048] Mapping of [DiagnosticEvent](#page-110-0) to [PortPrototype](#page-246-0)(s) on the** *AUTOSAR adaptive platform* d On the *AUTOSAR adaptive platform*, the relation between a [DiagnosticEvent](#page-110-0) and one or many [PortPrototype](#page-246-0)s is created by using the [DiagnosticEventPortMapping](#page-111-2) that refers to a [DiagnosticEvent](#page-110-0) in the role [diagnosticEvent](#page-111-3) as well as to a [SwcServiceDependency](#page-108-0) in the role [swcSer-](#page-111-4)

> AtpStructureElement Identifiable ServiceDependency

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 +swcServiceDependencyInExecutable

DiagnosticSwMapping

DiagnosticCommonElement

SwcServiceDependency

**Figure 4.6: Modeling of [DiagnosticEventPortMapping](#page-111-2) for the usage on the** *AUTOSAR*

<span id="page-109-2"></span>**[constr\_1500] Target [SwcServiceDependency](#page-108-0) of [DiagnosticEventPortMap](#page-111-2)[ping](#page-111-2).[swcServiceDependencyInExecutable](#page-111-4)** d Any particular [SwcServiceDe](#page-108-0)[pendency](#page-108-0) that is referenced in the role [DiagnosticEventPortMapping](#page-111-2).[swcSer-](#page-111-4)

— AUTOSAR CONFIDENTIAL —

DiagnosticEventPortMapping

«instanceRef»

DiagnosticEvent

+ clearEventBehavior :DiagnosticClearEventBehaviorEnum [0..1] + eventClearAllowed :DiagnosticEventClearAllowedEnum [0..1]

+ eventFailureCycleCounterThreshold :PositiveInteger [0..1]

+diagnosticEvent 1

represente dPortGrou

serviceNee

*adaptive platform*

110 of 270

ds

p

[viceDependencyInExecutable](#page-111-4) shall **only** be aggregated in the role [serviceDe-](#page-20-2)

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-242-0)

Boolean 1 attr This represents the decision whether aging is

callback.

Point.shortLabel

PositiveInteger 0..1 attr This attribute defines the number of failure cycles

and BSW events.

Boolean 1 attr This attribute describes whether the Prestorage of

or not.

supported

**Table 4.6: DiagnosticEvent**

— AUTOSAR CONFIDENTIAL —

allowed for this DiagnosticEvent.

byte for the related event, which shall not be cleared according to the ClearEventAllowed

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

access to a "ClearEventAllowed" callback.

for the event based fault confirmation.

**Tags:** vh.latestBindingTime=postBuild

FreezeFrames is supported by the assigned event

True: Prestorage of FreezeFrames is supported False: Prestorage of FreezeFrames is not

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

1 attr This attribute is used to distinguish between SWC

0..1 attr This attribute defines the resulting UDS status

vh.latestBindingTime=postBuild

0..1 attr This attribute defines whether the Dem has

**Stereotypes:** atpVariation

\* aggr Event specific description of Indicators.

[pendency](#page-20-2) by an [AdaptiveSwcInternalBehavior](#page-20-1). c*()*

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mul. Kind Note*

DiagnosticClear EventBehaviorE

DiagnosticConn ectedIndicator

DiagnosticEvent ClearAllowedEn

num

um

eventKind DiagnosticEvent

KindEnum

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

<span id="page-110-0"></span>**Tags:** atp.recommendedPackage=DiagnosticEvents

MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

*Class* **DiagnosticEvent**

agingAllow

clearEvent Behavior

connectedI ndicator

eventClear Allowed

eventFailur eCycleCou nterThresh

prestorage FreezeFra

old

me

111 of 270

ed

*Class* **DiagnosticEventPortMapping**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

> BswServiceDep endencyIdent

> [SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

<span id="page-111-2"></span>is mapped.

bswServic eDepende ncy

<span id="page-111-3"></span>diagnostic Event

swcFlatSer viceDepen dency

<span id="page-111-4"></span>swcServic eDepende ncyInExec utable

swcServic eDepende ncyInSyste

*[\(RS\\_MANI\\_00005\)](#page-12-6)*

112 of 270

m

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines to which SWC service ports with DiagnosticEventNeeds the DiagnosticEvent

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

Mapping, DiagnosticSwMapping, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

[DiagnosticEvent](#page-110-0) 1 ref Reference to the DiagnosticEvent that is assigned

adaptive platform.

**Table 4.7: DiagnosticEventPortMapping**

<span id="page-111-1"></span>**[TPS\_MANI\_01049] Mapping of [DiagnosticOperationCycle](#page-112-0) to [PortProto](#page-246-0)[type](#page-246-0)(s) on the** *AUTOSAR adaptive platform* d On the *AUTOSAR adaptive platform*, the relation between a [DiagnosticOperationCycle](#page-112-0) and one or many [Port-](#page-246-0)[Prototype](#page-246-0)s is created by using the [DiagnosticEventPortMapping](#page-111-2) that refers to a [DiagnosticOperationCycle](#page-112-0) in the role [operationCycle](#page-113-3) as well as to a [SwcServiceDependency](#page-108-0) in the role [swcServiceDependencyInExecutable](#page-113-4). c

— AUTOSAR CONFIDENTIAL —

<span id="page-111-0"></span>**4.5 Diagnostic Operation Cycle to Port Mapping**

**Tags:** atp.Status=draft

0..1 ref Reference to a BswServiceDependency that links ServiceNeeds to BswModuleEntries.

0..1 ref Reference to a SwcServiceDependencyType that

0..1 iref Instance reference to a SwcServiceDependency

0..1 iref Thia sggregation allows for the usage of the

links ServiceNeeds to SWC service ports.

to SWC service ports with DiagnosticEventNeeds.

DiagnosticEventPortMapping on the AUTOSAR

that links ServiceNeeds to SWC service ports.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpStructureElement Identifiable ServiceDependency

**Figure 4.7: Modeling of [DiagnosticOperationCyclePortMapping](#page-113-2) for the usage on**

<span id="page-112-1"></span>**[constr\_1501] Target [SwcServiceDependency](#page-108-0) of [DiagnosticOperationCy](#page-113-2)[clePortMapping](#page-113-2).[swcServiceDependencyInExecutable](#page-113-4)** d Any particular [Swc-](#page-108-0)[ServiceDependency](#page-108-0) that is referenced in the role [DiagnosticOperationCycle-](#page-113-2)[PortMapping](#page-113-2).[swcServiceDependencyInExecutable](#page-113-4) shall **only** be aggregated in the role [serviceDependency](#page-20-2) by an [AdaptiveSwcInternalBehavior](#page-20-1). c*()*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticOperationCycle *Note* Definition of an operation cycle that is the base of the event qualifying and for Dem

**Tags:** atp.recommendedPackage=DiagnosticOperationCycles

MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-242-0)

Boolean 1 attr If set to true the driving cycle shall automatically

Boolean 1 attr This attribute defines if the operation cycles is

Boolean 1 attr Defines if the operation cycle state is available

stored volatile

**Table 4.8: DiagnosticOperationCycle**

— AUTOSAR CONFIDENTIAL —

1 attr Operation cycles types for the Dem to be supported by cycle-state APIs.

end at either Dem\_Shutdown() or Dem\_Init().

automatically re-started during Dem\_PreInit.

true: the operation cycle state is stored

over the power cycle (stored non-volatile) or not.

non-volatile false: the operation cycle state is only

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 +swcServiceDependencyInExecutable

DiagnosticSwMapping

DiagnosticCommonElement

SwcServiceDependency

**the** *AUTOSAR adaptive platform*

*Class* **DiagnosticOperationCycle**

<span id="page-112-0"></span>scheduling.

automaticE

cycleAutos

cycleStatu sStorage

113 of 270

type DiagnosticOper

Enum

ationCycleType

nd

tart

*Attribute Type Mul. Kind Note*

DiagnosticOperationCyclePortMapping

«instanceRef»

DiagnosticOperationCycle

+ type :DiagnosticOperationCycleTypeEnum

+ automaticEnd :Boolean + cycleAutostart :Boolean + cycleStatusStorage :Boolean

+operationCycle 1

*Class* **DiagnosticOperationCyclePortMapping**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

> [DiagnosticOper](#page-112-0) [ationCycle](#page-112-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

<span id="page-113-3"></span>operationC ycle

swcFlatSer viceDepen dency

<span id="page-113-4"></span>swcServic eDepende ncyInExec utable

swcServic eDepende ncyInSyste

*[\(RS\\_MANI\\_00005\)](#page-12-6)*

114 of 270

m

DiagnosticOperationCycle is mapped.

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines to which SWC service ports with DiagnosticOperationCycleNeeds the

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table 4.9: DiagnosticOperationCyclePortMapping**

<span id="page-113-1"></span>**[TPS\_MANI\_01050] Mapping of [DiagnosticEnableCondition](#page-114-1) to [PortProto](#page-246-0)[type](#page-246-0)(s) on the** *AUTOSAR adaptive platform* d On the *AUTOSAR adaptive platform*, the relation between a [DiagnosticEnableCondition](#page-114-1) and one or many [Port-](#page-246-0)[Prototype](#page-246-0)s is created by using the [DiagnosticEventPortMapping](#page-111-2) that refers to a [DiagnosticEnableCondition](#page-114-1) in the role [enableCondition](#page-115-2) as well as to a [SwcServiceDependency](#page-108-0) in the role [swcServiceDependencyInExecutable](#page-115-3). c

— AUTOSAR CONFIDENTIAL —

<span id="page-113-0"></span>**4.6 Diagnostic Enable Condition to Port Mapping**

Mapping, DiagnosticSwMapping, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

<span id="page-113-2"></span>1 ref Reference to the DiagnosticOperationCycle that is assigned to SWC service ports with DiagnosticOperationCycleNeeds.

0..1 ref Reference to a SwcServiceDependencyType that

0..1 iref This aggrataion allows for the usage of the

AUTOSAR adaptive platform.

0..1 iref Instance reference to a SwcServiceDependency

**Tags:** atp.Status=draft

links ServiceNeeds to SWC service ports.

DiagnosticOperationCyclePortMapping on the

that links ServiceNeeds to SWC service ports.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpStructureElement Identifiable ServiceDependency

**Figure 4.8: Modeling of [DiagnosticEnableConditionPortMapping](#page-114-0) for the usage on**

<span id="page-114-2"></span>**[constr\_1502] Target [SwcServiceDependency](#page-108-0) of [DiagnosticEnableCon](#page-114-0)[ditionPortMapping](#page-114-0).[swcServiceDependencyInExecutable](#page-115-3)** d Any particular [SwcServiceDependency](#page-108-0) that is referenced in the role [DiagnosticEnableCondi](#page-114-0)[tionPortMapping](#page-114-0).[swcServiceDependencyInExecutable](#page-115-3) shall **only** be aggregated in the role [serviceDependency](#page-20-2) by an [AdaptiveSwcInternalBehavior](#page-20-1). c

0..1 +swcServiceDependencyInExecutable

DiagnosticSwMapping

DiagnosticCondition

SwcServiceDependency

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

<span id="page-114-1"></span>**Tags:** atp.recommendedPackage=DiagnosticConditions

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines to which SWC service ports with DiagnosticEnableConditionNeeds the

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

— AUTOSAR CONFIDENTIAL —

Mapping, DiagnosticSwMapping, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

<span id="page-114-0"></span>**Table 4.10: DiagnosticEnableCondition**

Condition, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

**the** *AUTOSAR adaptive platform*

*Class* **DiagnosticEnableCondition**

*Note* Specification of an enable condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticEnableConditionPortMapping**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

DiagnosticEnableCondition is mapped.

*()*

115 of 270

DiagnosticEnableConditionPortMapping

«instanceRef»

DiagnosticEnableCondition

+enableCondition 1

1 ref Reference to the EnableCondition which is mapped to a SWC service port with DiagnosticEnableConditionNeeds.

0..1 ref Reference to a SwcServiceDependencyType that

development in order to identify the

0..1 iref This aggregation allows for the usage of the

AUTOSAR adaptive platform.

0..1 iref Instance reference to a SwcServiceDependency

**Tags:** atp.Status=draft

Context.

**Table 4.11: DiagnosticEnableConditionPortMapping**

<span id="page-115-1"></span>**[TPS\_MANI\_01051] Mapping of [DiagnosticStorageCondition](#page-116-1) to [PortProto](#page-246-0)[type](#page-246-0)(s) on the** *AUTOSAR adaptive platform* d On the *AUTOSAR adaptive platform*, the relation between a [DiagnosticStorageCondition](#page-116-1) and one or many [Port-](#page-246-0)[Prototype](#page-246-0)s is created by using the [DiagnosticEventPortMapping](#page-111-2) that refers to a [DiagnosticStorageCondition](#page-116-1) in the role [diagnosticStorageCondition](#page-116-2) as well as to a [SwcServiceDependency](#page-108-0) in the role [swcServiceDependencyInExe-](#page-116-3)

> AtpStructureElement Identifiable ServiceDependency

0..1 +swcServiceDependencyInExecutable

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DiagnosticSwMapping

DiagnosticCondition

SwcServiceDependency

**Figure 4.9: Modeling of [DiagnosticStorageConditionPortMapping](#page-116-0) for the usage on**

— AUTOSAR CONFIDENTIAL —

DiagnosticStorageConditionPortMapping

«instanceRef»

DiagnosticStorageCondition

<span id="page-115-0"></span>**4.7 Diagnostic Storage Condition to Port Mapping**

+diagnosticStorageCondition 1

links ServiceNeeds to SWC service ports. This reference can be used in early stages of the

SwcServiceDependency without a full System

DiagnosticEnableConditionPortMapping on the

that links ServiceNeeds to SWC service ports.

<span id="page-115-2"></span>enableCon dition

swcFlatSer viceDepen dency

<span id="page-115-3"></span>swcServic eDepende ncyInExec utable

swcServic eDepende ncyInSyste

m

[DiagnosticEnabl](#page-114-1) [eCondition](#page-114-1)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

[cutable](#page-116-3). c*[\(RS\\_MANI\\_00005\)](#page-12-6)*

**the** *AUTOSAR adaptive platform*

<span id="page-116-4"></span>**[constr\_1503] Target [SwcServiceDependency](#page-108-0) of [DiagnosticStorageCon](#page-116-0)[ditionPortMapping](#page-116-0).[swcServiceDependencyInExecutable](#page-116-3)** d Any particular [SwcServiceDependency](#page-108-0) that is referenced in the role [DiagnosticStorageCon](#page-116-0)[ditionPortMapping](#page-116-0).[swcServiceDependencyInExecutable](#page-116-3) shall **only** be aggregated in the role [serviceDependency](#page-20-2) by an [AdaptiveSwcInternalBehav-](#page-20-1)

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticCondition

<span id="page-116-1"></span>**Tags:** atp.recommendedPackage=DiagnosticConditions

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticMapping

**Tags:** atp.recommendedPackage=DiagnosticMappings

*Note* Defines to which SWC service ports with DiagnosticStorageConditionNeeds the

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

**Table 4.13: DiagnosticStorageConditionPortMapping**

— AUTOSAR CONFIDENTIAL —

Mapping, DiagnosticSwMapping, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

1 ref Reference to the StorageCondition which is mapped to a SWC service port with DiagnosticStorageConditionNeeds.

0..1 iref This aggregation allows for the usage of the

AUTOSAR adaptive platform.

0..1 iref Instance reference to a SwcServiceDependency

**Tags:** atp.Status=draft

0..1 ref Reference to a SwcServiceDependencyType that

links ServiceNeeds to SWC service ports.

DiagnosticStorageConditionPortMapping on the

that links ServiceNeeds to SWC service ports.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, Diagnostic

<span id="page-116-0"></span>**Table 4.12: DiagnosticStorageCondition**

Condition, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

[ior](#page-20-1). c*()*

<span id="page-116-2"></span>diagnostic StorageCo ndition

swcFlatSer viceDepen dency

<span id="page-116-3"></span>swcServic eDepende ncyInExec utable

swcServic eDepende ncyInSyste

m

117 of 270

*Class* **DiagnosticStorageCondition**

*Note* Specification of a storage condition.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticStorageConditionPortMapping**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

> [DiagnosticStora](#page-116-1) [geCondition](#page-116-1)

> [SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[SwcServiceDep](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

[endency](#page-108-0)

DiagnosticStorageCondition is mapped.

<span id="page-117-0"></span>**5 Application Manifest**

onto the AUTOSAR adaptive platform.

sented by the [PortPrototype](#page-246-0).

aspect are described in section [6.](#page-133-0)

[Executable](#page-89-1) in the role [executable](#page-118-1).

specific design. c*[\(RS\\_MANI\\_00006\)](#page-12-7)*

118 of 270

<span id="page-117-2"></span>a binary that, at runtime, makes a POSIX process.

software can be reused in different deployment scenarios.

The purpose of the application manifest is to provide information that is needed for the actual deployment of an application (formally modeled as an [SwComponentType](#page-92-0))

One aspect of the deployment information is the provision of information that could in principle be provided as part of the application software code but which would make the application software code become very much bound to specific usage scenarios.

The general idea is to keep the application software code as independent as possible from the deployment scenario in order to increase the odds that the application

In particular, the usage of [PortPrototype](#page-246-0)s as a means to express communication with the "outside" of the application software allows for abstracting away the details (the concrete service instance identification) of the service configuration. As far as the model is concerned, the API between the application and the middleware is repre-

The application code does not use specific service instances but takes the [PortPro](#page-246-0)[totype](#page-246-0) as a symbolic replacement for this information. The specifics of this modeling

The top-level element of the [Application Manifest](#page-17-2) definition is the [Process](#page-118-0), in reference to the fact that the unit of deployment on the *AUTOSAR adaptive platform* is

**[TPS\_MANI\_01011] Connection between application design and application deployment** d The connection between the *application design* and the *application deployment* is implemented by means of a reference from meta-class [Process](#page-118-0) to meta-class

By modeling the reference in this direction it is possible to keep the design level independent of the deployment level and, at the same time, bind the deployment to a

Executable

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

Process

<span id="page-117-3"></span>**Figure 5.1: Relation of meta-classes [Executable](#page-89-1) and [Process](#page-118-0)**

— AUTOSAR CONFIDENTIAL —

«atpUriDef» +executable 0..1

> ARElement AtpClassifier

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ARElement

<span id="page-117-1"></span>**5.1 Overview**

*Class* **Process**

application ModeMach

<span id="page-118-3"></span>modeDepe ndentStart upConfig

[Executable](#page-89-1)).

[Process](#page-118-0)-basis.

119 of 270

ine

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

Referrable, PackageableElement, [Referrable](#page-248-0)

two or more [Process](#page-118-0)es that reference the same [Executable](#page-89-1).

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-192-2) [nGroupPrototyp](#page-192-2)

[ModeDependen](#page-120-1) [tStartupConfig](#page-120-1)

situation is sketched in Figure [5.2](#page-118-2)

<span id="page-118-2"></span>Application1

This aspect is described in section [5.2.](#page-119-0)

**files that each contain the description of one [Process](#page-118-0)**

[e](#page-192-2)

*Note* This meta-class provides information required to execute the referenced executable.

*Base* [ARElement,](#page-233-2) ARObject, AtpClassifier, CollectableElement, [Identifiable,](#page-242-0) Multilanguage

<span id="page-118-1"></span>executable [Executable](#page-89-1) 0..1 ref Reference to executable that is executed in the

**Table 5.1: Process**

Please note that the meta-model, as depicted in Figure [5.1](#page-117-3) supports the existence of

This is an indication that the specific [Executable](#page-89-1) is supposed to be executed in several instances (i.e. in the form of POSIX processes) on the same platform. Such a

ManifestOfInstance1.arxml ManifestOfInstance2.arxml Executable1

**Figure 5.2: Example deployment where one [Executable](#page-89-1) is bundled with two ARXML**

It is somehow likely that the startup conditions and startup parameters of different [Process](#page-118-0)es may be different (in order to achieve a variation of the functionality of the

Therefore, it is necessary to allow for the definition of startup configurations on a per-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr Set of ApplicationStates (Modes) that are defined

for the process.

process.

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

\* aggr Applicable startup configurations.

**Tags:** atp.Status=draft

<span id="page-118-0"></span>**Tags:** atp.Status=draft; atp.recommendedPackage=Processes

AdaptiveModuleInstantiation

Identifiable

Identifiable

StartupConfigSet

OsModuleInstantiation + supportedTimerGranularity :TimeValue [0..1]

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+resourceGroup 0..\*

ResourceGroup

ARElement AtpClassifier Process

ModeDependentStartupConfig ARElement

+modeDependentStartupConfig 0..\*

+startupConfig 1 +startupConfig 0..\*

<span id="page-119-0"></span>**5.2 Startup Configuration**

AtpStructureElement Identifiable

StartupOption

+ schedulingPolicy :SchedulingPolicyKindEnum [0..1]

+ optionKind :CommandLineOptionKindEnum

to which the binary and the Manifest is deployed.

+ optionArgument :String [0..1]

«enumeration» CommandLineOptionKindEnum commandLineShortForm commandLineLongForm commandLineSimpleForm

<span id="page-119-3"></span>120 of 270

+ schedulingPriority :Integer [0..1]

+ optionName :String [0..1]

ModeDeclaration + value :PositiveInteger [0..1]

[dentStartupConfig](#page-118-3). c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

0..1

0..\*

«instanceRef» +applicationMode

«instanceRef»

+machineMode

<span id="page-119-1"></span>The configuration of startup behavior is an essential part of the application manifest.

**[TPS\_MANI\_01012] Formal modeling of application startup behavior** d The formal modeling of application startup behavior is implemented by means of the aggregation of meta-class [ModeDependentStartupConfig](#page-120-1) in the role [Process](#page-118-0).[modeDepen-](#page-118-3)

ExecutionDependency

+executionDependency 0..\*

StartupConfig

+startupOption 0..\* +resourceGroup 0..\*

«enumeration» SchedulingPolicyKindEnum schedulingPolicyFifo schedulingPolicyRoundRobin schedulingPolicyOther

**Figure 5.3: Content of a [Process](#page-118-0)**

As a consequence of the reference from the [ModeDependentStartupConfig](#page-120-1) to [ModeDeclaration](#page-121-1) the [Application Manifest](#page-17-2) is defined for a specific [Machine](#page-179-2)

<span id="page-119-2"></span>**[TPS\_MANI\_01045] [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that does not refer to a [ModeDeclaration](#page-121-1)** d If one [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) does not refer to a [ModeDeclaration](#page-121-1) then this means that one approach to execute the [Process](#page-118-0) does not depend on any [ModeDeclaration](#page-121-1). c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

It is necessary to specify constraint [\[constr\\_1504\]](#page-119-3) to regulate the number of [ModeDe](#page-120-1)[pendentStartupConfig](#page-120-1) that refer to the same [ModeDeclaration](#page-121-1) in the context of one [Process](#page-118-0) because the resulting startup configuration would be ambiguous.

**[constr\_1504] Number of [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that refer to the same [ModeDeclaration](#page-121-1)** d Within the context of a given [Process](#page-118-0), no two [mod](#page-118-3)[eDependentStartupConfig](#page-118-3) shall refer to the same [ModeDeclaration](#page-121-1) in the role

In the same spirit, it is necessary to limit (see [\[constr\\_1505\]](#page-120-3)) the number of [Mod](#page-120-1)[eDependentStartupConfig](#page-120-1) if there is one [ModeDependentStartupConfig](#page-120-1) that

That is, the existence of of multiple [modeDependentStartupConfig](#page-118-3)s (within the context of one [Process](#page-118-0)) with no reference to a [ModeDeclaration](#page-121-1) would also create

**[constr\_1505] Number of [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that do not refer to a [ModeDeclaration](#page-121-1)** d If a [Process](#page-118-0) has **one** [modeDependentStartup-](#page-118-3)[Config](#page-118-3) that does not refer to a [ModeDeclaration](#page-121-1) then the [Process](#page-118-0) shall not ag-

<span id="page-120-0"></span>**[TPS\_MANI\_01046] Semantics of [ModeDependentStartupConfig](#page-120-1).[ma](#page-120-2)[chineMode](#page-120-2)** d The [ModeDeclaration](#page-121-1)s referenced in the role [ModeDepen](#page-120-1)[dentStartupConfig](#page-120-1).[machineMode](#page-120-2) shall be considered in a way such that the [ModeDependentStartupConfig](#page-120-1) applies if **any** of the referenced [ModeDeclara-](#page-121-1)

In other words, the [ModeDeclaration](#page-121-1)s are or-ed for the determination of whether a

*Note* This meta-class defines the startup configuration for the process depending on a

started.

**Table 5.2: ModeDependentStartupConfig**

— AUTOSAR CONFIDENTIAL —

<span id="page-120-1"></span>\* aggr This attribute defines that all processes that are

launched and shall reach a certain

\* iref This represent the applicable modeDeclaration.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[StartupConfig](#page-121-2) 1 ref Reference to a reusable startup configuration with startup parameters.

referenced via the ExecutionDependency shall be

ApplicationState before the referencing process is

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[ModeDependentStartupConfig](#page-120-1) is applicable. c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

does not refer to any [ModeDeclaration](#page-121-1) in the context of one [Process](#page-118-0).

gregate **any other** [modeDependentStartupConfig](#page-118-3). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

collection of machine states.

**Tags:** atp.Status=draft

[ExecutionDepe](#page-125-2)

[ModeDeclaratio](#page-121-1)

[ndency](#page-125-2)

[n](#page-121-1)

*Attribute Type Mul. Kind Note*

[machineMode](#page-120-2). c*()*

[tion](#page-121-1)s is active.

*Base* ARObject

<span id="page-120-4"></span>executionD ependency

<span id="page-120-2"></span>machineM ode

startupCon

121 of 270

fig

<span id="page-120-3"></span>an ambiguous startup configuration.

*Class* **ModeDependentStartupConfig**

generating the source code representation of this

*Class* **ModeDeclaration**

[ration](#page-121-1).

software.

<span id="page-121-7"></span>resourceGr

<span id="page-121-4"></span>scheduling Policy

<span id="page-121-5"></span>scheduling Priority

<span id="page-121-6"></span>startupOpti

122 of 270

oup

on

c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

*Class* **StartupConfig**

<span id="page-121-1"></span>in the meta-model.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

MultilanguageReferrable, [Referrable](#page-248-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

<span id="page-121-2"></span>**Tags:** atp.Status=draft

[SchedulingPolic](#page-121-3) [yKindEnum](#page-121-3)

*Enumeration* **SchedulingPolicyKindEnum**

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0)

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table 5.3: ModeDeclaration**

<span id="page-121-0"></span>**[TPS\_MANI\_01013] Semantics of meta-class [ModeDependentStartupConfig](#page-120-1)** d The purpose of meta-class [ModeDependentStartupConfig](#page-120-1) to qualify the startup configuration represented by meta-class [StartupConfig](#page-121-2) for a specific [ModeDecla-](#page-121-1)

In other words, the intention is to express that the [StartupConfig](#page-121-2) is applicable if the mode machine that controls the startup is in the mode represented by the [ModeDec](#page-121-1)[laration](#page-121-1) referenced in the role [ModeDependentStartupConfig](#page-120-1).[machineMode](#page-120-2).

Please note that the corresponding SWS for the definition of the Execution Manager may refer to *states*. Similar to the situation on the *classic AUTOSAR platform*, the term *mode* used in this document directly corresponds to a *state* on the level of middleware

[ResourceGroup](#page-125-3) \* ref Reference to applicable resource groups.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

scheduling policy.

Integer 0..1 attr This is the scheduling priority requested by the application itself.

0..1 attr This attribute represents the ability to define the

<span id="page-121-3"></span>Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* This meta-class represents a reusable startup configuration for processes..

[StartupOption](#page-124-0) \* aggr Applicable startup options

**Table 5.4: StartupConfig**

— AUTOSAR CONFIDENTIAL —

ModeDeclaration.

*Note* This meta-class provides a set of settings that allow for the specification of a

This attribute represents the setting for a FIFO scheduling policy.

This attribute represents the setting for a custom scheduling policy.

**Table 5.5: SchedulingPolicyKindEnum**

<span id="page-122-1"></span>**[TPS\_MANI\_01061] Requirements on scheduling** d The attributes [StartupCon](#page-121-2)[fig](#page-121-2).[schedulingPolicy](#page-121-4) and [StartupConfig](#page-121-2).[schedulingPriority](#page-121-5) make requirements on the scheduling of the process that is created out of launching the [Exe-](#page-89-1)

The value of these attributes has no direct impact on the behavior of any "inner"

<span id="page-122-0"></span>**[TPS\_MANI\_01014] Semantics of meta-class [StartupConfigSet](#page-122-2)** d The existence of a mode-dependent startup procedure implies the existence of a number of [Star-](#page-121-2)

Meta-class [StartupConfigSet](#page-122-2) is therefore used as some sort of bucket to collect a

**Tags:** atp.Status=draft; atp.recommendedPackage=StartupConfigSets *Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 5.6: StartupConfigSet**

— AUTOSAR CONFIDENTIAL —

[StartupConfig](#page-121-2) \* aggr Startup configuration that is contained in the

StartupConfigSet

**Tags:** atp.Status=draft

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

This attribute represents the setting for a round robin scheduling policy

For a detailed description of the scheduling policies defined in the context of this meta-class, please refer to The Open Group Base Specifications Issue 7, IEEE Std

scheduling policy.

1003.1, 2013 Edition.

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1

*Literal Description*

[cutable](#page-89-1), i.e. the "outer" scheduling.

[tupConfig](#page-121-2)s within a given project.

*Class* **StartupConfigSet**

startupCon

123 of 270

fig

scheduling of threads. c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

number of [StartupConfig](#page-121-2)s. c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process *Note* Collection of reusable startup configurations for processes.

<span id="page-122-2"></span>PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

scheduling PolicyFifo

scheduling PolicyOther

scheduling PolicyRound Robin

A POSIX process is usually started by a parent process, on the *AUTOSAR adaptive platform* this boils down to the Execution Manager. It is possible to pass a number

The command-line options are then evaluated and taken into account by the process internally. In principle, command-line options are just a collection of tokens separated

In most cases, it is not enough to have single tokens passed to the program because

Therefore, conventions have evolved how to structure the collection of command-line

In particular, the conventions assume the definition of pairs of command-line tokens where one token takes the role of a qualifier and the other takes the role of the value

Whether or not single tokens can have a meaning depends on the individual program.

• The model shall be able to describe a pair of command tokens that form a higher semantics in the sense that one qualifies and the other provides a value for that

• It shall also be possible to just pass arguments along without any further markup

• Arbitrary number of tokens may appear on the command line of a program

These conclusions, along with the intention of the *AUTOSAR adaptive platform* to model the command line in a detailed way (as opposed to one opaque string), lead

<span id="page-123-0"></span>**[TPS\_MANI\_01015] Semantics of meta-class [StartupOption](#page-124-0)** d Each [Star](#page-124-0)[tupOption](#page-124-0) represents a command-line parameter that may (depending on the value of [optionKind](#page-124-1), see [\[constr\\_1497\]](#page-124-2) and [\[constr\\_1498\]](#page-124-3)) consist of one or two token.

On top of that, it is possible to specify the convention for tokens to be arranged in order to make a valid command-line parameter. The convention is represented by attribute

<span id="page-123-1"></span>**[TPS\_MANI\_01059] Different values of [optionKind](#page-124-1) within a [StartupCon](#page-121-2)[fig](#page-121-2).[startupOption](#page-121-6)** d The attribute [optionKind](#page-124-1) may have a different value for each

A simpler form of the statement made by [\[TPS\\_MANI\\_01059\]](#page-123-1) is to say that different

Please note that the usage of the value [commandLineSimpleForm](#page-124-4) for attribute [op](#page-124-1)[tionKind](#page-124-1) implicitly supports the usage of so-called "indirect files" that contain a list

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

styles of startup options can be mixed within the context of a [StartupConfig](#page-121-2).

[optionKind](#page-124-1) within a given [StartupConfig](#page-121-2). c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

of command-line options along with the command to launch the process.

then the semantics of an individual token would not be unambiguous.

of that qualifier (example: -v 1.0 or --version=1.0).

For the modeling of command-line options this means:

(example: ../docs/config.txt)

to the modeling of meta-class [StartupOption](#page-124-0).

[optionKind](#page-124-1). c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

124 of 270

qualifier (example: -v 1.0 or --version=1.0).

• Single tokens may have a fully-specified semantics (example: -h).

by whitespaces.

options for launching a program.

of startup options in order to overcome limitations regarding the total length of startup

In this case the typical strategy is to define a lead-in token that signals the nature of

<span id="page-124-2"></span>**[constr\_1497] Attribute [optionKind](#page-124-1) set to [commandLineSimpleForm](#page-124-4)** d For any [StartupOption](#page-124-0) where attribute [optionKind](#page-124-1) is set to [CommandLineOp](#page-124-5)[tionKindEnum](#page-124-5).[commandLineSimpleForm](#page-124-4) the attribute [optionName](#page-124-6) **shall not** and

<span id="page-124-3"></span>**[constr\_1498] Attribute [optionKind](#page-124-1) set to [commandLineShortForm](#page-124-8) or [comman](#page-124-9)[dLineLongForm](#page-124-9)** d For any [StartupOption](#page-124-0) where attribute [optionKind](#page-124-1) is set to value [CommandLineOptionKindEnum](#page-124-5).[commandLineShortForm](#page-124-8) or [CommandLi](#page-124-5)[neOptionKindEnum](#page-124-5).[commandLineLongForm](#page-124-9) the attribute [optionName](#page-124-6) **shall** exist.

*Note* This meta-class represents a single startup option consisting of option name and an

String 0..1 attr This attribute defines option value.

String 0..1 attr This attribute defines option name.

<span id="page-124-5"></span>**Table 5.7: StartupOption**

*Note* This enum defines the different styles how the command line option appear in the

— AUTOSAR CONFIDENTIAL —

In this case the command line option does not have any formal structure. Just the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

1 attr This attribute specifies the style how the command line options appear in the command line.

options on the command line.

*Class* **StartupOption**

*Base* ARObject

<span id="page-124-1"></span>optionKind [CommandLineO](#page-124-5)

*Literal Description*

<span id="page-124-7"></span>optionArgu ment

<span id="page-124-6"></span>optionNam

<span id="page-124-9"></span>command LineLong Form

<span id="page-124-8"></span>command LineShort Form

<span id="page-124-4"></span>command LineSimple Form

125 of 270

e

c*()*

the command-line option, e.g. @config.txt.

attribute [optionArgument](#page-124-7) **shall** exist. c*()*

<span id="page-124-0"></span>optional argument.

[ptionKindEnum](#page-124-5)

*Enumeration* **CommandLineOptionKindEnum**

command line.

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

Long form of command line option.

Short form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

value is passed to the program.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

**Table 5.8: CommandLineOptionKindEnum**

Meta-class [StartupConfig](#page-121-2) also supports the specification of a relation to a resource

**[TPS\_MANI\_01017] Relation of startup configuration to resource groups** d The modeling of resource groups is possible by means of meta-class [ResourceGroup](#page-125-3) and the association from [StartupConfig](#page-121-2) to [ResourceGroup](#page-125-3) in the role [resource-](#page-121-7)

**Table 5.9: ResourceGroup**

<span id="page-125-1"></span>**[TPS\_MANI\_01041] Startup configuration supports the definition of a launch dependency** d The modeling of startup configuration also supports the definition of a launch dependency, formalized by the meta-class [ExecutionDependency](#page-125-2) that is aggregated by [ModeDependentStartupConfig](#page-120-1) in the role [executionDependency](#page-120-4).

The [ExecutionDependency](#page-125-2) allows to define a dependency to a process that needs to be in a specific application state before the process that aggregates the [ExecutionDependency](#page-125-2) via [ModeDependentStartupConfig](#page-120-1) is launched. c

Please note that, in addition to the explicit definition a launch dependency, there are further ways to specify a dependency between different applications. For example there is an implicit dependency between an application that offers a given service and

*Note* This element defines an ApplicationState in which a dependent process needs to be

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-125-2"></span>before the process that aggregates the ExecutionDependency element can be

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation

<span id="page-125-0"></span>group.

[Group](#page-121-7) c*[\(RS\\_MANI\\_00007\)](#page-12-8)*

*Class* **ResourceGroup**

*[\(RS\\_MANI\\_00007\)](#page-12-8)*

an application that requires this service.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

*Class* **ExecutionDependency**

started.

*Base* ARObject

126 of 270

*Note* This meta-class represents a resource group.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

<span id="page-125-3"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

> AtpStructureElement Identifiable

ModeDeclaration

+ value :PositiveInteger [0..1]

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+initialMode

+modeDeclaration

«atpVariation» 1..\*

**Figure 5.4: Modeling of how [Process](#page-118-0) relates to [ModeDeclaration](#page-121-1)**

However, it may become counterproductive if – in addition to the existence of implicit dependencies – further explicit dependencies are created by means of using the [Mod-](#page-120-1)

This may very easily lead to contradictions that could not be resolved conflict-free and

**[constr\_1484] Applicability of [ModeDependentStartupConfig](#page-120-1).[executionDe](#page-120-4)[pendency](#page-120-4)** d The following restrictions apply for the existence of [ModeDepen-](#page-120-1)

• The [Process](#page-118-0) that contains the [applicationMode](#page-126-0) that is referenced by the [ExecutionDependency](#page-125-2) shall **only** reference an [Executable](#page-89-1) that in turn is ref-

— AUTOSAR CONFIDENTIAL —

1

0..1 iref This represent the applicable modeDeclaration that represents an ApplicationState.

**Tags:** atp.Status=draft

**Table 5.10: ExecutionDependency**

Obviously, the most elegant approach for startup in this case would be to launch the

Service discovery would still work if this implicit dependency is not observed but the inverse launch order may lead to a certain delay until the connection between the

Small delays may add up and create a significant offset to the overall startup time of an ECU running the *AUTOSAR adaptive platform*. Therefore, it may be advised to observe the implicit launch dependency between applications based on the configuration of

server application first and then launch the client application.

AtpPrototype

ARElement AtpClassifier

ARElement AtpBlueprint AtpBlueprintable AtpType

[eDependentStartupConfig](#page-120-1).[executionDependency](#page-120-4).

[dentStartupConfig](#page-120-1).[executionDependency](#page-120-4):

<span id="page-126-0"></span>application Mode

[ModeDeclaratio](#page-121-1)

server and the client is fully set up.

service-oriented communication.

Process

ModeDeclarationGroupPrototype

«isOfType»

1 {redefines atpType}

+applicationModeMachine 0..1

ModeDeclarationGroup

<span id="page-126-1"></span>may lead to increased startup times.

127 of 270

+ onTransitionValue :PositiveInteger [0..1]

+type

[n](#page-121-1)

erenced by an [AdaptiveAutosarApplication](#page-87-2) that has the value of attribute

• The [Process](#page-118-0) that aggregates the [ExecutionDependency](#page-125-2) via [ModeDepen](#page-120-1)[dentStartupConfig](#page-120-1) that refers indirectly to another [Process](#page-118-0) via the [appli](#page-126-0)[cationMode](#page-126-0) shall **only** reference an [Executable](#page-89-1) that in turn is referenced by an [AdaptiveAutosarApplication](#page-87-2) that has the value of attribute [category](#page-243-0)

In other words: the explicit launch dependency is reserved for platform modules that, in all likelihood, do not use service-oriented communication to communicate with each

**[constr\_3350] Consistent value of [category](#page-243-0) for [AdaptiveAutosarApplica](#page-87-2)[tion](#page-87-2)s referencing an [Executable](#page-89-1)** d All [AdaptiveAutosarApplication](#page-87-2)s that reference a specific [Executable](#page-89-1) shall have the value of attribute [category](#page-243-0) set to

The serialization of SOME/IP is based on the [ServiceInterface](#page-53-1) specification. If an [AutosarDataPrototype](#page-236-2) that is used within a [ServiceInterface](#page-53-1) is composite like a structure, union or array then SOME/IP supports the configuration of length fields

AUTOSAR supports the configuration of such serialization settings on two different

• modeling on [ServiceInterface](#page-53-1) level in the context of an [Executable](#page-89-1) that is valid for all available occurrences of a [DataPrototype](#page-238-0) in the [ServiceInter-](#page-53-1)

• fine granular modeling on the level of [DataPrototype](#page-238-0)s described in this chap-

<span id="page-127-3"></span>**[TPS\_MANI\_03109] [TransformationProps](#page-260-2) on the level of [DataPrototype](#page-238-0)s overwrites [TransformationProps](#page-260-2) settings on the level of a [ServiceInter](#page-53-1)[face](#page-53-1)** d The fine granular modeling of [TransformationProps](#page-260-2) in the Application Manifest on the level of [DataPrototype](#page-238-0)s overwrites the [TransformationProps](#page-260-2) settings defined on the level of a [ServiceInterface](#page-53-1) described with the [Transfor-](#page-96-1)

<span id="page-127-2"></span>**[constr\_3361] Selective definition of serialization settings** d If a [SomeipDataPro](#page-130-3)[totypeTransformationProps](#page-130-3) is defined for a composite [DataPrototype](#page-238-0) of an element of a [ServiceInterface](#page-53-1) ([method](#page-53-4), [field](#page-53-3), [event](#page-53-2)) then [SomeipDataPro](#page-130-3)[totypeTransformationProps](#page-130-3) shall be defined for all other composite [DataPro-](#page-238-0)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[category](#page-243-0) set to [PLATFORM\\_LEVEL](#page-88-1) (see [\[TPS\\_MANI\\_01009\]](#page-88-0)).

set to [PLATFORM\\_LEVEL](#page-88-1).

<span id="page-127-0"></span>**5.3 SOME/IP Serialization Properties**

that will be put in front of the serialized data.

[face](#page-53-1). This is described in detail in chapter [3.9.](#page-95-0)

[mationPropsToServiceInterfaceMapping](#page-96-1). c*()*

[totype](#page-238-0)s of the [ServiceInterface](#page-53-1) element as well. c*()*

c*()*

<span id="page-127-1"></span>other.

levels:

ter.

128 of 270

the same value. c*()*

«enumeration» SOMEIPTransformerSessionHandlingEnum

 sessionHandlingActive sessionHandlingInactive

«atpVariation» SwDataDefProps

serialized data stream. The alignment is specified

UserDefinedTransformationProps

+networkRepresentation

**Figure 5.5: Overview about SOME/IP Serialization Properties**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [TransformationProps](#page-260-2)

alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

byteOrder ByteOrderEnum 0..1 attr Specifies the byte order of data in the serialized

— AUTOSAR CONFIDENTIAL —

in Bits.

data stream.

communication.

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1

ApSomeipTransformationProps

TransformationPropsSet

TransformationProps

+transformationProps 0..\*

+ sessionHandling :SOMEIPTransformerSessionHandlingEnum [0..1]

SomeipDataPrototypeTransformationProps

CompositionDataPrototypeRef

+dataPrototype 0..\*

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

SOMEIPTransfo rmerSessionHa ndlingEnum

sessionHa ndling

129 of 270

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

ARElement

ARElement

Identifiable

+ alignment :PositiveInteger [0..1] + byteOrder :ByteOrderEnum [0..1]

+ sizeOfArrayLengthField :PositiveInteger [0..1] + sizeOfStructLengthField :PositiveInteger [0..1] + sizeOfUnionLengthField :PositiveInteger [0..1] + sizeOfUnionTypeSelectorField :PositiveInteger [0..1]

+someipTransformationProps 0..1

referenced dataPrototype in case of an Array. It describes the size of the length field (in Bytes) that will be put in front of the Array in the SOME/IP message. In contrast to Classic AUTOSAR this attirbute defines the value for both, fixed-size and

referenced dataPrototype in case of an Struct. It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

**Table 5.11: ApSomeipTransformationProps**

<span id="page-129-0"></span>**[TPS\_MANI\_03070] Size of a length field for a chosen array** d The attribute [size-](#page-98-2)[OfArrayLengthField](#page-98-2) of [ApSomeipTransformationProps](#page-98-1) defines the size of a length field generated by SOME/IP in front of an array for which the [SomeipDat](#page-130-3)[aPrototypeTransformationProps](#page-130-3) is defined, i.e. the array that is referenced within the aggregated [CompositionDataPrototypeRef](#page-131-0). c*[\(RS\\_MANI\\_00008,](#page-13-5)*

**[constr\_3353] Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeO](#page-98-2)[fArrayLengthField](#page-98-2)** d The value of the attribute [sizeOfArrayLengthField](#page-98-2) shall

<span id="page-129-1"></span>**[TPS\_MANI\_03071] Size of a length field for a chosen structure** d The attribute [sizeOfStructLengthField](#page-98-3) of [ApSomeipTransformationProps](#page-98-1) defines the size of a length field generated by SOME/IP in front of a structure for which the [SomeipDataPrototypeTransformationProps](#page-130-3) is defined, i.e. the structure that is referenced within the aggregated [CompositionDataPrototypeRef](#page-131-0). c

**[constr\_3354] Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[size-](#page-98-3)[OfStructLengthField](#page-98-3)** d The value of the attribute [sizeOfStructLengthField](#page-98-3)

<span id="page-129-2"></span>**[TPS\_MANI\_03072] Size of a length field for a chosen union** d The attribute [size-](#page-98-4)[OfUnionLengthField](#page-98-4) of [ApSomeipTransformationProps](#page-98-1) defines the size of a length field generated by SOME/IP in front of a union for which the [SomeipDat](#page-130-3)[aPrototypeTransformationProps](#page-130-3) is defined, i.e. the union that is referenced

— AUTOSAR CONFIDENTIAL —

SOME/IP message.

dynamic-size arrays.

sizeOfArra yLengthFie

sizeOfStru ctLengthFi

sizeOfUnio nLengthFie

sizeOfUnio nTypeSele ctorField

<span id="page-129-3"></span>*[RS\\_MANI\\_00024\)](#page-14-1)*

be either 0, 1, 2 or 4. c*()*

<span id="page-129-4"></span>*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00024\)](#page-14-1)*

shall be either 0, 1, 2 or 4. c*()*

130 of 270

ld

eld

ld

within the aggregated [CompositionDataPrototypeRef](#page-131-0). c*[\(RS\\_MANI\\_00008,](#page-13-5)*

<span id="page-130-4"></span>**[constr\_3355] Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeO](#page-98-4)[fUnionLengthField](#page-98-4)** d The value of the attribute [sizeOfUnionLengthField](#page-98-4) shall

<span id="page-130-0"></span>**[TPS\_MANI\_03073] Alignment of a dynamic DataPrototype** d The attribute [align](#page-98-6)[ment](#page-98-6) of [ApSomeipTransformationProps](#page-98-1) defines the padding for alignment purposes that will be added by SOME/IP after the serialized data of the variable data length data element for which the [SomeipDataPrototypeTransformationProps](#page-130-3) is defined, i.e. the variable data length DataPrototype that is referenced within the aggregated [CompositionDataPrototypeRef](#page-131-0). c*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00024\)](#page-14-1)*

<span id="page-130-5"></span>**[constr\_3356] Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[align-](#page-98-6)**

<span id="page-130-1"></span>**[TPS\_MANI\_03074] Size of a type selector field for a chosen union** d The attribute [sizeOfUnionTypeSelectorField](#page-98-5) of [ApSomeipTransformationProps](#page-98-1) defines the size of a type selector field generated by SOME/IP in front of a union for which the [SomeipDataPrototypeTransformationProps](#page-130-3) is defined, i.e. the union that is referenced within the aggregated [CompositionDataPrototypeRef](#page-131-0). c

**[constr\_3357] Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[size-](#page-98-5)[OfUnionTypeSelectorField](#page-98-5)** d The value of the attribute [sizeOfUnionTypeSe-](#page-98-5)

<span id="page-130-2"></span>**[TPS\_MANI\_03075] Byte Order of chosen DataPrototype in the serialized data stream** d The attribute [byteOrder](#page-98-7) of [ApSomeipTransformationProps](#page-98-1) defines the Byte Order in front of the [DataPrototype](#page-238-0) in the serialized data stream for which the [SomeipDataPrototypeTransformationProps](#page-130-3) is defined, i.e. the [DataProto](#page-238-0)[type](#page-238-0) that is referenced within the aggregated [CompositionDataPrototypeRef](#page-131-0). c

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

<span id="page-130-3"></span>for a SOME/IP serialization for a given DataPrototype.

*Note* This meta-class represents the ability to define data transformation props specifically

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft; atp.recommendedPackage=SomeipDataPrototype

**[ment](#page-98-6)** d The value of the attribute [alignment](#page-98-6) shall always be divisible by 8. c*()*

*[RS\\_MANI\\_00024\)](#page-14-1)*

be either 0, 1, 2 or 4. c*()*

<span id="page-130-6"></span>*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00024\)](#page-14-1)*

*[\(RS\\_MANI\\_00008,](#page-13-5) [RS\\_MANI\\_00024\)](#page-14-1)*

*Class* **SomeipDataPrototypeTransformationProps**

PackageableElement, [Referrable](#page-248-0)

TransformationPropss

131 of 270

*Attribute Type Mul. Kind Note*

[lectorField](#page-98-5) shall be either 1, 2 or 4. c*()*

\* aggr Collection of DataPrototypes for which the settings

to aggregate several DataPrototypes.

representation for the referenced primitive DataPrototype. If a network representation is provided then the baseType available in the SwDataDefProps shall be used as input for the

networkRepresentation is not provided then the baseType of the ImplementationDataType shall be

transformation props specifically for a SOME/IP

used for the serialization/deserialization.

valid. For reuse reasons the

0..1 aggr Optional specification of the actual network

serialization/deserialization. If the

0..1 ref This reference represents the ability to define data

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-131-0"></span>**Tags:** atp.Status=draft

serialization.

[DataPrototype](#page-238-0) 0..1 iref This attribute shall exist if the InstanceRef points

ApplicationDataType.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

to a DataPrototype typed by an

0..1 aggr This attribute shall exist if the InstanceRef points to a DataPrototype typed by an ImplementationDataType.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Table 5.12: SomeipDataPrototypeTransformationProps**

*Note* This meta-class represents the ability to refer to an AUTOSAR DataPrototype in the

**Table 5.13: CompositionDataPrototypeRef**

— AUTOSAR CONFIDENTIAL —

in SomeipDataPrototypeTransformationProps are

SomeipDataPrototypeTransformationProps is able

dataProtot ype

<span id="page-131-1"></span>networkRe presentatio

someipTra nsformatio nProps

n

[CompositionDat](#page-131-0) [aPrototypeRef](#page-131-0)

[SwDataDefProp](#page-252-0)

[ApSomeipTrans](#page-98-1) [formationProps](#page-98-1)

*Class* **CompositionDataPrototypeRef**

**Tags:** atp.Status=draft

ElementInImple mentationDataty peInstanceRef

*Attribute Type Mul. Kind Note*

*Base* ARObject

<span id="page-131-2"></span>dataProtot ype

<span id="page-131-3"></span>elementInI mplDataty

pe

132 of 270

*Package* M2::AUTOSARTemplates::AdaptivePlatform::General

context of a CompositionSwComponentType.

[s](#page-252-0)

ElementInImplementationDatatypeInstanceRef

CompositionDataPrototypeRef

AtpInstanceRef

**Type that is typed by an ApplicationDataType or by an ImplementationDataType**

+dataPrototype 0..1 +elementInImplDatatype 0..1

**Figure 5.6: Reference to a DataPrototype in the context of a CompositionSwComponent-**

The usage of the [networkRepresentation](#page-131-1) is explained in more detail in the System

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DataPrototypeInSwComponentTypeInstanceRef

Template [\[9\]](#page-6-8) in [TPS\_SYST\_02136] and [TPS\_SYST\_02137].

ServiceInterface

«atpVariation»

AutosarDataPrototype Field + hasGetter :Boolean + hasNotifier :Boolean + hasSetter :Boolean

> +event 0..1

0..\* +field «atpVariation»

AtpStructureElement Identifiable ClientServerOperation

«atpVariation» +method 0..\*

> +field 1

«atpUriDef»

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

«atpUriDef»

«atpUriDef» +method 0..1

+serviceInterface 0..1

PortInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

AutosarDataPrototype VariableDataPrototype

+event 0..\*

<span id="page-133-0"></span>**6 Service Instance Manifest**

<span id="page-133-1"></span>**6.1 Service Interface Deployment**

bindings that are supported by AUTOSAR.

+fieldDeployment

+eventDeployment

+methodDeployment

0..\*

0..\*

0..\*

ARElement

class. c*[\(RS\\_MANI\\_00008\)](#page-13-5)*

134 of 270

ServiceInterfaceDeployment

The different meta-class specializations of [ServiceInterfaceDeployment](#page-134-2) define

This chapter describes the usage of the [ServiceInterfaceDeployment](#page-134-2) in different

Identifiable

Identifiable

Identifiable

**Figure 6.1: Deployment-related modeling of ServiceInterface**

<span id="page-133-2"></span>**[TPS\_MANI\_03036] [ServiceInterface](#page-53-1) deployment to a middleware transport layer** d The [ServiceInterfaceDeployment](#page-134-2) meta-class provides the ability to map a [ServiceInterface](#page-53-1) to a middleware transport layer that is represented by a concrete class that is derived from the abstract [ServiceInterfaceDeployment](#page-134-2) meta-

— AUTOSAR CONFIDENTIAL —

ServiceEventDeployment

ServiceMethodDeployment

«atpUriDef»

ServiceFieldDeployment

a binding of a [ServiceInterface](#page-53-1) to a middleware transport layer.

*Class* **ServiceInterfaceDeployment (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[ServiceEventDe](#page-135-1) [ployment](#page-135-1)

[ServiceFieldDe](#page-136-1) [ployment](#page-136-1)

[ServiceMethod](#page-135-2) [Deployment](#page-135-2)

eventDepl oyment

fieldDeploy ment

methodDe ployment

<span id="page-134-3"></span>serviceInte rface

135 of 270

all contained ServiceInterface elements.

PackageableElement, [Referrable](#page-248-0)

context of a [ServiceInterface](#page-53-1). c*[\(RS\\_MANI\\_00008\)](#page-13-5)*

the context of a [ServiceInterface](#page-53-1). c*[\(RS\\_MANI\\_00008\)](#page-13-5)*

contains the [ServiceMethodDeployment](#page-135-2). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Note* Middleware transport layer specific configuration settings for the ServiceInterface and

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-134-2"></span>\* aggr Middleware transport layer specific configuration settings for an Event that is defined in the

\* aggr Middleware transport layer specific configuration settings for a Field that is defined in the

\* aggr Middleware transport layer specific configuration

to a middleware transport layer.

settings for a method that is defined in the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ServiceInterface.

ServiceInterface.

ServiceInterface.

[ServiceInterface](#page-53-1) 0..1 ref Reference to a ServiceInterface that is deployed

**Table 6.1: ServiceInterfaceDeployment**

<span id="page-134-0"></span>**[TPS\_MANI\_03037] Purpose of [ServiceMethodDeployment](#page-135-2)** d The [Ser](#page-135-2)[viceMethodDeployment](#page-135-2) meta-class provides the ability to define middleware transport layer specific configuration settings relevant for a [method](#page-135-3) that is defined in the

<span id="page-134-4"></span>**[constr\_3300] Allowed [ServiceMethodDeployment](#page-135-2).[method](#page-135-3) references** d The [ClientServerOperation](#page-55-3) that is referenced by [ServiceMethodDeployment](#page-135-2) in the role [method](#page-135-3) shall be defined in the context of a [ServiceInterface](#page-53-1) that is referenced by the [ServiceInterfaceDeployment](#page-134-2) in the role [serviceInterface](#page-134-3) that

<span id="page-134-1"></span>**[TPS\_MANI\_03038] Purpose of [ServiceEventDeployment](#page-135-1)** d The [Ser](#page-135-1)[viceEventDeployment](#page-135-1) meta-class provides the ability to define middleware transport layer specific configuration settings relevant for an [event](#page-135-4) that is defined in

<span id="page-134-5"></span>**[constr\_3301] Allowed [ServiceEventDeployment](#page-135-1).[event](#page-135-4) references** d The [VariableDataPrototype](#page-54-2) that is referenced by [ServiceEventDeployment](#page-135-1) in the role [event](#page-135-4) shall be defined in the context of a [ServiceInterface](#page-53-1) that is referenced

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

by the [ServiceInterfaceDeployment](#page-134-2) in the role [serviceInterface](#page-134-3) that con-

<span id="page-135-0"></span>**[TPS\_MANI\_03039] Purpose of [ServiceFieldDeployment](#page-136-1)** d The [Service-](#page-136-1)[FieldDeployment](#page-136-1) meta-class provides the ability to define middleware transport layer specific configuration settings relevant for a [field](#page-136-2) that is defined in the context

<span id="page-135-5"></span>**[constr\_3302] Allowed [ServiceFieldDeployment](#page-136-1).[field](#page-136-2) references** d The [Field](#page-54-1) that is referenced by [ServiceFieldDeployment](#page-136-1) in the role [field](#page-136-2) shall be defined in the context of a [ServiceInterface](#page-53-1) that is referenced by the [ServiceIn](#page-134-2)[terfaceDeployment](#page-134-2) in the role [serviceInterface](#page-134-3) that contains the [Service-](#page-136-1)

*Note* This abstract meta-class represents the ability to specify a deployment of a Method to

<span id="page-135-1"></span>**Table 6.2: ServiceMethodDeployment**

*Note* This abstract meta-class represents the ability to specify a deployment of an Event to

**Table 6.3: ServiceEventDeployment**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

<span id="page-135-2"></span>0..1 ref Reference to a method that is deployed to a middleware transport layer.

0..1 ref Reference to an Event that is deployed to a middleware transport layer.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

tains the [ServiceEventDeployment](#page-135-1). c*()*

of a [ServiceInterface](#page-53-1). c*[\(RS\\_MANI\\_00008\)](#page-13-5)*

*Class* **ServiceMethodDeployment (abstract)**

a middleware transport layer.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **ServiceEventDeployment (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

a middleware transport layer.

[FieldDeployment](#page-136-1). c*()*

<span id="page-135-3"></span>method [ClientServerOp](#page-55-3) [eration](#page-55-3)

<span id="page-135-4"></span>event [VariableDataPr](#page-54-2) [ototype](#page-54-2)

*Class* **ServiceFieldDeployment (abstract)**

**Tags:** atp.Status=draft

<span id="page-136-1"></span>middleware transport layer.

*Attribute Type Mul. Kind Note*

<span id="page-136-0"></span>**6.1.1 SOME/IP Service Interface Deployment**

137 of 270

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

<span id="page-136-2"></span>field [Field](#page-54-1) 1 ref Reference to a Field that is deployed to a

This chapter describes the SOME/IP deployment of a [ServiceInterface](#page-53-1).

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Note* This abstract meta-class represents the ability to specify a deployment of a Field to a

**Table 6.4: ServiceFieldDeployment**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

middleware transport layer.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

> ARElement AtpBlueprint AtpBlueprintable AtpType

AutosarDataPrototype VariableDataPrototype

+event 0..\*

«atpVariation»

ServiceInterface

«atpVariation»

0..\* +field

AutosarDataPrototype Field + hasGetter :Boolean + hasNotifier :Boolean + hasSetter :Boolean

SomeipMethod + maximumSegmentLengthRequest :PositiveInteger [0..1] + maximumSegmentLengthResponse :PositiveInteger [0..1]

+get 0..1 +set 0..1

+event 0..1

AtpStructureElement Identifiable ClientServerOperation

> +field 1

«atpVariation» +method 0..\*

+ methodId :PositiveInteger

«atpUriDef»

+ separationTimeRequest :TimeValue [0..1] + separationTimeResponse :TimeValue [0..1] + transportProtocol :TransportLayerProtocolEnum

SomeipField

«enumeration» TransportLayerProtocolEnum

 udp tcp

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Identifiable

«atpUriDef»

+serviceInterface 0..1

> +method 0..1

«atpUriDef»

ServiceMethodDeployment

Identifiable

Identifiable

ServiceFieldDeployment

«atpUriDef»

SomeipEvent

+ maximumSegmentLength :PositiveInteger [0..1]

+ transportProtocol :TransportLayerProtocolEnum

+event 0..\*

Identifiable

+notifier 0..1

SomeipEventGroup + eventGroupId :PositiveInteger

**Figure 6.2: SOME/IP deployment of ServiceInterface**

<span id="page-137-0"></span>**[TPS\_MANI\_03040] SOME/IP ServiceInterface binding** d The [SomeipServiceIn](#page-138-1)[terface](#page-138-1) meta-class provides the ability to bind a [ServiceInterface](#page-53-1) to SOME/IP and to assign a SOME/IP Service identifier to the [ServiceInterface](#page-53-1) with the [ser-](#page-138-2)

— AUTOSAR CONFIDENTIAL —

ServiceEventDeployment

+ eventId :PositiveInteger

+eventGroup 0..\*

<span id="page-137-1"></span>[viceInterfaceId](#page-138-2) attribute. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

+ separationTime :TimeValue [0..1]

ARElement

SomeipServiceInterface + serviceInterfaceId :PositiveInteger

+eventDeployment

0..\*

+methodDeployment

0..\*

+fieldDeployment

0..\*

SomeipServiceInterfaceVersion + majorVersion :AnyVersionString + minorVersion :AnyVersionString

138 of 270

1 +serviceInterfaceVersion

ServiceInterfaceDeployment

PortInterface

**[TPS\_MANI\_03041] Definition of SOME/IP EventGroups** d The [SomeipServi](#page-138-1)[ceInterface](#page-138-1).[eventGroup](#page-138-3) allows to define SOME/IP *EventGroups* that are included in the SOME/IP Service and provide a logical grouping of events and notification events

<span id="page-138-8"></span>**[constr\_3304] Value of attribute [SomeipEventGroup](#page-139-2).[eventGroupId](#page-139-3) shall be unique** d The value of [eventGroupId](#page-139-3) shall be unique in the in the context of the

<span id="page-138-0"></span>**[TPS\_MANI\_03042] Definition of SOME/IP Service Version** d The [SomeipServi](#page-138-1)[ceInterface](#page-138-1).[serviceInterfaceVersion](#page-138-4) allows to define a major and a minor

<span id="page-138-7"></span>**[constr\_3303] ANY not allowed for [SomeipServiceInterface](#page-138-1).[serviceInter](#page-138-4)[faceVersion](#page-138-4)** d The value ANY is not allowed for the [majorVersion](#page-138-5) and [minorVer-](#page-139-4)

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceDeployments

messages.

Service.

**Table 6.5: SomeipServiceInterface**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This meta-class represents the ability to describe a version of a SOME/IP

<span id="page-138-1"></span>\* aggr SOME/IP EventGroups that are defined within the

1 aggr The SOME/IP major and minor Version of the

1 attr Major Version of the ServiceInterface. Value can

be set to a number that represents the Major Version of the searched service or to ANY.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ServiceInterface in SOME/IP. This Identifier is sent as Service ID in SOME/IP Service Discovery

SOME/IP ServiceClass.

**Tags:** atp.Status=draft

<span id="page-138-6"></span>**Tags:** atp.Status=draft

[sion](#page-139-4) of the [SomeipServiceInterface](#page-138-1).[serviceInterfaceVersion](#page-138-4). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable,](#page-248-0) [ServiceInterfaceDeployment](#page-134-2)

PositiveInteger 1 attr Unique Identifier that identifies the

used for publish/subscribe handling. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

version for the SOME/IP Service. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Note* SOME/IP configuration settings for a ServiceInterface.

*Attribute Type Mul. Kind Note*

[SomeipEventGr](#page-139-2)

[SomeipServiceI](#page-138-6) [nterfaceVersion](#page-138-6)

*Class* **SomeipServiceInterfaceVersion**

ServiceInterface.

AnyVersionStrin

*Base* ARObject

g

<span id="page-138-5"></span>majorVersi

139 of 270

on

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[oup](#page-139-2)

enclosing [SomeipServiceInterface](#page-138-1). c*()*

*Class* **SomeipServiceInterface**

<span id="page-138-3"></span>eventGrou

<span id="page-138-2"></span>serviceInte rfaceId

<span id="page-138-4"></span>serviceInte rfaceVersi

on

p

1 attr Minor Version of the ServiceInterface. Value can

<span id="page-139-2"></span>**Table 6.6: SomeipServiceInterfaceVersion**

*Note* Grouping of events and notification events inside a ServiceInterface in order to allow

EventGroup.

PositiveInteger 1 attr Unique Identifier that identifies the EventGroup in

**Table 6.7: SomeipEventGroup**

<span id="page-139-0"></span>**[TPS\_MANI\_03043] SOME/IP [VariableDataPrototype](#page-54-2) binding** d The [SomeipEvent](#page-140-2) meta-class provides the ability to bind a [VariableDataProto](#page-54-2)[type](#page-54-2) to SOME/IP and to assign a SOME/IP Event identifier to the [event](#page-135-4) with the

<span id="page-139-5"></span>**[constr\_3305] Value of attribute [SomeipEvent](#page-140-2).[eventId](#page-140-3) shall be unique** d The value of [eventId](#page-140-3) shall be unique in the in the context of the enclosing [SomeipSer](#page-138-1)[viceInterface](#page-138-1) and shall also not overlap with any defined [methodId](#page-142-0) used in the

<span id="page-139-1"></span>**[TPS\_MANI\_03050] Usage of [SomeipEvent](#page-140-2).[transportProtocol](#page-140-4)** d The value of [SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) defines over which Transport Layer Protocol

<span id="page-139-6"></span>**[constr\_3307] [SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) setting to [udp](#page-260-3) and the impact on [ProvidedSomeipServiceInstance](#page-153-1)s** d If [SomeipEvent](#page-140-2).[transportProto](#page-140-4)[col](#page-140-4) is set to [udp](#page-260-3) then each [ProvidedSomeipServiceInstance](#page-153-1) that refers the [SomeipServiceInterface](#page-138-1) in the role [serviceInterface](#page-148-0) shall only be mapped to a [Machine](#page-179-2) with a [SomeipServiceInstanceToMachineMapping](#page-143-1) that aggre-

<span id="page-139-7"></span>**[constr\_3308] [SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) setting to [tcp](#page-260-4) and the impact on [ProvidedSomeipServiceInstance](#page-153-1)s** d If [SomeipEvent](#page-140-2).[transportProto](#page-140-4)[col](#page-140-4) is set to [tcp](#page-260-4) then each [ProvidedSomeipServiceInstance](#page-153-1) that refers the [SomeipServiceInterface](#page-138-1) in the role [serviceInterface](#page-148-0) shall only be mapped

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

event [SomeipEvent](#page-140-2) \* ref Reference to an event that is part of the

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

be set to a number that represents the Minor Version of the searched service or to ANY.

SOME/IP. This Identifier is sent as Eventgroup ID in SOME/IP Service Discovery messages.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-139-4"></span>minorVersi

<span id="page-139-3"></span>eventGrou

140 of 270

pId

AnyVersionStrin

g

*Class* **SomeipEventGroup**

subscriptions.

[eventId](#page-140-3) attribute. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

context of the enclosing [SomeipServiceInterface](#page-138-1). c*()*

the [SomeipEvent](#page-140-2).[event](#page-135-4) is provided. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

gates a [portConfig](#page-143-2) with a configured [udpPort](#page-162-0). c*()*

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

on

to a [Machine](#page-179-2) with a [SomeipServiceInstanceToMachineMapping](#page-143-1) that aggre-

<span id="page-140-1"></span>**[TPS\_MANI\_03067] SOME/IP segmentation of [udp](#page-260-3) [SomeipEvent](#page-140-2)s** d If the [max](#page-140-5)[imumSegmentLength](#page-140-5) is set to a value and the data length is larger than [maximum-](#page-140-5)[SegmentLength](#page-140-5) then SOME/IP shall segment the [SomeipEvent](#page-140-2) into several packets

The sender shall wait the [separationTime](#page-140-6) between the transmissions of segments. On the reception side, SOME/IP re-assembles the received SOME/IP segments to the

<span id="page-140-8"></span>**[constr\_3351] SOME/IP segmentation allowed for [udp](#page-260-3) [SomeipEvent](#page-140-2)s** d Attribute [SomeipEvent](#page-140-2).[maximumSegmentLength](#page-140-5) shall only be used if the value of attribute

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceEvent](#page-135-1)

<span id="page-140-3"></span>eventId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

messages.

PositiveInteger 0..1 attr This attribute describes the length in bytes of the

SOME/IP TP bytes.

over the network.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

segments.

**Table 6.8: SomeipEvent**

<span id="page-140-0"></span>**[TPS\_MANI\_03044] SOME/IP [ClientServerOperation](#page-55-3) binding** d The [Someip-](#page-142-1)[Method](#page-142-1) meta-class provides the ability to bind a [ClientServerOperation](#page-55-3) to SOME/IP and to assign a SOME/IP Method identifier to the [method](#page-135-3) with the [metho-](#page-142-0)

— AUTOSAR CONFIDENTIAL —

identifies the Event in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP segment. This includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional

If this attribute is set to a value and the data length is larger than maximumSegmentLength then the corresponding SOME/IP message will be

segmented into smaller parts that are transmitted

SOME/IP shall wait between the transmissions of

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

1 attr This attribute defines over which Transport Layer Protocol this event is intended to be sent.

gates a [portConfig](#page-143-2) with a configured [tcpPort](#page-162-1). c*()*

[SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) is set to [udp](#page-260-3). c*()*

*Note* SOME/IP configuration settings for an Event.

<span id="page-140-2"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[Deployment](#page-135-1)

[TransportLayer](#page-260-5) [ProtocolEnum](#page-260-5)

<span id="page-140-7"></span>[dId](#page-142-0) attribute. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

and transmit them over the network.

*Class* **SomeipEvent**

<span id="page-140-5"></span>maximumS egmentLen

<span id="page-140-6"></span>separation Time

<span id="page-140-4"></span>transportPr otocol

141 of 270

gth

original [SomeipEvent](#page-140-2). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

**[constr\_3306] Value of attribute [methodId](#page-142-0) shall be unique per [SomeipServi](#page-138-1)[ceInterface](#page-138-1)** d The value of [methodId](#page-142-0) shall be unique in the in the context of the enclosing [SomeipServiceInterface](#page-138-1) and shall also not overlap with any defined

<span id="page-141-0"></span>**[TPS\_MANI\_03051] Usage of [SomeipMethod](#page-142-1).[transportProtocol](#page-142-2)** d The value of [SomeipMethod](#page-142-1).[transportProtocol](#page-142-2) defines over which Transport Layer Protocol

<span id="page-141-3"></span>**[constr\_3309] [SomeipMethod](#page-142-1).[transportProtocol](#page-142-2) setting to [udp](#page-260-3) and the impact on [ProvidedSomeipServiceInstance](#page-153-1)s** d If [SomeipMethod](#page-142-1).[transport-](#page-142-2)[Protocol](#page-142-2) is set to [udp](#page-260-3) then each [ProvidedSomeipServiceInstance](#page-153-1) that refers the [SomeipServiceInterface](#page-138-1) in the role [serviceInterface](#page-148-0) shall only be mapped to a [Machine](#page-179-2) with a [SomeipServiceInstanceToMachineMapping](#page-143-1) that

<span id="page-141-4"></span>**[constr\_3310] [SomeipMethod](#page-142-1).[transportProtocol](#page-142-2) setting to [tcp](#page-260-4) and the impact on [ProvidedSomeipServiceInstance](#page-153-1)s** d If [SomeipMethod](#page-142-1).[transport-](#page-142-2)[Protocol](#page-142-2) is set to [tcp](#page-260-4) then each [ProvidedSomeipServiceInstance](#page-153-1) that refers the [SomeipServiceInterface](#page-138-1) in the role [serviceInterface](#page-148-0) shall only be mapped to a [Machine](#page-179-2) with a [SomeipServiceInstanceToMachineMapping](#page-143-1) that

<span id="page-141-1"></span>**[TPS\_MANI\_03068] SOME/IP segmentation of [SomeipMethod](#page-142-1) Calls** d If the [maxi](#page-142-3)[mumSegmentLengthRequest](#page-142-3) is set to a value and the data length is larger than [max](#page-142-3)[imumSegmentLengthRequest](#page-142-3) then SOME/IP shall segment the [SomeipMethod](#page-142-1)

The sender shall wait the [separationTimeRequest](#page-142-4) between the transmissions of segments. On the reception side, SOME/IP re-assembles the received SOME/IP seg-

<span id="page-141-2"></span>**[TPS\_MANI\_03069] SOME/IP segmentation of [SomeipMethod](#page-142-1) Responses** d If the [maximumSegmentLengthResponse](#page-142-5) is set to a value and the data length is larger than [maximumSegmentLengthResponse](#page-142-5) then SOME/IP shall segment the [Someip-](#page-142-1)[Method](#page-142-1) Response-Message into several packets and transmit them over the network.

The sender shall wait the [separationTimeResponse](#page-142-6) between the transmissions of segments. On the reception side, SOME/IP re-assembles the received SOME/IP segments to the original [SomeipMethod](#page-142-1) Response-Message. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

<span id="page-141-5"></span>**[constr\_3352] SOME/IP segmentation allowed for udp [SomeipMethod](#page-142-1)s** d [SomeipMethod](#page-142-1).[maximumSegmentLengthRequest](#page-142-3) and [SomeipMethod](#page-142-1).[maxi](#page-142-5)[mumSegmentLengthResponse](#page-142-5) shall only be used if [SomeipMethod](#page-142-1).[transport-](#page-142-2)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[eventId](#page-140-3) used in the context of the enclosing [SomeipServiceInterface](#page-138-1). c*()*

this method is provided. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

[Protocol](#page-142-2) is set to udp. c*()*

142 of 270

aggregates a [portConfig](#page-143-2) with a configured [udpPort](#page-162-0). c*()*

aggregates a [portConfig](#page-143-2) with a configured [tcpPort](#page-162-1). c*()*

Call-Message into several packets and transmit them over the network.

ments to the original [SomeipMethod](#page-142-1) Call-Message. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Class* **SomeipMethod**

<span id="page-142-3"></span>maximumS egmentLen gthReques

<span id="page-142-5"></span>maximumS egmentLen gthRespon

<span id="page-142-4"></span>separation TimeRequ

<span id="page-142-6"></span>separation TimeResp onse

<span id="page-142-2"></span>transportPr otocol

143 of 270

[TransportLayer](#page-260-5) [ProtocolEnum](#page-260-5)

est

se

t

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceMethod](#page-135-2)

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

over the network.

over the network.

messages.

be divided.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

will be divided.

**Table 6.9: SomeipMethod**

— AUTOSAR CONFIDENTIAL —

<span id="page-142-0"></span>methodId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

SOME/IP segment into which the Method Call Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthRequest then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

SOME/IP segment into which the Method Return Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthResponse then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

identifies the Method in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP shall wait between the transmissions of segments into which the Method Call Message will

SOME/IP shall wait between the transmissions of segments into which the Method Return Message

1 attr This attribute defines over which Transport Layer

Protocol this method is intended to be sent.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* SOME/IP configuration settings for a Method.

<span id="page-142-1"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[Deployment](#page-135-2)

*Class* **SomeipServiceInstanceToMachineMapping**

*Attribute Type Mul. Kind Note*

Mappings

g

g

<span id="page-143-2"></span>portConfig [ServiceInstance](#page-161-1)

[Field](#page-144-1).[notifier](#page-144-2).[eventId](#page-140-3).

[Field](#page-144-1).[get](#page-144-3).[methodId](#page-142-0).

[str\\_3305\]](#page-139-5).

144 of 270

[PortConfig](#page-161-1)

vides the ability to bind a [Field](#page-54-1) to SOME/IP.

[Field](#page-144-1).[set](#page-144-4).[methodId](#page-142-0) c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

Ip4AddressStrin

Ip6AddressStrin

<span id="page-143-3"></span>ipv4Multica stIpAddres

<span id="page-143-4"></span>ipv6Multica stIpAddres

s

s

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceMapping

CommunicationConnector of a Machine. In this step the network configuration (IP Address, Transport Protocol, Port Number) for the ServiceInstance is defined.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstanceToMachine

0..1 attr Multicast IPv4 Address that is transmitted in the

ProvidedSomeipServiceInstance.

0..1 attr Multicast IPv6 Address that is transmitted in the

ProvidedSomeipServiceInstance.

\* aggr Transport Layer Protocol configuration for a ServiceInstance that is mapped to a CommunicationConnector of a Machine.

**Tags:** atp.Status=draft

<span id="page-143-1"></span>EventGroupSubscribeAck message for all available EventGroups that are available in the

EventGroupSubscribeAck message for all available EventGroups that are available in the

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable,](#page-248-0) [ServiceInstanceToMachineMapping](#page-150-1)

**Table 6.10: SomeipServiceInstanceToMachineMapping**

<span id="page-143-0"></span>**[TPS\_MANI\_03057] SOME/IP [Field](#page-54-1) binding** d The [SomeipField](#page-144-1) meta-class pro-

If the [Field](#page-54-1) contains a notifier ([hasNotifier](#page-54-5) = true) it is possible to assign a SOME/IP notifier identifier to the [field](#page-136-2) by setting the value of attribute [Someip-](#page-144-1)

If the [Field](#page-54-1) contains a getter method ([hasGetter](#page-54-4) = true) it is possible to assign a SOME/IP notifier identifier to the [field](#page-136-2) by setting the value of attribute [Someip-](#page-144-1)

If the [Field](#page-54-1) contains a setter method ([hasSetter](#page-54-6) = true) it is possible to assign a SOME/IP notifier identifier to the [field](#page-136-2) by setting the value of attribute [Someip-](#page-144-1)

Please note that each [methodId](#page-142-0) and each [eventId](#page-140-3) of a [SomeipField](#page-144-1) shall be unique in the context of a [ServiceInterface](#page-53-1) as defined in [\[constr\\_3306\]](#page-140-7) and [\[con-](#page-139-5)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* This meta-class allows to map SomeipServiceInstances to a

*Class* **SomeipField**

*Note* SOME/IP configuration settings for a Field.

<span id="page-144-1"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[VariableDataPrototype](#page-54-2) in the role [event](#page-135-4). c*()*

<span id="page-144-0"></span>**6.1.2 User Defined Service Interface**

local IPC communication.

145 of 270

erence a [ClientServerOperation](#page-55-3) in the role [method](#page-135-3). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceFieldDeployment](#page-136-1)

<span id="page-144-3"></span>get [SomeipMethod](#page-142-1) 0..1 aggr This aggregation represents the setting of the get

<span id="page-144-2"></span>notifier [SomeipEvent](#page-140-2) 0..1 aggr This aggregation represents the settings of the

<span id="page-144-4"></span>set [SomeipMethod](#page-142-1) 0..1 aggr This aggregation represents the settings of the set method

**Table 6.11: SomeipField**

<span id="page-144-5"></span>**[constr\_3362] [SomeipEvent](#page-140-2)s aggregated by a [SomeipField](#page-144-1)** d A [SomeipEvent](#page-140-2) that is aggregated by a [SomeipField](#page-144-1) in the role [notifier](#page-144-2) shall not reference a

<span id="page-144-6"></span>**[constr\_3363] [SomeipMethod](#page-142-1)s aggregated by a [SomeipField](#page-144-1)** d A [Someip-](#page-142-1)[Method](#page-142-1) that is aggregated by a [SomeipField](#page-144-1) in the role [get](#page-144-3) or [set](#page-144-4) shall not ref-

This chapter describes a user defined deployment of a [ServiceInterface](#page-53-1) to a middleware technology that is not standardized by AUTOSAR. Such [UserDefinedSer](#page-146-2)[viceInterfaceDeployment](#page-146-2) can for example also be used to describe a machine

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

method.

notifier.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

> ARElement AtpBlueprint AtpBlueprintable AtpType

AutosarDataPrototype VariableDataPrototype

+event 0..\*

ServiceInterface

AutosarDataPrototype Field + hasGetter :Boolean + hasNotifier :Boolean + hasSetter :Boolean

«atpVariation»

0..\* +field «atpVariation»

+event 0..1

AtpStructureElement Identifiable ClientServerOperation

«atpVariation» +method 0..\*

> +field 1

«atpUriDef»

«atpUriDef» +method 0..1

+serviceInterface 0..1

«atpUriDef»

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Identifiable

ServiceMethodDeployment

Identifiable

UserDefinedServiceInterfaceDeployment UserDefinedEventDeployment UserDefinedFieldDeployment UserDefinedMethodDeployment

**Figure 6.3: User defined deployment of ServiceInterface**

<span id="page-145-0"></span>**[TPS\_MANI\_03045] UserDefined [ServiceInterface](#page-53-1) binding** d The [UserDe](#page-146-2)[finedServiceInterfaceDeployment](#page-146-2) meta-class provides the ability to bind a [ServiceInterface](#page-53-1) that is referenced in the role [serviceInterface](#page-134-3) to a middle-

Please note that [UserDefinedServiceInterfaceDeployment](#page-146-2) is [Identifiable](#page-242-0) and therefore is able to describe special data (sdg) which is not represented by the

— AUTOSAR CONFIDENTIAL —

ware technology that is not standardized by AUTOSAR. c*[\(RS\\_MANI\\_00014\)](#page-13-6)*

Identifiable

ServiceFieldDeployment

«atpUriDef»

ServiceEventDeployment

+fieldDeployment

0..\*

+eventDeployment

0..\*

+methodDeployment

0..\*

ARElement

ServiceInterfaceDeployment

standard model.

146 of 270

PortInterface

*Class* **UserDefinedServiceInterfaceDeployment**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **UserDefinedEventDeployment**

<span id="page-146-3"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Class* **UserDefinedMethodDeployment**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

[Deployment](#page-135-2)

*Note* UserDefined configuration settings for a Method.

[Deployment](#page-135-1)

model.

147 of 270

*Note* UserDefined configuration settings for a ServiceInterface.

that is not standardized by AUTOSAR. c*[\(RS\\_MANI\\_00014\)](#page-13-6)*

*Note* UserDefined configuration settings for an Event.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable,](#page-248-0) [ServiceInterfaceDeployment](#page-134-2)

**Table 6.12: UserDefinedServiceInterfaceDeployment**

<span id="page-146-0"></span>**[TPS\_MANI\_03046] User defined [VariableDataPrototype](#page-54-2) binding** d The [UserDefinedEventDeployment](#page-146-3) meta-class provides the ability to bind a [Vari](#page-54-2)[ableDataPrototype](#page-54-2) that is referenced in the role [event](#page-135-4) to a middleware technology

Please note that [UserDefinedEventDeployment](#page-146-3) is [Identifiable](#page-242-0) and therefore is able to describe special data (sdg) which is not represented by the standard model.

**Table 6.13: UserDefinedEventDeployment**

<span id="page-146-1"></span>**[TPS\_MANI\_03047] User defined [ClientServerOperation](#page-55-3) binding** d The [UserDefinedMethodDeployment](#page-146-4) meta-class provides the ability to bind a [ClientServerOperation](#page-55-3) that is referenced in the role [method](#page-135-3) to a middleware

Please note that [UserDefinedMethodDeployment](#page-146-4) is [Identifiable](#page-242-0) and therefore is able to describe special data (sdg) which is not represented by the standard

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceEvent](#page-135-1)

technology that is not standardized by AUTOSAR. c*[\(RS\\_MANI\\_00014\)](#page-13-6)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceMethod](#page-135-2)

— AUTOSAR CONFIDENTIAL —

<span id="page-146-4"></span>Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-146-2"></span>**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceDeployments

ARElement

ServiceInterfaceDeployment +serviceInterface

0..1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Table 6.14: UserDefinedMethodDeployment**

<span id="page-147-1"></span>**[TPS\_MANI\_03048] User defined [Field](#page-54-1) binding** d The [UserDefinedFieldDe](#page-147-2)[ployment](#page-147-2) meta-class provides the ability to bind a [Field](#page-54-1) that is referenced in the role [field](#page-136-2) to a middleware technology that is not standardized by AUTOSAR. c

Please note that [UserDefinedFieldDeployment](#page-147-2) is [Identifiable](#page-242-0) and therefore is able to describe special data (sdg) which is not represented by the standard model.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [ServiceFieldDeployment](#page-136-1)

**Table 6.15: UserDefinedFieldDeployment**

An [AdaptivePlatformServiceInstance](#page-148-1) makes the functionality of a [Servi](#page-53-1)[ceInterface](#page-53-1) available on the *AUTOSAR adaptive platform*. Several [Adaptive-](#page-148-1)[PlatformServiceInstance](#page-148-1)s may be set up for the same [ServiceInterface](#page-53-1). They deliver the same functionality, but for different purposes and/or to different users.

The [ProvidedApServiceInstance](#page-148-2) represents a provider that offers the functionality of a [ServiceInterface](#page-53-1) with particular properties. Clients that are represented by the [RequiredApServiceInstance](#page-148-3) observe offers and choose a provider with

**Figure 6.4: Modeling of the [AdaptivePlatformServiceInstance](#page-148-1)**

— AUTOSAR CONFIDENTIAL —

ARElement

AdaptivePlatformServiceInstance

ProvidedApServiceInstance RequiredApServiceInstance

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*[\(RS\\_MANI\\_00014\)](#page-13-6)*

*Class* **UserDefinedFieldDeployment**

<span id="page-147-2"></span>**Tags:** atp.Status=draft

<span id="page-147-0"></span>**6.2 Service Instance Deployment**

respect to service properties.

148 of 270

*Attribute Type Mul. Kind Note* – – – – –

*Note* UserDefined configuration settings for a Field.

Note that the abstract meta-class [AdaptivePlatformServiceInstance](#page-148-1) is derived from [ARElement](#page-233-2). This means that all meta-classes derived from [AdaptivePlat](#page-148-1)[formServiceInstance](#page-148-1) can be declared on the M1 level as part of an [ARPackage](#page-233-1)

*Note* This meta-class represents the ability to describe the existence and configuration of a

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table 6.16: AdaptivePlatformServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a

<span id="page-148-2"></span>**Table 6.17: RequiredApServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Table 6.18: ProvidedApServiceInstance**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

*Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

0..1 ref Reference to a ServiceInterfaceDeployment that

by the ServiceInstance.

<span id="page-148-3"></span>**Tags:** atp.Status=draft

<span id="page-148-1"></span>identifies the ServiceInterface that is represented

and thus can be used in several different Manifest descriptions.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

provided service instance in an abstract way.

required service instance in an abstract way.

*Class* **AdaptivePlatformServiceInstance (abstract)**

service instance in an abstract way.

PackageableElement, [Referrable](#page-248-0)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **RequiredApServiceInstance (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ProvidedApServiceInstance (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

[ServiceInterface](#page-134-2) [Deployment](#page-134-2)

<span id="page-148-0"></span>serviceInte rface

**Required Service Instance** • wheelSpeedFrontLeft • wheelSpeedFrontRight • wheelSpeedRearLeft • wheelSpeedRearRight

**Required Service Instance**

• vehicleState

There are two alternative ways to relate a [AdaptivePlatformServiceInstance](#page-148-1) with a [Machine](#page-179-2) as described in [\[TPS\\_MANI\\_03000\]](#page-150-0) and [\[TPS\\_MANI\\_03001\]](#page-149-0). Fig-

**- AUTOSAR Confidential -**

**Figure 6.5: Different approaches for ServiceInstanceMapping**

<span id="page-149-0"></span>**[TPS\_MANI\_03001] Mapping of [AdaptivePlatformServiceInstance](#page-148-1) to a [Ma](#page-179-2)[chine](#page-179-2)** d [ServiceInstanceToMachineMapping](#page-150-1) is used to assign an [Adaptive-](#page-148-1)[PlatformServiceInstance](#page-148-1) to (via a [CommunicationConnector](#page-156-0)) a [Machine](#page-179-2). This allows to define a "black box" machine view without any assumption on the application software but with all necessary information to configure the communication (e.g.

CommunicationConnector

**Figure 6.6: ServiceInstanceToMachineMapping**

— AUTOSAR CONFIDENTIAL —

ServiceInstanceToMachineMapping

Identifiable

0..\*

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+communicationConnector

ARElement

ARElement AtpStructureElement Machine

Application Component A <sup>R</sup>

Application Component B <sup>R</sup>

<span id="page-149-1"></span>SOME/IP Service Discovery

**Machine Machine**

ure [Figure](#page-149-1) [6.5](#page-149-1) shows both approaches in an example.

**Machine – Process – Service instance**

**Provided Service Instance** • wheelSpeedFrontLeft • wheelSpeedFrontRight

**Required Service Instance**

SOME/IP). c*[\(RS\\_MANI\\_00009\)](#page-13-7)*

ARElement

ARElement

+serviceInterface 0..1 +communicationConnector 0..1

+serviceInstance

0..1

AdaptivePlatformServiceInstance

ServiceInterfaceDeployment

150 of 270

• vehicleState

1

*Class* **ServiceInstanceToMachineMapping (abstract)**

PackageableElement, [Referrable](#page-248-0)

linking the Software Components with the middleware.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[Communication](#page-156-0) [Connector](#page-156-0)

[AdaptivePlatfor](#page-148-1) [mServiceInstan](#page-148-1)

[ce](#page-148-1)

[municationConnector](#page-150-2). c*()*

tion. c*[\(RS\\_MANI\\_00011\)](#page-13-3)*

[Config](#page-143-2). c*()*

151 of 270

<span id="page-150-2"></span>communic ationConn ector

serviceInst ance

CommunicationConnector of a Machine.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceMapping

*Note* This meta-class represents the ability to map a AdaptivePlatformServiceInstance to a

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-150-1"></span>0..1 ref Reference to the Machine to which the ServiceInstance is mapped.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Machine.

**Table 6.19: ServiceInstanceToMachineMapping**

Please note that the [ServiceInstanceToMachineMapping](#page-150-1) defines the base for the communication and shall always be defined. The usage of [ServiceInstanceToAp](#page-151-0)[plicationEndpointMapping](#page-151-0) however is optional and refines the configuration by

<span id="page-150-4"></span>**[constr\_3297] [SomeipServiceInstanceToMachineMapping](#page-143-1) only supports a single Address Family** d A [SomeipServiceInstanceToMachineMapping](#page-143-1) shall only support a single Address Family, i.e. either IPv4 or IPv6. The address family shall be consistent with the [Ipv4Configuration](#page-158-0)/[Ipv6Configuration](#page-159-0) of the [NetworkEndpoint](#page-158-1) referenced by the [EthernetCommunicationConnector](#page-156-1) that is referenced by the [SomeipServiceInstanceToMachineMapping](#page-143-1) in the role [com-](#page-150-2)

<span id="page-150-3"></span>**[constr\_3291] [SomeipServiceInstanceToMachineMapping](#page-143-1).[portConfig](#page-143-2) aggregation restriction** d A [SomeipServiceInstanceToMachineMapping](#page-143-1) is not allowed to aggregate more than one [ServiceInstancePortConfig](#page-161-1) in the role [port-](#page-143-2)

<span id="page-150-0"></span>**[TPS\_MANI\_03000] Mapping of [AdaptivePlatformServiceInstance](#page-148-1) to [Port-](#page-246-0)[Prototype](#page-246-0)s** d [ServiceInstanceToApplicationEndpointMapping](#page-151-0) is used to assign an [AdaptivePlatformServiceInstance](#page-148-1) to a [PortPrototype](#page-246-0) of a [SwComponentType](#page-92-0). This allows to define how specific [PortPrototype](#page-246-0)s of a Software Component are represented in the middleware in terms of the service configura-

In other words, the "outside" appearance of a [PortPrototype](#page-246-0) from the middleware point of view is the [AdaptivePlatformServiceInstance](#page-148-1), resp. the concrete subclasses [RequiredApServiceInstance](#page-148-3) and [ProvidedApServiceInstance](#page-148-2).

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 ref Reference to a ServiceInstance that is mapped to

ARElement

ARElement AtpClassifier

ARElement

AdaptivePlatformServiceInstance

Process

+process 0..1

+serviceInstance

0..1 +transportLayerIndependentInstanceId +serviceInterface 0..1

**Figure 6.7: ServiceInstanceToPortPrototypeMapping**

ServiceInstance to an ApplicationEndpoint. The ApplicationEndpoint is either

Executable or as an alternative as a TransportLayerIndependentInstanceId.

represented in the middleware in terms of service configuration.

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

process [Process](#page-118-0) 0..1 ref Reference to the Process in which the Executable

— AUTOSAR CONFIDENTIAL —

With this mapping it is possible to define how specific ApplicationEndpoints are

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstanceToApplication

[PortPrototype](#page-246-0) 0..1 iref Reference to a specific PortPrototypes that

represents the ServiceInstance.

that contains the SoftwareComponent and the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

referenced PortPrototype is executed.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

represented by a PortPrototype of a Software Component defined in the context of an

0..1

<span id="page-151-0"></span>ServiceInterfaceDeployment

ARElement

AtpPrototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceMapping *Note* This meta-class represents the ability to assign a transport layer dependent

*Class* **ServiceInstanceToApplicationEndpointMapping**

AtpBlueprintable AtpPrototype

ServiceInstanceToApplicationEndpointMapping

«instanceRef,atpUriDef»

0..1

+portPrototype

TransportLayerIndependentInstanceId

EndpointMappings

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

+ instanceId :String

portPrototy

152 of 270

pe

PortPrototype

0..1 ref Reference to a ServiceInstance that is

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Transport Layer.

**Table 6.20: ServiceInstanceToApplicationEndpointMapping**

Meta-classes [ProvidedApServiceInstance](#page-148-2) and [RequiredApServiceIn](#page-148-3)[stance](#page-148-3) are abstract and this allows for using specific derived classes that fit the underlying middleware (e.g. SOME/IP). The following sub-chapters will detail the

In the case of SOME/IP used as the middleware the derived meta-classes are [ProvidedSomeipServiceInstance](#page-153-1) resp. [RequiredSomeipServiceInstance](#page-170-1). These meta-classes also carry attributes that apply for the service discovery on

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

mapped group of PortPrototypes.

0..1 ref Reference to a specific instanceId that represents

represented in the Software Component by the

the ApplicationEndpoint that is independent of the

serviceInst ance

transportL ayerIndepe ndentInsta nceId

SOME/IP.

153 of 270

[AdaptivePlatfor](#page-148-1) [mServiceInstan](#page-148-1)

[TransportLayerI](#page-86-0) [ndependentInst](#page-86-0)

<span id="page-152-0"></span>**6.2.1 SOME/IP Service Instance Deployment**

[ce](#page-148-1)

[anceId](#page-86-0)

supported specializations.

RequiredSomeipServiceInstance + requiredServiceInstanceId :AnyServiceInstanceId [0..1]

SomeipServiceInterfaceVersion

+ majorVersion :AnyVersionString + minorVersion :AnyVersionString

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ARElement

ServiceInterfaceDeployment

ProvidedApServiceInstance RequiredApServiceInstance

0..1

+serviceInterface

SomeipSdServerServiceInstanceConfig + offerCyclicDelay :TimeValue [0..1] + serviceOfferTimeToLive :PositiveInteger

**Figure 6.8: SOME/IP Service Instances**

The [ProvidedSomeipServiceInstance](#page-153-1) defines the [serviceInstanceId](#page-154-2) for the Service Instance of the [SomeipServiceInterface](#page-138-1) that is referenced with the [ser-](#page-148-0)

It means that the Server on which the [ProvidedSomeipServiceInstance](#page-153-1) is deployed offers the Service Instance over SOME/IP with the [serviceInstanceId](#page-154-2) and

*Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement,

— AUTOSAR CONFIDENTIAL —

<span id="page-153-1"></span>[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [ProvidedApService](#page-148-2)

+providedEventGroup 0..\* +sdServerConfig 0..1 +requiredServiceVersion 0..1

ProvidedSomeipServiceInstance

Identifiable

<span id="page-153-0"></span>**6.2.1.1 Provided Service Instance**

*Class* **ProvidedSomeipServiceInstance**

[Instance,](#page-148-2) [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

[viceInterface](#page-148-0) reference.

[serviceInterfaceId](#page-138-2).

154 of 270

ARElement

AdaptivePlatformServiceInstance

+ serviceInstanceId :PositiveInteger

SomeipProvidedEventGroup + multicastThreshold :PositiveInteger

\* aggr List of EventGroups that are provided by the

0..1 aggr Server specific configuration settings relevant for the SOME/IP service discovery.

service discovery to identify the instance of the

Service Instance.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PositiveInteger 1 attr Identification number that is used by SOME/IP

service.

**Table 6.21: ProvidedSomeipServiceInstance**

<span id="page-154-5"></span>**[constr\_3287] Mandatory information of a [ProvidedSomeipServiceInstance](#page-153-1)** d The [ProvidedSomeipServiceInstance](#page-153-1) shall always define the [serviceIn-](#page-154-2)

In addition to the service identification properties a SOME/IP offer message contains so called endpoint options that define how the service instance is reachable by clients.

In SOME/IP the Offer service entry references IPv4 or IPv6 Endpoint options to indicate to the client where the server accepts the method calls and where the server sends the

Such an Endpoint contains the IP address of the sender. The IP address configuration

<span id="page-154-0"></span>**[TPS\_MANI\_03002] IP configuration for a [ProvidedSomeipServiceInstance](#page-153-1)** d A [ProvidedSomeipServiceInstance](#page-153-1) can be mapped to a [CommunicationCon](#page-156-0)[nector](#page-156-0) of a [Machine](#page-179-2) with the [SomeipServiceInstanceToMachineMapping](#page-143-1).

With this mapping an assignment of the [ProvidedSomeipServiceInstance](#page-153-1) to a unicast IP Address is established since the [EthernetCommunicationConnec](#page-156-1)[tor](#page-156-1) refers to a [NetworkEndpoint](#page-158-1) in the role [unicastNetworkEndpoint](#page-157-2). c

<span id="page-154-1"></span>**[TPS\_MANI\_03003] [ProvidedSomeipServiceInstance](#page-153-1) Fanout** d It is allowed to map the same [ProvidedSomeipServiceInstance](#page-153-1) to different [Communication-](#page-156-0)[Connector](#page-156-0)s of a [Machine](#page-179-2). In such a case, several [SomeipServiceInstance-](#page-143-1)

This allows for offering the same [ProvidedSomeipServiceInstance](#page-153-1) on different VLANs or even on different [CommunicationCluster](#page-155-0)s. c*[\(RS\\_MANI\\_00009,](#page-13-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-154-4"></span>providedEv entGroup

<span id="page-154-3"></span>sdServerC onfig

<span id="page-154-2"></span>serviceInst anceId

[stanceId](#page-154-2). c*()*

event messages.

*[RS\\_MANI\\_00024\)](#page-14-1)*

155 of 270

**6.2.1.1.1 IP Configuration**

is described in this chapter.

*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

[ToMachineMapping](#page-143-1)s shall be defined.

[SomeipProvide](#page-168-2) [dEventGroup](#page-168-2)

[SomeipSdServe](#page-164-2) [rServiceInstanc](#page-164-2)

[eConfig](#page-164-2)

CommunicationConnector

EthernetCommunicationConnector + maximumTransmissionUnit :PositiveInteger [0..1]

<span id="page-155-0"></span>+ pncFilterDataMask :PositiveUnlimitedInteger [0..1]

+ pathMtuEnabled :Boolean [0..1] + pathMtuTimeout :TimeValue [0..1]

+communicationConnector 0..\*

+communicationConnector

**Figure 6.9: [SomeipServiceInstanceToMachineMapping](#page-143-1) with TP and IP configuration**

A cluster describes the ensemble of ECUs, which are linked by a communication medium of arbitrary topology (bus, star, ring, ...). The nodes within the cluster share the same communication protocol, which may be event-triggered, time-triggered or a

0..1 attr Channels speed in bits/s.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology *Note* The CommunicationCluster is the main element to describe the topological

A CommunicationCluster aggregates one or more physical channels.

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

*Class* **atpVariation CommunicationCluster (abstract)**

connection of communicating ECUs.

**Tags:** vh.latestBindingTime=postBuild

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

baudrate PositiveUnlimite dInteger

156 of 270

combination of both.

0..1

Machine

Identifiable

ARElement AtpStructureElement

SomeipServiceInstanceToMachineMapping + ipv4MulticastIpAddress :Ip4AddressString [0..1] + ipv6MulticastIpAddress :Ip6AddressString [0..1]

+portConfig 0..\*

ServiceInstanceToMachineMapping

AdaptivePlatformServiceInstance

+serviceInstance 0..1

ServiceInstancePortConfig

ARElement

ARElement

TransportProtocolPort

+udpPort 0..1 +tcpPort 0..1 +eventMulticastUdpPort 0..1

+ portNumber :PositiveInteger

1..\* aggr This relationship defines which channel element

may have one or more channels.

Point.shortLabel

String 0..1 attr The name of the protocol used.

String 0..1 attr The version of the protocol used.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology *Note* The connection between the referencing ECU and the referenced channel via the

<span id="page-156-0"></span>**Table 6.22: CommunicationCluster**

<span id="page-156-1"></span>**Table 6.23: CommunicationConnector**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Base* ARObject, [CommunicationConnector,](#page-156-0) [Identifiable,](#page-242-0) MultilanguageReferrable,

Connectors are used to describe the bus interfaces of the ECUs and to specify the sending/receiving behavior. Each CommunicationConnector has a reference to

Note: Several CommunicationConnectors can be assigned to one PhysicalChannel in

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

\* ref NetworkEndpoints

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming

TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU

ICMP "Packet Too Big" messages and stores a MTU value for each destination address.

value stored for each destination after n seconds.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

belongs to which cluster. A channel must be assigned to exactly one cluster, whereas a cluster

physicalCh annel

protocolNa

protocolVe rsion

me

[PhysicalChanne](#page-181-0)

*Class* **CommunicationConnector (abstract)**

exactly one communicationController.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Note* Ethernet specific attributes to the CommunicationConnector.

the scope of one ECU Instance.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **EthernetCommunicationConnector**

*Attribute Type Mul. Kind Note*

Topology

[Referrable](#page-248-0)

[NetworkEndpoi](#page-158-1)

[nt](#page-158-1)

maximumT ransmissio nUnit

networkEn dpoint

pathMtuEn abled

pathMtuTi meout

157 of 270

referenced controller.

[l](#page-181-0)

0..1 attr Bit mask for Ethernet Payload used to configure

introduction of additional PNCs.

System.pncVectorOffset.

**Tags:** atp.Status=draft

the machine.

**Table 6.24: EthernetCommunicationConnector**

<span id="page-157-4"></span>**[constr\_3288] IP configuration restriction for [unicastNetworkEndpoint](#page-157-2)s** d A [NetworkEndpoint](#page-158-1) that is referenced by a [EthernetCommunicationConnector](#page-156-1)

as [networkEndpointAddress](#page-158-2) that is defined in the unicast IP range according to

In SOME/IP, a server that offers a [ProvidedSomeipServiceInstance](#page-153-1) is able to

To indicate to the client to which Multicast IP address the event messages are send the Subscribe Eventgroup Acknowledgement entry contains a reference an IPv4 Multicast

**[TPS\_MANI\_03004] IPv4 Multicast event destination address** d Meta-class [SomeipServiceInstanceToMachineMapping](#page-143-1) defines the multicast IPv4 address to which the [event](#page-53-2)s and notification events are send with the attribute

<span id="page-157-1"></span>**[TPS\_MANI\_03061] IPv6 Multicast event destination address** d Meta-class [SomeipServiceInstanceToMachineMapping](#page-143-1) defines the multicast IPv6 address to which the [event](#page-53-2)s and notification events are sent with the attribute

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 ref Network Endpoint that defines the IPAddress of

wakeup.

the Ethernet Transceiver for partial network

This attribute should not be computed from the pncIdentifier values in order to support future

Note that for one EcuInstance all contributing pncFilterDataMask will be bitwise ORed to obtain the value of UdpNmPnFilterMaskByte. Note that this data mask is calculated over the whole payload (8 Byte) of the NmPdu ignoring the leading bytes which do not contain pncVector information. The number of leading bytes which shall be ignored is equivalent to the value of

pncFilterD ataMask

<span id="page-157-2"></span>unicastNet workEndpo

int

158 of 270

PositiveUnlimite

[NetworkEndpoi](#page-158-1)

• [Ipv4Configuration](#page-158-0) or

<span id="page-157-0"></span>Option and/or and IPv6 Multicast Option.

• [Ipv6Configuration](#page-159-0)

in the role [unicastNetworkEndpoint](#page-157-2) shall have either

the rules defined in [\[TPS\\_MANI\\_03005\]](#page-157-3) and [\[TPS\\_MANI\\_03006\]](#page-158-3). c*()*

[ipv4MulticastIpAddress](#page-143-3). c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

<span id="page-157-3"></span>[ipv6MulticastIpAddress](#page-143-4). c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

send events and notification events to an IP-Multicast address.

[nt](#page-158-1)

dInteger

**[TPS\_MANI\_03005] IPv4 Multicast address range** d The IPv4 addresses reserved for multicast communication are in the range 224.0.0.0 through 239.255.255.255. Addresses between 0.0.0.0 and 223.255.255.255 are reserved for unicast communica-

<span id="page-158-3"></span>**[TPS\_MANI\_03006] IPv6 Multicast address range** d IPv6 multicast addresses are distinguished from unicast addresses by the value of the high-order octet of the addresses: a value of 0xFF (binary 11111111) identifies an address as an address reserved for multicast communication; any other value identifies an address as a unicast

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC

String 0..1 attr Defines the fully qualified domain name (FQDN)

1..\* aggr Definition of a Network Address.

DDRESSES

<span id="page-158-4"></span>**Table 6.25: NetworkEndpoint**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* To build a valid network endpoint address there has to be either one MAC multicast group reference or an ipv4 configuration or an ipv6 configuration.

<span id="page-158-0"></span>**Table 6.26: NetworkEndpointAddress**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

e.g. some.example.host.

0..1 aggr Defines the network infrastructure services provided or consumed.

**Tags:** xml.namePlural=NETWORK-ENDPOINT-A

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

priority PositiveInteger 0..1 attr Priority of this Network-Endpoint.

tion. c*()*

address. c*()*

fullyQualifi edDomain Name

infrastructu reServices

<span id="page-158-2"></span>networkEn dpointAddr

ess

*Class* **NetworkEndpoint**

<span id="page-158-1"></span>Topology

multicast address).

InfrastructureSe

[NetworkEndpoi](#page-158-4) [ntAddress](#page-158-4)

rvices

Topology

*Class* **Ipv4Configuration**

Topology

*Base* ARObject

159 of 270

*Attribute Type Mul. Kind Note*

*Class* **NetworkEndpointAddress (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Note* Internet Protocol version 4 (IPv4) configuration.

*Base* ARObject, [NetworkEndpointAddress](#page-158-4) *Attribute Type Mul. Kind Note*

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

TimeToLive field is to avoid a situation in which an undeliverable datagram keeps circulating on a

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

addressing (i.e. to one of multiple receivers).

from the destination host (Range 0..255)

means that n gateways separate the source host

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

ttl PositiveInteger 0..1 attr Lifespan of data (0..255). The purpose of the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

system.

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

Boolean 0..1 attr This attribute is used to enable anycast

hopCount PositiveInteger 0..1 attr The distance between two hosts. The hop count n

— AUTOSAR CONFIDENTIAL —

with a lower priority.

\* attr IP addresses of pre configured DNS servers.

0..1 attr IP address of the default router.

<span id="page-159-0"></span>**Table 6.27: Ipv4Configuration**

address.

with a lower priority.

0..1 attr IP address of the default gateway.

\* attr IP addresses of preconfigured DNS servers.

0..1 attr Defines the lifetime of a dynamically fetched IP

0..1 attr IPv4 Address. Notation: 255.255.255.255. The IP Address shall be declared in case the ipv4AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

0..1 attr Network mask. Notation 255.255.255.255

assignmen tPriority

defaultGat eway

dnsServer Address

ipAddress KeepBeha vior

<span id="page-159-2"></span>ipv4Addres

<span id="page-159-1"></span>ipv4Addres sSource

networkMa

assignmen tPriority

defaultRou

dnsServer Address

enableAny cast

160 of 270

ter

s

sk

Ip4AddressStrin

Ip4AddressStrin

[IpAddressKeep](#page-187-1)

Ip4AddressStrin

[Ipv4AddressSo](#page-185-1) [urceEnum](#page-185-1)

Ip4AddressStrin

g

g

g

g

*Class* **Ipv6Configuration**

Topology

*Note* Internet Protocol version 6 (IPv6) configuration.

*Base* ARObject, [NetworkEndpointAddress](#page-158-4) *Attribute Type Mul. Kind Note*

Ip6AddressStrin

Ip6AddressStrin

g

g

[Enum](#page-187-1)

0..1 attr Defines the lifetime of a dynamically fetched IP

address that is the network prefix.

0..1 attr IPv6 Address. Notation: FFFF:...:FFFF. The IP Address shall be declared in case the ipv6AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

address.

PositiveInteger 0..1 attr IPv6 prefix length defines the part of the IPv6

**Table 6.28: Ipv6Configuration**

The IPv4 or IPv6 Endpoint option that is referenced in the SOME/IP Offer message contains besides the IP address the transport layer protocol (e.g. UDP or TCP), and

With the [SomeipServiceInstanceToMachineMapping](#page-143-1) the Transport Layer con-

The configuration attributes for the OfferService entry are available in the [Servi](#page-161-1)[ceInstancePortConfig](#page-161-1) that is aggregated by [SomeipServiceInstanceToMa-](#page-143-1)

The same element contains the Transport Layer configuration attributes for the IPv4/IPv6 Multicast Option that may be used in the SOME/IP SubscribeEvent-

<span id="page-160-0"></span>**[TPS\_MANI\_03007] Udp Transport Protocol Configuration for [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1)** d The meta-class [SomeipServiceInstanceToMa](#page-143-1)[chineMapping](#page-143-1).[portConfig](#page-143-2) defines with the [udpPort](#page-162-0) the Transport Protocol

This setting is used in an IPv4 or IPv6 Endpoint Option that is referenced by an Of-

<span id="page-160-1"></span>**[TPS\_MANI\_03008] Tcp Transport Protocol Configuration for [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1)** d The meta-class [SomeipServiceInstanceToMa](#page-143-1)[chineMapping](#page-143-1).[portConfig](#page-143-2) defines with the [tcpPort](#page-162-1) the Transport Protocol

This setting is used in an IPv4 or IPv6 Endpoint Option that is referenced by an Of-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

figuration attributes are assigned to the [ProvidedSomeipServiceInstance](#page-153-1).

ipAddress KeepBeha vior

ipAddress PrefixLeng

<span id="page-160-4"></span>ipv6Addres

<span id="page-160-3"></span>ipv6Addres sSource

th

s

[IpAddressKeep](#page-187-1)

Ip6AddressStrin

[Ipv6AddressSo](#page-186-0) [urceEnum](#page-186-0)

[Enum](#page-187-1)

g

**6.2.1.1.2 TP Configuration**

the port number of the sender.

GroupAck message.

161 of 270

[chineMapping](#page-143-1) in the role [portConfig](#page-143-2).

[portNumber](#page-163-0) for a UDP communication.

[portNumber](#page-163-0) for a TCP communication.

ferService entry. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

<span id="page-160-2"></span>ferService entry. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

**[TPS\_MANI\_03009] Tcp and Udp Transport Protocol Configuration for [Provid](#page-153-1)[edSomeipServiceInstance](#page-153-1)** d It is allowed to set [tcpPort](#page-162-1) and [udpPort](#page-162-0) in the

Such a setting shall be used to indicate that one UDP endpoint and one TCP endpoint are referenced in the OfferService entry. It means that the Server provides the [ProvidedSomeipServiceInstance](#page-153-1) over both Transport Protocols. c

If a Tcp and Udp Transport Protocol Configuration is defined for a [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) as described in [\[TPS\\_MANI\\_03009\]](#page-160-2) then the SOME/IP [ServiceInterfaceDeployment](#page-134-2) settings decide which content of the [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) is transported over [udp](#page-260-3) and which content is transported

**[TPS\_MANI\_03010] Udp Transport Protocol Configuration in case of IP-Multicast** d The [SomeipServiceInstanceToMachineMapping](#page-143-1).[portConfig](#page-143-2) defines with the [eventMulticastUdpPort](#page-162-2) the Transport Protocol Port Number for a UDP event

This setting is used in an IPv4 or IPv6 Multicast Option that is referenced by a Sub-

<span id="page-161-2"></span>**[constr\_3290] Usage of [ServiceInstancePortConfig](#page-161-1) defined for a [Pro](#page-153-1)[videdSomeipServiceInstance](#page-153-1)** d Each [ServiceInstancePortConfig](#page-161-1) of a [SomeipServiceInstanceToMachineMapping](#page-143-1) that is defined for a [Provided-](#page-153-1)

*Note* This element is used to configure the Transport Protocol (UDP/TCP) and TP Port for

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

scribeEventGroupAck Service entry. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

same [SomeipServiceInstanceToMachineMapping](#page-143-1).

<span id="page-161-0"></span>This is described in [\[TPS\\_MANI\\_03050\]](#page-139-1) and [\[TPS\\_MANI\\_03051\]](#page-141-0).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

communication in case IP-Multicast is used.

[SomeipServiceInstance](#page-153-1) shall define either

• a [udpPort](#page-162-0) and a [tcpPort](#page-162-1).

*Class* **ServiceInstancePortConfig**

<span id="page-161-1"></span>the ProvidedServiceInstance.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

• a [udpPort](#page-162-0) or

• a [tcpPort](#page-162-1) or

*Base* ARObject

162 of 270

c*()*

over [tcp](#page-260-4).

0..1 aggr UdpPort configuration that is used for Event

exceeded.

the client).

the client).

**Table 6.29: ServiceInstancePortConfig**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 aggr UdpPort configuration that is used for Method and Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

**Tags:** atp.Status=draft

communication in the IP-Multicast case.

SOME/IP Service Discovery: Send in the SD-SubscribeEventGroupAck Message to client

Event: This is the destination-port where the server sends the multicast event messages if the

ProvidedEventGroupInSomeipServiceInstance is

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

(answer to SD-SubscribeEventGroup).

mulicastThreshold of the corresponding

0..1 aggr TcpPort configuration that is used for Method and Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

<span id="page-162-2"></span>eventMulti castUdpPo [TransportProtoc](#page-163-1)

[olPort](#page-163-1)

<span id="page-162-1"></span>tcpPort [TransportProtoc](#page-163-1) [olPort](#page-163-1)

<span id="page-162-0"></span>udpPort [TransportProtoc](#page-163-1) [olPort](#page-163-1)

163 of 270

rt

Identifiable

SomeipEventGroup + eventGroupId :PositiveInteger

Identifiable

SomeipProvidedEventGroup

+ multicastThreshold :PositiveInteger

*Class* **TransportProtocolPort**

*Base* ARObject

<span id="page-163-0"></span>portNumbe

r

<span id="page-163-1"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

**6.2.1.1.3 Service Discovery Server Configuration**

configured with a suitable message sending behavior.

ProvidedApServiceInstance

SomeipSdServerServiceInstanceConfig

ProvidedSomeipServiceInstance

+ serviceInstanceId :PositiveInteger

+ offerCyclicDelay :TimeValue [0..1] + serviceOfferTimeToLive :PositiveInteger

+ initialDelayMaxValue :TimeValue + initialDelayMinValue :TimeValue + initialRepetitionsBaseDelay :TimeValue [0..1] + initialRepetitionsMax :PositiveInteger [0..1]

isting:

164 of 270

• Down

InitialSdDelayConfig

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance *Note* This meta-class represents the ability to describe a UDP/TCP Port.

PositiveInteger 1 attr This attribute represents the ability to specify a

**Table 6.30: TransportProtocolPort**

The multicast messages of the SOME/IP Service Discovery come with the risk of overflowing [Machine](#page-179-2)s with too many messages. Therefore, the Service Discovery can be

+sdServerConfig 0..1 +sdServerEventConfig 0..1 +eventGroup 0..1

+providedEventGroup

0..\*

UDP or TCP Port number.

RequestResponseDelay

SomeipSdServerEventTimingConfig + timeToLive :PositiveInteger

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ maxValue :TimeValue + minValue :TimeValue

TagWithOptionalValue

**Figure 6.10: SOME/IP Service Discovery Server configuration settings**

For every [ProvidedSomeipServiceInstance](#page-153-1) on a Server different phases are ex-

— AUTOSAR CONFIDENTIAL —

+requestResponseDelay 0..1 +requestResponseDelay 0..1 +initialOfferBehavior 0..1

+ key :String + value :String [0..1]

+capabilityRecord 0..\*

• Available

**–** Initial Wait Phase

**–** Repetition Phase

*Class* **SomeipSdServerServiceInstanceConfig**

Service-Discovery.

[TagWithOptiona](#page-167-1)

[InitialSdDelayC](#page-165-3)

[RequestRespon](#page-166-1)

[layMinValue](#page-165-4) and [initialDelayMaxValue](#page-165-5).

OfferService entry will be sent out. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

[lValue](#page-167-1)

[onfig](#page-165-3)

[seDelay](#page-166-1)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* Server specific settings that are relevant for the configuration of SOME/IP

<span id="page-164-0"></span>**[TPS\_MANI\_03011] Server Timing configuration for a [ProvidedSomeipServi](#page-153-1)[ceInstance](#page-153-1)** d The Server Timing is configurable with [SomeipSdServerService-](#page-164-2)[InstanceConfig](#page-164-2) that is aggregated in the role [sdServerConfig](#page-154-3) by the [Provid](#page-153-1)[edSomeipServiceInstance](#page-153-1) for which the Timing is valid. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

\* aggr A sequence of records to store arbitrary

about the named service.

**Tags:** atp.Status=draft

0..1 aggr Controls offer behavior of the server.

**Tags:** atp.Status=draft

TimeValue 0..1 attr Optional attribute to define cyclic offers. Cyclic

PositiveInteger 1 attr Defines the time in seconds the service offer is valid.

**Table 6.31: SomeipSdServerServiceInstanceConfig**

<span id="page-164-1"></span>**[TPS\_MANI\_03012] Initial Wait Phase configuration for a [ProvidedSomeipSer](#page-153-1)[viceInstance](#page-153-1)** d The Initial Wait Phase for a [ProvidedSomeipServiceInstance](#page-153-1) is configured with the [initialOfferBehavior](#page-164-3) and the two attributes [initialDe-](#page-165-4)

When a calculated random timer based on these min and max values expires the first

— AUTOSAR CONFIDENTIAL —

<span id="page-164-2"></span>name/value pairs conveying additional information

offer is active, if the delay is set (in seconds).

entries received by multicast in seconds. The Service Discovery shall delay answers to entries that were transported in a multicast SOME/IP-SD

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr Maximum/Minimum allowable response delay to

message (e.g. FindService).

**Tags:** atp.Status=draft

**–** Main Phase

*Base* ARObject

<span id="page-164-7"></span>capabilityR ecord

<span id="page-164-3"></span>initialOffer Behavior

<span id="page-164-4"></span>offerCyclic Delay

<span id="page-164-6"></span>requestRe sponseDel

<span id="page-164-5"></span>serviceOff erTimeToL

ay

ive

<span id="page-165-0"></span>When the calculated random timer expires the Repetition Phase will be entered.

c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

[stanceConfig](#page-164-2).

*Class* **InitialSdDelayConfig**

<span id="page-165-3"></span>Topology

*Base* ARObject

<span id="page-165-5"></span>initialDelay MaxValue

<span id="page-165-4"></span>initialDelay MinValue

<span id="page-165-7"></span>initialRepet itionsBase Delay

<span id="page-165-6"></span>initialRepet itionsMax

166 of 270

behavior on the client.

*Attribute Type Mul. Kind Note*

<span id="page-165-1"></span>entered.

**[TPS\_MANI\_03013] Repetition Wait Phase configuration for a [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1)** d The Repetition Wait Phase for a [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) is configured with the [initialOfferBehavior](#page-164-3) and the two attributes [initialRepetitionsMax](#page-165-6) and [initialRepetitionsBaseDelay](#page-165-7).

If the Repetition Phase is entered the Service Discovery waits for the [initialRepe](#page-165-7)[titionsBaseDelay](#page-165-7) and then sends an OfferService entry. If the amount of sent OfferService entries reaches [initialRepetitionsMax](#page-165-6) the Main Phase will be

**[TPS\_MANI\_03014] Main Phase configuration for a [ProvidedSomeipService-](#page-153-1)[Instance](#page-153-1)** d The Main Phase for a [ProvidedSomeipServiceInstance](#page-153-1) is configured with the [offerCyclicDelay](#page-164-4) attribute of [SomeipSdServerServiceIn-](#page-164-2)

The OfferService entry will be sent cyclically with an interval that is defined by the

TimeValue 1 attr Max Value in seconds to delay randomly the first

SdClientConfig).

SdClientConfig).

TimeValue 0..1 attr The base delay for offer repetitions (if aggregated

PositiveInteger 0..1 attr Describes the maximum amount of offer

**Table 6.32: InitialSdDelayConfig**

<span id="page-165-2"></span>**[TPS\_MANI\_03015] TTL for Offer Service Entries** d The lifetime of a [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) is configurable with the [serviceOfferTimeToLive](#page-164-5) at-

— AUTOSAR CONFIDENTIAL —

tribute of [SomeipSdServerServiceInstanceConfig](#page-164-2).

TimeValue 1 attr Min Value in seconds to delay randomly the first

offer (if aggregated by SdServerConfig) or the transmission of a find message (if aggregated by

offer (if aggregated by SdServerConfig) or the transmission of a find message (if aggregated by

repetitions (if aggregated by SdServerConfig) or the maximum amount of find repetitions (if

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

by SdServerConfig) or find repetitions (if aggregated by SdClientConfig. Successive find messages have an exponential back off delay.

aggregated by SdClientConfig).

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* This element is used to configure the offer behavior of the server and the find

value of attribute [offerCyclicDelay](#page-164-4). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

If the time that is configured by [serviceOfferTimeToLive](#page-164-5) expires the [Provided-](#page-153-1)

<span id="page-166-0"></span>**[TPS\_MANI\_03016] Servers [RequestResponseDelay](#page-166-1) for received FindService entries** d The Server will delay the OfferService answer to a received multicast FindService entry by the configured [SomeipSdServerServiceInstanceCon-](#page-164-2)

The actual delay will be randomly chosen between the [maxValue](#page-166-2) and [minValue](#page-166-3). c

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

<span id="page-166-2"></span>maxValue TimeValue 1 attr Maximum allowable response delay to entries

<span id="page-166-3"></span>minValue TimeValue 1 attr Minimum allowable response delay to entries

**Table 6.33: RequestResponseDelay**

[Figure](#page-167-2) [6.11](#page-167-2) shows an example of the different SOME/IP phases on the Server side.

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-166-1"></span>received by multicast in seconds.

received by multicast in seconds.

[SomeipServiceInstance](#page-153-1) is no longer offered. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

[fig](#page-164-2).[requestResponseDelay](#page-164-6).

*Class* **RequestResponseDelay**

*Note* Time to wait before answering the query.

*Attribute Type Mul. Kind Note*

Topology

*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Base* ARObject

<span id="page-167-2"></span>**Figure 6.11: SOME/IP Server Timing example**

SOME/IP allows for the specification of additional information about the [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) with the Capability Record that allows to transport arbitrary configuration strings (key/value pairs). This allows to encode additional informa-

**[TPS\_MANI\_03017] Server Capability Records** d A Capability Record (key/value pair) on the Server side is configurable with the [capabilityRecord](#page-164-7) and the two

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWith

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary

**Table 6.34: TagWithOptionalValue**

— AUTOSAR CONFIDENTIAL —

information that is attached to a model element. Please note that keys without a value

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-167-0"></span>tion like the name of a service or its configuration.

attributes [key](#page-167-3) and [value](#page-167-4). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Attribute Type Mul. Kind Note*

<span id="page-167-3"></span>key String 1 attr Defines a key.

<span id="page-167-4"></span>value String 0..1 attr Defines the corresponding value.

*Class* **TagWithOptionalValue**

<span id="page-167-1"></span>OptionalValue

are allowed.

*Base* ARObject

**6.2.1.1.4 Provided Event Group**

*Class* **SomeipProvidedEventGroup**

[SomeipEventGr](#page-139-2)

[SomeipSdServe](#page-169-3) [rEventTimingCo](#page-169-3)

[nfig](#page-169-3)

<span id="page-168-1"></span>munication. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

[oup](#page-139-2)

eventGrou

<span id="page-168-3"></span>multicastT hreshold

sdServerE ventConfig

169 of 270

p

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

cific configuration settings for a [SomeipEventGroup](#page-139-2).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Note* The meta-class represents the ability to configure ServiceInstance related

The [ProvidedSomeipServiceInstance](#page-153-1) aggregates a [SomeipProvidedEvent-](#page-168-2)[Group](#page-168-2) in the role [providedEventGroup](#page-154-4) that allows to define service instance spe-

communication settings on the provided side for each EventGroup separately.

<span id="page-168-2"></span>0..1 ref Reference to the SomeipEventGroup in the

**Tags:** atp.Status=draft

events to multicast.

PositiveInteger 1 attr Specifies the number of subscribed clients that

multicast.

**Table 6.35: SomeipProvidedEventGroup**

<span id="page-168-0"></span>**[TPS\_MANI\_03018] Usage of [SomeipProvidedEventGroup](#page-168-2).[multicastThresh](#page-168-3)[old](#page-168-3)** d The switching between IP-Unicast and IP-Multicast is guided by the server with the [SomeipProvidedEventGroup](#page-168-2).[multicastThreshold](#page-168-3) attribute and by the

The Server will change the transmission of events to Multicast if the [multicast-](#page-168-3)[Threshold](#page-168-3) of the corresponding [SomeipProvidedEventGroup](#page-168-2) is exceeded by the number of subscribed clients. If the number of subscribe clients is smaller or equal to this [multicastThreshold](#page-168-3), the transmission of events takes place via unicast com-

— AUTOSAR CONFIDENTIAL —

number of subscribed clients to the [SomeipProvidedEventGroup](#page-168-2).

System Manifest for which the ServiceInstance

trigger the server to change the transmission of

Example: If configured to 0 only unicast will be used. If configured to 1 the first client will be already served by multicast. If configured to 2 the first client will be server with unicast and as soon as the 2nd client arrives both will be served by

This does not influence the handling of initial events, which are served using unicast only.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr Server Timing configuration settings that are

EventGroup specific.

**Tags:** atp.Status=draft

related EventGroup settings are valid.

**[TPS\_MANI\_03019] TTL for SubscribeEventGroupAck Entries** d The lifetime of a event subscription is configurable with the [timeToLive](#page-169-4) attribute of [SomeipSd-](#page-169-3)

If the time that is configured by [timeToLive](#page-169-4) expires the event subscription is can-

<span id="page-169-1"></span>**[TPS\_MANI\_03020] Servers [RequestResponseDelay](#page-166-1) for received SubscribeEventGroup entries** d The Server will delay the SubscribeEvent-GroupAck answer to a received SubscribeEventGroup message that was triggered by a multicast ServiceOffer by the configured [SomeipSdClientEvent-](#page-176-1)

The actual delay will be randomly chosen between the [maxValue](#page-166-2) and [minValue](#page-166-3). c

Service).

<span id="page-169-4"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of

**Table 6.36: SomeipSdServerEventTimingConfig**

<span id="page-169-2"></span>**[TPS\_MANI\_03059] [RequiredSomeipServiceInstance](#page-170-1).[requiredServiceIn](#page-170-2)[stanceId](#page-170-2)** d The [RequiredSomeipServiceInstance](#page-170-1) defines the [requiredSer-](#page-170-2)

The client may search for a specific [requiredServiceInstanceId](#page-170-2) or for ANY [re](#page-170-2)[quiredServiceInstanceId](#page-170-2) of the [serviceInterface](#page-148-0). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

[viceInstanceId](#page-170-2) of a [SomeipServiceInterface](#page-138-1) that the client searches.

0..1 aggr The Service Discovery shall delay answers to

the server to the client in the SD subscribeEventGroupAck message.

**Tags:** atp.Status=draft

<span id="page-169-3"></span>unicast messages triggered by multicast

messages (e.g. Subscribe Eventgroup after Offer

this eventGroup is valid. This value is send from

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[ServerEventTimingConfig](#page-169-3).

[GroupTimingConfig](#page-176-1).[requestResponseDelay](#page-176-2).

*Class* **SomeipSdServerEventTimingConfig**

**Tags:** atp.Status=draft

[RequestRespon](#page-166-1)

<span id="page-169-0"></span>**6.2.1.2 Required Service Instance**

[seDelay](#page-166-1)

*Attribute Type Mul. Kind Note*

*Note* EventGroup specific timing configuration settings.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

celed. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Base* ARObject

requestRe sponseDel

ay

*Class* **RequiredSomeipServiceInstance**

[ServiceInstance](#page-148-3)

[SomeipRequire](#page-176-3) [dEventGroup](#page-176-3)

AnyServiceInsta

[SomeipServiceI](#page-138-6) [nterfaceVersion](#page-138-6)

[SomeipSdClient](#page-174-1) [ServiceInstance](#page-174-1)

*Class* **SomeipServiceInterfaceVersion**

ServiceInterface.

*Base* ARObject

171 of 270

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

nceId

[Config](#page-174-1)

<span id="page-170-5"></span>requiredEv entGroup

<span id="page-170-2"></span>requiredSe rviceInstan ceId

<span id="page-170-3"></span>requiredSe rviceVersio

<span id="page-170-4"></span>sdClientCo

n

nfig

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement,

[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable,](#page-248-0) [RequiredAp](#page-148-3)

<span id="page-170-1"></span>\* aggr List of EventGroups that are used by the RequiredServiceInstance.

0..1 aggr This element is used to configure for which

0..1 aggr Client specific configuration settings relevant for the SOME/IP service discovery.

0..1 attr This attribute represents the ability to describe the required service instance ID.

> version (major version/minor version) of the SomeIp Service the Service Discovery will search.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Table 6.37: RequiredSomeipServiceInstance**

<span id="page-170-6"></span>**[constr\_3293] Mandatory information of a [RequiredSomeipServiceInstance](#page-170-1)** d The [RequiredSomeipServiceInstance](#page-170-1) shall always define the attributes [re-](#page-170-2)

<span id="page-170-0"></span>**[TPS\_MANI\_03021] Requirements on the service version from the client's point of view** d The meta-class [RequiredSomeipServiceInstance](#page-170-1) can also make further specifications regarding the version of the service from the client's point of view.

For this purpose, the attribute [RequiredSomeipServiceInstance](#page-170-1).[required-](#page-170-3)[ServiceVersion](#page-170-3) exists and provides the ability to define the required major version ([SomeipServiceInterfaceVersion](#page-138-6).[majorVersion](#page-138-5)) and the minor version

— AUTOSAR CONFIDENTIAL —

([SomeipServiceInterfaceVersion](#page-138-6).[minorVersion](#page-139-4)). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*Note* This meta-class represents the ability to describe a version of a SOME/IP

[quiredServiceInstanceId](#page-170-2) and [requiredServiceVersion](#page-170-3). c*()*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

1 attr Major Version of the ServiceInterface. Value can

1 attr Minor Version of the ServiceInterface. Value can

**Table 6.38: SomeipServiceInterfaceVersion**

In SOME/IP, the SubscribeEventGroup entry references IPv4 or IPv6 Endpoint options to indicate to the server where the client wants to receive the events of the

<span id="page-171-0"></span>**[TPS\_MANI\_03022] Context of [RequiredSomeipServiceInstance](#page-170-1)** d A [Re](#page-170-1)[quiredSomeipServiceInstance](#page-170-1) can be mapped to a [CommunicationConnec-](#page-156-0)

With this mapping an assignment of the [RequiredSomeipServiceInstance](#page-170-1) to a unicast IP Address is established since the [EthernetCommunicationCon](#page-156-1)[nector](#page-156-1) refers to a [NetworkEndpoint](#page-158-1) in the role [unicastNetworkEndpoint](#page-157-2). The [unicastNetworkEndpoint](#page-157-2) defines the local IP address of the client. c

The IPv4 or IPv6 Endpoint option that is referenced in the SOME/IP SubscribeEventGroup message contains besides the IP address the transport layer

With the [SomeipServiceInstanceToMachineMapping](#page-143-1) the Transport Layer con-

The Transport Layer (TCP/UDP) configuration attributes for the SubscribeEvent-Group entry are available in the [ServiceInstancePortConfig](#page-161-1) that is aggregated

The same [ServiceInstancePortConfig](#page-161-1) defines the source-port where the client sends the method call messages to the server and the destination-port where the client

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

figuration attributes are assigned to the [RequiredSomeipServiceInstance](#page-170-1).

by [SomeipServiceInstanceToMachineMapping](#page-143-1) in the role [portConfig](#page-143-2).

protocol (e.g. UDP or TCP), and the port number of the client.

receives the method responses from the server.

[SomeipEventGroup](#page-139-2). Such an Endpoint contains the IP address of the client.

[tor](#page-156-0) of a [Machine](#page-179-2) with the [SomeipServiceInstanceToMachineMapping](#page-143-1).

be set to a number that represents the Major Version of the searched service or to ANY.

be set to a number that represents the Minor Version of the searched service or to ANY.

majorVersi

minorVersi

AnyVersionStrin

AnyVersionStrin

*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

**6.2.1.2.2 TP Configuration**

172 of 270

g

g

**6.2.1.2.1 IP Configuration**

on

on

CommunicationConnector

EthernetCommunicationConnector + maximumTransmissionUnit :PositiveInteger [0..1]

+ pncFilterDataMask :PositiveUnlimitedInteger [0..1]

+ pathMtuEnabled :Boolean [0..1] + pathMtuTimeout :TimeValue [0..1]

+communicationConnector 0..\*

+communicationConnector

**Figure 6.12: [SomeipServiceInstanceToMachineMapping](#page-143-1) with TP and IP configuration**

<span id="page-172-0"></span>**[TPS\_MANI\_03023] Udp Transport Protocol Configuration for [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1)** d The [SomeipServiceInstanceToMachineMap](#page-143-1)[ping](#page-143-1).[portConfig](#page-143-2) defines with the [udpPort](#page-162-0) the Transport Protocol [portNumber](#page-163-0) for a UDP communication in case that the server provides [ServiceInterface](#page-53-1) content

<span id="page-172-1"></span>**[TPS\_MANI\_03024] Tcp Transport Protocol Configuration for [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1)** d The [SomeipServiceInstanceToMachineMap](#page-143-1)[ping](#page-143-1).[portConfig](#page-143-2) defines with the [tcpPort](#page-162-1) the Transport Protocol [portNumber](#page-163-0) for a TCP communication in case that the server provides [ServiceInterface](#page-53-1) content

<span id="page-172-2"></span>**[TPS\_MANI\_03049] Tcp and Udp Transport Protocol Configuration for [Re](#page-170-1)[quiredSomeipServiceInstance](#page-170-1)** d It is allowed to set [tcpPort](#page-162-1) and [udpPort](#page-162-0) in the same [SomeipServiceInstanceToMachineMapping](#page-143-1). Such a setting shall be used in case that the server provides [ServiceInterface](#page-53-1) content over Udp and Tcp

<span id="page-172-3"></span>**[constr\_3296] Usage of [ServiceInstancePortConfig](#page-161-1) defined for a [Re](#page-170-1)[quiredSomeipServiceInstance](#page-170-1)** d Each [ServiceInstancePortConfig](#page-161-1) of a

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

over UDP and the client wants to use it. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

over TCP and the client wants to use it. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

and the client wants to use it. c*[\(RS\\_MANI\\_00009,](#page-13-7) [RS\\_MANI\\_00024\)](#page-14-1)*

0..1

Machine

Identifiable

ARElement AtpStructureElement

SomeipServiceInstanceToMachineMapping + ipv4MulticastIpAddress :Ip4AddressString [0..1] + ipv6MulticastIpAddress :Ip6AddressString [0..1]

+portConfig 0..\*

ServiceInstanceToMachineMapping

AdaptivePlatformServiceInstance

+serviceInstance 0..1

ServiceInstancePortConfig

ARElement

ARElement

TransportProtocolPort

+udpPort 0..1 +tcpPort 0..1 +eventMulticastUdpPort 0..1

+ portNumber :PositiveInteger

[SomeipServiceInstanceToMachineMapping](#page-143-1) that is defined for a [Required-](#page-170-1)

If a Tcp and Udp Transport Protocol Configuration is defined for a [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1) as described in [\[TPS\\_MANI\\_03049\]](#page-172-2) then the SOME/IP [ServiceInterfaceDeployment](#page-134-2) settings decide which content of the [Provided-](#page-153-1)[SomeipServiceInstance](#page-153-1) is transported over [udp](#page-260-3) and which content is transported

Service Discovery phases on the Client side allow minimizing the number of Service

For every [RequiredSomeipServiceInstance](#page-170-1) on a Client different phases are ex-

<span id="page-173-0"></span>**[TPS\_MANI\_03025] Client Timing configuration for a [RequiredSomeipService-](#page-170-1)[Instance](#page-170-1)** d The Client Timing is configurable with [SomeipSdClientServiceIn](#page-174-1)[stanceConfig](#page-174-1) that is aggregated in the role [sdClientConfig](#page-170-4) by the [Required-](#page-170-1)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[SomeipServiceInstance](#page-170-1) for which the Timing is valid. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

over [tcp](#page-260-4). This is described in [\[TPS\\_MANI\\_03050\]](#page-139-1) and [\[TPS\\_MANI\\_03051\]](#page-141-0).

Discovery messages and allow a fast synchronization upon ECU start.

[SomeipServiceInstance](#page-170-1) shall define either

**6.2.1.2.3 Service Discovery Client Configuration**

• a [udpPort](#page-162-0) and a [tcpPort](#page-162-1).

• a [udpPort](#page-162-0) or

• a [tcpPort](#page-162-1) or

c*()*

isting:

174 of 270

• Down

• Requested

**–** Initial Wait Phase

**–** Repetition Phase

**–** Main Phase

SomeipRequiredEventGroup

SomeipServiceInterfaceVersion

RequestResponseDelay

+ majorVersion :AnyVersionString + minorVersion :AnyVersionString

<span id="page-174-1"></span>+ maxValue :TimeValue + minValue :TimeValue

+requestResponseDelay 0..1

\* aggr A sequence of records to store arbitrary

about the named service.

0..1 aggr Controls initial find behavior of clients.

PositiveInteger 1 attr This attribute represents the ability to define the

**Table 6.39: SomeipSdClientServiceInstanceConfig**

<span id="page-174-0"></span>**[TPS\_MANI\_03026] Initial Wait Phase configuration for a [RequiredSomeipSer](#page-170-1)[viceInstance](#page-170-1)** d The Initial Wait Phase for a [RequiredSomeipServiceInstance](#page-170-1) is configured with the [initialFindBehavior](#page-174-2) and the two attributes [initialDe-](#page-165-4)

If a calculated random timer based on these min and max values expires the first

— AUTOSAR CONFIDENTIAL —

name/value pairs conveying additional information

time in seconds the service find is valid.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

TagWithOptionalValue

**Figure 6.13: SOME/IP Service Discovery Client configuration settings**

+sdClientConfig 0..1 +sdClientEventTimingConfig 0..1 +eventGroup 0..1

+requiredEventGroup

+requiredServiceVersion

0..\*

0..1

+ key :String + value :String [0..1]

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* Client specific settings that are relevant for the configuration of SOME/IP

SomeipSdClientEventGroupTimingConfig + timeToLive :PositiveInteger

Referrable

Identifiable

SomeipEventGroup + eventGroupId :PositiveInteger

RequiredApServiceInstance

SomeipSdClientServiceInstanceConfig

+initialFindBehavior 0..1 +capabilityRecord 0..\*

*Class* **SomeipSdClientServiceInstanceConfig**

Service-Discovery.

[TagWithOptiona](#page-167-1)

[InitialSdDelayC](#page-165-3)

[lValue](#page-167-1)

[onfig](#page-165-3)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[layMinValue](#page-165-4) and [initialDelayMaxValue](#page-165-5).

FindService entry will be sent out. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

RequiredSomeipServiceInstance + requiredServiceInstanceId :AnyServiceInstanceId [0..1]

+ serviceFindTimeToLive :PositiveInteger

InitialSdDelayConfig

+ initialDelayMaxValue :TimeValue + initialDelayMinValue :TimeValue + initialRepetitionsBaseDelay :TimeValue [0..1] + initialRepetitionsMax :PositiveInteger [0..1]

*Base* ARObject

<span id="page-174-4"></span>capabilityR ecord

<span id="page-174-2"></span>initialFindB ehavior

<span id="page-174-3"></span>serviceFin dTimeToLi

175 of 270

ve

When the calculated random timer expires and no OfferService is received the

<span id="page-175-0"></span>**[TPS\_MANI\_03027] Repetition Wait Phase configuration for a [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1)** d The Repetition Wait Phase for a [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1) is configured with the [initialFindBehavior](#page-174-2) and the two attributes [initialRepetitionsMax](#page-165-6) and [initialRepetitionsBaseDelay](#page-165-7).

If the Repetition Phase is entered, the Service Discovery waits the [initialRepeti-](#page-165-7)

If the amount of sent FindService entries reaches [initialRepetitionsMax](#page-165-6) and no OfferService is received the Main Phase will be entered. In the Main Phase no

**[TPS\_MANI\_03028] TTL for Find Service Entries** d The lifetime of a [Required-](#page-170-1)[SomeipServiceInstance](#page-170-1) is configurable with the [serviceFindTimeToLive](#page-174-3) at-

If the time that is configured by [serviceFindTimeToLive](#page-174-3) expires the FindService

**Figure 6.14: SOME/IP Client Timing example**

— AUTOSAR CONFIDENTIAL —

<span id="page-175-2"></span>Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[Figure](#page-175-2) [6.14](#page-175-2) shows an example of the different SOME/IP phases on the Client side.

Repetition Phase will be entered.

[tionsBaseDelay](#page-165-7) and sends an FindService entry.

<span id="page-175-1"></span>further FindService entries are send by the client.

tribute of [SomeipSdClientServiceInstanceConfig](#page-174-1).

entry shall be considered not existing. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

SOME/IP allows to specify additional information about the [RequiredSomeipServi](#page-170-1)[ceInstance](#page-170-1) with the Capability Record that allows to transport arbitrary configuration

This allows to encode additional information like the name of a service or its configura-

**[TPS\_MANI\_03029] Client Capability Records** d A Capability Record (key/value pair) on the Client side is configurable with the [capabilityRecord](#page-174-4) and the two attributes

The [RequiredSomeipServiceInstance](#page-170-1) aggregates a [SomeipRequiredEvent-](#page-176-3)[Group](#page-176-3) in the role [requiredEventGroup](#page-170-5) that allows to define service instance spe-

communication settings on the required side for each EventGroup separately.

**Table 6.40: SomeipRequiredEventGroup**

*Note* This meta-class is used to specify configuration related to service discovery in the

Service).

— AUTOSAR CONFIDENTIAL —

<span id="page-176-3"></span>0..1 ref Reference to the SomeipEventGroup in the

0..1 aggr Client Timing configuration settings that are

0..1 aggr The Service Discovery shall delay answers to

unicast messages triggered by multicast

messages (e.g. Subscribe Eventgroup after Offer

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

EventGroup specific.

<span id="page-176-1"></span>**Tags:** atp.Status=draft

System Manifest for which the ServiceInstance

related EventGroup settings are valid.

strings (key/value pairs).

[key](#page-167-3) and [value](#page-167-4). c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

**6.2.1.2.4 Required Event Group**

*Class* **SomeipRequiredEventGroup**

**Tags:** atp.Status=draft

[SomeipEventGr](#page-139-2)

[SomeipSdClient](#page-176-1) [EventGroupTimi](#page-176-1)

[ngConfig](#page-176-1)

*Base* ARObject

<span id="page-176-2"></span>requestRe sponseDel

ay

177 of 270

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientEventGroupTimingConfig**

**Tags:** atp.Status=draft

[RequestRespon](#page-166-1)

[seDelay](#page-166-1)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

context of an event group on SOME/IP.

*Base* ARObject, [Referrable](#page-248-0)

[oup](#page-139-2)

<span id="page-176-4"></span>eventGrou

<span id="page-176-5"></span>sdClientEv entTiming Config

p

cific configuration settings for a [SomeipEventGroup](#page-139-2).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* The meta-class represents the ability to configure ServiceInstance related

<span id="page-176-0"></span>tion.

this event is expected by the client. this value is

send from the client to the server in the

SD-subscribeEvent message.

<span id="page-177-4"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of

**Table 6.41: SomeipSdClientEventGroupTimingConfig**

<span id="page-177-2"></span>**[TPS\_MANI\_03030] [SomeipSdClientEventGroupTimingConfig](#page-176-1).[timeToLive](#page-177-4) for SubscribeEventGroup Entries** d The lifetime of a event subscription is configurable with the [timeToLive](#page-177-4) attribute of [SomeipSdClientEventGroupTim-](#page-176-1)

If the time that is configured by [timeToLive](#page-177-4) expires the event subscription is can-

<span id="page-177-3"></span>**[TPS\_MANI\_03031] Clients [RequestResponseDelay](#page-166-1) for received ServiceOffer entries** d The Client will delay the SubscribeEventGroup answer to a received ServiceOffer message by the configured [SomeipSdClientEventGroup-](#page-176-1)

The actual delay will be randomly chosen between the [maxValue](#page-166-2) and [minValue](#page-166-3). c

<span id="page-177-1"></span>**[TPS\_MANI\_03032] Description of middleware technologies not standardized by AUTOSAR** d The elements [ProvidedUserDefinedServiceInstance](#page-178-0) and [Re](#page-178-1)[quiredUserDefinedServiceInstance](#page-178-1) can be used to describe alternative middleware technologies that are not standardized by AUTOSAR. c*[\(RS\\_MANI\\_00014\)](#page-13-6)*

ARElement

ProvidedApServiceInstance RequiredApServiceInstance

ProvidedUserDefinedServiceInstance RequiredUserDefinedServiceInstance

**Figure 6.15: User Defined Service Instance Deployment**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AdaptivePlatformServiceInstance

[ingConfig](#page-176-1).

celed. c*[\(RS\\_MANI\\_00024\)](#page-14-1)*

*[\(RS\\_MANI\\_00024\)](#page-14-1)*

178 of 270

[TimingConfig](#page-176-1).[requestResponseDelay](#page-176-2).

<span id="page-177-0"></span>**6.2.2 User Defined Service Instance Deployment**

*Class* **ProvidedUserDefinedServiceInstance**

AUTOSAR.

AUTOSAR.

[ServiceInstance](#page-148-3)

179 of 270

*Attribute Type Mul. Kind Note* – – – – –

[Instance,](#page-148-2) [Referrable](#page-248-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **RequiredUserDefinedServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement,

<span id="page-178-1"></span>**Table 6.42: ProvidedUserDefinedServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* [ARElement,](#page-233-2) ARObject, [AdaptivePlatformServiceInstance,](#page-148-1) CollectableElement,

**Table 6.43: RequiredUserDefinedServiceInstance**

Please note that both elements [ProvidedUserDefinedServiceInstance](#page-178-0) and [RequiredUserDefinedServiceInstance](#page-178-1) are [Identifiable](#page-242-0) and therefore are able to describe special data ([sdg](#page-235-2)) which is not represented by the standard model.

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

required service instance in a concrete implementation that is not standardized by

[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable,](#page-248-0) [RequiredAp](#page-148-3)

<span id="page-178-0"></span>provided service instance in a concrete implementation that is not standardized by

[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [ProvidedApService](#page-148-2)

> ARElement AtpStructureElement

ARElement HwDescriptionEntity HwElement

«atpUriDef»

«atpVariation» +nestedElement 0..\*

+hwElement 0..\*

<span id="page-179-0"></span>**7 Machine Manifest**

*AUTOSAR Software Stack* is executed.

*Stack* that is running on this [Machine](#page-179-2).

ServiceDiscoveryConfiguration

+serviceDiscoverConfig 0..\*

*Class* **Machine**

<span id="page-179-4"></span>communic ationConn ector

180 of 270

+communicationConnector 0..\*

The [Machine](#page-179-2) meta-class defines a computing resource on which the *Adaptive*

Therefore, the [Machine](#page-179-2) meta-class allows to describe the computing capabilities, the available network connections, and storage resources that are available on the [Ma](#page-179-2)[chine](#page-179-2) in addition to the configuration settings of the *Adaptive AUTOSAR Software*

**[TPS\_MANI\_03035] Content of the Machine configuration** d The purpose of the [Machine](#page-179-2) is to provide machine specific configuration settings. c*[\(RS\\_MANI\\_00018,](#page-13-8)*

Machine

«atpVariation»

ModeDeclarationGroupPrototype

AtpPrototype

+moduleInstantiation 0..\*

\* aggr This aggregation defines the network connection

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

«atpVariation» Tags: vh.latestBindingTime = preCompileTime atp.Status = draft

Identifiable

1

AdaptiveModuleInstantiation

<span id="page-179-1"></span>An overview of the [Machine](#page-179-2) meta-class is sketched in [Figure](#page-179-3) [7.1.](#page-179-3)

*[RS\\_MANI\\_00020,](#page-13-9) [RS\\_MANI\\_00021,](#page-13-10) [RS\\_MANI\\_00022,](#page-13-11) [RS\\_MANI\\_00023\)](#page-13-4)*

+machineModeMachine 0..1

Identifiable

**Tags:** atp.Status=draft; atp.recommendedPackage=Machines

*Base* [ARElement,](#page-233-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

— AUTOSAR CONFIDENTIAL —

Element, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

of the machine.

**Tags:** atp.Status=draft

<span id="page-179-2"></span>**Figure 7.1: Overview about the content of the Machine configuration**

<span id="page-179-3"></span>CommunicationConnector

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Machine

*Attribute Type Mul. Kind Note*

[Communication](#page-156-0) [Connector](#page-156-0)

*Note* Machine that represents an Adaptive Autosar Software Stack.

<span id="page-180-1"></span>hwElement [HwElement](#page-189-2) \* ref This reference is used to describe the hardware

<span id="page-180-2"></span>machineM odeMachin

moduleInst antiation

serviceDis coverConfi [ModeDeclaratio](#page-192-2) [nGroupPrototyp](#page-192-2)

[AdaptiveModule](#page-195-1) [Instantiation](#page-195-1)

[ServiceDiscover](#page-187-2) [yConfiguration](#page-187-2)

<span id="page-180-0"></span>**7.1 Network connection**

of an [EthernetCluster](#page-182-0).

181 of 270

[e](#page-192-2)

e

g

resources of the machine.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr Configuration of Adaptive Autosar module

CommunicationConnectors.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Table 7.1: Machine**

One of the most prominent information defined in the context of the [Machine](#page-179-2) is the network connectivity. Since the *AUTOSAR adaptive platform* focuses on the usage of

Specifically, the basic definition of the connectivity of a [Machine](#page-179-2) is created by aggregating the abstract base-class [CommunicationConnector](#page-156-0) in the role [communica](#page-179-4)[tionConnector](#page-179-4). The specific subclass of [CommunicationConnector](#page-156-0) that is used

The [EthernetCommunicationConnector](#page-156-1) is used to connect the [Machine](#page-179-2) with a VLAN that is represented in AUTOSAR by a [EthernetPhysicalChannel](#page-239-1) that is part

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Ethernet for communication, this boils down to the specification of IP addresses.

in this context is the [EthernetCommunicationConnector](#page-156-1).

the machine.

0..1 aggr Set of MachineStates (Modes) that are defined for

vh.latestBindingTime=preCompileTime

\* aggr Set of service discovery configuration settings that are defined on the machine for individual

instances that are running on the machine.

*Class* **PhysicalChannel (abstract)**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology *Note* A physical channel is the transmission medium that is used to send and receive

may be used in parallel for redundant communication.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

least one channel of the cluster.

*Attribute Type Mul. Kind Note*

[Communication](#page-156-0) [Connector](#page-156-0)

FrameTriggerin

ISignalTriggerin

g

g

<span id="page-181-1"></span>commCon nector

frameTrigg ering

iSignalTrig gering

182 of 270

<span id="page-181-0"></span>information between communicating ECUs. Each CommunicationCluster has at least

PhysicalChannel. A FlexRay cluster may have more than one PhysicalChannels that

An ECU is part of a cluster if it contains at least one controller that is connected to at

connected.

too.

too.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

Point.shortLabel

1..\* ref Reference to the ECUInstance via a

CommunicationConnector to which the channel is

atpVariation: Variable assignment of Physical Channels to different CommunicationConnectors

is expressed with this variation.

\* aggr One frame triggering is defined for exactly one

**Tags:** vh.latestBindingTime=postBuild

channel. Channels may have assigned an arbitrary number of frame triggerings.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

channel. Channels may have assigned an arbitrary number of ISignaltriggerings.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

vh.latestBindingTime=postBuild

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings must be variable,

vh.latestBindingTime=postBuild

\* aggr One ISignalTriggering is defined for exactly one

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings must be variable,

**Stereotypes:** atpVariation

one physical channel. Bus systems like CAN and LIN only have exactly one

PduTriggering \* aggr One PduTriggering is defined for exactly one

too.

**Table 7.2: PhysicalChannel**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

**Tags:** atp.recommendedPackage=CommunicationClusters

MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

*Base* ARObject, CollectableElement, [CommunicationCluster,](#page-155-0) FibexElement, [Identifiable,](#page-242-0)

*Class* **atpVariation EthernetCluster**

*Note* Ethernet-specific cluster attributes.

*Attribute Type Mul. Kind Note*

CouplingPortCo

MacMulticastGr

oup

nnection

Topology

Point.shortLabel

\* aggr Specification of connections between

variationPoint.shortLabel vh.latestBindingTime=postBuild

TimeValue 0..1 attr Switch off delay for CouplingPorts in seconds. It

(EthernetCluster).

**Table 7.3: EthernetCluster**

— AUTOSAR CONFIDENTIAL —

CouplingElements and EcuInstances.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=couplingPortConnection,

\* aggr MacMulticastGroup that is defined for the Subnet

denotes the delay of switching off couplingPorts after the request to switch off a couplingPort was issued. (e.g. switch off of Ethernet switch ports).

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

channel. Channels may have assigned an arbitrary number of I-Pdu triggerings.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

<span id="page-182-0"></span>vh.latestBindingTime=postBuild

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings must be variable,

pduTrigger

couplingPo rtConnecti

couplingPo rtSwitchoff Delay

macMultic astGroup

183 of 270

on

ing

> ARElement AtpStructureElement Machine

CommunicationConnector

EthernetCommunicationConnector + maximumTransmissionUnit :PositiveInteger [0..1]

+ pncFilterDataMask :PositiveUnlimitedInteger [0..1]

Ipv6Configuration

+networkEndpointAddress 1..\*

+ ipAddressKeepBehavior :IpAddressKeepEnum [0..1] + ipAddressPrefixLength :PositiveInteger [0..1] + ipv6Address :Ip6AddressString [0..1]

+ ipv6AddressSource :Ipv6AddressSourceEnum [0..1]

+ assignmentPriority :PositiveInteger [0..1] + defaultRouter :Ip6AddressString [0..1] + dnsServerAddress :Ip6AddressString [0..\*] + enableAnycast :Boolean [0..1] + hopCount :PositiveInteger [0..1]

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+ pathMtuEnabled :Boolean [0..1] + pathMtuTimeout :TimeValue [0..1]

+communicationConnector 0..\*

NetworkEndpoint

+unicastNetworkEndpoint 0..1

+ fullyQualifiedDomainName :String [0..1] + priority :PositiveInteger [0..1]

+networkEndpoint 0..\*

«atpSplitable»

EthernetPhysicalChannel NetworkEndpointAddress

FibexElement

Identifiable

Ipv4Configuration

+ ipv4AddressSource :Ipv4AddressSourceEnum [0..1]

**Figure 7.2: Network connection of a Machine**

<span id="page-183-0"></span>**[constr\_3320] Aggregation of [CommunicationConnector](#page-156-0) by [Machine](#page-179-2)** d Meta-Class [Machine](#page-179-2) shall only aggregate [EthernetCommunicationConnector](#page-156-1)s in the role [communicationConnector](#page-179-4). No other subclass of [CommunicationConnec-](#page-156-0)

The canonical way to specify an IP address is the modeling of a [NetworkEndpoint](#page-158-1), referenced from an [EthernetCommunicationConnector](#page-156-1) that is aggregated by [Ma-](#page-179-2)

— AUTOSAR CONFIDENTIAL —

+ assignmentPriority :PositiveInteger [0..1] + defaultGateway :Ip4AddressString [0..1] + dnsServerAddress :Ip4AddressString [0..\*] + ipAddressKeepBehavior :IpAddressKeepEnum [0..1]

+ ipv4Address :Ip4AddressString [0..1]

+ networkMask :Ip4AddressString [0..1] + ttl :PositiveInteger [0..1]

[tor](#page-156-0) shall appear in this aggregation. c*()*

184 of 270

[chine](#page-179-2) in the role [communicationConnector](#page-179-4).

«atpVariation» CommunicationCluster + baudrate :PositiveUnlimitedInteger [0..1]

PhysicalChannel

«atpVariation,atpSplitable»

+ protocolName :String [0..1] + protocolVersion :String [0..1]

+physicalChannel 1..\*

«atpVariation» Tags: vh.latestBindingTime = systemDesignTime

Identifiable

Identifiable

In addition to the IP address, the [NetworkEndpoint](#page-158-1) may have a *Fully Qualified Do-*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC

String 0..1 attr Defines the fully qualified domain name (FQDN)

1..\* aggr Definition of a Network Address.

DDRESSES

**Table 7.4: NetworkEndpoint**

More precisely, the particular IP address is configured by means of the aggregation of [Ipv4Configuration](#page-158-0) resp. [Ipv6Configuration](#page-159-0) in the role [networkEnd-](#page-158-2)

The [NetworkEndpoint](#page-158-1) is aggregated by the [EthernetPhysicalChannel](#page-239-1) that in

Please note that the reference [commConnector](#page-181-1) from the [EthernetPhysicalChan](#page-239-1)[nel](#page-239-1) to the [CommunicationConnector](#page-156-0) is optional although the lower multiplicity in the model is 1. The multiplicity of 1 is related to AUTOSAR Classic Platform and will

<span id="page-184-0"></span>**[TPS\_MANI\_03052] Static IPv4 configuration** d If the value of attribute [ipv4AddressSource](#page-159-1) of meta-class [Ipv4Configuration](#page-158-0) is set to [Ipv4AddressSourceEnum](#page-185-1).[fixed](#page-185-2) then the [ipv4Address](#page-159-2) defines the static

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

— AUTOSAR CONFIDENTIAL —

with a lower priority.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

e.g. some.example.host.

0..1 aggr Defines the network infrastructure services provided or consumed.

**Tags:** xml.namePlural=NETWORK-ENDPOINT-A

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

priority PositiveInteger 0..1 attr Priority of this Network-Endpoint.

*main Name* and a priority.

fullyQualifi edDomain Name

infrastructu reServices

networkEn dpointAddr

[pointAddress](#page-158-2).

be changed in future.

assignmen tPriority

185 of 270

IPv4 Address. c*[\(RS\\_MANI\\_00018\)](#page-13-8)*

*Class* **Ipv4Configuration**

Topology

*Note* Internet Protocol version 4 (IPv4) configuration.

*Base* ARObject, [NetworkEndpointAddress](#page-158-4) *Attribute Type Mul. Kind Note*

ess

*Class* **NetworkEndpoint**

Topology

multicast address).

InfrastructureSe

[NetworkEndpoi](#page-158-4) [ntAddress](#page-158-4)

rvices

*Attribute Type Mul. Kind Note*

turn is aggregated by the [EthernetCluster](#page-182-0).

0..1 attr IP address of the default gateway.

ES

ttl PositiveInteger 0..1 attr Lifespan of data (0..255). The purpose of the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

autoIp AutoIP is used to dynamically assign IP addresses at device startup.

autoIp\_doip Linklocal IPv4 Address Assignment using DoIP Parameters

dhcpv4 DHCP is a service for the automatic IP configuration of a client.

system.

<span id="page-185-1"></span>**Table 7.5: Ipv4Configuration**

**Table 7.6: Ipv4AddressSourceEnum**

<span id="page-185-0"></span>**[TPS\_MANI\_03053] Static IPv6 configuration** d If the value of attribute [ipv6AddressSource](#page-160-3) of meta-class [Ipv6Configuration](#page-159-0) is set to [Ipv6AddressSourceEnum](#page-186-0).[fixed](#page-186-1) then the [ipv6Address](#page-160-4) defines the static

— AUTOSAR CONFIDENTIAL —

address.

\* attr IP addresses of preconfigured DNS servers.

0..1 attr Defines the lifetime of a dynamically fetched IP

0..1 attr IPv4 Address. Notation: 255.255.255.255. The IP Address shall be declared in case the ipv4AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

0..1 attr Network mask. Notation 255.255.255.255

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

TimeToLive field is to avoid a situation in which an undeliverable datagram keeps circulating on a

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

defaultGat eway

dnsServer Address

ipAddress KeepBeha vior

ipv4Addres

ipv4Addres sSource

networkMa

s

sk

Ip4AddressStrin

Ip4AddressStrin

[IpAddressKeep](#page-187-1)

Ip4AddressStrin

[Ipv4AddressSo](#page-185-1) [urceEnum](#page-185-1)

Ip4AddressStrin

*Enumeration* **Ipv4AddressSourceEnum**

Topology

IPv6 Address. c*[\(RS\\_MANI\\_00018\)](#page-13-8)*

186 of 270

*Note* Defines how the node obtains its IPv4-Address.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

<span id="page-185-2"></span>**Tags:** atp.EnumerationValue=3 fixed The IP Address shall be declared manually.

**Tags:** atp.EnumerationValue=4

g

g

g

g

*Literal Description*

[Enum](#page-187-1)

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

addressing (i.e. to one of multiple receivers).

from the destination host (Range 0..255)

0..1 attr Defines the lifetime of a dynamically fetched IP

address that is the network prefix.

0..1 attr IPv6 Address. Notation: FFFF:...:FFFF. The IP Address shall be declared in case the ipv6AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

means that n gateways separate the source host

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Class* **Ipv6Configuration**

assignmen tPriority

defaultRou

dnsServer Address

enableAny cast

ipAddress KeepBeha vior

ipAddress PrefixLeng

ipv6Addres

ipv6Addres sSource

187 of 270

th

s

ter

Topology

*Note* Internet Protocol version 6 (IPv6) configuration.

*Base* ARObject, [NetworkEndpointAddress](#page-158-4) *Attribute Type Mul. Kind Note*

Ip6AddressStrin

Ip6AddressStrin

[IpAddressKeep](#page-187-1)

Ip6AddressStrin

[Ipv6AddressSo](#page-186-0) [urceEnum](#page-186-0)

*Enumeration* **Ipv6AddressSourceEnum**

Topology

*Note* Defines how the node obtains its IPv6-Address.

<span id="page-186-1"></span>**Tags:** atp.EnumerationValue=0 fixed The IP Address shall be declared manually.

**Tags:** atp.EnumerationValue=1

dhcpv6 DHCP is a service for the automatic IP configuration of a client.

[Enum](#page-187-1)

g

*Literal Description*

g

g

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

Boolean 0..1 attr This attribute is used to enable anycast

address.

PositiveInteger 0..1 attr IPv6 prefix length defines the part of the IPv6

hopCount PositiveInteger 0..1 attr The distance between two hosts. The hop count n

<span id="page-186-0"></span>**Table 7.7: Ipv6Configuration**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

with a lower priority.

\* attr IP addresses of pre configured DNS servers.

0..1 attr IP address of the default router.

linkLocal LinkLocal is intended only for communications within the segment of a local

Linklocal IPv6 Address Assignment using DoIP Parameters

<span id="page-187-1"></span>**Table 7.8: Ipv6AddressSourceEnum**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* Defines the behavior after a dynamic IP address has been assigned.

forget After a dynamic IP address has been assigned just use it for this session.

After a dynamic IP address has been assigned store the address persistently.

**Table 7.9: IpAddressKeepEnum**

Service Discovery messages are exchanged between network nodes to announce and to discover available service instances. This chapter describes the configuration that is necessary to exchange service discovery messages for supported middleware trans-

**Table 7.10: ServiceDiscoveryConfiguration**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* Service Discovery configuration settings for the middleware transport layer.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-187-0"></span>**7.2 Service Discovery Configuration**

*Class* **ServiceDiscoveryConfiguration (abstract)**

<span id="page-187-2"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Machine

*Enumeration* **IpAddressKeepEnum**

*Literal Description*

Topology

IPv6 Stateless Autoconfiguration.

linkLocal \_doip

routerAdvertisement

storePersistently

port layers.

188 of 270

*Base* ARObject

network (a link) or a point-to-point connection that a host is connected to.

PhysicalChannel

Identifiable

0..\* +networkEndpoint

EthernetPhysicalChannel

NetworkEndpoint + fullyQualifiedDomainName :String [0..1] + priority :PositiveInteger [0..1]

«atpSplitable»

<span id="page-188-0"></span>**7.2.1 SOME/IP Service Discovery Configuration**

ARElement AtpStructureElement

*[\(RS\\_MANI\\_00019\)](#page-13-12)*

SomeipServiceDiscovery + someipServiceDiscoveryPort :PositiveInteger

*Class* **SomeipServiceDiscovery**

SOME/IP case.

[NetworkEndpoi](#page-158-1)

[nt](#page-158-1)

<span id="page-188-3"></span>multicastS dIpAddres

<span id="page-188-4"></span>someipSer viceDiscov eryPort

189 of 270

s

**Tags:** atp.Status=draft *Base* ARObject, [ServiceDiscoveryConfiguration](#page-187-2) *Attribute Type Mul. Kind Note*

ServiceDiscoveryConfiguration

+serviceDiscoverConfig 0..\*

Machine

<span id="page-188-1"></span>**[TPS\_MANI\_03064] SOME/IP Service Discovery message exchange configuration** d [ProvidedServiceInstance](#page-247-2)s are announced in SOME/IP by the server with multicast addressing on a VLAN to a specifically designated IP multicast address ([SomeipServiceDiscovery](#page-188-2).[multicastSdIpAddress](#page-188-3)) at a specific UDP port number ([SomeipServiceDiscovery](#page-188-2).[someipServiceDiscoveryPort](#page-188-4)). c

<span id="page-188-2"></span>+multicastSdIpAddress

**Figure 7.3: SOME/IP Service Discovery Configuration**

*Note* This meta-class represents a specialization of the generic service discovery for the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

0..1

0..1 ref This reference identifies the multicast IP address used for service discovery.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

PositiveInteger 1 attr This attribute represents the port number reserved for service discovery.

**Table 7.11: SomeipServiceDiscovery**

> ARElement AtpDefinition HwCategory

> > Identifiable

HwAttributeDef + isRequired :Boolean

<span id="page-189-0"></span>**7.3 Hardware Resources**

machine. c*[\(RS\\_MANI\\_00020\)](#page-13-9)*

Machine

HwElement

<span id="page-189-2"></span>«atpVariation»

+nestedElement 0..\*

defined in HwCategory.

*Attribute Type Mul. Kind Note*

1

*Class* **HwElement**

190 of 270

«atpUriDef»

Template [\[10\]](#page-6-9).

<span id="page-189-1"></span>**[TPS\_MANI\_03065] Hardware resources of the machine** d With the [Ma](#page-179-2)[chine](#page-179-2).[hwElement](#page-180-1) reference it is possible to formally describe the hardware of the

The [HwElement](#page-189-2) is the main describing element that is used for example to describe

The [HwCategory](#page-191-0) that is referenced by the [HwElement](#page-189-2) defines the hardware type and the applicable attribute definitions are defined by [HwAttributeDef](#page-191-1). An attribute

Predefined categories and corresponding attributes are described in the Ecu Resource

Referrable

HwAttributeValue + vt :VerbatimString [0..1]

«atpVariation» Tags: vh.latestBindingTime = systemDesignTime

+hwAttributeDef

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

1

+hwCategory 0..\*

«atpVariation» + v :Numerical [0..1]

**Figure 7.4: Description of hardware resources of the machine**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of hardware are distinguished by the category. This category determines the applicable attributes. The possible categories and attributes are

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [HwDescriptionEntity,](#page-190-1) [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

— AUTOSAR CONFIDENTIAL —

«atpVariation»

+hwAttributeValue 0..\*

+hwElement 0..\* +hwAttributeDef 0..\*

Processing units, memory, peripherals and sensors/actuators.

ARElement AtpStructureElement

ARElement

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

**Tags:** atp.recommendedPackage=HwElements

value can be assigned to [HwAttributeDef](#page-191-1) by [hwAttributeValue](#page-190-0).

HwDescriptionEntity

\* aggr This represents one particular connection between two hardware elements.

**Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

xml.sequenceOffset=90

[HwElement](#page-189-2) \* ref This association is used to establish hierarchies of

attribute value.

[HwCategory](#page-191-0) \* ref One of the associations representing one

hwType HwType 0..1 ref This association is used to assign an optional

**Table 7.13: HwDescriptionEntity**

— AUTOSAR CONFIDENTIAL —

HwPinGroup \* aggr This aggregation is used to describe the

<span id="page-190-1"></span>**Table 7.12: HwElement**

pingroups.

**Tags:** vh.latestBindingTime=systemDesignTime

connection facilities of a hardware element. Note that hardware element has no pins but only

**Tags:** vh.latestBindingTime=systemDesignTime

hw elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is

**Tags:** vh.latestBindingTime=systemDesignTime

not supported (at any hierarchy level).

\* aggr This aggregation represents a particular hardware

**Tags:** vh.latestBindingTime=systemDesignTime

particular category of the hardware entity.

HwType which contains the common attribute

HwDescriptionEntity. Note that HwTypes can not be redefined and therefore shall not have a

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=30

values for all occurences of this

hwType reference.

xml.sequenceOffset=50

hwElement Connectio

hwPinGrou

nestedEle ment

<span id="page-190-0"></span>hwAttribute Value

hwCategor

191 of 270

y

HwElementCon

*Class* **HwDescriptionEntity (abstract)**

[HwAttributeValu](#page-191-2)

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-248-0)

[e](#page-191-2)

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Note* This meta-class represents the ability to describe a hardware entity.

nector

n

p

*Class* **HwAttributeValue**

*Base* ARObject

*Class* **HwCategory**

*Class* **HwAttributeDef**

attributes.

hwAttribute

hwAttribute

hwAttribute Literal

192 of 270

Def

Def

<span id="page-191-2"></span>and vt are mutually exclusive.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

*Note* This metaclass represents the ability to assign a hardware attribute value. Note that v

annotation Annotation 0..1 aggr Optional annotation that can be added to each

v Numerical 0..1 attr This represents a numerical hardware attribute

vt VerbatimString 0..1 attr This represents a textual hardware attribute value.

<span id="page-191-0"></span>**Table 7.14: HwAttributeValue**

*Note* This metaclass represents the ability to declare hardware categories and its particular

*Base* [ARElement,](#page-233-2) ARObject, AtpDefinition, CollectableElement, [Identifiable,](#page-242-0) Multilanguage

<span id="page-191-1"></span>**Table 7.15: HwCategory**

[HwAttributeDef](#page-191-1) \* aggr This aggregation describes particular hardware attribute definition.

The category of this element defines the type of the attributeValue. If the category is Enumeration the hwAttributeEnumerationLiterals specify the available literals.

Enumeration.

isRequired Boolean 1 attr This attribute specifies if the defined attribute

unit Unit 0..1 ref This association specifies the physical unit of the

— AUTOSAR CONFIDENTIAL —

\* aggr The available EnumerationLiterals of the

value is required to be provided.

the fact that there are textual attributes.

Enumeration definition. Only applicable if the category of the HwAttributeDef equals

defined hardware attribute. This is optional due to

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory *Note* This metaclass represents the ability to define a particular hardware attribute.

**Tags:** atp.recommendedPackage=HwCategorys

Referrable, PackageableElement, [Referrable](#page-248-0)

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

HwAttributeLiter

alDef

HwAttributeValue.

particular hardware attribute value.

**Tags:** vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpVariation

[HwAttributeDef](#page-191-1) 1 ref This association represents the definition of the

value.

> AtpStructureElement Identifiable

ModeDeclaration + value :PositiveInteger [0..1]

**Table 7.16: HwAttributeDef**

<span id="page-192-1"></span>**[TPS\_MANI\_03066] Description of machine states** d With the [machineModeMa](#page-180-2)[chine](#page-180-2) aggregation it is possible to define a set of Modes (States) as [ModeDeclara-](#page-192-2)

The [ModeDeclarationGroupPrototype](#page-192-2) points to a reusable [ModeDeclara](#page-193-0)[tionGroup](#page-193-0) in the role [type](#page-193-1) that contains the different modes as [ModeDeclaration](#page-121-1)s

Please note that the startup of a [Process](#page-118-0) may depend on Modes that are defined in the context of a [Machine](#page-179-2). The [ModeDependentStartupConfig](#page-120-1) is described in

> «atpVariation» Tags: vh.latestBindingTime = preCompileTime atp.Status = draft

> > <span id="page-192-2"></span>+modeDeclaration «atpVariation» 1..\*

+initialMode

1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

ARElement AtpStructureElement

> ARElement AtpBlueprint AtpBlueprintable AtpType

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* The ModeDeclarationGroupPrototype specifies a set of Modes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Figure 7.5: Configuration of Machine States**

(ModeDeclarationGroup) which is provided or required in the given context.

— AUTOSAR CONFIDENTIAL —

AtpPrototype

<span id="page-192-0"></span>**7.4 Machine States**

chapter [5.2.](#page-119-0)

[tionGroupPrototype](#page-192-2) in the context of a [Machine](#page-179-2).

and a designated [initialMode](#page-193-2). c*[\(RS\\_MANI\\_00021\)](#page-13-10)*

Machine

ModeDeclarationGroupPrototype

«isOfType»

1 {redefines atpType}

«atpVariation»

+machineModeMachine 0..1

ModeDeclarationGroup

+ onTransitionValue :PositiveInteger [0..1]

*Class* **ModeDeclarationGroupPrototype**

*Attribute Type Mul. Kind Note*

[Referrable](#page-248-0)

193 of 270

+type

1 tref The "collection of ModeDeclarations" ( =

<span id="page-193-0"></span>**Stereotypes:** isOfType

1 ref The initial mode of the ModeDeclarationGroup.

1..\* aggr The ModeDeclarations collected in this ModeDeclarationGroup.

**Stereotypes:** atpVariation

0..1 aggr This represents the ability to define the error

the ModeDeclarationGroup

0..1 aggr This represents the definition of the error behavior

account by the RTE generator for

the transition between two statuses.

This mode is active before any mode switches

**Tags:** vh.latestBindingTime=blueprintDerivation

behavior expected by the mode manager in case of errors on the mode user side (e.g. terminated

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode

programmatically representing a value used for

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

component

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

occurred.

Time

mode user).

ModeTransition \* aggr This represents the avaliable ModeTransitions of

manager).

PositiveInteger 0..1 attr The value of this attribute shall be taken into

**Table 7.18: ModeDeclarationGroup**

— AUTOSAR CONFIDENTIAL —

**Table 7.17: ModeDeclarationGroupPrototype**

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified.

**Tags:** atp.recommendedPackage=ModeDeclarationGroups *Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

ModeDeclarationGroup) supported by a

<span id="page-193-1"></span>type [ModeDeclaratio](#page-193-0) [nGroup](#page-193-0)

*Class* **ModeDeclarationGroup**

[Referrable](#page-248-0)

[ModeDeclaratio](#page-121-1)

ModeErrorBeha

ModeErrorBeha

<span id="page-193-2"></span>initialMode [ModeDeclaratio](#page-121-1) [n](#page-121-1)

[n](#page-121-1)

vior

vior

modeDecl aration

modeMana gerErrorBe havior

modeTran sition

modeUser ErrorBeha vior

onTransitio nValue

194 of 270

*Attribute Type Mul. Kind Note*

generating the source code representation of this

ARElement AtpClassifier Process

«atpUriDef» +executable 0..1

> «enumeration» BuildTypeEnum buildTypeDebug buildTypeRelease

RootSwComponentPrototype

Executable

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

+rootSwComponentPrototype 0..1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpPrototype Identifiable

ARElement

ARElement

AdaptiveAutosarApplication + version :String [0..1]

+executable 1..\*

*Class* **ModeDeclaration**

in the meta-model.

*Attribute Type Mul. Kind Note*

ARElement AtpStructureElement Machine

AdaptiveModuleInstantiation

0..\* +moduleInstantiation

OsModuleInstantiation + supportedTimerGranularity :TimeValue [0..1]

> Identifiable ResourceGroup

195 of 270

0..\* +resourceGroup

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

MultilanguageReferrable, [Referrable](#page-248-0)

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0)

<span id="page-194-0"></span>**7.5 Adaptive Autosar Module and Platform Configuration**

cializations of the abstract class [AdaptiveModuleInstantiation](#page-195-1).

GenericModuleInstantiation

**Figure 7.6: Adaptive Autosar Module Configuration**

— AUTOSAR CONFIDENTIAL —

NonOsModuleInstantiation

Identifiable

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table 7.19: ModeDeclaration**

The configuration settings for individual Adaptive Autosar modules are covered by spe-

ModeDeclaration.

+process 0..1

*Class* **AdaptiveModuleInstantiation (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-195-3"></span>[NonOsModuleInstantiation](#page-244-0).[process](#page-244-1) reference.

AUTOSAR Generic Structure Template [\[5\]](#page-6-4).

denotes the module. c*[\(RS\\_MANI\\_00023\)](#page-13-4)*

*Class* **GenericModuleInstantiation**

AUTOSAR.

196 of 270

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

[OsModuleInstantiation,](#page-244-0) [Referrable](#page-248-0)

be set to [PLATFORM\\_LEVEL](#page-88-1) (see [\[TPS\\_MANI\\_01009\]](#page-88-0)). c*()*

Different modules are distinguishable by the [category](#page-243-0) attribute.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation *Note* This meta-class defines the abstract attributes for the configuration of an adaptive

**Table 7.20: AdaptiveModuleInstantiation**

Each Adaptive Autosar module other than OS can be assigned to a [Process](#page-118-0) with the

**[constr\_1490] Allowed value of [category](#page-243-0) for reference [NonOsModuleInstan](#page-244-0)[tiation](#page-244-0).[process](#page-244-1).[executable](#page-118-1)** d The value of [category](#page-243-0) of an [Executable](#page-89-1) referenced in the role [NonOsModuleInstantiation](#page-244-0).[process](#page-244-1).[executable](#page-118-1) shall **only**

The meta-class [GenericModuleInstantiation](#page-195-2) can be used to define configuration settings of generic modules and modules that are not standardized by AUTOSAR.

Please note that both elements are [Identifiable](#page-242-0) and therefore are able to describe special data ([sdg](#page-235-2)), by which means it is possible to define generic custom settings that are not represented by the standard model. For more information, please refer to the

<span id="page-195-0"></span>**[TPS\_MANI\_03096] [Machine](#page-179-2)-specific configuration settings for a generic module** d The [Machine](#page-179-2)-specific configuration settings for a generic module are collected in [GenericModuleInstantiation](#page-195-2) where the value of attribute [category](#page-243-0) value

> <span id="page-195-2"></span>specific machine. Different modules are distinguishable by the category attribute. This element can also be used to describe modules that are not standardized by

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation *Note* This meta-class defines the attributes for the generic module configuration on a

*Base* ARObject, [AdaptiveModuleInstantiation,](#page-195-1) [Identifiable,](#page-242-0) MultilanguageReferrable, [Non](#page-244-0)

**Table 7.21: GenericModuleInstantiation**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

<span id="page-195-1"></span>autosar module instance on a specific machine.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

<span id="page-196-0"></span>**7.5.1 OS Module configuration**

*Class* **OsModuleInstantiation**

[Referrable](#page-248-0)

*Class* **ResourceGroup**

resourceGr

supported TimerGran ularity

197 of 270

oup

[ModuleInstantiation](#page-196-2). c*[\(RS\\_MANI\\_00023\)](#page-13-4)*

<span id="page-196-2"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents a resource group.

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-196-1"></span>**[TPS\_MANI\_03098] [Machine](#page-179-2)-specific configuration settings for the OS module** d The [Machine](#page-179-2)-specific configuration settings for the OS module are collected in [Os-](#page-196-2)

*Note* This meta-class defines the attributes for the OS configuration on a specific machine.

[ResourceGroup](#page-125-3) \* aggr This represents the collection of ResourceGroups

TimeValue 0..1 attr This attribute describes the supported timer

**Table 7.22: OsModuleInstantiation**

**Table 7.23: ResourceGroup**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation

**Tags:** atp.Status=draft

granularity (TimeValue of one tick).

owned by the enclosing OsModuleImplementation.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation

*Base* ARObject, [AdaptiveModuleInstantiation,](#page-195-1) [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-197-0"></span>**A Examples**

Figure [A.2.](#page-199-1)

198 of 270

and does not add anything to the model semantics.

the actual [ServiceInterfaceMapping](#page-67-1).

a binding, in this case to SOME/IP.

[ServiceInterface](#page-53-1)s in the role [sourceServiceInterface](#page-67-2).

This chapter contains a collection of examples that reflect concepts described in different chapters of this document. The content of the chapter provides mere explanation

<span id="page-197-1"></span>**A.1 Service Instance Deployment by Service Interface Mapping**

The example in Figure [A.2](#page-199-1) sketches the modeling of a [ProvidedSomeipService-](#page-153-1)[Instance](#page-153-1) in the presence of a [ServiceInterfaceMapping](#page-67-1), that references two

For support, Figure [A.1](#page-198-0) contains an excerpt from the meta-model that contains the relevant meta-classes that have been instantiated to create the example sketched in

Note further that the example depicted in Figure [A.2](#page-199-1) is not limited to the explanation of

As the main use case for this is the usage of [ServiceInterface](#page-53-1)s for the definition of an "outside" communication binding the example also contains the modeling of such

Please note that the modeling of the binding requires the existence of a [PortProto-](#page-246-0)

This approach still contains some degrees of freedom with respect to the role of the [SwComponentType](#page-92-0) that aggregates the mentioned [PortPrototype](#page-246-0). This document

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[type](#page-246-0), which in turn is aggregated by an [SwComponentType](#page-92-0) (not depicted).

does not go further in discussing the nature of such a configuration.

PPortPrototype ARElement

ProvidedSomeipServiceInstance

ServiceInterface

+ serviceInstanceId :PositiveInteger

+compositeServiceInterface

«atpVariation»

+event 0..\*

<span id="page-198-0"></span>**Figure A.1: Meta-model excerpt relevant for the example**

For reasons of keeping the example as simple as possible, each of the [ServiceIn-](#page-53-1)

The [ServiceInterface](#page-53-1) referenced in the role [compositeServiceInterface](#page-67-3) aggregates two [event](#page-53-2) with [shortName](#page-248-2)s that match the mentioned [event](#page-53-2) of the source

— AUTOSAR CONFIDENTIAL —

[terface](#page-53-1)s in the role [sourceServiceInterface](#page-67-2) aggregate a single [event](#page-53-2).

+sourceServiceInterface

+serviceInterface

1

0..1

1..\*

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AbstractProvidedPortPrototype

ARElement

ProvidedApServiceInstance ARElement

AutosarDataPrototype VariableDataPrototype

ServiceInterfaceMapping

Identifiable

«atpUriDef»

ServiceInstanceToApplicationEndpointMapping

«instanceRef,atpUriDef»

+portPrototype 0..1

AdaptivePlatformServiceInstance

SomeipEvent

Identifiable

«atpUriDef» +event 0..1

[ServiceInterface](#page-53-1)s (see [\[TPS\\_MANI\\_01022\]](#page-66-0)).

ARElement

+ maximumSegmentLength :PositiveInteger [0..1]

+ eventId :PositiveInteger

199 of 270

ServiceEventDeployment

+eventDeployment 0..\*

+serviceInterface 0..1

+serviceInstance 0..1

ServiceInterfaceDeployment

+ separationTime :TimeValue [0..1] + transportProtocol :TransportLayerProtocolEnum PortPrototype

AtpBlueprint AtpBlueprintable AtpType

PortInterface

AtpBlueprintable AtpPrototype

SwComponentType

+port 0..\* «atpVariation,atpSplitable»

> ServiceInterfaceMapping : ServiceInterfaceMapping

Port1 :PPortPrototype ServiceInterface1 :

corresponding events are identified by shortName

ProvidedSomeipServiceInstance : ProvidedSomeipServiceInstance serviceInstanceId = 42

+serviceInstance

SomeipServiceInterface :SomeipServiceInterface

+eventDeployment

+serviceInterface

serviceInterfaceId = 5

SomeipEvent2 :SomeipEvent

eventId = 2

Swc1 : AdaptiveApplicationSwComponentType

+port

SomeipEvent1 :SomeipEvent

+eventDeployment

eventId = 1

Swc2 : AdaptiveApplicationSwComponentType

**Mapping**

<span id="page-199-1"></span>+port

**[terfaceMapping](#page-67-1)**

200 of 270

Port2 :PPortPrototype ServiceInterface2 :

corresponding events are identified by shortName

this example is very close to the example described in Figure [A.2.](#page-199-1)

ServiceInstanceToPortPrototypeMapping : ServiceInstanceToApplicationEndpointMapping

ServiceInterface

event1 : VariableDataPrototype

+event

event1 : VariableDataPrototype

+event

Port3 :PPortPrototype

+portPrototype

+type

+event

+type

ServiceInterface

+type

+event

+serviceInterface

event2 : VariableDataPrototype

+event

**Figure A.2: Example for the deployments of a service in the presence of a [ServiceIn-](#page-67-1)**

<span id="page-199-0"></span>**A.2 Service Instance Deployment by Service Interface Element**

The example in Figure [A.4](#page-202-0) sketches the modeling of a [ProvidedSomeipService-](#page-153-1)[Instance](#page-153-1) in the presence of a [ServiceInterfaceEventMapping](#page-72-0)s. In principle,

— AUTOSAR CONFIDENTIAL —

event2 : VariableDataPrototype

+event

ServiceInterface3 : ServiceInterface

Used for external Communication

+compositeServiceInterface

+sourceInterface

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+sourceInterface

In contrast to the example sketched in Figure [A.2,](#page-199-1) the example depicted in Figure [A.4](#page-202-0) uses a mapping to individual elements of a [ServiceInterface](#page-53-1) instead of the entire

Please find the corresponding excerpt of relevant meta-classes for the utilization of

Note further that the example depicted in Figure [A.3](#page-201-0) is not limited to the explanation of

As the main use case for this is the usage of [ServiceInterface](#page-53-1)s for the definition of an "outside" communication binding the example also contains the modeling of such

Please note that the modeling of the binding requires the existence of a [PortProto-](#page-246-0)

This approach still contains some degrees of freedom with respect to the role of the [SwComponentType](#page-92-0) that aggregates the mentioned [PortPrototype](#page-246-0). This document

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[type](#page-246-0), which in turn is aggregated by an [SwComponentType](#page-92-0) (not depicted).

does not go further in discussing the nature of such a configuration.

[ServiceInterfaceEventMapping](#page-72-0) sketched in Figure [A.3.](#page-201-0)

the actual [ServiceInterfaceElementMapping](#page-71-2).

a binding, in this case to SOME/IP.

[ServiceInterface](#page-53-1).

> AtpBlueprint AtpBlueprintable AtpType

> > PortInterface

AtpBlueprintable AtpPrototype

SwComponentType

+port 0..\* «atpVariation,atpSplitable»

ServiceInterface

ServiceInterfaceElementMapping ServiceInterfaceEventMapping

PPortPrototype ARElement

ProvidedSomeipServiceInstance

+ serviceInstanceId :PositiveInteger

+serviceInterface

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1

AbstractProvidedPortPrototype

ARElement

Identifiable

+sourceEvent

+event 0..\*

1 +targetEvent

1

AutosarDataPrototype

ARElement

ProvidedApServiceInstance ARElement

ServiceInstanceToApplicationEndpointMapping

«instanceRef,atpUriDef»

+portPrototype 0..1

AdaptivePlatformServiceInstance

ServiceEventDeployment

+eventDeployment 0..\*

**[ping](#page-72-0) example**

202 of 270

+serviceInterface 0..1

+serviceInstance 0..1

VariableDataPrototype

+event «atpUriDef» 0..1

ServiceInterfaceDeployment

PortPrototype

SomeipEvent

+ maximumSegmentLength :PositiveInteger [0..1]

+ transportProtocol :TransportLayerProtocolEnum

+ eventId :PositiveInteger

+ separationTime :TimeValue [0..1]

«atpUriDef»

«atpVariation»

<span id="page-201-0"></span>**Figure A.3: Excerpt of the relevant meta-classes for the [ServiceInterfaceEventMap-](#page-72-0)**

By mapping individual elements of [ServiceInterface](#page-53-1)s, it is possible to map element with different [shortName](#page-248-2)s to each other. In this example, the [event](#page-53-2) with the [shortName](#page-248-2) event1 is mapped to another [event](#page-53-2) with the [shortName](#page-248-2) eventLeft.

> ServiceInterfaceEventMapping2 : ServiceInterfaceEventMapping

eventRight :VariableDataPrototype

+event

+targetEvent

+serviceInterface

+event

+sourceEvent

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+type

+event

ServiceInterface3 : ServiceInterface

eventLeft :VariableDataPrototype

+event

+targetEvent

ServiceInterfaceEventMapping1 : ServiceInterfaceEventMapping

ServiceInstanceToPortPrototypeMapping : ServiceInstanceToApplicationEndpointMapping

Port3 :PPortPrototype

+portPrototype

event1 : VariableDataPrototype

+event

**Figure A.4: Example for the deployment of a service in the presence of a [ServiceIn-](#page-72-0)**

In Figure [A.4,](#page-202-0) two different [ServiceInterface](#page-53-1)s exist that each aggregate an [event](#page-53-2) with the identical [shortName](#page-248-2). This scenario **requires** the existence of [ServiceIn-](#page-71-2)

As an extension to the scenario depicted in Figure [A.4,](#page-202-0) Figure [A.5](#page-203-1) describes a model where the **same** [event](#page-53-2) of a [ServiceInterface](#page-53-1) is used in two different event deployments by means of two [ServiceInterfaceEventMapping](#page-72-0)s that each refer to

— AUTOSAR CONFIDENTIAL —

said [event](#page-53-2) in the role [ServiceInterfaceEventMapping](#page-72-0).[sourceEvent](#page-72-1).

event1 : VariableDataPrototype

Port1 :PPortPrototype

SomeipEventLeft :SomeipEvent

+eventDeployment

+port

eventId = 1

SomeipServiceInterface : SomeipServiceInterface serviceInterfaceId = 5

SomeipEventRight :SomeipEvent

eventId = 2

Port2 :PPortPrototype ServiceInterface2 :

+type

<span id="page-202-0"></span>+port

[terfaceElementMapping](#page-71-2)s.

**[terfaceEventMapping](#page-72-0)**

203 of 270

+eventDeployment

ProvidedSomeipServiceInstance : ProvidedSomeipServiceInstance serviceInstanceId = 42

+serviceInterface

ServiceInterface

Used for external Communication

Swc2 : AdaptiveApplicationSwComponentType

ServiceInterface1 : ServiceInterface

Swc1 : AdaptiveApplicationSwComponentType

+serviceInstance

+event

+type +sourceEvent

eventId = 1

SomeipEventLeft :SomeipEvent

ServiceInstanceToPortPrototypeMapping : ServiceInstanceToApplicationEndpointMapping

+portPrototype

SomeipEventRight :SomeipEvent

+eventDeployment

eventId = 2

ProvidedSomeipServiceInstance : ProvidedSomeipServiceInstance serviceInstanceId = 42

SomeipServiceInterface :SomeipServiceInterface

+serviceInterface

+serviceInstance

+eventDeployment

serviceInterfaceId = 5

Port3 :PPortPrototype

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Port1 :PPortPrototype

+port

Swc1 : AdaptiveApplicationSwComponentType

ServiceInterface1 : ServiceInterface

Port2 :PPortPrototype

+type

+port

of a [Process](#page-118-0):

**<PROCESS>**

204 of 270

ServiceInterfaceEventMapping2 : ServiceInterfaceEventMapping

+targetEvent

**[terfaceEventMapping](#page-72-0) to the same source [ServiceInterface](#page-53-1)**

<span id="page-203-0"></span>**A.3 Definition of Startup Configuration**

event1 : VariableDataPrototype

+sourceEvent

+sourceEvent

+event

Used for external Communication

+type +serviceInterface

ServiceInterfaceEventMapping1 : ServiceInterfaceEventMapping

+targetEvent

eventRight : VariableDataPrototype

+event

eventLeft : VariableDataPrototype

+event

+event

ServiceInterface3 : ServiceInterface

+type

+event

<span id="page-203-1"></span>**Figure A.5: Example for the deployment of a service in the presence of a [ServiceIn-](#page-72-0)**

Again, this scenario **requires** the existence of appropriately configured [ServiceIn-](#page-71-2)

As already mentioned, the startup configuration is directly aggregated by the definition

— AUTOSAR CONFIDENTIAL —

Swc2 : AdaptiveApplicationSwComponentType

[terfaceElementMapping](#page-71-2)s.

**<SHORT-NAME>**AA1**</SHORT-NAME> <MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/MWC/ApplicationStateMachine**</**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/MSM/ApplicationStateMachine**</**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/ ModeDeclarationGroups/ApplicationStateMachine/Running**</TARGET-MODE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-

ExampleMachine\_StateMachine**</CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/ ModeDeclarationGroups/VehicleStateMachine/Driving**</TARGET-MODE-**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

**Listing A.1: Example for the definition of the [ModeDependentStartupConfig](#page-120-1) owned by**

In this example, launch dependencies exist on two other [Process](#page-118-0)es. Both [Process](#page-118-0)es MWC and MSM need to be in the ApplicationState "Running" before AA1 is started.

The reference [ModeDependentStartupConfig](#page-120-1).[machineMode](#page-120-2) refers to a [Mod](#page-121-1)[eDeclaration](#page-121-1) with the [shortName](#page-248-2) Driving within the state machine of the un-

**<RESOURCE-GROUP-REF DEST=**"RESOURCE-GROUP"**>**/Machines/ExampleMachine/

**<RESOURCE-GROUP-REF DEST=**"RESOURCE-GROUP"**>**/Machines/ExampleMachine/

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/ ModeDeclarationGroups/ApplicationStateMachine/Running**</TARGET-MODE-**

**CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF>**

**CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF>**

DECLARATION-GROUP-PROTOTYPE"**>**/Machines/ExampleMachine/

StartupConfigSet\_AA/AA1\_Startup**</STARTUP-CONFIG-REF>**

The referenced [StartupConfig](#page-121-2) is defined in Listing [A.2.](#page-204-0)

**<SHORT-NAME>**AA1\_Startup**</SHORT-NAME>**

Linux/limitcpu**</RESOURCE-GROUP-REF>**

Linux/limitmem**</RESOURCE-GROUP-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS> <MACHINE-MODE-IREFS> <MACHINE-MODE-IREF>**

**DECLARATION-REF>**

**DECLARATION-REF>**

**DECLARATION-REF>**

**</MACHINE-MODE-IREF> </MACHINE-MODE-IREFS>**

**</MODE-DEPENDENT-STARTUP-CONFIG> </MODE-DEPENDENT-STARTUP-CONFIGS>**

**REF>**

**</PROCESS>**

**a [Process](#page-118-0)**

derlying [Machine](#page-179-2).

<span id="page-204-0"></span>**<STARTUP-CONFIG>**

205 of 270

**<RESOURCE-GROUP-REFS>**

**</RESOURCE-GROUP-REFS>**

**<SCHEDULING-POLICY>**SCHEDULING-POLICY-FIFO**</SCHEDULING-POLICY>**

**Listing A.2: Example for a [StartupConfig](#page-121-2)**

Please note that the definition of the [StartupOption](#page-124-0) in the example yields an actual

The corresponding definition of a [Machine](#page-179-2) contains a [OsModuleInstantiation](#page-196-2) that in turn owns the two [ResourceGroup](#page-125-3)s named limitcpu and limitmem. This

**<TYPE-TREF DEST=**"MODE-DECLARATION-GROUP"**>**/ModeDeclarationGroups/

**<L-2 L=**"EN"**>**Limits the cpu shares available to processes in

**<L-2 L=**"EN"**>**Limits memory available to the cgroup processes to

**Listing A.3: Example for the definition of a [Machine](#page-179-2)**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**<OPTION-ARGUMENT>**inputfile\_1**</OPTION-ARGUMENT> <OPTION-KIND>**COMMAND-LINE-LONG-FORM**</OPTION-KIND>**

command-line option that reads --filename=inputfile\_1.

**<SHORT-NAME>**ExampleMachine\_StateMachine**</SHORT-NAME>**

**<SCHEDULING-PRIORITY>**20**</SCHEDULING-PRIORITY>**

**<OPTION-NAME>**filename**</OPTION-NAME>**

**<STARTUP-OPTIONS> <STARTUP-OPTION>**

**</STARTUP-OPTION> </STARTUP-OPTIONS> </STARTUP-CONFIG>**

aspect can be found in Listing [A.3.](#page-205-0)

**<MACHINE-MODE-MACHINES>**

**</MACHINE-MODE-MACHINES> <MODULE-INSTANTIATIONS>**

> **<RESOURCE-GROUPS> <RESOURCE-GROUP>**

this cgroup to 10.**</L-2> </DESC>**

> **</RESOURCE-GROUP> <RESOURCE-GROUP>**

**</RESOURCE-GROUP> </RESOURCE-GROUPS> </OS-MODULE-INSTANTIATION>**

**<DESC>**

**<DESC>**

**</DESC>**

**</MODULE-INSTANTIATIONS>**

50MB. **</L-2>**

**</MACHINE>**

206 of 270

**<OS-MODULE-INSTANTIATION>**

**<SHORT-NAME>**ExampleMachine**</SHORT-NAME>**

**<MODE-DECLARATION-GROUP-PROTOTYPE>**

**<SHORT-NAME>**Linux**</SHORT-NAME>**

**<SHORT-NAME>**limitcpu**</SHORT-NAME>**

**<SHORT-NAME>**limitmem**</SHORT-NAME>**

VehicleStateMachine**</TYPE-TREF> </MODE-DECLARATION-GROUP-PROTOTYPE>**

<span id="page-205-0"></span>**<MACHINE>**

SomeipEventLeft2 :SomeipEvent

+eventDeployment

SomeipServiceInterface2 :SomeipServiceInterface

ProvidedSomeipServiceInstance2 : ProvidedSomeipServiceInstance

ServiceInstancesToPortPrototypeMapping2 : ServiceInstanceToApplicationEndpointMapping

Swc2 :AdaptiveApplicationSwComponentType

Port2 :PPortPrototype

+port

+portPrototype

eventId = 1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

serviceInterfaceId = 5

serviceInstanceId = 42

+serviceInterface

+serviceInterface

<span id="page-206-0"></span>**A.4 Service Instance Mapping**

the "find" and the "offer" side of the service binding.

identify the opposite end of the service binding.

Swc1 :AdaptiveApplicationSwComponentType

+port

ServiceInstanceToPortPrototypeMapping1 : ServiceInstanceToApplicationEndpointMapping

> RequiredSomeipServiceInstance1 : ProvidedSomeipServiceInstance

SomeipServiceInterface :SomeipServiceInterface

+serviceInterface

<span id="page-206-1"></span>+eventDeployment

SomeipEventLeft :SomeipEvent

serviceInstanceId = 42

+serviceInstance

+portPrototype

serviceInterfaceId = 5

eventId = 1

207 of 270

Port1 :RPortPrototype ServiceInterface1 :

This section contains some examples that explain the modeling of a mapping between a service instance and the application. The examples have been created to show both

In the first example, depicted in Figure [A.6](#page-206-1) shows the binding of [PortPrototype](#page-246-0)s to a SOME/IP-based transport layer. The left part of the diagram contains the modeling

Please note that the [shortName](#page-248-2)s of the two affected [PortPrototype](#page-246-0)s are different. In other words, the [shortName](#page-248-2)s of the [PortPrototype](#page-246-0)s are not used as a way to

Instead, the existence of a [ServiceInstanceToApplicationEndpointMapping](#page-151-0) that maps a [PortPrototype](#page-246-0) to a [ProvidedSomeipServiceInstance](#page-153-1) resp. [Re](#page-170-1)[quiredSomeipServiceInstance](#page-170-1) with the **identical value** of attribute [service-](#page-154-2)

ServiceInterface

Local Id: **Port2**

+type

Find Offer

+event

event1 : VariableDataPrototype

> Implicit match via serviceInstanceId

**Figure A.6: Port-based binding of a service instance to the application using SOME/IP**

— AUTOSAR CONFIDENTIAL —

of the "find" aspect and the right part contains the modeling of the "offer" aspect.

[InstanceId](#page-154-2) creates the actual binding between the "find" and the "offer" end.

Local Id: **Port1**

+type

The next example (depicted in Figure [A.7\)](#page-208-0) shows a binding of [PortPrototype](#page-246-0)s to a user-defined transport layer. The left part of the diagram contains the modeling of the

Because the binding is user-defined, there are no attributes modeled on the level of the meta-model available to identify an instance according to the user-defined service implementation. There is just no way to define attributes that are "needed anyway" for

Therefore, the only option in this case it the usage of [AdminData](#page-234-0), [Sdg](#page-249-0), and [Sd](#page-249-1) to

In order to support the comparison to the example depicted in Figure [A.6,](#page-206-1) the example described in Figure [A.7](#page-208-0) uses a simple identification based on a numerical value. Again,

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

"find" aspect and the right part contains the modeling of the "offer" aspect.

define an identification of the user-defined transport layer.

this is an arbitrary scenario created just for the sake of explanation.

a user-defined binding.

Port2 :PPortPrototype

+port

+portPrototype

+serviceInterface

ServiceInstancesToPortPrototypeMapping2 : ServiceInstanceToApplicationEndpointMapping

> ProvidedSomeipServiceInstance2 : ProvidedSomeipServiceInstance

> > AdminData :AdminData

+adminData

Sdg :Sdg

+sdg

Sd :Sd

+sd

gid = serviceInstanceId

gid = serviceInstanceId value = 42

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Swc2 :AdaptiveApplicationSwComponentType

Port1 :RPortPrototype ServiceInterface1 :

Local Id: **Port1**

+type

Swc1 :AdaptiveApplicationSwComponentType

+port

ServiceInstanceToPortPrototypeMapping1 : ServiceInstanceToApplicationEndpointMapping

RequiredUserDefinedServiceInstance1 : ProvidedUserDefinedServiceInstance

+serviceInstance

+portPrototype

AdminData :AdminData

Sdg :Sdg

+sdg

+sd

<span id="page-208-0"></span>Sd :Sd

modeling of the "offer" aspect.

gid = serviceInstanceId

+adminData

gid = serviceInstanceId value = 42

**defined binding**

209 of 270

ServiceInterface

Local Id: **Port2**

+type

event1 : VariableDataPrototype

Find Offer

+event

Implicit match via serviceInstanceId

**Figure A.7: Port-based binding of a service instance to the application using a user-**

The following example (see Figure [A.8\)](#page-209-0) describes the binding of a [TransportLay](#page-86-0)[erIndependentInstanceId](#page-86-0) to a SOME/IP-based transport layer. The left part of the diagram contains the modeling of the "find" aspect and the right part contains the

The basic modeling approach is comparable to the example depicted in Figure [A.6](#page-206-1) and thereby demonstrates the fact that the [TransportLayerIndependentInstan](#page-86-0)[ceId](#page-86-0), at least to some extent, represents a "port without the software-component".

SomeipEventLeft2 :SomeipEvent

+eventDeployment

SomeipServiceInterface2 :SomeipServiceInterface

ProvidedSomeipServiceInstance2 : ProvidedSomeipServiceInstance

ServiceInstancesToPortPrototypeMapping2 : ServiceInstanceToApplicationEndpointMapping

Bob :TransportLayerIndependentInstanceId

+portPrototype

eventId = 1

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

serviceInterfaceId = 5

serviceInstanceId = 42

+serviceInterface

+serviceInterface

Alice :TransportLayerIndependentInstanceId ServiceInterface1 :

ServiceInstanceToPortPrototypeMapping1 : ServiceInstanceToApplicationEndpointMapping

> RequiredSomeipServiceInstance1 : ProvidedSomeipServiceInstance

SomeipServiceInterface :SomeipServiceInterface

+serviceInterface

+eventDeployment

<span id="page-209-0"></span>SomeipEventLeft :SomeipEvent

serviceInstanceId = 42

+serviceInstance

+portPrototype

serviceInterfaceId = 5

eventId = 1

**using SOME/IP**

defined binding.

210 of 270

ServiceInterface

+type

+type

Local Id: **Alice** Local Id: **Bob**

Find Offer

+event

event1 : VariableDataPrototype

> Implicit match via serviceInstanceId

**Figure A.8: Binding of a service instance to [TransportLayerIndependentInstanceId](#page-86-0)**

For the sake of completion, there is another example that addresses the binding of a [TransportLayerIndependentInstanceId](#page-86-0) to a user-defined transport layer. The left part of the diagram contains the modeling of the "find" aspect and the right part contains the modeling of the "offer" aspect. Please find more details in Figure [A.9.](#page-210-0)

Please note that the modeling of the user-defined service identification is (again) completely heuristic and most likely does not represent any realistic approach to a user-

Bob :TransportLayerIndependentInstanceId

+portPrototype

+serviceInterface

ServiceInstancesToPortPrototypeMapping2 : ServiceInstanceToApplicationEndpointMapping

> ProvidedSomeipServiceInstance2 : ProvidedSomeipServiceInstance

> > AdminData :AdminData

+adminData

Sdg :Sdg

+sdg

Sd :Sd

+sd

gid = serviceInstanceId

gid = serviceInstanceId value = 42

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Alice :TransportLayerIndependentInstanceId ServiceInterface1 :

Local Id: **Alice**

+type

ServiceInstanceToPortPrototypeMapping1 : ServiceInstanceToApplicationEndpointMapping

RequiredUserDefinedServiceInstance1 : ProvidedUserDefinedServiceInstance

+serviceInstance

+portPrototype

AdminData :AdminData

Sdg :Sdg

+sdg

+sd

<span id="page-210-0"></span>Sd :Sd

**[ceId](#page-86-0) using a user-defined binding**

gid = serviceInstanceId

+adminData

gid = serviceInstanceId value = 42

211 of 270

ServiceInterface

Local Id: **Bob**

+type

event1 : VariableDataPrototype

Find Offer

+event

Implicit match via serviceInstanceId

**Figure A.9: Binding of a service instance to to [TransportLayerIndependentInstan-](#page-86-0)**

> :SymbolProps symbol = com

> > :SymbolProps symbol = myCompany

<span id="page-211-0"></span>**A.5 Radar and Camera ServiceInterface example**

Radar :ServiceInterface

Calibrate : ClientServerOperation

+event +method +method

configuration : ArgumentDataPrototype direction = IN

Camera :ServiceInterface

Calibrate : ClientServerOperation

result : ArgumentDataPrototype direction = OUT

+argument +argument

<span id="page-211-2"></span>configuration : ArgumentDataPrototype direction = IN

+argument +argument +argument +argument

[method](#page-53-4).

BrakeEvent : VariableDataPrototype

result : ArgumentDataPrototype direction = OUT

LaneEvent : VariableDataPrototype

212 of 270

+event +method

The example in figure [A.10](#page-211-1) shows a *Radar* [ServiceInterface](#page-53-1) with a *BrakeEvent* and two [method](#page-53-4)s: *Calibrate* and *Adjust*. The *Camera* [ServiceInterface](#page-53-1) shown in figure [A.11](#page-211-2) has two events: *LaneEvent* and *SpeedLimitEvent* and one *Calibrate*

Adjust :ClientServerOperation

<span id="page-211-1"></span>effective\_position : ArgumentDataPrototype direction = OUT

+argument

success : ArgumentDataPrototype direction = OUT

+namespace

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+namespace

:SymbolProps symbol = com

:SymbolProps symbol = myCompany

+namespace

+namespace

position : ArgumentDataPrototype direction = IN

**Figure A.10: Radar Service Interface**

SpeedLimitEvent : VariableDataPrototype

+event

**Figure A.11: Camera Service Interface**

> Calibrate : ClientServerOperation

RCMethodMapping3 : ServiceInterfaceMethodMapping

> CalibrateRadar : ClientServerOperation

+event +method +method

+targetMethod

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+sourceMethod

Adjust : ClientServerOperation

+sourceMethod

Adjust : ClientServerOperation

+targetMethod

RCMethodMapping2 : ServiceInterfaceMethodMapping

Both [ServiceInterface](#page-53-1)s *Radar* and *Camera* are mapped to a combined *RadarAndCamera* [ServiceInterface](#page-53-1) with an Service Interface Element Mapping since both [ServiceInterface](#page-53-1)s have a [method](#page-53-4) with the same name: *Calibrate*.

Camera :ServiceInterface Radar :ServiceInterface

+event +method +method +method +event

+sourceEvent +sourceEvent

RadarAndCameraServiceInterface :ServiceInterface

**Figure A.12: Service Interface Element Mapping example**

The combined [ServiceInterface](#page-53-1) is offered over the network as a SOME/IP Service. Figure [A.13](#page-213-0) shows the assignment of the SOME/IP [serviceInterfaceId](#page-138-2) to

In addition SOME/IP [eventId](#page-140-3)s are assigned to the [event](#page-53-2)s and [methodId](#page-142-0)s are assigned to the [method](#page-53-4)s. Furthermore a single [SomeipEventGroup](#page-139-2) is defined to which all [SomeipEvent](#page-140-2)s of the *RadarAndCamera* [ServiceInterface](#page-53-1) are assigned.

— AUTOSAR CONFIDENTIAL —

SpeedLimitEvent : VariableDataPrototype

RCEventMapping2 : ServiceInterfaceEventMapping

> SpeedLimitEvent : VariableDataPrototype

> > +event

+targetEvent

LaneEvent : VariableDataPrototype

+sourceEvent

+targetEvent

31.

213 of 270

RCEventMapping1 : ServiceInterfaceEventMapping

> LaneEvent : VariableDataPrototype

> > +event

Calibrate : ClientServerOperation

RCMethodMapping1 : ServiceInterfaceMethodMapping

+targetMethod

+method

+sourceMethod

CalibrateCamera : ClientServerOperation

BrakeEvent : VariableDataPrototype

+event

BrakeEvent : VariableDataPrototype

+targetEvent

RCEventMapping3 : ServiceInterfaceEventMapping

> :SomeipEvent eventId = 2 transportProtocol = udp

+eventDeployment

SpeedLimitEvent : VariableDataPrototype

+event

+event

:SomeipEvent eventId = 3 transportProtocol = udp

+event

+event

BrakeEvent : VariableDataPrototype

eventGroupAll : SomeipEventGroup eventGroupId = 1

+eventGroup

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+eventDeployment

RadarAndCameraServiceInterface :ServiceInterface

:SomeipMethod methodId = 6 transportProtocol = tcp

+methodDeployment

CalibrateRadar : ClientServerOperation

+method +event

:SomeipEvent eventId = 1 transportProtocol = udp

LaneEvent : VariableDataPrototype

+method +event +event

+event

+method +event

+eventDeployment

RadarAndCameraSomeipServiceInterface :SomeipServiceInterface

RadarAndCameraServiceInterfaceVersion : SomeipServiceInterfaceVersion

**Figure A.13: SOME/IP Deployment**

Figure [A.14](#page-214-0) shows a modeled [ProvidedSomeipServiceInstance](#page-153-1) that is mapped

— AUTOSAR CONFIDENTIAL —

<span id="page-213-0"></span>majorVersion = 1 minorVersion = 1

+serviceInterfaceVersion

serviceInterfaceId = 31

to a [Machine](#page-179-2).

214 of 270

:SomeipMethod methodId = 5 transportProtocol = tcp

+methodDeployment

Adjust : ClientServerOperation

+method

+serviceInterface

:SomeipMethod methodId = 4 transportProtocol = tcp

+methodDeployment

CalibrateCamera : ClientServerOperation

+method +method

> :TransportProtocolPort portNumber = 30502

RadarAndCameraServiceInterfaceVersion : SomeipServiceInterfaceVersion

> eventGroupAll : SomeipEventGroup eventGroupId = 1

+eventMulticastUdpPort

majorVersion = 1 minorVersion = 1

+eventGroup

+eventGroup

Server :Machine

ipv4Address = 170.88.199.94

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Ethernet : EthernetCluster

:ServiceInstancePortConfig

:TransportProtocolPort portNumber = 30567

:SomeipProvidedEventGroup multicastThreshold = 2

+serviceInterfaceVersion

:TransportProtocolPort portNumber = 30501

+udpPort

+tcpPort

:NetworkEndpoint :Ipv4Configuration

+communicationConnector

+networkEndpointAddress

**Figure A.14: SOME/IP Provided Service Instance**

The displayed configuration in figure [A.14](#page-214-0) leads to a SOME/IP OfferService Message

— AUTOSAR CONFIDENTIAL —

+portConfig

+providedEventGroup

<span id="page-214-0"></span>+physicalChannel

RadarAndCameraSomeipServiceInterface : SomeipServiceInterface

RadarAndCameraSomeipInstance : ProvidedSomeipServiceInstance serviceInstanceId = 1

:SomeipServiceInstanceToMachineMapping ipv4MulticastIpAddress = 239.255.0.1

> VLAN\_5 : EthernetPhysicalChannel

• ServiceId => [serviceInterfaceId](#page-138-2) = 31

• InstanceId => [serviceInstanceId](#page-154-2) = 1

VLAN\_5\_connector : EthernetCommunicationConnector

+communicationConnector

+unicastNetworkEndpoint

with the following content:

• MajorVersion => 1

215 of 270

+networkEndpoint

serviceInterfaceId = 31

+serviceInterface

+serviceInstance

• MinorVersion => 1

Number (30567)

Number (30501)

PortNumber (30502)

• IPv4 Endpoint Option with IPv4 Address (170.88.199.94), Protocol (TCP), Port-

• IPv4 Endpoint Option with IPv4 Address (170.88.199.94), Protocol (UDP), Port-

• IP Multicast Endpoint Option with IPv4 Address (239.255.0.1), Protocol (UDP),

An example of a [RequiredSomeipServiceInstance](#page-170-1) is shown in Figure [A.15.](#page-216-0)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

• TTL => 3

> majorVersion = 1 minorVersion = 1

+event

+event

+event

+sdClientEventTimingConfig

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

RadarAndCameraServiceInterfaceVersion : SomeipServiceInterfaceVersion

> EventGroupAllTimingConfig : SomeipSdClientEventGroupTimingConfig

timeToLive = 3

RadarAndCameraServiceInterface : ServiceInterface

+serviceInterface

+eventDeployment

+eventDeployment

+eventDeployment

:SomeipEvent eventId = 1 transportProtocol = udp :SomeipEvent eventId = 2 transportProtocol = udp :SomeipEvent eventId = 3 transportProtocol = udp

+serviceInterfaceVersion

:RequiredSomeipServiceInstance requiredServiceInstanceId = ANY

+serviceInstance

+communicationConnector

+unicastNetworkEndpoint

+networkEndpoint

217 of 270

VLAN\_5\_connector : EthernetCommunicationConnector

VLAN\_5 : EthernetPhysicalChannel

:SomeipServiceInstanceToMachineMapping :ServiceInstancePortConfig

+portConfig

eventGroupAll : SomeipEventGroup eventGroupId = 1

+eventGroup

+eventGroup

+requiredEventGroup

:NetworkEndpoint :Ipv4Configuration

+physicalChannel

+networkEndpointAddress

+communicationConnector

Client :Machine

eventGroupAll : SomeipRequiredEventGroup

+tcpPort

+udpPort

:TransportProtocolPort portNumber = 30511

:TransportProtocolPort portNumber = 30568

ipv4Address = 174.88.164.11

Ethernet : EthernetCluster

<span id="page-216-0"></span>**Figure A.15: SOME/IP Required Service Instance**

— AUTOSAR CONFIDENTIAL —

RadarAndCameraSomeipServiceInterface : SomeipServiceInterface

serviceInterfaceId = 31

+serviceInterface

The displayed configuration in figure [A.15](#page-216-0) leads to a SOME/IP Find Service Message

• InstanceId => [RequiredSomeipServiceInstance](#page-170-1).[requiredServiceIn-](#page-170-2)

• TTL => [RequiredSomeipServiceInstance](#page-170-1).[sdClientConfig](#page-170-4).[ser-](#page-174-3)

• Eventgroup ID => [RequiredSomeipServiceInstance](#page-170-1).[requiredEvent-](#page-170-5)

• TTL => [RequiredSomeipServiceInstance](#page-170-1).[requiredEventGroup](#page-170-5).[sd-](#page-176-5)

• IPv4 Endpoint Option with IPv4 Address (170.88.164.11), Protocol (UDP), Port-

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

The displayed configuration in figure [A.14](#page-214-0) also leads to a SOME/IP SubscribeEvent-Group Message content that is send from the Service Requester to the Service

with the following content:

[stanceId](#page-170-2) = ANY

Number (30511)

Provider:

218 of 270

• ServiceId => [serviceInterfaceId](#page-138-2) = 31

• MajorVersion => [majorVersion](#page-138-5) = 1

• MinorVersion => [minorVersion](#page-139-4) = 1

• ServiceId => taken from the OfferMessage

• InstanceId => taken from the OfferMessage

• MajorVersion => taken from the OfferMessage

• MinorVersion => taken from the OfferMessage

[Group](#page-170-5).[eventGroup](#page-176-4).[eventGroupId](#page-139-3) = 1

[ClientEventTimingConfig](#page-176-5).[timeToLive](#page-177-4) = 3

[viceFindTimeToLive](#page-174-3) = 3

<span id="page-218-0"></span>**B General Modeling**

**nentType**

[Ref](#page-131-0).[dataPrototype](#page-131-2) shall be used.

<span id="page-218-2"></span>[typeRef](#page-131-0).[elementInImplDatatype](#page-131-3).

tent.

poses:

c*()*

219 of 270

This chapter has been created to explain model elements that are not directly related to specific design or deployment usage but have a more general scope. In other words, this chapter describes the structure and usage of some widely reusable modeling con-

<span id="page-218-1"></span>**B.1 Reference to a DataPrototype in a CompositionSwCompo-**

<span id="page-218-3"></span>**[TPS\_MANI\_01031] Semantics of [CompositionDataPrototypeRef](#page-131-0)** d The metaclass [CompositionDataPrototypeRef](#page-131-0) has been created for the following pur-

• Create a reference to a [DataPrototype](#page-238-0) in the context of a [Composition-](#page-93-0)[SwComponentType](#page-93-0). In this case it is not relevant whether the applicable subclass of [DataPrototype](#page-238-0) is typed by an [ApplicationDataType](#page-22-2) or an [Im](#page-33-0)[plementationDataType](#page-33-0). The aggregation [CompositionDataPrototype-](#page-131-0)

• Create a reference to a [DataPrototype](#page-238-0) located in a nested [AutosarDat](#page-236-2)[aPrototype](#page-236-2) in the context of a [CompositionSwComponentType](#page-93-0). In this case it is technically relevant whether the applicable sub-class of [DataPrototype](#page-238-0) is

typed by an [ApplicationDataType](#page-22-2) or an [ImplementationDataType](#page-33-0):

[sitionDataPrototypeRef](#page-131-0).[dataPrototype](#page-131-2) shall be used.

For referencing into the inside of a [ImplementationDataType](#page-33-0) it is therefore necessary to use the aggregation [CompositionDataPrototypeRef](#page-131-0).[dataPrototype](#page-131-2) to "get to" the root [DataPrototype](#page-238-0) and **then proceed into the guts of the composite [ImplementationDataType](#page-33-0)** by means of using [CompositionDataProto-](#page-131-0)

**[constr\_1480] Mutual existence of [CompositionDataPrototypeRef](#page-131-0).[elemen](#page-131-3)[tInImplDatatype](#page-131-3) vs. attributes of [CompositionDataPrototypeRef](#page-131-0).[dat](#page-131-2)[aPrototype](#page-131-2)** d If the aggregation [CompositionDataPrototypeRef](#page-131-0).[elementIn-](#page-131-3)

• [CompositionDataPrototypeRef](#page-131-0).[dataPrototype](#page-131-2).[rootDataPrototype](#page-221-0)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

— AUTOSAR CONFIDENTIAL —

[totypeRef](#page-131-0).[dataPrototype](#page-131-2) shall be used.

[ImplDatatype](#page-131-3) exists then the following attributes shall not exist:

**–** If the applicable sub-class of [DataPrototype](#page-238-0) is typed by an [Applica](#page-22-2)[tionDataType](#page-22-2) then the aggregation in the role [CompositionDataPro-](#page-131-0)

**–** If the applicable sub-class of [DataPrototype](#page-238-0) is typed by an [Imple](#page-33-0)[mentationDataType](#page-33-0) then the aggregation in the role [Composition-](#page-131-0)[DataPrototypeRef](#page-131-0).[elementInImplDatatype](#page-131-3) **in addition** to [Compo-](#page-131-0)

• [CompositionDataPrototypeRef](#page-131-0).[dataPrototype](#page-131-2).[contextDataProto-](#page-221-1)

CompositionDataPrototypeRef

ElementInImplementationDatatypeInstanceRef

AtpInstanceRef

+dataPrototype 0..1 +elementInImplDatatype 0..1

**Figure B.1: Modeling of [CompositionDataPrototypeRef](#page-131-0)**

<span id="page-219-0"></span>**[constr\_1481] Usage of [CompositionDataPrototypeRef](#page-131-0) in the** *AUTOSAR adaptive platform* d If [CompositionDataPrototypeRef](#page-131-0) is used in the context of the *AUTOSAR adaptive platform* then the actual [DataPrototypeInSwComponent-](#page-221-2)[TypeInstanceRef](#page-221-2).[targetDataPrototype](#page-221-3) shall be either a [VariableDataPro-](#page-54-2)

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DataPrototypeInSwComponentTypeInstanceRef

[totype](#page-54-2) or an [ArgumentDataPrototype](#page-59-1). c*()*

[type](#page-221-1)

c*()*

> {subsets atpContextElement}

AtpBlueprintable AtpPrototype

+contextPort 1

AtpInstanceRef

0..\* {ordered, subsets

ARElement AtpBlueprint AtpBlueprintable AtpType

ApplicationCompositeElementDataPrototype

+contextDataPrototype

PortPrototype

SwComponentType

{redefines atpBase}

+/base 0..1

«atpDerived»

+port 0..\*

+component

+type 1 {redefines atpType}

«atpVariation,atpSplitable»

DataPrototypeInSwComponentTypeInstanceRef

1 {redefines atpTarget}

CompositionDataPrototypeRef

+dataPrototype 0..1

«isOfType»

DataPrototype

+targetDataPrototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::General

context of a CompositionSwComponentType.

AtpPrototype

atpContextElement} +rootDataPrototype

**Figure B.2: Modeling of [DataPrototypeInSwComponentTypeInstanceRef](#page-221-2)**

*Note* This meta-class represents the ability to refer to an AUTOSAR DataPrototype in the

— AUTOSAR CONFIDENTIAL —

[DataPrototype](#page-238-0) 0..1 iref This attribute shall exist if the InstanceRef points

ApplicationDataType.

**Tags:** atp.Status=draft

to a DataPrototype typed by an

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpPrototype

AutosarDataPrototype

*Class* **CompositionDataPrototypeRef**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base* ARObject

dataProtot ype

221 of 270

0..1 {subsets atpContextElement}

SwComponentPrototype

{ordered, subsets atpContextElement}

+contextComponent 0..\*

0..1 aggr This attribute shall exist if the InstanceRef points to a DataPrototype typed by an ImplementationDataType.

<span id="page-221-2"></span>**Tags:** atp.Status=draft

• refer to a DataPrototype in the context of a CompositionSwComponentType.

0..1 ref **Stereotypes:** atpDerived**Tags:** xml.sequence

• refer to the internal structure of a DataPrototype in the context of a

Offset=10

[PortPrototype](#page-246-0) 1 ref **Tags:** xml.sequenceOffset=30

[DataPrototype](#page-238-0) 1 ref **Tags:** xml.sequenceOffset=60

**Table B.2: DataPrototypeInSwComponentTypeInstanceRef**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

\* ref **Tags:** xml.sequenceOffset=20

\* ref **Tags:** xml.sequenceOffset=50

0..1 ref **Tags:** xml.sequenceOffset=40

**Table B.1: CompositionDataPrototypeRef**

elementInI mplDataty

ElementInImple mentationDataty peInstanceRef

*Class* **DataPrototypeInSwComponentTypeInstanceRef** *Package* M2::AUTOSARTemplates::AdaptivePlatform::General

CompositionSwComponentType.

*Note* This meta-class represents the ability to:

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base* ARObject,AtpInstanceRef

[SwComponentP](#page-251-0)

ApplicationCom positeElementD ataPrototype

[AutosarDataPro](#page-236-2)

[totype](#page-236-2)

[rototype](#page-251-0)

base [SwComponentT](#page-92-0) [ype](#page-92-0)

contextC omponent (ordered)

<span id="page-221-1"></span>contextDat aPrototype (ordered)

contextPor

<span id="page-221-0"></span>rootDataPr ototype

<span id="page-221-3"></span>targetData Prototype

222 of 270

t

pe

*Class* **ArVariableInImplementationDataInstanceRef**

Elements

a primitive).

*Attribute Type Mul. Kind Note*

[Implementation](#page-34-1) [DataTypeEleme](#page-34-1)

[VariableDataPr](#page-54-2)

[Implementation](#page-34-1) [DataTypeEleme](#page-34-1)

<span id="page-222-0"></span>**B.2 Modeling of InstanceRefs**

previous parts of this document.

[ototype](#page-54-2)

[nt](#page-34-1)

*Base* ARObject

[nt](#page-34-1)

contextDat aPrototype (ordered)

portPrototy

rootVariabl eDataProt otype

targetData Prototype

223 of 270

pe

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

VariableDataPrototype which is typed by an ImplementationDatatype.

Note that it shall not be used if the target is the VariableDataPrototype itself (e.g. if its

[PortPrototype](#page-246-0) 0..1 ref This is the port providing/receiving the root of the variable

\* ref This is a context in case there are subelements

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

which the target can be found.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

with explicit types.

**Table B.3: ArVariableInImplementationDataInstanceRef**

This section illustrates the concrete modeling of the instance references used in the

— AUTOSAR CONFIDENTIAL —

1 ref This is a context in case there are subelements

0..1 ref This refers to the variableDataPrototype which is

with explicit types. The reference has to be ordered to properly reflect the nested structure.

typed by the implementationDatatype in which

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Note that this class follows the pattern of an InstanceRef but is not implemented based on the abstract classes because the ImplementationDataType isn't either, especially because ImplementationDataTypeElement isn't derived from AtpPrototype.

*Note* This class represents the ability to navigate into a data element inside of an

«atpVariation,atpSplitable»

AtpBlueprintable AtpPrototype

PortPrototype

atpTarget} +port 0..\*

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpInstanceRef

AtpPrototype SwComponentPrototype

{redefines atpType}

+component

{ordered,

subsets atpContextElement}

\* «isOfType»

+type 1

PortPrototypeInExecutableInstanceRef

+contextComponentPrototype 0..\*

<span id="page-223-0"></span>«instanceRef,atpUriDef»

xml.sequenceOffset=10

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=40

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

+portPrototype

+targetPortPrototype

0..1

1 {redefines

ARElement

**Figure B.3: Modeling of [PortPrototypeInExecutableInstanceRef](#page-223-0)**

base [Executable](#page-89-1) 0..1 ref **Stereotypes:** atpDerived**Tags:** atp.Status=draft

\* ref **Tags:** atp.Status=draft

1 ref **Tags:** atp.Status=draft

**Table B.4: PortPrototypeInExecutableInstanceRef**

— AUTOSAR CONFIDENTIAL —

0..1 +portPrototype

ServiceInstanceToApplicationEndpointMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process::InstanceRefs

[PortPrototype](#page-246-0) 1 ref **Tags:** atp.Status=draft

«atpDerived»

+/base 0..1 {redefines atpBase}

SwComponentType

+contextRootSwComponentPrototype

RootSwComponentPrototype

1 {redefines atpContextElement}

+applicationType

ARElement

*Class* **PortPrototypeInExecutableInstanceRef**

*Attribute Type Mul. Kind Note*

[SwComponentP](#page-251-0)

[RootSwCompon](#page-92-1) [entPrototype](#page-92-1)

*Note* **Tags:** atp.Status=draft *Base* ARObject,AtpInstanceRef

[rototype](#page-251-0)

Executable

0..1 +rootSwComponentPrototype

«isOfType»

1 {redefines atpType}

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

contextC omponent Prototype (ordered)

contextRo otSwComp onentProto type

targetPort Prototype

224 of 270

AtpPrototype Identifiable

> ARElement AtpStructureElement

> > AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

Machine

«atpVariation»

ModeDeclarationGroupPrototype

+machineModeMachine 0..1

+/base 0..1 {redefines atpBase}

> ModeDeclarationGroup + onTransitionValue :PositiveInteger [0..1]

«isOfType»

1 {redefines atpType}

+type

AtpStructureElement Identifiable

+initialMode

+modeDeclaration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process::InstanceRefs

<span id="page-224-0"></span>1..\* «atpVariation»

**Figure B.4: Modeling of [ModeInMachineInstanceRef](#page-224-0)**

base [Machine](#page-179-2) 0..1 ref **Stereotypes:** atpDerived**Tags:** atp.Status=draft

1 ref **Tags:** atp.Status=draft

0..1 ref **Tags:** atp.Status=draft

**Table B.5: ModeInMachineInstanceRef**

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=10

xml.sequenceOffset=20

xml.sequenceOffset=30

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

1

0..1 {redefines atpTarget}

AtpInstanceRef

«atpDerived»

1 {subsets atpContextElement}

+contextModeDeclarationGroupPrototype

ModeInMachineInstanceRef

+machineMode 0..\*

ModeDependentStartupConfig

ModeDeclaration

+targetModeDeclaration

*Class* **ModeInMachineInstanceRef**

[ModeDeclaratio](#page-192-2) [nGroupPrototyp](#page-192-2)

[ModeDeclaratio](#page-121-1)

*Attribute Type Mul. Kind Note*

*Note* **Tags:** atp.Status=draft *Base* ARObject,AtpInstanceRef

[e](#page-192-2)

[n](#page-121-1)

+ value :PositiveInteger [0..1]

+machineMode 0..\*

contextMo deDeclarat ionGroupP rototype

targetMod eDeclarati

225 of 270

on

«instanceRef»

AtpPrototype

SwComponentPrototype

\*

«isOfType»

AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

1

«isOfType»

+applicationType

DiagnosticMapping DiagnosticServiceDataMapping

+mappedApDataElement 0..1

AtpPrototype

«instanceRef»

0..1 +mappedApDataElement

+contextDataPrototype

*Class* **DataPrototypeInExecutableInstanceRef**

*Attribute Type Mul. Kind Note*

[SwComponentP](#page-251-0)

0..\*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DiagnosticMapping

{subsets atpContextElement}

**Figure B.5: Modeling of [DiagnosticServiceDataMapping](#page-105-2) via [DataPrototypeInExe-](#page-225-0)**

base [Executable](#page-89-1) 0..1 ref **Stereotypes:** atpDerived**Tags:** atp.Status=draft

— AUTOSAR CONFIDENTIAL —

\* ref **Tags:** atp.Status=draft

<span id="page-225-0"></span>xml.sequenceOffset=10

xml.sequenceOffset=30

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DataPrototype

**[cutableInstanceRef](#page-225-0)**

contextCo mponent

226 of 270

*Note* **Tags:** atp.Status=draft *Base* ARObject,AtpInstanceRef

[rototype](#page-251-0)

+targetDataPrototype

{redefines atpTarget}

1

ApplicationCompositeElementDataPrototype

ARElement

DataPrototypeInExecutableInstanceRef

+contextRootComponent 1

RootSwComponentPrototype

{subsets atpContextElement}

AtpInstanceRef

0..\*

AtpBlueprintable AtpPrototype

{subsets atpContextElement}

SwComponentType

1

{redefines atpType}

+type

PortPrototype

+contextComponent

{subsets atpContextElement}

1

+port 0..\* «atpVariation,atpSplitable»

+component

+contextPort

Executable

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

> «atpDerived» +/base 0..1

+rootSwComponentPrototype 0..1

+ version :String [0..1]

contextDat aPrototype

contextPor

contextRo otCompon

targetData Prototype

227 of 270

t

ent

ApplicationCom positeElementD ataPrototype

[RootSwCompon](#page-92-1) [entPrototype](#page-92-1)

\* ref **Tags:** atp.Status=draft

1 ref **Tags:** atp.Status=draft

**Table B.6: DataPrototypeInExecutableInstanceRef**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[PortPrototype](#page-246-0) 1 ref **Tags:** atp.Status=draft

[DataPrototype](#page-238-0) 1 ref **Tags:** atp.Status=draft

xml.sequenceOffset=50

xml.sequenceOffset=40

xml.sequenceOffset=20

xml.sequenceOffset=60

> AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

1 {redefines atpType}

«isOfType»

SwComponentType

+applicationType

AdaptiveApplicationSwComponentType

AtpPrototype

«isOfType» +type 1

{redefines atpType}

0..\* +component

«atpVariation,atpSplitable»

AtpInstanceRef

0..\* {subsets atpContextElement}

SwComponentPrototype

0..1 +mappedSwcServiceDependencyInExecutable

**Figure B.6: Modeling of [DiagnosticServiceSwMapping](#page-107-0) via [SwcServiceDependen-](#page-227-0)**

base [Executable](#page-89-1) 0..1 ref **Stereotypes:** atpDerived**Tags:** atp.Status=draft

— AUTOSAR CONFIDENTIAL —

<span id="page-227-0"></span>xml.sequenceOffset=10

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

RootSwComponentPrototype

+contextRootComponent

CompositionSwComponentType ARElement

AtpStructureElement Identifiable ServiceDependency

«instanceRef»

SwcServiceDependencyInExecutableInstanceRef

0..1

+mappedSwcServiceDependencyInExecutable

Executable

{redefines atpBase}

0..1+rootSwComponentPrototype

0..1 {subsets atpContextElement}

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

«atpDerived»

+/base 0..1

SwcServiceDependency

*Attribute Type Mul. Kind Note*

*Class* **SwcServiceDependencyInExecutableInstanceRef**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DiagnosticMapping

+targetSwcServiceDependency

**[cyInExecutableInstanceRef](#page-227-0)**

*Note* **Tags:** atp.Status=draft *Base* ARObject,AtpInstanceRef

1 {redefines atpTarget}

228 of 270

DiagnosticSwMapping DiagnosticServiceSwMapping

+contextComponent

contextCo mponent

contextRo otCompon

targetSwc ServiceDe pendency

229 of 270

ent

[SwComponentP](#page-251-0)

[RootSwCompon](#page-92-1) [entPrototype](#page-92-1)

[SwcServiceDep](#page-108-0)

\* ref **Tags:** atp.Status=draft

0..1 ref **Tags:** atp.Status=draft

1 ref **Tags:** atp.Status=draft

**Table B.7: SwcServiceDependencyInExecutableInstanceRef**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=40

[rototype](#page-251-0)

[endency](#page-108-0)

> AtpPrototype Identifiable

AtomicSwComponentType

«isOfType»

1

ApplicationSwComponentType

SwComponentType

+applicationType

{redefines atpType}

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AtpPrototype

«isOfType»

+type 1

0..\* +component

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

AtpInstanceRef

SwComponentPrototype

0..1 +swcServiceDependencyInExecutable

**Figure B.7: Modeling of [DiagnosticEventPortMapping](#page-111-2) via [SwcServiceDependen-](#page-227-0)**

— AUTOSAR CONFIDENTIAL —

RootSwComponentPrototype

+contextRootComponent 0..1

{subsets atpContextElement}

CompositionSwComponentType ARElement

SwcServiceDependencyInExecutableInstanceRef

+contextComponent

0..\* {subsets atpContextElement}

Executable

0..1 +rootSwComponentPrototype

{redefines atpBase}

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+ version :String [0..1]

«atpDerived»

+swcServiceDependencyInExecutable 0..1

+/base 0..1

AtpStructureElement Identifiable ServiceDependency

«instanceRef»

DiagnosticSwMapping DiagnosticEventPortMapping

SwcServiceDependency

**[cyInExecutableInstanceRef](#page-227-0)**

+targetSwcServiceDependency

1 {redefines atpTarget}

> AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

1

«isOfType»

SwComponentType

+applicationType

{redefines atpType}

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AdaptiveApplicationSwComponentType

AtpPrototype

«isOfType»

+type 1

0..\* +component

«atpVariation,atpSplitable»

AtpInstanceRef

SwComponentPrototype

0..1 +swcServiceDependencyInExecutable

**Figure B.8: Modeling of [DiagnosticOperationCyclePortMapping](#page-113-2) via [SwcSer-](#page-227-0)**

— AUTOSAR CONFIDENTIAL —

RootSwComponentPrototype

+contextRootComponent 0..1

{subsets atpContextElement}

CompositionSwComponentType ARElement

SwcServiceDependencyInExecutableInstanceRef

+contextComponent

Executable

{redefines atpBase}

0..1 +rootSwComponentPrototype

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+swcServiceDependencyInExecutable 0..1

+ version :String [0..1]

«atpDerived»

+/base 0..1

AtpStructureElement Identifiable ServiceDependency

**[viceDependencyInExecutableInstanceRef](#page-227-0)**

«instanceRef»

0..\* {subsets atpContextElement}

DiagnosticSwMapping

DiagnosticOperationCyclePortMapping

SwcServiceDependency

+targetSwcServiceDependency

1 {redefines atpTarget}

> AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

1

«isOfType»

SwComponentType

+applicationType

{redefines atpType}

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

AdaptiveApplicationSwComponentType

AtpPrototype

«isOfType»

+type 1

0..\* +component

AtpInstanceRef

SwComponentPrototype

RootSwComponentPrototype

+contextRootComponent 0..1

{subsets atpContextElement}

CompositionSwComponentType ARElement

«atpVariation,atpSplitable»

SwcServiceDependencyInExecutableInstanceRef

+contextComponent

0..\* {subsets atpContextElement}

Executable

{redefines atpBase}

0..1 +rootSwComponentPrototype

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+swcServiceDependencyInExecutable 0..1

+ version :String [0..1]

«atpDerived»

+/base 0..1

AtpStructureElement Identifiable ServiceDependency

«instanceRef»

0..1 +swcServiceDependencyInExecutable

**Figure B.9: Modeling of [DiagnosticEnableConditionPortMapping](#page-114-0) via [SwcSer-](#page-227-0)**

— AUTOSAR CONFIDENTIAL —

DiagnosticSwMapping

DiagnosticEnableConditionPortMapping

SwcServiceDependency

**[viceDependencyInExecutableInstanceRef](#page-227-0)**

+targetSwcServiceDependency

1 {redefines atpTarget}

«isOfType»

1

AtpPrototype Identifiable

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

SwComponentType

+applicationType

{redefines atpType}

AdaptiveApplicationSwComponentType

AtpPrototype

«isOfType»

+type 1

0..\* +component

AtpInstanceRef

SwComponentPrototype

RootSwComponentPrototype

+contextRootComponent 0..1

{subsets atpContextElement}

CompositionSwComponentType ARElement

«atpVariation,atpSplitable»

SwcServiceDependencyInExecutableInstanceRef

+contextComponent

0..\* {subsets atpContextElement}

Executable

{redefines atpBase}

0..1 +rootSwComponentPrototype

+ buildType :BuildTypeEnum [0..1] + minimumTimerGranularity :TimeValue [0..1]

+swcServiceDependencyInExecutable 0..1

+ version :String [0..1]

«atpDerived»

+/base 0..1

AtpStructureElement Identifiable ServiceDependency

«instanceRef»

0..1 +swcServiceDependencyInExecutable

**Figure B.10: Modeling of [DiagnosticStorageConditionPortMapping](#page-116-0) via [SwcSer-](#page-227-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

DiagnosticSwMapping

DiagnosticStorageConditionPortMapping

SwcServiceDependency

**[viceDependencyInExecutableInstanceRef](#page-227-0)**

+targetSwcServiceDependency

1 {redefines atpTarget}

<span id="page-233-0"></span>**C Mentioned Class Tables**

Element, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

*Class* **ARPackage**

element PackageableEle ment

234 of 270

ARElements.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, Packageable

<span id="page-233-1"></span>**Table C.1: ARElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* AUTOSAR package, allowing to create top level packages to structure the contained

This is an extended version of MSR's SW-SYSTEM.

MultilanguageReferrable, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement, [Identifiable,](#page-242-0)

arPackage [ARPackage](#page-233-1) \* aggr This represents a sub package within an

ARPackages are open sets. This means that in a file based description system multiple files can be used to partially describe the contents of a package.

package hierarchy.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

\* aggr Elements that are part of this package

xml.sequenceOffset=20

ARPackage, thus allowing for an unlimited

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

vh.latestBindingTime=blueprintDerivationTime

directly in the scope of describing specific meta-model semantics.

<span id="page-233-2"></span>element (except for packages of course).

This is the basis for all relative references within the package. The base needs to be selected according to the base attribute within the

ReferenceBase \* aggr This denotes the reference bases for the package.

references.

<span id="page-234-0"></span>**Table C.2: ARPackage**

element. This administration information is to be treated as meta-data such as revision id or state of the file. There are basically four kinds of meta-data

• Revision information covering e.g. revision number, state, release date,

DocRevision \* aggr This allows to denote information about the

language LEnum 0..1 attr This attribute specifies the master language of the

— AUTOSAR CONFIDENTIAL —

changes. Note that this information can be given in general as well as related

current revision of the object. Note that

logged here. The entries shall be sorted

current version is denoted first.

information about previous revisions can also be

descendant by date in order to reflect the history. Therefore the most recent entry representing the

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=50; xml.type Element=false; xml.typeWrapperElement=false

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages

are derived from. In particular in case of inconsistencies, the information in the master

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

language is priority.

**Tags:** xml.sequenceOffset=20

*Note* AdminData represents the ability to express administrative information for an

• The language and/or used languages.

• Document meta-data specific for a company

to a particular company.

*Attribute Type Mul. Kind Note*

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

referenceB

*Class* **AdminData**

*Base* ARObject

docRevisio n (ordered)

235 of 270

*Package* M2::MSR::AsamHdo::AdminData

ase

not represented by the standard model. It can be

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=60; xml.type Element=false; xml.typeWrapperElement=false

provided in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlainText. The content of each entry can be used for illustration of the language. The used language itself depends on

utilized to keep e.g. tool specific data.

0..1 aggr This property specifies the languages which are

the language attribute in the entry.

**Tags:** xml.sequenceOffset=30

<span id="page-235-2"></span>sdg [Sdg](#page-249-0) \* aggr This property allows to keep special data which is

<span id="page-235-0"></span>**Table C.3: AdminData**

*Note* The ApplicationSwComponentType is used to represent the application software.

*Base* [ARElement,](#page-233-2) ARObject, [AtomicSwComponentType,](#page-236-0) AtpBlueprint, AtpBlueprintable,

<span id="page-235-1"></span>**Table C.4: ApplicationSwComponentType**

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

1..\* aggr The value for a single array element. All

**Stereotypes:** atpVariation

structure.

**Table C.5: ArrayValueSpecification**

— AUTOSAR CONFIDENTIAL —

ValueSpecifications aggregated by

ArrayValueSpecification shall have the same

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-248-0) [SwComponentType](#page-92-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Base* ARObject, CompositeValueSpecification, [ValueSpecification](#page-260-1)

usedLangu ages

MultiLanguageP

*Class* **ApplicationSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ArrayValueSpecification**

element (ordered)

236 of 270

*Note* Specifies the values for an array.

[ValueSpecificati](#page-260-1)

[on](#page-260-1)

*Attribute Type Mul. Kind Note*

lainText

*Class* **AssemblySwConnector**

provider AbstractProvide

requester AbstractRequire

<span id="page-236-1"></span>internalBe havior

symbolPro

237 of 270

ps

*Attribute Type Mul. Kind Note*

*Class* **AtomicSwComponentType (abstract)**

[Referrable,](#page-248-0) [SwComponentType](#page-92-0) *Attribute Type Mul. Kind Note*

dPortPrototype

dPortPrototype

SwcInternalBeh

*Class* **AutosarDataPrototype (abstract)**

Referrable, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

type [AutosarDataTyp](#page-237-0) [e](#page-237-0)

avior

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

the context of a CompositionSwComponentType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

decomposed and distributed across multiple ECUs.

*Note* An atomic software component is atomic in the sense that it cannot be further

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable,](#page-248-0) [SwConnector](#page-251-1)

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in

<span id="page-236-0"></span>**Table C.6: AssemblySwConnector**

<span id="page-236-3"></span>0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

«atpSplitable».

Point.shortLabel

[SymbolProps](#page-57-0) 0..1 aggr This represents the SymbolProps for the

<span id="page-236-2"></span>**Table C.7: AtomicSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-238-0) [Identifiable,](#page-242-0) Multilanguage

**Table C.8: AutosarDataPrototype**

— AUTOSAR CONFIDENTIAL —

*Note* Base class for prototypical roles of an AutosarDataType.

0..1 aggr The SwcInternalBehaviors owned by an

AtomicSwComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

1 tref This represents the corresponding data type.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** isOfType

AtomicSwComponentType can be located in a different physical file. Therefore the aggregation is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

vh.latestBindingTime=preCompileTime

*Class* **AutosarDataType (abstract)**

[SwDataDefProp](#page-252-0)

*Package* M2::MSR::AsamHdo::BaseTypes

BaseTypeDefini

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

[s](#page-252-0)

*Class* **BaseType (abstract)**

type.

tion

*Class* **CompuMethod**

<span id="page-237-1"></span>swDataDef Props

<span id="page-237-4"></span>baseType Definition

compuInter nalToPhys

compuPhy sToInternal

238 of 270

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base* [ARElement,](#page-233-2) ARObject, AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

<span id="page-237-2"></span>**Table C.9: AutosarDataType**

*Note* This abstract meta-class represents the ability to specify a platform dependant base

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-237-3"></span>**Table C.10: BaseType**

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

<span id="page-237-0"></span>0..1 aggr The properties of this AutosarDataType.

1 aggr This is the actual definition of the base type.

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

0..1 aggr This property allows to specify data definition

properties which apply on data prototype level.

DiagnosticAccessPermissions that allow for the

meta-class provides properties that are shared among all instances of applicable sub-classes of

The subclasses that affected by this pattern implement references to the applicable "class"-role

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

that substantiate this abstract reference.

which the CompuMethod applies.

unit Unit 0..1 ref This is the physical unit of the Physical values for

<span id="page-238-0"></span>**Table C.11: CompuMethod**

<span id="page-238-1"></span>**Table C.12: DataPrototype**

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm::DiagnosticService::Common

MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, DiagnosticCommonElement, [Identifiable,](#page-242-0)

**Table C.13: DiagnosticServiceInstance**

— AUTOSAR CONFIDENTIAL —

0..1 ref This represents the collection of

execution of the referencing DiagnosticServiceInstance..

DiagnosticServiceInstance.

**Stereotypes:** atpAbstract

0..1 ref This represents the corresponding "class", i.e. this

*Note* This represents a concrete instance of a diagnostic service.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) MultilanguageReferrable,

shall be displayed e.g. in documents or measurement and calibration tools.

displayFor mat

swDataDef Props

accessPer mission

serviceCla

239 of 270

ss

DisplayFormatS

*Class* **DataPrototype (abstract)**

[Referrable](#page-248-0)

[s](#page-252-0)

Service

[SwDataDefProp](#page-252-0)

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticServiceInstance (abstract)**

*Attribute Type Mul. Kind Note*

DiagnosticAcce ssPermission

DiagnosticServi

ceClass

tring

*Class* **EthernetPhysicalChannel**

[NetworkEndpoi](#page-158-1)

*Attribute Type Mul. Kind Note*

vlan VlanConfig 0..1 aggr VLAN Configuration.

for each ISignalToIPduMapping.

contained in the SystemSignalGroup.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

DataTransforma

tion

**Tags:** atp.recommendedPackage=ISignals

Topology

VLAN.

[nt](#page-158-1)

networkEn dpoint

soAdConfi

dataTransf ormation

240 of 270

*Class* **ISignal**

g

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The EthernetPhysicalChannel represents a VLAN or an untagged channel. An

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [PhysicalChannel,](#page-181-0) [Referrable](#page-248-0)

untagged channel is modeled as an EthernetPhysicalChannel without an aggregated

the VLan.

SoAdConfig 0..1 aggr SoAd Configuration for one specific Physical Channel.

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed

ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild configured Com Stack (see ECUC Parameter Mapping).

In case of the SystemSignalGroup an ISignal must be created for each SystemSignal

0..1 ref Optional reference to a DataTransformation which

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

represents the transformer chain that is used to transform the data that shall be placed inside this

**Tags:** atp.Splitkey=dataTransformation, variation

<span id="page-239-0"></span>**Table C.14: EthernetPhysicalChannel**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is sent in different SignalIPdus to multiple receivers.

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

ISignal.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

<span id="page-239-1"></span>\* aggr Collection of NetworkEndpoints that are used in

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

1 attr With the aggregation of SwDataDefProps an

subsequent integrity checks.

the ComSpec are not fulfilled by the

policy can be chosen.

stored in different files.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

0..1 attr This attribute defines whether this iSignal is an

0..1 aggr Optional definition of a ISignal's initValue in case

ISignalProps 0..1 aggr Additional optional ISignal properties that may be

primitive type.

signals.

"InitValue".

length Integer 1 attr Size of the signal in bits. The size needs to be

— AUTOSAR CONFIDENTIAL —

If the policy

ISignal specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well as

"networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in

networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy"

array that results in an UINT8\_N / UINT8\_DYN ComSignalType in the COM configuration or a

the System Description doesn't use a complete Software Component Description (VFB View). This supports the inclusion of legacy system

This value can be used to configure the Signal's

If a full DataMapping exist for the SystemSignal

ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

derived from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length signals.

The ISignal length of zero bits is allowed.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

this information may be available from a configured SenderComSpec and

dataTypeP olicy

iSignalPro

iSignalTyp

241 of 270

ps

e

DataTypePolicy

ISignalTypeEnu

m

initValue [ValueSpecificati](#page-260-1) [on](#page-260-1)

Enum

0..1 aggr Specification of the actual network representation.

The attribute "dataTypePolicy" in the

representation of the ComSpec.

SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from the network

If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the network representation of the ComSpec.

In case that the System Description doesn't use a complete Software Component Description (VFB

View) this element is used to configure "ComSignalDataInvalidValue" and the Data

to be transmitted in the ISignal.

0..1 aggr Defines and enables the ComTimeoutSubstituition

\* aggr A transformer chain consists of an ordered list of

TransformationTechnology class.

TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the

transformers. The ISignal specific configuration properties for each transformer are defined in the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

used.

Semantics.

[SystemSignal](#page-259-0) 1 ref Reference to the System Signal that is supposed

for this ISignal.

<span id="page-241-0"></span>**Table C.15: ISignal**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

disassembled in AUTOSAR COM consists of one or more signals. In case no multiplexing is performed this IPdu is routed to/from the Interface Layer.

*Note* Represents the IPdus handled by Com. The ISignalIPdu assembled and

A maximum of one dynamic length signal per IPdu is allowed.

*Base* ARObject, CollectableElement, FibexElement, IPdu, [Identifiable,](#page-242-0) Multilanguage

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mul. Kind Note*

Referrable, PackageableElement, Pdu, [Referrable](#page-248-0)

The usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder" shall not be

networkRe presentatio nProps

systemSig

timeoutSu bstitutionV alue

transforma tionISignal Props

242 of 270

nal

[SwDataDefProp](#page-252-0)

[ValueSpecificati](#page-260-1)

TransformationI SignalProps

[on](#page-260-1)

*Class* **ISignalIPdu**

[s](#page-252-0)

IPduTiming 0..1 aggr Timing specification for Com IPdus (Transmission

the SignalIPdu.

variable.

Modes). This information is mandatory for the sender in a System Extract. This information may be omitted on receivers in a System Extract.

atpVariation: The timing of a Pdu can vary.

atpVariation: The content of a PDU can be

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=preCompileTime

the data content of one ISignalIPdu (source) is transmitted inside a set of replica ISignalIPdus. These ISignalIPdus (copies) have different Pdu IDs, identical PduCounters, identical data content and are transmitted with the same frequency.

**Tags:** vh.latestBindingTime=preCompileTime

not used areas of an IPDU with this bit-pattern. This attribute is mandatory to avoid undefined behavior. This byte-pattern will be repeated

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr An included Pdu counter is used to ensure that a sequence of Pdus is maintained.

0..1 aggr Pdu Replication is a form of redundancy where

**Tags:** vh.latestBindingTime=postBuild

\* aggr Definition of SignalToIPduMappings included in

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

Integer 1 attr AUTOSAR COM and AUTOSAR IPDUM are filling

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

<span id="page-242-0"></span>**Table C.16: ISignalIPdu**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

— AUTOSAR CONFIDENTIAL —

throughout the IPdu.

iPduTiming Specificati

iSignalToP duMapping

pduCounte

pduReplica

unusedBit Pattern

243 of 270

r

tion

ISignalToIPduM

SignalIPduCoun

SignalIPduRepli

apping

ter

cation

*Class* **Identifiable (abstract)**

contain Identifiables.

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-248-0)

on

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-243-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData [AdminData](#page-234-0) 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

applicability of constraints.

identifiable object.

desc MultiLanguage

introductio

244 of 270

n

aph

OverviewParagr

Documentation

Block

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

AdaptiveModuleInstantiation is executed.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Tags:** atp.Status=draft

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-244-0"></span>**Table C.17: Identifiable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptiveModuleImplementation *Note* This meta-class defines the abstract attributes for the configuration of an adaptive

*Base* ARObject, [AdaptiveModuleInstantiation,](#page-195-1) [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table C.18: NonOsModuleInstantiation**

— AUTOSAR CONFIDENTIAL —

<span id="page-244-1"></span>process [Process](#page-118-0) 0..1 ref Reference to the process where the

*Class* **NonOsModuleInstantiation (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[Referrable](#page-248-0)

245 of 270

autosar module other than the OS module.

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

uuid String 0..1 attr The purpose of this attribute is to provide a

*Class* **PPortComSpec (abstract)**

*Base* ARObject

*Class* **PPortPrototype**

*Class* **PortInterface (abstract)**

[Referrable](#page-248-0)

software component.

*Attribute Type Mul. Kind Note* – – – – –

providedInt erface

246 of 270

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base* ARObject, AbstractProvidedPortPrototype, AtpBlueprintable, AtpFeature, Atp

*Note* Component port providing a certain port interface.

sender-receiver communication patterns.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Note* Communication attributes of a provided PortPrototype. This class will contain

<span id="page-245-1"></span>**Table C.19: PPortComSpec**

Prototype, [Identifiable,](#page-242-0) MultilanguageReferrable, [PortPrototype,](#page-246-0) [Referrable](#page-248-0)

**Stereotypes:** isOfType

[PortInterface](#page-245-0) 1 tref The interface that this port provides.

<span id="page-245-0"></span>**Table C.20: PPortPrototype**

*Note* Abstract base class for an interface that is either provided or required by a port of a

**Table C.21: PortInterface**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement,

*Base* [ARElement,](#page-233-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

<span id="page-245-2"></span>attributes that are valid for all kinds of provide ports, independent of client-server or

*Class* **PortInterfaceToDataTypeMapping**

Mappings

[ngSet](#page-62-0)

[DataTypeMappi](#page-62-0)

*Class* **PortPrototype (abstract)**

dataTypeM appingSet

portInterfa

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

247 of 270

n

tion

on

ce

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

the scope of a single PortInterface.

the level of ImplementationDataType.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to associate a PortInterface with a

DataTypeMappingSet. This association is needed for the generation of header files in

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceToDataType

[PortInterface](#page-245-0) 1 ref This represents the reference to the applicable PortInterface

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

— AUTOSAR CONFIDENTIAL —

\* aggr Annotations on this non voilatile data port.

<span id="page-246-0"></span>**Table C.22: PortInterfaceToDataTypeMapping**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) Multilanguage

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, [Referrable](#page-248-0) *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

otation

n

ation

otation

1..\* ref This represents the reference to the applicable

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

Comment=Reserved for adaptive platform

Comment=Reserved for adaptive platform

dataTypemappingSet

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

<span id="page-247-2"></span>**Table C.23: PortPrototype**

*Base* ARObject, AbstractServiceInstance, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

priority PositiveInteger 0..1 attr Priority defined per provided ServiceInstance.

EventHandler \* aggr Collection of event callback configurations.

SdServerConfig 0..1 aggr Service Discovery Server configuration.

<span id="page-247-1"></span>**Table C.24: ProvidedServiceInstance**

**Table C.25: RPortComSpec**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

sender-receiver communication patterns.

*Attribute Type Mul. Kind Note* – – – – –

*Note* Communication attributes of a required PortPrototype. This class will contain

PositiveInteger 0..1 attr Instance identifier. Can be used for e.g. service

PositiveInteger 0..1 attr Service ID. Shall be unique within one system to

attributes that are valid for all kinds of require-ports, independent of client-server or

allow service discovery.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* Service instances that are provided by the ECU that is connected via the ApplicationEndpoint to a CommunicationConnector.

0..1 aggr This attribute allows for the definition of further

sender/receiver communication.

qualification of the semantics of a PortPrototype.

discovery to identify the instance of the service.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

parameter PortAnnota

<span id="page-247-0"></span>portPrototy peProps

senderRec eiverAnnot ation

triggerPort Annotation

EventHand

instanceId entifier

sdServerC onfig

serviceIde ntifier

248 of 270

ler

ParameterPortA nnotation

[PortPrototypePr](#page-81-0)

SenderReceiver Annotation

TriggerPortAnn

*Class* **ProvidedServiceInstance**

*Class* **RPortComSpec (abstract)**

*Base* ARObject

*Attribute Type Mul. Kind Note*

Topology

otation

[ops](#page-81-0)

tion

*Class* **RPortPrototype**

requiredInt erface

field (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractRequiredPortPrototype, AtpBlueprintable, AtpFeature, Atp

<span id="page-248-3"></span>Prototype, [Identifiable,](#page-242-0) MultilanguageReferrable, [PortPrototype,](#page-246-0) [Referrable](#page-248-0)

<span id="page-248-1"></span>**Table C.26: RPortPrototype**

[PortInterface](#page-245-0) 1 tref The interface that this port requires, i.e. the port

shortNames.

<span id="page-248-0"></span>**Table C.27: RecordValueSpecification**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-248-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

— AUTOSAR CONFIDENTIAL —

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

**Stereotypes:** atpVariation

**Stereotypes:** isOfType

1..\* aggr The value for a single record field. This could also

data type using the shortName of the

data type matches the structure of the ValueSpecification indepenently of the

be mapped explicitly to a record element of the

ValueSpecification. But this would introduce a relationship to the data type that is too strong. As of now, it is only important that the structure of the

**Tags:** vh.latestBindingTime=preCompileTime

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

xml.sequenceOffset=-100

interface.

depends on another port providing the specified

*Note* Component port requiring a certain port interface.

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Base* ARObject, CompositeValueSpecification, [ValueSpecification](#page-260-1)

*Attribute Type Mul. Kind Note*

*Class* **RecordValueSpecification**

*Note* Specifies the values for a record.

[ValueSpecificati](#page-260-1)

[on](#page-260-1)

*Class* **Referrable (abstract)**

*Base* ARObject

249 of 270

namespace borders).

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

**Table C.28: Referrable**

gid NameToken 1 attr This attributes specifies an identifier. Gid comes

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in

**Table C.29: Sd**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not explicitly modeled in the meta-model.

— AUTOSAR CONFIDENTIAL —

element.

**Tags:** xml.attribute=true

1 attr This is the value of the special data.

WrapperElement=false

as declared by W3C.

xml.nsPrefix=xml

<span id="page-249-0"></span>Sdg can have various contents as defined by sdgContentsType. Special Data should only be used moderately since all elements should be defined in the meta-model.

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdgCaption is available, it is possible to establish a reference to the

*Note* This class represents a primitive element in a special data group.

composed of several shortNameFragments.

from the SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the same as the name of an XML -

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.typeElement=false; xml.type

that element, white space should be preserved by applications. It is defined according to xml:space

**Tags:** xml.attribute=true; xml.attributeRef=true; xml.enforceMinMultiplicity=true; xml.name=space;

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

shortName Fragment

<span id="page-249-1"></span>*Class* **Sd**

*Base* ARObject

value VerbatimStringP lain

*Class* **Sdg**

*Base* ARObject

250 of 270

*Package* M2::MSR::AsamHdo::SpecialData

sdg structure.

*Attribute Type Mul. Kind Note*

ShortNameFrag

*Package* M2::MSR::AsamHdo::SpecialData

*Attribute Type Mul. Kind Note*

ment

from the SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the same as the name of an XML -

Identifiable to the sdg. By this, a shortName etc.

gid NameToken 1 attr This attributes specifies an identifier. Gid comes

sdgCaptio

sdgCaptio nRef

sdgConten tsType

251 of 270

*Class* **ServiceNeeds (abstract)**

n

element.

SdgCaption 0..1 ref This association allows to reuse an already

SdgContents 0..1 aggr This is the content of the Sdg.

<span id="page-250-1"></span>**Table C.30: Sdg**

*Note* This expresses the abstract needs that a Software Component or Basic Software

Module has on the configuration of an AUTOSAR Service to which it will be

<span id="page-250-0"></span>**Table C.31: ServiceNeeds**

Instances of this class are only to be created in ECU Configuration phase for the

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

connected. "Abstract needs" means that the model abstracts from the Configuration

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Parameters of the underlying Basic Software. *Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-248-0) [SwComponentType](#page-92-0)

specific purpose of the service configuration.

*Note* ServiceSwComponentType is used for configuring services for a given ECU.

*Base* [ARElement,](#page-233-2) ARObject, [AtomicSwComponentType,](#page-236-0) AtpBlueprint, AtpBlueprintable,

**Table C.32: ServiceSwComponentType**

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ServiceSwComponentType**

SdgCaption 0..1 aggr This aggregation allows to assign the properties of

existing caption.

xml.sequenceOffset=25

**Tags:** xml.attribute=true

can be assigned to the Sdg.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.name=SDG-CAPTION-REF;

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Class* **SwComponentPrototype**

[Referrable](#page-248-0)

*Class* **SwConnector (abstract)**

type [SwComponentT](#page-92-0) [ype](#page-92-0)

mapping PortInterfaceMa pping

252 of 270

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

MultilanguageReferrable, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

allow references from the system constraint template. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-242-0)

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-251-0"></span>1 tref Type of the instance.

<span id="page-251-1"></span>**Table C.33: SwComponentPrototype**

*Note* The base class for connectors between ports. Connectors have to be identifiable to

**Table C.34: SwConnector**

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** isOfType

0..1 ref Reference to a PortInterfaceMapping specifying

the ConnectorPrototype.

the mapping of unequal named PortInterface elements of the two different PortInterfaces typing the two PortPrototypes which are referenced by

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

<span id="page-252-1"></span>additionalN ativeType Qualifier

253 of 270

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

<span id="page-252-2"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-252-3"></span>baseType [SwBaseType](#page-48-1) 0..1 ref Base type associated with the containing data

object.

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-252-0"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

[CompuMethod](#page-237-3) 0..1 ref Computation method associated with the

<span id="page-253-1"></span>dataConstr DataConstr 0..1 ref Data constraint for this data object.

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

SwAddrMethod 0..1 ref Addressing method related to this data object. Via

<span id="page-253-5"></span>stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

and calibration system.

0..1 ref This association denotes the

rendered e.g. in documents or in a measurement

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

<span id="page-253-0"></span>compuMet hod

<span id="page-253-2"></span>displayFor mat

<span id="page-253-3"></span>implement ationDataT

<span id="page-253-4"></span>invalidValu

<span id="page-253-6"></span>swAddrMet

hod

254 of 270

e

ype

DisplayFormatS

[Implementation](#page-33-0) [DataType](#page-33-0)

[ValueSpecificati](#page-260-1)

[on](#page-260-1)

tring

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

0..1 aggr This specifies the properties of the axes in case of

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

**Tags:** xml.sequenceOffset=220; xml.type

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

for this data object.

calibration parameters.

process.

Element=false

to bit objects.

Element=false

— AUTOSAR CONFIDENTIAL —

<span id="page-254-0"></span>swAlignme

<span id="page-254-1"></span>swBitRepr esentation

<span id="page-254-2"></span>swCalibrati onAccess

<span id="page-254-3"></span>swCalprm AxisSet

<span id="page-254-4"></span>swCompari sonVariabl

<span id="page-254-5"></span>swDataDe pendency

<span id="page-254-6"></span>swHostVar iable

<span id="page-254-7"></span>swImplPoli

255 of 270

cy

e

SwBitRepresent

SwCalibrationA ccessEnum

SwCalprmAxisS

SwVariableRefP

SwDataDepend

SwVariableRefP

SwImplPolicyEn

ation

et

roxy

ency

roxy

um

nt

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

objects do not appear in the memory, their derivation is much more dependent on other

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

**Tags:** xml.sequenceOffset=250

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

<span id="page-255-3"></span>swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

— AUTOSAR CONFIDENTIAL —

the design process.

<span id="page-255-1"></span>swIntende dResolutio

<span id="page-255-2"></span>swInterpol ationMetho

<span id="page-255-4"></span>swPointerT argetProps

<span id="page-255-0"></span>swRecordL ayout

<span id="page-255-5"></span>swRefresh Timing

256 of 270

[SwPointerTarge](#page-256-6)

[SwRecordLayo](#page-257-1)

Multidimensiona

[tProps](#page-256-6)

[ut](#page-257-1)

lTime

d

n

[SwTextProps](#page-24-1) 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

<span id="page-256-2"></span>unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-256-6"></span>**Table C.35: SwDataDefProps**

*Note* This element defines, that the data object (which is specified by the aggregating

target which is either a data description or a function signature.

This corresponds to a pointer in the C-language.

element) contains a reference to another data object or to a function in the CPU code.

The attributes of this element describe the category and the detailed properties of the

other function.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced BswModuleEntry serves as the

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

0..1 aggr The properties of the target data type.

signature of a function pointer definition. Primary use case: function pointer passed as argument to

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

0..1 ref The referenced ApplicationPrimitiveDataType

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

<span id="page-256-0"></span>swTextPro

<span id="page-256-1"></span>swValueBl ockSize

<span id="page-256-3"></span>valueAxisD ataType

[ApplicationPrimi](#page-24-0) [tiveDataType](#page-24-0)

*Class* **SwPointerTargetProps**

*Base* ARObject

y

[s](#page-252-0)

<span id="page-256-5"></span>functionPoi nterSignat ure

<span id="page-256-4"></span>swDataDef Props

257 of 270

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mul. Kind Note*

BswModuleEntr

[SwDataDefProp](#page-252-0)

ps

• In case of a data pointer, it shall specify the

currently no categories for BswModuleEntry

category of the referenced data.

are defined it will be empty.

**Tags:** xml.sequenceOffset=5

1 aggr This is the top level record layout group.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

• In case of a function pointer, it could be used to denote the category of the referenced BswModuleEntry. Since

Identifier 0..1 attr This specifies the category of the target:

<span id="page-257-1"></span>**Table C.36: SwPointerTargetProps**

*Note* Defines how the data objects (variables, calibration parameters etc.) are to be stored

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

<span id="page-257-0"></span>**Table C.37: SwRecordLayout**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping

*Base* [ARElement,](#page-233-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

— AUTOSAR CONFIDENTIAL —

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX

Element, [Identifiable,](#page-242-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-248-0)

\* ref Set of Client Identifiers that are used for inter-ECU client-server communication in the System.

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

in the ECU memory. As an example, this definition specifies the sequence of axis points in the ECU memory. Iterations through axis values are stored within the

targetCate gory

swRecordL ayoutGrou

clientIdDefi nitionSet

258 of 270

*Class* **System**

p

*Class* **SwRecordLayout**

*Package* M2::MSR::DataDictionary::RecordLayout

sub-elements swRecordLayoutGroup.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mul. Kind Note*

ClientIdDefinitio

nSet

SwRecordLayo utGroup

Constraints.

**Tags:** atp.recommendedPackage=SwRecordLayouts

description specifying Communication and Topology.

**Tags:** atp.recommendedPackage=Systems

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in

ContainerIPdus.

FibexElement \* ref Reference to ASAM FIBEX elements specifying

Element.

0..1 attr Version number of the Ecu Extract.

Communication and Topology.

All Fibex Elements used within a System

all FibexElements can be optional.

**Tags:** vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

address space for the routing of messages.

SW components to ECUs, mapping of data elements to signals, and mapping constraints).

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of SystemMapping can be provided by several parties using different names for the

This element is not required when the System description is used for a network-only use-case.

the partial networking request release information vector that is defined in bytes as an index starting

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

information vector (in bytes).

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

Point.shortLabel

SystemMapping.

Point.shortLabel

PositiveInteger 0..1 attr Length of the partial networking request release

PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of

with 0.

— AUTOSAR CONFIDENTIAL —

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of

Description shall be referenced from the System

atpVariation: In order to describe a product-line,

containerI PduHeade rByteOrder

ecuExtract Version

fibexEleme

j1939Shar edAddress Cluster

pncVector Length

pncVector Offset

259 of 270

nt

RevisionLabelSt

J1939SharedAd dressCluster

ring

0..1 aggr Aggregation of the root software composition,

a network-only use-case.

can vary.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=-10

1 attr Version number of the System Description.

Chapter \* aggr Possibility to provide additional documentation

chapters.

<span id="page-259-0"></span>**Table C.38: System**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* The system signal represents the communication system's view of data exchanged

*Base* [ARElement,](#page-233-2) ARObject, CollectableElement, [Identifiable,](#page-242-0) MultilanguageReferrable,

**Table C.39: SystemSignal**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=SystemSignals

between SW components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and received by connected SW

Boolean 1 attr The length of dynamic length signals is variable in

ISignal element).

0..1 aggr Specification of the physical representation.

containing all software components in the System in a hierarchical structure. This element is not required when the System description is used for

atpVariation: The RootSwCompositionPrototype

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

while defining the System. The System documentation can be composed of several

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

rootSoftwa reComposi

systemDoc umentation

systemVer sion

dynamicLe ngth

physicalPr ops

260 of 270

RootSwCompos itionPrototype

RevisionLabelSt

component instances.

PackageableElement, [Referrable](#page-248-0)

*Attribute Type Mul. Kind Note*

[SwDataDefProp](#page-252-0)

[s](#page-252-0)

ring

*Class* **SystemSignal**

tion

*Class* **TransformationProps (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Enumeration* **TransportLayerProtocolEnum**

<span id="page-260-4"></span>tcp Transmission control protocol

*Class* **ValueSpecification (abstract)**

*Attribute Type Mul. Kind Note*

object.

*Base* ARObject

261 of 270

<span id="page-260-3"></span>udp User datagram protocol

*Literal Description*

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, [Identifiable,](#page-242-0) MultilanguageReferrable, [Referrable](#page-248-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This enumeration allows to choose a TCP/IP transport layer protocol.

*Note* This meta-class represents a abstract base class for transformation settings.

<span id="page-260-5"></span><span id="page-260-2"></span>**Table C.40: TransformationProps**

<span id="page-260-1"></span>**Table C.41: TransportLayerProtocolEnum**

*Note* Base class for expressions leading to a value which can be used to initialize a data

shortLabel Identifier 0..1 attr This can be used to identify particular value

<span id="page-260-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**Table C.42: ValueSpecification**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

— AUTOSAR CONFIDENTIAL —

specifications for human readers, for example

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

elements of a record type.

<span id="page-261-0"></span>**D.1 Constraint History of this Document according to the original**

[SwDataDefProps](#page-252-0) applicable to [ImplementationDataType](#page-33-0)s exclusive to the

[SwDataDefProps](#page-252-0) applicable to [ApplicationDataType](#page-22-2)s exclusive to the

Mutual existence of [CompositionDataPrototypeRef](#page-131-0).[elementInImpl-](#page-131-3)[Datatype](#page-131-3) vs. attributes of [CompositionDataPrototypeRef](#page-131-0).[dataPrototype](#page-131-2)

Number of [subElement](#page-33-1)s of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSO-](#page-43-1)

Uniqueness of [ApplicationAssocMapValueSpecification](#page-30-1).[mapElement-](#page-30-2)

Allowed value of [category](#page-243-0) for reference [AdaptiveModuleInstantia-](#page-195-1)

[SwComponentType](#page-92-0) referenced as [Executable](#page-89-1).[rootSwComponentProto-](#page-89-2)

[ArgumentDataPrototype](#page-59-1) referenced in the role [ApplicationError](#page-59-0).[errorCon-](#page-59-3)

[DiagnosticServiceDataMapping](#page-105-2).[mappedApDataElement](#page-105-4) shall only refer to

Target [SwcServiceDependency](#page-108-0) of [DiagnosticServiceSwMap-](#page-107-0)

Target [SwcServiceDependency](#page-108-0) of [DiagnosticEventPortMapping](#page-111-2).[swcSer-](#page-111-4)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**version of the Document**

[\[constr\\_1473\]](#page-79-4) No support for PRPortPrototype

*AUTOSAR adaptive platform*

*AUTOSAR adaptive platform*

[\[constr\\_1483\]](#page-52-1) Applicability of a [ServiceInterface](#page-53-1)

[CIATIVE\\_MAP](#page-43-1)

[Tuple](#page-30-2).[key](#page-30-3)

[text](#page-59-3) [\[constr\\_1494\]](#page-53-6) Initial value for [event](#page-53-2) [\[constr\\_1495\]](#page-54-7) Initial value for [field](#page-53-3)

[\[constr\\_1491\]](#page-58-2) Reference to [ApplicationError](#page-59-0)

[tion](#page-195-1).process.[executable](#page-118-1)

[type](#page-89-2).[applicationType](#page-92-2)

specific sub-classes of [DataPrototype](#page-238-0) [\[constr\\_1497\]](#page-124-2) Attribute [optionKind](#page-124-1) set to [commandLineSimpleForm](#page-124-4)

[viceDependencyInExecutable](#page-111-4)

[\[constr\\_1475\]](#page-35-2) [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) is limited [\[constr\\_1476\]](#page-37-5) [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2) is limited

[\[constr\\_1477\]](#page-43-2) [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIATIVE\\_MAP](#page-43-1) is limited

[\[constr\\_1479\]](#page-32-2) No support for certain values of [ImplementationDataType](#page-33-0).[category](#page-243-0)

[\[constr\\_1482\]](#page-70-0) Mapping of service interfaces vs. mapping of service interface elements

[\[constr\\_1484\]](#page-126-1) Applicability of [ModeDependentStartupConfig](#page-120-1).[executionDependency](#page-120-4) [\[constr\\_1485\]](#page-36-1) No [subElement](#page-33-1) for [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) [\[constr\\_1486\]](#page-36-2) [ImplementationDataType](#page-33-0) of [category](#page-243-0) [STRING](#page-35-1) and [SwBaseType](#page-48-1)

[\[constr\\_1481\]](#page-219-0) Usage of [CompositionDataPrototypeRef](#page-131-0) in the *AUTOSAR adaptive platform*

[\[constr\\_1488\]](#page-28-2) Initialization of a [DataPrototype](#page-238-0) typed by an [ApplicationAssocMapDataType](#page-27-0)

[\[constr\\_1498\]](#page-124-3) Attribute [optionKind](#page-124-1) set to [commandLineShortForm](#page-124-8) or [commandLineLongForm](#page-124-9)

— AUTOSAR CONFIDENTIAL —

[ping](#page-107-0).[mappedSwcServiceDependencyInExecutable](#page-108-1)

<span id="page-261-1"></span>**D.1.1 Created Constraints**

**Number Heading**

[\[constr\\_1474\]](#page-46-2)

[\[constr\\_1478\]](#page-30-5)

[\[constr\\_1480\]](#page-218-2)

[\[constr\\_1487\]](#page-43-3)

[\[constr\\_1489\]](#page-29-0)

[\[constr\\_1490\]](#page-195-3)

[\[constr\\_1492\]](#page-90-1)

[\[constr\\_1493\]](#page-59-5)

[\[constr\\_1496\]](#page-104-0)

[\[constr\\_1499\]](#page-107-2)

[\[constr\\_1500\]](#page-109-2)

Target [SwcServiceDependency](#page-108-0) of [DiagnosticOperationCyclePortMap-](#page-113-2)

Target [SwcServiceDependency](#page-108-0) of [DiagnosticEnableConditionPortMap-](#page-114-0)

Target [SwcServiceDependency](#page-108-0) of [DiagnosticStorageConditionPortMap-](#page-116-0)

Number of [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that refer to the same [Mod-](#page-121-1)

Number of [Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that do not refer to a [Mod-](#page-121-1)

[BaseTypeDirectDefinition](#page-48-2).[nativeDeclaration](#page-49-1) shall not be set to the value

Usage of [ServiceInstancePortConfig](#page-161-1) defined for a [ProvidedSomeipServi-](#page-153-1)

[SomeipServiceInstanceToMachineMapping](#page-143-1).[portConfig](#page-143-2) aggregation restric-

Usage of [ServiceInstancePortConfig](#page-161-1) defined for a [RequiredSomeipServi-](#page-170-1)

[SomeipServiceInstanceToMachineMapping](#page-143-1) only supports a single Address

[SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) setting to [udp](#page-260-3) and the impact on [Provided-](#page-153-1)

[SomeipEvent](#page-140-2).[transportProtocol](#page-140-4) setting to [tcp](#page-260-4) and the impact on [Provided-](#page-153-1)

[SomeipMethod](#page-142-1).[transportProtocol](#page-142-2) setting to [udp](#page-260-3) and the impact on [Provid-](#page-153-1)

[SomeipMethod](#page-142-1).[transportProtocol](#page-142-2) setting to [tcp](#page-260-4) and the impact on [Provid-](#page-153-1)

Consistent value of [category](#page-243-0) for [AdaptiveAutosarApplication](#page-87-2)s referencing

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

— AUTOSAR CONFIDENTIAL —

[\[constr\\_1507\]](#page-61-0) PortInterfaceToDatatypeMapping is only applicable to [ServiceInterface](#page-53-1)

[\[constr\\_3303\]](#page-138-7) ANY not allowed for [SomeipServiceInterface](#page-138-1).[serviceInterfaceVersion](#page-138-4)

[\[constr\\_3304\]](#page-138-8) Value of attribute [SomeipEventGroup](#page-139-2).[eventGroupId](#page-139-3) shall be unique

[ping](#page-113-2).[swcServiceDependencyInExecutable](#page-113-4)

[ping](#page-114-0).[swcServiceDependencyInExecutable](#page-115-3)

[ping](#page-116-0).[swcServiceDependencyInExecutable](#page-116-3)

[\[constr\\_3320\]](#page-183-0) Aggregation of [CommunicationConnector](#page-156-0) by [Machine](#page-179-2)

[\[constr\\_3288\]](#page-157-4) IP configuration restriction for [unicastNetworkEndpoint](#page-157-2)s

[\[constr\\_3287\]](#page-154-5) Mandatory information of a [ProvidedSomeipServiceInstance](#page-153-1)

[\[constr\\_3293\]](#page-170-6) Mandatory information of a [RequiredSomeipServiceInstance](#page-170-1)

[\[constr\\_3300\]](#page-134-4) Allowed [ServiceMethodDeployment](#page-135-2).[method](#page-135-3) references [\[constr\\_3301\]](#page-134-5) Allowed [ServiceEventDeployment](#page-135-1).[event](#page-135-4) references [\[constr\\_3302\]](#page-135-5) Allowed [ServiceFieldDeployment](#page-136-1).[field](#page-136-2) references

[\[constr\\_3305\]](#page-139-5) Value of attribute [SomeipEvent](#page-140-2).[eventId](#page-140-3) shall be unique [\[constr\\_3306\]](#page-140-7) Value of attribute [SomeipMethod](#page-142-1).[methodId](#page-142-0) shall be unique

[SomeipServiceInstance](#page-153-1)s

[SomeipServiceInstance](#page-153-1)s

[edSomeipServiceInstance](#page-153-1)s

[edSomeipServiceInstance](#page-153-1)s

an [Executable](#page-89-1)

[\[constr\\_3320\]](#page-183-0) Aggregation of [CommunicationConnector](#page-156-0) by [Machine](#page-179-2) [\[constr\\_3349\]](#page-25-3) Usage of [ApplicationAssocMapDataType](#page-27-0) is limited

[\[constr\\_3351\]](#page-140-8) SOME/IP segmentation allowed for udp [SomeipEvent](#page-140-2)s [\[constr\\_3352\]](#page-141-5) SOME/IP segmentation allowed for udp [SomeipMethod](#page-142-1)s

**Number Heading**

[eDeclaration](#page-121-1)

[eDeclaration](#page-121-1)

[ceInstance](#page-153-1)

[ceInstance](#page-170-1)

enum

tion

Family

[\[constr\\_1501\]](#page-112-1)

[\[constr\\_1502\]](#page-114-2)

[\[constr\\_1503\]](#page-116-4)

[\[constr\\_1504\]](#page-119-3)

[\[constr\\_1505\]](#page-120-3)

[\[constr\\_1508\]](#page-50-3)

[\[constr\\_3290\]](#page-161-2)

[\[constr\\_3291\]](#page-150-3)

[\[constr\\_3296\]](#page-172-3)

[\[constr\\_3297\]](#page-150-4)

[\[constr\\_3307\]](#page-139-6)

[\[constr\\_3308\]](#page-139-7)

[\[constr\\_3309\]](#page-141-3)

[\[constr\\_3310\]](#page-141-4)

[\[constr\\_3350\]](#page-127-1)

Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeOfArrayLength-](#page-98-2)

Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeOf-](#page-98-3)

Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeOfUnionLength-](#page-98-4)

Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[sizeOfUnionTypeSe-](#page-98-5)

Usage of [PortPrototype](#page-246-0) and [TransportLayerIndependentInstanceId](#page-86-0) to

[RPortPrototypeProps](#page-81-1) are related only to [TransportLayerIndependentIn-](#page-86-0)

The definition of the namespace of a [ServiceInterface](#page-53-1) may follow a hier-

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[\[constr\\_3356\]](#page-130-5) Restriction in usage of [ApSomeipTransformationProps](#page-98-1).[alignment](#page-98-6)

[stanceId](#page-86-0)s representing a consumer Service Instance.

**Table D.1: Added Constraints in original version**

define the same Service Instance is not allowed. [\[constr\\_3359\]](#page-80-3) [RPortPrototypeProps](#page-81-1) are related only to [RPortPrototype](#page-248-3)s.

**Number Heading**

[Field](#page-98-2)

[Field](#page-98-4)

<span id="page-263-0"></span>**D.1.2 Created Specification Items**

**Number Heading**

[\[TPS\\_MANI\\_01005\]](#page-56-2)

264 of 270

[lectorField](#page-98-5)

[StructLengthField](#page-98-3)

[\[constr\\_3361\]](#page-127-2) Selective definition of serialization settings. [\[constr\\_3362\]](#page-144-5) [SomeipEvent](#page-140-2)s aggregated by a [SomeipField](#page-144-1) [\[constr\\_3363\]](#page-144-6) [SomeipMethod](#page-142-1)s aggregated by a [SomeipField](#page-144-1)

[\[TPS\\_MANI\\_01000\]](#page-15-4) Definition of the term [Manifest](#page-15-6) [\[TPS\\_MANI\\_01001\]](#page-51-2) Meaning of [ServiceInterface](#page-53-1)

[\[TPS\\_MANI\\_01002\]](#page-64-0) Semantics of a [ServiceInterfaceMapping](#page-67-1)

[\[TPS\\_MANI\\_01004\]](#page-56-1) Semantics of [ServiceInterface](#page-53-1).[namespace](#page-53-7)

[\[TPS\\_MANI\\_01008\]](#page-87-1) Semantics of [AdaptiveAutosarApplication](#page-87-2)

[\[TPS\\_MANI\\_01010\]](#page-89-0) Root element for a hierarchical software-component

[\[TPS\\_MANI\\_01012\]](#page-119-1) Formal modeling of application startup behavior

[\[TPS\\_MANI\\_01014\]](#page-122-0) Semantics of meta-class [StartupConfigSet](#page-122-2) [\[TPS\\_MANI\\_01015\]](#page-123-0) Semantics of meta-class [StartupOption](#page-124-0)

[\[TPS\\_MANI\\_01016\]](#page-25-1) Category of [ApplicationAssocMapDataType](#page-27-0) [\[TPS\\_MANI\\_01017\]](#page-125-0) Relation of startup configuration to resource groups [\[TPS\\_MANI\\_01018\]](#page-37-1) [ImplementationDataType](#page-33-0) of [category](#page-243-0) VECTOR

[\[TPS\\_MANI\\_01006\]](#page-56-3) Ordered definition of [ServiceInterface](#page-53-1).[namespace](#page-53-7) [\[TPS\\_MANI\\_01007\]](#page-55-1) Service-oriented **communication** and service **discovery**

archical pattern

[\[TPS\\_MANI\\_01003\]](#page-67-0) Limitations of the applicability of [ServiceInterfaceMapping](#page-67-1)

[\[TPS\\_MANI\\_01009\]](#page-88-0) Standardized values of [AdaptiveAutosarApplication](#page-87-2).[category](#page-243-0)

[\[TPS\\_MANI\\_01011\]](#page-117-2) Connection between application design and application deployment

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_MANI\\_01013\]](#page-121-0) Semantics of meta-class [ModeDependentStartupConfig](#page-120-1)

[\[constr\\_3353\]](#page-129-3)

[\[constr\\_3354\]](#page-129-4)

[\[constr\\_3355\]](#page-130-4)

[\[constr\\_3357\]](#page-130-6)

[\[constr\\_3358\]](#page-85-2)

[\[constr\\_3360\]](#page-86-3)

[Manifest](#page-15-6) content may apply to different aspects of the *AUTOSAR adaptive*

Definition of a rectangular [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VEC-](#page-37-2)

Structure of an [ImplementationDataType](#page-33-0) of [category](#page-243-0) [ASSOCIA-](#page-43-1)

[Process](#page-118-0).[modeDependentStartupConfig](#page-118-3) that does not refer to a [Mod-](#page-121-1)

Existence of [SwRecordLayout](#page-257-1) for an [ApplicationPrimitiveDataType](#page-24-0)

Mapping of [DiagnosticEvent](#page-110-0) to [PortPrototype](#page-246-0)(s) on the *AUTOSAR*

Mapping of [DiagnosticOperationCycle](#page-112-0) to [PortPrototype](#page-246-0)(s) on the

Mapping of [DiagnosticEnableCondition](#page-114-1) to [PortPrototype](#page-246-0)(s) on the

Mapping of [DiagnosticStorageCondition](#page-116-1) to [PortPrototype](#page-246-0)(s) on the

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Number Heading**

*platform*

[\[TPS\\_MANI\\_01020\]](#page-15-5) Serialization format of the *Manifest* in AUTOSAR [\[TPS\\_MANI\\_01021\]](#page-16-1) Serialization format of *Manifest* content on a machine

[\[TPS\\_MANI\\_01022\]](#page-66-0) Concept behind [ServiceInterfaceMapping](#page-67-1) [\[TPS\\_MANI\\_01024\]](#page-71-1) Semantics of [ServiceInterfaceEventMapping](#page-72-0) [\[TPS\\_MANI\\_01025\]](#page-73-1) Semantics of [ServiceInterfaceFieldMapping](#page-74-0) [\[TPS\\_MANI\\_01026\]](#page-75-1) Semantics of [ServiceInterfaceMethodMapping](#page-76-0) [\[TPS\\_MANI\\_01027\]](#page-25-2) Semantics of [ApplicationAssocMapDataType](#page-27-0)

[\[TPS\\_MANI\\_01029\]](#page-32-1) Usage of [ImplementationDataType](#page-33-0)

[\[TPS\\_MANI\\_01032\]](#page-64-1) Usage of [ServiceInterfaceMapping](#page-67-1) [\[TPS\\_MANI\\_01033\]](#page-53-0) Semantics of [ServiceInterface](#page-53-1).[event](#page-53-2) [\[TPS\\_MANI\\_01034\]](#page-54-0) Semantics of [ServiceInterface](#page-53-1).[field](#page-53-3) [\[TPS\\_MANI\\_01035\]](#page-55-2) Semantics of [ServiceInterface](#page-53-1).[method](#page-53-4)

[\[TPS\\_MANI\\_01039\]](#page-79-2) Representation of provided service [\[TPS\\_MANI\\_01040\]](#page-79-3) Representation of required service

[TOR](#page-37-2)

[TIVE\\_MAP](#page-43-1)

[eDeclaration](#page-121-1)

of [category](#page-243-0) [STRING](#page-35-1)

*AUTOSAR adaptive platform*

*AUTOSAR adaptive platform*

*AUTOSAR adaptive platform*

[\[TPS\\_MANI\\_01053\]](#page-82-1) Usage of ComSpecs on the *AUTOSAR adaptive platform*

[\[TPS\\_MANI\\_01052\]](#page-80-1) Semantics of [RPortPrototypeProps](#page-81-1).[portInstantiationBehavior](#page-81-3)

— AUTOSAR CONFIDENTIAL —

*adaptive platform*

[\[TPS\\_MANI\\_01054\]](#page-83-2) Definition of the queue length of an [event](#page-53-2)

[\[TPS\\_MANI\\_01030\]](#page-35-0) [ImplementationDataType](#page-33-0) of [category](#page-243-0) STRING [\[TPS\\_MANI\\_01031\]](#page-218-3) Semantics of [CompositionDataPrototypeRef](#page-131-0)

[\[TPS\\_MANI\\_01028\]](#page-42-1) [ImplementationDataType](#page-33-0) of [category](#page-243-0) ASSOCIATIVE\_MAP

[\[TPS\\_MANI\\_01037\]](#page-103-1) Diagnostic data mapping on the *AUTOSAR adaptive platform* [\[TPS\\_MANI\\_01038\]](#page-105-1) Diagnostic software mapping on the *AUTOSAR adaptive platform*

[\[TPS\\_MANI\\_01041\]](#page-125-1) Startup configuration supports the definition of a launch dependency [\[TPS\\_MANI\\_01042\]](#page-39-0) Definition of a linear [ImplementationDataType](#page-33-0) of [category](#page-243-0) [VECTOR](#page-37-2)

[\[TPS\\_MANI\\_01046\]](#page-120-0) Semantics of [ModeDependentStartupConfig](#page-120-1).[machineMode](#page-120-2)

[\[TPS\\_MANI\\_01019\]](#page-17-1)

[\[TPS\\_MANI\\_01043\]](#page-39-1)

[\[TPS\\_MANI\\_01044\]](#page-43-0)

[\[TPS\\_MANI\\_01045\]](#page-119-2)

[\[TPS\\_MANI\\_01047\]](#page-22-1)

[\[TPS\\_MANI\\_01048\]](#page-109-1)

[\[TPS\\_MANI\\_01049\]](#page-111-1)

[\[TPS\\_MANI\\_01050\]](#page-113-1)

[\[TPS\\_MANI\\_01051\]](#page-115-1)

**Number Heading**

[\[TPS\\_MANI\\_01058\]](#page-77-1)

[\[TPS\\_MANI\\_03007\]](#page-160-0)

[\[TPS\\_MANI\\_03008\]](#page-160-1)

[\[TPS\\_MANI\\_03009\]](#page-160-2)

[\[TPS\\_MANI\\_03013\]](#page-165-0)

[\[TPS\\_MANI\\_03020\]](#page-169-1)

[\[TPS\\_MANI\\_03023\]](#page-172-0)

[\[TPS\\_MANI\\_03024\]](#page-172-1)

266 of 270

[\[TPS\\_MANI\\_01055\]](#page-58-1) Semantics of [ServiceInterface](#page-53-1).[possibleError](#page-53-5) [\[TPS\\_MANI\\_01056\]](#page-58-3) Semantics of [ApplicationError](#page-59-0).[errorContext](#page-59-3)

[\[TPS\\_MANI\\_01062\]](#page-50-1) [ImplementationDataType](#page-33-0) to generate a C++ enum

[\[TPS\\_MANI\\_03003\]](#page-154-1) [ProvidedSomeipServiceInstance](#page-153-1) Fanout

[\[TPS\\_MANI\\_03004\]](#page-157-0) IPv4 Multicast event destination address

[possibleError](#page-53-5)

[\[TPS\\_MANI\\_01061\]](#page-122-1) Requirements on scheduling

[\[TPS\\_MANI\\_03005\]](#page-157-3) IPv4 Multicast address range [\[TPS\\_MANI\\_03006\]](#page-158-3) IPv6 Multicast address range

[stance](#page-153-1)

[stance](#page-153-1)

[stance](#page-153-1)

[\[TPS\\_MANI\\_03019\]](#page-168-1) TTL for SubscribeEventGroupAck Entries

[\[TPS\\_MANI\\_03022\]](#page-171-0) Context of [RequiredSomeipServiceInstance](#page-170-1)

[\[TPS\\_MANI\\_03015\]](#page-165-2) TTL for Offer Service Entries

[\[TPS\\_MANI\\_03017\]](#page-167-0) Server Capability Records

tries

[stance](#page-170-1)

[stance](#page-170-1)

[ceInstance](#page-153-1)

[\[TPS\\_MANI\\_01057\]](#page-80-2) Semantics of [RPortPrototypeProps](#page-81-1).[searchBehavior](#page-81-4)

[\[TPS\\_MANI\\_01059\]](#page-123-1) Different values of optionKind within a [StartupConfig](#page-121-2).[startupOption](#page-121-6)

[\[TPS\\_MANI\\_01060\]](#page-103-2) Use cases for the application of [DiagnosticServiceDataMapping](#page-105-2)

[\[TPS\\_MANI\\_01063\]](#page-50-2) Sharing of [ImplementationDataType](#page-33-0) with enumeration semantics

[\[TPS\\_MANI\\_03001\]](#page-149-0) Mapping of [AdaptivePlatformServiceInstance](#page-148-1) to a [Machine](#page-179-2)

[\[TPS\\_MANI\\_03002\]](#page-154-0) IP configuration for a [ProvidedSomeipServiceInstance](#page-153-1)

[\[TPS\\_MANI\\_03010\]](#page-161-0) Udp Transport Protocol Configuration in case of IP-Multicast

[\[TPS\\_MANI\\_03011\]](#page-164-0) Server Timing configuration for a [ProvidedSomeipServiceInstance](#page-153-1) [\[TPS\\_MANI\\_03012\]](#page-164-1) Initial Wait Phase configuration for a [ProvidedSomeipServiceInstance](#page-153-1)

[\[TPS\\_MANI\\_03014\]](#page-165-1) Main Phase configuration for a [ProvidedSomeipServiceInstance](#page-153-1)

[\[TPS\\_MANI\\_03016\]](#page-166-0) Servers [RequestResponseDelay](#page-166-1) for received FindService entries

[\[TPS\\_MANI\\_03018\]](#page-168-0) Usage of [SomeipProvidedEventGroup](#page-168-2).[multicastThreshold](#page-168-3)

[\[TPS\\_MANI\\_03021\]](#page-170-0) Requirements on the service version from the client's point of view

[\[TPS\\_MANI\\_03025\]](#page-173-0) Client Timing configuration for a [RequiredSomeipServiceInstance](#page-170-1)

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_MANI\\_03000\]](#page-150-0) Mapping of [AdaptivePlatformServiceInstance](#page-148-1) to [PortPrototype](#page-246-0)s

Ability to create a mapping of [ApplicationError](#page-59-0)s aggregated in the role

Udp Transport Protocol Configuration for [ProvidedSomeipServiceIn-](#page-153-1)

Tcp Transport Protocol Configuration for [ProvidedSomeipServiceIn-](#page-153-1)

Tcp and Udp Transport Protocol Configuration for [ProvidedSomeipServi-](#page-153-1)

Repetition Wait Phase configuration for a [ProvidedSomeipServiceIn-](#page-153-1)

Servers [RequestResponseDelay](#page-166-1) for received SubscribeEventGroup en-

Udp Transport Protocol Configuration for [RequiredSomeipServiceIn-](#page-170-1)

Tcp Transport Protocol Configuration for [RequiredSomeipServiceIn-](#page-170-1)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Number Heading**

[stance](#page-170-1) [\[TPS\\_MANI\\_03028\]](#page-175-1) TTL for Find Service Entries [\[TPS\\_MANI\\_03029\]](#page-176-0) Client Capability Records

[\[TPS\\_MANI\\_03035\]](#page-179-1) Content of the Machine configuration

[\[TPS\\_MANI\\_03040\]](#page-137-0) SOME/IP ServiceInterface binding [\[TPS\\_MANI\\_03041\]](#page-137-1) Definition of SOME/IP EventGroups [\[TPS\\_MANI\\_03042\]](#page-138-0) Definition of SOME/IP Service Version

[\[TPS\\_MANI\\_03048\]](#page-147-1) User defined [Field](#page-54-1) binding

[\[TPS\\_MANI\\_03052\]](#page-184-0) Static IPv4 configuration [\[TPS\\_MANI\\_03053\]](#page-185-0) Static IPv6 configuration

[\[TPS\\_MANI\\_03057\]](#page-143-0) SOME/IP [Field](#page-54-1) binding

[ceInstance](#page-170-1)

[ceInstance](#page-170-1)

[\[TPS\\_MANI\\_03037\]](#page-134-0) Purpose of [ServiceMethodDeployment](#page-135-2) [\[TPS\\_MANI\\_03038\]](#page-134-1) Purpose of [ServiceEventDeployment](#page-135-1) [\[TPS\\_MANI\\_03039\]](#page-135-0) Purpose of [ServiceFieldDeployment](#page-136-1)

[\[TPS\\_MANI\\_03043\]](#page-139-0) SOME/IP [VariableDataPrototype](#page-54-2) binding [\[TPS\\_MANI\\_03044\]](#page-140-0) SOME/IP [ClientServerOperation](#page-55-3) binding [\[TPS\\_MANI\\_03045\]](#page-145-0) UserDefined [ServiceInterface](#page-53-1) binding

[\[TPS\\_MANI\\_03046\]](#page-146-0) User defined [VariableDataPrototype](#page-54-2) binding [\[TPS\\_MANI\\_03047\]](#page-146-1) User defined [ClientServerOperation](#page-55-3) binding

[\[TPS\\_MANI\\_03051\]](#page-141-0) Usage of [SomeipMethod](#page-142-1).[transportProtocol](#page-142-2)

[\[TPS\\_MANI\\_03056\]](#page-90-0) Usage of [SomeipEvent](#page-140-2).[transportProtocol](#page-140-4)

[\[TPS\\_MANI\\_03067\]](#page-140-1) SOME/IP segmentation of udp [SomeipEvent](#page-140-2)s [\[TPS\\_MANI\\_03068\]](#page-141-1) SOME/IP segmentation of [SomeipMethod](#page-142-1) Calls

[\[TPS\\_MANI\\_03069\]](#page-141-2) SOME/IP segmentation of [SomeipMethod](#page-142-1) Responses

[\[TPS\\_MANI\\_03061\]](#page-157-1) IPv6 Multicast event destination address

[\[TPS\\_MANI\\_03065\]](#page-189-1) Hardware resources of the machine

[\[TPS\\_MANI\\_03070\]](#page-129-0) Size of a length field for a chosen array [\[TPS\\_MANI\\_03071\]](#page-129-1) Size of a length field for a chosen structure

[\[TPS\\_MANI\\_03066\]](#page-192-1) Description of machine states

[\[TPS\\_MANI\\_03059\]](#page-169-2) [RequiredSomeipServiceInstance](#page-170-1).[requiredServiceInstanceId](#page-170-2)

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_MANI\\_03064\]](#page-188-1) SOME/IP Service Discovery message exchange configuration

scribeEventGroup Entries

[\[TPS\\_MANI\\_03027\]](#page-175-0)

[\[TPS\\_MANI\\_03030\]](#page-177-2)

[\[TPS\\_MANI\\_03049\]](#page-172-2)

[\[TPS\\_MANI\\_03050\]](#page-139-1)

267 of 270

[\[TPS\\_MANI\\_03026\]](#page-174-0) Initial Wait Phase configuration for a [RequiredSomeipServiceInstance](#page-170-1)

[\[TPS\\_MANI\\_03031\]](#page-177-3) Clients [RequestResponseDelay](#page-166-1) for received ServiceOffer entries [\[TPS\\_MANI\\_03032\]](#page-177-1) Description of middleware technologies not standardized by AUTOSAR

[\[TPS\\_MANI\\_03036\]](#page-133-2) [ServiceInterface](#page-53-1) deployment to a middleware transport layer

Repetition Wait Phase configuration for a [RequiredSomeipServiceIn-](#page-170-1)

[SomeipSdClientEventGroupTimingConfig](#page-176-1).[timeToLive](#page-177-4) for Sub-

Tcp and Udp Transport Protocol Configuration for [RequiredSomeipServi-](#page-170-1)

Tcp and Udp Transport Protocol Configuration for [RequiredSomeipServi-](#page-170-1)

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Number Heading**

[\[TPS\\_MANI\\_03101\]](#page-96-0) SOME/IP serialization [\[TPS\\_MANI\\_03102\]](#page-98-0) UserDefined serialization

[\[TPS\\_MANI\\_03109\]](#page-127-3)

268 of 270

[\[TPS\\_MANI\\_03103\]](#page-97-0) Default size for all array length fields [\[TPS\\_MANI\\_03104\]](#page-97-1) Default size for all structure length fields [\[TPS\\_MANI\\_03105\]](#page-97-2) Default size for all union length fields

[\[TPS\\_MANI\\_03106\]](#page-97-3) Default size for all union type selector fields

[\[TPS\\_MANI\\_03108\]](#page-97-5) Default Byte Order for all [DataPrototype](#page-238-0)s

[\[TPS\\_MANI\\_03107\]](#page-97-4) Default alignment for all dynamic [DataPrototype](#page-238-0)s

[\[TPS\\_MANI\\_03072\]](#page-129-2) Size of a length field for a chosen union [\[TPS\\_MANI\\_03073\]](#page-130-0) Alignment of a dynamic DataPrototype

[\[TPS\\_MANI\\_03074\]](#page-130-1) Size of a type selector field for a chosen union

[TPS\_MANI\_03094] [Machine](#page-179-2)-specific platform configuration settings

[TPS\_MANI\_03095] Implementation-specific platform configuration settings

[\[TPS\\_MANI\\_03096\]](#page-195-0) [Machine](#page-179-2)-specific configuration settings for a generic module

[\[TPS\\_MANI\\_03098\]](#page-196-1) [Machine](#page-179-2)-specific configuration settings for the OS module

[TPS\_MANI\_03097] Implementation-specific configuration settings for a generic module

[TPS\_MANI\_03099] Implementation-specific configuration settings for the OS module

[\[TPS\\_MANI\\_03100\]](#page-85-1) Transport layer independent [TransportLayerIndependentInstanceId](#page-86-0)s

**Table D.2: Added Specification Items in original Version**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

[TransformationProps](#page-260-2) on the level of [DataPrototype](#page-238-0)s overwrites [TransformationProps](#page-260-2) settings on the level of a [ServiceInterface](#page-53-1)

[\[TPS\\_MANI\\_03075\]](#page-130-2) Byte Order of chosen DataPrototype in the serialized data stream

<span id="page-268-0"></span>**E Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[5\]](#page-6-4).

269 of 270

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

**Table E.1: Usage of splitable elements**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

and the applicable value of the tagged value atp.Splitkey.

**Name of splitable element Splitkey** [ServiceInterface](#page-53-1).[namespace](#page-53-7) shortName

<span id="page-269-0"></span>**F Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[5\]](#page-6-4).

in the scope of this document.

270 of 270

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

[ServiceInterface](#page-53-1).[event](#page-53-2) blueprintDerivationTime [ServiceInterface](#page-53-1).[field](#page-53-3) blueprintDerivationTime [ServiceInterface](#page-53-1).[method](#page-53-4) blueprintDerivationTime

**Table F.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 713: AUTOSAR\_TPS\_ManifestSpecification

**Variation Point Latest Binding Time** [Machine](#page-179-2).[machineModeMachine](#page-180-2) preCompileTime