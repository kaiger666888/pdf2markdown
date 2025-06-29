**Document Title** Technical Report on VSS

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1117

Representation

**Document Change History**

1 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Methodology](#page-5-0) 6

[3 Definition of Terms and Acronyms](#page-7-0) 8

[4 Related Documentation](#page-8-0) 9

[5 VSS Data Catalog Representation](#page-9-0) 10

[5.1 Package Structures](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Root Package Structures](#page-9-2) . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Versioning](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.3 VSS Branch Package Structure](#page-10-1) . . . . . . . . . . . . . . . . . 11 [5.2 Primitive Types](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2.1 Numeric Types](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2.2 String Type](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2.2.1 Primitive Sensors, Actuators, and Attributes](#page-12-1) . . . . . . 13 [5.2.2.2 Data Constraints on Primitive Values](#page-14-0) . . . . . . . . . . 15

[5.3 Complex Types](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.3.1 Arrays](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.3.2 Struct Types](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.4 Units](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 Documentation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.6 Custom VSS Key Values](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[6 VISS Service Interfaces Catalog](#page-23-0) 24

[7 Automotive API Gateway](#page-28-0) 29

[A Appendix](#page-31-0) 32

3 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

[7.1 Gateway Software Component](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30

[A.1 Mentioned Manifest Elements](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.2 Examples \(informative\)](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [A.2.1 Root Package Structure](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [A.2.2 Primitive Type Modelling \(informative\)](#page-58-0) . . . . . . . . . . . . . . 59 [A.2.3 C++ Keywords](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[6.1 Service Package Structures](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.1.1 Service Package Structures](#page-23-2) . . . . . . . . . . . . . . . . . . . 24 [6.2 VISS Service Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.3 VISS Model Extension](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.4 VISS Service Interface Deployments](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [6.5 Provided Service Instance](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Scope](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.1.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.2.4 Complex Type Modelling](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [A.2.4.1 Variable Size Arrays](#page-68-1) . . . . . . . . . . . . . . . . . . . 69 [A.2.4.2 Fixed Size Arrays](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [A.2.4.3 Struct Types](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . 74 [A.2.5 VISS Specific Model Extension](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [A.2.6 User Defined VISS Service Deployments](#page-81-0) . . . . . . . . . . . . 82 [A.2.7 Provided Service Instances](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84

[lease R24-11](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [B.1.1 Added Specification Items in R24-11](#page-84-2) . . . . . . . . . . . . . . . 85 [B.1.2 Changed Specification Items in R24-11](#page-86-0) . . . . . . . . . . . . . 87 [B.1.3 Deleted Specification Items in R24-11](#page-86-1) . . . . . . . . . . . . . . 87

[B Change History of AUTOSAR Traceable Items](#page-84-0) 85

4 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-84-1)

AUTOSAR is concerned with providing an automotive base layer catering to automotive

For an elaborate introduction please consult the explanatory document that covers the

This document is a technical report how AUTOSAR may be utilized to incorporate the

The specific goals are achieved by providing a unified import into AUTOSAR ARXML that is referred to as [VSS Representation](#page-7-1). It thus describes an opinionated view on how a VSS catalog is represented in AUTOSAR. This provides consumers with a unified [VSS Representation](#page-7-1) that is beneficial to applications or system components since they have a stable data representation to work with. By incorporating an open standard catalog in AUTOSAR consumers may profit from reduced complexity due to reduced implementation variance across industry while utilizing the existing AUTOSAR

<span id="page-4-2"></span>**Figure 1.1: VSS Representation Model Elements**

The technical report is geared towards the [AUTOSAR Adaptive Platform](#page-7-2) but may not be limited to it. [AUTOSAR Classic Platform](#page-7-3) may be a viable target as well but

5 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-4-0"></span>**1 Introduction**

application domains.

<span id="page-4-1"></span>**1.1 Objectives**

technology stack.

is yet to be defined.

reasoning and systematic introduction into the topic.

Vehicle Signal Specification into AUTOSAR Applications.

See figure [1.1](#page-4-2) which outlines the resulting logical model elements.

The following figure outlines the methodology how a VSS defined catalog and VSS import to ARXML may be utilized to provide an Automotive API based on ARA::COM.

Add VSS Element

**Figure 2.1: VSS based Automotive API Methodology**

Starting from the standard VSS catalog an OEM may modify the data catalog and provide additional information that should be provided through the Automotive API. An OEM should be aware that if changes are made in a modifying way, general Automotive API breakage occurs. Removing branches or specific signals may be applicable, if the

The VSS importer provides a default service interface definition based on the VSS branch structure. It adopts a specific structure that caters to the VISS semantics and

6 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Yes No

Utilize Standard Catalog?

VSS Import 2 ARXML

Attach In-Vehicle Required Ports to Gateway SWC Stub

Generate ARA::COM based C++ Gateway Skeletons

Modify Default VSS C atalog

C atalog Change VSS Data Type Remove VSS

VSS Catalog + Overlays

Model Declarative Gateway Mapping by ARXML Mapping Definitions

Programmed Gateway Executable Declaratively generated Gateway Executable

Gateway Headers + Library

ARXML add Software Components and Mapping

<span id="page-5-0"></span>**2 Methodology**

Use VSS Standard C atalog

Code custom Gateway Mapping Logic

API Implementation provides runtime errors for absent items.

aids in implementing and providing the values correctly.

Standard VSS Catalog

COVESA OEM

by Gateway SWCs

D efine Standard VSS Catalog

AUTOSAR AP R24-11

Catalog Elem ent

ARXML Data, Services, Service Deployments, Gateway Stub SWC

The defined Automotive API Gateway Stub in [7](#page-28-0) allows to have a defined stable endpoint accessible from outside the AUTOSAR ecosystem and maintains the internal flexibility within the AUTOSAR ecosystem to map signals and services by AUTOSAR means.

The scope of the document is to provide a unified VSS import. It does not define how a VSS representation is mapped internally to the onboard network as this is subject to

Default values in VSS are currently associated with an instance type. They are cur-

In VSS there is a mechanism to aggregate several nodes to a single branch. As this mechanism is regarded as legacy to the newer struct mechanism, the VSS Represen-

7 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-6-0"></span>**2.1 Scope**

OEM specifics.

<span id="page-6-1"></span>**2.1.1 Limitations**

tation does not support it.

rently unsupported by the VSS Representation.

<span id="page-7-0"></span>**3 Definition of Terms and Acronyms**

<span id="page-7-4"></span>VSS [\[1\]](#page-8-1) Vehicle Signal Specification defining both a data modelling language and a standard signal catalog

<span id="page-7-5"></span>vehicle signals VSS Importer The entity converting VSS entites to ARXML entities

Transports

<span id="page-7-1"></span>VSS Representation The result of an VSS imporrt described by this document

VSS Standard Catalog The VSS defined standard public catalog containing a set of structured defined

Vehicle Information Signal Service [\[2\]](#page-8-2) An VSS based Automotive API realization over HTTP, MQTT, and Websocket

**Table 3.1: Definition of terms in the scope of this Document**

8 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**Terms: Description:**

<span id="page-7-3"></span><span id="page-7-2"></span>AUTOSAR Adaptive Platform see [\[3\]](#page-8-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[3\]](#page-8-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-8-3) AUTOSAR Glossary Adaptive Application see [\[3\]](#page-8-3) AUTOSAR Glossary

<span id="page-8-0"></span>**4 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-2"></span>[2] Vehicle Information Service Specification

[https://covesa.github.io/vehicle\\\_signal\\\_specification/](https://covesa.github.io/vehicle_signal_specification/)

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/tag/v2.0)

9 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-8-1"></span>[1] Vehicle Signal Specification

[tag/v2.0](https://github.com/COVESA/vehicle-information-service-specification/releases/tag/v2.0)

<span id="page-8-3"></span>[3] Glossary

<span id="page-9-0"></span>**5 VSS Data Catalog Representation**

In the following sections the following notation is being used to define model elements.

**AR Element** This entry defines the AUTOSAR metaclass the VSS element is mapped to.

**AR Container** This entry specifies the AUTOSAR element that contains the target element de-

The recommended AUTOSAR package structure is providing interoperability between AUTOSAR tree structures and the VSS Catalog. It maintains type references that are

Refer to the [Identifier](#page-43-0) class for naming restrictions of [ARPackage](#page-31-2) shortnames.

**Attributes** This entry defines the attributes and cross references of the target element. **Condition** In this entry a condition for the mapping can be given. If the condition is false the

result of the mapping in further entries or rules.

fined in the entry above by its *name*.

tion.

<span id="page-9-1"></span>**5.1 Package Structures**

<span id="page-9-2"></span>**5.1.1 Root Package Structures**

based on package structure naming.

<span id="page-9-3"></span>**[AP\_TR\_VSS\_01010] Catalog VSS**

**AR Element** [ARPackage](#page-31-2) *Catalogs* **AR Container** *AUTOSAR* **Attributes** shortName = "Catalogs" **AR Element** [ARPackage](#page-31-2) *VSS* **AR Container** *Catalogs* **Attributes** shortName = "VSS" **AR Element** [ARPackage](#page-31-2) *ApplicationDataTypes*

**AR Container** *VSS*

**AR Container** *VSS*

**AR Container** *VSS*

**Attributes** shortName = "ApplicationDataTypes" **AR Element** [ARPackage](#page-31-2) *CppImplementationDataTypes*

**Attributes** shortName = "CppImplementationDataTypes"

10 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**AR Element** [ARPackage](#page-31-2) *CompuMethods*

**Attributes** shortName = "CompuMethods"

*Status:* DRAFT

d

Moreover, a *name* for the target element is introduced in order to refer to the

VSS element does not generate a target element in the AUTOSAR representa-

**AR Element** [ARPackage](#page-31-2) *Units* **AR Container** *VSS* **Attributes** shortName = "Units"

The example [A.1](#page-56-2) outlines the recommended root package structure shown in ARXML.

Versioning must consider the modelling available in the specific [VSS](#page-7-4) version and the

Since the catalog version of the standard catalog is a modelling artifact of [VSS](#page-7-4) it is represented in ARXML through mapping. In case support of multiple [VSS](#page-7-4) catalog versions is required the parent package of the catalog may be suffixed with the version number and underscore. As a consequence references to updated catalogs items may be kept stable for updated catalogs and only added or removed items may require

The modelling artifacts supported in this technical report are based on VSS version

VSS branches are used to logically access vehicle sensors, actuators, or attributes.

VSS Branches in general refer to single physical vehicle entities. For specific cases multiple of the physical entities exist in the vehicle. Examples are tires or doors which

11 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

The VSS Importer preserves that access structure through [ARPackage](#page-31-2)s.

c

<span id="page-10-0"></span>**5.1.2 Versioning**

*Status:* DRAFT

**Attributes**

**AR Container** *VSS*

**Condition** —

d

c

4.2.

[VSS](#page-7-4) standard catalog contents.

updates or references to older catalogs.

**AR Element** [ARPackage](#page-31-2) *Version*

<span id="page-10-1"></span>**5.1.3 VSS Branch Package Structure**

may be instantiated multiple times.

<span id="page-10-2"></span>**[AP\_TR\_VSS\_01018] Package VSS Versions**

shortName = "Version\_4\_2"

In order to honor AUTOSAR Mapping philosophy branch instances shall not be mod-

<span id="page-11-2"></span>**[AP\_TR\_VSS\_01019] VSS Branch Mapping for Types as ARPackage Structure**

dFor each VSS Branch that has no instance property there is an ARPackage. All child VSS Branches are child ARPackages in AUTOSAR. This scheme applies to he [ARPackage](#page-31-2)s ApplicationDataTypes, ImplementationDataTypes, and CompuMeth-

The following section outlines the mapping between [VSS](#page-7-4) and AUTOSAR [Applica](#page-33-0)[tionPrimitiveDataType](#page-33-0) and their respective properties and [StdCppImplemen-](#page-50-0)

The numerical base types have no [ApplicationPrimitiveDataType](#page-33-0) representa-

The following table outlines the Mappings to the AUTOSAR Adaptive Platform Imple-

If [StdCppImplementationDataType](#page-50-0)s are generated by the [VSS Importer](#page-7-5) the platform shall reference [StdCppImplementationDataType](#page-50-0)s of the standard platform types according to the following table. These types reside in [ARPackage](#page-31-2) /AU-

12 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**AUTOSAR StdCppImplementation-**

<span id="page-11-3"></span>**[AP\_TR\_VSS\_02001] VSS Primitive Implementation Data Types**

**DataType:**

**VSS Data Type:**

uint8 uint8\_t uint16 uint16\_t uint32 uint32\_t uint64 uint64\_t int8 int8\_t int16 int16\_t int32 int32\_t

The example [A.3](#page-57-0) showcases the VSS Branch Mapping Structure.

elled at the type level.

<span id="page-11-0"></span>**5.2 Primitive Types**

[tationDataType](#page-50-0)s.

<span id="page-11-1"></span>**5.2.1 Numeric Types**

mentation Types.

TOSAR/StdTypes.

*Status:* DRAFT

*Status:* DRAFT

ods.c

tion.

d

**AUTOSAR StdCppImplementation-**

**VSS Data Type:**

<span id="page-12-2"></span>**[AP\_TR\_VSS\_02003] VSS Primitive String Type**

<span id="page-12-1"></span>**5.2.2.1 Primitive Sensors, Actuators, and Attributes**

<span id="page-12-4"></span>**[AP\_TR\_VSS\_02011] Application Data Type Name**

<span id="page-12-5"></span>**[AP\_TR\_VSS\_02021] StdCppImplementationDataType**

that reflects the VSS non instance branch.c

spective [ARPackage](#page-31-2) that reflects the VSS non instance branch.c

<span id="page-12-3"></span>**[AP\_TR\_VSS\_02010] Application Data Type**

elled. UTF-16 is currently unsupported.c

c

<span id="page-12-0"></span>**5.2.2 String Type**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

name.c

int64 int64\_t boolean bool float float double double

**DataType:**

[VSS](#page-7-4) is unicode encoded but leaves open if UTF-8 or UTF-16 is utilized.

dThe [VSS Importer](#page-7-5) shall create UTF-8 encoded Strings. The encoding is not mod-

dFor each Sensor, Actuator and Attribute that refers to a primitive data type the [VSS](#page-7-5) [Importer](#page-7-5) shall create an [ApplicationDataType](#page-33-1). It shall be placed into the re-

d[VSS Importer](#page-7-5) shall set the [ApplicationDataType](#page-33-1) short name equal to the VSS

dIf [StdCppImplementationDataType](#page-50-0)s are imported for each Sensor, Actuator and Attribute that refers to a primitive data type the [VSS Importer](#page-7-5) shall create an [Std-](#page-50-0)[CppImplementationDataType](#page-50-0). It shall be placed into the respective [ARPackage](#page-31-2)

13 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-13-0"></span>**[AP\_TR\_VSS\_02022] StdCppImplementationDataType Name**

dIf [StdCppImplementationDataType](#page-50-0)s are imported the [VSS Importer](#page-7-5) shall set

Importing [StdCppImplementationDataType](#page-50-0) is optional for two reasons. VSS outlines that the implementation representation may be different in the programming language or on the wire from what is defined in the catalog. The default goal of the importer is to reflect the VSS data types as zero cost abstractions in C++ through type aliases. However, it is feasible to resort to already defined AUTOSAR Standard Types and map only those the application data types without the use of type aliases. This will result in less code but may reduce readability for end users. Be aware that applications built on top break in compatibility if [StdCppImplementationDataType](#page-50-0) are

It is therefor optional but recommended that the VSS importer creates [StdCppImple-](#page-50-0)

d[VSS](#page-7-4) namespacing is formed by covesa::vss suffixed by the current [VSS](#page-7-4) type path. The [VSS Importer](#page-7-5) shall create [SymbolProps](#page-55-0)s for each segment of that namespace starting with ns0 as the first name and symbol being the segment. The first name shall count upwards. In case the VSS name represents a C++ Keyword it shall be suffixed

dAll [DataTypeMappingSet](#page-39-0)s shall be contained in the [ARPackage](#page-31-2) Catalog/VSS/-

dAll [DataTypeMap](#page-39-1) may be contained in a single [DataTypeMappingSet](#page-39-0) For each Sensor, Actuator, and Attribute where both an [ApplicationDataType](#page-33-1) and [Std-](#page-50-0)[CppImplementationDataType](#page-50-0) has been created the [VSS Importer](#page-7-5) shall create an [DataTypeMap](#page-39-1) which maps the [ApplicationDataType](#page-33-1) to the [StdCppIm](#page-50-0)[plementationDataType](#page-50-0). The [DataTypeMap](#page-39-1) shall be placed into the [ARPackage](#page-31-2)

14 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-13-1"></span>**[AP\_TR\_VSS\_02023] StdCppImplementationDataType Namespace**

the [StdCppImplementationDataType](#page-50-0) short name equal to the VSS name.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

DataTypeMappingSet.c

DataTypeMapping.c

with " \_"c

modelled with different schemes.

[mentationDataType](#page-50-0) as separate data types.

See [A.5](#page-60-0) for an example Namespace modelling.

<span id="page-13-3"></span>**[AP\_TR\_VSS\_02052] DataTypeMapping**

<span id="page-13-2"></span>**[AP\_TR\_VSS\_02051] DataTypeMappingSet Location**

See [A.2.3](#page-62-0) for the CPP keyword list.

<span id="page-14-0"></span>**5.2.2.2 Data Constraints on Primitive Values**

<span id="page-14-1"></span>**[AP\_TR\_VSS\_02061] Data Constraint per Data Type**

<span id="page-14-2"></span>**[AP\_TR\_VSS\_02062] Data Constraint Limits**

<span id="page-14-3"></span>**[AP\_TR\_VSS\_02063] Data Constraint Location**

<span id="page-14-4"></span>**[AP\_TR\_VSS\_02064] Data Constraint Naming**

primitive types.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

starting from 1.c

*Status:* DRAFT

straints.

d

[ApplicationDataType](#page-33-1)c

referenced primitive data type apply.

[PhysConstrs](#page-46-0) data constraint.c

The AUTOSAR type model allows the definition of Data Constraints. They may further be reused by referencing Data Constraints from multiple AUTOSAR Application Data Types. From the type perspective the constraint is tied to the application data type. To simplify VSS importer implementations data constraint reuse is discouraged for data types that formulate specific data restrictions. Data constraint reuse is allowed only for

dFor each [ApplicationDataType](#page-33-1) the [VSS Importer](#page-7-5) shall create a separate

dFor the [VSS](#page-7-4) node attributes min and max [VSS Importer](#page-7-5) shall create lower and

dThe [VSS Importer](#page-7-5) shall create Data Constraints in the same [ARPackage](#page-31-2) as the

dThe [VSS Importer](#page-7-5) shall set the data constraint short name to be identical to the [ApplicationDataType](#page-33-1) with the suffix "DC". If there are multiple data constraints applicable to a single data type, the suffix shall be DCn where n is a natural number

VSS mandates that if no explicit limit of a data type is supplied, the default limits of the

For the following primitive types the [VSS Importer](#page-7-5) shall create to following data con-

15 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-14-5"></span>**[AP\_TR\_VSS\_02071] VSS Primitive Types Boundary Restrictions**

upper limits. The interval type is "CLOSED" for the Lower and Upper limit.c

(63) 2

38

**AUTOSAR Adaptive Platform Min:**

**VSS Data Type:**

int64 −2

*Status:* DRAFT

TOSAR

c

uint64 0 2

(63) 2

See [A.6](#page-65-0) for an example Data Constraint modelling.

See [A.7](#page-66-0) for an example of enumeration restriction.

<span id="page-15-0"></span>**[AP\_TR\_VSS\_02072] VSS String Enum Restrictions**

**VSS Min: VSS Max: AUTOSAR**

uint8 0 255 uint8\_t 0 255 uint16 0 65535 uint16\_t 0 65535 uint32 0 4294967295 uint32\_t 0 4294967295

int8 -128 127 int8\_t -128 127 int16 -32768 32767 int16\_t -32768 32767 int32 -2147483648 2147483647 int32\_t -2147483648 2147483647

boolean 0/false 1/true bool 0/false 1/true float −3.4e − 38 3.4e + 38 float −3.402823466e+

double −1.80e + 308 1.80e + 308 double −1.80e + 308 1.80e + 308

dFor each VSS leaf that is of primitive value with allowed values the [VSS Importer](#page-7-5) shall produce a [CompuMethod](#page-36-0) contaning a TEXTTABLE with the allowed [VSS](#page-7-4) values. The [VSS Importer](#page-7-5) shall set the name of the [CompuMethod](#page-36-0) to the VSS data type name suffixed with CM. The [VSS Importer](#page-7-5) shall create a [CompuScale](#page-37-0) for an enumeration element. The [VSS Importer](#page-7-5) shall create a LowerLimit and an UpperLimit for each enumeration element item. The [VSS Importer](#page-7-5) shall set the value to the current element count. The [VSS Importer](#page-7-5) shall create a [CompuConst](#page-36-1) setting the actual allowed string value of the VSS enumeration element. The [VSS Importer](#page-7-5)

Additional enumeration comments clarifying the semantics are not respected in AU-

16 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

shall reference the produced [CompuMethod](#page-36-0) through [SwDataDefProps](#page-51-0).c

**ADT:**

(63) − 1 int64\_t −2

(64) − 1 uint64\_t 0 2

AUTOSAR AP R24-11

**AUTOSAR Adaptive Platform Max:**

(64) − 1

(63) − 1

38

3.402823466e+

<span id="page-16-0"></span>**5.3 Complex Types**

<span id="page-16-2"></span>**[AP\_TR\_VSS\_03101] Application Array Data Type**

<span id="page-16-5"></span>**[AP\_TR\_VSS\_03104] Application Array Name**

<span id="page-16-6"></span>**[AP\_TR\_VSS\_03105] Application Array Element Data Type**

[VSS Importer](#page-7-5) shall create an [ApplicationDataType](#page-33-1).c

<span id="page-16-7"></span>**[AP\_TR\_VSS\_03106] Application Array Element Name**

<span id="page-16-4"></span>**[AP\_TR\_VSS\_03103] Application Array Size Handling**

if the [VSS](#page-7-4) leaf defines the arraysize property and

dThe [VSS Importer](#page-7-5) shall set the property ArraySizeSemantics to

<span id="page-16-3"></span>**[AP\_TR\_VSS\_03102] Application Array Data Type Reference**

[VSS](#page-7-4) node name suffixed with "Array".c

dFor each [VSS](#page-7-4) node of type Sensor, Actuator and Attribute that has an array type the [VSS Importer](#page-7-5) shall create an [ApplicationArrayDataType](#page-33-2) with its [category](#page-42-0) is

dThe [VSS Importer](#page-7-5) shall set [ApplicationArrayDataType](#page-33-2) short name to the

dFor each [VSS](#page-7-4) node of type Sensor, Actuator and Attribute that has an array type the

dThe [VSS Importer](#page-7-5) shall set [ApplicationDataType](#page-33-1) short name to the [VSS](#page-7-4) node

dThe [VSS Importer](#page-7-5) shall create a type reference from the array to the corresponding [ApplicationDataType](#page-33-1) element. This may be a [ApplicationPrimi](#page-33-0)[tiveDataType](#page-33-0), an [ApplicationArrayDataType](#page-33-2) or an [ApplicationRecord-](#page-34-0)

17 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-16-1"></span>**5.3.1 Arrays**

*Status:* DRAFT

set to ARRAY.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[DataType](#page-34-0).c

FIXED-SIZE

VARIABLE-SIZE

*Status:* DRAFT

name.c

if the arraysize property is undefined. The [VSS Importer](#page-7-5) shall create an element maxNumberOfElements as [PositiveIntegerValueVariationPoint](#page-47-0) and write

dIf [StdCppImplementationDataType](#page-50-0)s are imported then for each Sensor, Actuator and Attribute the [VSS Importer](#page-7-5) shall create a [StdCppImplementationDataType](#page-50-0). If the [VSS](#page-7-4) node has the attribute arraySize set, the [category](#page-42-0) shall be set to "ARRAY". If the [VSS](#page-7-4) node has no attribute arraySize set, the [category](#page-42-0) shall be set to "VEC-

dIf [StdCppImplementationDataType](#page-50-0)s are imported the [VSS Importer](#page-7-5) shall create a [CppTemplateArgument](#page-38-0) that references the corresponding [StdCppImple-](#page-50-0)

dIf [StdCppImplementationDataType](#page-50-0)s are imported the [VSS Importer](#page-7-5) shall set the [StdCppImplementationDataType](#page-50-0) short name that refers to the array to the

dFor each [VSS](#page-7-4) node of type struct [VSS Importer](#page-7-5) shall create an [Application-](#page-34-0)

dThe [VSS Importer](#page-7-5) shall set [ApplicationRecordDataType](#page-34-0) shortname to the

18 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

See [A.8](#page-68-2) for an example application array data type with variable size.

<span id="page-17-2"></span>**[AP\_TR\_VSS\_03111] C++ Implementation Array Data Reference**

<span id="page-17-3"></span>**[AP\_TR\_VSS\_03112] C++ Implementation Array Name**

See [A.9](#page-69-0) for an example array implementation data type.

<span id="page-17-4"></span>**[AP\_TR\_VSS\_03201] Application Record Data Type**

<span id="page-17-5"></span>**[AP\_TR\_VSS\_03202] Application Record Name**

[RecordDataType](#page-34-0). The [category](#page-42-0) is set to STRUCTURE.c

<span id="page-17-1"></span>**[AP\_TR\_VSS\_03110] C++ Implementation Array Data Type**

the contents of arraysize to the BlueprintValue.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-17-0"></span>**5.3.2 Struct Types**

*Status:* DRAFT

*Status:* DRAFT

[VSS](#page-7-4) node name.c

[mentationDataType](#page-50-0).c

[VSS](#page-7-4) node name suffixed with "Array".c

TOR".c

<span id="page-18-0"></span>**[AP\_TR\_VSS\_03203] Application Record Element Type**

<span id="page-18-1"></span>**[AP\_TR\_VSS\_03204] Application Record Element Type Reference**

See example [A.12](#page-73-1) for modelling of structs with [ApplicationDataType](#page-33-1)s.

<span id="page-18-3"></span>**[AP\_TR\_VSS\_03212] C++ Implementation Element Type Reference**

<span id="page-18-4"></span>**[AP\_TR\_VSS\_03213] C++ Implementation Struct Array Name**

<span id="page-18-5"></span>**[AP\_TR\_VSS\_03214] C++ Implementation Element Array Name**

<span id="page-18-2"></span>**[AP\_TR\_VSS\_03211] C++ Implementation Struct Data Type**

[RecordElement](#page-34-1). The category is set to "VALUE".c

[RecordDataType](#page-34-0) in the type reference.c

[tationDataType](#page-50-0) in the type reference.c

dFor each [VSS](#page-7-4) node of type struct [VSS Importer](#page-7-5) shall create an [Application-](#page-34-1)

dThe [VSS Importer](#page-7-5) shall resolve [VSS](#page-7-4) primitive data type properties to [Applica](#page-33-0)[tionPrimitiveDataType](#page-33-0)s in the type reference. The [VSS Importer](#page-7-5) shall reference properties of the [VSS](#page-7-4) struct data type to the correspondig [Application-](#page-34-0)

dIf [StdCppImplementationDataType](#page-50-0)s are imported the [VSS Importer](#page-7-5) shall create a [StdCppImplementationDataType](#page-50-0). The [category](#page-42-0) is set to "STRUCTURE".c

dIf [StdCppImplementationDataType](#page-50-0)s are imported the [VSS Importer](#page-7-5) shall resolve [VSS](#page-7-4) primitive data types and struct data type properties to [StdCppImplemen-](#page-50-0)

dThe [VSS Importer](#page-7-5) shall set the short name to the [VSS](#page-7-4) node property name of the

dThe [VSS Importer](#page-7-5) shall set the short name to the [VSS](#page-7-4) node property name.c

See example [A.13](#page-74-0) for modelling of structs with [StdCppImplementationDataType](#page-50-0)s.

19 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

struct.c

Units define standards for expressing and comparing measures relating to physical

[VSS](#page-7-4) defines a set of units within specified unit files which abbreviations open for exten-

[VSS](#page-7-4) mentions that the default catalog defines default units, but APIs may deviate from

AUTOSAR supports that philosophy through [ApplicationDataType](#page-33-1)s. [Applica](#page-33-1)[tionDataType](#page-33-1)s reference units. CompuMethods convert values from [Applica](#page-33-1)[tionDataType](#page-33-1) to [StdCppImplementationDataType](#page-50-0)s and vice versa on the modelling level. This may convert a speed available in km/h in [VSS](#page-7-4) and on AUTOSAR

dFor [VSS](#page-7-4) Units that equal semantically the AUTOSAR counterpart the [VSS Importer](#page-7-5)

sion and modification. AUTOSAR on its behalf defines blueprint for Units.

Both specifications have Units in common but also define additional Units.

[ApplicationDataType](#page-33-1) to m/s on [StdCppImplementationDataType](#page-50-0).

d[VSS](#page-7-4) Units that have no representation in AUTOSAR shall be imported.c

20 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Example of Units that are defined in AUTOSAR but not in [VSS](#page-7-4)

<span id="page-19-2"></span>**[AP\_TR\_VSS\_04401] Common Unit Mapping**

Example of matching [VSS](#page-7-4) and AUTOSAR Units are

shall not import the respective units.c

<span id="page-19-1"></span>**[AP\_TR\_VSS\_02402] VSS Units**

<span id="page-19-0"></span>**5.4 Units**

quantities.

that setting.

*Status:* DRAFT

• mm

• km

• l

• km/h

*Status:* DRAFT

• cm

• inch

• lbs

• kWh/100km

<span id="page-20-1"></span>**[AP\_TR\_VSS\_04003] VSS Units Package**

<span id="page-20-2"></span>**[AP\_TR\_VSS\_04404] VSS Units Reference**

<span id="page-20-3"></span>**[AP\_TR\_VSS\_04440] VSS Description Base Structure**

**AR Element** [MultiLanguageOverviewParagraph](#page-45-0)

<span id="page-20-4"></span>**[AP\_TR\_VSS\_04441] VSS Description Base Structure**

**AR Container** *ApplicationDataType*

**AR Element** [LOverviewParagraph](#page-44-0)

[porter](#page-7-5) to the [VSS](#page-7-4) Units Package.c

dAbsent AUTOSAR Units that are present in [VSS](#page-7-4) shall be imported by the [VSS Im-](#page-7-5)

d[VSS](#page-7-4) Units shall be referenced by the [ApplicationDataType](#page-33-1) through [SwDataDef-](#page-51-0)

For each primitive, array, struct and struct element [VSS](#page-7-4) node documentation the [VSS](#page-7-5) [Importer](#page-7-5) shall create respective documentation structures in [ApplicationPrim](#page-33-0)[itiveDataType](#page-33-0) [ApplicationArrayDataType](#page-33-2) [ApplicationRecordDataType](#page-34-0) [ApplicationRecordElement](#page-34-1) The [VSS Importer](#page-7-5) shall create a [MultiLangua](#page-45-0)[geOverviewParagraph](#page-45-0). The [VSS Importer](#page-7-5) shall create a [LOverviewPara](#page-44-0)[graph](#page-44-0). The [VSS Importer](#page-7-5) shall create a [MixedContentForOverviewPara](#page-44-1)[graph](#page-44-1) for the [VSS](#page-7-4) description. If there is no comment in [VSS](#page-7-4) a [MixedContent-](#page-44-1)[ForOverviewParagraph](#page-44-1) shall not be created. The [VSS Importer](#page-7-5) shall create a [DocumentationBlock](#page-39-2) for the [VSS](#page-7-4) comment. If there is a comment in the [VSS](#page-7-4) node, the [VSS Importer](#page-7-5) shall create a [Note](#page-46-1) for the [VSS](#page-7-4) comment. The contents of the comment shall be set by the the [VSS Importer](#page-7-5) to the contents of the [VSS](#page-7-4) node com-

21 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

VSS quantities that relate units to be compatible are not considered in AUTOSAR.

*Status:* DRAFT

*Status:* DRAFT

<span id="page-20-0"></span>**5.5 Documentation**

[Props](#page-51-0).c

ment.

d

c

d

*Status:* DRAFT

*Status:* DRAFT

**AR Container** *MultiLanguageOverviewParagraph*

**AR Element** [MixedContentForOverviewParagraph](#page-44-1)

<span id="page-21-2"></span>**[AP\_TR\_VSS\_04443] VSS Comment Base Structure**

<span id="page-21-1"></span>**[AP\_TR\_VSS\_04442] VSS Description**

**AR Container** *LOverviewParagraph*

**AR Element** [DocumentationBlock](#page-39-2) **AR Container** *ApplicationDataType*

<span id="page-21-3"></span>**[AP\_TR\_VSS\_04444] VSS Comment**

**AR Container** *DocumentationBlock*

<span id="page-21-0"></span>**5.6 Custom VSS Key Values**

VSS allows the definition of custom key value pairs through overlays for nodes. It is desirable to maintain that information in AUTOSAR ARXML since it may encode

22 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

c

d

c

d

c

d

c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**AR Element** [Note](#page-46-1)

relevant information.

<span id="page-22-0"></span>**[AP\_TR\_VSS\_04450] VSS Key and Value Base Structure**

<span id="page-22-1"></span>**[AP\_TR\_VSS\_04451] VSS Key and Value modelling**

dIf a [VSS](#page-7-4) node contains at least one key value pair, the [VSS Importer](#page-7-5) shall create an [AdminData](#page-32-0) model element on the [ApplicationDataType](#page-33-1) representing the [VSS](#page-7-4) node. The [VSS Importer](#page-7-5) shall create a Special Data Group [Sdg](#page-48-0) setting the gid

dFor each overlay key and value pair the [VSS Importer](#page-7-5) shall create a [Sd](#page-48-1). The [VSS](#page-7-5) [Importer](#page-7-5) shall set the gid attribute to the [VSS](#page-7-4) node overlay key and the value attribute

23 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

The example [A.14](#page-76-0) outlines a key value pair representation in ARXML.

*Status:* DRAFT

attribute to VSS.c

*Status:* DRAFT

to the [VSS](#page-7-4) node overlay value.c

<span id="page-23-0"></span>**6 VISS Service Interfaces Catalog**

The recommended AUTOSAR package structure is as follows.

**AR Element** [ARPackage](#page-31-2) *AutomotiveAPI*

**Attributes** shortName = "AutomotiveAPI" **AR Element** [ARPackage](#page-31-2) *VISS* **AR Container** *AutomotiveAPI* **Attributes** shortName = "VISS" **AR Element** [ARPackage](#page-31-2) *ServiceInterfaces*

**Attributes** shortName = "ServiceInterfaces" **AR Element** [ARPackage](#page-31-2) *ServiceInterfaces*

**Attributes** shortName = "ServiceInterfaces" **AR Element** [ARPackage](#page-31-2) *AutomotiveAPIGateway*

**Attributes** shortName = "ServiceInstances" **AR Element** [ARPackage](#page-31-2) *ServiceInstanceMappings*

**Attributes** shortName = "ServiceInstanceMappings"

VSS does not define service interfaces. The tree formed by branches provides logical grouping that can be utilized to form service interfaces. The way that VSS is modelled this provides a convenient logical structure for application consumers. On the other hand utilizing this structure may not be well applicable for service providers since only portions of the contained fields, methods or events are available at the deployment

24 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**AR Container** *AUTOSAR*

**AR Container** *VISS*

**AR Container** *VISS*

**AR Container** *AutomotiveAPI* **Attributes** shortName = "Gateway" **AR Element** [ARPackage](#page-31-2) *ServiceInstances*

**AR Container** *Gateway*

**AR Container** *Gateway*

**AR Element** [ARPackage](#page-31-2) *SWC* **AR Container** *Gateway* **Attributes** shortName = "SWC"

Refer to the [Identifier](#page-43-0) class for naming restrictions of [ARPackage](#page-31-2) short names.

<span id="page-23-1"></span>**6.1 Service Package Structures**

<span id="page-23-2"></span>**6.1.1 Service Package Structures**

<span id="page-23-3"></span>**[AP\_TR\_VSS\_05011] AutomotiveAPI**

*Status:* DRAFT

d

c

Seat desired position declaratively updated. Seat takes time

location. In such a scenario flexibility in separating or aggregating VSS sensor and actuators is required. This is a problem if a unified In-Vehicle API based on ARA::COM or SOME/IP shall be provided. Consumers of an API then require deployment specific information reducing the non-functional requirement of portability with respect to

The VSS specification does not specify an application API but suggests that Vehicle

<span id="page-24-1"></span>**Figure 6.1: Declarative API Example**

In a declarative style API there is a distinction between a desired value to be taken and the current value of the entity. By utilizing such an API style the supervision of reaching the desired state remains close to the sensors and actuators and clients can be strongly decoupled from remote sensors and actuators because they have less responsibility. A downside is that for clients that realize remotely driven control loops

Applicability of such an API style onboard the vehicle may be limited due to resource constraints since two distinct values would be required to be stored in memory. Another limiting factor to applicability may be the scenario of co-design of client and server

The goal is therefore to provide an API that realizes a Declarative Service Interface to fulfill the automotive gateway use case. Other use cases may or may not make use of

ARA::COM does not provide a declarative semantic in a single access primitive. However by a combination of several ARA::COM access primitives the declarative behavior

25 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

READ(Vehicle.Cabin.Seat.Position)

READ(Vehicle.Cabin.Seat.Position)

See figure [6.1](#page-24-1) for an example seat position update through VISS.

UPDATE(Vehicle.Cabin.Seat.Position, 100)

VISSServer

to m ove

VISSServer

consumers of such an API.

APIs based on VSS operate in a declarative style.

0

Seat starts moving READ(Vehicle.Cabin.Seat.Position) 4 0

100

VISSClient

VISSClient

the declarative API style is unfavorable.

<span id="page-24-0"></span>**6.2 VISS Service Interfaces**

this API style depending on their needs.

which form a coherently behaving control loop.

can be established. Utilizing more than one access primitive yields the benefit to be more explicit when mapping primitives to in vehicle accesses. A drawback is that more

In order to realize the declarative semantics a field is utilized for data getting and noti-

dThe [VSS Importer](#page-7-5) shall produce a [ServiceInterface](#page-50-1) for each [VSS](#page-7-4) branch that

Be aware that [VSS](#page-7-4) aggregate:true does not have semantics in the VSS Representation

dThe [VSS Importer](#page-7-5) shall produce a [Field](#page-41-0) for each VSS Sensor, Actuator and Attribute. The field shall have hasGetter and hasNotifier attributes set to true while having the hasSetter attribute set to false. The field short name shall reflect the last name of the VSS sensor, attribute or actuator. The [VSS Importer](#page-7-5) shall create the [Field](#page-41-0) in

dThe [VSS Importer](#page-7-5) shall produce a [ClientServerOperation](#page-34-2) with the VSS node data type as single argument to be set. The method short name shall reflect the last name of the VSS sensor, attribute or actuator prefixed by set. The [VSS Importer](#page-7-5) shall create the [ClientServerOperation](#page-34-2) in the respective [ServiceInterface](#page-50-1).c

To model the VISS communication UserDefined model artifacts are utilized. In order to distinguish between other UserDefined model artifacts a qualification that the UserDe-

This model extension is utilized in the following sections to create the necessary arti-

26 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

fication. A method is used for setting the data value declaratively.

and shall not produce a struct of the contained elements.

authoring is required as a consequence.

<span id="page-25-1"></span>**[AP\_TR\_VSS\_05201] Service Interfaces**

<span id="page-25-2"></span>**[AP\_TR\_VSS\_05202] Data Retrieval**

the respective [ServiceInterface](#page-50-1).c

<span id="page-25-3"></span>**[AP\_TR\_VSS\_05203] Data Updates**

<span id="page-25-0"></span>**6.3 VISS Model Extension**

fined model artifacts are indeed VISS is required.

See example [A.15](#page-77-1) for an example of a model extension for VISS.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

facts.

is not an instance.c

<span id="page-26-0"></span>**6.4 VISS Service Interface Deployments**

[ceInterface](#page-50-1) through a ServiceInterfaceARRefc

<span id="page-26-2"></span>**[AP\_TR\_VSS\_05211] VISS/VSS Field Deployments**

[finedFieldDeployment](#page-55-1) that references the associated field.c

short name shall follow the pattern set<Shortname>(<Datatype>).c

<span id="page-26-3"></span>**[AP\_TR\_VSS\_05212] VISS/VSS Set Method Deployments**

<span id="page-26-4"></span>**[AP\_TR\_VSS\_05213] VISS/VSS Field Get Deployments**

*Status:* DRAFT

*Status:* DRAFT

instance path in dot notation.c

[faceDeployment](#page-56-3)s.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

get<FieldName>.c

<span id="page-26-1"></span>**[AP\_TR\_VSS\_05210] VISS/VSS Service Deployments**

<span id="page-26-5"></span>**[AP\_TR\_VSS\_05215] User Defined VISS Service Instance**

dFor each VSS based Service the [VSS Importer](#page-7-5) shall create an [UserDefined-](#page-56-3)[ServiceInterfaceDeployment](#page-56-3). It shall reference the VSS associated [Servi-](#page-50-1)

dFor each [UserDefinedServiceInterfaceDeployment](#page-56-3) that reflects a VSS derived service interface the [VSS Importer](#page-7-5) shall create an [AdminData](#page-32-0). Each [Admin-](#page-32-0)[Data](#page-32-0) shall contain a Special Data Group [Sdg](#page-48-0) with the gid suffixed by ProvidedVISS-BinindServiceInstanceExtension. The SpecialDataGroup shall contain a Special Data Group [Sdg](#page-48-0) with Gid set to userDefinedVISSBinding. This in turn shall contain a Special Data Group [Sdg](#page-48-0) with Gid set to ProvidedVISSBindingServiceInstance. This in turn shall contain a Special Data [Sd](#page-48-1) with Gid vssInstancePath and the value set to the VSS

See example [A.16](#page-81-1) for an example of VISS specific [UserDefinedServiceInter-](#page-56-3)

dFor each VSS based Service Field the [VSS Importer](#page-7-5) shall create an [UserDe-](#page-55-1)

dFor each VSS based Service setter method the [VSS Importer](#page-7-5) shall create an [UserDefinedMethodDeployment](#page-55-2) that references the associated set method. The

dFor each [UserDefinedFieldDeployment](#page-55-1) the [VSS Importer](#page-7-5) shall create a [UserDefinedMethodDeployment](#page-55-2) for a get which shall have the short name

27 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-27-1"></span>**[AP\_TR\_VSS\_05214] VISS/VSS Field Notifier Deployments**

<span id="page-27-2"></span>**[AP\_TR\_VSS\_05220] Provided Service Instance Package Structure**

terface deployment through the serviceInterfaceDeployment property.c

<span id="page-27-4"></span>**[AP\_TR\_VSS\_05222] Provided Service Instance VSS Path**

dFor each [UserDefinedFieldDeployment](#page-55-1) the [VSS Importer](#page-7-5) shall create a [UserDefinedEventDeployment](#page-55-3) for set which shall have the short name

dFor each VSS Branch the [VSS Importer](#page-7-5) shall create an [ARPackage](#page-31-2). All child VSS Branches are child [ARPackage](#page-31-2)s in AUTOSAR. The modelling of ProvidedVISSServiceInstance packages differs from the data type modelling since instances of branches

dFor each VSS node instance that reflects a VSS derived service interface the [VSS](#page-7-5) [Importer](#page-7-5) shall produce a [ProvidedUserDefinedServiceInstance](#page-47-1). The short name shall be equal to the service name. The [ProvidedUserDefinedServiceIn](#page-47-1)[stance](#page-47-1) parent [ARPackage](#page-31-2) shall be set by the [VSS Importer](#page-7-5) to the branch instance [ARPackage](#page-31-2). The [VSS Importer](#page-7-5) shall reference the corresponding VISS service in-

See example [A.17](#page-83-1) for an example of VISS specific [UserDefinedServiceInter-](#page-56-3)

dThe [VSS Importer](#page-7-5) shall set the vssInstancePath property of [ProvidedUserDe](#page-47-1)[finedServiceInstance](#page-47-1) of the model extension to the fully qualified VSS instance

dThe [VSS Importer](#page-7-5) shall set the serviceInterfaceDeployment reference of [Provid](#page-47-1)[edUserDefinedServiceInstance](#page-47-1) to the [UserDefinedServiceInterfaceDe-](#page-56-3)

28 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-27-5"></span>**[AP\_TR\_VSS\_05223] Provided Service Instance Deployment Reference**

*Status:* DRAFT

on<FieldName>.c

*Status:* DRAFT

*Status:* DRAFT

[faceDeployment](#page-56-3)s.

*Status:* DRAFT

*Status:* DRAFT

[ployment](#page-56-3).c

path.c

<span id="page-27-0"></span>**6.5 Provided Service Instance**

are modelled as additional [ARPackage](#page-31-2)s.c

<span id="page-27-3"></span>**[AP\_TR\_VSS\_05221] Provided Service Instance**

<span id="page-28-0"></span>**7 Automotive API Gateway**

scribe the mapping of data entities.

This section outlines the modelling portions of the Automotive API Gateway.

transport implementation details in order to ease the mapping steps.

The goal is to provide a well-defined framework and abstraction on the application layer for mapping standard defined VSS/VISS interfaces and application data types to OEM provided vehicle internal interfaces and application data types. Its purpose is to hide

**Figure 7.1: Conceptual Depiction Automotive API Gateway**

The Automotive API Gateway provides an AUTOSAR compliant interface to provide VSS through VISS. Implementors must implement the provided skeletons. They may provide custom logic through Adaptive Applications to obtain VSS defined values to external entities, or they may utilize declarative approaches that utilize ARXML to de-

**Figure 7.2: Mapping Alternatives**

29 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-29-0"></span>**7.1 Gateway Software Component**

Representation does not generate required ports.

gateways is reasonable for isolation purposes.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[type](#page-46-2).c

replaced with underscores.c

<span id="page-29-4"></span>**[AP\_TR\_VSS\_05304] Provided Interface**

<span id="page-29-1"></span>**[AP\_TR\_VSS\_05301] Gateway Software Component**

<span id="page-29-2"></span>**[AP\_TR\_VSS\_05302] Provided Ports Prototype**

by implementation specific import configuration.c

<span id="page-29-3"></span>**[AP\_TR\_VSS\_05303] Provided Ports Prototype Short Name**

<span id="page-29-5"></span>**[AP\_TR\_VSS\_05306] Provided Ports Prototype Long Name**

The gateway software component models all VSS/VISS related provided ports per default. Providing the internal required ports are subject to an integration step. The VSS

In case the gateway software component provides the whole catalog a single software component may suffice. However, there may be use cases where providing multiple

dThe [VSS Importer](#page-7-5) shall produce one or more [CompositionSwComponentType](#page-35-0) for the gateway. Producing one or more [CompositionSwComponentType](#page-35-0) is import specific and may be determined by implementation specific import configuration.c

dThe [VSS Importer](#page-7-5) shall produce a [PPortPrototype](#page-46-2) for each [Provide](#page-47-1)[dUserDefinedServiceInstance](#page-47-1). Producing one or more [PPortPrototype](#page-46-2) for one or more gateway software component is import specific and may be determined

dThe [PPortPrototype](#page-46-2) short name shall be the VSS instance path where '.' is to be replaced with underscores. If the VSS path is longer than 128 characters the last 40 characters shall be replaced with the 20 bytes of an SHA1 hash encoded as hexadecimal value of the entire VSS instance path after the replacement with underscores.c

dThe [VSS Importer](#page-7-5) shall produce a [LLongName](#page-44-2). The [VSS Importer](#page-7-5) shall produce a [MultilanguageLongName](#page-45-1) with the [LLongName](#page-44-2) as its parent. The L attribute shall be set to FOR-ALL. The value shall be the VSS instance path where '.' is to be

dThe [VSS Importer](#page-7-5) shall produce a PortInterfaceARRef reference to the respective VSS derived service interface type as providedInterface attribute of the [PPortProto-](#page-46-2)

30 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-30-0"></span>**[AP\_TR\_VSS\_05305] Service Instance to Port Prototype Mapping**

portPrototype and the corresponding service instance.c

dFor each VSS derived service instance the [VSS Importer](#page-7-5) shall produce a [Servi](#page-49-0)[ceInstanceToPortPrototypeMapping](#page-49-0). The short name of the element shall be set to <servicename>Mapping. The [VSS Importer](#page-7-5) shall reference the corresponding

31 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Status:* DRAFT

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

<span id="page-31-0"></span>**A Appendix**

meta-model semantics.

*Class* **ARPackage**

*Referrable*

*Aggregated by* [ARPackage](#page-31-2)[.arPackage,](#page-31-3) AUTOSAR.arPackage *Attribute Type Mult. Kind Note*

<span id="page-31-1"></span>**A.1 Mentioned Manifest Elements**

This section contains the Manifest Elements mentioned in this documentation. It also contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

<span id="page-31-4"></span>element PackageableElement \* aggr Elements that are part of this package

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*,

<span id="page-31-3"></span>arPackage [ARPackage](#page-31-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-31-2"></span>ARPackages are open sets. This means that in a file based description system multiple files can be used

**Tags:**

**Tags:**

**Tags:**

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table A.1: ARPackage**

32 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

Note that information about previous revisions can also be logged here. The entries shall be sorted descendant by date in order to reflect the history. Therefore the most recent entry representing the current version is denoted

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages are derived from. In particular in case of inconsistencies, the information in

represented by the standard model. It can be utilized to

in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlain Text. The content of each entry can be used for illustration of the language. The used language itself depends on the language attribute in the entry.

*Class* **AdminData**

*Base ARObject*

docRevision (ordered)

*Package* M2::MSR::AsamHdo::AdminData

• Special data

*Note* AdminData represents the ability to express administrative information and custom extensions for an

information can be given in general as well as related to a particular company.

file. There are basically the following kinds of meta-data

Beside that a custom extension of model-data is possible by

• The language and/or used languages.

• Document meta-data specific for a company

*Aggregated by* AUTOSAR.adminData, *Describable*.adminData, *[Identifiable](#page-41-1)*[.adminData](#page-42-1)

*Attribute Type Mult. Kind Note*

<span id="page-32-0"></span>element. This administration information is to be treated as meta-data such as revision id or state of the

• Revision information covering e.g. revision number, state, release date, changes. Note that this

DocRevision \* aggr This allows to denote information about the current

first. **Tags:**

**Tags:**

language LEnum 0..1 attr This attribute specifies the master language of the

<span id="page-32-1"></span>sdg [Sdg](#page-48-0) \* aggr This property allows to keep special data which is not

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

**Table A.2: AdminData**

33 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

revision of the object.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=50 xml.typeElement=false xml.typeWrapperElement=false

the master language is priority. **Tags:** xml.sequenceOffset=20

keep e.g. tool specific data. **Stereotypes:** atpSplitable

**Tags:** xml.sequenceOffset=30

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

atp.Splitkey=sdg.sdgCaption.shortName

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

*Class* **ApplicationArrayDataType**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

element ApplicationArray

Element

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*Referrable*

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

dynamicArray SizeProfile

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, [ApplicationPrimitiveDataType](#page-33-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mult. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-33-2"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-33-1)*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

String 0..1 attr Specifies the profile which the array will follow if it is a

<span id="page-33-1"></span>**Table A.3: ApplicationArrayDataType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-33-0"></span>**Table A.4: ApplicationDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-33-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table A.5: ApplicationPrimitiveDataType**

34 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*,

variable size array.

an interpolation routine.

0..1 aggr This association implements the concept of an array

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

atp.Splitkey=element.shortName, element.variation

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **ApplicationRecordDataType**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

<span id="page-34-3"></span>element (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-34-1)

[Element](#page-34-1)

*Class* **ApplicationRecordElement**

*Class* **ClientServerOperation**

*Referrable*

<span id="page-34-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Referrable Aggregated by* [ApplicationRecordDataType](#page-34-0)[.element,](#page-34-3) *AtpClassifier*.atpFeature

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-33-1)*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

Type.

**Tags:**

<span id="page-34-1"></span>**Table A.6: ApplicationRecordDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

<span id="page-34-2"></span>**Table A.7: ApplicationRecordElement**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, [ServiceInterface](#page-50-1)[.method](#page-50-2)

5

35 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

\* aggr Specifies an element of a record.

Point.shortLabel

therefore be ignored.

receiving end.

atp.Splitkey=argument.shortName, argument.variation

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

vh.latestBindingTime=blueprintDerivationTime

**Stereotypes:** atpSplitable; atpVariation

4

fireAndForget Boolean 0..1 attr This attribute defines whether this method is a fire&forget

<span id="page-35-0"></span>**Table A.8: ClientServerOperation**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *SwComponentType*

possibleApError ApApplicationError \* ref This reference identifies AdaptivePlatformApplication

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

**Tags:**

Point.shortLabel

ServerOperation.

ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

SwComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, a

composition.

Point.shortLabel

by subclasses.

integration.

Point.shortLabel

**Tags:**

5

36 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**Tags:**

method (true) or not (false).

ApplicationErrors separately.

\* aggr The instantiated components that are part of this

vh.latestBindingTime=postBuild

many roles in the context of a

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=component.shortName, component.variation

connection among PortPrototypes. They can have

[CompositionSwComponentType](#page-35-0). Details are refined

atp.Splitkey=connector.shortName, connector.variation

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with AssemblySwConnectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

*Class* **ClientServerOperation**

*Class* **CompositionSwComponentType**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

Prototype

component SwComponent

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

argument (ordered)

possibleApError

Set

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

the used [ApplicationDataType](#page-33-1)s in

**Tags:** atp.Splitkey=dataTypeMapping

[CompositionSwComponentType](#page-35-0). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-35-0).

PhysicalDimensionMappingSet that is applicable in

RPortComSpec.

[DataTypeMappingSet](#page-39-0) \* ref Reference to the DataTypeMapping to be applied for

0..1 ref This reference identifies the

**Stereotypes:** atpSplitable

[ServiceInterface](#page-50-1)s. **Stereotypes:** atpSplitable

the context of the enclosing

4

<span id="page-36-1"></span>**Table A.9: CompositionSwComponentType**

*Note* This meta-class represents the fact that the value of a computation method scale is constant.

*Aggregated by* Compu.compuDefaultValue, [CompuScale.](#page-37-0)[compuInverseValue,](#page-37-1) CompuScaleConstantContents.compu

<span id="page-36-0"></span>**Table A.10: CompuConst**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

5

37 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *Referrable*

Note that this is still independent of the technical implementation in data types. It only specifies the

CompuConstContent 0..1 aggr This is the actual content of the constant compu method scale. **Tags:**

> xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=10 xml.typeElement=false xml.typeWrapperElement=false

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

PhysicalDimension MappingSet

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **CompuConst**

*Base ARObject*

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

compuConst ContentType Const

constantValue Mapping

dataType Mapping

physical Dimension Mapping

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-37-0"></span>**Table A.11: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

a2lDisplayText String 0..1 attr The value of this attribute shall be taken for generating

lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

[CompuConst](#page-36-1) 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

5

38 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

one display text (specifically the OutVal) within the equivalent of the enclosing [CompuMethod](#page-36-0) in A2L.

the case that the scale is not reversible per se.

**Tags:** xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

**Tags:** xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **CompuMethod**

*Class* **CompuScale**

*Base ARObject*

<span id="page-37-1"></span>compuInverse Value

compuScale Contents

*Aggregated by* CompuScales.compuScale

<span id="page-37-2"></span>desc [MultiLanguageOverview](#page-45-0) [Paragraph](#page-45-0)

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

compuInternal ToPhys

compuPhysTo Internal

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

clarification regarding the semantics of the enclosing Cpp

referenced templateType is used in the code generation and the type declaration is defined outside of the enclosing CppImplementationDataType (true) or whether the type definition is embedded inside of the enclosing CppImplementationDataType and the shortName is

template argument required for the language binding.

be summed up. The sum is finally transmitted. The processing has to be done in order of the

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

TemplateArgument.

ignored (false).

0..1 ref This reference identifies the data type of the specific

**Tags:**

4

mask PositiveUnlimitedInteger 0..1 attr In difference to all the other computational methods every

shortLabel [Identifier](#page-43-0) 0..1 attr This element specifies a short name for the particular

symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-38-0"></span>**Table A.12: CompuScale**

upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

allocator Allocator 0..1 ref This reference identifies the applicable allocator. category CategoryString 0..1 attr This attribute shall be used to contribute further

inplace Boolean 0..1 attr This attribute specifies whether the shortName of the

**Table A.13: CppTemplateArgument**

39 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Note* This meta-class has the ability to define properties for template arguments.

*Aggregated by CppImplementationDataType*.templateArgument *Attribute Type Mult. Kind Note*

*Class* **CompuScale**

*Class* **CppTemplateArgument**

*Base ARObject*

templateType CppImplementation DataType

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

modeRequest TypeMap

*Base ARObject*

Type

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

<span id="page-39-1"></span>ImplementationDataType.

AbstractImplementation

*Attribute Type Mult. Kind Note*

*Aggregated by* [DataTypeMappingSet.](#page-39-0)[dataTypeMap](#page-39-3)

DataType

*Class* **DataTypeMappingSet**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

*Class* «atpMixed» **DocumentationBlock** *Package* M2::MSR::Documentation::BlockElements

Condition

*Attribute Type Mult. Kind Note*

displayed in a table cell.

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-33-1) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-39-0"></span>**Table A.14: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-39-1) \* aggr This is one particular association between an Application

<span id="page-39-2"></span>**Table A.15: DataTypeMappingSet**

*Note* This class represents a documentation block. It is made of basic text structure elements which can be

5

40 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Aggregated by* ApplicabilityInfo.remark, AUTOSAR.introduction, BlueprintGenerator.introduction, *BlueprintPolicy*

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

<span id="page-39-3"></span>ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

*Modifiable*.blueprintDerivationGuide, ClientServerOperationBlueprintMapping.blueprintMappingGuide, *DataMapping*.introduction, DefItem.def, *Describable*.introduction, EcucAddInfoParamValue.value, Ecu ResourceEstimation.introduction, Entry.entryContents, FrameMapping.introduction, *GeneralAnnotation*. annotationText, *[Identifiable](#page-41-1)*[.introduction,](#page-42-2) IPduMapping.introduction, ISignalMapping.introduction, Item. itemContents, LabeledItem.itemContents, LifeCycleInfo.remark, *MappingConstraint*.introduction, Msr QueryP2.msrQueryResultP2, [Note.](#page-46-1)[noteText,](#page-46-3) PortDefinedArgumentBlueprint.blueprintMappingGuide, PrmChar.cond, PrmChar.remark, *ScheduleTableEntry*.introduction, *SignalPathConstraint*.introduction, StructuredReq.conflicts, StructuredReq.dependencies, StructuredReq.description, StructuredReq. rationale, StructuredReq.remark, StructuredReq.supportingMaterial, StructuredReq.useCase, SwAxis Type.swGenericAxisDesc, TopicContent.blockLevelContent, TraceableText.text, VariationPoint.blueprint

0..1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

4

block.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Block.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

0..1 aggr This is one particular paragraph.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

documentation block.

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=90

vh.latestBindingTime=postBuild xml.sequenceOffset=100

vh.latestBindingTime=postBuild xml.sequenceOffset=80

vh.latestBindingTime=postBuild xml.sequenceOffset=10

embedded in a documentation block.

This allows to specify requirements/constraints in any

The kind of the trace is specified in the category.

vh.latestBindingTime=postBuild xml.sequenceOffset=40

vh.latestBindingTime=postBuild xml.sequenceOffset=70

vh.latestBindingTime=postBuild xml.sequenceOffset=60

vh.latestBindingTime=postBuild xml.sequenceOffset=50

vh.latestBindingTime=postBuild xml.sequenceOffset=30

provided by an msrquery in the context of Documentation

defList DefList 0..1 aggr This represents a definition list in the documentation

figure MlFigure 0..1 aggr This represents a figure in the documentation block.

formula MlFormula 0..1 aggr This is a formula in the definition block.

list List 0..1 aggr This represents numbered or unnumbered list.

msrQueryP2 MsrQueryP2 0..1 aggr This represents automatically contributed contents

structuredReq StructuredReq 0..1 aggr This aggregation supports structured requirements

trace TraceableText 0..1 aggr This represents traceable text in the documentation block.

5

41 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-40-0"></span>note [Note](#page-46-1) 0..1 aggr This represents a note in the text flow.

labeledList LabeledList 0..1 aggr This represents a labeled list.

*Class* «atpMixed» **DocumentationBlock**

p MultiLanguage

Paragraph

4

**Table A.16: DocumentationBlock**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-41-1)*, *Multilanguage*

hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table A.17: Field**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

42 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Subclasses* [ARPackage,](#page-31-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-41-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-34-2) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget 5

<span id="page-41-0"></span>write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

foreseen to this field.

**Tags:**

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=20

verbatim MultiLanguageVerbatim 0..1 aggr This represents one particular verbatim text.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* ApplicationInterface.attribute, *AtpClassifier*.atpFeature, [ServiceInterface](#page-50-1)[.field](#page-50-3)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Class* «atpMixed» **DocumentationBlock**

*Referrable*, *Referrable*

*Class Identifiable* (abstract)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Class* **Field**

4

4 MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

<span id="page-42-1"></span>adminData [AdminData](#page-32-0) 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-42-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-42-2"></span>introduction [DocumentationBlock](#page-39-2) 0..1 aggr This represents more information about how the object in

5

43 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

*Attribute Type Mult. Kind Note*

<span id="page-42-3"></span>desc [MultiLanguageOverview](#page-45-0) [Paragraph](#page-45-0)

*Class Identifiable* (abstract)

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

4

**Table A.18: Identifiable**

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table A.19: Identifier**

44 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:** xml.attribute=true

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-43-0"></span>programming languages define for their Identifiers.

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Primitive* **Identifier**

**Tags:**

xml.xsd.type=string

<span id="page-44-2"></span>value shall be defined when deriving objects from the

value shall be defined when deriving objects from the

*Class* «atpMixedString» **LLongName**

*Aggregated by* [MultilanguageLongName](#page-45-1)[.l4](#page-45-2)

*Package* M2::MSR::Documentation::TextModel::LanguageDataModel

*Base ARObject*, *LanguageSpecific*, *MixedContentForLongName*

*Package* M2::MSR::Documentation::TextModel::LanguageDataModel

*Aggregated by* IndentSample.l2, [MultiLanguageOverviewParagraph.](#page-45-0)[l2](#page-45-3) *Attribute Type Mult. Kind Note*

*Base ARObject*, *LanguageSpecific*, *[MixedContentForOverviewParagraph](#page-44-1)*

*Class* «atpMixedString» *MixedContentForOverviewParagraph* (abstract)

are used mainly for overview items, e.g. desc.

e EmphasisText 1 aggr This is emphasis text.

ie IndexEntry 1 aggr This is an index entry.

sub Superscript 1 attr This is superscript text.

sup Superscript 1 attr This is subscript text.

ft SlOverviewParagraph 1 aggr This is a foot note within a paragraph.

*Package* M2::MSR::Documentation::TextModel::InlineTextModel

*Subclasses* [LOverviewParagraph,](#page-44-0) SlOverviewParagraph *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* «atpMixedString» **LOverviewParagraph**

l.

*Base ARObject*

*Note* MixedContentForLongNames in one particular language. The language is denoted in the attribute l.

blueprintValue String 0..1 attr This represents a description that documents how the

**Table A.20: LLongName**

*Note* MixedContentForOverviewParagraph in one particular language. The language is denoted in the attribute

blueprintValue String 0..1 attr This represents a description that documents how the

**Table A.21: LOverviewParagraph**

*Note* This is the text model of a restricted paragraph item within a documentation. Such restricted paragraphs

br Br 1 aggr This element is the same as function here as in a HTML

5

45 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

blueprint. **Tags:**

blueprint. **Tags:**

<span id="page-44-1"></span>atp.Status=draft xml.attribute=true

document i.e. it forces a line break.

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=100

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=80

<span id="page-44-0"></span>atp.Status=draft xml.attribute=true

4

trace Traceable 1 ref This allows to place an arbitrary reference to a traceable

xrefTarget XrefTarget 1 aggr This element specifies a reference target which can be

**Table A.22: MixedContentForOverviewParagraph**

Modification.change, Modification.reason, ScaleConstr.desc, SdgCaption.desc, SwRecordLayoutGroup.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

*Aggregated by* Caption.desc, [CompuScale](#page-37-0)[.desc,](#page-37-2) *Describable*.desc, *[Identifiable](#page-41-1)*[.desc,](#page-42-3) LabeledItem.itemLabel,

<span id="page-45-3"></span>l2 [LOverviewParagraph](#page-44-0) 1..\* aggr This represents the text in one particular language.

<span id="page-45-1"></span>**Table A.23: MultiLanguageOverviewParagraph**

*Note* This meta-class represents the ability to specify a long name which acts in the role of a headline. It is intended for human readers. Per language it should be around max 80 characters.

*Aggregated by* AliasNameAssignment.label, *GeneralAnnotation*.label, *MultilanguageReferrable*.longName, [Note.](#page-46-1)[label,](#page-46-4)

**Table A.24: MultilanguageLongName**

46 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**Tags:**

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-45-2"></span>l4 [LLongName](#page-44-2) 1..\* aggr This is the long name in one particular language.

object in documentation.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

<span id="page-45-0"></span>scattered throughout the text. **Tags:** xml.sequenceOffset=50

*Class* «atpMixedString» *MixedContentForOverviewParagraph* (abstract)

tt Tt 1 aggr This is a technical term.

xref Xref 1 aggr This is a cross reference.

*Class* **MultiLanguageOverviewParagraph**

*Class* **MultilanguageLongName**

*Base ARObject*

*Base ARObject*

*Package* M2::MSR::Documentation::TextModel::MultilanguageData

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::TextModel::MultilanguageData

Prms.label, ValueGroup.label *Attribute Type Mult. Kind Note*

*Note* This is the content of a multilingual paragraph in an overview item.

desc, SwRecordLayoutV.desc, VariationPoint.desc

*Class* **Note**

*Package* M2::MSR::Documentation::BlockElements::Note

*Base ARObject*, *DocumentViewSelectable*, *Paginateable*

*Attribute Type Mult. Kind Note*

<span id="page-46-1"></span>or caution notes.

*Aggregated by* [DocumentationBlock.](#page-39-2)[note](#page-40-0)

<span id="page-46-4"></span>label [MultilanguageLong](#page-45-1) [Name](#page-45-1)

*Class* **PPortPrototype**

*Class* **PhysConstrs**

*Base ARObject*

*Aggregated by* DataConstrRule.physConstrs

provided Interface

*Note* This represents a note in a documentation, which may be used to highlight specific issues such as hints

notes e.g. the note icon of inner notes might be omitted while rendering the note.

<span id="page-46-3"></span>noteText [DocumentationBlock](#page-39-2) 1 aggr This is the text content of the note.

noteType NoteTypeEnum 0..1 attr Type of the Note. Default is "HINT"

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *Referrable*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

InternalConstrs) a reference to a Unit.

N.B., Documentation notes can be nested recursively, even if this is not really intended. In case of nested

**Tags:**

<span id="page-46-2"></span>**Table A.25: Note**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-41-1)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-46-0"></span>**Table A.26: PPortPrototype**

*Note* This meta-class represents the ability to express physical constraints. Therefore it has (in opposite to

5

47 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

lowerLimit Limit 0..1 attr This specifies the lower limit of the constraint.

0..1 aggr This label can be used to superseed the default label

useful for noteType="other". **Tags:** xml.sequenceOffset=20

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.attribute=true

**Stereotypes:** isOfType

**Stereotypes:** atpVariation

xml.sequenceOffset=20

vh.latestBindingTime=preCompileTime

**Tags:**

specified by the noteType attribute. It is in particular

consecutive values if the constraint is applied to an axis.

object. Note that this applies only to curves and maps.

In particular, it is the physical unit of the specified limits.

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=80

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

<span id="page-47-0"></span>xml.sequenceOffset=30

ScaleConstr \* aggr This is one particular scale which contributes to the data constraints. **Tags:**

**Tags:**

atp.Status=obsolete xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false

used in curves and maps. **Tags:** xml.sequenceOffset=50

4

maxDiff Numerical 0..1 attr Maximum difference that is permitted between two

maxGradient Numerical 0..1 attr This element specifies the maximum slope that may be

monotony MonotonyEnum 0..1 attr This specifies the monotony constraints on the data

unit Unit 0..1 ref This is the unit to which the physical constraints relate to.

**Table A.27: PhysConstrs**

upperLimit Limit 0..1 attr This specifies the upper limit of the constraint.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints *Note* This class represents an attribute value variation point for positive Integer attributes. Note that this class might be used in the extended meta-model only.

*Base ARObject*, *AttributeValueVariationPoint*, *FormulaExpression*, *SwSystemconstDependentFormula*

**Table A.28: PositiveIntegerValueVariationPoint**

*MultilanguageReferrable*, *PackageableElement*, *ProvidedApServiceInstance*, *Referrable*, *Uploadable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation that is not standardized by AUTOSAR.

<span id="page-47-1"></span>5

48 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Base ARElement*, *ARObject*, *AdaptivePlatformServiceInstance*, *CollectableElement*, *[Identifiable](#page-41-1)*,

**Tags:** atp.recommendedPackage=ServiceInstances

*DesignElement*, *UploadablePackageElement*

*Class* «atpMixedString» **PositiveIntegerValueVariationPoint**

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* VariationPointProxy.valueAccess

*Class* **ProvidedUserDefinedServiceInstance**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

*Class* **PhysConstrs**

scaleConstr (ordered)

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

same as the name of an XML - element.

element, white space should be preserved by applications. It is defined according to xml:space as

**Tags:** xml.attribute=true

xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.enforceMinMultiplicity=true

xml.name=space xml.nsPrefix=xml

**Tags:**

**Tags:**

4

<span id="page-48-1"></span>**Table A.29: ProvidedUserDefinedServiceInstance**

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table A.30: Sd**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not

moderately since all elements should be defined in the meta-model.

InfoComment.sdg, RptHook.sdg, SdgContents.sdg, VariationPoint.sdg

Caption is available, it is possible to establish a reference to the sdg structure.

*Aggregated by* [AdminData](#page-32-0)[.sdg,](#page-32-1) BuildActionEnvironment.sdg, BuildActionInvocator.sdg, BuildActionIoElement.sdg, File

5

49 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Sdg can have various contents as defined by sdgContentsType. Special Data should only be used

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdg

value VerbatimStringPlain 1 attr This is the value of the special data.

*Class* **ProvidedUserDefinedServiceInstance**

*Package* M2::MSR::AsamHdo::SpecialData

*Class* **Sd**

*Base ARObject Aggregated by* SdgContents.sd

*Class* **Sdg**

*Base ARObject*

*Package* M2::MSR::AsamHdo::SpecialData

<span id="page-48-0"></span>explicitly modeled in the meta-model.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Note* This class represents a primitive element in a special data group.

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

Identifiable to the sdg. By this, a shortName etc. can be

same as the name of an XML - element.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=20

**Tags:** xml.attribute=true

assigned to the Sdg.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

With this mapping it is possible to define how specific PortPrototypes are represented in the middleware

ServiceInstance. **Stereotypes:** atpUriDef

ExecutableInstanceRef

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=process

PortPrototype is executed. **Stereotypes:** atpUriDef

Prototypes.

0..1 ref Reference to a ServiceInstance that is represented in the

**InstanceRef implemented by:** PortPrototypeIn

InstanceToPortPrototypeMapping is executed.

that contains the SoftwareComponent and the referenced

Software Component by the mapped group of Port

4

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

sdgCaption SdgCaption 0..1 aggr This aggregation allows to assign the properties of

SdgContents 0..1 aggr This is the content of the Sdg.

<span id="page-49-0"></span>**Table A.31: Sdg**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class represents the ability to assign a transport layer dependent ServiceInstance to a Port

**Tags:** atp.recommendedPackage=ServiceInstanceToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

portPrototype PortPrototype 0..1 iref Reference to a specific PortPrototype that represents the

process Process 0..1 ref Reference to the Process in which the enclosing Service

processDesign ProcessDesign 0..1 ref Reference to the ProcessDesign in which the Executable

**Table A.32: ServiceInstanceToPortPrototypeMapping**

50 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Class* **Sdg**

sdgContents Type

*Class* **ServiceInstanceToPortPrototypeMapping**

in terms of service configuration.

*Attribute Type Mult. Kind Note*

Prototype.

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

serviceInstance AdaptivePlatform

ServiceInstance

*Class* **ServiceInterface**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-50-1"></span>methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-50-3"></span>field [Field](#page-41-0) \* aggr This represents the collection of fields defined in the

<span id="page-50-2"></span>method [ClientServerOperation](#page-34-2) \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-50-0"></span>**Table A.33: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

5

51 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

**Tags:** atp.recommendedPackage=CppImplementationDataTypes

language binding to a C++ Standard Library feature.

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Class* **StdCppImplementationDataType**

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

4

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-51-0"></span>**Table A.34: StdCppImplementationDataType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, Cpp

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

*TypeContextTarget*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataType*, *CppImplementationData*

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, DltArgument.networkRepresentation, FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

5

52 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

be put into one string.

**Tags:** xml.sequenceOffset=235

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

*Class* **StdCppImplementationDataType**

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

Value

Signal.physicalProps

*Attribute Type Mult. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

SwDataDefProps covers various aspects:

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

section itself.

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-36-0) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

5

53 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

dataConstr DataConstr 0..1 ref Data constraint for this data object.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

implementation DataType

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

4

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

[Identifier](#page-43-0) 0..1 attr This is a keyword identifying the mathematical method to

invoked.

5

54 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

swIntendedResolution.

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

*Class* «atpVariation» **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

swInterpolation Method

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.35: SwDataDefProps**

55 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

Numerical \* attr This attribute is used to specify the dimensions of a value

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

*Class* «atpVariation» **SwDataDefProps**

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

[ApplicationPrimitive](#page-33-0)

[DataType](#page-33-0)

*Class* **SymbolProps**

eventReception DefaultValue

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *ImplementationProps*, *Referrable*

*Class* **UserDefinedEventDeployment**

*Class* **UserDefinedFieldDeployment**

[Deployment](#page-55-2)

[Deployment](#page-55-3)

[Deployment](#page-55-2)

*Class* **UserDefinedMethodDeployment**

*Note* UserDefined configuration settings for a Method.

<span id="page-55-5"></span>get [UserDefinedMethod](#page-55-2)

<span id="page-55-4"></span>notifier [UserDefinedEvent](#page-55-3)

<span id="page-55-6"></span>set [UserDefinedMethod](#page-55-2)

*Note* UserDefined configuration settings for a Field.

*Aggregated by ServiceInterfaceDeployment*.fieldDeployment *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Note* UserDefined configuration settings for an Event.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to contribute a part of a namespace.

namespace, SecurityEventDefinition.eventSymbolName

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

<span id="page-55-3"></span>**Table A.36: SymbolProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARObject*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Referrable*, *ServiceEventDeployment Aggregated by ServiceInterfaceDeployment*.eventDeployment, [UserDefinedFieldDeployment.](#page-55-1)[notifier](#page-55-4)

<span id="page-55-0"></span>*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *PortInterface*.

ValueSpecification 0..1 aggr Value used to fill the Event data on the receiver side, if

payload.

<span id="page-55-1"></span>description.

method

method

**Table A.38: UserDefinedFieldDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

5

56 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

*Base ARObject*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Referrable*, *ServiceMethodDeployment*

0..1 aggr This aggregation represents the settings of the get

<span id="page-55-2"></span>0..1 aggr This aggregation represents the settings of the set

0..1 aggr This aggregation represents the settings of the notifier.

**Table A.37: UserDefinedEventDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARObject*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Referrable*, *ServiceFieldDeployment*

less data than expected is received. The value is expected to cover the entire expected event network

The value specification is supposed to take the order of serialized representation of the data on the network, as opposed to the order of elements in a data type

<span id="page-56-3"></span>4

*Aggregated by ServiceInterfaceDeployment*.methodDeployment, [UserDefinedFieldDeployment.](#page-55-1)[get,](#page-55-5) [UserDefinedField](#page-55-1)

**Table A.39: UserDefinedMethodDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.40: UserDefinedServiceInterfaceDeployment**

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappings**</SHORT-NAME>**

57 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<SHORT-NAME>**CppImplementationDataTypes**</SHORT-NAME>**

*Referrable*, *ServiceInterfaceDeployment*, *UploadableDesignElement*, *UploadablePackageElement*

**Tags:** atp.recommendedPackage=ServiceInterfaceDeployments

*Class* **UserDefinedMethodDeployment**

[Deployment](#page-55-1)[.set](#page-55-6)

*Attribute Type Mult. Kind Note* – – – – –

*Note* UserDefined configuration settings for a ServiceInterface.

*Attribute Type Mult. Kind Note* – – – – –

This example outlines to recommended root package structure

"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd"**>**

*Class* **UserDefinedServiceInterfaceDeployment**

*Aggregated by* [ARPackage](#page-31-2)[.element](#page-31-4)

<span id="page-56-0"></span>**A.2 Examples (informative)**

<span id="page-56-2"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

<span id="page-56-1"></span>**A.2.1 Root Package Structure**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS/> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS/> <AR-PACKAGES> <AR-PACKAGE>**

> > > **</AR-PACKAGE> <AR-PACKAGE>**

> > > **</AR-PACKAGE> <AR-PACKAGE>**

> > > **</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**description: High-level vehicle data.**

**Vehicle: type: branch**

**Vehicle.Cabin: type: branch**

**Vehicle.Cabin.Door: type: branch**

**description: Cabin data.**

**description: Door data.**

**<AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<ELEMENTS/> <AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS/> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS/> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-57-0"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

This example shows the use of multiple catalog versions.

"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<SHORT-NAME>**VSS\_4\_1**</SHORT-NAME>**

This example outlines the resulting ARXML Package Structure

**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

**Listing A.1: AUTOSAR ARXML representation of the root package structure**

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**

**Listing A.2: AUTOSAR ARXML Versioned Catalogs**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

58 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**</ELEMENTS> <AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS/> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS/> <AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS/> <AR-PACKAGES/> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AUTOSAR>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**<SHORT-NAME>**Cabin**</SHORT-NAME>**

**<SHORT-NAME>**Door**</SHORT-NAME>**

<span id="page-58-0"></span>**A.2.2 Primitive Type Modelling (informative)**

**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<ELEMENTS/> <AR-PACKAGES>**

**<AR-PACKAGES>**

**<AR-PACKAGE>**

**<ELEMENTS/> <AR-PACKAGES>**

This example outlines the modelling for DataTypeMapping.

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<AR-PACKAGE>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<ELEMENTS>**

**<DATA-TYPE-MAPPING-SET>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

59 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**Listing A.3: AUTOSAR ARXML Branch Package Structure**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**DataTypeMappings**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappingSet**</SHORT-NAME>**

**<APPLICATION-DATA-TYPE-REF DEST=**"

APPLICATION-PRIMITIVE-DATA-TYPE"**>**/ Catalogs/VSS/ApplicationDataTypes/

Vehicle/NominalVoltage**</APPLICATION-DATA**

NominalVoltage**</IMPLEMENTATION-DATA-TYPE**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"STD-CPP -IMPLEMENTATION-DATA-TYPE"**>**/Catalogs/VSS

/ImplementationDataTypes/Vehicle/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**NAME>**

**<DESC>**

**</DESC>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**NominalVoltage**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

> **<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

> **<SHORT-NAME>**ns1**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**<SYMBOL>**vss**</SYMBOL> </SYMBOL-PROPS>**

**<SHORT-NAME>**NominalVoltage**</SHORT-**

**<L-2 L=**"EN"**>**Nominal Voltage of the battery.**</L-2>**

**<SW-DATA-DEF-PROPS-VARIANTS/>**

**-TYPE-REF>**

**-REF> </DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**</ELEMENTS>**

**<ELEMENTS> </ELEMENTS> <AR-PACKAGES>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

60 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<NAMESPACES>**

**</AR-PACKAGES>**

**<ELEMENTS> </ELEMENTS> <AR-PACKAGES>**

**</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> <AR-PACKAGE>**

**<SHORT-NAME>**ns2**</SHORT-NAME> <SYMBOL>**vehicle**</SYMBOL>**

**<SHORT-NAME>**ns3**</SHORT-NAME> <SYMBOL>**powertrain**</SYMBOL>**

**<SHORT-NAME>**ns4**</SHORT-NAME> <SYMBOL>**tractionbattery**</SYMBOL>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/ StdTypes/uint16\_t**</TYPE-REFERENCE-**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</NAMESPACES>**

**REF>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**<AR-PACKAGE UUID=**"68d89532-bd07-4f66-907b-3b7e50daa1f8"**>**

**Listing A.4: AUTOSAR ARXML Data Type Mapping**

This example outlines the namespace modelling for StdCppImplementationDataType.

61 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd

**</AR-PACKAGES>**

**</AR-PACKAGE>**

**<SHORT-NAME>**StdTypes**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint16\_t**</SHORT-NAME>**

**</AR-PACKAGES>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**</AR-PACKAGE>**

**</AR-PACKAGES> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS/> <AR-PACKAGES>**

**</AR-PACKAGES> </AUTOSAR>**

> "**> <AR-PACKAGES>**

> > **<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-60-0"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

**EMITTER>**

**<SHORT-NAME>**Door**</SHORT-NAME>**

**<NAMESPACES>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**StdTypes**</SHORT-NAME>**

**Listing A.5: AUTOSAR ARXML Namespaces**

62 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**</NAMESPACES>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<ELEMENTS>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**</AR-PACKAGES>**

**</AR-PACKAGE>**

**</AR-PACKAGES>**

**</AUTOSAR>**

**</ELEMENTS> <AR-PACKAGES/>**

**<ELEMENTS/> <AR-PACKAGES>**

**</AR-PACKAGE> <AR-PACKAGE>**

**<SHORT-NAME>**isLocked**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

> **<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

> **<SHORT-NAME>**ns1**</SHORT-NAME>**

**<SHORT-NAME>**ns2**</SHORT-NAME> <SYMBOL>**vehicle**</SYMBOL>**

**<SHORT-NAME>**ns3**</SHORT-NAME>**

**<SHORT-NAME>**ns4**</SHORT-NAME>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<AR-PACKAGE UUID=**"68d89532-bd07-4f66-907b-3b7e50daa1f8"**>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**bool**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/StdTypes/bool**</TYPE-REFERENCE-REF>**

**<SYMBOL>**cabin**</SYMBOL>**

**<SYMBOL>**door**</SYMBOL>**

**<SYMBOL>**vss**</SYMBOL>**

**<ELEMENTS>**

<span id="page-62-0"></span>**A.2.3 C++ Keywords**

• alignas (C++11)

• alignof (C++11)

• atomic\_cancel (TM TS)

• atomic\_commit (TM TS)

• atomic\_noexcept (TM TS)

• and

• asm

• "auto"

• bitor

• bool

• break

• case

• catch

• char

• class

• compl

• const

• char8\_t (C++20)

• char16\_t (C++11)

• char32\_t (C++11)

• concept (C++20)

• consteval (C++20)

• constexpr (C++11)

• constinit (C++20)

63 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

• const\_cast

• continue

• "bitand"

• and\_eq

The following items are currently C++ keywords:

• co\_await (C++20)

• co\_return (C++20)

• co\_yield (C++20)

• decltype (C++11)

• default

• delete

• double

• else

• enum

• explicit

• export

• extern

• false

• float

• for

• friend

• goto

• inline

• int

• long

• new

• not

• not\_eq

• mutable

• namespace

• noexcept (C++11)

• nullptr (C++11)

64 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

• if

• dynamic\_cast

• do

• operator

• or

• or\_eq

• private

• public

• reflexpr

• register

• return

• short

• signed

• sizeof

• static

• struct

• switch

• template

• this

• throw

• true

• try

• typedef

• typeid

• union

• typename

• static\_cast

• synchronized

• reinterpret\_cast

• requires (C++20)

• static\_assert (C++11)

• thread\_local (C++11)

65 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

• protected

• unsigned

• using

• virtual

• volatile

• wchar\_t

• while

• xor\_eq

**<AR-PACKAGES>**

**<AR-PACKAGE>**

**<ELEMENTS/> <AR-PACKAGES>**

This example outlines the data constraint modelling

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<AR-PACKAGE>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<ELEMENTS>**

**<DESC>**

**<DATA-CONSTR>**

**-2> </DESC>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE>**

66 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**NominalVoltage**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**NominalVoltageDC**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Nominal Voltage of the battery.**</L**

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR"**>**/ Catalogs/VSS/ApplicationDataTypes/ NominalVoltageDC**</DATA-CONSTR-REF>**

<span id="page-65-0"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<ELEMENTS/> <AR-PACKAGES>**

• xor

• void

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</**

**<UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**65535**</**

**<PHYS-CONSTRS>**

**Listing A.6: AUTOSAR ARXML data constraint**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

67 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**</DATA-CONSTR> </ELEMENTS> <AR-PACKAGES> </AR-PACKAGES>**

**</AR-PACKAGE>**

**</AR-PACKAGES>**

**</AR-PACKAGE>**

**</AR-PACKAGES> </AR-PACKAGE>**

**description: High-level vehicle data.**

**description: Nominal Voltage of the battery.**

**description: Nominal Voltage of the battery.**

**'SAE\_0', # No Driving Automation 'SAE\_1', # Driver Assistance 'SAE\_2', # Partial Driving Automation 'SAE\_3', # Conditional Driving Automation 'SAE\_4', # High Driving Automation 'SAE\_5' # Full Driving Automation**

**comment: Nominal voltage typically refers to voltage of fully charged battery when delivering rated capacity.**

**comment: Nominal voltage typically refers to voltage of fully charged battery when delivering rated capacity.**

**description: Indicates the highest level of driving automation according to the SAE J3016 taxonomy the vehicle is capable of.**

<span id="page-66-0"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**</AR-PACKAGES> </AUTOSAR>**

**Vehicle.NominalVoltage: datatype: uint16[] type: attribute unit: V**

**Vehicle.NominalVoltage: datatype: uint16 type: attribute unit: V**

**SupportedAutonomyLevel: datatype: string type: attribute allowed: [**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES>**

**Vehicle: type: branch**

**]**

**LOWER-LIMIT>**

**UPPER-LIMIT> </PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**SupportedAutonomyLevel**</SHORT-NAME>**

**<SHORT-NAME>**SupportedAutonomyLevelCM**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Indicates the highest level of autonomy according to SAE J3016 taxonomy the vehicle is

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/Catalogs/VSS /ApplicationDataTypes/SupportedAutonomyLevelCM**</**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

capable of.**</L-2>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**COMPU-METHOD-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<SYMBOL>**SAE\_0**</SYMBOL>**

**<SYMBOL>**SAE\_1**</SYMBOL>**

**<SYMBOL>**SAE\_2**</SYMBOL>**

**<SYMBOL>**SAE\_3**</SYMBOL>**

**<SYMBOL>**SAE\_4**</SYMBOL>**

**<SYMBOL>**SAE\_5**</SYMBOL>**

**<LOWER-LIMIT>**0**</LOWER-LIMIT> <UPPER-LIMIT>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT>**1**</LOWER-LIMIT> <UPPER-LIMIT>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT>**2**</LOWER-LIMIT> <UPPER-LIMIT>**2**</UPPER-LIMIT>**

**<LOWER-LIMIT>**3**</LOWER-LIMIT> <UPPER-LIMIT>**3**</UPPER-LIMIT>**

**<LOWER-LIMIT>**4**</LOWER-LIMIT> <UPPER-LIMIT>**4**</UPPER-LIMIT>**

**<LOWER-LIMIT>**5**</LOWER-LIMIT> <UPPER-LIMIT>**5**</UPPER-LIMIT>**

68 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<COMPU-INTERNAL-TO-PHYS>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<COMPU-METHOD>**

**</COMPU-SCALES>**

The following sections outlines a variable size array in VSS.

The resulting ARXML representations from that VSS array.

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

69 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**</COMPU-METHOD>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-68-0"></span>**A.2.4 Complex Type Modelling**

**# The vehicle branch for highlevel vehicle signals**

**# Include the Vehicle/Vehicle.vspec file and attach**

**description: Nominal Voltage of the battery. comment: Nominal voltage typically refers to voltage**

**battery when delivering rated capacity.**

<span id="page-68-2"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**description: High-level vehicle data.**

<span id="page-68-1"></span>**A.2.4.1 Variable Size Arrays**

**</AUTOSAR>**

**#**

**# Vehicle: type: branch**

**# and attributes.**

**# all its signals under the # Vehicle branch created above.**

**of fully charged**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

**Vehicle.NominalVoltage: datatype: uint16[] type: attribute unit: V**

**</COMPU-INTERNAL-TO-PHYS>**

**Listing A.7: AUTOSAR ARXML representation of Enumeration**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<ELEMENT>**

**</ELEMENT>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-69-0"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<NAMESPACES>**

**<SYMBOL-PROPS>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS>**

**Type**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-ARRAY-DATA-TYPE>**

**<CATEGORY>**ARRAY**</CATEGORY>**

**SEMANTICS>**

**</APPLICATION-ARRAY-DATA-TYPE>**

**Listing A.8: AUTOSAR ARXML representation of the Variable Size Application Array Data**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**NominalVoltage**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

70 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**NominalVoltage**</SHORT-NAME>**

**<SHORT-NAME>**NominalVoltage\_ARRAY**</SHORT-NAME>**

**<SHORT-NAME>**ARRAY\_ELEMENT**</SHORT-NAME>**

NominalVoltage**</TYPE-TREF>**

**<L-2 L=**"EN"**>**Nominal Voltage of the battery.**</L-2>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/ Catalogs/VSS/ApplicationDataTypes/Vehicle/

**<ARRAY-SIZE-SEMANTICS>**VARIABLE-SIZE**</ARRAY-SIZE-**

**<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

**<SHORT-NAME>**ns1**</SHORT-NAME>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<SHORT-NAME>**NominalVoltage\_ARRAY**</SHORT-NAME>**

NominalVoltage**</TEMPLATE-TYPE-REF>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA-

TYPE"**>**/AUTOSAR/StdTypes/uint16\_t**</TYPE-REFERENCE-REF>**

**<TEMPLATE-TYPE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA-TYPE"**>**/Catalogs/VSS/ImplementationDataTypes/

**<SYMBOL>**vss**</SYMBOL>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE> <STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**ARRAY**</CATEGORY>**

**<CPP-TEMPLATE-ARGUMENT>**

**</CPP-TEMPLATE-ARGUMENT>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<AR-PACKAGE UUID=**"68d89532-bd07-4f66-907b-3b7e50daa1f8"**>**

**Listing A.9: AUTOSAR ARXML representation of the Variable Size Implementation Array**

71 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<TEMPLATE-ARGUMENTS>**

**</TEMPLATE-ARGUMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<SHORT-NAME>**StdTypes**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint16\_t**</SHORT-NAME>**

**<ELEMENTS /> <AR-PACKAGES>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-70-0"></span>**A.2.4.2 Fixed Size Arrays**

**</AUTOSAR>**

**Data Type**

**Vehicle:**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</NAMESPACES>**

**type: branch**

**Vehicle.NominalVoltage: datatype: uint16[] type: attribute unit: V**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

**description: High-level vehicle data.**

**description: Nominal Voltage of the battery. comment: Nominal voltage typically refers to voltage of fully charged**

**battery when delivering rated capacity.**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<ELEMENT>**

**</ELEMENT>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-ARRAY-DATA-TYPE>**

**<CATEGORY>**ARRAY**</CATEGORY>**

**SEMANTICS>**

**</APPLICATION-ARRAY-DATA-TYPE>**

72 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**NominalVoltage**</SHORT-NAME>**

**<SHORT-NAME>**NominalVoltage\_ARRAY**</SHORT-NAME>**

**<SHORT-NAME>**ARRAY\_ELEMENT**</SHORT-NAME>**

NominalVoltage**</TYPE-TREF>**

**<L-2 L=**"EN"**>**Nominal Voltage of the battery.**</L-2>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/ Catalogs/VSS/ApplicationDataTypes/Vehicle/

**<MAX-NUMBER-OF-ELEMENTS>**10**</MAX-NUMBER-OF-ELEMENTS>**

**<ARRAY-SIZE-SEMANTICS>**FIXED-SIZE**</ARRAY-SIZE-**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**Listing A.10: AUTOSAR ARXML representation of the Fixed Size Application Array Data**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**NominalVoltage**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

> **<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

> **<SHORT-NAME>**ns1**</SHORT-NAME>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<SHORT-NAME>**NominalVoltage\_ARRAY**</SHORT-NAME>**

NominalVoltage**</TEMPLATE-TYPE-REF>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

73 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA-

TYPE"**>**/AUTOSAR/StdTypes/uint16\_t**</TYPE-REFERENCE-REF>**

**<TEMPLATE-TYPE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA-TYPE"**>**/Catalogs/VSS/ImplementationDataTypes/

**<SYMBOL>**vss**</SYMBOL>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE> <STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**ARRAY**</CATEGORY> <ARRAY-SIZE>**10**</ARRAY-SIZE>**

**<CPP-TEMPLATE-ARGUMENT>**

**</CPP-TEMPLATE-ARGUMENT>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<TEMPLATE-ARGUMENTS>**

**</TEMPLATE-ARGUMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**</AR-PACKAGE> </AR-PACKAGES>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<NAMESPACES>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</NAMESPACES>**

**</AUTOSAR>**

**Type**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**description: A struct datatype containing info for each delivery**

<span id="page-73-1"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**</AUTOSAR>**

**Data Type**

**Types: type: branch Types.DeliveryInfo: type: struct**

<span id="page-73-0"></span>**A.2.4.3 Struct Types**

**Types.DeliveryInfo.Address: datatype: string type: property**

**Types.DeliveryInfo.Receiver: datatype: string type: property**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

**description: Destination address**

**description: Name of receiver**

**<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<SHORT-NAME>**StdTypes**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint16\_t**</SHORT-NAME>**

**Listing A.11: AUTOSAR ARXML representation of the Fixed Size Implementation Array**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

74 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<SHORT-NAME>**Types**</SHORT-NAME>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<ELEMENTS>**

**</ELEMENTS>**

**</ELEMENTS> <AR-PACKAGES />**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-74-0"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**</AUTOSAR>**

**<APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Address**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Receiver**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-RECORD-DATA-TYPE>**

each delivery**</L-2>**

**<CATEGORY>**STRUCTURE**</CATEGORY>**

**<APPLICATION-RECORD-ELEMENT>**

**<CATEGORY>**VALUE**</CATEGORY>**

Address**</TYPE-TREF> </APPLICATION-RECORD-ELEMENT> <APPLICATION-RECORD-ELEMENT>**

**<CATEGORY>**VALUE**</CATEGORY>**

Receiver**</TYPE-TREF> </APPLICATION-RECORD-ELEMENT>**

**</APPLICATION-RECORD-DATA-TYPE>**

**Listing A.12: AUTOSAR ARXML representation of the Application Struct Data Type**

75 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<SHORT-NAME>**Address**</SHORT-NAME>**

**<SHORT-NAME>**Receiver**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Destination address**</L-2>**

**<L-2 L=**"EN"**>**Name of receiver**</L-2>**

**<SHORT-NAME>**DeliveryInfo**</SHORT-NAME>**

**<L-2 L=**"EN"**>**A struct datatype containing info for

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **>**/Catalogs/VSS/ApplicationDataTypes/Types/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **>**/Catalogs/VSS/ApplicationDataTypes/Types/

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Dynamic string implementation.**</L-2>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**String**</SHORT-NAME>**

**<CATEGORY>**STRING**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**Types**</SHORT-NAME>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**Receiver**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

> **<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

> **<SHORT-NAME>**ns1**</SHORT-NAME>**

String**</TYPE-REFERENCE-REF> </STD-CPP-IMPLEMENTATION-DATA-TYPE> <STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**Address**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

> **<SHORT-NAME>**ns0**</SHORT-NAME> <SYMBOL>**covesa**</SYMBOL>**

> **<SHORT-NAME>**ns1**</SHORT-NAME>**

76 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA -TYPE"**>**/Catalogs/VSS/ImplementationDataTypes/

**<SYMBOL>**vss**</SYMBOL>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS>**

**<DESC>**

**</DESC>**

**<ELEMENTS>**

**<NAMESPACES>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</NAMESPACES>**

**<NAMESPACES>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</ELEMENTS> <AR-PACKAGES> <AR-PACKAGE>**

**<SYMBOL>**vss**</SYMBOL>**

String**</TYPE-REFERENCE-REF> </STD-CPP-IMPLEMENTATION-DATA-TYPE> <STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**STRUCTURE**</CATEGORY>**

**REFERENCE-REF>**

**-REFERENCE-REF>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**Listing A.13: AUTOSAR ARXML representation of the Implementation Struct Data Type**

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd

**<TYPE-REFERENCE>**

**</TYPE-REFERENCE>**

**<TYPE-REFERENCE>**

**</TYPE-REFERENCE>**

**</SUB-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-76-0"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

**<SHORT-NAME>**VehicleIdentification**</SHORT-NAME>**

77 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**</AUTOSAR>**

"**> <AR-PACKAGES>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**DeliveryInfo**</SHORT-NAME>**

**<CPP-IMPLEMENTATION-DATA-TYPE-ELEMENT> <SHORT-NAME>**Address**</SHORT-NAME>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-

**</CPP-IMPLEMENTATION-DATA-TYPE-ELEMENT> <CPP-IMPLEMENTATION-DATA-TYPE-ELEMENT> <SHORT-NAME>**Receiver**</SHORT-NAME>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-

**</CPP-IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

IMPLEMENTATION-DATA-TYPE"**>**/Catalogs/VSS/ ImplementationDataTypes/Types/Address**</TYPE-**

IMPLEMENTATION-DATA-TYPE"**>**/Catalogs/VSS/ ImplementationDataTypes/Types/Receiver**</TYPE**

**<TYPE-EMITTER>**TYPE\_EMITTER\_ARA**</TYPE-EMITTER>**

**<TYPE-REFERENCE-REF DEST=**"STD-CPP-IMPLEMENTATION-DATA -TYPE"**>**/Catalogs/VSS/ImplementationDataTypes/

**</SYMBOL-PROPS>**

**</NAMESPACES>**

**<SUB-ELEMENTS>**

**<L-2 L=**"EN"**>**17-character Vehicle Identification Number (VIN) as defined by ISO 3779.**</L-2>**

**<SD GID=**"myVSSKey"**>**myVSSValue**</SD>**

**<SD GID=**"anotherVSSKey"**>**anotherVSSValue**</SD**

**<SHORT-NAME>**VIN**</SHORT-NAME>**

**<CATEGORY>**STRING**</CATEGORY>**

**<SDG GID=**"VSS"**>**

**>**

**Listing A.14: AUTOSAR ARXML representation of arbitrary VSS node key value pairs**

This is an example of the VISS specific model extensions. Note that model extensions

<span id="page-77-1"></span>**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**UserDefinedVISSBindingExtensionModel**</SHORT-NAME>**

**<SHORT-NAME>**ProvidedVISSServiceInstanceExtension**</SHORT-**

**<EXTENDS-META-CLASS>**ProvidedUserDefinedServiceInstance**</**

**</SDG>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**</SDGS> </ADMIN-DATA>**

**<DESC>**

**</DESC>**

**</ELEMENTS>**

<span id="page-77-0"></span>**A.2.5 VISS Specific Model Extension**

are not part of the main arxml model file. **<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA> <SDG-CLASSES>**

**<SDG-CLASS>**

**NAME>**

**<ATTRIBUTES>**

**<SHORT-NAME>**Extensions**</SHORT-NAME>**

**<SHORT-NAME>**ADAPTIVE**</SHORT-NAME>**

**<SD>**1.0.0**</SD>**

**<SDG GID=**"VISSMex-version"**>**

**EXTENDS-META-CLASS>**

**<!-- Provided VISS Service Instance -->**

78 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**</AR-PACKAGE>**

**</AR-PACKAGES>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS> <SDG-DEF>**

**</AUTOSAR>**

**<ADMIN-DATA> <SDGS>**

**<SDG-AGGREGATION-WITH-VARIATION>**

**<VARIATION>**false**</VARIATION>**

**</SDG-AGGREGATION-WITH-VARIATION>**

**<SDG-PRIMITIVE-ATTRIBUTE>**

**<CATEGORY>**STRING**</CATEGORY>**

**</SDG-PRIMITIVE-ATTRIBUTE>**

**<SHORT-NAME>**Version**</SHORT-NAME>**

**<SHORT-NAME>**major**</SHORT-NAME>**

integer)**</L-2>**

**<CATEGORY>**INTEGER**</CATEGORY>**

**<SHORT-NAME>**minor**</SHORT-NAME>**

**<CATEGORY>**INTEGER**</CATEGORY>**

79 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<SDG-PRIMITIVE-ATTRIBUTE>**

**<MAX>**0xFFFFFFFF**</MAX>**

**</SDG-PRIMITIVE-ATTRIBUTE> <SDG-PRIMITIVE-ATTRIBUTE>**

**</ATTRIBUTES> </SDG-CLASS> <SDG-CLASS>**

**<DESC>**

**</ATTRIBUTES> </SDG-CLASS> <SDG-CLASS>**

**<ATTRIBUTES>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<MIN>**0**</MIN>**

service offers.**</L-2>**

**> </DESC>**

**<DESC>**

**</DESC> <ATTRIBUTES>**

**<SHORT-NAME>**userDefinedVISSBinding**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

UserDefinedVISSBindingExtensionModel/ ProvidedVISSServiceInstance**</SUB-SDG-REF>**

**<SHORT-NAME>**ProvidedVISSServiceInstance**</SHORT-NAME>**

**<SHORT-NAME>**vssInstancePath**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

This minor version is only relevant for skeleton-side

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<L-2 L=**"FOR-ALL"**>**Stores the VISS Binding data of the ProvidedUserDefinedServiceInstance**</L-2>**

**<L-2 L=**"FOR-ALL"**>**The service instance vss path**</L-2**

**<L-2 L=**"FOR-ALL"**>**The major version (32 bit unsigned

**<L-2 L=**"FOR-ALL"**>**The minor version (32 bit unsigned integer) of all offered service instances.

**<SUB-SDG-REF DEST=**"SDG-CLASS"**>**/Extensions/ADAPTIVE/

**<MAX>**0xFFFFFFFE**</MAX>**

**</SDG-PRIMITIVE-ATTRIBUTE>**

**</EXTENDS-META-CLASS>**

**<!-- VISS Service Interface Deployment -->**

**<SDG-AGGREGATION-WITH-VARIATION>**

**<VARIATION>**false**</VARIATION>**

**</SDG-AGGREGATION-WITH-VARIATION>**

**<SDG-PRIMITIVE-ATTRIBUTE>**

**<MAX>**0xFFFFFFFF**</MAX>**

**</SDG-PRIMITIVE-ATTRIBUTE>**

VISSBindingServiceInterfaceDeploymentExtension**</SHORT-**

**<EXTENDS-META-CLASS>**UserDefinedServiceInterfaceDeployment

**<SHORT-NAME>**userDefinedVISSBinding**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

UserDefinedVISSBindingExtensionModel/

**<SUB-SDG-REF DEST=**"SDG-CLASS"**>**/Extensions/ADAPTIVE/

**<SHORT-NAME>**VISSBindingServiceInterfaceDeployment**</SHORT-**

**<L-2 L=**"FOR-ALL"**>**Stores the VISSBinding data of the UserDefinedServiceInterfaceDeployment**</L-2>**

**<SHORT-NAME>**serviceInterfacePath**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**serviceInterfaceVersion**</SHORT-NAME>**

**<SUB-SDG-REF DEST=**"SDG-CLASS"**>**/Extensions/ADAPTIVE/

UserDefinedVISSBindingExtensionModel/Version**</SUB-**

interface(string)**</L-2>**

**<CATEGORY>**INTEGER**</CATEGORY>**

**<SDG-AGGREGATION-WITH-VARIATION>**

**<VARIATION>**false**</VARIATION>**

**</SDG-AGGREGATION-WITH-VARIATION>**

80 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<L-2 L=**"FOR-ALL"**>**The VSS type path of the service

VISSBindingServiceInterfaceDeployment**</SUB-SDG-REF**

**<MIN>**0**</MIN>**

**</ATTRIBUTES> </SDG-CLASS>**

**NAME>**

**<ATTRIBUTES>**

**>**

**</ATTRIBUTES> </SDG-CLASS> <SDG-CLASS>**

**NAME>**

**<DESC>**

**</DESC>**

**<MIN>**0**</MIN>**

**SDG-REF>**

**</ATTRIBUTES> </SDG-CLASS>**

**<DESC>**

**</DESC> <ATTRIBUTES>**

**<SDG-CLASS> <SHORT-NAME>**

**<SHORT-NAME>**VISSBindingEventDeploymentExtension**</SHORT-**

**<EXTENDS-META-CLASS>**UserDefinedEventDeployment**</EXTENDS-**

**<SHORT-NAME>**userDefinedVISSBinding**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

UserDefinedVISSBindingExtensionModel/ VISSBindingEventDeployment**</SUB-SDG-REF>**

**<SHORT-NAME>**VISSBindingEventDeployment**</SHORT-NAME>**

UserDefinedEventDeployment**</L-2>**

**<L-2 L=**"FOR-ALL"**>**Stores the VISSBinding data of the

**<SHORT-NAME>**VISSBindingMethodDeploymentExtension**</SHORT-**

**<EXTENDS-META-CLASS>**UserDefinedMethodDeployment**</EXTENDS-**

**<SHORT-NAME>**userDefinedVISSBinding**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

UserDefinedVISSBindingExtensionModel/ VISSBindingMethodDeployment**</SUB-SDG-REF>**

**<SHORT-NAME>**VISSBindingMethodDeployment**</SHORT-NAME>**

UserDefinedMethodDeployment**</L-2>**

81 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<L-2 L=**"FOR-ALL"**>**Stores the VISSBinding data of the

**<SUB-SDG-REF DEST=**"SDG-CLASS"**>**/Extensions/ADAPTIVE/

**<SUB-SDG-REF DEST=**"SDG-CLASS"**>**/Extensions/ADAPTIVE/

**<SDG-CLASS>**

**NAME>**

**<ATTRIBUTES>**

**</ATTRIBUTES> </SDG-CLASS> <SDG-CLASS>**

**<ATTRIBUTES />**

**NAME>**

**<ATTRIBUTES>**

**</ATTRIBUTES> </SDG-CLASS> <SDG-CLASS>**

**<ATTRIBUTES />**

**<DESC>**

**</DESC>**

**</SDG-CLASS> </SDG-CLASSES>**

**</SDG-DEF> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**META-CLASS>**

**<DESC>**

**</DESC>**

**</SDG-CLASS> <SDG-CLASS>**

**META-CLASS>**

**<SDG-AGGREGATION-WITH-VARIATION>**

**<VARIATION>**false**</VARIATION>**

**</SDG-AGGREGATION-WITH-VARIATION>**

**<SDG-AGGREGATION-WITH-VARIATION>**

**<VARIATION>**false**</VARIATION>**

**</SDG-AGGREGATION-WITH-VARIATION>**

**Listing A.15: VISS Model Extension**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**ServiceInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**<HAS-GETTER>**true**</HAS-GETTER> <HAS-NOTIFIER>**true**</HAS-NOTIFIER> <HAS-SETTER>**true**</HAS-SETTER>**

**<SHORT-NAME>**VISSIPServiceInterfaceDeployments**</SHORT-NAME>**

c6478d055292"**>**

**<SERVICE-INTERFACE UUID=**"29987d97-5605-49a8-a378-

**<FIELD UUID=**"17b45063-f713-4904-bb60-37969a7ce346"**> <SHORT-NAME>**LowVoltageSystemState**</SHORT-NAME> <!--<TYPE-TREF DEST=**"STD-CPP-IMPLEMENTATION-DATA-TYPE"**>/Catalogues/ImplementationDataTypes/**

> **VehicleSignalSpecification/Vehicle/ LowVoltageSystemState</TYPE-TREF>-->**

**</AR-PACKAGES>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

<span id="page-81-0"></span>**A.2.6 User Defined VISS Service Deployments**

**<SHORT-NAME>**Catalogs**</SHORT-NAME>**

**<SHORT-NAME>**VSS**</SHORT-NAME>**

**<ELEMENTS>**

**<FIELDS>**

**</FIELD> </FIELDS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<ELEMENTS /> <AR-PACKAGES> <AR-PACKAGE>**

**</SERVICE-INTERFACE>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

82 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-81-1"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**</AUTOSAR>**

VISSMex:VISSBindingServiceInterfaceDeploymentExtension

VISSBindingServiceInterfaceDeployment" **/>**

**<USER-DEFINED-SERVICE-INTERFACE-DEPLOYMENT>**

**<SD GID=**"VISSMex-version"**>**1.0.0**</SD> <SDG GID=**"userDefinedVISSBinding"**>**

**<SHORT-NAME>**LowVoltageSystemState**</SHORT-NAME>**

**<SHORT-NAME>**getLowVoltageSystemState**</SHORT-**

**<SD GID=**"VISSMex-version"**>**1.0.0**</SD> <SDG GID=**"userDefinedVISSBinding"**>**

**<SHORT-NAME>**onLowVoltageSystemState**</SHORT-NAME**

**<SD GID=**"VISSMex-version"**>**1.0.0**</SD> <SDG GID=**"userDefinedVISSBinding"**>**

**<SDG GID=**"VISSBindingMethodDeployment"

VISSMex:VISSBindingEventDeploymentExtension

**<SDG GID=**"VISSBindingEventDeployment" **/**

VISSMex:VISSBindingMethodDeploymentExtension

**<FIELD-REF DEST=**"FIELD"**>**/Catalogs/VSS/ ServiceInterfaces/Vehicle/Vehicle/ LowVoltageSystemState**</FIELD-REF>**

**<SHORT-NAME>**Vehicle**</SHORT-NAME>**

**<ADMIN-DATA> <SDGS>**

**<SDG GID=**"

"**>**

**</SDG> </SDG> </SDGS> </ADMIN-DATA>**

**<FIELD-DEPLOYMENTS>**

**NAME> <ADMIN-DATA> <SDGS>**

**<SDG GID=**"

"**>**

**</SDG> </SDG> </SDGS> </ADMIN-DATA>**

**<SDG GID=**"

"**>**

**</SDG> </SDG> </SDGS> </ADMIN-DATA>**

**>**

**</USER-DEFINED-FIELD-DEPLOYMENT>**

83 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**/>**

**<GET>**

**</GET> <NOTIFIER>**

> **> <ADMIN-DATA> <SDGS>**

**</NOTIFIER>**

**<SDG GID=**"

**<USER-DEFINED-FIELD-DEPLOYMENT>**

**</FIELD-DEPLOYMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-83-0"></span>**A.2.7 Provided Service Instances**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**</AR-PACKAGES>**

**</AUTOSAR>**

<span id="page-83-1"></span>**<?xml version=**'1.0' **encoding=**'UTF-8'**?>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

**<SHORT-NAME>**APIGateway**</SHORT-NAME>**

**<ADMIN-DATA> <SDGS>**

**<PROVIDED-USER-DEFINED-SERVICE-INSTANCE> <SHORT-NAME>**P\_Vehicle**</SHORT-NAME>**

**</SDG>**

**INTERFACE-DEPLOYMENT-REF>--> </PROVIDED-USER-DEFINED-SERVICE-INSTANCE>**

**Listing A.17: Provided User Defined Service Instance Model**

84 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**<!--<SERVICE-INTERFACE-DEPLOYMENT-REF DEST=**"USER-

**</SDG>**

**<SDG GID=**"

"**>**

**</SDG>**

**</SDGS> </ADMIN-DATA>**

**</AUTOSAR>**

"**> <AR-PACKAGES>** **</USER-DEFINED-SERVICE-INTERFACE-DEPLOYMENT>**

**Listing A.16: User Defined Service Interface Deployments**

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd

VISSMex:ProvidedVISSServiceInstanceExtension

**<SDG GID=**"ProvidedVISSServiceInstance"**> <SD GID=**"vssPath"**>**Vehicle**</SD>**

**<SD GID=**"VISSMex-version"**>**1.0.0**</SD> <SDG GID=**"userDefinedVISSBinding"**>**

DEFINED-SERVICE-INTERFACE-DEPLOYMENT"**>/Catalogs/VSS/ VISSServiceInterfaceDeployments/Vehicle</SERVICE-**

<span id="page-84-0"></span>**B Change History of AUTOSAR Traceable Items**

[\[AP\\_TR\\_VSS\\_01019\]](#page-11-2) VSS Branch Mapping for Types as ARPackage Structure

[\[AP\\_TR\\_VSS\\_02001\]](#page-11-3) VSS Primitive Implementation Data Types

[\[AP\\_TR\\_VSS\\_02022\]](#page-13-0) StdCppImplementationDataType Name

[\[AP\\_TR\\_VSS\\_02023\]](#page-13-1) StdCppImplementationDataType Namespace

[\[AP\\_TR\\_VSS\\_02071\]](#page-14-5) VSS Primitive Types Boundary Restrictions

[\[AP\\_TR\\_VSS\\_03102\]](#page-16-3) Application Array Data Type Reference

[\[AP\\_TR\\_VSS\\_03105\]](#page-16-6) Application Array Element Data Type [\[AP\\_TR\\_VSS\\_03106\]](#page-16-7) Application Array Element Name [\[AP\\_TR\\_VSS\\_03110\]](#page-17-1) C++ Implementation Array Data Type

[\[AP\\_TR\\_VSS\\_03111\]](#page-17-2) C++ Implementation Array Data Reference

5

85 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

links in the document.

**TOSAR Release R24-11**

[\[AP\\_TR\\_VSS\\_01018\]](#page-10-2) Package VSS Versions

[\[AP\\_TR\\_VSS\\_02003\]](#page-12-2) VSS Primitive String Type [\[AP\\_TR\\_VSS\\_02010\]](#page-12-3) Application Data Type

[\[AP\\_TR\\_VSS\\_02011\]](#page-12-4) Application Data Type Name [\[AP\\_TR\\_VSS\\_02021\]](#page-12-5) StdCppImplementationDataType

[\[AP\\_TR\\_VSS\\_02051\]](#page-13-2) DataTypeMappingSet Location

[\[AP\\_TR\\_VSS\\_02061\]](#page-14-1) Data Constraint per Data Type

[\[AP\\_TR\\_VSS\\_02072\]](#page-15-0) VSS String Enum Restrictions

[\[AP\\_TR\\_VSS\\_03101\]](#page-16-2) Application Array Data Type

[\[AP\\_TR\\_VSS\\_03104\]](#page-16-5) Application Array Name

[\[AP\\_TR\\_VSS\\_03103\]](#page-16-4) Application Array Size Handling

[\[AP\\_TR\\_VSS\\_02052\]](#page-13-3) DataTypeMapping

[\[AP\\_TR\\_VSS\\_02402\]](#page-19-1) VSS Units

[\[AP\\_TR\\_VSS\\_02062\]](#page-14-2) Data Constraint Limits [\[AP\\_TR\\_VSS\\_02063\]](#page-14-3) Data Constraint Location [\[AP\\_TR\\_VSS\\_02064\]](#page-14-4) Data Constraint Naming

**Number Heading** [\[AP\\_TR\\_VSS\\_01010\]](#page-9-3) Catalog VSS

<span id="page-84-2"></span>**B.1.1 Added Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-84-1"></span>**B.1 Traceable item history of this document according to AU-**

4

**Number Heading**

[\[AP\\_TR\\_VSS\\_03112\]](#page-17-3) C++ Implementation Array Name [\[AP\\_TR\\_VSS\\_03201\]](#page-17-4) Application Record Data Type [\[AP\\_TR\\_VSS\\_03202\]](#page-17-5) Application Record Name

[\[AP\\_TR\\_VSS\\_03203\]](#page-18-0) Application Record Element Type

[\[AP\\_TR\\_VSS\\_04440\]](#page-20-3) VSS Description Base Structure [\[AP\\_TR\\_VSS\\_04441\]](#page-20-4) VSS Description Base Structure

[\[AP\\_TR\\_VSS\\_04443\]](#page-21-2) VSS Comment Base Structure

[\[AP\\_TR\\_VSS\\_04450\]](#page-22-0) VSS Key and Value Base Structure [\[AP\\_TR\\_VSS\\_04451\]](#page-22-1) VSS Key and Value modelling

[\[AP\\_TR\\_VSS\\_05210\]](#page-26-1) VISS/VSS Service Deployments [\[AP\\_TR\\_VSS\\_05211\]](#page-26-2) VISS/VSS Field Deployments

[\[AP\\_TR\\_VSS\\_05221\]](#page-27-3) Provided Service Instance

[\[AP\\_TR\\_VSS\\_05302\]](#page-29-2) Provided Ports Prototype

[\[AP\\_TR\\_VSS\\_05304\]](#page-29-4) Provided Interface

[\[AP\\_TR\\_VSS\\_05301\]](#page-29-1) Gateway Software Component

[\[AP\\_TR\\_VSS\\_05212\]](#page-26-3) VISS/VSS Set Method Deployments [\[AP\\_TR\\_VSS\\_05213\]](#page-26-4) VISS/VSS Field Get Deployments [\[AP\\_TR\\_VSS\\_05214\]](#page-27-1) VISS/VSS Field Notifier Deployments [\[AP\\_TR\\_VSS\\_05215\]](#page-26-5) User Defined VISS Service Instance

[\[AP\\_TR\\_VSS\\_05222\]](#page-27-4) Provided Service Instance VSS Path

[\[AP\\_TR\\_VSS\\_05303\]](#page-29-3) Provided Ports Prototype Short Name

[\[AP\\_TR\\_VSS\\_05305\]](#page-30-0) Service Instance to Port Prototype Mapping

5

86 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

[\[AP\\_TR\\_VSS\\_05220\]](#page-27-2) Provided Service Instance Package Structure

[\[AP\\_TR\\_VSS\\_05223\]](#page-27-5) Provided Service Instance Deployment Reference

[\[AP\\_TR\\_VSS\\_04003\]](#page-20-1) VSS Units Package [\[AP\\_TR\\_VSS\\_04401\]](#page-19-2) Common Unit Mapping [\[AP\\_TR\\_VSS\\_04404\]](#page-20-2) VSS Units Reference

[\[AP\\_TR\\_VSS\\_04442\]](#page-21-1) VSS Description

[\[AP\\_TR\\_VSS\\_04444\]](#page-21-3) VSS Comment

[\[AP\\_TR\\_VSS\\_05011\]](#page-23-3) AutomotiveAPI [\[AP\\_TR\\_VSS\\_05201\]](#page-25-1) Service Interfaces [\[AP\\_TR\\_VSS\\_05202\]](#page-25-2) Data Retrieval [\[AP\\_TR\\_VSS\\_05203\]](#page-25-3) Data Updates

[\[AP\\_TR\\_VSS\\_03211\]](#page-18-2) C++ Implementation Struct Data Type

[\[AP\\_TR\\_VSS\\_03213\]](#page-18-4) C++ Implementation Struct Array Name [\[AP\\_TR\\_VSS\\_03214\]](#page-18-5) C++ Implementation Element Array Name

[\[AP\\_TR\\_VSS\\_03204\]](#page-18-1) Application Record Element Type Reference

[\[AP\\_TR\\_VSS\\_03212\]](#page-18-3) C++ Implementation Element Type Reference

4

**Table B.1: Added Specification Items in R24-11**

87 of 87 Document ID 1117: AUTOSAR\_AP\_TR\_VSSRepresentation

**Number Heading**

none

none

[\[AP\\_TR\\_VSS\\_05306\]](#page-29-5) Provided Ports Prototype Long Name

<span id="page-86-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-86-1"></span>**B.1.3 Deleted Specification Items in R24-11**