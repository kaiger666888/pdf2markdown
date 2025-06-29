**Document Title** AUTOSAR XML Schema

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 122

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

Production Rules

**Document Change History**

• Editorial changes

• Editorial changes

editorial changes

editorial changes

see section [3.1.2.3](#page-29-0)

editorial changes

• Editorial changes

• Editorial changes

published

5

1 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

• clarified usage of the term "properties"

• clarified when to produce xsd:groups

• minor corrections / clarifications /

• minor corrections / clarifications /

• minor corrections / clarifications /

• allow additional property configuration,

• Changed Document Status from Final to

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Removed chapter "6 XML description

conformance from chapter 7

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Formal adaptations concerning

• Minor corrections concerning XML

• Added tabular overview of default configuration of schema generator

• Removed references to "Template UML

• Harmonized naming proposal for arxml

• Updated XML Persistence mechanism regarding primitive types with attributes

• Added description of tag default configuration for association without

stereotype (chapter [3.2.3.1\)](#page-36-0)

• Enhanced description of tag 'xml.xsd.customType'

([\[TPS\\_XMLSPR\\_00056\]](#page-35-0))

• Changed chapter [3.2.4.1](#page-40-0)

Profile and Modeling Guide"

• Formal adaptations concerning

files with AUTOSAR\_TR\_ InteroperabilityOfAutosarTools

• Removed section about XML description

• Renamed Document

production rules"

traceability

namespace

traceability

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Modeling and handling of primitive types

• Inheritance information is visible in schema now for all superclasses, also

• Variant Handling is handled in Generic

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• Only absolute paths allowed

• Destination type of references

• Version info in namespace

• Legal disclaimer revised

• Naming of instanceRef

• Updated instanceRef references

• "Advice for users" revised

for empty abstract classes

has been revised

Structure Template

• Legal disclaimer revised

• Legal disclaimer revised

4

Administration

Administration

Administration

Administration

Administration

Administration • Initial Release

3 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 XML Schema design principles](#page-10-0) 11

[3 Configuration of XML schema production](#page-22-0) 23

[3.1 Tailoring schema production](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.1.1 Overview](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.1.2 Constraints on tags](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.1.2.1 Constraints on tags applied to properties](#page-28-0) . . . . . . . . 29 [3.1.2.2 Constraints on tags applied to classes](#page-29-1) . . . . . . . . . 30 [3.1.2.3 Constraints on values of xml.\\*Element tagged values](#page-29-0) . 30

[3.2 Default configuration of XML schema production](#page-31-0) . . . . . . . . . . . . . 32 [3.2.1 Configuration of multiplicities](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [3.2.2 Mapping configuration for properties](#page-32-1) . . . . . . . . . . . . . . . 33 [3.2.3 Mapping configuration for references](#page-36-1) . . . . . . . . . . . . . . 37 [3.2.3.1 References without stereotypes](#page-36-0) . . . . . . . . . . . . . 37 [3.2.3.2 Instance references](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [3.2.3.3 References with stereotype](#page-40-1) isOfType . . . . . . 41

[3.2.4 Stereotypes applied to classes](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [3.2.4.1 Stereotype](#page-40-0) atpMixed . . . . . . . . . . . . . . . 41 [3.2.4.2 Stereotype](#page-41-0) atpMixedString . . . . . . . . . . . 42

[4 XML Schema production rules](#page-42-0) 43

5 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[4.1 Create model representation](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.1.1 Create xsd:schema](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [4.2 Create class representation](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [4.2.1 Create xsd:group](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.2.2 Create xsd:attributeGroup](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49

[2.1 Notes on UML2.0 semantics of the AUTOSAR meta-model](#page-10-1) . . . . . . . . 11 [2.1.1 Representation of association \(aggregation = composite\)](#page-10-2) . . . 11 [2.1.2 Representation of attribute \(aggregation = composite\)](#page-11-0) . . . . . 12 [2.1.3 Representation of associations \(aggregation = none\)](#page-12-0) . . . . . 13 [2.1.4 Representation of attributes \(aggregation = none\)](#page-13-0) . . . . . . . 14 [2.2 Notes on use of W3C XML schema](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [2.3 Handling Inheritance](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.4 Generic Approach](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.5 XML element versus attribute](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.6 XML names](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.7 Order of XML-elements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.7.1 Order of xml elements](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [2.7.2 Order of xml elements of derived uml:properties](#page-18-0) . . . . . . . . 19 [2.8 Linking](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.9 Transmitting incomplete Data](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.10 Identification of XML schema version in XML descriptions](#page-21-2) . . . . . . . . 22

**Contents**

[4.2.3 Create xsd:complexType](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [4.2.4 Create xsd:complexType with simple content](#page-50-0) . . . . . . . . . . 51 [4.2.5 Create global xsd:element](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [4.2.6 Create enumeration of subtypes](#page-52-0) . . . . . . . . . . . . . . . . . 53 [4.2.7 Create reference to XML predefined data type](#page-52-1) . . . . . . . . . 53 [4.2.8 Create a custom simple type](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [4.2.9 Create xsd:simpleType for enumeration](#page-55-0) . . . . . . . . . . . . . 56 [4.3 Create composite property representation \(mapping to XML attributes\)](#page-56-0) . 57 [4.3.1 Create xsd:attribute](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.4 Create composite property representation \(mapping to XML elements\)](#page-57-0) . 58 [4.4.1 Create composite property representation \(1111\)](#page-59-0) . . . . . . . 60 [4.4.2 Create composite property representation \(1101\)](#page-62-0) . . . . . . . 63 [4.4.3 Create composite property representation \(1100\)](#page-64-0) . . . . . . . 65 [4.4.4 Create composite property representation \(1011\)](#page-67-0) . . . . . . . 68 [4.4.5 Create composite property representation \(1000\)](#page-69-0) . . . . . . . 70 [4.4.6 Create composite property representation \(1001\)](#page-70-0) . . . . . . . 71 [4.4.7 Create composite property representation \(0111\)](#page-72-0) . . . . . . . 73 [4.4.8 Create composite property representation \(0101\)](#page-74-0) . . . . . . . 75 [4.4.9 Create composite property representation \(0100\)](#page-76-0) . . . . . . . 77 [4.4.10 Create composite property representation \(0011\)](#page-77-0) . . . . . . . 78 [4.4.11 Create composite property representation \(0001\)](#page-79-0) . . . . . . . 80 [4.4.12 Create composite property representation \(0000\)](#page-80-0) . . . . . . . 81 [4.5 Create reference representation](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [4.5.1 Create reference property representation \(1\)](#page-83-0) . . . . . . . . . . 84 [4.5.2 Create reference property representation \(0\)](#page-85-0) . . . . . . . . . . 86 [4.5.3 Create a reference to attributes in foreign namespaces](#page-86-0) . . . . 87

[5 AUTOSAR XML schema compliance](#page-87-0) 88

[A Change history of AUTOSAR traceable items](#page-88-0) 89

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-89-0)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-90-0)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-90-4)

6 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[A.1 Specification Item Mapping: Document migration from TR to TPS](#page-88-1) . . . . 89

[lease R24-11](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [A.2.1 Added Specification Items in R24-11](#page-89-1) . . . . . . . . . . . . . . . 90 [A.2.2 Changed Specification Items in R24-11](#page-89-2) . . . . . . . . . . . . . 90 [A.2.3 Deleted Specification Items in R24-11](#page-89-3) . . . . . . . . . . . . . . 90

[lease R23-11](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [A.3.1 Added Specification Items in R23-11](#page-90-1) . . . . . . . . . . . . . . . 91 [A.3.2 Changed Specification Items in R23-11](#page-90-2) . . . . . . . . . . . . . 91 [A.3.3 Deleted Specification Items in R23-11](#page-90-3) . . . . . . . . . . . . . . 91

[lease R22-11](#page-90-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [A.4.1 Added Specification Items in R22-11](#page-90-5) . . . . . . . . . . . . . . . 91 [A.4.2 Changed Specification Items in R22-11](#page-90-6) . . . . . . . . . . . . . 91 [A.4.3 Deleted Specification Items in R22-11](#page-91-0) . . . . . . . . . . . . . . 92

[A.5 Traceable item history of this document according to AUTOSAR Re-](#page-91-1)

7 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[lease R21-11](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [A.5.1 Added Specification Items in R21-11](#page-91-2) . . . . . . . . . . . . . . . 92 [A.5.2 Changed Specification Items in R21-11](#page-91-3) . . . . . . . . . . . . . 92 [A.5.3 Deleted Specification Items in R21-11](#page-91-4) . . . . . . . . . . . . . . 92

**References**

<span id="page-7-1"></span>[2] Meta Model

05-06-06

<span id="page-7-7"></span>[8] MSR-SW

<span id="page-7-8"></span>[9] XHTML

<span id="page-7-0"></span>[1] XML Schema 1.0

cation, ptc/05-07-04

<span id="page-7-6"></span>[7] ARXML Serialization Rules

[msrsw\\\_v2\\\_3\\\_0.sl-eadoc.pdf](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<http://www.w3.org/TR/xhtml11/>

<span id="page-7-9"></span>[10] Generic Structure Template

<http://www.w3.org/TR/xmlschema-1>

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-7-2"></span>[3] XML Metadata Interchange (XMI) Specification version 2.1 <http://www.omg.org/cgi-bin/apps/doc?formal/05-09-01.pdf>

<span id="page-7-3"></span>[4] XML Metadata Interchange (XMI) Specification version 1.2 <http://www.omg.org/cgi-bin/apps/doc?formal/02-01-01.pdf>

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<http://www.omg.org/cgi-bin/apps/doc?ptc/05-06-06.pdf>

AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<http://www.omg.org/cgi-bin/apps/doc?ptc/04-10-15.pdf>

<span id="page-7-4"></span>[5] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

<span id="page-7-5"></span>[6] Unified Modeling Language OCL, Version 2.0, OMG Available Specification, ptc/

[http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw\\\_v230-eadoc-en/](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<span id="page-7-10"></span>[11] Meta-Object Facility MOF, Version 2.0, OMG Available Specification, ptc/04-10-15

8 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

The AUTOSAR meta-model describes all information entities which can be used to describe an AUTOSAR system. XML is chosen as a basis for the exchange of formal descriptions of AUTOSAR systems. This document describes how a W3C XML schema specification [\[1\]](#page-7-0) compliant XML schema can be compiled out of the AUTOSAR meta-model [\[2\]](#page-7-1). Using the production rules a new XML schema can be generated automatically whenever the meta-model is updated. The schema production rules defined in this document exceed the configuration possibilities of comparable approaches like XMI [\[3\]](#page-7-2)[\[4\]](#page-7-3) and enables the generic reproduction of a wide range of existing XML schemas out of well-structured UML models. The numbers in brackets you can find in

[Figure](#page-9-0) [1.1](#page-9-0) describes the XML schema production rules in the overall context. The meta-levels of the AUTOSAR modeling approach are described on the left side of the

• The syntax and semantics of the language **UML2.0** is described on the metameta-level (M3). The **AUTOSAR template profile** [\[2\]](#page-7-1) defines, which parts of

• The **AUTOSAR meta-model** [\[2\]](#page-7-1) is a UML2.0 [\[5\]](#page-7-4) model that defines the language for describing AUTOSAR systems. The AUTOSAR meta-model is a graphical representation of a template. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes and OCL [\[6\]](#page-7-5) (object constraint

• An **AUTOSAR model** is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

• The **W3C XML schema specification** [\[1\]](#page-7-0) defines how a W3C XML schema can

• The **AUTOSAR XML schema** is a W3C XML schema that defines the language for exchanging AUTOSAR models. This XML schema is derived from the AU-TOSAR meta-model by means of the rules defined in this document. The AU-

• An **AUTOSAR XML description** describes the XML representation of an AU-TOSAR model. The AUTOSAR XML description can consist of several fragments (e.g. files). Each individual fragment must validate successfully against the AU-

This document describes how the AUTOSAR meta-model is mapped to the AUTOSAR

9 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

UML2.0 are allowed to be used in the AUTOSAR meta-model.

language) are used for defining specific semantics and constraints.

The meta-levels of the XML language are described on the right side of [Figure](#page-9-0) [1.1:](#page-9-0)

TOSAR XML schema defines the AUTOSAR data exchange format.

XML schema by means of the **XML schema production rules**.

<span id="page-8-0"></span>**1 Introduction**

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

<span id="page-9-0"></span>**Figure 1.1: Context of XML schema production rules**

• Chapter [1](#page-8-0) (this chapter) describes the model XML schema production rules in the

• Chapter [2](#page-10-0) describes the XML schema design principles. Some notes on the UML2.0 semantics of associations, attributes, references and properties are given first, followed by a discussion on the basic principles including aspects

such as names of XML elements, transmitting incomplete data, linking, etc.

• Chapter [3](#page-22-0) describes how the XML schema production rules can be parameterized by means of tagged values. Additionally a default configuration for mapping the

• Chapter [4](#page-42-0) describes the XML schema production rules in more detail. The rela-

**Note:** This document contains examples for illustration of the XML schema production rules. Some examples are taken out of the AUTOSAR meta-model and simplified for better readability. Therefore these examples might not be in sync with the latest version

10 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

overall context of the AUTOSAR meta-model and the XML language.

AUTOSAR meta-model to the AUTOSAR XML schema is given.

tionship between the rules is illustrated graphically.

XML Schema Production Rules

described in the **ARXML Serialization Rules** [\[7\]](#page-7-6).

M3: AUTOSAR Meta Metamodel **AUTOSAR Template Profile**

**AUTOSAR Templates**

«instanceOf»

**AUTOSAR User Models**

This document is structured as follows:

of the AUTOSAR meta-model.

«instanceOf»

**UML2.0**

e.g.: Class, Property, Association, Tagged Value, <<instanceRef>>

M2: AUTOSAR Metamodel

M1: AUTOSAR Model e.g.: CompositionType "WindshieldWiper"

e.g.: PortPrototype, SwComponentType

AUTOSAR FO R24-11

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

<span id="page-10-0"></span>**2 XML Schema design principles**

of the UML2.0 meta-model (lower part of the diagram).

refer to the UML2.0 superstructure specification [\[5\]](#page-7-4).

or a composition (aggregation = composite).

navigable is owned by the association.

(see also next section).

ciation end is shown in brackets behind the association.

<span id="page-10-2"></span>**2.1.1 Representation of association (aggregation = composite)**

classes and properties.

This chapter first describes some notes on XML schema and on UML2.0 semantics of the AUTOSAR meta-model and then gives a brief description on some basic principles, which include a short description of XML names, order of XML elements and linking.

<span id="page-10-1"></span>**2.1 Notes on UML2.0 semantics of the AUTOSAR meta-model**

In UML2.0 [\[5\]](#page-7-4) attributes and navigable association ends are represented as properties. Since the AUTOSAR Template Profile only supports associations with two association ends, attributes and associations can be considered as equivalent for the XML schema production rules. Therefore the XML schema production rules can concentrate on

The following four sections give more information on the UML2.0 semantics of these concepts. Each chapter contains a diagram which shows the concept in the UML graphical notation (upper half of the diagram) and how it is represented as an instance

Please note that in UML2.0 compositions and references are both described by means of associations. The only difference is the value of the attribute "aggregation" of the association ends. For a more detailed description of the UML2.0 semantics please

In the following sections the value of the attribute "aggregation" of the navigable asso-

In the following sections the term "Property" will always mean a primitive attribute of a class or the target end of an association that is either a reference (aggregation = none)

[Figure](#page-11-1) [2.1](#page-11-1) depicts how a composite association is represented by means of instances of the UML2.0 meta-model. The association end 'theC' is navigable from class A and is represented as a property that is owned by class 'A'. The association end that is not

The information represented by the anonymous association and the not navigable property is not relevant for the XML schema production rules: From the point of view of production rules there is not difference between composite association and an attribute

11 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

«metaclass» **:Class** name = C

+type

+theC 0..\*

> «metaclass» **:Property** aggregation = composite upper = unbounded lower = 0 name = theC

«metaclass» **:Class** name = A

**:Property** aggregation = none upper = 1 lower = 0 name =

'A'.

**:Association** name =

<span id="page-11-1"></span>**Figure 2.1: Representation of association (aggregation = composite)**

[Figure](#page-12-1) [2.2](#page-12-1) depicts how an attribute is represented by means of instances of the UML2.0 meta-model. The attribute 'theC' is represented as a property that is owned by class

12 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

+memberEnd

+ownedAttribute

+ownedEnd

+memberEnd

<span id="page-11-0"></span>**2.1.2 Representation of attribute (aggregation = composite)**

**A B**

«metaclass» **:Property** aggregation = composite upper = unbounded lower = 0 name = theC

«metaclass» **:Class** name = C

+type

+ownedAttribute

<span id="page-12-1"></span>**Figure 2.2: Representation of attribute (aggregation = composite)**

[Figure](#page-13-1) [2.3](#page-13-1) depicts how a reference (association with aggregation = none) is represented by means of instances of the UML2.0 meta-model. The association end 'theB' is navigable from class D and is represented as a property that is owned by class 'D'.

The information represented by the anonymous association and the not navigable property is not relevant for the XML schema production rules. From the point of view of the production rules *there is no difference between a reference and an attribute with aggregation=none* (see also next section). However, the AUTOSAR meta-model allows stereotypes for references. The special semantics are handled separately as

13 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-12-0"></span>**2.1.3 Representation of associations (aggregation = none)**

**A C**

+ theC: C\* [0..\*]

«metaclass» **:Class** name = A

described in [Section](#page-36-1) [3.2.3.](#page-36-1)

«metaclass» **:Class** name = B

+type

+theB 0..\*

> «metaclass» **:Property** name = theB lower = 0 upper = unbounded aggregation = none

**D B**

«metaclass» **:Association** name =

**Figure 2.3: Representation of association (aggregation = none)**

[Figure](#page-14-1) [2.4](#page-14-1) depicts how an attribute with aggregation = none is represented by means of instances of the UML2.0 meta-model. The attribute 'theB' is represented as a property

• A property with 'aggregation = none' is represented by a "\*" in the UML2.0 graph-

• According to the AUTOSAR Template Profile only attributes with aggregation=composite are allowed. However, the XML schema production rules cover those attributes since they do not add complexity: For the XML schema production rules attributes with aggregation=none (described in this section) are equiv-

alent to associations with aggregation=none (described in [Section](#page-12-0) [2.1.3\)](#page-12-0).

14 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

+ownedAttribute

+memberEnd

+memberEnd

<span id="page-13-1"></span>+ownedEnd

<span id="page-13-0"></span>**2.1.4 Representation of attributes (aggregation = none)**

ical representation (attribute: theB: B\*[0..\*]).

«metaclass» **:Class** name = D

«metaclass» **:Property** aggregation = none lower = 0 upper = 1 name =

that is owned by class 'D'.

**Notes:**

«metaclass» **:Property** aggregation = none upper = unbounded lower = 0 name = theB

«metaclass» **:Class** name = B

+type

+ownedAttribute

<span id="page-14-1"></span>**Figure 2.4: Representation of attribute (aggregation = none)**

A W3C XML schema provides means by which a validating XML parser can validate

• whether additional XML attributes or XML elements that are not allowed are used,

Although some checking can be done, it is impossible to rely solely on XML validation to verify that the represented model satisfies all of a model's semantic constraints.

**[TPS\_XMLSPR\_00054] W3C XML Schema Version 1.0** dThe AUTOSAR XML

The production rules described in this document make sure that for each class, attribute and association represented in the AUTOSAR meta-model a representation in the AUTOSAR XML schema exists. Additionally, they make sure that the mapping between the AUTOSAR meta-model and the AUTOSAR schema is unambiguous.

15 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**D B**

+ theB: B\* [0..\*]

«metaclass» **:Class** name = D

<span id="page-14-0"></span>**2.2 Notes on use of W3C XML schema**

XML validation can determine e.g.

the syntax and some of the semantics of an XML description.

• or whether some values fit to a given regular expression.

Schema conforms to the W3C XML Schema Version 1.0 (see [\[1\]](#page-7-0)).c

• whether required XML elements are available,

• An instance of the AUTOSAR meta-model maps unambiguously to an AUTOSAR

• An AUTOSAR XML description that is valid with respect to the AUTOSAR XML schema maps unambiguously to an instance of the AUTOSAR metamodel.

E.g.: The XML element ATOMIC-SOFTWARE-COMPONENT-TYPE always represents

**[TPS\_XMLSPR\_00029] Inheritance in the AUTOSAR XML Schema** dInheritance in the AUTOSAR meta-model is mapped to XML schema by the following mechanisms:

• For each class in the AUTOSAR meta-model groups are created which contain the XML-elements and XML-attributes that represent the properties that are directly defined by the class. Classes without properties with xml.attribute=false

• Additionally an xsd:complexType representing the full content of the concrete class is created. The structure of this xsd:complexType is defined by referencing the group that defines the properties of the class itself and the xsd:groups that define the properties of the super-classes. The group representing the most general class (root of inheritance tree) is referenced first. The group representing the

This concept allows for using polymorphism on XML level: The most general properties can always be found at the beginning of an XML-element. The more specific properties

Additionally properties that are directly defined by a class are grouped together. (See

The AUTOSAR XML schema production rules exceed the configuration possibilities of comparable approaches like XMI. This enables the generic reproduction of a wide

16 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[Section](#page-17-0) [2.7](#page-17-0) for more details on the order of XML-elements and groups).

range of existing XML formats such as MSR-SW [\[8\]](#page-7-7) and XHTML [\[9\]](#page-7-8).

content that is described by the class AtomicSoftwareComponentType.

In other words:

XML description and

<span id="page-15-0"></span>**2.3 Handling Inheritance**

will result in empty groups.

class itself is referenced last.

are appended at the end of a description.

<span id="page-15-1"></span>**2.4 Generic Approach**

c

This also holds for incomplete XML descriptions.

<span id="page-16-0"></span>**2.5 XML element versus attribute**

names which separate parts of the names.

an uppercase letter or digit is found.

[Test, E, C, U, Class, 1, 2, A, D, C] -> [Test, E, C, U, Class, 1, 2, A, DC] -> [Test, E, C, U, Class, 1, 2, ADC] -> [Test, E, C, U, Class, 12, ADC] -> [Test, E, CU, Class, 12, ADC] -> [Test, ECU, Class, 12, ADC]

4. Convert all tokens to uppercase:

E.g.: [TEST, ECU, CLASS, 12, ADC]

5. Concatenate the tokens using a hyphen: E.g.: TEST-ECU-CLASS-12-ADC

uppercase letters and join adjacent digits.

exist, raise an error.

tagged value).

**XML-name**.

E.g.:

c

names:

<span id="page-16-1"></span>**2.6 XML names**

In accordance to the MSR-TR-CAP the production rules map all content related information to XML elements. This default rule can be overwritten by assigning the tagged value 'xml.attribute=true' to the respective property. If 'xml.attribute=true' then the property is translated to an XML-attribute. (See [3.1.2.1](#page-28-0) for more details on this

<span id="page-16-2"></span>**[TPS\_XMLSPR\_00030] XML Names** dAll XML-elements, XML-attributes, XML-groups and XML-types used in the AUTOSAR XML schema are written in upper-case letters. In order to increase the readability of the XML names, hyphens are inserted in the XML

This document refers to a name that is translated as described in this section as a

Formally, the following algorithm describes the translation of the UML names to XML

1. Remove all non-alphanumeric characters from the UML name. If such characters

2. Split up the UML name from left to right into tokens. A new token starts whenever

3. Iterate through the list, beginning from the last element and join adjacent single

17 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

Non-alphanumeric characters SHALL not be used in UML names.

TestECUClass12ADC -> [Test, E, C, U, Class, 1, 2, A, D, C]

If the default mapping is not suitable, the XML name can be explicitly defined by specifying the tagged value 'xml.name' for the corresponding UML model element. In this case, the value of xml.name SHALL NOT be empty, only alphanumeric characters and hyphens SHALL be used as the value of xml.name, and the first and the last character

<span id="page-17-4"></span>**[TPS\_XMLSPR\_00031] XML Name Plurals** dA plural XML-name is created by ap-

If this rule is not suitable, then the plural XML-name can be explicitly defined by specifying the tagged value 'xml.namePlural' for the corresponding UML model element.

The following table shows some examples of translations from meta-model names to

**Table 2.1: Examples for mapping of AUTOSAR meta-model names to XML names**

In order to decrease the complexity and to improve the performance of tools that read AUTOSAR XML descriptions a predictable order of XML-elements is defined. Additionally the order of XML-elements improves the human readability of XML descriptions.

<span id="page-17-3"></span>**[TPS\_XMLSPR\_00032] Order of XML elements** dProperties owned by classes in the AUTOSAR meta-model are mapped to XML-elements. By default, the AUTOSAR XML schema defines a certain sequence on XML elements which follows an alphabetical

18 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

SystemConstraintTemplate SYSTEM-CONSTRAINT-TEMPLATE

ECUResourceTemplate ECU-RESOURCE-TEMPLATE HardwarePowerMode HARDWARE-POWER-MODE

TestECUClass12ADC TEST-ECU-CLASS-12-ADC

**Examples: XML names of elements, types, groups and attributes**

**Name in AUTOSAR meta-model XML name**

Min MIN

Uuid UUID testECU TEST-ECU MlData1 ML-DATA-1

<span id="page-17-2"></span><sup>1</sup>The alphabetical ordering applies to the XML-names.

of the value SHALL be alphanumeric.

names used in the XML schema:

<span id="page-17-0"></span>**2.7 Order of XML-elements**

<span id="page-17-1"></span>**2.7.1 Order of xml elements**

ordering[1](#page-17-2)

.c

pending an "S" to the singular XML-name.c

This default rule can be overwritten by using the tagged value 'xml.sequenceOffset'. The value can be all integers between -999 to 999. The default value of

*offsetA* < *offsetB* ⇒ elementA is listed before elementB

Chapter [2.7.1](#page-17-1) described the order of the XML elements without considering inheritance. In case of inheritance not only the XML elements that are generated out of the properties that are directly defined by a class need to be considered. Additionally the

<span id="page-18-1"></span>**[TPS\_XMLSPR\_00033] Order of XML elements with Inheritance** dThe XML elements that represent XML elements directly owned by a class are grouped together and ordered as described in [\[TPS\\_XMLSPR\\_00032\]](#page-17-3). The groups of XML elements

getClassesWithSupertypeIdentifiable(directBaseClasses);

getClassesWithoutSupertypeIdentifiable(directBaseClasses);

If *offsetA* is the offset of elementA and *offsetB* is the offset of elementB then:

Elements with the same offset are ordered alphabetically.

<span id="page-18-0"></span>**2.7.2 Order of xml elements of derived uml:properties**

XML-elements defined by the super-classes are relevant.

are ordered as described by the pseudo code below:

Hashtable sequenceIndexTable = new Hashtable();

List classesWithSupertypeIdentifiable =

List classesWithoutSupertypeIdentifiable =

void setSequenceIndex(Class class) {

If ( !directBaseClasses.isEmpty() ) {

// sort each group as defined above sort(classesWithSupertypeIdentifiable); sort(classesWithoutSupertypeIdentifiable);

// if class has baseclasses

// method setSequenceIndex is invoked recursively

List directBaseClasses = getDirectBaseClasses(class);

// split up set of baseclasses into two groups

// for all classes with supertype identifiable do

// for all classes without supertype identifiable do

for (int i=0; i<classesWithSupertypeIdentifiable ; i++) { setSequenceIndex(classesWithSupertypeIdentifiable[i]);

for (int i=0; i<classesWithoutSupertypeIdentifiable ; i++) { setSequenceIndex(classesWithoutSupertypeIdentifiable[i]);

19 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

xml.sequenceOffset is 0.

// global variables int index = 1;

}

}

} // end if

// if sequence index is not already set, assign a new one.

// the sequence is already set. This can result from diamond //

[Figure](#page-19-0) [2.5](#page-19-0) shows an example of the ordering of XML elements within the XML schema. The numbers next to class Identifiable indicate the sequenceOffset of directly owned properties. The comments indicate the sequence of the groups of XML ele-

> *PropertyContainer* {abstract}

2

+properties 0..\*

If (sequenceIndexTable.contains(class)) {

// the sequence index is not yet set sequenceIndexTable.put(class, index);

> «atpIdentifiable» *Identifiable*

> > «atpIdentifiable» *ARElement* {abstract}

*ComponentType* {abstract}

**AtomicSoftwareComponentType**

nentType and AtomicSoftwareComponentType are mapped.

+ shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String [0..1] + checksum: String [0..1] + timestamp: DateTime [0..1]

{abstract}

1

4

5

+component

<span id="page-19-0"></span>6

**Figure 2.5: Order of XML elements**

First the attributes from Identifiable are mapped to the XML schema. After that the properties from PropertyContainer, PropertyEvaluator, ARElement, Compo-

20 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

inheritance

return; } else {

index++;

*PropertyEvaluator* {abstract}

 sequenceOffset ‐120 ‐100 0 0 0 0

} }

ments.

3

c

AUTOSAR FO R24-11

**PropertyPrototype**

+ defaultValue: String [0..1] + type: Enumeration{Int, Float, Boolean}

*PortPrototype* {abstract}

+ports 0..\*

An xsd:group is created for all classes. The XML elements in each xsd:group are ordered as defined in section [2.7.1](#page-17-1) (in this example all properties are mapped to XML

**<xsd:element name=**"SHORT-NAME" **type=**"AR:IDENTIFIER"**/>**

**<xsd:element name=**"LONG-NAME" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"CATEGORY" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"CHECKSUM" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"TIMESTAMP" **type=**"xsd:string" **minOccurs=**"0"**/> <xsd:element name=**"UUID" **type=**"xsd:string" **minOccurs=**"0"**/>**

SHORT-NAME is listed first because it has the smallest sequenceOffset (-120). It is followed by LONG-NAME (sequenceOffset=-100). All other properties have

**<xsd:element name=**"PROPERTIES" **minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"PORTS" **minOccurs=**"0" **maxOccurs=**"unbounded" **>**

According to the rules for order of elements in case of inheritance these xsd:groups

**<xsd:complexType name=**"ATOMIC-SOFTWARE-COMPONENT-TYPE" **abstract=**"false"

21 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

**</xsd:sequence> </xsd:complexType>**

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

**<xsd:group ref=**"AR:ATOMIC-SOFTWARE-COMPONENT-TYPE"**/>**

are composed together in the following order:

**<xsd:group name=**"PROPERTY-CONTAINER"**>**

**</xsd:group>**

**<xsd:group name=**"IDENTIFIABLE"**>**

**[TPS\_XMLSPR\_00034] XML Representation of meta-class references** dReferences between meta-classes are represented by XML-elements suffixed

For more details about the representation of associations in XML descriptions, please

<span id="page-21-3"></span>**[TPS\_XMLSPR\_00028] Optional XML elements** dIn order to allow the exchange of

This default rule can be overwritten by marking a meta-model element with the tagged value 'xml.enforceMinimumMultiplicity=true'. In this case the lower value of the multiplicity will be used as minimum occurrence of an XML element in the AUTOSAR XML

<span id="page-21-2"></span>**2.10 Identification of XML schema version in XML descriptions**

namespace is defined by http://autosar.org/schema/r<major>.<minor>.c

lished with AUTOSAR release 4.0 is http://autosar.org/schema/r4.0.

**[TPS\_XMLSPR\_00035] XML schema version** dThe version of the AUTOSAR release is encoded into the namespace of the AUTOSAR XML schema. The format of the

This allows for parallel use of different versions of AUTOSAR XML schema and AU-TOSAR XML descriptions. E.g. the namespace of the AUTOSAR XML schema pub-

22 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

incomplete AUTOSAR descriptions, by default all XML elements are optional.c

<span id="page-21-0"></span>**2.8 Linking**

schema.

with <...-REF> or <...-TREF>.c

refer to Generic Structure Template [\[10\]](#page-7-9).

<span id="page-21-1"></span>**2.9 Transmitting incomplete Data**

<span id="page-22-0"></span>**3 Configuration of XML schema production**

• **Step1: Configuration of XML schema production.**

model[1](#page-22-3)

<span id="page-22-2"></span>**3.1.1 Overview**

**Tag Name Value**

extension-Point

chapter [3.2.](#page-31-0)

• **Step 2: Schema production.**

details on the schema production rules.

<span id="page-22-4"></span>**[TPS\_XMLSPR\_00036] Tailoring XML schema production** d

**Default Value**

<span id="page-22-1"></span>**3.1 Tailoring schema production**

**Type**

xml.attribute Boolean False Property:

operate on the AUTOSAR meta-model. Instead it is translated in two steps:

In order to reduce the complexity of the mapping rules and to increase the transparency of the mapping between meta-model classes with their attributes and associations on the one side, and XML-elements on the other side, the mapping rules do not directly

In a first step the AUTOSAR meta-model is translated to a simplified intermediate

to classes, properties, enumerations, primitive data types and tagged values. If not otherwise mentioned missing tagged values are set to their default value as described in section [3.1.1f](#page-22-2)f. Some more complex mappings are described in

The schema production rules use the intermediate model as input. The rules are parameterized by the tagged values defined in Step 1. See chapter [4](#page-42-0) for more

> **Applicable to**

Attributes only

5

23 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-22-3"></span><sup>1</sup>The intermediate model only uses concepts which are available in EMOF [\[11\]](#page-7-10).

Boolean False Class If set to true, then the class is

**Description**

descriptions.

elements.

mapped as it would have subclasses.

If true, serializes the property as an

This allows for later adding subclasses without loosing compatibility to older XML

XML attribute. By default all properties are mapped to XML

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

24 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

[\[TPS\\_XMLSPR\\_00030\]](#page-16-2).

[\[TPS\\_XMLSPR\\_00031\]](#page-17-4).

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

25 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

26 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

AUTOSAR meta-model, then the default rules as described in

XML-element. The type wrapper wraps several occurrences of the same type. If not explicitly defined in the AUTOSAR, then the default rules

be written between all

inherited or not.

Property If set to true, the xml.name of the

Property If set to true, the xml.namePlural of the type shows up as an

as described in

not explicitly defined in the

properties. The range of

**Description**

4

**Applicable to**

Generalization

xml.text Boolean False Class If true, text is allowed between the

5

27 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**Tag Name Value**

xml.se-

xml.

xml.

typeWrapperElement

typeElement

Boolean See

Boolean false,

column "Description"

see also column "Description"

quenceOffset

**Type**

**Default Value**

Integer 0 Property,

This tag is applicable to a

«primitive». It specifies the name of the xsd:simpleType which represents

Length restriction for defining a custom primitive type based on a string type. xml.xsd.type must be

Regular expression, used as restriction for defining a custom primitive type based on a string type.

xml.xsd.type must be string.

Flag, whether whitespace in the value of the primitive type needs to be preserved. Valid values are

{preserve, default}.

This tag identifies the xsd:simpleType which represents the primitive data type in the meta-model. The value refers to a W3C XML schema data type. The value of the tagged value shall not contain the namespace of the W3C schema. E.g.: Instead of 'xsd:string' please use 'string'.

**Description**

the primitive type.

string.

4

stereotype «primitive»

stereotype «primitive»

stereotype «primitive»

stereotype «primitive»

stereotype «primitive»

Some tags are not allowed to be used in combination with other tags. These constraints

28 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

Tagged values that can be used for tailoring the mapping rules

**Applicable to**

**Tag Name Value**

xml.xsd. customType

xml.xsd. maxLength

xml.xsd. pattern

xml.xsd. whitespace

<span id="page-27-0"></span>**3.1.2 Constraints on tags**

are listed in the next two subchapters.

c

**Type**

**Default Value**

String Empty Class with

Integer Empty Class with

String Empty Class with

String Empty Class with

xml.xsd.type String Empty Class with

<span id="page-28-0"></span>**3.1.2.1 Constraints on tags applied to properties**

xml.name

xml.namePlural

xml.roleElement / o

perElement / <sup>o</sup> xml.typeElement / o

perElement / <sup>o</sup>

ignored if the tagged value 'xml.attribute' is set to 'true'.

Multiplicity <sup>o</sup> /

Multiplicity /

**Constraints on tags applied to properties**

xml.name /

xml.roleWrap-

xml.typeWrap-

xml.enforceMax-

xml.enforceMin-

xml.

c

type.

xml.namePlural /

<span id="page-28-1"></span>**[TPS\_XMLSPR\_00057] Constraints on tags applied to properties** d

xml.roleElement

xml.roleWrapperElement

xml.attribute o o o o / o o

sequenceOffset <sup>o</sup> /

If the tagged value 'xml.attribute' is set to true, then an XML attribute is created for the respective property. The name of the XML attribute is defined by the tagged value 'xml.name'. If the lower value of the multiplicity of the property is bigger than 0 and 'xml.enforceMinMultiplicity' is set to true, then the 'use' of the XML attribute is set to 'required'. The tagged values 'xml.roleElement', 'xml.roleWrapperElement', 'xml.typeElement', 'xml.typeWrapperElement', 'xml.enforceMaxMultiplicity' and 'xml.sequenceOffset' are

Please note, that the tagged value 'xml.attribute' is only allowed if the upper multiplicity of the property is 1 and the type of the property is an enumeration or a primitive data

29 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

xml.typeElement

xml.typeWrapperElement

xml.attribute

xml.enforceMaxMultiplicity

xml.enforceMinMultiplicity

xml.sequenceOffset

xml.globalElement

<span id="page-29-1"></span>**3.1.2.2 Constraints on tags applied to classes**

**Constraints on tags applied to classes**

c

values are ignored.

<span id="page-29-2"></span>**[TPS\_XMLSPR\_00058] Constraints on tags applied to classes** d

xml.namePlural

xml.name / o o xml.namePlural / o o xml.ordered / o o xml.text / o o xml.globalElement / o o xml.xsd.type o o o o o / o xml.mds.type o o o o o o /

The tagged values 'xml.xsd.type' and 'xml.mds.type' are used to specify a predefined data type which is defined in the W3C XML schema specification or in the Generic Structure Template [\[10\]](#page-7-9). If these tagged values are applied, then all other tagged

The following table depicts which combinations of values of the xml.\*Element tags are allowed. The column usage defines that a combination is either preferred, alternative, "handle with care" or not allowed. The first two categories always lead to consistent, unambiguous XML schema. The "handle with care" category describes mapping rules which might lead to invalid XML schema. Those mapping rules are allowed in order to

30 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-29-0"></span>**3.1.2.3 Constraints on values of xml.\*Element tagged values**

be able to support some MSR-TR-CAP concepts.

xml.ordered

xml.text

xml.name

AUTOSAR FO R24-11

xml.xsd.type

xml.mds.type

<span id="page-30-0"></span>**[TPS\_XMLSPR\_00059] Constraints on values of xml.\*Element tagged values** d

XML schema

inheritance

= 1.

Handle with care: Role

roles have the same type

Handle with care: Role

roles have the same type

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

31 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

Handle with care: The resulting pattern will result in ambiguous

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

AUTOSAR FO R24-11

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

32 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-31-0"></span>**3.2 Default configuration of XML schema production**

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

c

**xml.typeWrapperElement**

**xml.typeElement**

AUTOSAR FO R24-11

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

<span id="page-32-0"></span>**3.2.1 Configuration of multiplicities**

<span id="page-32-1"></span>**3.2.2 Mapping configuration for properties**

**C** + attC: String

+theC 1

TOSAR meta-model:

no subclasses:

• xml.roleWrapperElement = false

• xml.roleElement = true

following rules:

property.

property.

c

unbounded.

**[TPS\_XMLSPR\_00037] XML Configuration of multiplicities** dThe tagged values 'xml.enforceMinMultiplicity' and 'xml.enforceMaxMultiplicity' are set to the default values (see [\[TPS\\_XMLSPR\\_00036\]](#page-22-4)) if not explicitly defined otherwise in the AUTOSAR metamodel. Additionally, the multiplicities of all properties are updated according to the

• If 'xml.enforceMinMultiplicity = false', then set 'lower multiplicity' of property to 0.

• If 'xml.enforceMinMultiplicity = true', then no changes on 'lower multiplicity' of

• If 'xml.enforceMaxMultiplicity = false', then set 'upper multiplicity' of property to

• If 'xml.enforceMaxMultiplicity = true', then no changes on 'upper multiplicity' of

<span id="page-32-2"></span>**B1** + attB1: String

**Figure 3.1: Example meta-model**

Five cases are distinguished when configuring the mapping of properties in the AU-

1. **[TPS\_XMLSPR\_00038] XML Configuration of properties (upper multiplicity 1, no subclasses)** dUpper multiplicity of property = 1 and type of property has

*Note: upper multiplicity of property = 1, no need for a wrapper*

33 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

+theB \*

**A** *B*

• xml.typeWrapperElement = false

• xml.typeElement = false

property has no subclasses:

• xml.roleElement = false

• xml.typeElement = true

*an additional roleElement*

• xml.typeWrapperElement = false

• xml.roleWrapperElement = false

• xml.typeWrapperElement = false

• xml.roleElement = true

*required*

c

subclasses:

• xml.roleWrapperElement = true

*Note: upper multiplicity of property = 1, no need for a wrapper*

Note: If the tagged value 'extensionPoint' is used for a class and set to true, then the class is mapped as it would have subclasses. This allows for later adding subclasses without loosing backwards compatibility to older XML descriptions. In

2. **[TPS\_XMLSPR\_00039] XML Configuration of properties (upper multiplicity greater than 1, no subclasses)** dUpper multiplicity of property > 1 and type of

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: property can be determined by the roleWrapperElement, no need for*

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the typeElement can be chosen. We chose the typeElement since the resulting schema allows for adding subclasses to the type of the property. (see also case 4)*

*Note: roleWrapperElement is true, no additional wrapper required*

3. **[TPS\_XMLSPR\_00040] XML Configuration of properties (upper multiplicity 1, with subclasses)** dUpper multiplicity of property = 1 and type of property has

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: upper multiplicity of property = 1, no need for a wrapper*

34 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

*Note: the type can uniquely be derived from meta-model*

this case the "\*Element" tagged values are set according to case 3.c

The property 'theC' in [Figure](#page-32-2) [3.1](#page-32-2) depicts this case.

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: property can be determined by the roleWrapperElement, no need for*

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

*Note: roleWrapperElement is true, no additional wrapper required*

5. **[TPS\_XMLSPR\_00042] XML Configuration of properties (upper multiplicity greater than 1, primitive type or enum or association)** dUpper multiplicity of

*Note: roleWrapperElement is true, no additional wrapper required*

35 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

*MetaModel does not use subclassing for primitives.*

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the type-Element can be chosen. For Primitives, we chose the roleElement since the*

property > 1 and type of property is primitive or enum or association:

4. **[TPS\_XMLSPR\_00041] XML Configuration of properties (upper multiplicity greater than 1, with subclasses)** dUpper multiplicity of property > 1 and type of

• xml.typeElement = true

property has subclasses:

• xml.roleElement = false

• xml.typeElement = true

*an additional roleElement*

• xml.typeWrapperElement = false

• xml.roleWrapperElement = true

• xml.typeWrapperElement = false

• xml.roleElement = true

• xml.typeElement = false

*required*

The property 'theB' in [Figure](#page-32-2) [3.1](#page-32-2) depicts this case.

*required*

• xml.roleWrapperElement = true

c

c

c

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

Tagged values 'xml.\*Element' that are already defined in the AUTOSAR meta-model are not overwritten. Therefore the mapping to XML can individually be configured if the

<span id="page-35-0"></span>**[TPS\_XMLSPR\_00056] Default settings for the XML Configuration of properties**

xml.typeElement

0 1 0 0 {role}

0 1 0 1 {role} {type}

yes =1 yes Reference 0 1 0 0 {role}Ref Subclassing is repre-

yes =1 yes InstanceRef 0 1 0 0 {role}Iref Subclassing is repre-

yes =1 yes IsOfType 0 1 0 0 {role}Tref Subclassing is repre-

1 0 0 1 {role}s {type}

1 0 0 1 {role}s {type}

yes >1 yes Reference 1 1 0 0 {role}Refs {role}Ref Subclassing is repre-

yes >1 yes InstanceRef 1 1 0 0 {role}Irefs {role}Iref Subclassing is repre-

**no** >1 yes IsOfType 1 1 0 0 {role}Trefs {role}Tref Subclassing is repre-

The default settings for the XML Configuration of properties in production of the AUTOSAR

36 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

Wrapper name (usually xml. namePlural)

Case Default configuration of Schema

xml.typeWrapperElement

xml.roleElement

yes =1 no Reference 0 1 0 0 {role}Ref yes =1 no InstanceRef 0 1 0 0 {role}Iref yes =1 no IsOfType 0 1 0 0 {role}Tref yes =1 no Attribute 0 1 0 0 {role}

**no** =1 yes Attribute 0 1 0 0 {role}

yes >1 no Reference 1 1 0 0 {role}Refs {role}Ref yes >1 no InstanceRef 1 1 0 0 {role}Irefs {role}Iref **no** >1 no IsOfType 1 1 0 0 {role}Trefs {role}Tref yes >1 no Attribute 1 1 0 0 {role}s {role}

**no** >1 yes Attribute 1 1 0 0 {role}s {role}

xml.roleWrapperElement

default mappings are not sufficient.

d

applicable

Upper Multiplicity Target is Abstract Class

yes =1 no Composi-

yes =1 yes Composi-

yes >1 no Composi-

yes >1 yes Composi-

XML schema

c

Kind of Property

tion

tion

tion

tion

 for AUTOSAR

<span id="page-36-1"></span>**3.2.3 Mapping configuration for references**

<span id="page-36-0"></span>**3.2.3.1 References without stereotypes**

1. Upper multiplicity of reference = 1

• xml.roleElememt = true

• xml.typeElement = false

2. Upper Multiplicity of reference > 1

• xml.roleElememt = true

• xml.typeElement = false

'xml.name' appended by "-REFS".c

<span id="page-36-2"></span>**3.2.3.2 Instance references**

tagged values are applied:

• xml.roleWrapperElement = false

• xml.typeWrapperElement = false

• xml.roleWrapperElement = true

• xml.typeWrapperElement = false

are properly modeled in the AUTOSAR meta-model.

**–** xml.name = xml-name suffixed by '-IREF'

In addition to the configuration defined in the previous section the following configura-

<span id="page-36-3"></span>**[TPS\_XMLSPR\_00043] XML Configuration of references without stereotype** dFor

Furthermore 'xml.name' of properties representing the navigable association end of references is set to the default 'xml.name' appended by "-REF" (the default 'xml.name' is defined in [\[TPS\\_XMLSPR\\_00030\]](#page-16-2)). The 'xml.namePlural' is set to the default

The AUTOSAR Template UML Profile requires that all details of instance references

<span id="page-36-4"></span>**[TPS\_XMLSPR\_00044] XML Configuration of instance references** dThe following

37 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

class which contains the references to the context(s) and the target:

• Composite reference between the source of the instance reference and the meta-

tion is applied to references (association with aggregation = none).

references we basically distinguish the following two cases:

**–** xml.namePlural = xml-name suffixed by '-IREFS'

backward-compatibility this has to remain false.)

**–** xml.name = xml-name suffixed by "-IREF". Additionally the "\_" is replaced

**–** xml.enforceMinMultiplicity = false (Consequently, this should be set to true as an InstanceRef shall always point to a target. However, not to break

**–** xml.sequenceOffset = 9999 (the target is the last element in the list of refer-

**–** xml.enforceMinMultiplicity = false (references to the contexts may be added

• references from instanceRef meta-class to contexts. For each context reference:

[Figure](#page-38-0) [3.2](#page-38-0) shows an example of a detailed representation of an instance reference in

38 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

• reference from instanceRef meta-class to the target (the reference to the target

by "--" in order to guarantee the uniqueness of the xml name.

**–** xml.roleElement = true

**–** xml.typeElement = false

• instanceRef meta-class:

is mandatory):

ences)

later)

the AUTOSAR meta-model.

c

**Example**

**–** xml.typeWrapperElement = false

**–** xml.enforceMaxMultiplicity = true

**–** xml.enforceMaxMultiplicity = true

**–** xml.roleWrapperElement = false

**–** xml.typeWrapperElement = false

**–** xml.roleElement = true

**–** xml.typeElement = false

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

1 {redefines atpTarget}

+targetComponent

**InstanceRefs:: ComponentInSystemInstanceRef**

«atpSplitable,atpVariation»

AUTOSAR FO R24-11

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

<span id="page-38-0"></span>0..\* «atpVariation,atpSplitable»

**Figure 3.2: Example of an instanceRef association**

The following XML snippet shows how this instance reference is represented in the

**<!-- complex type for class InstanceRefs::ComponentInCompositionInstanceRef**

**<xsd:documentation>**The ComponentInCompositionInstanceRef points to a

**<xsd:appinfo source=**"stereotypes"**>**atpObject,instanceRef**</xsd:appinfo>**

39 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

40 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

**</xsd:complexType>**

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

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:element>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**xsd:appinfo>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:element> </xsd:sequence>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**</COMPONENT-IREF> </COMPONENT-IREFS>**

An example instanceRef looks like:

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/

<span id="page-40-3"></span>**[TPS\_XMLSPR\_00045] XML Configuration of type references** dIf the stereotype isOfType is applied to an association in the AUTOSAR meta-model then the tagged value 'xml.name' of the navigable association end is set to the default xml.name appended by "-TREF". According to the AUTOSAR Template Profile, the upper multiplicity of an association with stereotype isOfType is limited to 1. Therefore no

If the stereotype atpMixed is applied to a class in the AUTOSAR meta-model then the properties are represented by XML elements in arbitrary order and unbounded multiplicity. This only applies to properties that are not explicitly mapped to attributes

**[TPS\_XMLSPR\_00046] XML Configuration of classes with atpMixed** dThe following values are applied to classes with stereotype atpMixed (other values

41 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

multiplicity wrapper is required and no xml.namePlural needs to be defined.c

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/theEngineVendor/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/vendor/

theSystem/aVehicle**</CONTEXT-COMPOSITION-REF>**

engineSpeedDetermination**</TARGET-COMPONENT-REF>**

theEngine**</CONTEXT-COMPONENT-REF>**

<span id="page-40-1"></span>**3.2.3.3 References with stereotype isOfType**

<span id="page-40-2"></span>**3.2.4 Stereotypes applied to classes**

by setting the 'xml.attribute' tag to 'true'.

specified in the meta-model are ignored):

**–** xml.ordered=false

**–** xml.text=false

• Values of the stereotyped meta-class:

<span id="page-40-0"></span>**3.2.4.1 Stereotype atpMixed**

**</xsd:group>**

**<...>**

**</...>**

• Values of the properties of the stereotyped meta-class:

**–** xml.typeElement = true (if the type of the property has concrete subclasses),

If the stereotype atpMixedString is applied to a class in the AUTOSAR metamodel then the properties may be represented by XML elements in arbitrary order and unbounded multiplicity. In this case the tagged value 'xml.ordered' is set to false and the tagged value 'xml.text' is set to true. See chapter [3.1.1](#page-22-2) for more details on the scope of the tagged value 'xml.text'. No wrappers are created for the properties.

**[TPS\_XMLSPR\_00047] XML Configuration of classes with atpMixedString** dThe following values are applied to classes with stereotype atpMixedString

**–** xml.typeElement = true (if the type of the property has concrete subclasses),

42 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**–** upper multiplicity = unbounded

**–** xml.roleWrapperElement = false

**–** xml.typeWrapperElement = false

**–** lower multiplicity = 0

**–** xml.roleElement = true

false (otherwise)

<span id="page-41-0"></span>**3.2.4.2 Stereotype atpMixedString**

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

c

c

<span id="page-42-0"></span>**4 XML Schema production rules**

Each rule is described by the following information:

are denoted by script tags "<%" and "%>":

The meta-meta-model (UML2.0) element the rule applies to

The rule can only be applied if the precondition evaluates to true

The target pattern describes how the respective meta-model element is mapped to XML schema. Values that need to be read out of the AUTOSAR meta-model

The description explains the target pattern and how it can be parameterized.

[Figure](#page-43-0) [4.1](#page-43-0) depicts how a model is mapped to a XML schema. The header of the schema is created first, followed by XML representations for each class. After that the

43 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

• **UML example, XML schema example and XML instance example:**

These examples illustrate the application of the rule.

predefined data types and the footer of the schema are created.

ter [3.](#page-22-0)

• **Applies to:**

• **Precondition:**

• **Target pattern:**

• **Description:**

e.g.: <%=my variable %>.

<span id="page-42-1"></span>**4.1 Create model representation**

The following sections describe the mapping rules for an automatic generation of the AUTOSAR XML schema out of the intermediate meta-model. Please note that in the intermediate meta-model all tagged values and multiplicities are set as defined in chap-

**Create class Representation Create predefined data types**

**«iterative» for all metaclasses**

<span id="page-43-0"></span>**Figure 4.1: Model representation**

44 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

metaclasses

**[XMLSPR\_00000] Create schema frame ‐ header**

«list» **metaclasses : Classes** AUTOSAR FO R24-11

**[XMLSPR\_00000] Create schema frame ‐ footer**

ActivityFinal

<span id="page-44-0"></span>**4.1.1 Create xsd:schema**

**Applies to** Package **Precondition** n/a

**Target pattern**

**XML schema**

**XML instance**

c

**[TPS\_XMLSPR\_00000] XML Schema production rule: xsd:schema** d

namespace"

**<% } %> </xsd:schema>**

(including their properties).

unqualified"**>**

autosar.xsd"**>**...

[Figure](#page-45-0) [4.2](#page-45-0) depicts XML schema fragments created for each class:

...

**</...>**

<span id="page-44-1"></span>**4.2 Create class representation**

xsd:enumeration [\[TPS\\_XMLSPR\\_00007\]](#page-55-1).

**</xsd:schema>**

**<% for all classes { %>**

**<% call class representation %>**

**<xsd:schema xmlns:<%=xmlNsPrefix%>**="<%=xmlNsUri%>"

.xsd"**/>**

**Description:** This rule creates the header and footer of the XML schema. By default xmlNsPrefix is set to "AR" and

**xmlns:xsd=**"http://www.w3.org/2001/XMLSchema" **targetNamespace=**"http://autosar.org/schema/r4.0" **elementFormDefault=**"qualified" **attributeFormDefault=**"

**example: <xsd:schema xmlns:AR=**"http://autosar.org/schema/r4.0"

**example: <... xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"

http://www.w3.org/2001/XMLSchema-instance"

• If the stereotype enumeration is applied, then the class is mapped to an

45 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0

the xmlNsUri is set to http://autosar.org/schema/r<realease\_number>. The body of the XML schema is composed of a namespace import of the XML namespace and representations for each class

targetNamespace="<%=xmlNsUri%>" elementFormDefault="qualified" attributeFormDefault="unqualified"> **<xsd:import namespace=**"http://www.w3.org/XML/1998/

xmlns:xsd="http://www.w3.org/2001/XMLSchema"

**schemaLocation=**"http://www.w3.org/2001/03/xml

• If the stereotype primitive is applied, then the data type denoted by the tagged value 'xml.mds.type' or 'xml.xsd.type' are used to represent the class

**–** If the class owns properties with 'xml.attribute=true' then an

**–** Additionally if the class owns properties with 'xml.attribute=false' then an

**–** Additionally if the class is not abstract then an xsd:complexType is created [\[TPS\\_XMLSPR\\_00003\]](#page-49-1). If the tagged value 'xml.globalElement' is set to

**–** Additionally if the uml:class is referenced then an xsd:simpleType that represents the lists possible concrete instances of the uml:class

Class

[TPS\_XMLSPR\_00007] Create xsd:simpleType for enumeration

[enumeration]

[TPS\_XMLSPR\_00006] Create reference to predefined datatype]

['xml.xsd.type' or 'xml.mds.type' is set]

[primitive]

[TPS\_XMLSPR\_00026] Create a custom simple type

['xml.xsd.customType' is set]

hasattributes

[yes]

[no]

[TPS\_XMLSPR\_00002] Create xsd: attributeGroup

Stereotype

[TPS\_XMLSPR\_00025] Create xsd:simpleType for subtypes

<span id="page-45-0"></span>**Figure 4.2: Class representation**

46 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[is referenced]

xsd:attributeGroup is created [\[TPS\\_XMLSPR\\_00002\]](#page-48-1).

true, then a global XML element declaration is created.

xsd:group is created [\[TPS\\_XMLSPR\\_00001\]](#page-46-1).

[TPS\_XMLSPR\_00002] Create xsd: attributeGroup

[has property with 'xml.attribute = true']

[not enumeration && not primitive]

within the schema [\[TPS\\_XMLSPR\\_00006\]](#page-52-2).

[\[TPS\\_XMLSPR\\_00025\]](#page-52-3).

[TPS\_XMLSPR\_00001] Create xsd:group

[class is abstract or has no simple content]

[TPS\_XMLSPR\_00024] Create xsd:complexType with simple content

[yes]

[TPS\_XMLSPR\_00005] Create global xsd:element

[xml:globalElement = true]

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not

• Otherwise:

simple content

class is not abstract

[TPS\_XMLSPR\_00003] Create xsd: complexType

[no]

global element

[xml.globalElement = false]

simple content = true if

mapped to xml attribute is <<primitive>> or <<enumeration>> upper multiplicity of property that is not mapped to xml attribute is 1 xml.\*Element tagged values of property that is not mapped to xml attribute is false

<span id="page-46-0"></span>**4.2.1 Create xsd:group**

**Target pattern**

**Precondition** NOT ( isAbstract=false AND

<span id="page-46-1"></span>**[TPS\_XMLSPR\_00001] XML Schema production rule: xsd:group** d

**Applies to** Class without stereotype enumeration or stereotype primitive

**<xsd:group name=**"<%=xmlName%>"**> <% if ( ordered ) { %>**

**<% for all properties {**

**TPS\_XMLSPR\_00008 | TPS\_XMLSPR\_00009 | TPS\_XMLSPR\_00023 | TPS\_XMLSPR\_00022 | TPS\_XMLSPR\_00010 | TPS\_XMLSPR\_00011 | TPS\_XMLSPR\_00012 | TPS\_XMLSPR\_00013 | TPS\_XMLSPR\_00014 | TPS\_XMLSPR\_00015 | TPS\_XMLSPR\_00016 | TPS\_XMLSPR\_00055 %>** } // end for %> **<% if ( ordered ) { %>**

**<xsd:sequence> <% } else { %> <xsd:choice>**

**<% } // end if %>**

**<% call rule**

**</xsd:sequence> <% } else { %> </xsd:choice> </xsd:choice> <% } // end if %>**

**</xsd:group>**

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not mapped to xml attribute is primitive or enumeration AND

**<xsd:choice maxOccurs=**"unbounded" **minOccurs=**"0"**>**

upper multiplicity of property that is not mapped to xml attribute is 1 AND

xml.\*Element tagged values of property that is not mapped to xml attribute is false )

5

47 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

4 **Description:** If the class is abstract or owns at least one property with '**xml.attribute=false**' the condition for an

in the xsd:sequence are ordered as defined in [\[TPS\\_XMLSPR\\_00032\]](#page-17-3).

[\[TPS\\_XMLSPR\\_00015\]](#page-79-1), [\[TPS\\_XMLSPR\\_00016\]](#page-80-1), [\[TPS\\_XMLSPR\\_00055\]](#page-69-1)

**minOccurs=**"1" **maxOccurs=**"1"**>**

**minOccurs=**"0" **maxOccurs=**"1"**>**

**minOccurs=**"0" **maxOccurs=**"1"**>**

**<SHORT-NAME>**theShortName**</SHORT-NAME> <LONG-NAME>**theLongtName**</LONG-NAME> <CATEGORY>**theCategory**</ CATEGORY >**

xsd:sequence is generated.

**example: <xsd:group name=**"IDENTIFIABLE"**> <xsd:sequence>**

**</xsd:sequence>**

**Identifiable** + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

**</xsd:group>**

**</...>**

**XML schema**

**XML instance**

c

**example: <...>**

**xsd:complexType with simple content** is not met (see [\[TPS\\_XMLSPR\\_00024\]](#page-50-1)), then a xsd:group is created. The name of the xsd:group maps to the XML-name of the class. The XML elements nested

If the tagged value '**xml.ordered=true**' is set then the contents are listed in an xsd:sequence. Otherwise they are listed within an xsd:choice. If there are no child elements of the class (i.e. all children have '**xml.attribute=false**' or are atpAbstract or atpDerived), an empty

The XML-elements representing the properties are created by rules [\[TPS\\_XMLSPR\\_00008\]](#page-59-1), [\[TPS\\_XMLSPR\\_00009\]](#page-62-1), [\[TPS\\_XMLSPR\\_00023\]](#page-64-1), [\[TPS\\_XMLSPR\\_00022\]](#page-67-1), [\[TPS\\_XMLSPR\\_00010\]](#page-70-1), [\[TPS\\_XMLSPR\\_00011\]](#page-72-1), [\[TPS\\_XMLSPR\\_00012\]](#page-74-1), [\[TPS\\_XMLSPR\\_00013\]](#page-76-1), [\[TPS\\_XMLSPR\\_00014\]](#page-77-1),

**<!-- property representations created by rules**

**, TPS\_XMLSPR\_00022, TPS\_XMLSPR\_00010,**

**, TPS\_XMLSPR\_00014, TPS\_XMLSPR\_00015, TPS\_XMLSPR\_00016, TPS\_XMLSPR\_00055 -->**

**<xsd:element name=**"SHORT-NAME" **type=**"AR:IDENTIFIER"

**<!-- end property representations created by rules -->**

tagged value of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

**Figure 4.3: UML example - Create xsd:group**

48 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"LONG-NAME" **type=**"xsd:string"

**<xsd:element name=**"CATEGORY" **type=**"xsd:string"

**TPS\_XMLSPR\_00008, TPS\_XMLSPR\_00009, TPS\_XMLSPR\_00023**

**TPS\_XMLSPR\_00011, TPS\_XMLSPR\_00012, TPS\_XMLSPR\_00013**

<span id="page-48-0"></span>**4.2.2 Create xsd:attributeGroup**

} %>

property.

n/a

**Target pattern**

**XML schema**

**XML instance example:**

c

**Applies to** Class without stereotype enumeration **Precondition** Exists properties with "xml.attribute=true"

<span id="page-48-1"></span>**[TPS\_XMLSPR\_00002] XML Schema production rule: xsd:attributeGroup** d

**<xsd:attributeGroup name=**"<%=xmlName%>"**>**

**Description:** If at least one property is marked by the tagged value 'xml.attribute=true', then a xsd:attributeGroup is

**Figure 4.4: UML example - Create xsd:attributeGroup**

49 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<!--attributes defined by rule TPS\_XMLSPR\_00019 -->**

**<% call rule TPS\_XMLSPR\_00019 %>**

**</xsd:attributeGroup>**

**</xsd:attributeGroup>**

**Identifiable** + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

**example: <xsd:attributeGroup name=**"IDENTIFIABLE"**>**

**<% for all properties represented as XML attributes {**

created. The name of the xsd:attributeGroup is defined by the XML-name of the class which owns the

tagged value of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

<span id="page-49-0"></span>**4.2.3 Create xsd:complexType**

**Precondition** isAbstract=false

**Target pattern**

**XML schema**

**XML instance example:**

c

<span id="page-49-1"></span>**[TPS\_XMLSPR\_00003] XML Schema production rule: xsd:complexType** d

**<xsd:complexType name=**"<%=xmlName%>" **mixed=**"<%=xmlText%>"**>**

**<% for (myclass in {class and all baseclasses}) { %>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:group ref=**"<%=baseclassNsPrefix%>:<%=

**<xsd:attributeGroup ref=**"<%=baseclassNsPrefix%>:<%=

defined by the XML-name of the class. The created xsd:complexType doesn't directly define XML representations of properties. Instead it refers to the xsd:groups and xsd:attributeGroups which have

been created for the class and all super-classes (see rule [\[TPS\\_XMLSPR\\_00001\]](#page-46-1) and [\[TPS\\_XMLSPR\\_00002\]](#page-48-1) ). The groups are ordered as defined in [\[TPS\\_XMLSPR\\_00033\]](#page-18-1). If the tagged value '**xml.ordered=true**' is set then the xsd:groups are listed in a xsd:sequence.

If '**xml.text=true**' then the attribute 'mixed' of the xsd:complexType is set to 'true'.

**<xsd:group ref=**"AR:AUTOSAR"**/>**

**<xsd:attributeGroup ref=**"AR:AUTOSAR"**/>**

**AUTOSAR**

**Figure 4.5: UML example - Create xsd:complexType**

50 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<% for (class and all baseclasses) { %>**

**<% } // for (class and all baseclasses) %>**

**Description:** If the class is not abstract then a xsd:complexType is created. The name of the xsd:complexType is

**Applies to** Class without stereotype enumeration or stereotype primitive

myclassXmlName%>"**/>**

baseclassXmlName%>"**/>**

Otherwise they are listed within a xsd:choice.

**<% if ( ordered ) { %>**

**<% if ( ordered ) { %>**

**<xsd:sequence> <% } else { %>**

**<% } %>**

**<% } %>**

**</xsd:sequence> <% } else { %> </xsd:choice>**

**</xsd:complexType>**

**example: <xsd:complexType name=**"AUTOSAR"**> <xsd:sequence>**

**</xsd:sequence>**

**</xsd:complexType>**

n/a

**<% }**

<span id="page-50-0"></span>**4.2.4 Create xsd:complexType with simple content**

**ple content** d

**Target pattern**

**XML schema**

**XML instance**

c

**Precondition** isAbstract=false AND

<span id="page-50-1"></span>**[TPS\_XMLSPR\_00024] XML Schema production rule: xsd:complexType with sim-**

upper multiplicity of property that is not mapped to xml attribute is 1 AND

propertyTypeXmlName%>"**>**

baseclassXmlName%>"**/>**

**Description:** If the class is not abstract and it contains exactly one (derived or owned) property that is not mapped

contains the data of the property which is not mapped to an xml.attribute.

be mapped to simpleContent. In this case an error shall be reported.

**<xsd:extension base=**"AR:INTEGER"**>**

**<xsd:attributeGroup ref=**"AR:LIMIT"**/>**

51 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

xml.\*Element tagged values of property that is not mapped to xml attribute is false

**<% for (class and all baseclasses) { %>**

**<% } // for (class and all baseclasses) %>**

to an xml.attribute and this property is not represented by any XML elements (tagged values xml.\*Element=false) then a xsd:complexType with simpleContent is generated. The simpleContent

If the type of the property that is represented as attribute has properties, then these properties cannot

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not mapped to xml attribute is primitive or enumeration AND

**<xsd:complexType name=**"<%=xmlName%>" **mixed=**"<%=xmlText%>"**>**

**<xsd:extension base=**"<%=propertyTypeNsPrefix%>:<%=

**<xsd:attributeGroup ref=**"<%=baseclassNsPrefix%>:<%=

**Applies to** Class without stereotype enumeration or stereotype primitive

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

**example: <xsd:complexType name=**"LIMIT"**>**

**</xsd:complexType>**

**example: <... LIMIT-TYPE=**"CLOSED"**>** 1000 **</...>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

«primitive» **Integer**

**Limit** + limitType: LimitTypeEnum + value: Integer

**Figure 4.6: UML example - Create xsd:complexType with simple content**

**[TPS\_XMLSPR\_00005] XML Schema production rule: global xsd:element** d

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<% typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

> **AUTOSAR** *tags* xml.globalElement = true

**Figure 4.7: UML example - Create global xsd:element**

52 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

created. The name of the xsd:element is defined by the XML-name of the class and the type is defined by the xsd:complexType which was defined by [\[TPS\\_XMLSPR\\_00003\]](#page-49-1). The namespace

**Description:** If the class is marked by the tagged value 'xml.globalElement=true' then a global xsd:element is

prefix is defined by the tagged value 'xml.nsPrefix'.

**example: <xsd:element name=**"AUTOSAR" **type=**"AR:AUTOSAR"**/>**

tagged values of value: xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

<span id="page-51-0"></span>**4.2.5 Create global xsd:element**

**Precondition** xml.globalElement=true

**example: <AUTOSAR>**

...

**</AUTOSAR>**

**Applies to** Class

**Target pattern:**

**XML schema**

**XML instance**

c

tagged values of limitType: xml.attribute=true

<span id="page-52-0"></span>**4.2.6 Create enumeration of subtypes**

**Precondition** Class is referenced

**Target pattern:**

**XML schema**

**XML instance**

**fined data type** d

**Target pattern:**

c

<span id="page-52-3"></span>**[TPS\_XMLSPR\_00025] XML Schema production rule: enumeration of subtypes** d

**<xsd:simpleType name=**"<%=xmlName%>--SUBTYPES-ENUM"**>**

**<xsd:enumeration value=**"<%=typeXmlName%>"**/>**

**Applies to** Class without stereotype enumeration or stereotype primitive

**</xsd:restriction> </xsd:simpleType>**

**example: <xsd:element name=**"B--SUBTYPES-ENUM"**>**

**example: <THE-B-REF DEST=**"B-1"**>**/shortname**</THE-B-REF>**

**</restriction> </xsd:element>**

<span id="page-52-1"></span>**4.2.7 Create reference to XML predefined data type**

**Precondition** tagged value 'xml.xsd.type=...' or 'xml.mds.type=...' defined

**Applies to** class with stereotype primitive

corresponds to "xsd".

("AR").

**<xsd:restriction base=**"xsd:string"**> <% for type and all subtypes { %>**

**<%} // for type and all subtypes %>**

**Description:** Creates an enumeration which represents the XML names of the class and all its subtypes. This enumeration is required for describing potential destination types of references.

<span id="page-52-2"></span>**[TPS\_XMLSPR\_00006] XML Schema production rule: reference to XML prede-**

**Description:** Each class with the stereotype primitive is represented by the xsd:simpleType that is defined

5

53 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

... type="<%=typeXmlNsPrefix%>:<%=xmlXsdType%>" ...

by the tagged value 'xml.xsd.type' or 'xml.mds.type', unless a custom xsd:simpleType is defined by the tagged value 'xml.xsd.customType'. In the latter case rule [\[TPS\\_XMLSPR\\_00026\]](#page-53-1) is applied. If xml.xsd.type is used, then the type is defined in the W3C xml schema and the typeXmlNsPrefix

If xml.mds.type is used, then the type is defined in the namespace of the generated XML schema

**<xsd:restriction base=**"xsd:string"**> <xsd:enumeration value=**"B-1"**/> <xsd:enumeration value=**"B-2"**/>**

4

«primitive» **String** *tags* xml.xsd.type = string

**Figure 4.8: UML example - Create reference to XML predefined data type**

<span id="page-53-1"></span>**[TPS\_XMLSPR\_00026] XML Schema production rule: custom simple type** d

**<xsd:simpleType name=**"<%=xmlName%>--SIMPLE"**> <xsd:restriction base=**"<%=xmlXsdType%>"**> <xsd:pattern value=**"<%=xmlXsdPattern%>"**/>**

**<% if (class has attributes) { %>**

5

54 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:extension base=**"AR:<%=xmlName%>--SIMPLE"**> <xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

**<xsd:attributeGroup ref=**"<%=xmlName%>" **/> <% } // end if (class has attributes) %>**

represented by two elements in the schema, a custom xsd:simpleType and a xsd:complexType with simple content. The name of the xsd:simpleType maps to the XML-name of the class suffixed by "--SIMPLE", the name of the xsd:complexType maps to XML-name of the class. The base for the simple type is the type defined in the tagged value xml.xsd.type. The restriction pattern is taken from

**<xsd:complexType name=**"<%=xmlName%>"**>**

**Description:** Each class with stereotype primitive and tagged value xml.xsd.customType set is

The predefined W3C XML schema data type string is used to represent the primitive class String.

**XML schema example:**

**XML instance**

**Target pattern:**

c

**example: <... type=**"xsd:string" **...>**

<span id="page-53-0"></span>**4.2.8 Create a custom simple type**

**Applies to** class with stereotype primitive **Precondition:** tagged value 'xml.xsd.customType=...' defined

> **</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

the tagged value xml.xsd.pattern.

4

**<xsd:complexType name=**"POSITIVE-INTEGER"**>**

**<xsd:pattern value=**"[1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b

**<xsd:extension base=**"AR:POSITIVE-INTEGER--SIMPLE"**>**

**<xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

«primitive» **PositiveInteger** *tags*

xml.xsd.pattern = [1‐9][0‐9]\*|0x[0‐9a‐f]\*|0[0‐7]\*|0b[0‐1]\*

**Figure 4.9: UML example - Create a custom simple type**

55 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

xml.xsd.customType = POSITIVE‐INTEGER

xml.xsd.type = string

**example: <xsd:simpleType name=**"POSITIVE-INTEGER--SIMPLE"**> <xsd:restriction base=**"xsd:string"**>**

> [0-1]\*"**/> </xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**example: <... type=**"AR:POSITIVE-INTEGER" **...>**

**</xsd:complexType>**

**XML schema**

**XML instance**

c

<span id="page-55-0"></span>**4.2.9 Create xsd:simpleType for enumeration**

**Applies to:** class with stereotype enumeration

**</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:restriction> </xsd:simpleType>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**</xsd:complexType>**

**</xsd:complexType>**

**meration** d

**Target pattern:**

**XML schema**

**XML instance**

c

**example:** "data"

**Precondition:** n/a

<span id="page-55-1"></span>**[TPS\_XMLSPR\_00007] XML Schema production rule: xsd:simpleType for enu-**

**<xsd:simpleType name=**"<%=xmlName%>--SIMPLE"**> <xsd:restriction base=**"xsd:string"**> <% for all attributes { %>**

**<%} // end for all attributes %>**

**Description:** Each class with stereotype enumeration is represented by two elements in the schema, a

enumeration literals are defined by the property names of the class.

**example: <xsd:simpleType name=**"ENUMERATION-INFO-TYPE--SIMPLE"**> <xsd:restriction base=**"xsd:string"**> <xsd:enumeration value=**"DATA"**/> <xsd:enumeration value=**"EVENT"**/>**

**<xsd:complexType name=**"ENUMERATION-INFO-TYPE"**>**

«enumeration» **EnumerationInfoType**

**Figure 4.10: UML example - Create xsd:simpleType for enumeration**

56 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

 data event

**<xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

**<xsd:extension base=**"AR:ENUMERATION-INFO-TYPE--SIMPLE"**>**

**<xsd:complexType name=**"<%=xmlName%>"**>**

**<xsd:enumeration value=**"<%=attributeXmlName%>"**/>**

**<xsd:extension base=**"AR:<%=xmlName%>--SIMPLE"**> <xsd:attributeGroup ref=**"AR:AR-OBJECT"**/>**

custom xsd:simpleType and an xsd:complexType with simple content. The name of the xsd:simpleType maps to the XML name of the class suffixed by "--SIMPLE", the name of the xsd:complexType maps to XML name of the class. The xsd:simpleType defines an enumeration. The

<span id="page-56-0"></span>**4.3 Create composite property representation (mapping to XML**

As of [\[TPS\\_XMLSPR\\_00036\]](#page-22-4) the rules in this section are only applicable to attributes as they are the only properties of a class that may be tagged with xml.attribute=true.

**<% if lowerMultiplicity >** 0 { %>

**Description:** An xsd:attribute is created for each property with the tagged value '**xml.attribute=true**'. The name of

**example: <xsd:attribute name=**"UUID" **type=**"xsd:string" **use=**"optional"

57 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:attribute name=**"<%=xmlName%>" **type=**"<%=typeXmlNsPrefix

the xsd:attribute is defined by the XML name of the represented property. If the lower multiplicity of the property is bigger than 0 then the use of the attribute is required, otherwise it is optional.

**[TPS\_XMLSPR\_00019] XML Schema production rule: xsd:attribute** d

upper multiplicity of property = 1

**<% } %>**

**example: <... UUID=**"12343-23342-12345-2333"**/>**

%>:<%=typeXmlName%>"

use="required" **<% } else { %>** use="optional"

**attributes)**

<span id="page-56-1"></span>**4.3.1 Create xsd:attribute**

**Applies to:** Property

**Target pattern:**

**XML schema**

**XML instance**

c

**Precondition:** xml.attribute=true

/>

**/>**

tagged values of shortName: xml.enforceMinimumMultiplicity

tagged value of uuid: xml.attribute=true

**Figure 4.11: UML example - Create xsd:attribute**

<span id="page-57-0"></span>**4.4 Create composite property representation (mapping to XML**

Composite properties are properties with 'aggregation=composite' (attributes and composition target ends). If the tagged value 'xml.attribute=false' (default), then those properties are mapped to XML-elements. Depending on the values of the tagged values 'xml.roleWrapperElement', 'xml.roleElement', 'xml.typeWrapperElement' and 'xml.typeElement' one of the following rules is chosen. All rules that map composite properties to XML elements are called 'Composite Property Representation' extended by a number denoting the settings of the aforementioned tagged values. The first digit reflects the value of 'xml.roleWrapperElement', the second digit reflects the value of 'xml.roleElement', the third digit reflects the value of 'xml.typeWrapperElement' and

[Figure](#page-58-0) [4.12](#page-58-0) illustrates how the rules are chosen based on the tagged values.

58 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**Identifiable** + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

the last digit reflects the value of 'xml.typeElement'.

**elements)**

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

<span id="page-58-0"></span>**Figure 4.12: Property representation (aggregation = composite)**

[Figure](#page-59-2) [4.13](#page-59-2) shows an example meta-model that is used as an example for the following mapping rules. The class 'A' owns a property called 'theB' which is of type 'B'. The

59 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

[otherwise]

xml. \*Element ?

**:Property**

**[TPS\_XMLSPR\_00016] Create composite property representation (0000)**

[NOT xml.roleWrapperElement && NOT xml.roleElement && NOT xml.typeWrapperElement && NOT xml.typeElement]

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

{abstract}

**B2** + attB2: String

multiplicity of this property is 0..\*. Additionally the class 'A' owns a property called 'theC' which is of type 'C'. The upper multiplicity of 'theC' is 1 and the lower multiplicity

<span id="page-59-2"></span>**Figure 4.13: Example meta-model of composite property**

[Figure](#page-59-3) [4.14](#page-59-3) shows an example instance of the meta-model shown in [Figure](#page-59-2) [4.13.](#page-59-2) This

**Figure 4.14: Example instance of composite property**

<span id="page-59-1"></span>**[TPS\_XMLSPR\_00008] XML Schema production rule: composite property repre-**

5

60 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

instance is used as a basis for the XML instance examples of the following rules.

**:A**

<span id="page-59-3"></span>**:C** attC = someValueC

+theC

<span id="page-59-0"></span>**4.4.1 Create composite property representation (1111)**

**B1** + attB1: String

+theB

+theB

**:B1** attB1 = someValueB1

**:B2** attB2 = someValueB2

+theB \*

**A** *B*

is 1.

**C** + attC: String

+theC 1

**sentation (1111)** d

**Applies to:** Property

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == true &&

xml.typeElement == true

**minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

4

**<% for all types { %>**

**<xsd:complexType>**

%>"**/> </xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the

• Role XML elements are nested within the role wrapper element. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the

• For each type and subtype of the property a type wrapper XML element is created. The name of

• Nested in these type wrappers only elements representing the same types as the type wrapper are

lower multiplicity of the property; the maximum occurrence is the upper multiplicity.

the XML element is defined by the xml.namePlural of the type of the property.

5

61 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

xml.namePlural of the property.

**</xsd:element>**

allowed.

) {%>0<%} else {%>1<%}%>"

**<xsd:all minOccurs=**"<%if (lowerMultiplicity. equals("**0**")) {%>0<%} else {%>1<%}%>"**>**

**<xsd:element name=**"<%=typeXmlNamePlural%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity %>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=typeXmlName%>" **type =**"<%=typeXmlNsPrefix%>:<%=typeXmlName

**minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<xsd:complexType>**

**<xsd:complexType>**

**Target pattern:**

4

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"

5

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

5

62 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

unbounded"**>**

**=**"1"**>**

**</xsd:element>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**<xsd:complexType>**

"1"**>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<xsd:complexType>**

**>**

**=**"1"**>**

**<xsd:complexType>**

unbounded"**> <xsd:complexType>**

**XML schema**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-62-1"></span>**[TPS\_XMLSPR\_00009] XML Schema production rule: composite property repre-**

5

63 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:choice> </xsd:complexType>**

> **</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> </THE-B> </THE-BS> <THE-CS> <THE-C> <CS> <C>**

**</C> </CS> </THE-C> </THE-CS>**

<span id="page-62-0"></span>**4.4.2 Create composite property representation (1101)**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == false &&

xml.typeElement == true

**</xsd:element>**

**<THE-BS> <THE-B> <B1S> <B1>**

**XML instance**

c

**sentation (1101)** d

**Applies to:** Property

**example: <...>**

4

**minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>" **/>**

4

**<% for all types { %>**

) {%>0<%} else {%>1<%}%>"

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the

• Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity.

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

5

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

5

64 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"THE-C"**> <xsd:complexType>**

**</xsd:choice>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

• Nested in role element at most one XML-element representing the type is allowed.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-B"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<xsd:complexType>**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**<% } // end for all types %>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

xml.namePlural of the property.

**<xsd:complexType>**

**</xsd:element>**

**<xsd:complexType>**

**Target pattern:**

**XML schema**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-64-1"></span>**[TPS\_XMLSPR\_00023] XML Schema production rule: composite property repre-**

5

65 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<THE-BS> <THE-B> <B1>**

> **</B1> <B2>**

**</B2> </THE-B> </THE-BS> <THE-CS> <THE-C> <C>**

**</C> </THE-C> </THE-CS>**

<span id="page-64-0"></span>**4.4.3 Create composite property representation (1100)**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == true && xml.typeWrapperElement == false &&

xml.typeElement == false

**XML instance**

c

**sentation (1100)** d

**Applies to:** Property

**example: <...>**

4

**minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%

**<xsd:choice minOccurs=**"<% if (lowerMultiplicity

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=

**minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%

4

} else { %>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

> >0) {%>1<% } else { %>0<%}%>" **maxOccurs=**"1"**>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% for all types { %>**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

} else { %>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=roleXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the

• Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity.

The content model of the type directly shows up within the declaration of this element.

5

66 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

typeXmlName%>"**/> <% } // end for all types %>**

**<% if ( types.length >** 1 ) { %>

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element> <% } else { %>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

xml.namePlural of the property.

**</xsd:element>**

**<% } %>**

**<xsd:complexType>**

**Target pattern:**

4

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:group ref=**"AR:C"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-B"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

67 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<THE-BS> <THE-B>**

> **</THE-B> <THE-B>**

**</THE-B> </THE-BS> <THE-CS> <THE-C>**

**</THE-C> </THE-CS> </...>**

**<xsd:complexType>**

**>**

**<xsd:complexType>**

**XML schema**

**XML instance**

c

**example: <...>**

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**<xsd:all minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

**<xsd:element name=**"<%=typeXmlNamePlural%>" **minOccurs=**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

**maxOccurs=**"<%=types.length%>"**>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the

• Nested in these type wrappers only elements representing the same types as the type wrapper are

• For each type and subtype of the property a type wrapper XML element is created.

5

68 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-67-0"></span>**4.4.4 Create composite property representation (1011)**

**sentation (1011)** d

**Target pattern:**

**Applies to:** Property

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == true &&

**<xsd:complexType>**

else {%>0<%}%>"

**<% for all types { %>**

xml.typeElement == true

<span id="page-67-1"></span>**[TPS\_XMLSPR\_00022] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

"0" **maxOccurs=**"1"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

xml.namePlural of the property.

**</xsd:element>**

allowed.

else {%>0<%}%>"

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

69 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

<span id="page-69-1"></span>**[TPS\_XMLSPR\_00055] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlNamePlural%>" **minOccurs=**"<% if (lowerMultiplicity>0) {%>1<%} else {%>0<%}%>" **maxOccurs**

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the xml.namePlural of the property. The content model of the type directly shows up within the

**<ATT-C>**someValueC**</ATT-C>**

**</C> </CS> </THE-CS>**

<span id="page-69-0"></span>**4.4.5 Create composite property representation (1000)**

**</...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<xsd:complexType>**

"**/>**

**</xsd:choice> </xsd:complexType>**

**Description:** An XML element is created that represents the property:

declaration of this element.

**</xsd:element>**

**<% for all types { %>**

**<% } // end for all types %>**

5

70 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

xml.typeElement == false

**=**"1"**>**

c

**sentation (1000)** d

**Target pattern:**

**Applies to:** Property

4

4

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<xsd:group ref=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1> <ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-70-0"></span>**4.4.6 Create composite property representation (1001)**

<span id="page-70-1"></span>**[TPS\_XMLSPR\_00010] XML Schema production rule: composite property repre-**

5

71 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<THE-BS>**

**</THE-BS> <THE-CS>**

**</THE-CS> </...>**

**Precondition:** xml.roleWrapperElement == true &&

xml.roleElement == false && xml.typeWrapperElement == false &&

xml.typeElement == true

**XML schema**

**XML instance**

c

**example: <...>**

**sentation (1001)** d

**Applies to:** Property

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

4

else {%>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• A role wrapper XML element with maxOccurs=1. The name of the XML element is defined by the

• An XML-element representing the type or subtype of the property. The name of this element is

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:element name=**"THE-CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

**<xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

5

72 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"<%=roleXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% } // end for all types %>**

**<% for all types { %>**

defined by the xml.name of the type of the property.

**example: <xsd:element name=**"THE-BS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

xml.namePlural of the property.

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**<THE-BS> <B1>**

> **</B1> <B2>**

**</B2> </THE-BS> <THE-CS> <C>**

**</xsd:element>**

**Target pattern:**

**XML schema**

**XML instance**

**example: <...>**

4

<span id="page-72-1"></span>**[TPS\_XMLSPR\_00011] XML Schema production rule: composite property repre-**

**<xsd:element name=**"<%=roleXmlName%>"

) {%>0<%} else {%>1<%}%>"**>**

"0" **maxOccurs=**"1"**> <xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<% } // end for all types %>**

5

73 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element>**

**</C> </THE-CS> </...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == true &&

**<xsd:complexType>**

**<% for all types { %>**

xml.typeElement == true

<span id="page-72-0"></span>**4.4.7 Create composite property representation (0111)**

c

**sentation (0111)** d

**Target pattern:**

**Applies to:** Property

4

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:all minOccurs=**"<%if (lowerMultiplicity.equals("**0**")

**<xsd:element name=**"<%=typeXmlNamePlural%>" **minOccurs=**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

4

the XML element is defined by the xml.namePlural of the type of the property.

of the property; the maximum occurrence is the upper multiplicity.

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:all minOccurs=**"0"**>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

5

74 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**</xsd:element>**

**</xsd:all> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:element>**

• XML elements representing the property name. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity

• For each type and subtype of the property a type wrapper XML element is created. The name of

• Nested in these type wrappers only elements representing the same types as the type wrapper are

**<xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**Description:** A set of XML elements is created that represent the property:

unbounded"**> <xsd:complexType>**

allowed.

**XML schema**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-74-1"></span>**[TPS\_XMLSPR\_00012] XML Schema production rule: composite property repre-**

5

75 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**XML instance**

c

**sentation (0101)** d

**Applies to:** Property

**example: <...>**

**<THE-B> <B1S> <B1>**

> **</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> </THE-B> <THE-C> <CS> <C>**

**</C> </CS> </THE-C>**

<span id="page-74-0"></span>**4.4.8 Create composite property representation (0101)**

**</...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == false &&

xml.typeElement == true

4

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>"

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• XML elements representing the property name. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity

• Nested in role XML element at most one XML-element representing the type is allowed.

**<xsd:element name=**"THE-C" **minOccurs=**"0" **maxOccurs=**"1"**>**

5

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

5

76 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"<%=roleXmlName%>"

**<% } // end for all types %>**

of the property; the maximum occurrence is the upper multiplicity.

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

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

**</B2> </THE-B> <THE-C> <C>**

**</xsd:element>**

**maxOccurs=**"1"**> <% for all types { %>**

**Target pattern:**

**XML schema**

**XML instance**

**example: <...>**

4

<span id="page-76-1"></span>**[TPS\_XMLSPR\_00013] XML Schema production rule: composite property repre-**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<ATT-C>**someValueC**</ATT-C>**

**</C> </THE-C>**

<span id="page-76-0"></span>**4.4.9 Create composite property representation (0100)**

**</...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == true && xml.typeWrapperElement == false &&

**<xsd:complexType>**

"**/>**

**</xsd:choice> </xsd:complexType>**

**Description:** An XML element is created that represents the property:

**</xsd:element>**

**<% } %>**

**<% if (types.length >** 1) { %>

**<% for all types { %>**

**<xsd:element name=**"<%=roleXmlName%>"

**<% } // end for all types %>**

**<% } else { // NOT type.length >**1 %> **<xsd:element name=**"<%=roleXmlName%>"

xml.typeElement == false

c

**sentation (0100)** d

**Target pattern:**

**Applies to:** Property

4

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>

**type=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>"

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**/>**

The name of the XML element is defined by the xml.name of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly shows up within the declaration of this element.

5

77 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

4

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"THE-C" **type=**"AR:C" **minOccurs=**"0"

**example: <xsd:element name=**"THE-B" **minOccurs=**"0" **maxOccurs=**"

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

<span id="page-77-1"></span>**[TPS\_XMLSPR\_00014] XML Schema production rule: composite property repre-**

5

78 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-77-0"></span>**4.4.10 Create composite property representation (0011)**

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

xml.typeElement == true

**XML schema**

**XML instance**

c

**example: <...>**

**sentation (0011)** d

**Applies to:** Property

**minOccurs=**"<%if (lowerMultiplicity>0) {%>1<%}

4

else {%>0<%}%>"

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**>**

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

• For each type and subtype of the property a type wrapper XML element is created. The name of

• Nested in these type wrappers only elements representing the same types as the type wrapper are

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

the XML element is defined by the xml.namePlural of the type of the property.

**<xsd:element name=**"B1" **type=**"AR:B1"**/>**

**<xsd:element name=**"B2S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:element name=**"CS" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

5

79 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**example: <xsd:element name=**"B1S" **minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:element name=**"<%=typeXmlNamePlural%>"

**maxOccurs=**"1"**>**

**<% for all types { %>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**Description:** A set of XML elements is created that represent the property:

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**<xsd:complexType>**

**</xsd:choice> </xsd:complexType>**

**</xsd:element>**

**</xsd:element>**

**</xsd:element>**

**<% } // end for all types %>**

**</xsd:element>**

allowed.

**Target pattern:**

**XML schema**

4

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-79-1"></span>**[TPS\_XMLSPR\_00015] XML Schema production rule: composite property repre-**

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"

The name of the XML element is defined by the xml.name of the type of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly shows up within the declaration of this

**<xsd:element name=**"<%=typeXmlName%>" **type=**"<%= typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

5

80 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**XML instance**

c

**sentation (0001)** d

**Target pattern:**

**Applies to:** Property

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<% for all types { %>**

**Description:** An XML element is created that represents the property:

<%=upperMultiplicity%>"**>**

**<% } // end for all types %>**

xml.typeElement == true

**</xsd:choice>**

element.

**example: <...>**

**<B1S> <B1>**

**</B1> </B1S> <B2S> <B2>**

**</B2> </B2S> <CS> <C>**

**</C> </CS> </...>**

<span id="page-79-0"></span>**4.4.11 Create composite property representation (0001)**

4

**<xsd:element name=**"B1" **type=**"AR:B1"**/> <xsd:element name=**"B2" **type=**"AR:B2"**/>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**> <xsd:element name=**"C" **type=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1>**

**<ATT-B2>**someValueB2**</ATT-B2>**

<span id="page-80-1"></span>**[TPS\_XMLSPR\_00016] XML Schema production rule: composite property repre-**

**Description:** No XML element is defined for the property. The content model of the type and all subtypes of the

5

81 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"

**<xsd:group ref=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>"**/>**

property is inserted directly in the xsd:group that represents the class that owns the property.

**<ATT-C>**someValueC**</ATT-C>**

<span id="page-80-0"></span>**4.4.12 Create composite property representation (0000)**

**example: <xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**</xsd:choice>**

**</xsd:choice>**

**<B1>**

**</B1> <B2>**

**</B2> <C>**

**</C> </...>**

**Precondition:** xml.roleWrapperElement == false &&

xml.roleElement == false && xml.typeWrapperElement == false &&

**<% for all types { %>**

<%=upperMultiplicity%>"**>**

**<% } // end for all types %>**

xml.typeElement == false

**</xsd:choice>**

**XML schema**

**XML instance**

c

**example: <...>**

**sentation (0000)** d

**Target pattern:**

**Applies to:** Property

4

[Figure](#page-82-0) [4.15](#page-82-0) shows an overview on mapping rules for references (properties with aggregation=none). References are always mapped to XML-elements. If the tagged value xml.propertyWrapperElement=true is applied to the property, then a wrapper element

82 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**example: <xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:choice minOccurs=**"0" **maxOccurs=**"1"**>**

**<xsd:group ref=**"AR:B1"**/> <xsd:group ref=**"AR:B2"**/>**

**<xsd:group ref=**"AR:C"**/>**

**<ATT-B1>**someValueB1**</ATT-B1> <ATT-B2>**someValueB2**</ATT-B2> <ATT-C>**someValueC**</ATT-C>**

**</xsd:choice>**

**</xsd:choice>**

**</...>**

<span id="page-81-0"></span>**4.5 Create reference representation**

**XML schema**

**XML instance**

c

**example: <...>**

is created for the reference.

**[TPS\_XMLSPR\_00018] Create reference property (0)**

propertyWrapper?

[NOT propertyWrappereElement] [propertyWrapperElement]

**:Property**

**[TPS\_XMLSPR\_00017] Create reference property (1)**

used to illustrate the following two mapping rules.

**D**

trate the following two mapping rules.

<span id="page-82-0"></span>ActivityFinal

**Figure 4.15: Property representation (aggregation = none)**

[Figure](#page-82-1) [4.16](#page-82-1) shows an example meta-model that uses a reference. This example is

+theB 0..\*

<span id="page-82-1"></span>**B1** + attB1: String

**Figure 4.16: Example meta-model using a reference**

[Figure](#page-83-1) [4.17](#page-83-1) shows an example instance of a reference. This example is used to illus-

83 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**B2** + attB2: String

*Identifiable B* {abstract}

**:B1** attB1 = someValueB1 shortName = instance1

**:B2** attB2 = someValueB2 shortName = instance2

+theB

<span id="page-83-1"></span>**Figure 4.17: Example instance of reference**

**[TPS\_XMLSPR\_00017] XML Schema production rule: reference property repre-**

lowerMultiplicity%>" **maxOccurs=**"1"**>**

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

5

84 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:element name=**"<%=roleXmlNamePlural%>" **minOccurs=**"<%=

**<xsd:choice minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=upperMultiplicity%>"**> <xsd:element name=**"<%=roleXmlName%>"**>**

**<xsd:extension base=**"AR:REF"**>**

**<xsd:attribute name=**"DEST" **type=**"<%=

SUBTYPE-ENUM" **use=**"required"**/>**

typeXmlNsPrefix%>:<%=typeXmlName%>--

+theB

**:D**

<span id="page-83-0"></span>**4.5.1 Create reference property representation (1)**

**<xsd:complexType>**

**sentation with role wrapper element** d

**Precondition** xml.roleWrapperElement=true

**Applies to** Property

**Target pattern**

4

• An XML element that wraps several XML elements of the same XML name. The name of the wrapper is defined by the xml.namePlural of the property. Please note the default xml.namePlural

• An XML element that represents the reference itself. The name of this element is defined by the xml.name of the property. Please note the default xml.name is defined by the default singular XML name appended by by "-REF", "-TREF" (see [\[TPS\\_XMLSPR\\_00043\]](#page-36-3) and [\[TPS\\_XMLSPR\\_00045\]](#page-40-3)).

**<xsd:choice minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:extension base=**"AR:REF"**>**

ENUM" **use=**"required"**/>**

**<xsd:attribute name=**"DEST" **type=**"B--SUBTYPES-

is defined by the default singular XML name appended by "-REFS", "-TREFS" (see

**Description** The following XML elements represent a property (if aggregation=none):

**example <xsd:element name=**"THE-B-REFS" **> <xsd:complexType>**

**XML schema**

**XML instance**

c

**example <...>**

[\[TPS\\_XMLSPR\\_00043\]](#page-36-3) and [\[TPS\\_XMLSPR\\_00045\]](#page-40-3)).

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element> </xsd:choice> </xsd:complexType>**

**</xsd:element>**

**<THE-B-REFS>**

**</THE-B-REFS>**

**</...>**

**<xsd:element name=**"THE-B-REF"**>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**<THE-B-REF DEST=**"B-1"**>**instance1**</THE-B-REF> <THE-B-REF DEST=**"B-2"**>**instance2**</THE-B-REF>**

85 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-85-0"></span>**4.5.2 Create reference property representation (0)**

**sentation without role wrapper element** d

**Precondition** xml.roleWrapperElement=false

**Applies to** Property

**Target pattern**

**XML schema**

**XML instance**

will not occur.

c

**example <...>**

**[TPS\_XMLSPR\_00018] XML Schema production rule: reference property repre-**

**minOccurs=**"<%=lowerMultiplicity%>" **maxOccurs=**"<%=

**type=**"<%=typeXmlNsPrefix%>:<%=typeXmlName%>--SUBTYPES

**<xsd:element name=**"<%=roleXmlName%>"

**<xsd:extension base=**"AR:REF"**> <xsd:attribute name=**"DEST"

-ENUM" **use=**"required"**/>**

**Description** An XML element represents the reference. The name of this element is defined by the xml.name of

the property. Please note the default xml.name is defined by the default singular XML name appended by "-REF", "-TREF" (see [\[TPS\\_XMLSPR\\_00043\]](#page-36-3) and [\[TPS\\_XMLSPR\\_00045\]](#page-40-3)).

**type=**"B--SUBTYPES-ENUM" **use=**"required"**/>**

upperMultiplicity%>"**>**

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**example <xsd:element name=**"THE-B-REF" **type=**"AR:REF"

**<xsd:simpleContent>**

**</xsd:extension> </xsd:simpleContent>**

**minOccurs=**"0" **maxOccurs=**"unbounded"**>**

**<xsd:extension base=**"AR:REF"**> <xsd:attribute name=**"DEST"

**<THE-B-REF DEST=**"B-1"**>**instance1**</THE-B-REF> <THE-B-REF DEST=**"B-2"**>**instance2**</THE-B-REF>**

Remark: If the transformations specified in [TPS\_GST\_00351] are applied, this pattern

86 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**<xsd:complexType>**

**</xsd:complexType>**

**<xsd:complexType>**

**</xsd:complexType>**

**</xsd:element>**

**</...>**

**</xsd:element>**

<span id="page-86-0"></span>**4.5.3 Create a reference to attributes in foreign namespaces**

**foreign namespaces** d

**Applies to** Property

**Target pattern**

**XML schema**

**XML instance**

c

**Precondition** xml.attributeRef=true

**example <ADMIN-DATA>**

**[TPS\_XMLSPR\_00027] XML Schema production rule: reference to attributes in**

**<xsd:attribute ref=**"<%=nsPrefix%>:<%=xmlName%>"**/>**

**<xsd:attribute ref=**"xml:space" **use=**"required"**>**

name of the reference is defined by the xml.name of the property concatenated after the namespace

**<xsd:documentation>**This attrbute is used to signal an

that in that element, white space should be preserved

It is defined according to xml:space as declared by

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**WhitespaceControlled** + xmlSpace: XmlSpaceEnum

**Figure 4.18: UML example - Create a reference to attributes in foreign namespaces**

87 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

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

<span id="page-87-0"></span>**5 AUTOSAR XML schema compliance**

Schema are not valid in a conforming XML Schema.

in a conforming XML Schema

AUTOSAR XML Schemas must be equivalent to those generated by the AUTOSAR XML Schema production rules specified in this document. Equivalence means that:

• XML documents that are valid under the AUTOSAR XML Schema would be valid

• and that those XML documents that are not valid under the AUTOSAR XML

88 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-88-0"></span>**A Change history of AUTOSAR traceable items**

**TPS**

item IDs is shown in table below.

**Previous ID Effective ID**

TR\_APRXML\_00000 TPS\_XMLSPR\_00000 TR\_APRXML\_00001 TPS\_XMLSPR\_00001 TR\_APRXML\_00002 TPS\_XMLSPR\_00002 TR\_APRXML\_00003 TPS\_XMLSPR\_00003 TR\_APRXML\_00005 TPS\_XMLSPR\_00005 TR\_APRXML\_00006 TPS\_XMLSPR\_00006 TR\_APRXML\_00007 TPS\_XMLSPR\_00007 TR\_APRXML\_00008 TPS\_XMLSPR\_00008 TR\_APRXML\_00009 TPS\_XMLSPR\_00009 TR\_APRXML\_00010 TPS\_XMLSPR\_00010 TR\_APRXML\_00011 TPS\_XMLSPR\_00011 TR\_APRXML\_00012 TPS\_XMLSPR\_00012 TR\_APRXML\_00013 TPS\_XMLSPR\_00013 TR\_APRXML\_00014 TPS\_XMLSPR\_00014 TR\_APRXML\_00015 TPS\_XMLSPR\_00015 TR\_APRXML\_00016 TPS\_XMLSPR\_00016 TR\_APRXML\_00017 TPS\_XMLSPR\_00017 TR\_APRXML\_00018 TPS\_XMLSPR\_00018 TR\_APRXML\_00019 TPS\_XMLSPR\_00019 TR\_APRXML\_00022 TPS\_XMLSPR\_00022 TR\_APRXML\_00023 TPS\_XMLSPR\_00023 TR\_APRXML\_00024 TPS\_XMLSPR\_00024 TR\_APRXML\_00025 TPS\_XMLSPR\_00025 TR\_APRXML\_00026 TPS\_XMLSPR\_00026 TR\_APRXML\_00027 TPS\_XMLSPR\_00027 TR\_APRXML\_00028 TPS\_XMLSPR\_00028 TR\_APRXML\_00029 TPS\_XMLSPR\_00029 TR\_APRXML\_00030 TPS\_XMLSPR\_00030 TR\_APRXML\_00031 TPS\_XMLSPR\_00031 TR\_APRXML\_00032 TPS\_XMLSPR\_00032

<span id="page-88-1"></span>**A.1 Specification Item Mapping: Document migration from TR to**

In the course of the migration of this document from a Technical Report (TR) to a Template Specification (TPS) the specification item IDs were changed from TR\_APRXML\_XXXXX to TPS\_XMLSPR\_XXXXX. The exact mapping of specification

5

89 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

4

**Table A.1: Specification Item Mapping: Document migration from TR to TPS**

<span id="page-89-0"></span>**A.2 Traceable item history of this document according to AU-**

90 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**Previous ID Effective ID**

**TOSAR Release R24-11**

none

none

none

<span id="page-89-1"></span>**A.2.1 Added Specification Items in R24-11**

<span id="page-89-2"></span>**A.2.2 Changed Specification Items in R24-11**

<span id="page-89-3"></span>**A.2.3 Deleted Specification Items in R24-11**

TR\_APRXML\_00033 TPS\_XMLSPR\_00033 TR\_APRXML\_00034 TPS\_XMLSPR\_00034 TR\_APRXML\_00035 TPS\_XMLSPR\_00035 TR\_APRXML\_00036 TPS\_XMLSPR\_00036 TR\_APRXML\_00037 TPS\_XMLSPR\_00037 TR\_APRXML\_00038 TPS\_XMLSPR\_00038 TR\_APRXML\_00039 TPS\_XMLSPR\_00039 TR\_APRXML\_00040 TPS\_XMLSPR\_00040 TR\_APRXML\_00041 TPS\_XMLSPR\_00041 TR\_APRXML\_00042 TPS\_XMLSPR\_00042 TR\_APRXML\_00043 TPS\_XMLSPR\_00043 TR\_APRXML\_00044 TPS\_XMLSPR\_00044 TR\_APRXML\_00045 TPS\_XMLSPR\_00045 TR\_APRXML\_00046 TPS\_XMLSPR\_00046 TR\_APRXML\_00047 TPS\_XMLSPR\_00047 TR\_APRXML\_00054 TPS\_XMLSPR\_00054

<span id="page-90-0"></span>**A.3 Traceable item history of this document according to AU-**

**Table A.2: Added Specification Items in R23-11**

<span id="page-90-4"></span>**A.4 Traceable item history of this document according to AU-**

**TOSAR Release R23-11**

**Number Heading**

none

none

none

<span id="page-90-1"></span>**A.3.1 Added Specification Items in R23-11**

<span id="page-90-2"></span>**A.3.2 Changed Specification Items in R23-11**

<span id="page-90-3"></span>**A.3.3 Deleted Specification Items in R23-11**

**TOSAR Release R22-11**

<span id="page-90-5"></span>**A.4.1 Added Specification Items in R22-11**

<span id="page-90-6"></span>**A.4.2 Changed Specification Items in R22-11**

[\[TPS\\_XMLSPR\\_00001\]](#page-46-1) XML Schema production rule: xsd:group

[\[TPS\\_XMLSPR\\_00002\]](#page-48-1) XML Schema production rule: xsd:attributeGroup [\[TPS\\_XMLSPR\\_00003\]](#page-49-1) XML Schema production rule: xsd:complexType

[\[TPS\\_XMLSPR\\_00025\]](#page-52-3) XML Schema production rule: enumeration of subtypes

[\[TPS\\_XMLSPR\\_00024\]](#page-50-1) XML Schema production rule: xsd:complexType with simple content

**Table A.3: Changed Specification Items in R22-11**

91 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

**Number Heading**

[\[TPS\\_XMLSPR\\_00057\]](#page-28-1) Constraints on tags applied to properties [\[TPS\\_XMLSPR\\_00058\]](#page-29-2) Constraints on tags applied to classes

[\[TPS\\_XMLSPR\\_00059\]](#page-30-0) Constraints on values of xml.\*Element tagged values

<span id="page-91-0"></span>**A.4.3 Deleted Specification Items in R22-11**

**TOSAR Release R21-11**

<span id="page-91-2"></span>**A.5.1 Added Specification Items in R21-11**

<span id="page-91-3"></span>**A.5.2 Changed Specification Items in R21-11**

[\[TPS\\_XMLSPR\\_00028\]](#page-21-3) Optional XML elements

<span id="page-91-4"></span>**A.5.3 Deleted Specification Items in R21-11**

[\[TPS\\_XMLSPR\\_00026\]](#page-53-1) XML Schema production rule: custom simple type

[\[TPS\\_XMLSPR\\_00044\]](#page-36-4) XML Configuration of instance references

**Number Heading**

<span id="page-91-1"></span>**A.5 Traceable item history of this document according to AU-**

**Table A.4: Changed Specification Items in R21-11**

92 of 92 Document ID 122: AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

none

none

none