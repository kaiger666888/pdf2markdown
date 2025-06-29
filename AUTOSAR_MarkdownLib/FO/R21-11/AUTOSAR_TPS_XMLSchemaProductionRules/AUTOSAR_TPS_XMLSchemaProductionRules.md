• minor corrections / clarifications /

configuration, see section [4.1.2.3](#page-30-0) • minor corrections / clarifications /

• Changed Document Status from

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Removed chapter "6 XML description

• Removed section about XML description conformance from

• Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes

editorial changes

Final to published

• Editorial changes

• Editorial changes

• Renamed Document

production rules"

chapter 7

1 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

• allow additional property

**Document Title** AUTOSAR XML Schema

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

**Document Identification No** 122

Production Rules

**Document Change History**

• Formal adaptations concerning

• Minor corrections concerning XML

• Added tabular overview of default configuration of schema generator

• Removed references to "Template UML Profile and Modeling Guide"

• Formal adaptations concerning

• Harmonized naming proposal for arxml files with AUTOSAR\_TR\_ InteroperabilityOfAutosarTools

• Added description of tag default

stereotype (chapter [4.2.3.1\)](#page-37-0) • Enhanced description of tag 'xml.xsd.customType'

types has been revised

• Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

Administration • Legal disclaimer revised

extended

• Modeling and handling of primitive

• Inheritance information is visible in schema now for all superclasses, also for empty abstract classes • Variant Handling is handled in Generic Structure Template

mechanism regarding primitive types

configuration for association without

• Changed chapter [4.2.4.1](#page-41-0)

• Updated XML Persistence

traceability

namespace

[\(Table](#page-36-0) [4.2\)](#page-36-0)

traceability

with attributes

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

2 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

• Updated instanceRef references • Only absolute paths allowed

• Destination type of references • Version info in namespace • Legal disclaimer revised

• Naming of instanceRef

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration • Initial Release

3 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Requirements Tracing](#page-10-0) 11

[3 XML Schema design principles](#page-11-0) 12

[4 Configuration of XML schema production](#page-23-0) 24

[4.1 Tailoring schema production](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.1.1 Overview](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.1.2 Constraints on tags](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [4.1.2.1 Constraints on tags applied to properties](#page-29-0) . . . . . . . 30 [4.1.2.2 Constraints on tags applied to classes](#page-30-1) . . . . . . . . 31 [4.1.2.3 Constraints on values of xml.\\*Element tagged values](#page-30-0) 31

[4.2 Default configuration of XML schema production](#page-32-0) . . . . . . . . . . . . 33 [4.2.1 Configuration of multiplicities](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [4.2.2 Mapping configuration for properties](#page-33-0) . . . . . . . . . . . . . . 34 [4.2.3 Mapping configuration for references](#page-36-1) . . . . . . . . . . . . . 37 [4.2.3.1 References without stereotypes](#page-37-0) . . . . . . . . . . . . 38 [4.2.3.2 Instance references](#page-37-1) . . . . . . . . . . . . . . . . . . 38 [4.2.3.3 References with stereotype](#page-41-1) isOfType . . . . . 42

[4.2.4 Stereotypes applied to classes](#page-41-2) . . . . . . . . . . . . . . . . . 42 [4.2.4.1 Stereotype](#page-41-0) atpMixed . . . . . . . . . . . . . . 42 [4.2.4.2 Stereotype](#page-42-0) atpMixedString . . . . . . . . . . 43

[5 XML Schema production rules](#page-43-0) 44

5 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

[5.1 Create model representation](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [5.1.1 Create xsd:schema](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [5.2 Create class representation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46

[3.1 Notes on UML2.0 semantics of the AUTOSAR meta-model](#page-11-1) . . . . . . . 12 [3.1.1 Representation of association \(aggregation = composite\)](#page-11-2) . . 12 [3.1.2 Representation of attribute \(aggregation = composite\)](#page-12-0) . . . . 13 [3.1.3 Representation of associations \(aggregation = none\)](#page-13-0) . . . . 14 [3.1.4 Representation of attributes \(aggregation = none\)](#page-14-0) . . . . . . 15 [3.2 Notes on use of W3C XML schema](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [3.3 Handling Inheritance](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4 Generic Approach](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.5 XML element versus attribute](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.6 XML names](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.7 Order of XML-elements](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.7.1 Order of xml elements](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . 19 [3.7.2 Order of xml elements of derived uml:properties](#page-19-0) . . . . . . . 20 [3.8 Linking](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.9 Transmitting incomplete Data](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [3.10 Identification of XML schema version in XML descriptions](#page-22-2) . . . . . . . 23

**Table of Contents**

[5.2.1 Create xsd:group](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [5.2.2 Create xsd:attributeGroup](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [5.2.3 Create xsd:complexType](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [5.2.4 Create xsd:complexType with simple content](#page-50-0) . . . . . . . . . 51 [5.2.5 Create global xsd:element](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [5.2.6 Create enumeration of subtypes](#page-53-0) . . . . . . . . . . . . . . . . 54 [5.2.7 Create reference to XML predefined data type](#page-53-1) . . . . . . . . 54 [5.2.8 Create a custom simple type](#page-54-0) . . . . . . . . . . . . . . . . . . 55 [5.2.9 Create xsd:simpleType for enumeration](#page-55-0) . . . . . . . . . . . . 56 [5.3 Create composite property representation \(mapping to XML attributes\)](#page-57-0) 58 [5.3.1 Create xsd:attribute](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . 58 [5.4 Create composite property representation \(mapping to XML elements\)](#page-58-0) 59 [5.4.1 Create composite property representation \(1111\)](#page-60-0) . . . . . . 61 [5.4.2 Create composite property representation \(1101\)](#page-63-0) . . . . . . 64 [5.4.3 Create composite property representation \(1100\)](#page-65-0) . . . . . . 66 [5.4.4 Create composite property representation \(1011\)](#page-67-0) . . . . . . 68 [5.4.5 Create composite property representation \(1000\)](#page-70-0) . . . . . . 71 [5.4.6 Create composite property representation \(1001\)](#page-71-0) . . . . . . 72 [5.4.7 Create composite property representation \(0111\)](#page-72-0) . . . . . . 73 [5.4.8 Create composite property representation \(0101\)](#page-74-0) . . . . . . 75 [5.4.9 Create composite property representation \(0100\)](#page-76-0) . . . . . . 77 [5.4.10 Create composite property representation \(0011\)](#page-77-0) . . . . . . 78 [5.4.11 Create composite property representation \(0001\)](#page-79-0) . . . . . . 80 [5.4.12 Create composite property representation \(0000\)](#page-80-0) . . . . . . 81 [5.5 Create reference representation](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [5.5.1 Create reference property representation \(1\)](#page-82-0) . . . . . . . . . 83 [5.5.2 Create reference property representation \(0\)](#page-84-0) . . . . . . . . . 85 [5.5.3 Create a reference to attributes in foreign namespaces](#page-85-0) . . . 86

[6 AUTOSAR XML schema compliance](#page-87-0) 88

[A Specification Item History](#page-88-1) 89

6 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

[A.1 Specification Item History of this Document according to AUTOSAR](#page-89-0)

[.1 Specification Item Mapping: Document migration from TR to TPS](#page-88-0) . . . 89

[R21-11](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [A.1.1 Added Traceables in R21-11](#page-89-1) . . . . . . . . . . . . . . . . . . 90 [A.1.2 Changed Traceables in R21-11](#page-89-2) . . . . . . . . . . . . . . . . . 90 [A.1.3 Deleted Traceables in R21-11](#page-90-0) . . . . . . . . . . . . . . . . . 91

**References**

<span id="page-6-1"></span>[2] Meta Model

<span id="page-6-0"></span>[1] XML Schema 1.0

cation, ptc/05-07-04

<span id="page-6-6"></span>[7] ARXML Serialization Rules

ptc/05-06-06

<span id="page-6-8"></span>[9] MSR-SW

<span id="page-6-9"></span>[10] XHTML

<http://www.w3.org/TR/xmlschema-1>

<span id="page-6-2"></span>[3] XML Metadata Interchange (XMI) Specification version 2.1 <http://www.omg.org/cgi-bin/apps/doc?formal/05-09-01.pdf>

<span id="page-6-3"></span>[4] XML Metadata Interchange (XMI) Specification version 1.2 <http://www.omg.org/cgi-bin/apps/doc?formal/02-01-01.pdf>

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<http://www.omg.org/cgi-bin/apps/doc?ptc/05-06-06.pdf>

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSupplement

AUTOSAR\_TPS\_ARXMLSerializationRules

AUTOSAR\_TPS\_GenericStructureTemplate

<http://www.omg.org/cgi-bin/apps/doc?ptc/04-10-15.pdf>

<span id="page-6-7"></span>[8] Interoperability of Autosar Tools Supplement

[en/msrsw\\_v2\\_3\\_0.sl-eadoc.pdf](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<http://www.w3.org/TR/xhtml11/>

<span id="page-6-10"></span>[11] Generic Structure Template

<span id="page-6-4"></span>[5] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

<span id="page-6-5"></span>[6] Unified Modeling Language OCL, Version 2.0, OMG Available Specification,

[http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw\\_v230-eadoc-](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<span id="page-6-11"></span>[12] Meta-Object Facility MOF, Version 2.0, OMG Available Specification, ptc/04-10-15

7 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_MMOD\_MetaModel

The AUTOSAR meta-model describes all information entities which can be used to describe an AUTOSAR system. XML is chosen as a basis for the exchange of formal descriptions of AUTOSAR systems. This document describes how a W3C XML schema specification [\[1\]](#page-6-0) compliant XML schema can be compiled out of the AUTOSAR meta-model [\[2\]](#page-6-1). Using the production rules a new XML schema can be generated automatically whenever the meta-model is updated. The schema production rules defined in this document exceed the configuration possibilities of comparable approaches like XMI [\[3\]](#page-6-2)[\[4\]](#page-6-3) and enables the generic reproduction of a wide range of existing XML schemas out of well-structured UML models. The numbers in brackets you can find in

[Figure](#page-8-0) [1.1](#page-8-0) describes the XML schema production rules in the overall context. The meta-levels of the AUTOSAR modeling approach are described on the left side of the

• The syntax and semantics of the language **UML2.0** is described on the metameta-level (M3). The **AUTOSAR template profile** [\[2\]](#page-6-1) defines, which parts of

• The **AUTOSAR meta-model** [\[2\]](#page-6-1) is a UML2.0 [\[5\]](#page-6-4) model that defines the language for describing AUTOSAR systems. The AUTOSAR meta-model is a graphical representation of a template. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes and OCL [\[6\]](#page-6-5) (object constraint

• An **AUTOSAR model** is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

• The **W3C XML schema specification** [\[1\]](#page-6-0) defines how a W3C XML schema can

• The **AUTOSAR XML schema** is a W3C XML schema that defines the language for exchanging AUTOSAR models. This XML schema is derived from the AU-TOSAR meta-model by means of the rules defined in this document. The AU-

• An **AUTOSAR XML description** describes the XML representation of an AU-TOSAR model. The AUTOSAR XML description can consist of several fragments (e.g. files). Each individual fragment must validate successfully against the AU-

This document describes how the AUTOSAR meta-model is mapped to the AUTOSAR

8 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

UML2.0 are allowed to be used in the AUTOSAR meta-model.

language) are used for defining specific semantics and constraints.

The meta-levels of the XML language are described on the right side of [Figure](#page-8-0) [1.1:](#page-8-0)

TOSAR XML schema defines the AUTOSAR data exchange format.

XML schema by means of the **XML schema production rules**.

<span id="page-7-0"></span>**1 Introduction**

image:

be defined.

TOSAR XML schema.

this specification identify specification items.

according to the AUTOSAR meta-model.

The mapping between AUTOSAR User Models and AUTOSAR XML Descriptions is

«apply»

«import»

«profile»

ARXML Serialization Rules

<span id="page-8-0"></span>**Figure 1.1: Context of XML schema production rules**

• Chapter [1](#page-7-0) (this chapter) describes the model XML schema production rules in the

• Chapter [2](#page-10-0) traces the requirements on the XML schema production rules to spec-

• Chapter [3](#page-11-0) describes the XML schema design principles. Some notes on the UML2.0 semantics of associations, attributes, references and properties are given first, followed by a discussion on the basic principles including aspects

such as names of XML elements, transmitting incomplete data, linking, etc.

AUTOSAR meta-model to the AUTOSAR XML schema is given.

tionship between the rules is illustrated graphically.

• Chapter [4](#page-23-0) describes how the XML schema production rules can be parameterized by means of tagged values. Additionally a default configuration for mapping the

• Chapter [5](#page-43-0) describes the XML schema production rules in more detail. The rela-

**Note:** This document contains examples for illustration of the XML schema production rules. Some examples are taken out of the AUTOSAR meta-model and simplified for

9 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

overall context of the AUTOSAR meta-model and the XML language.

XML Schema Production Rules

described in the **ARXML Serialization Rules** [\[7\]](#page-6-6).

M3: AUTOSAR Meta Metamodel **AUTOSAR Template Profile**

**AUTOSAR Templates**

«instanceOf»

**AUTOSAR User Models**

ification items and chapter in this document.

This document is structured as follows:

«instanceOf»

**UML2.0**

e.g.: Class, Property, Association, Tagged Value, <<instanceRef>>

M2: AUTOSAR Metamodel

M1: AUTOSAR Model e.g.: CompositionType "WindshieldWiper"

e.g.: PortPrototype, SwComponentType

AUTOSAR FO R21-11

W3C XML Schema specification

**xmlns:xsd="http://www.w3.org/2001/XMLSche ma" attributeFormDefault="unqualified" elementFormDefault="qualified" targetNamespace="http://autosar.org/schema/**

**xmlns:AR="http://autosar.org/schema/r4.0">**

**xmlns:xsi="http://www.w3.org/2001/XMLSche**

**xsi:schemaLocation="http://autosar.org** 

AUTOSAR XML Schema **<xsd:schema** 

AUTOSAR XML Description **<... xmlns="http://autosar.org" xmlns:xml="http://www.w3.org/XML/1998/na**

**mespace"** 

**ma‐instance"** 

**AUTOSAR.xsd"> ... </...>**

**r4.0"** 

**... </xsd:schema>**

better readability. Therefore these examples might not be in sync with the latest version

10 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

of the AUTOSAR meta-model.

[3.9](#page-22-1) and [4,](#page-23-0) [5](#page-43-0)

Not yet covered,

planned for AUTOSAR

[3,](#page-11-0) [4](#page-23-0)

phase 2

[3.8,](#page-22-0) [5.5](#page-81-0)

[3.2,](#page-15-0) [4.2](#page-32-0)

[4,](#page-23-0) [5](#page-43-0)

[3.10](#page-22-2)

[4.2](#page-32-0)

Not yet covered.

[3.2,](#page-15-0) [4,](#page-23-0) [5](#page-43-0)

<span id="page-10-0"></span>**2 Requirements Tracing**

of incomplete models and model fragments

**[ATI0019]** AUTOSAR XML schema SHALL support description

**[ATI0020]** AUTOSAR XML schema SHALL be based on proven

**[ATI0021]** AUTOSAR SHOULD provide for upward compatibility

<span id="page-10-2"></span>**[ATI0023]** AUTOSAR XML schema SHALL allow for flexible distribution of XML descriptions over several XML files and

**[ATI0025]** AUTOSAR XML schema SHALL be consistent with

**[ATI0028]** AUTOSAR XML schema SHALL support strict XML

<span id="page-10-4"></span>**[ATI0029]** AUTOSAR XML schema SHALL contain the version

**[ATI0031]** AUTOSAR XML schema SHOULD provide extension

11 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**[ATI0030]** AUTOSAR XML schema SHALL ensure upwards compatibility of existing XML descriptions in case on minor

information of the meta-model it was generated from

<span id="page-10-1"></span>**[ATI0032]** AUTOSAR XML schema SHALL support unambiguous mapping to meta-model instances

<span id="page-10-3"></span>**[ATI0027]** AUTOSAR XML schema MAY use XML namespace [3,](#page-11-0) [4,](#page-23-0) [5](#page-43-0)

in this document.

XML design concepts

referencing between them

the AUTOSAR meta-model

changes in the meta-model

detection

validation

mechanism

The following table lists the requirements on the AUTOSAR XML schema and the AU-TOSAR meta-model which are relevant for the AUTOSAR data exchange format as defined in [\[8\]](#page-6-7). The column "Satisfied by" depicts where a given requirement is covered

**Requirement Satisfied by**

<span id="page-11-0"></span>**3 XML Schema design principles**

of the UML2.0 meta-model (lower part of the diagram).

refer to the UML2.0 superstructure specification [\[5\]](#page-6-4).

navigable is owned by the association.

(see also next section).

ciation end is shown in brackets behind the association.

<span id="page-11-2"></span>**3.1.1 Representation of association (aggregation = composite)**

classes and properties.

This chapter first describes some notes on XML schema and on UML2.0 semantics of the AUTOSAR meta-model and then gives a brief description on some basic principles, which include a short description of XML names, order of XML elements and linking.

<span id="page-11-1"></span>**3.1 Notes on UML2.0 semantics of the AUTOSAR meta-model**

In UML2.0 [\[5\]](#page-6-4) attributes and navigable association ends are represented as properties. Since the AUTOSAR Template Profile only supports associations with two association ends, attributes and associations can be considered as equivalent for the XML schema production rules. Therefore the XML schema production rules can concentrate on

The following four sections give more information on the UML2.0 semantics of these concepts. Each chapter contains a diagram which shows the concept in the UML graphical notation (upper half of the diagram) and how it is represented as an instance

Please note that in UML2.0 compositions and references are both described by means of associations. The only difference is the value of the attribute "aggregation" of the association ends. For a more detailed description of the UML2.0 semantics please

In the following sections the value of the attribute "aggregation" of the navigable asso-

[Figure](#page-12-1) [3.1](#page-12-1) depicts how a composite association is represented by means of instances of the UML2.0 meta-model. The association end 'theC' is navigable from class A and is represented as a property that is owned by class 'A'. The association end that is not

The information represented by the anonymous association and the not navigable property is not relevant for the XML schema production rules: From the point of view of production rules there is not difference between composite association and an attribute

12 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

+theC 0..\* AUTOSAR FO R21-11

«metaclass» **:Class** name = C

+type

«metaclass» **:Property**

lower = 0 name = theC

+memberEnd

+ownedAttribute

aggregation = composite upper = unbounded

«metaclass» **:Class** name = A

**:Property**

upper = 1 lower = 0 name =

'A'.

aggregation = none

+ownedEnd

+memberEnd

<span id="page-12-0"></span>**3.1.2 Representation of attribute (aggregation = composite)**

**:Association** name =

<span id="page-12-1"></span>**Figure 3.1: Representation of association (aggregation = composite)**

[Figure](#page-13-1) [3.2](#page-13-1) depicts how an attribute is represented by means of instances of the UML2.0 meta-model. The attribute 'theC' is represented as a property that is owned by class

13 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**A B**

«metaclass» **:Property** aggregation = composite upper = unbounded lower = 0 name = theC

«metaclass» **:Class** name = C

+type

+ownedAttribute

<span id="page-13-1"></span>**Figure 3.2: Representation of attribute (aggregation = composite)**

[Figure](#page-14-1) [3.3](#page-14-1) depicts how a reference (association with aggregation = none) is represented by means of instances of the UML2.0 meta-model. The association end 'theB' is navigable from class D and is represented as a property that is owned by class 'D'.

The information represented by the anonymous association and the not navigable property is not relevant for the XML schema production rules. From the point of view of the production rules *there is no difference between a reference and an attribute with aggregation=none* (see also next section). However, the AUTOSAR meta-model allows stereotypes for references. The special semantics are handled separately as

14 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-13-0"></span>**3.1.3 Representation of associations (aggregation = none)**

**A C**

+ theC: C\* [0..\*]

«metaclass» **:Class** name = A

described in [subsection](#page-36-1) [4.2.3.](#page-36-1)

+theB 0..\*

> «metaclass» **:Class** name = B

+type

«metaclass» **:Property** name = theB lower = 0 upper = unbounded aggregation = none

**D B**

«metaclass» **:Association** name =

**Figure 3.3: Representation of association (aggregation = none)**

[Figure](#page-15-1) [3.4](#page-15-1) depicts how an attribute with aggregation = none is represented by means of instances of the UML2.0 meta-model. The attribute 'theB' is represented as a property

• A property with 'aggregation = none' is represented by a "\*" in the UML2.0 graph-

• According to the AUTOSAR Template Profile only attributes with aggregation=composite are allowed. However, the XML schema production rules cover those attributes since they do not add complexity: For the XML schema production rules attributes with aggregation=none (described in this section) are equivalent to associations with aggregation=none (described in [subsection](#page-13-0) [3.1.3\)](#page-13-0).

15 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

+ownedAttribute

+memberEnd

+memberEnd

<span id="page-14-1"></span>+ownedEnd

<span id="page-14-0"></span>**3.1.4 Representation of attributes (aggregation = none)**

ical representation (attribute: theB: B\*[0..\*]).

«metaclass» **:Class** name = D

«metaclass» **:Property** aggregation = none lower = 0 upper = 1 name =

that is owned by class 'D'.

**Notes:**

«metaclass» **:Property** aggregation = none upper = unbounded lower = 0 name = theB

«metaclass» **:Class** name = B

+type

+ownedAttribute

<span id="page-15-1"></span>**Figure 3.4: Representation of attribute (aggregation = none)**

A W3C XML schema provides means by which a validating XML parser can validate

• whether additional XML attributes or XML elements that are not allowed are used,

Although some checking can be done, it is impossible to rely solely on XML validation to verify that the represented model satisfies all of a model's semantic constraints.

**[TPS\_XMLSPR\_00054] W3C XML Schema Version 1.0** dThe AUTOSAR XML

16 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**D B**

+ theB: B\* [0..\*]

«metaclass» **:Class** name = D

<span id="page-15-0"></span>**3.2 Notes on use of W3C XML schema**

XML validation can determine e.g.

the syntax and some of the semantics of an XML description.

• or whether some values fit to a given regular expression.

Schema conforms to the W3C XML Schema Version 1.0 (see [\[1\]](#page-6-0)).c*()*

• whether required XML elements are available,

The production rules described in this document make sure that for each class, attribute and association represented in the AUTOSAR meta-model a representation in the AUTOSAR XML schema exists. Additionally, they make sure that the mapping between the AUTOSAR meta-model and the AUTOSAR schema is unambiguous.

• An instance of the AUTOSAR meta-model maps unambiguously to an AUTOSAR

• An AUTOSAR XML description that is valid with respect to the AUTOSAR XML schema maps unambiguously to an instance of the AUTOSAR metamodel.

E.g.: The XML element ATOMIC-SOFTWARE-COMPONENT-TYPE always represents

**[TPS\_XMLSPR\_00029] Inheritance in the AUTOSAR XML Schema** dInheritance in the AUTOSAR meta-model is mapped to XML schema by the following mechanisms:

• For each class in the AUTOSAR meta-model groups are created which contain the XML-elements and XML-attributes that represent the properties that are directly defined by the class. Classes without properties with xml.attribute=false

• Additionally an xsd:complexType representing the full content of the concrete class is created. The structure of this xsd:complexType is defined by referencing the group that defines the properties of the class itself and the xsd:groups that define the properties of the super-classes. The group representing the most general class (root of inheritance tree) is referenced first. The group representing the

This concept allows for using polymorphism on XML level: The most general properties can always be found at the beginning of an XML-element. The more specific properties

Additionally properties that are directly defined by a class are grouped together. (See

17 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

[section](#page-18-0) [3.7](#page-18-0) for more details on the order of XML-elements and groups).

content that is described by the class AtomicSoftwareComponentType.

In other words:

XML description and

<span id="page-16-0"></span>**3.3 Handling Inheritance**

will result in empty groups.

class itself is referenced last.

are appended at the end of a description.

c*()*

This also holds for incomplete XML descriptions.

The AUTOSAR XML schema production rules exceed the configuration possibilities of comparable approaches like XMI. This enables the generic reproduction of a wide

In accordance to the MSR-TR-CAP the production rules map all content related information to XML elements. This default rule can be overwritten by assigning the tagged value 'xml.attribute=true' to the respective property. If 'xml.attribute=true' then the property is translated to an XML-attribute. (See [4.1.2.1](#page-29-0) for more details on this

<span id="page-17-3"></span>**[TPS\_XMLSPR\_00030] XML Names** dAll XML-elements, XML-attributes, XML-groups and XML-types used in the AUTOSAR XML schema are written in upper-case letters. In order to increase the readability of the XML names, hyphens are inserted in the XML

This document refers to a name that is translated as described in this section as a

Formally, the following algorithm describes the translation of the UML names to XML

1. Remove all non-alphanumeric characters from the UML name. If such characters

2. Split up the UML name from left to right into tokens. A new token starts whenever

3. Iterate through the list, beginning from the last element and join adjacent single

18 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

Non-alphanumeric characters SHALL not be used in UML names.

TestECUClass12ADC -> [Test, E, C, U, Class, 1, 2, A, D, C]

range of existing XML formats such as MSR-SW [\[9\]](#page-6-8) and XHTML [\[10\]](#page-6-9).

<span id="page-17-0"></span>**3.4 Generic Approach**

tagged value).

**XML-name**.

E.g.:

names:

<span id="page-17-2"></span>**3.6 XML names**

<span id="page-17-1"></span>**3.5 XML element versus attribute**

names which separate parts of the names.

an uppercase letter or digit is found.

[Test, E, C, U, Class, 1, 2, A, D, C] -> [Test, E, C, U, Class, 1, 2, A, DC] -> [Test, E, C, U, Class, 1, 2, ADC] -> [Test, E, C, U, Class, 12, ADC] -> [Test, E, CU, Class, 12, ADC] -> [Test, ECU, Class, 12, ADC]

uppercase letters and join adjacent digits.

exist, raise an error.

4. Convert all tokens to uppercase:

of the value SHALL be alphanumeric.

names used in the XML schema:

<span id="page-18-0"></span>**3.7 Order of XML-elements**

<span id="page-18-1"></span>**3.7.1 Order of xml elements**

c*[\(ATI0032\)](#page-10-1)*

E.g.: [TEST, ECU, CLASS, 12, ADC]

5. Concatenate the tokens using a hyphen: E.g.: TEST-ECU-CLASS-12-ADC

pending an "S" to the singular XML-name.c*[\(ATI0032\)](#page-10-1)*

**Name in AUTOSAR meta-model XML name**

Min MIN

Uuid UUID testECU TEST-ECU MlData1 ML-DATA-1

If the default mapping is not suitable, the XML name can be explicitly defined by specifying the tagged value 'xml.name' for the corresponding UML model element. In this case, the value of xml.name SHALL NOT be empty, only alphanumeric characters and hyphens SHALL be used as the value of xml.name, and the first and the last character

<span id="page-18-3"></span>**[TPS\_XMLSPR\_00031] XML Name Plurals** dA plural XML-name is created by ap-

If this rule is not suitable, then the plural XML-name can be explicitly defined by specifying the tagged value 'xml.namePlural' for the corresponding UML model element.

The following table shows some examples of translations from meta-model names to

In order to decrease the complexity and to improve the performance of tools that read AUTOSAR XML descriptions a predictable order of XML-elements is defined. Additionally the order of XML-elements improves the human readability of XML descriptions.

<span id="page-18-2"></span>**[TPS\_XMLSPR\_00032] Order of XML elements** dProperties owned by classes in the AUTOSAR meta-model are mapped to XML-elements. By default, the AUTOSAR XML

19 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

SystemConstraintTemplate SYSTEM-CONSTRAINT-TEMPLATE

ECUResourceTemplate ECU-RESOURCE-TEMPLATE HardwarePowerMode HARDWARE-POWER-MODE

TestECUClass12ADC TEST-ECU-CLASS-12-ADC

**Examples: XML names of elements, types, groups and attributes**

schema defines a certain sequence on XML elements which follows an alphabetical

This default rule can be overwritten by using the tagged value 'xml.sequenceOffset'. The value can be all integers between -999 to 999. The default value of

*offsetA* < *offsetB* ⇒ elementA is listed before elementB

Chapter [3.7.1](#page-18-1) described the order of the XML elements without considering inheritance. In case of inheritance not only the XML elements that are generated out of the properties that are directly defined by a class need to be considered. Additionally the

**[TPS\_XMLSPR\_00033] Order of XML elements with Inheritance** dThe XML elements that represent XML elements directly owned by a class are grouped together and ordered as described in [\[TPS\\_XMLSPR\\_00032\]](#page-18-2). The groups of XML elements

getClassesWithSupertypeIdentifiable(directBaseClasses);

getClassesWithoutSupertypeIdentifiable(directBaseClasses);

If *offsetA* is the offset of elementA and *offsetB* is the offset of elementB then:

Elements with the same offset are ordered alphabetically.

<span id="page-19-0"></span>**3.7.2 Order of xml elements of derived uml:properties**

XML-elements defined by the super-classes are relevant.

are ordered as described by the pseudo code below:

Hashtable sequenceIndexTable = new Hashtable();

List classesWithSupertypeIdentifiable =

List classesWithoutSupertypeIdentifiable =

void setSequenceIndex(Class class) {

If ( !directBaseClasses.isEmpty() ) {

// sort each group as defined above sort(classesWithSupertypeIdentifiable); sort(classesWithoutSupertypeIdentifiable);

<span id="page-19-1"></span><sup>1</sup>The alphabetical ordering applies to the XML-names.

// if class has baseclasses

// method setSequenceIndex is invoked recursively

List directBaseClasses = getDirectBaseClasses(class);

// split up set of baseclasses into two groups

// for all classes with supertype identifiable do

// for all classes without supertype identifiable do

for (int i=0; i<classesWithSupertypeIdentifiable ; i++) { setSequenceIndex(classesWithSupertypeIdentifiable[i]);

for (int i=0; i<classesWithoutSupertypeIdentifiable ; i++) {

20 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

ordering[1](#page-19-1)

.c*()*

xml.sequenceOffset is 0.

// global variables int index = 1;

}

setSequenceIndex(classesWithoutSupertypeIdentifiable[i]);

// the sequence is already set. This can result from diamond //

[Figure](#page-20-0) [3.5](#page-20-0) shows an example of the ordering of XML elements within the XML schema. The numbers next to class Identifiable indicate the sequenceOffset of directly owned properties. The comments indicate the sequence of the groups of XML ele-

> *PropertyContainer* {abstract}

2

+properties 0..\*

// if sequence index is not already set, assign a new one.

If (sequenceIndexTable.contains(class)) {

// the sequence index is not yet set sequenceIndexTable.put(class, index);

> «atpIdentifiable» *Identifiable*

> > «atpIdentifiable» *ARElement* {abstract}

*ComponentType* {abstract}

**AtomicSoftwareComponentType**

+ shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String [0..1] + checksum: String [0..1] + timestamp: DateTime [0..1]

{abstract}

1

4

5

+component

<span id="page-20-0"></span>6

**Figure 3.5: Order of XML elements**

21 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

}

} // end if

return; } else {

index++;

*PropertyEvaluator* {abstract}

 sequenceOffset ‐120 ‐100 0 0 0 0

} }

ments.

3

c*()*

inheritance

AUTOSAR FO R21-11

**PropertyPrototype**

+ defaultValue: String [0..1] + type: Enumeration{Int, Float, Boolean}

*PortPrototype* {abstract}

+ports 0..\*

First the attributes from Identifiable are mapped to the XML schema. After that the properties from PropertyContainer, PropertyEvaluator, ARElement, Compo-

An xsd:group is created for all classes. The XML elements in each xsd:group are ordered as defined in section [3.7.1](#page-18-1) (in this example all properties are mapped to XML

**<xsd:element name=**"SHORT-NAME" **type=**"AR:IDENTIFIER"**/>**

**<xsd:element name=**"LONG-NAME" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"CATEGORY" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"CHECKSUM" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"TIMESTAMP" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"UUID" **type=**"xsd:string" **minOccurs=**"0"**/>**

SHORT-NAME is listed first because it has the smallest sequenceOffset (-120). It is followed by LONG-NAME (sequenceOffset=-100). All other properties have

**<xsd:element name=**"PROPERTIES" **minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"PORTS" **minOccurs=**"0" **maxOccurs=**"unbounded" **>**

According to the rules for order of elements in case of inheritance these xsd:groups

**<xsd:complexType name=**"ATOMIC-SOFTWARE-COMPONENT-TYPE" **abstract=**"false"

22 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

nentType and AtomicSoftwareComponentType are mapped.

a sequenceOffset=0 and are sorted in alphabetical order.

elements):

• xsd:group for Identifiable:

**<xsd:sequence>**

**</xsd:sequence>**

**<xsd:sequence>**

...

**</xsd:group>**

**</xsd:group>**

**mixed=**"false"**> <xsd:sequence>**

• xsd:group for PropertyContainer:

unbounded" **>**

**</xsd:element> </xsd:sequence>**

• xsd:group for ComponentType:

**<xsd:sequence>**

**</xsd:sequence>**

**<xsd:group name=**"COMPONENT-TYPE"**>**

... **</xsd:element>**

**<xsd:group ref=**"AR:IDENTIFIABLE"**/>**

**<xsd:group ref=**"AR:AR-ELEMENT"**/> <xsd:group ref=**"AR:COMPONENT-TYPE"**/>**

**<xsd:group ref=**"AR:PROPERTY-CONTAINER"**/> <xsd:group ref=**"AR:PROPERTY-EVALUATOR"**/>**

are composed together in the following order:

**<xsd:group name=**"PROPERTY-CONTAINER"**>**

**</xsd:group>**

**<xsd:group name=**"IDENTIFIABLE"**>**

**<xsd:group ref=**"AR:ATOMIC-SOFTWARE-COMPONENT-TYPE"**/>**

**[TPS\_XMLSPR\_00034] XML Representation of meta-class references** dReferences between meta-classes are represented by XML-elements suffixed

For more details about the representation of associations in XML descriptions, please

<span id="page-22-3"></span>**[TPS\_XMLSPR\_00028] Optional XML elements** dIn order to allow the exchange of

This default rule can be overwritten by marking a meta-model element with the tagged value 'xml.enforceMinimumMultiplicity=true'. In this case the lower value of the multiplicity will be used as minimum occurrence of an XML element in the AUTOSAR XML

<span id="page-22-2"></span>**3.10 Identification of XML schema version in XML descriptions**

**[TPS\_XMLSPR\_00035] XML schema version** dThe version of the AUTOSAR release is encoded into the namespace of the AUTOSAR XML schema. The format of the namespace is defined by http://autosar.org/schema/r<major>.<minor>.c*[\(ATI0027,](#page-10-3)*

This allows for parallel use of different versions of AUTOSAR XML schema and AU-TOSAR XML descriptions. E.g. the namespace of the AUTOSAR XML schema pub-

23 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

lished with AUTOSAR release 4.0 is http://autosar.org/schema/r4.0.

incomplete AUTOSAR descriptions, by default all XML elements are optional.c*()*

**</xsd:sequence> </xsd:complexType>**

with <...-REF> or <...-TREF>.c*[\(ATI0023\)](#page-10-2)*

refer to Generic Structure Template [\[11\]](#page-6-10).

<span id="page-22-1"></span>**3.9 Transmitting incomplete Data**

<span id="page-22-0"></span>**3.8 Linking**

schema.

*[ATI0029\)](#page-10-4)*

<span id="page-23-0"></span>**4 Configuration of XML schema production**

• **Step1: Configuration of XML schema production.**

model[1](#page-23-3)

<span id="page-23-2"></span>**4.1.1 Overview**

<span id="page-23-4"></span>**Tag Name Value**

extension-Point

**Type**

chapter [4.2.](#page-32-0)

• **Step 2: Schema production.**

details on the schema production rules.

<span id="page-23-1"></span>**4.1 Tailoring schema production**

operate on the AUTOSAR meta-model. Instead it is translated in two steps:

In order to reduce the complexity of the mapping rules and to increase the transparency of the mapping between meta-model classes with their attributes and associations on the one side, and XML-elements on the other side, the mapping rules do not directly

In a first step the AUTOSAR meta-model is translated to a simplified intermediate

to classes, properties, enumerations, primitive data types and tagged values. If not otherwise mentioned missing tagged values are set to their default value as described in section [4.1.1f](#page-23-2)f. Some more complex mappings are described in

The schema production rules use the intermediate model as input. The rules are parameterized by the tagged values defined in Step 1. See chapter [5](#page-43-0) for more

<span id="page-23-5"></span>**[TPS\_XMLSPR\_00036] Tailoring XML schema production** dThe tagged values that

**Applicable to**

xml.attribute Boolean False Property If true, serializes the property as an

5

24 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-23-3"></span><sup>1</sup>The intermediate model only uses concepts which are available in EMOF [\[12\]](#page-6-11).

Boolean False Class If set to true, then the class is

**Description**

descriptions.

elements.

mapped as it would have subclasses.

This allows for later adding subclasses without loosing compatibility to older XML

XML attribute. By default all properties are mapped to XML

can be used for tailoring the mapping rules are described in table [4.1.](#page-23-4)c*()*

**Default Value**

. Content relevant information of the AUTOSAR meta-model is mapped

XML attribute reference (e.g. <xsd:attribute ref="xml:space" >). The namespace is taken from the value of xml.nsPrefix, the value of xml.name must be a valid name in

otherwise, it is "unbounded". By default xml.enforceMaxMultiplicity is

otherwise, it is "0". In order to allow for transmitting partial information, the minimum multiplicity is not

created for the tagged class. This xsd:element can be used as the root

meta-class AUTOSAR is represented by a globally defined XML element.

xsd:simpleType or xsd:complexType which represents the primitive data type in the meta-model. In contrast to the 'xml.xsd.customType' tag, this tagged value indicates a schema fragment that is predefined within the schema generator. Therefore types tagged by 'xml.mds.type' are not generated into the schema based on the tagged class within the model. 5

element of an instance of the schema. This tag needs to be explicitly defined in the AUTOSAR meta-model. Usually only the

**Description**

that namespace.

enforced by default.

This tag identifies the

Boolean False Property If true, serializes the property as an

Boolean True Property If true, enforce maximum multiplicity;

Boolean False Property If true, enforce minimum multiplicity;

Boolean False Class If true, a global xsd:element is

stereotype «primitive»

5

25 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

true.

4

**Applicable to**

**Tag Name Value**

xml.

xml.

Min

attributeRef

enforceMax-Multiplicity

xml.enforce

Multiplicity

xml.globalElement **Type**

xml.mds.type String Empty Class with

**Default Value**

4

knowledge of the schema generation process it has to be ensured that only types created within the generation process are referenced by this tag.

Hence using this tag requires

Provides the name of a schema fragment (element, attribute, group, etc.) that represents the role or class. If not explicitly defined in the AUTOSAR meta-model, then this value is calculated as explained in

[\[TPS\\_XMLSPR\\_00030\]](#page-17-3).

[\[TPS\\_XMLSPR\\_00031\]](#page-18-3).

"AR".

<minor>

By default all XML-elements are assigned to the namespace prefix

By default all XML-elements are assigned to the namespace http:// autosar.org/schema/r<major>.

If the namespace is applied to a package then it is implicitly applied to all owned classes and packages not defining their own namespace.

If this namespace prefix is applied to a package then it is implicitly applied to all owned classes and packages not defining their own namespace.

Provides the plural name of a

schema fragment (element, attribute, group, etc.) that represents the role or class. If not explicitly defined in the AUTOSAR meta-model, then this value is calculated as explained in

**Description**

4

**Applicable to**

Property, Class

Property, Class

Class, Property

Package, Class

5

26 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**Tag Name Value**

xml.

namePlural

**Type**

xml.name String See

**Default Value**

column "Description"

column "Description"

tosar.org/ schema/ r<major>. <minor>

String See

xml.nsPrefix String AR Package,

xml.nsURI String http://au-

representing the properties of a class

If false, the order of XML elements representing the properties of a class

Additionally all XML-elements may

Please note that the tagged value 'xml.ordered' applies to the full XML representation of the class: All XML-elements are ordered

regardless if they are inherited or not.

shows up as an XML-element. If not explicitly defined in the AUTOSAR meta-model, then the default rules as described in [\[TPS\\_XMLSPR\\_00056\]](#page-35-0)

XML-element. This XML element is usually used to group several role elements or type elements. If not explicitly defined in the AUTOSAR meta-model, then the default rules as described in [\[TPS\\_XMLSPR\\_00056\]](#page-35-0)

is defined in a fixed order.

is defined in arbitrary order.

occur several times.

Property If set to true, the xml.name of the role

Property If set to true, the xml.namePlural of the role shows up as an

are applied.

are applied.

5

27 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**Description**

4

**Applicable to**

xml.ordered Boolean True Class If true, the order of XML elements

**Tag Name Value**

xml.

xml. roleWrapperElement

roleElement

**Type**

Boolean See

Boolean See

column "Description"

column "Description"

**Default Value**

The sequenceOffset is used to define the order of XML elements representing owned and derived

sequenceOffset varies from -999 to 999. The elements with the smallest sequenceOffset are created first. Elements which have the same sequenceOffset are ordered

alphabetically. If not explicitly defined in the AUTOSAR meta-model, then the xml.sequenceOffset is set to 0.

XML elements representing the properties. By default no text is allowed between the properties.

Please note that the tagged value 'xml.text' applies to the full XML representation of the class: Text may

XML-elements, regardless if they are

type shows up as an XML-element. If

[\[TPS\\_XMLSPR\\_00056\]](#page-35-0) are applied.

[\[TPS\\_XMLSPR\\_00056\]](#page-35-0) are applied.

«primitive». It specifies the name of the xsd:simpleType which represents

This tag is applicable to a

AUTOSAR meta-model, then the default rules as described in

XML-element. The type wrapper wraps several occurrences of the same type. If not explicitly defined in the AUTOSAR, then the default rules

be written between all

inherited or not.

Property If set to true, the xml.name of the

Property If set to true, the xml.namePlural of the type shows up as an

as described in

the primitive type.

not explicitly defined in the

properties. The range of

**Description**

4

**Applicable to**

Generalization

xml.text Boolean False Class If true, text is allowed between the

**Tag Name Value**

xml.se-

xml.

xml.

typeWrapperElement

xml.xsd. customType

typeElement

Boolean See

Boolean false,

column "Description"

see also column "Description"

String Empty Class with

stereotype «primitive»

5

28 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

quenceOffset

**Type**

**Default Value**

Integer 0 Property,

Length restriction for defining a custom primitive type based on a string type. xml.xsd.type must be

Regular expression, used as restriction for defining a custom primitive type based on a string type.

xml.xsd.type must be string.

Flag, whether whitespace in the value of the primitive type needs to be preserved. Valid values are

{preserve, default}.

This tag identifies the xsd:simpleType which represents the primitive data type in the meta-model. The value refers to a W3C XML schema data type. The value of the tagged value shall not contain the namespace of the W3C schema. E.g.: Instead of 'xsd:string' please use 'string'.

**Description**

string.

4

stereotype «primitive»

stereotype «primitive»

stereotype «primitive»

stereotype «primitive»

**Table 4.1: Description of tagged values that can be used for tailoring the mapping rules**

Some tags are not allowed to be used in combination with other tags. These constraints

29 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**Applicable to**

**Tag Name Value**

xml.xsd. maxLength

xml.xsd. pattern

xml.xsd. whitespace

<span id="page-28-0"></span>**4.1.2 Constraints on tags**

are listed in the next two subchapters.

**Type**

**Default Value**

Integer Empty Class with

String Empty Class with

String Empty Class with

xml.xsd.type String Empty Class with

<span id="page-29-0"></span>**4.1.2.1 Constraints on tags applied to properties**

xml.name

xml.namePlural

xml.roleElement / o

perElement / <sup>o</sup> xml.typeElement / o

perElement / <sup>o</sup>

ignored if the tagged value 'xml.attribute' is set to 'true'.

Multiplicity <sup>o</sup> /

Multiplicity /

xml.roleElement

xml.roleWrapperElement

xml.attribute o o o o / o o

sequenceOffset <sup>o</sup> /

If the tagged value 'xml.attribute' is set to true, then an XML attribute is created for the respective property. The name of the XML attribute is defined by the tagged value 'xml.name'. If the lower value of the multiplicity of the property is bigger than 0 and 'xml.enforceMinMultiplicity' is set to true, then the 'use' of the XML attribute is set to 'required'. The tagged values 'xml.roleElement', 'xml.roleWrapperElement', 'xml.typeElement', 'xml.typeWrapperElement', 'xml.enforceMaxMultiplicity' and 'xml.sequenceOffset' are

Please note, that the tagged value 'xml.attribute' is only allowed if the upper multiplicity of the property is 1 and the type of the property is an enumeration or a primitive data

30 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

xml.typeElement

xml.typeWrapperElement

xml.attribute

xml.enforceMaxMultiplicity

xml.enforceMinMultiplicity

xml.sequenceOffset

**Constraints on tags applied to properties**

xml.name /

xml.roleWrap-

xml.typeWrap-

xml.enforceMax-

xml.enforceMin-

xml.

type.

xml.namePlural /

xml.globalElement

<span id="page-30-1"></span>**4.1.2.2 Constraints on tags applied to classes**

xml.name

<span id="page-30-0"></span>**4.1.2.3 Constraints on values of xml.\*Element tagged values**

be able to support some MSR-TR-CAP concepts.

xml.namePlural

xml.name / o o xml.namePlural / o o xml.ordered / o o xml.text / o o xml.globalElement / o o xml.xsd.type o o o o o / o xml.mds.type o o o o o o /

The tagged values 'xml.xsd.type' and 'xml.mds.type' are used to specify a predefined data type which is defined in the W3C XML schema specification or in the Generic Structure Template [\[11\]](#page-6-10). If these tagged values are applied, then all other tagged

The following table depicts which combinations of values of the xml.\*Element tags are allowed. The column usage defines that a combination is either preferred, alternative, "handle with care" or not allowed. The first two categories always lead to consistent, unambiguous XML schema. The "handle with care" category describes mapping rules which might lead to invalid XML schema. Those mapping rules are allowed in order to

31 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

xml.ordered

xml.text

**Constraints on tags applied to classes**

values are ignored.

AUTOSAR FO R21-11

xml.xsd.type

xml.mds.type

**description**

Information is missing - might lead to ambiguous XML schema if two

Not allowed: typeWrapperElement without typeElement <sup>N</sup>

Information is missing - might lead to ambiguous descriptions if two

Preferred for properties without inheritance and upper multiplicity = 1, Handle with care if used with

Preferred for properties with inheritance and upper multiplicity

Not allowed: typeWrapperElement without typeElement <sup>N</sup>

Alternative solution for 0101 if the typeElements need to be wrapped

Handle with care: Type Element and Role Information is missing -

polymorphism and applies to very

by a typeWrapperElements.

might lead to ambiguous descriptions if used with upper multiplicity > 1 and/or inheritance.

It is a kind of shortchut for

specific usecases.

5

32 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

Handle with care: The resulting pattern will result in ambiguous

XML schema

inheritance

= 1.

Handle with care: Role

roles have the same type

Handle with care: Role

roles have the same type

**xml.roleWrapperElement**

**xml.roleElement**

0 0 0 0

0 0 0 1

0 0 1 0

0 0 1 1

0 1 0 0

0 1 0 1

0 1 1 0

0 1 1 1

1 0 0 0

**xml.typeWrapperElement**

**xml.typeElement**

AUTOSAR FO R21-11

**Usage**

**A=alternative,**

**with care, N=not**

H MSR

H MSR

H MSR

P XMI1.2

A MSR

XMI2.0, XMI2.1, MSR

P

H

**used in** 

**standard**

 **allowed)**

**H=handle**

**(P=preferred,**

4

**description**

Preferred for properties with upper

Not allowed: typeWrapperElement without typeElement <sup>N</sup>

Alternative mapping for (1001) if the typeElements need to be

alternative for properties without inheritance and upper multiplicity > 1, handle with care if used with

Alternative solution for properties

Not allowed: typeWrapperElement without typeElement <sup>N</sup>

with inheritance and upper multiplicity > 1 (1001)

wrapped by a

inheritance

1 1 1 1 Alternative solution for (1001) A MSR

This chapter describes how the XML schema production rules are configured for mapping the AUTOSAR meta-model to the AUTOSAR XML schema. Tagged values that are already defined in the AUTOSAR meta-model are not overwritten: The configuration rules defined in this chapter add missing tagged values. If the resulting combination of tagged values is invalid, an error needs to be indicated. The fault needs to be

**[TPS\_XMLSPR\_00037] XML Configuration of multiplicities** dThe tagged values 'xml.enforceMinMultiplicity' and 'xml.enforceMaxMultiplicity' are set to the default val-

33 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-32-0"></span>**4.2 Default configuration of XML schema production**

resolved by editing the tagged values in the AUTOSAR meta-model.

typeWrapperElements.

multiplicity > 1 <sup>P</sup> MSR

**xml.roleWrapperElement**

**xml.roleElement**

1 0 0 1

1 0 1 0

1 0 1 1

1 1 0 0

1 1 0 1

1 1 1 0

<span id="page-32-1"></span>**4.2.1 Configuration of multiplicities**

**xml.typeWrapperElement**

**xml.typeElement**

AUTOSAR FO R21-11

**Usage**

**A=alternative,**

**with care, N=not**

A MSR

A MSR

A MSR

**used in** 

**standard**

 **allowed)**

**H=handle**

**(P=preferred,**

{abstract}

**B2** + attB2: String

ues (see [\[TPS\\_XMLSPR\\_00036\]](#page-23-5)) if not explicitly defined otherwise in the AUTOSAR metamodel. Additionally, the multiplicities of all properties are updated according to the

• If 'xml.enforceMinMultiplicity = false', then set 'lower multiplicity' of property to 0.

• If 'xml.enforceMinMultiplicity = true', then no changes on 'lower multiplicity' of

• If 'xml.enforceMaxMultiplicity = false', then set 'upper multiplicity' of property to

• If 'xml.enforceMaxMultiplicity = true', then no changes on 'upper multiplicity' of

**B1** + attB1: String

<span id="page-33-1"></span>**Figure 4.1: Example meta-model**

Five cases are distinguished when configuring the mapping of properties in the AU-

1. **[TPS\_XMLSPR\_00038] XML Configuration of properties (upper multiplicity 1, no subclasses)** dUpper multiplicity of property = 1 and type of property has

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: upper multiplicity of property = 1, no need for a wrapper*

34 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

+theB

\*

**A** *B*

following rules:

property.

property.

**C** + attC: String

TOSAR meta-model:

no subclasses:

• xml.roleWrapperElement = false

• xml.typeWrapperElement = false

• xml.roleElement = true

+theC 1

c*()*

unbounded.

<span id="page-33-0"></span>**4.2.2 Mapping configuration for properties**

• xml.typeElement = false

property has no subclasses:

• xml.roleElement = false

• xml.typeElement = true

*an additional roleElement*

• xml.typeWrapperElement = false

• xml.roleWrapperElement = false

• xml.typeWrapperElement = false

• xml.roleElement = true

• xml.typeElement = true

*required*

c*()*

c*()*

subclasses:

• xml.roleWrapperElement = true

*Note: the type can uniquely be derived from meta-model*

this case the "\*Element" tagged values are set according to case 3.c*()*

The property 'theC' in [Figure](#page-33-1) [4.1](#page-33-1) depicts this case.

Note: If the tagged value 'extensionPoint' is used for a class and set to true, then the class is mapped as it would have subclasses. This allows for later adding subclasses without loosing backwards compatibility to older XML descriptions. In

2. **[TPS\_XMLSPR\_00039] XML Configuration of properties (upper multiplicity greater than 1, no subclasses)** dUpper multiplicity of property > 1 and type of

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: property can be determined by the roleWrapperElement, no need for*

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the typeElement can be chosen. We chose the typeElement since the resulting schema allows for adding subclasses to the type of the property. (see also case 4)*

*Note: roleWrapperElement is true, no additional wrapper required*

3. **[TPS\_XMLSPR\_00040] XML Configuration of properties (upper multiplicity 1, with subclasses)** dUpper multiplicity of property = 1 and type of property has

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: upper multiplicity of property = 1, no need for a wrapper*

35 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

4. **[TPS\_XMLSPR\_00041] XML Configuration of properties (upper multiplicity greater than 1, with subclasses)** dUpper multiplicity of property > 1 and type of

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: property can be determined by the roleWrapperElement, no need for*

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the type-Element can be chosen. For Primitives, we chose the roleElement since the*

*Note: roleWrapperElement is true, no additional wrapper required*

5. **[TPS\_XMLSPR\_00042] XML Configuration of properties (upper multiplicity greater than 1, primitive type or enum or association)** dUpper multiplicity of

*Note: roleWrapperElement is true, no additional wrapper required*

Tagged values 'xml.\*Element' that are already defined in the AUTOSAR meta-model are not overwritten. Therefore the mapping to XML can individually be configured if the

<span id="page-35-0"></span>**[TPS\_XMLSPR\_00056] Default settings for the XML Configuration of properties** dThe default settings for the XML Configuration of properties in production of the AU-

36 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

*MetaModel does not use subclassing for primitives.*

property > 1 and type of property is primitive or enum or association:

property has subclasses:

• xml.roleElement = false

• xml.typeElement = true

*an additional roleElement*

• xml.typeWrapperElement = false

• xml.roleWrapperElement = true

• xml.typeWrapperElement = false

TOSAR XML schema are summarized in [Table](#page-36-0) [4.2.](#page-36-0)c*()*

• xml.roleElement = true

• xml.typeElement = false

default mappings are not sufficient.

The property 'theB' in [Figure](#page-33-1) [4.1](#page-33-1) depicts this case.

*required*

*required*

c*()*

c*()*

• xml.roleWrapperElement = true

Inner name (usually

xml.name) Comment

sented in dest

sented in dest

sented in dest

sented in dest

get

sented in dest of atpTar-

get

sented in dest of atpTar-

Case Default configuration of Schema

xml.typeWrapperElement

xml.typeElement

0 1 0 0 {role}

yes =1 yes Association 0 1 0 0 {role}Ref Subclassing is repre-

yes =1 yes InstanceRef 0 1 0 0 {role}Iref Subclassing is repre-

yes =1 yes IsOfType 0 1 0 0 {role}Tref Subclassing is repre-

0 1 0 0 {role}

1 1 0 0 {role}s {role}

yes >1 yes Association 1 1 0 0 {role}Refs {role}Ref Subclassing is repre-

yes >1 yes InstanceRef 1 1 0 0 {role}Irefs {role}Iref Subclassing is repre-

**no** >1 yes IsOfType 1 1 0 0 {role}Trefs {role}Tref Subclassing is repre-

**Table 4.2: Overview of XML Schema Production Defaults**

In addition to the configuration defined in the previous section the following configura-

37 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

1 1 0 0 {role}s {role}

Wrapper name (usually xml. namePlural)

xml.roleElement

yes =1 no Aggregation 0 1 0 0 {role} yes =1 no Association 0 1 0 0 {role}Ref yes =1 no InstanceRef 0 1 0 0 {role}Iref yes =1 no IsOfType 0 1 0 0 {role}Tref

yes =1 yes Aggregation 0 1 0 1 {role} {type}

yes >1 no Aggregation 1 0 0 1 {role}s {type} yes >1 no Association 1 1 0 0 {role}Refs {role}Ref yes >1 no InstanceRef 1 1 0 0 {role}Irefs {role}Iref **no** >1 no IsOfType 1 1 0 0 {role}Trefs {role}Tref

yes >1 yes Aggregation 1 0 0 1 {role}s {type}

tion is applied to references (association with aggregation = none).

xml.RoleWrapperElement

applicable

Upper Multiplicity Target is Abstract Class

yes =1 no primitive

**no** =1 yes primitive

yes >1 no primitive

**no** >1 yes primitive

Type of Relation

Attribute

Attribute

Attribute

Attribute

<span id="page-36-1"></span>**4.2.3 Mapping configuration for references**

<span id="page-36-0"></span> for AUTOSAR

<span id="page-37-0"></span>**4.2.3.1 References without stereotypes**

1. Upper multiplicity of reference = 1

• xml.roleElememt = true

• xml.typeElement = false

2. Upper Multiplicity of reference > 1

• xml.roleElememt = true

• xml.typeElement = false

'xml.name' appended by "-REFS".c*()*

<span id="page-37-1"></span>**4.2.3.2 Instance references**

tagged values are applied:

references we basically distinguish the following two cases:

• Xml.RoleWrapperElement = false

• xml.typeWrapperElement = false

• Xml.RoleWrapperElement = true

• xml.typeWrapperElement = false

are properly modeled in the AUTOSAR meta-model.

**–** xml.roleElement = true

**–** xml.typeElement = false

• instanceRef meta-class:

**–** xml.typeWrapperElement = false

**–** xml.name = xml-name suffixed by '-IREF'

**–** xml.namePlural = xml-name suffixed by '-IREFS'

**[TPS\_XMLSPR\_00043] XML Configuration of references without stereotype** dFor

Furthermore 'xml.name' of properties representing the navigable association end of references is set to the default 'xml.name' appended by "-REF" (the default 'xml.name' is defined in [\[TPS\\_XMLSPR\\_00030\]](#page-17-3)). The 'xml.namePlural' is set to the default

The AUTOSAR Template UML Profile requires that all details of instance references

<span id="page-37-2"></span>**[TPS\_XMLSPR\_00044] XML Configuration of instance references** dThe following

38 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

class which contains the references to the context(s) and the target:

• Composite reference between the source of the instance reference and the meta-

**–** xml.name = xml-name suffixed by "-IREF". Additionally the "\_" is replaced

**–** xml.enforceMinMultiplicity = false (Consequently, this should be set to true as an InstanceRef shall always point to a target. However, not to break

**–** xml.sequenceOffset = 9999 (the target is the last element in the list of refer-

**–** xml.enforceMinMultiplicity = false (references to the contexts may be added

• references from instanceRef meta-class to contexts. For each context reference:

[Figure](#page-39-0) [4.2](#page-39-0) shows an example of a detailed representation of an instance reference in

39 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

• reference from instanceRef meta-class to the target (the reference to the target

by "--" in order to guarantee the uniqueness of the xml name.

backward-compatibility this has to remain false.)

**–** xml.enforceMaxMultiplicity = true

**–** xml.enforceMaxMultiplicity = true

**–** xml.roleWrapperElement = false

**–** xml.typeWrapperElement = false

**–** xml.roleElement = true

**–** xml.typeElement = false

is mandatory):

ences)

later)

the AUTOSAR meta-model.

c*()*

**Example**

**SystemTemplate::System** + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

**SystemTemplate::SystemMapping**

+mapping 0..\*

**SWmapping::SwcToEcuMapping**

«atpVariation»

+swMapping \*

«instanceRef»

+component 1..\*

XML schema:

**-->**

+component 1..\*

**Composition::SwComponentPrototype**

false" **mixed=**"false"**>**

**xsd:documentation>**

**<xsd:group ref=**"AR:AR-OBJECT"**/>**

**<xsd:group ref=**"AR:ATP-INSTANCE-REF"**/>**

**<xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

**<xsd:annotation>**

**</xsd:annotation> <xsd:sequence>**

**</xsd:sequence>**

**</xsd:complexType>**

1 {redefines atpTarget}

+targetComponent

**InstanceRefs:: ComponentInSystemInstanceRef**

«atpSplitable,atpVariation»

AUTOSAR FO R21-11

{redefines atpBase}

**SystemTemplate::RootSwCompositionPrototype**

\*

«atpVariation»

**Composition::CompositionSwComponentType**

1

«isOfType»

+softwareComposition

{redefines atpType}

**Components:: SwComponentType**

«atpDerived»

<span id="page-39-0"></span>0..\* «atpVariation,atpSplitable»

**Figure 4.2: Example of an instanceRef association**

The following XML snippet shows how this instance reference is represented in the

**<!-- complex type for class InstanceRefs::ComponentInCompositionInstanceRef**

**<xsd:documentation>**The ComponentInCompositionInstanceRef points to a

**<xsd:appinfo source=**"stereotypes"**>**atpObject,instanceRef**</xsd:appinfo>**

40 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

concrete SwComponentPrototype within a CompositionSwComponentType.**</**

**<xsd:complexType name=**"COMPONENT-IN-COMPOSITION-INSTANCE-REF" **abstract=**"

+component

\* «isOfType»

+type

+contextComponent

\* {ordered, subsets atpContextElement}

**<xsd:appinfo source=**"tags"**>**mmt.qualifiedName="

ComponentInCompositionInstanceRef"**</xsd:appinfo>**

**<xsd:group ref=**"AR:COMPONENT-IN-COMPOSITION-INSTANCE-REF"**/>**

+contextComposition

+base 0..1

0..1

{subsets atpContextElement}

+rootSoftwareComposition 0..1

**<!-- element group for class InstanceRefs::ComponentInSystemInstanceRef -->**

**<xsd:appinfo source=**"stereotypes"**>**atpObject,instanceRef**</xsd:appinfo>**

ComponentInSystemInstanceRef.contextComposition";pureMM. maxOccurs="1";pureMM.minOccurs="0";xml.sequenceOffset="20"**</**

**<xsd:attribute name=**"DEST" **type=**"AR:ROOT-SW-COMPOSITION-

ComponentInSystemInstanceRef.contextComponent";pureMM.maxOccurs= "-1";pureMM.minOccurs="0";xml.sequenceOffset="30"**</xsd:appinfo>**

**<xsd:attribute name=**"DEST" **type=**"AR:SW-COMPONENT-PROTOTYPE--

ComponentInSystemInstanceRef.targetComponent";pureMM.maxOccurs=" 1";pureMM.minOccurs="1";xml.sequenceOffset="40"**</xsd:appinfo>**

**<xsd:attribute name=**"DEST" **type=**"AR:SW-COMPONENT-PROTOTYPE--

41 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

PROTOTYPE--SUBTYPES-ENUM" **use=**"required"**/>**

**<xsd:element name=**"CONTEXT-COMPONENT-REF" **minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"CONTEXT-COMPOSITION-REF" **minOccurs=**"0"**>**

**<xsd:appinfo source=**"tags"**>**mmt.qualifiedName="

**<xsd:appinfo source=**"tags"**>**mmt.qualifiedName="

SUBTYPES-ENUM" **use=**"required"**/>**

**<xsd:element name=**"TARGET-COMPONENT-REF" **minOccurs=**"0"**>**

**<xsd:appinfo source=**"tags"**>**mmt.qualifiedName="

SUBTYPES-ENUM" **use=**"required"**/>**

**<xsd:group name=**"COMPONENT-IN-SYSTEM-INSTANCE-REF"**>**

**<!-- Association <<atpDerived>>base skipped -->**

**<xsd:extension base=**"AR:REF"**>**

**<xsd:extension base=**"AR:REF"**>**

**<xsd:extension base=**"AR:REF"**>**

**<xsd:appinfo source=**"tags"**>**mmt.qualifiedName=" ComponentInSystemInstanceRef"**</xsd:appinfo>**

**<xsd:annotation>**

**</xsd:annotation> <xsd:sequence>**

**<xsd:annotation>**

**</xsd:annotation> <xsd:complexType>**

**</xsd:complexType>**

**</xsd:element>**

unbounded"**> <xsd:annotation>**

**</xsd:annotation> <xsd:complexType>**

**</xsd:complexType>**

**<xsd:annotation>**

**</xsd:annotation> <xsd:complexType>**

**</xsd:complexType>**

**</xsd:element>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:element>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**xsd:appinfo>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:sequence>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**</COMPONENT-IREF> </COMPONENT-IREFS>**

An example instanceRef looks like:

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/

**[TPS\_XMLSPR\_00045] XML Configuration of type references** dIf the stereotype isOfType is applied to an association in the AUTOSAR meta-model then the tagged value 'xml.name' of the navigable association end is set to the default xml.name appended by "-TREF". According to the AUTOSAR Template Profile, the upper multiplicity of an association with stereotype isOfType is limited to 1. Therefore no

If the stereotype atpMixed is applied to a class in the AUTOSAR meta-model then the properties are represented by XML elements in arbitrary order and unbounded multiplicity. This only applies to properties that are not explicitly mapped to attributes

**[TPS\_XMLSPR\_00046] XML Configuration of classes with atpMixed** dThe following values are applied to classes with stereotype atpMixed (other values

42 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

multiplicity wrapper is required and no xml.namePlural needs to be defined.c*()*

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/theEngineVendor/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/vendor/

theSystem/aVehicle**</CONTEXT-COMPOSITION-REF>**

engineSpeedDetermination**</TARGET-COMPONENT-REF>**

theEngine**</CONTEXT-COMPONENT-REF>**

<span id="page-41-1"></span>**4.2.3.3 References with stereotype isOfType**

<span id="page-41-2"></span>**4.2.4 Stereotypes applied to classes**

by setting the 'xml.attribute' tag to 'true'.

specified in the meta-model are ignored):

**–** xml.ordered=false

**–** xml.text=false

• Values of the stereotyped meta-class:

**–** upper multiplicity = unbounded

• Values of the properties of the stereotyped meta-class:

<span id="page-41-0"></span>**4.2.4.1 Stereotype atpMixed**

**</xsd:group>**

**<...>**

**</...>**

**–** lower multiplicity = 0

**–** xml.roleElement = true

false (otherwise)

<span id="page-42-0"></span>**4.2.4.2 Stereotype atpMixedString**

Additionally, the XML elements may have text in-between.

(other values specified in the meta-model are ignored):

• Values of the properties of the stereotyped meta-class:

• Values of the stereotyped meta-class:

**–** upper multiplicity = unbounded

**–** xml.roleWrapperElement = false

**–** xml.typeWrapperElement = false

**–** xml.ordered=false

**–** lower multiplicity = 0

**–** xml.roleElement = true

false (otherwise)

**–** xml.text=true

c*()*

c*()*

**–** xml.roleWrapperElement = false

**–** xml.typeWrapperElement = false

**–** xml.typeElement = true (if the type of the property has concrete subclasses),

If the stereotype atpMixedString is applied to a class in the AUTOSAR metamodel then the properties may be represented by XML elements in arbitrary order and unbounded multiplicity. In this case the tagged value 'xml.ordered' is set to false and the tagged value 'xml.text' is set to true. See chapter [4.1.1](#page-23-2) for more details on the scope of the tagged value 'xml.text'. No wrappers are created for the properties.

**[TPS\_XMLSPR\_00047] XML Configuration of classes with atpMixedString** dThe following values are applied to classes with stereotype atpMixedString

**–** xml.typeElement = true (if the type of the property has concrete subclasses),

43 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-43-0"></span>**5 XML Schema production rules**

Each rule is described by the following information:

are denoted by script tags "<%" and "%>":

The meta-meta-model (UML2.0) element the rule applies to

The rule can only be applied if the precondition evaluates to true

The target pattern describes how the respective meta-model element is mapped to XML schema. Values that need to be read out of the AUTOSAR meta-model

The description explains the target pattern and how it can be parameterized.

[Figure](#page-44-1) [5.1](#page-44-1) depicts how a model is mapped to a XML schema. The header of the schema is created first, followed by XML representations for each class. After that the

44 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

• **UML example, XML schema example and XML instance example:**

These examples illustrate the application of the rule.

predefined data types and the footer of the schema are created.

ter [4.](#page-23-0)

• **Applies to:**

• **Precondition:**

• **Target pattern:**

• **Description:**

e.g.: <%=my variable %>.

<span id="page-43-1"></span>**5.1 Create model representation**

The following sections describe the mapping rules for an automatic generation of the AUTOSAR XML schema out of the intermediate meta-model. Please note that in the intermediate meta-model all tagged values and multiplicities are set as defined in chap-

**Create class Representation Create predefined data types**

**«iterative» for all metaclasses**

<span id="page-44-1"></span>**Figure 5.1: Model representation**

**<xsd:schema xmlns:<%=xmlNsPrefix%>**="<%=xmlNsUri%>"

5

45 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

targetNamespace="<%=xmlNsUri%>" elementFormDefault="qualified" attributeFormDefault="unqualified"> **<xsd:import namespace=**"http://www.w3.org/XML/1998/

5

xmlns:xsd="http://www.w3.org/2001/XMLSchema"

**[TPS\_XMLSPR\_00000] XML Schema production rule: xsd:schema** d

namespace"

metaclasses

**[XMLSPR\_00000] Create schema frame ‐ header**

<span id="page-44-0"></span>**5.1.1 Create xsd:schema**

**Applies to** Package **Precondition** n/a

**Target pattern**

«list» **metaclasses : Classes** AUTOSAR FO R21-11

**[XMLSPR\_00000] Create schema frame ‐ footer**

ActivityFinal

4

**Description:** This rule creates the header and footer of the XML schema. By default xmlNsPrefix is set to "AR" and

**xmlns:xsd=**"http://www.w3.org/2001/XMLSchema" **targetNamespace=**"http://autosar.org/schema/r4.0" **elementFormDefault=**"qualified" **attributeFormDefault=**"

**example: <xsd:schema xmlns:AR=**"http://autosar.org/schema/r4.0"

**example: <... xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"

http://www.w3.org/2001/XMLSchema-instance"

• If the stereotype enumeration is applied, then the class is mapped to an

• If the stereotype primitive is applied, then the data type denoted by the tagged value 'xml.mds.type' or 'xml.xsd.type' are used to represent the class

**–** If the class owns properties with 'xml.attribute=true' then an

**–** Additionally if the class owns properties with 'xml.attribute=false' then an

46 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

xsd:attributeGroup is created [\[TPS\\_XMLSPR\\_00002\]](#page-48-1).

xsd:group is created [\[TPS\\_XMLSPR\\_00001\]](#page-46-2).

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0

.xsd"**/>**

**<% for all classes { %>**

**<% } %> </xsd:schema>**

**UML example:** n/a

**XML schema**

**XML instance**

• Otherwise:

c*()*

(including their properties).

unqualified"**>**

autosar.xsd"**>**...

[Figure](#page-46-1) [5.2](#page-46-1) depicts XML schema fragments created for each class:

...

**</...>**

<span id="page-45-0"></span>**5.2 Create class representation**

xsd:enumeration [\[TPS\\_XMLSPR\\_00007\]](#page-55-1).

within the schema [\[TPS\\_XMLSPR\\_00006\]](#page-53-2).

**</xsd:schema>**

**<% call class representation %>**

4

the xmlNsUri is set to http://autosar.org/schema/r<realease\_number>. The body of the XML schema is composed of a namespace import of the XML namespace and representations for each class

**schemaLocation=**"http://www.w3.org/2001/03/xml

**[TPS\_XMLSPR\_00006] Create reference to predefined datatype]**

['xml.xsd.type' or 'xml.mds.type' is set]

**–** Additionally if the class is not abstract then an xsd:complexType is created [\[TPS\\_XMLSPR\\_00003\]](#page-49-1). If the tagged value 'xml.globalElement' is set to

**–** Additionally if the uml:class is referenced then an xsd:simpleType that represents the lists possible concrete instances of the uml:class

Class

**[TPS\_XMLSPR\_00007] Create xsd:simpleType for enumeration**

[enumeration]

Stereotype

**[TPS\_XMLSPR\_00025] Create xsd:simpleType for subtypes**

<span id="page-46-1"></span>**Figure 5.2: Class representation**

5

47 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

5

[is referenced]

**[TPS\_XMLSPR\_00002] Create xsd:attributeGroup**

<span id="page-46-2"></span>**[TPS\_XMLSPR\_00001] XML Schema production rule: xsd:** d

**<xsd:sequence> <% } else { %> <xsd:choice>**

**Precondition** None (classes without properties with xml.attribute=false will result in empty groups).

**<xsd:group name=**"<%=xmlName%>"**> <% if ( ordered ) { %>**

[not enumeration && not primitive]

[has property with 'xml.attribute = true']

true, then a global XML element declaration is created.

[\[TPS\\_XMLSPR\\_00025\]](#page-53-3).

**[TPS\_XMLSPR\_00001] Create xsd:group**

[has property with 'xml.attribute = false']

**[TPS\_XMLSPR\_00024] Create xsd:complexType with simple content**

[yes]

**[TPS\_XMLSPR\_00005] Create global xsd:element**

[xml:globalElement = true]

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not

simple content

class is not abstract

**[TPS\_XMLSPR\_00003] Create xsd:complexType**

[no]

global element

[xml.globalElement = false]

simple content = true if

mapped to xml attribute is <<primitive>> or <<enumeration>> uppermultiplicity of property that is not mapped to xml attribute is 1 xml.\*Element tagged values of property that is not mapped to xml attribute is false

<span id="page-46-0"></span>**5.2.1 Create xsd:group**

**Applies to** Class

**Target pattern**

AUTOSAR FO R21-11

**[TPS\_XMLSPR\_00026] Create a custom simple type**

['xml.xsd.customType' is set]

[primitive]

[no]

hasattributes

[yes]

**[TPS\_XMLSPR\_00001]Create xsd:group**

4

**Description:** If the class owns at least one property with '**xml.attribute=false**', then a xsd:group is created. The

[\[TPS\\_XMLSPR\\_00015\]](#page-79-1), [\[TPS\\_XMLSPR\\_00016\]](#page-80-1), [\[TPS\\_XMLSPR\\_00055\]](#page-70-1)

**minOccurs=**"1" **maxOccurs=**"1"**>**

**minOccurs=**"0" **maxOccurs=**"1"**>**

**minOccurs=**"0" **maxOccurs=**"1"**>**

5

48 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

xsd:sequence are ordered as defined in section [3.7.1.](#page-18-1)

name of the xsd:group maps to the XML-name of the class. The XML elements nested in the

If the tagged value '**xml.ordered=true**' is set then the contents are listed in an xsd:sequence. Otherwise they are listed within an xsd:choice. If there are no child elements of the class (i.e. all children have '**xml.attribute=false**' or are atpAbstract or atpDerived), an empty

The XML-elements representing the properties are created by rules [\[TPS\\_XMLSPR\\_00008\]](#page-60-1), [\[TPS\\_XMLSPR\\_00009\]](#page-63-1), [\[TPS\\_XMLSPR\\_00023\]](#page-65-1), [\[TPS\\_XMLSPR\\_00022\]](#page-67-1), [\[TPS\\_XMLSPR\\_00010\]](#page-71-1), [\[TPS\\_XMLSPR\\_00011\]](#page-72-1), [\[TPS\\_XMLSPR\\_00012\]](#page-74-1), [\[TPS\\_XMLSPR\\_00013\]](#page-76-1), [\[TPS\\_XMLSPR\\_00014\]](#page-77-1),

**<!-- property representations created by rules**

**, TPS\_XMLSPR\_00022, TPS\_XMLSPR\_00010,**

**, TPS\_XMLSPR\_00014, TPS\_XMLSPR\_00015, TPS\_XMLSPR\_00016, TPS\_XMLSPR\_00055 -->**

**<xsd:element name=**"SHORT-NAME" **type=**"AR:IDENTIFIER"

5

**<xsd:element name=**"LONG-NAME" **type=**"xsd:string"

**<xsd:element name=**"CATEGORY" **type=**"xsd:string"

**TPS\_XMLSPR\_00008, TPS\_XMLSPR\_00009, TPS\_XMLSPR\_00023**

**TPS\_XMLSPR\_00011, TPS\_XMLSPR\_00012, TPS\_XMLSPR\_00013**

**<% } // end if %>**

**<% call rule**

**</xsd:sequence> <% } else { %> </xsd:choice> </xsd:choice> <% } // end if %>**

**</xsd:group>**

xsd:sequence is generated.

**example: <xsd:group name=**"IDENTIFIABLE"**> <xsd:sequence>**

**UML example:** See [Figure](#page-48-2) [5.3.](#page-48-2)

**XML schema**

**<% for all properties {**

**TPS\_XMLSPR\_00008 | TPS\_XMLSPR\_00009 | TPS\_XMLSPR\_00023 | TPS\_XMLSPR\_00022 | TPS\_XMLSPR\_00010 | TPS\_XMLSPR\_00011 | TPS\_XMLSPR\_00012 | TPS\_XMLSPR\_00013 | TPS\_XMLSPR\_00014 | TPS\_XMLSPR\_00015 | TPS\_XMLSPR\_00016 | TPS\_XMLSPR\_00055 %>** } // end for %> **<% if ( ordered ) { %>**

4 **<xsd:choice maxOccurs=**"unbounded" **minOccurs=**"0"**>**

tagged value of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

4

<span id="page-48-2"></span>**Figure 5.3: UML example - Create xsd:group**

<span id="page-48-1"></span>**[TPS\_XMLSPR\_00002] XML Schema production rule: xsd:attributeGroup** d

**<xsd:attributeGroup name=**"<%=xmlName%>"**>**

5

49 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<% call rule TPS\_XMLSPR\_00019 %>**

**</xsd:attributeGroup>**

**<% for all properties represented as XML attributes {**

**<SHORT-NAME>**theShortName**</SHORT-NAME> <LONG-NAME>**theLongtName**</LONG-NAME> <CATEGORY>**theCategory**</ CATEGORY >**

**</xsd:sequence>**

**</xsd:group>**

**</...>**

**Identifiable**

<span id="page-48-0"></span>**5.2.2 Create xsd:attributeGroup**

**Precondition** Exists properties with "xml.attribute=true"

} %>

+ shortName: Identifier + longName: String [0..1] + category: String [0..1]

+ uuid: String

**Applies to** Class

**Target pattern**

**XML instance**

c*()*

**example: <...>**

4 **<!-- end property representations created by rules -->**

tagged value of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

4 **Description:** If at least one property is marked by the tagged value 'xml.attribute=true', then a xsd:attributeGroup is

**<!--attributes defined by rule TPS\_XMLSPR\_00019 -->**

<span id="page-49-2"></span>**Figure 5.4: UML example - Create xsd:attributeGroup**

**<xsd:complexType name=**"<%=xmlName%>" **mixed=**"<%=xmlText%>"**>**

**<% for (myclass in {class and all baseclasses}) { %>**

5

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:group ref=**"<%=baseclassNsPrefix%>:<%=

5

50 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-49-1"></span>**[TPS\_XMLSPR\_00003] XML Schema production rule: xsd:complexType** d

**<% if ( ordered ) { %>**

**<% if ( ordered ) { %>**

myclassXmlName%>"**/>**

**<xsd:sequence> <% } else { %>**

**<% } %>**

**<% }**

property.

n/a

**Identifiable**

<span id="page-49-0"></span>**5.2.3 Create xsd:complexType**

**Applies to** Class

**Target pattern**

**Precondition** isAbstract=false

+ shortName: Identifier + longName: String [0..1] + category: String [0..1]

+ uuid: String

**example: <xsd:attributeGroup name=**"IDENTIFIABLE"**>**

**</xsd:attributeGroup>**

**UML example:** See [Figure](#page-49-2) [5.4.](#page-49-2)

**XML schema**

**XML instance example:**

c*()*

created. The name of the xsd:attributeGroup is defined by the XML-name of the class which owns the

4

**<% for (class and all baseclasses) { %>**

**<% } // for (class and all baseclasses) %>**

**Description:** If the class is not abstract then a xsd:complexType is created. The name of the xsd:complexType is

baseclassXmlName%>"**/>**

Otherwise they are listed within a xsd:choice.

**</xsd:sequence> <% } else { %> </xsd:choice>**

**</xsd:complexType>**

**example: <xsd:complexType name=**"AUTOSAR"**> <xsd:sequence>**

**</xsd:sequence>**

**</xsd:complexType>**

<span id="page-50-0"></span>**5.2.4 Create xsd:complexType with simple content**

**<% } %>**

**UML example:** See [Figure](#page-50-1) [5.5.](#page-50-1)

n/a

**XML schema**

**XML instance example:**

**simple content** d

**Applies to** Class

c*()*

4

**<xsd:attributeGroup ref=**"<%=baseclassNsPrefix%>:<%=

defined by the XML-name of the class. The created xsd:complexType doesn't directly define XML representations of properties. Instead it refers to the xsd:groups and xsd:attributeGroups which have

If the tagged value '**xml.ordered=true**' is set then the xsd:groups are listed in a xsd:sequence.

been created for the class and all super-classes (see rule [\[TPS\\_XMLSPR\\_00001\]](#page-46-2) and [\[TPS\\_XMLSPR\\_00002\]](#page-48-1) ). The groups are ordered as defined in section [3.7.2.](#page-19-0)

If '**xml.text=true**' then the attribute 'mixed' of the xsd:complexType is set to 'true'.

**<xsd:group ref=**"AR:AUTOSAR"**/>**

**<xsd:attributeGroup ref=**"AR:AUTOSAR"**/>**

**AUTOSAR**

<span id="page-50-1"></span>**Figure 5.5: UML example - Create xsd:complexType**

**[TPS\_XMLSPR\_00024] XML Schema production rule: xsd:complexType with**

5

51 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

4

upper multiplicity of property that is not mapped to xml attribute is 1 AND

propertyTypeXmlName%>"**>**

baseclassXmlName%>"**/>**

**Description:** If the class is not abstract and it contains exactly one (derived or owned) property that is not mapped

contains the data of the property which is not mapped to an xml.attribute.

be mapped to simpleContent. In this case an error shall be reported.

**<xsd:extension base=**"AR:INTEGER"**>**

**<xsd:attributeGroup ref=**"AR:LIMIT"**/>**

52 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

**example: <xsd:complexType name=**"LIMIT"**>**

**</xsd:complexType>**

**example: <... LIMIT-TYPE=**"CLOSED"**>** 1000 **</...>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

xml.\*Element tagged values of property that is not mapped to xml attribute is false

**<% for (class and all baseclasses) { %>**

**<% } // for (class and all baseclasses) %>**

to an xml.attribute and this property is not represented by any XML elements (tagged values xml.\*Element=false) then a xsd:complexType with simpleContent is generated. The simpleContent

If the type of the property that is represented as attribute has properties, then these properties cannot

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not mapped to xml attribute is «primitive» or «enumeration» AND

**<xsd:complexType name=**"<%=xmlName%>" **mixed=**"<%=xmlText%>"**>**

**<xsd:extension base=**"<%=propertyTypeNsPrefix%>:<%=

**<xsd:attributeGroup ref=**"<%=baseclassNsPrefix%>:<%=

**Precondition** isAbstract=false AND

**UML example:** See [Figure](#page-52-1) [5.6.](#page-52-1)

**XML schema**

**XML instance**

c*()*

**Target pattern**

«primitive» **Integer**

**Limit**

<span id="page-52-1"></span>**Figure 5.6: UML example - Create xsd:complexType with simple content**

**[TPS\_XMLSPR\_00005] XML Schema production rule: global xsd:element** d

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<% typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

53 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

created. The name of the xsd:element is defined by the XML-name of the class and the type is defined by the xsd:complexType which was defined by [\[TPS\\_XMLSPR\\_00003\]](#page-49-1). The namespace

**Description:** If the class is marked by the tagged value 'xml.globalElement=true' then a global xsd:element is

prefix is defined by the tagged value 'xml.nsPrefix'.

**example: <xsd:element name=**"AUTOSAR" **type=**"AR:AUTOSAR"**/>**

+ limitType: LimitTypeEnum

tagged values of limitType:

xml.attribute=true

+ value: Integer

tagged values of value: xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

<span id="page-52-0"></span>**5.2.5 Create global xsd:element**

**Precondition** xml.globalElement=true

**UML example:** See [Figure](#page-53-4) [5.7.](#page-53-4)

**example: <AUTOSAR>**

...

**</AUTOSAR>**

**Applies to** Class

**Target pattern:**

**XML schema**

**XML instance**

c*()*

**AUTOSAR** *tags* xml.globalElement = true

<span id="page-53-4"></span>**Figure 5.7: UML example - Create global xsd:element**

<span id="page-53-3"></span>**[TPS\_XMLSPR\_00025] XML Schema production rule: enumeration of subtypes** d

**<xsd:restriction base=**"xsd:string"**> <% for type and all subtypes { %>**

**</xsd:restriction> </xsd:simpleType>**

**example: <xsd:element name=**"B--SUBTYPES-ENUM"**>**

**example: <THE-B-REF DEST=**"B-1"**>**/shortname**</THE-B-REF>**

**</restriction> </xsd:element>**

<span id="page-53-1"></span>**5.2.7 Create reference to XML predefined data type**

**Precondition** tagged value 'xml.xsd.type=...' or 'xml.mds.type=...' defined

**Applies to** class with stereotype primitive

**<%} // for type and all subtypes %>**

**Description:** Creates an enumeration which represents the XML names of the class and all its subtypes. This enumeration is required for describing potential destination types of references.

> **<xsd:restriction base=**"xsd:string"**> <xsd:enumeration value=**"B-1"**/> <xsd:enumeration value=**"B-2"**/>**

<span id="page-53-2"></span>**[TPS\_XMLSPR\_00006] XML Schema production rule: reference to XML prede-**

5

54 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:simpleType name=**"<%=xmlName%>--SUBTYPES-ENUM"**>**

**<xsd:enumeration value=**"<%=typeXmlName%>"**/>**

<span id="page-53-0"></span>**5.2.6 Create enumeration of subtypes**

**Applies to** Class

**Target pattern:**

**XML schema**

**XML instance**

**fined data type** d

c*()*

**Precondition** Class is referenced

**UML example:** See [Figure](#page-82-1) [5.16.](#page-82-1)

4

**Description:** Each class with the stereotype primitive is represented by the xsd:simpleType that is defined

the tagged value 'xml.xsd.customType'. In the latter case rule XXX is applied.

«primitive» **String**

*tags* xml.xsd.type = string

<span id="page-54-1"></span>**Figure 5.8: UML example - Create reference to XML predefined data type**

<span id="page-54-2"></span>**[TPS\_XMLSPR\_00026] XML Schema production rule: custom simple type** d

**<xsd:simpleType name=**"<%=xmlName%>--SIMPLE"**> <xsd:restriction base=**"<%=xmlXsdType%>"**> <xsd:pattern value=**"<%=xmlXsdPattern%>"**/>**

**<% if (class has attributes) { %>**

5

55 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:extension base=**"AR:<%=xmlName%>--SIMPLE"**> <xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

**<xsd:attributeGroup ref=**"<%=xmlName%>" **/> <% } // end if (class has attributes) %>**

5

**<xsd:complexType name=**"<%=xmlName%>"**>**

corresponds to "xsd".

**example: <... type=**"xsd:string" **...>**

("AR").

<span id="page-54-0"></span>**5.2.8 Create a custom simple type**

**Applies to** class with stereotype primitive **Precondition:** tagged value 'xml.xsd.customType=...' defined

> **</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**UML example:** See [Figure](#page-54-1) [5.8.](#page-54-1)

... type="<%=typeXmlNsPrefix%>:<%=xmlXsdType%>" ...

by the tagged value 'xml.xsd.type' or 'xml.mds.type', unless a custom xsd:simpleType is defined by

If xml.xsd.type is used, then the type is defined in the W3C xml schema and the typeXmlNsPrefix

If xml.mds.type is used, then the type is defined in the namespace of the generated XML schema

The predefined W3C XML schema data type string is used to represent the primitive class String.

**Target pattern:**

**XML schema example:**

**XML instance**

**Target pattern:**

c*()*

4

**Description:** Each class with stereotype primitive and tagged value xml.xsd.customType set is

**example: <xsd:simpleType name=**"POSITIVE-INTEGER--SIMPLE"**> <xsd:restriction base=**"xsd:string"**>**

**<xsd:complexType name=**"POSITIVE-INTEGER"**>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

the tagged value xml.xsd.pattern.

[0-1]\*"**/> </xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**example: <... type=**"AR:POSITIVE-INTEGER" **...>**

<span id="page-55-2"></span>xml.xsd.type = string

<span id="page-55-0"></span>**5.2.9 Create xsd:simpleType for enumeration**

**</xsd:complexType>**

**UML example:** See [Figure](#page-55-2) [5.9.](#page-55-2)

**XML schema**

**XML instance**

**meration** d

c*()*

4

represented by two elements in the schema, a custom xsd:simpleType and a xsd:complexType with simple content. The name of the xsd:simpleType maps to the XML-name of the class suffixed by "--SIMPLE", the name of the xsd:complexType maps to XML-name of the class. The base for the simple type is the type defined in the tagged value xml.xsd.type. The restriction pattern is taken from

**<xsd:pattern value=**"[1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b

**<xsd:extension base=**"AR:POSITIVE-INTEGER--SIMPLE"**>**

**<xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

«primitive» **PositiveInteger** *tags*

xml.xsd.pattern = [1‐9][0‐9]\*|0x[0‐9a‐f]\*|0[0‐7]\*|0b[0‐1]\*

**Figure 5.9: UML example - Create a custom simple type**

<span id="page-55-1"></span>**[TPS\_XMLSPR\_00007] XML Schema production rule: xsd:simpleType for enu-**

56 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

xml.xsd.customType = POSITIVE‐INTEGER

**Applies to:** class with stereotype enumeration

**</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

**</xsd:complexType>**

**<xsd:simpleType name=**"<%=xmlName%>--SIMPLE"**> <xsd:restriction base=**"xsd:string"**> <% for all attributes { %>**

**<%} // end for all attributes %>**

**Description:** Each class with stereotype enumeration is represented by two elements in the schema, a

enumeration literals are defined by the property names of the class.

**example: <xsd:simpleType name=**"ENUMERATION-INFO-TYPE--SIMPLE"**> <xsd:restriction base=**"xsd:string"**> <xsd:enumeration value=**"DATA"**/> <xsd:enumeration value=**"EVENT"**/>**

**<xsd:complexType name=**"ENUMERATION-INFO-TYPE"**>**

«enumeration» **EnumerationInfoType**

**Figure 5.10: UML example - Create xsd:simpleType for enumeration**

57 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-56-0"></span> data event

**<xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

**<xsd:extension base=**"AR:ENUMERATION-INFO-TYPE--SIMPLE"**>**

**<xsd:complexType name=**"<%=xmlName%>"**>**

**<xsd:enumeration value=**"<%=attributeXmlName%>"**/>**

**<xsd:extension base=**"AR:<%=xmlName%>--SIMPLE"**> <xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

custom xsd:simpleType and an xsd:complexType with simple content. The name of the xsd:simpleType maps to the XML name of the class suffixed by "--SIMPLE", the name of the xsd:complexType maps to XML name of the class. The xsd:simpleType defines an enumeration. The

**Precondition:** n/a

**UML example:** See [Figure](#page-56-0) [5.10.](#page-56-0)

**XML schema**

**XML instance**

c*()*

**example:** "data"

**Target pattern:**

<span id="page-57-0"></span>**5.3 Create composite property representation (mapping to XML**

**<% if lowerMultiplicity >** 0 { %>

**Description:** An xsd:attribute is created for each property with the tagged value '**xml.attribute=true**'. The name of

**example: <xsd:attribute name=**"UUID" **type=**"xsd:string" **use=**"optional"

58 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:attribute name=**"<%=xmlName%>" **type=**"<%=typeXmlNsPrefix

the xsd:attribute is defined by the XML name of the represented property. If the lower multiplicity of the property is bigger than 0 then the use of the attribute is required, otherwise it is optional.

**[TPS\_XMLSPR\_00019] XML Schema production rule: xsd:attribute** d

upper multiplicity of property = 1

**<% } %>**

**example: <... UUID=**"12343-23342-12345-2333"**/>**

%>:<%=typeXmlName%>"

use="required" **<% } else { %>** use="optional"

**attributes)**

**Applies to:** Property

**Target pattern:**

**XML schema**

**XML instance**

c*()*

<span id="page-57-1"></span>**5.3.1 Create xsd:attribute**

**Precondition:** xml.attribute=true

/>

**/>**

**UML example:** See [Figure](#page-58-1) [5.11.](#page-58-1)

tagged values of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

<span id="page-58-1"></span>**Figure 5.11: UML example - Create xsd:attribute**

<span id="page-58-0"></span>**5.4 Create composite property representation (mapping to XML**

Composite properties are properties with 'aggregation=composite'. If the tagged value 'xml.attribute=false' (default), then those properties are mapped to XMLelements. Depending on the values of the tagged values 'xml.roleWrapperElement', 'xml.roleElement', 'xml.typeWrapperElement' and 'xml.typeElement' one of the following rules is chosen. All rules that map composite properties to XML elements are called 'Composite Property Representation' extended by a number denoting the settings of the aforementioned tagged values. The first digit reflects the value of 'xml.roleWrapperElement', the second digit reflects the value of 'xml.roleElement', the third digit reflects the value of 'xml.typeWrapperElement' and the last digit reflects the

[Figure](#page-59-0) [5.12](#page-59-0) illustrates how the rules are chosen based on the tagged values.

59 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**Identifiable**

+ shortName: Identifier + longName: String [0..1] + category: String [0..1]

**elements)**

value of 'xml.typeElement'.

+ uuid: String

**[TPS\_XMLSPR\_00008] Create composite property representation(1111)**

> [xml.roleWrapperElement && xml.roleElement && xml.typeWrapperElement && xml.typeElement]

> [xml.roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

**[TPS\_XMLSPR\_00009] Create composite property representation (1101)**

**[TPS\_XMLSPR\_00023] Create composite property representation (1100)**

[xml.roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && NOT xml.typeElement]

**[TPS\_XMLSPR\_00022] Create composite property representation (1011)**

[xml.roleWrapperElement && NOT xml.roleElement && xml.typeWrapperElement && xml.typeElement]

**[TPS\_XMLSPR\_00010] Create composite property representation (1001)**

[xml.roleWrapperElement && NOT xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

**[TPS\_XMLSPR\_00055] Create composite property representation (1000)**

[xml.roleWrapperElement && NOT xml.roleElement && NOT xml.typeWrapperElement && NOT xml.typeElement]

AUTOSAR FO R21-11

**[TPS\_XMLSPR\_00011] Create composite property representation (0111)**

**[TPS\_XMLSPR\_00012] Create composite property representation (0101)**

[NOT xml.roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

[NOT xml.roleWrapperElement && xml.roleElement && xml.typeWrapperElement && xml.typeElement]

**[TPS\_XMLSPR\_00013] Create composite property representation (0100)**

[NOT xml.roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && NOT xml.typeElement]

**[TPS\_XMLSPR\_00014] Create composite property representation (0011)**

[NOT xml.roleWrapperElement && NOT xml.roleElement && xml.typeWrapperElement && xml.typeElement]

**[TPS\_XMLSPR\_00015] Create composite property representation (0001)**

> [NOT xml.roleWrapperElement && NOT xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

**Error**

<span id="page-59-0"></span>**Figure 5.12: Property representation (aggregation composite)**

60 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

[otherwise]

xml. \*Element ?

**:Property**

**[TPS\_XMLSPR\_00016] Create composite property representation (0000)**

[NOT xml.roleWrapperElement && NOT xml.roleElement && NOT xml.typeWrapperElement && NOT xml.typeElement]

{abstract}

[Figure](#page-60-2) [5.13](#page-60-2) shows an example meta-model that is used as an example for the following mapping rules. The class 'A' owns a property called 'theB' which is of type 'B'. The multiplicity of this property is 0..\*. Additionally the class 'A' owns a property called 'theC' which is of type 'C'. The upper multiplicity of 'theC' is 1 and the lower multiplicity

<span id="page-60-2"></span>**Figure 5.13: Example meta-model of composite property**

[Figure](#page-60-3) [5.14](#page-60-3) shows an example instance of the meta-model shown in [Figure](#page-60-2) [5.13.](#page-60-2) This

**Figure 5.14: Example instance of composite property**

<span id="page-60-1"></span>**[TPS\_XMLSPR\_00008] XML Schema production rule: composite property repre-**

61 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

instance is used as a basis for the XML instance examples of the following rules.

**:A**

<span id="page-60-3"></span>**:C** attC = someValueC

<span id="page-60-0"></span>**5.4.1 Create composite property representation (1111)**

+theC

**B1** + attB1: String

+theB

+theB

+theB

\*

**:B1** attB1 = someValueB1

**:B2** attB2 = someValueB2

**A** *B*

is 1.

**C** + attC: String

**sentation (1111)** d

+theC 1

AUTOSAR FO R21-11

**B2** + attB2: String

**minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

) {%>0<%} else {%>1<%}%>"

**<xsd:all minOccurs=**"<%if (lowerMultiplicity. equals("**0**")) {%>0<%} else {%>1<%}%>"**>**

**<xsd:element name=**"<%=typeXmlNamePlural%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity %>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=typeXmlName%>" **type =**"<%=typeXmlNsPrefix%>:<%=typeXmlName

**minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**Applies to:** Property

**Target pattern:**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == true &&

**<xsd:complexType>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% for all types { %>**

**<xsd:complexType>**

%>"**/> </xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by

XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper

• Role XML elements are nested within the role wrapper element. The name of these

• For each type and subtype of the property a type wrapper XML element is created. The name of the XML element is defined by the xml.namePlural of the type of the property. • Nested in these type wrappers only elements representing the same types as the type

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>** 5

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

the xml.namePlural of the property.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

62 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**</xsd:element> </xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

wrapper are allowed.

**<xsd:complexType>**

**</xsd:element>**

multiplicity.

**UML example:** See above.

**XML schema**

**<xsd:complexType>**

xml.typeElement == true

4

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

5

63 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

unbounded"**>**

**=**"1"**>**

**</xsd:element>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**<xsd:complexType>**

"1"**>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<xsd:complexType>**

**>**

**=**"1"**>**

unbounded"**> <xsd:complexType>**

4 **<xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-63-1"></span>**[TPS\_XMLSPR\_00009] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

5

64 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

) {%>0<%} else {%>1<%}%>"

5

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**XML instance**

c*()*

**sentation (1101)** d

**Target pattern:**

**Applies to:** Property

**example: <...>**

**<THE-BS> <THE-B> <B1S> <B1>**

> **</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> </THE-B> </THE-BS> <THE-CS> <THE-C> <CS> <C>**

**</C> </CS> </THE-C> </THE-CS>**

<span id="page-63-0"></span>**5.4.2 Create composite property representation (1101)**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == false &&

**<xsd:complexType>**

xml.typeElement == true

4

**<% for all types { %>**

**<% } // end for all types %>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

the xml.namePlural of the property.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-B"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

**</xsd:element>**

multiplicity.

**<xsd:complexType>**

**UML example:** See above.

**XML schema**

4

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by

• Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper

• Nested in role element at most one XML-element representing the type is allowed.

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

5

65 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"THE-C"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>" **/>**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-65-1"></span>**[TPS\_XMLSPR\_00023] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% for all types { %>**

5

66 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

} else { %>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

> >0) {%>1<% } else { %>0<%}%>" **maxOccurs=**"1"**>**

> > 5

**minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%

**<xsd:choice minOccurs=**"<% if (lowerMultiplicity

**XML instance**

c*()*

**sentation (1100)** d

**Target pattern:**

**Applies to:** Property

**example: <...>**

**<THE-BS> <THE-B> <B1>**

> **</B1> <B2>**

**</B2> </THE-B> </THE-BS> <THE-CS> <THE-C> <C>**

**</C> </THE-C> </THE-CS>**

<span id="page-65-0"></span>**5.4.3 Create composite property representation (1100)**

**<% if ( types.length >** 1 ) { %>

**<xsd:complexType>**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == false &&

**<xsd:complexType>**

xml.typeElement == false

4

typeXmlName%>"**/> <% } // end for all types %>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

} else { %>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=roleXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by

• Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly shows up within the declaration of this

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

5

67 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element> <% } else { %>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

**<xsd:complexType>**

the xml.namePlural of the property.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-B"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

element.

**</xsd:element>**

**<xsd:complexType>**

**<% } %>**

**UML example:** See above.

**XML schema**

4 **<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=

**minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%

4

**<xsd:group ref=**"AR:C"**/>**

**>**

**</xsd:element>**

**<THE-BS> <THE-B>**

> **</THE-B> <THE-B>**

**</THE-B> </THE-BS> <THE-CS> <THE-C>**

**</THE-C> </THE-CS> </...>**

<span id="page-67-0"></span>**5.4.4 Create composite property representation (1011)**

**XML instance**

c*()*

**sentation (1011)** d

**Target pattern:**

**Applies to:** Property

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == true &&

**<xsd:complexType>**

xml.typeElement == true

**example: <...>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-67-1"></span>**[TPS\_XMLSPR\_00022] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

else {%>0<%}%>"

5

68 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

5

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**</xsd:element> </xsd:choice> </xsd:complexType>**

4 **<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

4

else {%>0<%}%>"

**<% for all types { %>**

"0" **maxOccurs=**"1"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

wrapper are allowed.

the xml.namePlural of the property.

**</xsd:element>**

**UML example:** See above.

4 **<xsd:all minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**<xsd:element name=**"<%=typeXmlNamePlural%>" **minOccurs=**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by

• For each type and subtype of the property a type wrapper XML element is created. • Nested in these type wrappers only elements representing the same types as the type

5

69 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

**maxOccurs=**"<%=types.length%>"**>**

4

**<xsd:all minOccurs=**"0" **maxOccurs=**"2"**>**

**<xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

5

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:all minOccurs=**"0" **maxOccurs=**"1"**>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

5

70 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element>**

**<THE-BS> <B1S> <B1>**

> **</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> </THE-BS> <THE-CS> <CS> <C>**

**</xsd:element>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:element>**

**<xsd:complexType>**

**XML schema**

**XML instance**

**example: <...>**

4

<span id="page-70-1"></span>**[TPS\_XMLSPR\_00055] XML Schema production rule: composite property repre-**

**<ATT-C>**someValueC**</ATT-C>**

**</C> </CS> </THE-CS>**

<span id="page-70-0"></span>**5.4.5 Create composite property representation (1000)**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<xsd:complexType>**

"**/>**

**</xsd:choice> </xsd:complexType>**

**Description:** An XML element is created that represents the property:

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

declaration of this element.

**</xsd:element>**

**<% for all types { %>**

**<% } // end for all types %>**

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

71 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

xml.typeElement == false

**=**"1"**>**

c*()*

**sentation (1000)** d

**Target pattern:**

**Applies to:** Property

**UML example:** See above.

**XML schema**

4

**<xsd:element name=**"<%=roleXmlNamePlural%>" **minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%} else {%>0<%}%>" **maxOccurs**

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the xml.namePlural of the property. The content model of the type directly shows up within the

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

5

4

<span id="page-71-1"></span>**[TPS\_XMLSPR\_00010] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% } // end for all types %>**

5

72 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<% for all types { %>**

else {%>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**<xsd:group ref=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1> <ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-71-0"></span>**5.4.6 Create composite property representation (1001)**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<THE-BS>**

**</THE-BS> <THE-CS>**

**</THE-CS> </...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

xml.typeElement == true

**XML instance**

c*()*

**example: <...>**

**sentation (1001)** d

**Target pattern:**

**Applies to:** Property

4 **<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

4

is defined by the xml.name of the type of the property.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by

• An XML-element representing the type or subtype of the property. The name of this element

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-72-1"></span>**[TPS\_XMLSPR\_00011] XML Schema production rule: composite property repre-**

73 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-72-0"></span>**5.4.7 Create composite property representation (0111)**

**Description:** A set of XML elements is created that represent the property:

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<THE-BS> <B1>**

> **</B1> <B2>**

**</B2> </THE-BS> <THE-CS> <C>**

**</C> </THE-CS> </...>**

**UML example:** See above.

**XML schema**

**XML instance**

c*()*

**sentation (0111)** d

**example: <...>**

the xml.namePlural of the property.

**Applies to:** Property

**Target pattern:**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == true &&

**<xsd:complexType>**

**<% for all types { %>**

**<xsd:element name=**"<%=roleXmlName%>"

) {%>0<%} else {%>1<%}%>"**>**

"0" **maxOccurs=**"1"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

5

74 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**</xsd:element>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

wrapper are allowed.

unbounded"**> <xsd:complexType>**

**</xsd:element>**

**UML example:** See above.

**XML schema**

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:all minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

**<xsd:element name=**"<%=typeXmlNamePlural%>" **minOccurs=**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

• XML elements representing the property name. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower

**<xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2" **type=**"AR:B2"**/>** 5

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

• For each type and subtype of the property a type wrapper XML element is created. The name of the XML element is defined by the xml.namePlural of the type of the property. • Nested in these type wrappers only elements representing the same types as the type

multiplicity of the property; the maximum occurrence is the upper multiplicity.

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

xml.typeElement == true

4

**</xsd:choice> </xsd:complexType>**

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-74-1"></span>**[TPS\_XMLSPR\_00012] XML Schema production rule: composite property repre-**

75 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

> **</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> </THE-B> <THE-C> <CS> <C>**

**</C> </CS> </THE-C>**

<span id="page-74-0"></span>**5.4.8 Create composite property representation (0101)**

**</...>**

**</xsd:element>**

**<THE-B> <B1S> <B1>**

**XML instance**

c*()*

**sentation (0101)** d

**example: <...>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:element>**

4

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"**>**

**Applies to:** Property

**UML example:** See above

**XML schema**

**XML instance**

**example: <...>**

**Target pattern:**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == false &&

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

unbounded"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<THE-B> <B1>**

**</B1> </THE-B> <THE-B> <B2>**

**</xsd:element>**

**maxOccurs=**"1"**> <% for all types { %>**

**<xsd:element name=**"<%=roleXmlName%>"

**<% } // end for all types %>**

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>"

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• XML elements representing the property name. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower

• Nested in role XML element at most one XML-element representing the type is allowed.

multiplicity of the property; the maximum occurrence is the upper multiplicity.

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

5

76 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

xml.typeElement == true

4

<span id="page-76-1"></span>**[TPS\_XMLSPR\_00013] XML Schema production rule: composite property repre-**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>

**type=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>"

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**/>**

The name of the XML element is defined by the xml.name of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly shows up within the declaration of this element.

5

77 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

**</B2> </THE-B> <THE-C> <C>**

**</C> </THE-C>**

<span id="page-76-0"></span>**5.4.9 Create composite property representation (0100)**

**<% if (types.length >** 1) { %>

**<% for all types { %>**

**<xsd:element name=**"<%=roleXmlName%>"

**<% } // end for all types %>**

**<% } else { // NOT type.length >**1 %> **<xsd:element name=**"<%=roleXmlName%>"

**</...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == false &&

**<xsd:complexType>**

"**/>**

**</xsd:choice> </xsd:complexType>**

**Description:** An XML element is created that represents the property:

**</xsd:element>**

**<% } %>**

xml.typeElement == false

c*()*

**sentation (0100)** d

**Target pattern:**

**Applies to:** Property

4

4

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-C" **type=**"AR:C" **minOccurs=**"0"

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

<span id="page-77-1"></span>**[TPS\_XMLSPR\_00014] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=typeXmlNamePlural%>"

**maxOccurs=**"1"**>**

else {%>0<%}%>"

5

78 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

5

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-77-0"></span>**5.4.10 Create composite property representation (0011)**

unbounded"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**maxOccurs=**"1"**/>**

**</xsd:element>**

**<THE-B>**

**</THE-B> <THE-B>**

**</THE-B> <THE-C>**

**</THE-C>**

**</...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == false && xml.typeWrapperElement == true &&

**<% for all types { %>**

**<xsd:complexType>**

xml.typeElement == true

**UML example:** See above

**XML schema**

**XML instance**

c*()*

**sentation (0011)** d

**Target pattern:**

**Applies to:** Property

**example: <...>**

4

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

wrapper are allowed.

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**</xsd:element>**

**</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> <CS> <C>**

**<B1S> <B1>**

**<% } // end for all types %>**

**example: <xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**</xsd:element>**

**UML example:** See above

**XML schema**

**XML instance**

**example: <...>**

4 **<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• For each type and subtype of the property a type wrapper XML element is created. The name of the XML element is defined by the xml.namePlural of the type of the property. • Nested in these type wrappers only elements representing the same types as the type

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

5

79 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

5

4

<span id="page-79-1"></span>**[TPS\_XMLSPR\_00015] XML Schema production rule: composite property repre-**

**</C> </CS> </...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<% for all types { %>**

**Description:** An XML element is created that represents the property:

xml.typeElement == true

**</xsd:choice>**

**</xsd:choice>**

**</xsd:choice>**

**<B1>**

**</B1> <B2>**

**</B2>**

element.

**UML example:** See above

**example: <...>**

<span id="page-79-0"></span>**5.4.11 Create composite property representation (0001)**

<%=upperMultiplicity%>"**>**

**<% } // end for all types %>**

**example: <xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

5

80 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

c*()*

**sentation (0001)** d

**Target pattern:**

**XML schema**

**XML instance**

**Applies to:** Property

4

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"

The name of the XML element is defined by the xml.name of the type of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly shows up within the declaration of this

5

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

4

<span id="page-80-1"></span>**[TPS\_XMLSPR\_00016] XML Schema production rule: composite property repre-**

**Description:** No XML element is defined for the property. The content model of the type and all subtypes of the

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

property is inserted directly in the xsd:group that represents the class that owns the property.

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-80-0"></span>**5.4.12 Create composite property representation (0000)**

<%=upperMultiplicity%>"**>**

**example: <xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

81 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<% } // end for all types %>**

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<xsd:group ref=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1> <ATT-B2>**someValueB2**</ATT-B2> <ATT-C>**someValueC**</ATT-C>**

**<C>**

**</C> </...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<% for all types { %>**

xml.typeElement == false

**</xsd:choice>**

**</xsd:choice>**

**</xsd:choice>**

**</...>**

c*()*

**sentation (0000)** d

**Target pattern:**

**XML schema**

**XML instance**

c*()*

**Applies to:** Property

**UML example:** See above

**example: <...>**

4

<span id="page-81-0"></span>**5.5 Create reference representation**

**[TPS\_XMLSPR\_00017] Create reference property (1)**

used to illustrate the following two mapping rules.

is created for the reference.

[Figure](#page-81-1) [5.15](#page-81-1) shows an overview on mapping rules for references (properties with aggregation=none). References are always mapped to XML-elements. If the tagged value xml.propertyWrapperElement=true is applied to the property, then a wrapper element

**:Property**

<span id="page-81-1"></span>ActivityFinal

**Figure 5.15: Property representation (aggregation = none)**

[Figure](#page-82-1) [5.16](#page-82-1) shows an example meta-model that uses a reference. This example is

82 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**[TPS\_XMLSPR\_00018] Create reference property (0)**

propertyWrapper?

[NOT propertyWrappereElement] [propertyWrapperElement]

*Identifiable*

{abstract}

**:B1**

**:B2**

attB2 = someValueB2 shortName = instance2

attB1 = someValueB1 shortName = instance1

*B*

**B1**

+theB

0..\*

<span id="page-82-1"></span>+ attB1: String

**Figure 5.16: Example meta-model using a reference**

[Figure](#page-82-2) [5.17](#page-82-2) shows an example instance of a reference. This example is used to illus-

<span id="page-82-2"></span>**Figure 5.17: Example instance of reference**

**[TPS\_XMLSPR\_00017] XML Schema production rule: reference property repre-**

83 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

+theB

+theB

**D**

trate the following two mapping rules.

**:D**

<span id="page-82-0"></span>**5.5.1 Create reference property representation (1)**

**sentation with role wrapper element** d

AUTOSAR FO R21-11

**B2**

+ attB2: String

**<xsd:element name=**"<%=roleXmlNamePlural%>" **minOccurs=**"<%=

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**<xsd:extension base=**"AR:REF"**>**

**<xsd:attribute name=**"DEST" **type=**"<%=

SUBTYPE-ENUM" **use=**"required"**/>**

• An XML element that wraps several XML elements of the same XML name. The name of the wrapper is defined by the xml.namePlural of the property. Please note the default xml.namePlural is defined by the default singular XML name appended by "-REFS",

• An XML element that represents the reference itself. The name of this element is defined by the xml.name of the property. Please note the default xml.name is defined by the default

**<xsd:attribute name=**"DEST" **type=**"B--SUBTYPES-

singular XML name appended by by "-REF", "-TREF" (see section [4.2.3\)](#page-36-1).

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:extension base=**"AR:REF"**>**

ENUM" **use=**"required"**/>**

**<xsd:element name=**"THE-B-REF"**>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

5

84 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

typeXmlNsPrefix%>:<%=typeXmlName%>--

lowerMultiplicity%>" **maxOccurs=**"1"**>**

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**Description** The following XML elements represent a property (if aggregation=none):

"-TREFS" (see section [4.2.3\)](#page-36-1).

**</xsd:element>**

**example <xsd:element name=**"THE-B-REFS" **> <xsd:complexType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**Applies to** Property

**UML example** See above

**XML schema**

**Target pattern**

**Precondition** xml.roleWrapperElement=true

**<xsd:complexType>**

4

**<THE-B-REF DEST=**"B-1"**>**instance1**</THE-B-REF> <THE-B-REF DEST=**"B-2"**>**instance2**</THE-B-REF>**

**[TPS\_XMLSPR\_00018] XML Schema production rule: reference property repre-**

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=

**type=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>--SUBTYPES

**<xsd:element name=**"<%=roleXmlName%>"

**<xsd:extension base=**"AR:REF"**> <xsd:attribute name=**"DEST"

-ENUM" **use=**"required"**/>**

**Description** An XML element represents the reference. The name of this element is defined by the xml.name of

the property. Please note the default xml.name is defined by the default singular XML name

**type=**"B--SUBTYPES-ENUM" **use=**"required"**/>**

5

85 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

upperMultiplicity%>"**>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

appended by "-REF", "-TREF" (see section [4.2.3\)](#page-36-1).

**example <xsd:element name=**"THE-B-REF" **type=**"AR:REF"

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:extension base=**"AR:REF"**> <xsd:attribute name=**"DEST"

**<xsd:complexType>**

**</xsd:complexType>**

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**XML instance**

c*()*

**example <...>**

**Applies to** Property

**UML example** See above

**XML schema**

**Target pattern**

**<THE-B-REFS>**

**</THE-B-REFS>**

<span id="page-84-0"></span>**5.5.2 Create reference property representation (0)**

**</...>**

**sentation without role wrapper element** d

**Precondition** xml.roleWrapperElement=false

4

Remark: If the transformations specified in [TPS\_GST\_00351] are applied, this pattern

**[TPS\_XMLSPR\_00027] XML Schema production rule: reference to attributes in**

**<xsd:attribute ref=**"<%=nsPrefix%>:<%=xmlName%>"**/>**

**<xsd:attribute ref=**"xml:space" **use=**"required"**>**

name of the reference is defined by the xml.name of the property concatenated after the namespace

**<xsd:documentation>**This attrbute is used to signal an

that in that element, white space should be preserved

It is defined according to xml:space as declared by

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

86 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**Description** An XML attribute that references attributes from foreign namespaces, e.g. the XML namespace. The

prefix. Currently, only the XML namespace (nsPrefix=xml) is allowed.

**example <xsd:attributeGroup name=**"WHITESPACE-CONTROLLED"**>**

by applications.

**<xsd:annotation>**

W3C.

**</xsd:annotation> </xsd:attribute> </xsd:attributeGroup>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**</ADMIN-DATA>**

intention

**</xsd:documentation>**

<span id="page-85-0"></span>**5.5.3 Create a reference to attributes in foreign namespaces**

**<THE-B-REF DEST=**"B-1"**>**instance1**</THE-B-REF> <THE-B-REF DEST=**"B-2"**>**instance2**</THE-B-REF>**

**XML instance**

will not occur.

**Target pattern**

**XML schema**

**XML instance**

c*()*

**example <ADMIN-DATA>**

c*()*

**example <...>**

**foreign namespaces** d

**Applies to** Property

**UML example** [Figure](#page-86-0) [5.18](#page-86-0)

**Precondition** xml.attributeRef=true

**</...>**

**WhitespaceControlled**

<span id="page-86-0"></span>**Figure 5.18: UML example - Create a reference to attributes in foreign namespaces**

87 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

+ xmlSpace: XmlSpaceEnum

<span id="page-87-0"></span>**6 AUTOSAR XML schema compliance**

Schema are not valid in a conforming XML Schema.

in a conforming XML Schema

AUTOSAR XML Schemas must be equivalent to those generated by the AUTOSAR XML Schema production rules specified in this document. Equivalence means that:

• XML documents that are valid under the AUTOSAR XML Schema would be valid

• and that those XML documents that are not valid under the AUTOSAR XML

88 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-88-0"></span>**.1 Specification Item Mapping: Document migration from TR to**

In the course of the migration of this document from a Technical Report (TR) to a Template Specification (TPS) the specification item IDs were changed from TR\_APRXML\_XXXXX to TPS\_XMLSPR\_XXXXX. The exact mapping of specification

5

89 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

**TPS**

<span id="page-88-1"></span>**A Specification Item History**

**Previous ID Effective ID**

TR\_APRXML\_00000 TPS\_XMLSPR\_00000 TR\_APRXML\_00001 TPS\_XMLSPR\_00001 TR\_APRXML\_00002 TPS\_XMLSPR\_00002 TR\_APRXML\_00003 TPS\_XMLSPR\_00003 TR\_APRXML\_00005 TPS\_XMLSPR\_00005 TR\_APRXML\_00006 TPS\_XMLSPR\_00006 TR\_APRXML\_00007 TPS\_XMLSPR\_00007 TR\_APRXML\_00008 TPS\_XMLSPR\_00008 TR\_APRXML\_00009 TPS\_XMLSPR\_00009 TR\_APRXML\_00010 TPS\_XMLSPR\_00010 TR\_APRXML\_00011 TPS\_XMLSPR\_00011 TR\_APRXML\_00012 TPS\_XMLSPR\_00012 TR\_APRXML\_00013 TPS\_XMLSPR\_00013 TR\_APRXML\_00014 TPS\_XMLSPR\_00014 TR\_APRXML\_00015 TPS\_XMLSPR\_00015 TR\_APRXML\_00016 TPS\_XMLSPR\_00016 TR\_APRXML\_00017 TPS\_XMLSPR\_00017 TR\_APRXML\_00018 TPS\_XMLSPR\_00018 TR\_APRXML\_00019 TPS\_XMLSPR\_00019 TR\_APRXML\_00022 TPS\_XMLSPR\_00022 TR\_APRXML\_00023 TPS\_XMLSPR\_00023 TR\_APRXML\_00024 TPS\_XMLSPR\_00024 TR\_APRXML\_00025 TPS\_XMLSPR\_00025 TR\_APRXML\_00026 TPS\_XMLSPR\_00026 TR\_APRXML\_00027 TPS\_XMLSPR\_00027 TR\_APRXML\_00028 TPS\_XMLSPR\_00028 TR\_APRXML\_00029 TPS\_XMLSPR\_00029 TR\_APRXML\_00030 TPS\_XMLSPR\_00030 TR\_APRXML\_00031 TPS\_XMLSPR\_00031 TR\_APRXML\_00032 TPS\_XMLSPR\_00032

item IDs is shown in table below.

4

<span id="page-89-0"></span>**A.1 Specification Item History of this Document according to AU-**

XML Schema production rule: custom simple type

**Table A.1: Changed Traceables in R21-11**

90 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

XML Configuration of instance references

Optional XML elements

**Previous ID Effective ID**

**TOSAR R21-11**

none

<span id="page-89-1"></span>**A.1.1 Added Traceables in R21-11**

<span id="page-89-2"></span>**A.1.2 Changed Traceables in R21-11**

**Number Heading**

[\[TPS\\_XMLSPR\\_-](#page-54-2)

[\[TPS\\_XMLSPR\\_-](#page-22-3)

[\[TPS\\_XMLSPR\\_-](#page-37-2)

[00026\]](#page-54-2)

[00028\]](#page-22-3)

[00044\]](#page-37-2)

TR\_APRXML\_00033 TPS\_XMLSPR\_00033 TR\_APRXML\_00034 TPS\_XMLSPR\_00034 TR\_APRXML\_00035 TPS\_XMLSPR\_00035 TR\_APRXML\_00036 TPS\_XMLSPR\_00036 TR\_APRXML\_00037 TPS\_XMLSPR\_00037 TR\_APRXML\_00038 TPS\_XMLSPR\_00038 TR\_APRXML\_00039 TPS\_XMLSPR\_00039 TR\_APRXML\_00040 TPS\_XMLSPR\_00040 TR\_APRXML\_00041 TPS\_XMLSPR\_00041 TR\_APRXML\_00042 TPS\_XMLSPR\_00042 TR\_APRXML\_00043 TPS\_XMLSPR\_00043 TR\_APRXML\_00044 TPS\_XMLSPR\_00044 TR\_APRXML\_00045 TPS\_XMLSPR\_00045 TR\_APRXML\_00046 TPS\_XMLSPR\_00046 TR\_APRXML\_00047 TPS\_XMLSPR\_00047 TR\_APRXML\_00054 TPS\_XMLSPR\_00054

91 of 91 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-90-0"></span>**A.1.3 Deleted Traceables in R21-11**

none