1 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**Document Title** XML Schema Production

Rules

**Document Change History**

Editorial changes

Renamed Document

chapter 7

traceability

namespace

(Table 4-2)

Removed chapter "6 XML

description production rules" Removed section about XML description conformance from

minor corrections / clarifications /

Formal adaptations concerning

Minor corrections concerning XML

 Added tabular overview of default configuration of schema generator

 Removed references to "Template UML Profile and Modeling Guide"

Changed chapter 4.2.4.1

editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 122

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Formal adaptations concerning

Harmonized naming proposal for

mechanism regarding primitive

Added description of tag default

stereotpe (chapter 4.2.3.1) Enhanced description of tag 'xml.xsd.customType'

types has been revised

Legal disclaimer revised

Legal disclaimer revised

extended

Initial Release

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

Updated instanceRef references

Only absolute paths allowed

 Destination type of references Version info in namespace Legal disclaimer revised

Naming of instanceRef

Modeling and handling of primitive

 Inheritance information is visible in schema now for all superclasses, also for empty abstract classes Variant Handling is handled in Generic Structure Template

Updated XML Persistence

types with attributes

AUTOSAR\_TR\_InteroperabilityOfAu

configuration for association without

traceability

tosarTools

arxml files with

2 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

4 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

1 [Introduction..........................................................................................................](#page-5-0) 6 2 Requirements tracing [..........................................................................................](#page-8-0) 9 3 XML Schema design principles [.........................................................................](#page-9-0) 10

3.1 [Notes on UML2.0 semantics of the AUTOSAR meta-model](#page-9-1) ...................... 10 3.1.1 [Representation of association \(aggregation = composite\)](#page-9-2) .................. 10 3.1.2 [Representation of attribute \(aggregation = composite\)](#page-10-0) ....................... 11 3.1.3 [Representation of associations \(aggregation = none\).........................](#page-10-1) 11 3.1.4 [Representation of attributes \(aggregation = none\)..............................](#page-11-0) 12 3.2 Notes on use of W3C XML schema [...........................................................](#page-12-0) 13 3.3 [Handling inheritance...................................................................................](#page-13-0) 14 3.4 [Generic approach.......................................................................................](#page-13-1) 14 3.5 [XML element versus attribute.....................................................................](#page-13-2) 14 3.6 XML names [................................................................................................](#page-13-3) 14 3.7 Order of XML-elements [..............................................................................](#page-15-0) 16 3.7.1 [Order of xml elements.........................................................................](#page-15-1) 16 3.7.2 [Order of xml elements of derived uml:properties.................................](#page-15-2) 16 3.8 [Linking........................................................................................................](#page-18-0) 19 3.9 [Transmitting incomplete Data.....................................................................](#page-18-1) 19 3.10 [Identification of XML schema version in XML descriptions.........................](#page-18-2) 19

4 [Configuration of XML schema production..........................................................](#page-19-0) 20

5 XML Schema production rules [..........................................................................](#page-35-0) 36

5.1 [Create model representation......................................................................](#page-35-1) 36 5.1.1 Create xsd:schema [.............................................................................](#page-36-0) 37 5.2 Create class representation [.......................................................................](#page-37-0) 38 5.2.1 [Create xsd:group.................................................................................](#page-38-0) 39 5.2.2 [Create xsd:attributeGroup...................................................................](#page-39-0) 40 5.2.3 Create xsd:complexType [....................................................................](#page-40-0) 41 5.2.4 [Create xsd:complexType with simple content](#page-42-0) ..................................... 43 5.2.5 Create global xsd:element [..................................................................](#page-43-0) 44 5.2.6 Create enumeration of subtypes [.........................................................](#page-44-0) 45 5.2.7 [Create reference to XML predefined data type](#page-44-1) ................................... 45 5.2.8 [Create a custom simple type...............................................................](#page-45-0) 46 5.2.9 [Create xsd:simpleType for enumeration](#page-46-0) ............................................. 47 5.3 [Create composite property representation \(mapping to XML attributes\)](#page-47-0) .... 48 5.3.1 [Create xsd:attribute.............................................................................](#page-47-1) 48 5.4 [Create composite property representation \(mapping to XML elements\)](#page-48-0) .... 49

4.1 Tailoring schema production [......................................................................](#page-19-1) 20 4.1.1 Overview [.............................................................................................](#page-19-2) 20 4.1.2 Constraints on tags [.............................................................................](#page-22-0) 23 4.2 [Default configuration of XML schema production.......................................](#page-25-0) 26 4.2.1 [Configuration of multiplicities...............................................................](#page-26-0) 27 4.2.2 [Mapping configuration for properties...................................................](#page-26-1) 27 4.2.3 [Mapping configuration for references..................................................](#page-29-0) 30 4.2.4 [Stereotypes applied to classes............................................................](#page-33-0) 34

**Table of Contents**

5.4.1 [Create composite property representation \(1111\)...............................](#page-50-0) 51 5.4.2 [Create composite property representation \(1101\)...............................](#page-53-0) 54 5.4.3 [Create composite property representation \(1100\)...............................](#page-54-0) 55 5.4.4 [Create composite property representation \(1011\)...............................](#page-56-0) 57 5.4.5 [Create composite property representation \(1001\)...............................](#page-58-0) 59 5.4.6 [Create composite property representation \(0111\)...............................](#page-60-0) 61 5.4.7 [Create composite property representation \(0101\)...............................](#page-62-0) 63 5.4.8 [Create composite property representation \(0100\)...............................](#page-63-0) 64 5.4.9 [Create composite property representation \(0011\)...............................](#page-65-0) 66 5.4.10 [Create composite property representation \(0001\)...............................](#page-66-0) 67 5.4.11 [Create composite property representation \(0000\)...............................](#page-67-0) 68 5.5 Create reference representation [................................................................](#page-68-0) 69 5.5.1 [Create reference property representation \(1\)......................................](#page-69-0) 70 5.5.2 [Create reference property representation \(0\)......................................](#page-70-0) 71 5.5.3 [Create a reference to attributes in foreign namespaces......................](#page-71-0) 72

6 AUTOSAR XML Schema compliance [...............................................................](#page-73-0) 74 7 References [........................................................................................................](#page-74-0) 75

7.1 [Normative references to AUTOSAR documents](#page-74-1) ........................................ 75 7.2 [Normative references to external documents.............................................](#page-74-2) 75 7.3 Other references [........................................................................................](#page-75-0) 76

A Specification Item History [..................................................................................](#page-76-0) 77

5 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

6 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

The AUTOSAR meta-model describes all information entities which can be used to describe an AUTOSAR system. XML is chosen as a basis for the exchange of formal

AUTOSAR meta-model [\[3\].](#page-74-4) Using the production rules a new XML schema can be

The XML schema production rules defined in this document exceed the configuration

descriptions of AUTOSAR systems. This document describes how a W3C XML schema specificatio[n\[8\]](#page-74-3) compliant XML schema can be compiled out of the

possibilities of comparable approaches like XMI [\[5\]\[6\]](#page-74-5) and enables the generic reproduction of a wide range of existing XML schemas out of well-structured UML

[Figure 1-1](#page-6-0) describes the XML schema production rules in the overall context. The meta-levels of the AUTOSAR modeling approach are described on the left side of the

The **AUTOSAR meta-model** [\[3\]](#page-74-4) is a UML2.0 [\[14\]](#page-75-1) model that defines the

 An **AUTOSAR model** is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is

The meta-levels of the XML language are described on the right side of [Figure 1-1:](#page-6-0) The **W3C XML schema specification** [\[8\]](#page-74-3) defines how a W3C XML schema

The **AUTOSAR XML schema** is a W3C XML schema that defines the

 An **AUTOSAR XML description** describes the XML representation of an AUTOSAR model. The AUTOSAR XML description can consist of several fragments (e.g. files). Each individual fragment must validate successfully

language for exchanging AUTOSAR models. This XML schema is derived from the AUTOSAR meta-model by means of the rules defined in this document. The AUTOSAR XML schema defines the AUTOSAR data

representable according to the AUTOSAR meta-model.

 The syntax and semantics of the language **UML2.0** is described on the metameta-level (M3). The **AUTOSAR template profile** [\[3\]](#page-74-4) defines, which parts of

language for describing AUTOSAR systems. The AUTOSAR meta-model is a graphical representation of a template. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes and OCL [\[16\]](#page-75-2) (object constraint language) are used for defining specific semantics and

models. The numbers in brackets you can find in this specification identify

UML2.0 are allowed to be used in the AUTOSAR meta-model.

generated automatically whenever the meta-model is updated.

<span id="page-5-0"></span>**1 Introduction**

specification items.

constraints.

can be defined.

exchange format.

against the AUTOSAR XML schema.

image:

7 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

production rules. Some examples are taken out of the AUTOSAR meta-model and

**Figure 1-1: Context of XML schema production rules**

 Chapter [1](#page-5-0) (this chapter) describes the XML schema production rules in the overall context of the AUTOSAR meta-model and the XML language. Chapter [2](#page-8-0) traces the requirements on the XML schema production rules to

 Chapter [3](#page-9-0) describes the XML schema design principles. Some notes on the UML2.0 semantics of associations, attributes, references and properties are given first, followed by a discussion on the basic principles including aspects such as names of XML elements, transmitting incomplete data, linking, etc.

parameterized by means of tagged values. Additionally a default configuration for mapping the AUTOSAR meta-model to the AUTOSAR XML schema is

Chapter [4](#page-19-0) describes how the XML schema production rules can be

Chapter [5](#page-35-0) describes the schema production rules in more detail. The

**Note:** This document contains examples for illustration of the XML schema

relationship between the rules is illustrated graphically.

specification items and chapter in this document.

This document describes how the AUTOSAR meta-model is mapped to the AUTOSAR XML schema by means of the **XML schema production rules**.

described in the **ARXML Serialization Rules** [\[20\].](#page-74-6)

<span id="page-6-0"></span>This document is structured as follows:

given.

The mapping between AUTOSAR User Models and AUTOSAR XML Descriptions is

8 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

simplified for better readability. Therefore these examples might not be in sync with

the latest version of the AUTOSAR meta-model.

> Not yet covered, planned for AUTOSAR

phase 2

[3.8,](#page-18-0) [0](#page-67-1)

[4.2](#page-25-0)

9 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-8-0"></span>**2 Requirements tracing**

[ATI0019] AUTOSAR XML schema SHALL support description of

[ATI0021] AUTOSAR SHOULD provide for upward compatibility

[ATI0023] AUTOSAR XML schema SHALL allow for flexible

[ATI0020] AUTOSAR XML schema SHALL be based on proven XML design concepts [3,](#page-9-0) [4](#page-19-0)

distribution of XML descriptions over several XML files and referencing

AUTOSAR meta-model [3.2,](#page-12-0) [4.2](#page-25-0)

[ATI0027] AUTOSAR XML schema MAY use XML namespace [3,](#page-9-0) [4,](#page-19-0) [5](#page-35-0)

validation [4,](#page-19-3) [5](#page-35-0)

information of the meta-model it was generated from [3.10](#page-18-2)

mechanism Not yet covered.

mapping to meta-model instances [3.2,](#page-12-0) [4,](#page-19-0) [5](#page-35-0)

compatibility of existing XML descriptions in case on minor changes in

[ATI0025] AUTOSAR XML schema SHALL be consistent with the

[ATI0028] AUTOSAR XML schema SHALL support strict XML

[ATI0029] AUTOSAR XML schema SHALL contain the version

[ATI0031] AUTOSAR XML schema SHOULD provide extension

[ATI0032] AUTOSAR XML schema SHALL support unambiguous

[ATI0030] AUTOSAR XML schema SHALL ensure upwards

covered in this document.

detection

between them

the meta-model

The following table lists the requirements on the AUTOSAR XML schema and the AUTOSAR meta-model which are relevant for the AUTOSAR data exchange format as defined in [\[2\].](#page-74-7) The column "Satisfied by" depicts where a given requirement is

incomplete models and model fragments [3.9](#page-18-1) and [4,](#page-19-0) [5](#page-35-0)

*Requirement Satisfied by*

10 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-9-0"></span>**3 XML Schema design principles**

concentrate on classes and properties.

<span id="page-9-1"></span>and linking.

This chapter first describes some notes on XML schema and on UML2.0 semantics of the AUTOSAR meta-model and then gives a brief description on some basic principles, which include a short description of XML names, order of XML elements

**3.1 Notes on UML2.0 semantics of the AUTOSAR meta-model**

In UML2.0 [\[14\]](#page-75-1) attributes and navigable association ends are represented as

instance of the UML2.0 meta-model (lower part of the diagram).

please refer to the UML2.0 superstructure specification [\[14\].](#page-75-1)

<span id="page-9-2"></span>association end is shown in brackets behind the association.

end that is not navigable is owned by the association.

an attribute (see also next section).

**3.1.1 Representation of association (aggregation = composite)**

properties. Since the AUTOSAR Template Profile only supports associations with two association ends, attributes and associations can be considered as equivalent for the XML schema production rules. Therefore the XML schema production rules can

The following four sections give more information on the UML2.0 semantics of these concepts. Each chapter contains a diagram which shows the concept in the UML graphical notation (upper half of the diagram) and how it is represented as an

Please note that in UML2.0 compositions and references are both described by means of associations. The only difference is the value of the attribute "aggregation" of the association ends. For a more detailed description of the UML2.0 semantics

In the following sections the value of the attribute "aggregation" of the navigable

[Figure 3-1](#page-10-2) depicts how a composite association is represented by means of

instances of the UML2.0 meta-model. The association end 'theC' is navigable from class A and is represented as a property that is owned by class 'A'. The association

The information represented by the anonymous association and the not navigable property is not relevant for the schema production rules: From the point of view of schema production rules there is not difference between composite association and

**C**

«metaclass» **:Class** name = C

+type

«metaclass» **:Property** aggregation = composite upper = unbounded lower = 0 name = theC

+ownedAttribute

11 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

represented by means of instances of the UML2.0 meta-model. The association end 'theB' is navigable from class D and is represented as a property that is owned by

**Figure 3-2: Representation of attribute (aggregation = composite)**

[Figure 3-3](#page-11-1) depicts how a reference (association with aggregation = none) is

<span id="page-10-3"></span><span id="page-10-1"></span>**3.1.3 Representation of associations (aggregation = none)**

**Figure 3-1: Representation of association (aggregation = composite)**

[Figure 3-2](#page-10-3) depicts how an attribute is represented by means of instances of the UML2.0 meta-model. The attribute 'theC' is represented as a property that is owned

<span id="page-10-2"></span><span id="page-10-0"></span>**3.1.2 Representation of attribute (aggregation = composite)**

**A** + theC: C [0..\*]

> «metaclass» **:Class** name = A

by class 'A'.

class 'D'.

> «metaclass» **:Class** name = B

+type

0..\* +theB

> «metaclass» **:Property** name = theB lower = 0 upper = unbounded aggregation = none

+memberEnd

+ownedAttribute

12 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

The information represented by the anonymous association and the not navigable property is not relevant for the schema production rules. From the point of view of the schema production rules *there is no difference between a reference and an attribute with aggregation=none* (see also next section). However, the AUTOSAR meta-model allows stereotypes for references. The special semantics are handled separately as

**D B**

«metaclass» **:Association** name =

**Figure 3-3: Representation of association (aggregation = none)**

[Figure 3-4](#page-12-1) depicts how an attribute with aggregation = none is represented by means

A property with 'aggregation = none' is represented by a "\*" in the UML2.0

aggregation=composite are allowed. However, the XML schema production rules cover those attributes since they do not add complexity: For the XML schema production rules attributes with aggregation=none (described in this section) are equivalent to associations with aggregation=none (described in

of instances of the UML2.0 meta-model. The attribute 'theB' is represented as a

According to the AUTOSAR Template Profile only attributes with

described in section [4.2.3.](#page-29-0)

«metaclass» **:Class** name = D

+type

«metaclass» **:Property** aggregation = none lower = 0 upper = 1 name =

property that is owned by class 'D'.

section [3.1.3\)](#page-10-1).

**Notes:**

+ownedEnd

<span id="page-11-1"></span><span id="page-11-0"></span>**3.1.4 Representation of attributes (aggregation = none)**

graphical representation (attribute: theB: B\*[0..\*]).

+memberEnd

13 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

E.g.: The XML element ATOMIC-SOFTWARE-COMPONENT-TYPE always represents

content that is described by the class AtomicSoftwareComponentType.

**Figure 3-4: Representation of attribute (aggregation = none)**

A W3C XML schema provides means by which a validating XML parser can validate

whether additional XML attributes or XML elements that are not allowed are

<span id="page-12-1"></span><span id="page-12-0"></span>**3.2 Notes on use of W3C XML schema**

AUTOSAR XML description and

This also holds for incomplete XML descriptions.

XML validation can determine e.g.

used,

constraints.

unambiguous. In other words:

model.

the syntax and some of the semantics of an XML description.

or whether some values fit to a given regular expression.

Although some checking can be done, it is impossible to rely solely on XML validation to verify that the represented model satisfies all of a model's semantic

[TPS\_XMLSPR\_00054] W3C XML Schema Version 1.0 ⌈ The AUTOSAR XML Schema conforms to the W3C XML Schema Version 1.0 (see Chapter [7.2\)](#page-74-2).⌋ ()

The schema production rules described in this document make sure that for each

representation in the AUTOSAR XML schema exists. Additionally, they make sure that the mapping between the AUTOSAR meta-model and the AUTOSAR schema is

An instance of the AUTOSAR meta-model maps unambiguously to an

 An AUTOSAR XML description that is valid with respect to the AUTOSAR XML schema maps unambiguously to an instance of the AUTOSAR meta-

class, attribute and association represented in the AUTOSAR meta-model a

whether required XML elements are available,

14 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[TPS\_XMLSPR\_00029] Inheritance in the AUTOSAR XML Schema ⌈ Inheritance in the AUTOSAR meta-model is mapped to XML schema by the following mechanisms: For each class in the AUTOSAR meta-model groups are created which

that are directly defined by the class. Classes without properties with

first. The group representing the class itself is referenced last.

This concept allows for using polymorphism on XML level: The most general properties can always be found at the beginning of an XML-element. The more

<span id="page-13-1"></span>Additionally properties that are directly defined by a class are grouped together. (See section [3.7](#page-15-0) for more details on the order of XML-elements and groups).

The AUTOSAR schema production rules exceed the configuration possibilities of comparable approaches like XMI. This enables the generic reproduction of a wide

In accordance to the MSR-TR-CAP the schema production rules map all content related information to XML elements. This default rule can be overwritten by assigning the tagged value 'xml.attribute=true' to the respective property. If

'xml.attribute=true' then the property is translated to an XML-attribute. (See [4.1.2.1](#page-22-1)

[TPS\_XMLSPR\_00030] XML Names ⌈ All XML-elements, XML-attributes, XMLgroups and XML-types used in the AUTOSAR XML schema are written in upper-case letters. In order to increase the readability of the XML names, hyphens are inserted in

This document refers to a name that is translated as described in this section as a

<span id="page-13-2"></span>range of existing XML formats such as MSR-SW [\[12\]](#page-74-8) and XHTML [\[13\].](#page-74-9)

xml.attribute=false will result in empty groups.

specific properties are appended at the end of a description.

contain the XML-elements and XML-attributes that represent the properties

 Additionally an xsd:complexType representing the full content of the concrete class is created. The structure of this xsd:complexType is defined by referencing the group that defines the properties of the class itself and the xsd:groups that define the properties of the super-classes. The group representing the most general class (root of inheritance tree) is referenced

<span id="page-13-0"></span>**3.3 Handling inheritance**

**3.4 Generic approach**

**3.5 XML element versus attribute**

<span id="page-13-3"></span>for more details on this tagged value).

the XML names which separate parts of the names.

**3.6 XML names**

**XML-name**.

⌋ ()

15 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

The following table shows some examples of translations from meta-model names to

Non-alphanumeric characters SHALL not be used in UML names.

whenever an uppercase letter or digit is found.

single uppercase letters and join adjacent digits.

[Test, E, C, U, Class, 1, 2, A, D, C] -> [Test, E, C, U, Class, 1, 2, A, DC] -> [Test, E, C, U, Class, 1, 2, ADC] -> [Test, E, C, U, Class, 12, ADC] -> [Test, E, CU, Class, 12, ADC] -> [Test, ECU, Class, 12, ADC] 4. Convert all tokens to uppercase:

E.g.: [TEST, ECU, CLASS, 12, ADC] 5. Concatenate the tokens using a hyphen: E.g.: TEST-ECU-CLASS-12-ADC

the last character of the value SHALL be alphanumeric.

*Name in AUTOSAR meta-model XML name*

Min MIN

appending an "S" to the singular XML-name.

names used in the XML schema:

characters exist, raise an error.

names:

E.g.:

⌋ (ATI0032)

⌋ (ATI0032)

element.

Formally, the following algorithm describes the translation of the UML names to XML

1. Remove all non-alphanumeric characters from the UML name. If such

2. Split up the UML name from left to right into tokens. A new token starts

3. Iterate through the list, beginning from the last element and join adjacent

If the default mapping is not suitable, the XML name can be explicitly defined by specifying the tagged value 'xml.name' for the corresponding UML model element. In

[TPS\_XMLSPR\_00031] XML Name Plurals ⌈ A plural XML-name is created by

If this rule is not suitable, then the plural XML-name can be explicitly defined by specifying the tagged value 'xml.namePlural' for the corresponding UML model

**Examples: XML names of elements, types, groups and attributes**

SystemConstraintTemplate SYSTEM-CONSTRAINT-TEMPLATE

ECUResourceTemplate ECU-RESOURCE-TEMPLATE HardwarePowerMode HARDWARE-POWER-MODE

characters and hyphens SHALL be used as the value of xml.name, and the first and

this case, the value of xml.name SHALL NOT be empty, only alphanumeric

E.g.: TestECUClass12ADC -> [Test, E, C, U, Class, 1, 2, A, D, C]

16 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

TestECUClass12ADC TEST-ECU-CLASS-12-ADC

In order to decrease the complexity and to improve the performance of tools that read AUTOSAR XML descriptions a predictable order of XML-elements is defined. Additionally the order of XML-elements improves the human readability of XML

[TPS\_XMLSPR\_00032] Order of XML elements ⌈ Properties owned by classes in the AUTOSAR meta-model are mapped to XML-elements. By default, the AUTOSAR

This default rule can be overwritten by using the tagged value 'xml.sequenceOffset'.

XML schema defines a certain sequence on XML elements which follows an

If *offsetA* is the offset of elementA and *offsetB* is the offset of elementB then:

Chapter [3.7.1](#page-15-1) described the order of the XML elements without considering

of the properties that are directly defined by a class need to be considered. Additionally the XML-elements defined by the super-classes are relevant.

[TPS\_XMLSPR\_00033] Order of XML elements with Inheritance ⌈ The XML elements that represent XML elements directly owned by a class are grouped

inheritance. In case of inheritance not only the XML elements that are generated out

together and ordered as described in section [3.7.1.](#page-15-1) The groups of XML elements are

The value can be all integers between -999 to 999. The default value of

*offsetA* < *offsetB* => elementA is listed before elementB

<span id="page-15-2"></span>Elements with the same offset are ordered alphabetically.

**3.7.2 Order of xml elements of derived uml:properties**

ordered as described by the pseudo code below:

List directBaseClasses = getDirectBaseClasses(class);

The alphabetical ordering applies to the XML-names.

Hashtable sequenceIndexTable = new Hashtable();

// method setSequenceIndex is invoked recursively void setSequenceIndex(Class class) {

Uuid UUID

<span id="page-15-0"></span>**3.7 Order of XML-elements**

**3.7.1 Order of xml elements**

.

alphabetical ordering<sup>1</sup>

xml.sequenceOffset is 0.

<span id="page-15-1"></span>descriptions.

⌋ ()

// global variables int index = 1;

 1

testECU TEST-ECU MlData1 ML-DATA-1

17 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[Figure 3-5](#page-17-0) shows an **example** of the ordering of XML elements within the XML schema. The numbers next to class Identifiable indicate the sequenceOffset of directly owned properties. The comments indicate the sequence of the groups of

// if class has baseclasses

}

}

 } } ⌋ ()

} // end if

 // inheritance return; } else {

index++;

XML elements.

 If ( !directBaseClasses.isEmpty() ) { // split up set of baseclasses into two groups List classesWithSupertypeIdentifiable =

// sort each group as defined above

// the sequence index is not yet set

List classesWithoutSupertypeIdentifiable =

 sort(classesWithSupertypeIdentifiable); sort(classesWithoutSupertypeIdentifiable);

// for all classes with supertype identifiable do

// for all classes without supertype identifiable do

 // if sequence index is not already set, assign a new one. If (sequenceIndexTable.contains(class)) { // the sequence is already set. This can result from diamond

sequenceIndexTable.put(class, index);

getClassesWithSupertypeIdentifiable(directBaseClasses);

 for (int i=0; i<classesWithSupertypeIdentifiable ; i++) { setSequenceIndex(classesWithSupertypeIdentifiable[i]);

 for (int i=0; i<classesWithoutSupertypeIdentifiable ; i++) { setSequenceIndex(classesWithoutSupertypeIdentifiable[i]);

getClassesWithoutSupertypeIdentifiable(directBaseClasses);

> **PropertyPrototype** + type: Enumeration{Int, Float, Boolean } + defaultValue: String [0..1]

18 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

«atpIdentifiable» *Identifiable*

«atpIdentifiable» *ARElement*

**AtomicSoftwareComponentType**

*ComponentType* {abstract}

{abstract}

4

5

6

+ shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String [0..1] + checksum: String [0..1] + timestamp: DateTime [0..1]

3 2

sequenceOffset

*PropertyEvaluator* {abstract}

elements):

xsd:group for Identifiable:

<xsd:sequence>

 </xsd:sequence> </xsd:group>

xsd:group for PropertyContainer:

<xsd:sequence>

 </xsd:element> </xsd:sequence> </xsd:group>

…

<xsd:group name="PROPERTY-CONTAINER">

<xsd:group name="IDENTIFIABLE">

{abstract}

1

*PropertyContainer* {abstract}

*PortPrototype*

0..\*

+component +ports

**Figure 3-5: Order of XML elements**

<span id="page-17-0"></span>First the attributes from Identifiable are mapped to the XML schema. After that

An xsd:group is created for all classes. The XML elements in each xsd:group are ordered as defined in section [3.7.1](#page-15-1) (in this example all properties are mapped to XML

<xsd:element name="SHORT-NAME" type="AR:IDENTIFIER"/>

have a sequenceOffset=0 and are sorted in alphabetical order.

<xsd:element name="LONG-NAME" type="xsd:string" minOccurs="0"/>

 <xsd:element name="CATEGORY" type="xsd:string" minOccurs="0"/> <xsd:element name="CHECKSUM" type=" xsd:string " minOccurs="0"/> <xsd:element name="TIMESTAMP " type=" xsd:string " minOccurs="0"/> <xsd:element name="UUID" type=" xsd:string " minOccurs="0"/>

LONG-NAME is listed first because it has the smallest sequenceOffset (-120). It is followed by SHORT-NAME (sequenceOffset=-100). All other properties

<xsd:element name="PROPERTIES" minOccurs="0" maxOccurs="unbounded" >

the properties from PropertyContainer, PropertyEvaluator, ARElement,

ComponentType and AtomicSoftwareComponentType are mapped.

{abstract}

0..\* +properties

19 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

xsd:group for ComponentType:

<xsd:sequence>

 </xsd:element> </xsd:sequence> </xsd:group>

are composed together in the following order:

mixed="false"> <xsd:sequence>

 </xsd:sequence> </xsd:complexType>

<…-REF> or <…-TREF>. ⌋ (ATI0023)

<span id="page-18-1"></span>refer to Generic Structure Template [\[19\].](#page-74-10)

**3.9 Transmitting incomplete Data**

<span id="page-18-0"></span>**3.8 Linking**

TR\_IOAT\_00035)

(ATI0027, ATI0029)

<span id="page-18-2"></span>AUTOSAR XML schema.

…

<xsd:group name="COMPONENT-TYPE">

 <xsd:group ref="AR:IDENTIFIABLE"/> <xsd:group ref="AR:PROPERTY-CONTAINER"/> <xsd:group ref="AR:PROPERTY-EVALUATOR"/>

 <xsd:group ref="AR:AR-ELEMENT"/> <xsd:group ref="AR:COMPONENT-TYPE"/>

<xsd:element name="PORTS" minOccurs="0" maxOccurs="unbounded" >

According to the rules for order of elements in case of inheritance these xsd:groups

<xsd:group ref="AR:ATOMIC-SOFTWARE-COMPONENT-TYPE"/>

References between meta-classes are represented by XML-elements suffixed with

For more details about the representation of associations in XML descriptions, please

[TPS\_XMLSPR\_00028] Optional XML elements ⌈ In order to allow the exchange of incomplete AUTOSAR descriptions, by default all XML elements are optional.⌋ (

This default rule can be overwritten by marking a meta-model element with the tagged value 'xml.enforceMinimumMultiplicity=true'. In this case the lower value of the multiplicity will be used as minimum occurrence of an XML element in the

**3.10Identification of XML schema version in XML descriptions**

[TPS\_XMLSPR\_00035] XML schema version ⌈ The version of the AUTOSAR release is encoded into the namespace of the AUTOSAR XML schema. The format

of the namespace is defined by http://autosar.org/schema/r<major>.<minor>.⌋

published with AUTOSAR release 4.0 is [http://autosar.org/schema/r4.0.](http://autosar.org/schema/r4.0)

This allows for parallel use of different versions of AUTOSAR XML schema and AUTOSAR XML descriptions. E.g. the namespace of the AUTOSAR XML schema

[TPS\_XMLSPR\_00034] XML Representation of meta-class references ⌈

<xsd:complexType name="ATOMIC-SOFTWARE-COMPONENT-TYPE" abstract="false"

20 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-19-0"></span>**4 Configuration of XML schema production**

**Step1: Configuration of XML schema production**.

mappings are described in chapter [4.2.](#page-25-0)

more details on the schema production rules.

*Default Value*

The intermediate model only uses concepts which are available in EMOF [\[17\].](#page-75-3)

two steps:

<span id="page-19-2"></span>**4.1.1 Overview**

mapping rules in chapter [5.](#page-35-0)

*Type*

*Tag Name Value* 

xml

 2

.attributeRef

xml.enforceMa xMultiplicity

intermediate model<sup>2</sup>

**Step 2: Schema production.**

<span id="page-19-1"></span>**4.1 Tailoring schema production**

In order to reduce the complexity of the mapping rules and to increase the

transparency of the mapping between meta-model classes with their attributes and associations on the one side, and XML-elements on the other side, the mapping rules do not directly operate on the AUTOSAR meta-model. Instead it is translated in

In a first step the AUTOSAR meta-model is translated to a simplified

model is mapped to classes, properties, enumerations, primitive data types and tagged values. If not otherwise mentioned missing tagged values are set to their default value as described in section [4.1.1f](#page-19-2)f. Some more complex

The schema production rules use the intermediate model as input. The rules are parameterized by the tagged values defined in Step 1. See chapter [5](#page-35-0) for

[TPS\_XMLSPR\_00036] Tailoring XML schema production ⌈ The tagged values that can be used for tailoring the mapping rules are described in the following table. The

effect of the different tagged values is shown in the detailed description of the

*Applicable* 

extensionPoint Boolean False Class If set to true, then the class is mapped as it

xml.attribute Boolean False Property If true, serializes the property as an XML

Boolean False Property If true, serializes the property as an XML

Boolean True Property If true, enforce maximum multiplicity;

*to*

<span id="page-19-3"></span>. Content relevant information of the AUTOSAR meta-

*Description*

would have subclasses. This allows for later

adding subclasses without loosing compatibility to older XML descriptions.

attribute. By default all properties are

<xsd:attribute ref="xml:space" >). The namespace is taken from the value of xml.nsPrefix, the value of xml.name must be a valid name in that namespace.

otherwise, it is "unbounded". By default xml.enforceMaxMultiplicity is true.

mapped to XML elements.

attribute reference (e.g.

otherwise, it is "0." In order to allow for transmitting partial information, the minimum multiplicity is not enforced by

the tagged class. This xsd:element can be used as the root element of an instance of the schema. This tag needs to be explicitly defined in the AUTOSAR meta-model. Usually only the meta-class AUTOSAR is represented by a globally defined XML

This tag identifies the xsd:simpleType or xsd:complexType which represents the primitive data type in the meta-model. In contrast to the 'xml.xsd.customType' tag, this tagged value indicates a schema fragment that is predefined within the schema generator. Therefore types tagged by 'xml.mds.type' are not generated into the schema based on the tagged class within

Hence using this tag requires knowledge of the schema generation process it has to be ensured that only types created within the generation process are referenced by this

Provides the name of a schema fragment (element, attribute, group, etc.) that

represents the role or class. If not explicitly defined in the AUTOSAR meta-model, then this value is calculated as explained in

Provides the plural name of a schema fragment (element, attribute, group, etc.) that represents the role or class. If not explicitly defined in the AUTOSAR metamodel, then this value is calculated as

By default all XML-elements are assigned

If this namespace prefix is applied to a package then it is implicitly applied to all owned classes and packages not defining

explained in chapter [3.6.](#page-13-3)

their own namespace.

to the namespace prefix "AR".

Boolean False Property If true, enforce minimum multiplicity;

default.

element.

the model.

chapter [3.6.](#page-13-3)

tag.

stereotype <<primitive>>

Property, Class

Property, Class

Class

Boolean False Class If true, a global xsd:element is created for

21 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

xml.enforceMi nMultiplicity

xml.globalEle

xml.mds.type String Empty Class with

chapter [3.6](#page-13-3)

chapter [3.6](#page-13-3)

String See

xml.nsPrefix String AR Package,

xml.name String See

ment

xml

.namePlural

By default all XML-elements are assigned

http://autosar.org/schema/r<major>.<minor

If the namespace is applied to a package then it is implicitly applied to all owned classes and packages not defining their

representing the properties of a class is

If false, the order of XML elements representing the properties of a class is defined in arbitrary order. Additionally all XML-elements may occur several times.

Please note that the tagged value 'xml.ordered' applies to the full XML representation of the class: All XML-

shows up as an XML-element. If not explicitly defined in the AUTOSAR metamodel, then the default rules as described

shows up as an XML-element. This XML element is usually used to group several role elements or type elements. If not explicitly defined in the AUTOSAR metamodel, then the default rules as described

The sequenceOffset is used to define the order of XML elements representing owned and derived properties. The range of sequenceOffset varies from -999 to 999.

sequenceOffset are created first. Elements which have the same sequenceOffset are ordered alphabetically. If not explicitly defined in the AUTOSAR meta-model, then

elements representing the properties. By default no text is allowed between the

Please note that the tagged value 'xml.text' applies to the full XML representation of the class: Text may be written between all XML-elements, regardless if they are

elements are ordered regardless if they are

to the namespace

own namespace.

inherited or not.

Property If set to true, the xml.name of the role

in chapter [4.2](#page-25-0) are applied.

Property If set to true, the xml.namePlural of the role

in chapter [4.2](#page-25-0) are applied.

The elements with the smallest

the xml.sequenceOffset is set to 0.

properties.

inherited or not.

defined in a fixed order.

>

22 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

xml.nsURI String http://aut

Boolean See

Boolean See

chapter [4.2.2](#page-26-1)

chapter [4.2.2](#page-26-1)

Integer 0 Property,

Generalizati

xml.text Boolean False Class If true, text is allowed between the XML

on

xml.roleEleme

xml.roleWrapp erElement

xml.sequence

Offset

nt

osar.org/ schema/r <major>. <minor>

Package, Class

xml.ordered Boolean True Class If true, the order of XML elements

Property If set to true, the xml.name of the type

in chapter [4.2](#page-25-0) are applied.

Property If set to true, the xml.namePlural of the type

shows up as an XML-element. If not explicitly defined in the AUTOSAR metamodel, then the default rules as described

shows up as an XML-element. The type wrapper wraps several occurrences of the same type. If not explicitly defined in the AUTOSAR, then the default rules as described in chapter [4.2](#page-25-0) are applied.

This tag is applicable to a <<primitive>>. It specifies the name of the xsd:simpleType which represents the primitive type.

Length restriction for defining a custom primitive type based on a string type.

Regular expression, used as restriction for defining a custom primitive type based on a string type. xml.xsd.type must be string.

This tag identifies the xsd:simpleType which represents the primitive data type in the meta-model. The value refers to a W3C XML schema data type. The value of the tagged value shall not contain the namespace of the W3C schema. E.g.: Instead of 'xsd:string' please use 'string'.

the property needs to be preserved. Valid

values are {preserve, default}.

xml.xsd.type must be string.

23 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

xml

.typeElement

xml.typeWrap perElement

xml.xsd .customType

xml.xsd .maxLength

xml.xsd .pattern

xml.xsd .whitespace

<span id="page-22-0"></span>⌋ ()

**4.1.2 Constraints on tags**

Boolean See

Boolean false, see also chapter [4.2.2](#page-26-1)

chapter [4.2.2](#page-26-1)

String Empty Class with

Integer Empty Class with

String Empty Class with

xml.xsd.type String Empty Class with

<span id="page-22-1"></span>constraints are listed in the next two subchapters.

stereotype <<primitive>>

stereotype <<primitive>>

stereotype <<primitive>>

stereotype <<primitive>>

Some tags are not allowed to be used in combination with other tags. These

String Empty Property Flag, whether whitespace in the value of

24 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**4.1.2.1 Constraints on tags applied to properties**

xml.name / xml.namePlural /

primitive data type.

xml.name

xml.roleElement / o xml.roleWrapperElement / o xml.typeElement / o xml.typeWrapperElement / o

xml.namePlural

xml.attribute o o o o / o o

If the tagged value 'xml.attribute' is set to true, then an XML attribute is created for the respective property. The name of the XML attribute is defined by the tagged value 'xml.name'. If the lower value of the multiplicity of the property is bigger than 0 and 'xml.enforceMinMultiplicity' is set to true, then the 'use' of the XML attribute is set

to 'required'. The tagged values 'xml.roleElement', 'xml.roleWrapperElement', 'xml.typeElement', 'xml.typeWrapperElement', 'xml.enforceMaxMultiplicity' and 'xml.sequenceOffset' are ignored if the tagged value 'xml.attribute' is set to 'true'. Please note, that the tagged value 'xml.attribute' is only allowed if the upper

multiplicity of the property is 1 and the type of the property is an enumeration or a

xml.enforceMaxMultiplicity o / xml.enforceMinMultiplicity / xml.sequenceOffset o /

xml.roleElement

xml.roleWrapperElement

xml.typeElement

xml.typeWrapperElement

xml.attribute

xml.enforceMaxMultiplicity

xml.enforceMinMultiplicity

xml.sequenceOffset

*Constraints on tags applied to properties*

**Usage (P=preferred,** 

**A=alternative, H=handle** 

**with care, N=not allowed)**

**used in standard**

25 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**description**

Handle with care: Role Information is missing - might lead to

ambiguous XML schema H MSR

ambiguous XML schema if two roles have the same type H MSR

Handle with care: The resulting pattern will result in

0 0 1 0 Not allowed: typeWrapperElement without typeElement N

**4.1.2.2 Constraints on tags applied to classes**

xml.name

xml.name / o o xml.namePlural / o o xml.ordered / o o xml.text / o o xml.globalElement / o o xml.xsd.type o o o o o / o xml.mds.type o o o o o o /

xml.namePlural

xml.ordered

**4.1.2.3 Constraints on values of xml.\*Element tagged values**

allowed in order to be able to support some MSR-TR-CAP concepts.

xml.text

xml.globalElement

The tagged values 'xml.xsd.type' and 'xml.mds.type' are used to specify a predefined data type which is defined in the W3C XML schema specification or in the Generic Structure Template []. If these tagged values are applied, then all other tagged values

The following table depicts which combinations of values of the xml.\*Element tags are allowed. The column usage defines that a combination is either preferred,

alternative, "handle with care" or not allowed. The first two categories always lead to consistent, unambiguous XML schema. The "handle with care" category describes mapping rules which might lead to invalid XML schema. Those mapping rules are

xml.xsd.type

xml.mds.type

*Constraint on tags applied to classes*

are ignored.

**xml.roleWrapperElement**

**xml.roleElement**

 **xml.typeWrapperElement**

0 0 0 0

0 0 0 1

**xml.typeElement**

**Usage (P=preferred,** 

**A=alternative, H=handle** 

**with care, N=not allowed)**

**used in standard**

XMI2.0, XMI2.1, MSR

26 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**description**

Handle with care: Role Information is missing - might lead to

Handle with care if used with inheritance P

Alternative solution for 0101 if the typeElements need to be

Not allowed: roleWrapperElement without roleElement or typeElement N

1 0 0 1 Preferred for properties with upper multiplicity > 1 P MSR

Alternative mapping for (1001) if the typeElements need to

Alternative solution for properties with inheritance and upper

1 1 1 1 Alternative solution for (1001) A MSR

This chapter describes how the XML schema production rules are configured for mapping the AUTOSAR meta-model to the AUTOSAR XML schema. Tagged values

that are already defined in the AUTOSAR meta-model are not overwritten: The

configuration rules defined in this chapter add missing tagged values. If the resulting combination of tagged values is invalid, an error needs to be indicated. The fault needs to be resolved by editing the tagged values in the AUTOSAR meta-model.

alternative for properties without inheritance and upper

Preferred for properties without inheritance and upper

Preferred for properties with inheritance and upper

0 1 1 0 Not allowed: typeWrapperElement without typeElement N

1 0 1 0 Not allowed: typeWrapperElement without typeElement N

1 1 1 0 Not allowed: typeWrapperElement without typeElement N

<span id="page-25-0"></span>**4.2 Default configuration of XML schema production**

ambiguous descriptions if two roles have the same type H MSR

multiplicity = 1. P XMI1.2

wrapped by a typeWrapperElements. A MSR

be wrapped by a typeWrapperElements. A MSR

multiplicity > 1, handle with care if used with inheritance A MSR

multiplicity > 1 (1001) A MSR

**xml.roleWrapperElement**

**xml.roleElement**

0 0 1 1

0 1 0 0

0 1 0 1

0 1 1 1

1 0 0 0

1 0 1 1

1 1 0 0

1 1 0 1

**xml.typeWrapperElement**

**xml.typeElement**

multiplicity = 1,

{abstract}

**B2** + attB2: String

**B1** + attB1: String

\*

+theB

27 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**Figure 4-1: Example meta-model**

**1. [TPS\_XMLSPR\_00038] XML Configuration of properties (upper multiplicity 1, no subclasses)** ⌈ **Upper multiplicity of property = 1 and type of property** 

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: the type can uniquely be derived from meta-model*

<span id="page-26-2"></span>Five cases are distinguished when configuring the mapping of properties in the

**has no subclasses (see property 'theC' in** [Figure 4-1](#page-26-2)**):**

xml.roleWrapperElement = false

xml.typeWrapperElement = false

xml.roleElement = true

xml.typeElement = false

<span id="page-26-0"></span>**4.2.1 Configuration of multiplicities**

 If 'xml.enforceMinMultiplicity = false', then set 'lower multiplicity' of property to 0. If 'xml.enforceMinMultiplicity = true', then

If 'xml.enforceMaxMultiplicity = false', then

If 'xml.enforceMaxMultiplicity = true', then no changes on 'upper multiplicity' of property.

**4.2.2 Mapping configuration for properties**

no changes on 'lower multiplicity' of property.

set 'upper multiplicity' of property to unbounded.

**A** *B*

following rules:

**C** + attC: String

AUTOSAR meta-model:

+theC 1

<span id="page-26-1"></span>⌋ ()

[TPS\_XMLSPR\_00037] XML Configuration of multiplicities ⌈ The tagged values 'xml.enforceMinMultiplicity' and 'xml.enforceMaxMultiplicity' are set to the default values (see chapter [4.1.1\)](#page-19-2) if not explicitly defined otherwise in the AUTOSAR metamodel. Additionally, the multiplicities of all properties are updated according to the

Note: If the tagged value 'extensionPoint' is used for a class and set to true, then the class is mapped as it would have subclasses. This allows for later adding subclasses without loosing backwards compatibility to older XML descriptions. In this case the "\*Element" tagged values are set according to

**2. [TPS\_XMLSPR\_00039] XML Configuration of properties (upper multiplicity greater than 1, no subclasses)** ⌈ **Upper multiplicity of property > 1 and type** 

*Note: roleWrapperElement is true, no additional wrapper required*

**3. [TPS\_XMLSPR\_00040] XML Configuration of properties (upper multiplicity 1, with subclasses)** ⌈ **Upper multiplicity of property = 1 and type of** 

*Note: upper multiplicity of property = 1, no need for a wrapper*

*Note: upper multiplicity of property = 1, no need for a wrapper*

**4. [TPS\_XMLSPR\_00041] XML Configuration of properties (upper multiplicity greater than 1, with subclasses)** ⌈ **Upper multiplicity of property > 1 and** 

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP* 

*Note: property can be determined by the roleWrapperElement, no need for* 

**type of property has subclasses (see property 'theB' in** [Figure 4-1](#page-26-2)**)**

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper* 

*Note: property can be determined by the roleWrapperElement, no need for* 

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the* 

*typeElement can be chosen. We chose the typeElement since the resulting schema allows for adding subclasses to the type of the property. (see also* 

case 3.⌋ **()**

*required*

**of property has no subclasses**

xml.roleElement = false

xml.typeElement = true

*case 4)* ⌋ **()**

**property has subclasses**

⌋ **()**

xml.roleElement = true

xml.typeElement = true

xml.roleWrapperElement = false

xml.typeWrapperElement = false

xml.roleWrapperElement = true

*an additional roleElement*

*wrapper required* xml.roleElement = false

*an additional roleElement* xml.typeWrapperElement = false

xml.roleWrapperElement = true

28 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

29 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

xml.typeWrapperElement = false

xml.roleWrapperElement = true

xml.typeWrapperElement = false

xml.typeElement = true

⌋ **()**

*required* 

xml.roleElement = true

xml.typeElement = false

the default mappings are not sufficient.

summarized in [Table 4-2.](#page-29-1)

*Note: roleWrapperElement is true, no additional wrapper required*

5. **[TPS\_XMLSPR\_00042] XML Configuration of properties (upper multiplicity greater than 1, primitive type or enum or association)** ⌈ **Upper multiplicity of property > 1 and type of property is primitive or enum or association**

*Note: roleWrapperElement is true, no additional wrapper required* 

*since the MetaModel does not use subclassing for primitives.* ⌋ ()

Tagged values 'xml.\*Element' that are already defined in the AUTOSAR meta-model are not overwritten. Therefore the mapping to XML can individually be configured if

The default settings for the production of the AUTOSAR XML schema are

*Note: If no type information is given, it is not always possible to uniquely map an element in an XML description to an instance of the meta-model.*

*Note: upper multiplicity of property > 1, according to MSR-TR-CAP wrapper*

*Note: the content model of each type which occurs more than once needs to be encapsulated in an XML-element. Either the roleElement or the typeElement can be chosen. For Primitives, we chose the roleElement* 

**Comment**

in dest

in dest

in dest of atpTarget

in dest of atpTarget

in dest of atpTarget

in dest of atpTarget

Subclassing is represented in dest of atpTarget

Subclassing is represented in dest of atpTarget

**XML - Persistencerules**

30 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

Furthermore 'xml.name' of properties representing the navigable association end of

references is set to the default 'xml.name' appended by "-REF" (the default 'xml.name' is defined in chapter [3.6\)](#page-13-3). The 'xml.namePlural' is set to the default

**applicable for Autosar**

**UpperMul Target has Subclass (same as Target is abstract)**

**no** = 1 instanceRef

<span id="page-29-1"></span>**no** > 1 instanceRef

implemention has subclasses

implemention has subclasses

**Type of relation** **xml.Role Wrapper Element**

yes = 1 no Subclass Assoc false true false false {role}Ref yes = 1 no Subclass InstanceRef false true false false {role}Iref yes = 1 no Subclass IsOfType false true false false {role}Tref yes = 1 no Subclass Attr/primitive false true false false {role}

**no** = 1 Subclass Attr/primitive false true false false {role}

yes > 1 no Subclass Assoc true true false false {role}Refs {role}Ref yes > 1 no Subclass InstanceRef true true false false {role}Irefs {role}Iref **no** > 1 no Subclass IsOfType true true false false {role}Trefs {role}Tref

**no** > 1 Subclass Attr/primitive true true false false {role}s {type}

references we basically distinguish the following two cases: **1. Upper multiplicity of reference = 1**

xml.roleElememt = true

xml.typeElement = false

**2. Upper Multiplicity of reference > 1**

xml.roleElememt = true

xml.typeElement = false

<span id="page-29-0"></span>**4.2.3 Mapping configuration for references**

**4.2.3.1 References without stereotypes**

'xml.name' appended by "-REFS". ⌋ ()

**xml.role Element**

Case Default configuration of Schema

yes = 1 no Subclass Aggr false true false false {role} case 1

yes = 1 Subclass Aggr false true false true {role} {type} case 3

yes > 1 no Subclass Aggr true false false true {role}s {type} case 2

> 1 no Subclass Attr/primitive true true false false {role}s {role} case 5 yes > 1 Subclass Aggr true false false true {role}s {type} case 4

**xml.Type Wrapper Element**

yes = 1 Subclass Assoc false true false false {role}Ref Subclassing is represented

yes = 1 Subclass InstanceRef false true false false {role}Iref Subclassing is represented

yes = 1 Subclass IsOfType false true false false {role}Tref Subclassing is represented

yes > 1 Subclass Assoc true true false false {role}Refs {role}Ref Subclassing is represented

yes > 1 Subclass InstanceRef true true false false {role}Irefs {role}Iref Subclassing is represented

**no** > 1 Subclass IsOfType true true false false {role}Trefs {role}Tref Subclassing is represented

InstanceRef false true false true {role}Iref {InstanceRef}

InstanceRef true false false true {role}Irefs {InstanceRef}

**Table 4-2: Overview of XML Schema Production Defaults**

[TPS\_XMLSPR\_00043] XML Configuration of references without stereotype ⌈ For

In addition to the configuration defined in the previous section the following configuration is applied to references (association with aggregation = none).

Xml.RoleWrapperElement = false

xml.typeWrapperElement = false

Xml.RoleWrapperElement = true

xml.typeWrapperElement = false

**xml.type Element**

**xml.namePlural (the wrapperName)**

**xml.name (the inner name)**

derived from the InstanceRef implementation meta class

derived from the InstanceRef implementation meta class

31 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[Figure 4-3](#page-31-0) shows an example of a detailed representation of an instance reference in

The AUTOSAR Template UML Profile requires that all details of instance references

Composite reference between the source of the instance reference and the meta-

o xml.name = xml-name suffixed by "-IREF". Additionally the "\_" is replaced by "--" in order to guarantee the uniqueness of the xml

**4.2.3.2 Instance references**

instanceRef meta-class:

name.

⌋ ()

**Example**

the AUTOSAR meta-model.

are properly modeled in the AUTOSAR meta-model.

o xml.roleElement = true o xml.typeWrapperElement = false o xml.typeElement = false

reference from instanceRef meta-class to the target

o xml.enforceMinMultiplicity = false

o xml.enforceMaxMultiplicity = true o xml.roleWrapperElement = false o xml.roleElement = true o xml.typeElement = false o xml.typeWrapperElement = false

(the reference to the target is mandatory): o xml.enforceMinMultiplicity = true o xml.enforceMaxMultiplicity = true o xml.sequenceOffset = 9999

The following tagged values are applied:

[TPS\_XMLSPR\_00044] XML Configuration of instance references ⌈

class which contains the references to the context(s) and the target: o xml.name = xml-name suffixed by '-IREF' o xml.namePlural = xml-name suffixed by '-IREFS'

(the target is the last element in the list of references)

(references to the contexts may be added later)

references from instanceRef meta-class to contexts. For each context reference:

RootSwCompositionPrototype

\*

Composition:: CompositionSwComponentType

1

+softwareComposition

{redefines atpType}

«isOfType»

SystemTemplate::System + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

{redefines atpBase}

ComponentInSystemInstanceRef SystemTemplate::

0..\* «atpVariation,atpSplitable»

**Figure 4-3: Example of an instanceRef association**

<span id="page-31-0"></span>The following XML snippet shows how this instance reference is represented in the

{redefines atpType}

0..1

+type

+base 0..1

*Components:: SwComponentType*

{subsets atpContextElement}

+contextComposition

«atpVariation»

+rootSoftwareComposition 0..1

SystemTemplate::SystemMapping

+mapping 0..\*

SWmapping::SwcToEcuMapping

+component 1..\*

+swMapping \* «atpVariation»

«instanceRef»

+component 1..\*

XML schema:

mixed="false"> <xsd:annotation>

<xsd:appinfo

 </xsd:annotation> <xsd:sequence>

</xsd:sequence>

</xsd:complexType>

 <xsd:annotation> <xsd:appinfo

Composition::SwComponentPrototype

concrete SwComponentPrototype within a

 <xsd:group ref="AR:AR-OBJECT"/> <xsd:group ref="AR:ATP-INSTANCE-REF"/>

<xsd:attributeGroup ref="AR:AR-OBJECT"/>

CompositionSwComponentType.</xsd:documentation>

{redefines atpTarget}

+contextComponent

subsets atpContextElement}

\*

+component

<!-- complex type for class InstanceRefs::ComponentInCompositionInstanceRef --> <xsd:complexType name="COMPONENT-IN-COMPOSITION-INSTANCE-REF" abstract="false"

source="tags">mmt.qualifiedName="ComponentInCompositionInstanceRef"</xsd:appinfo>

<!-- element group for class InstanceRefs::ComponentInSystemInstanceRef -->

<xsd:documentation>The ComponentInCompositionInstanceRef points to a

<xsd:appinfo source="stereotypes">atpObject,instanceRef</xsd:appinfo>

<xsd:group ref="AR:COMPONENT-IN-COMPOSITION-INSTANCE-REF"/>

<xsd:group name="COMPONENT-IN-SYSTEM-INSTANCE-REF">

«isOfType»

1

«atpDerived»

\*

{ordered,

+targetComponent 1

InstanceRefs::

«atpVariation,atpSplitable»

32 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

33 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

source="tags">mmt.qualifiedName="ComponentInSystemInstanceRef"</xsd:appinfo> <xsd:appinfo source="stereotypes">atpObject,instanceRef</xsd:appinfo>

source="tags">mmt.qualifiedName="ComponentInSystemInstanceRef.contextComposition";pureMM.maxOc

source="tags">mmt.qualifiedName="ComponentInSystemInstanceRef.contextComponent";pureMM.maxOccu

source="tags">mmt.qualifiedName="ComponentInSystemInstanceRef.targetComponent";pureMM.maxOccur

<!-- Association <<atpDerived>>base skipped -->

<xsd:element name="CONTEXT-COMPOSITION-REF" minOccurs="0">

<xsd:element name="CONTEXT-COMPONENT-REF" minOccurs="0"

rs="-1";pureMM.minOccurs="0";xml.sequenceOffset="30"</xsd:appinfo>

type="AR:SW-COMPONENT-PROTOTYPE--SUBTYPES-ENUM" use="required"/>

s="1";pureMM.minOccurs="1";xml.sequenceOffset="40"</xsd:appinfo>

type="AR:SW-COMPONENT-PROTOTYPE--SUBTYPES-ENUM" use="required"/>

<CONTEXT-COMPOSITION-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE">

<TARGET-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE">

/theEngineVendor/engineSpeedDetermination

<xsd:element name="TARGET-COMPONENT-REF" minOccurs="0">

curs="1";pureMM.minOccurs="0";xml.sequenceOffset="20"</xsd:appinfo>

type="AR:ROOT-SW-COMPOSITION-PROTOTYPE--SUBTYPES-ENUM" use="required"/>

 </xsd:annotation> <xsd:sequence>

 <xsd:annotation> <xsd:appinfo

 </xsd:annotation> <xsd:complexType> <xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType> </xsd:element>

maxOccurs="unbounded"> <xsd:annotation> <xsd:appinfo

 </xsd:annotation> <xsd:complexType> <xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType> </xsd:element>

 <xsd:annotation> <xsd:appinfo

 </xsd:annotation> <xsd:complexType> <xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType> </xsd:element> </xsd:sequence> </xsd:group>

<…> <COMPONENT-IREFS> <COMPONENT-IREF>

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

An example instanceRef looks like:

 /theSystem/aVehicle </CONTEXT-COMPOSITION-REF>

 /vendor/theEngine </CONTEXT-COMPONENT-REF>

 </COMPONENT-IREF> </COMPONENT-IREFS> </ …>

</TARGET-COMPONENT-REF>

34 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

If the stereotype <<atpMixedString>> is applied to a class in the AUTOSAR metamodel then the properties may be represented by XML elements in arbitrary order and unbounded multiplicity. In this case the tagged value 'xml.ordered' is set to false and the tagged value 'xml.text' is set to true. See chapter [4.1.1](#page-19-2) for more details on the scope of the tagged value 'xml.text'. No wrappers are created for the properties.

o xml.typeElement = true (if the type of the property has concrete

**4.2.3.3 References with stereotype <<isOfType>>**

**4.2.4 Stereotypes applied to classes**

to attributes by setting the 'xml.attribute' tag to 'true'.

Default values of the stereotyped meta-class:

o upper multiplicity = unbounded

o xml.roleWrapperElement = false

o xml.typeWrapperElement = false

subclasses), false (otherwise)

Additionally, the XML elements may have text in-between.

other values are specified in the meta-model):

o xml.ordered=false o xml.text=false

o lower multiplicity = 0

**4.2.4.2 Stereotype <<atpMixedString>>**

o xml.roleElement = true

**4.2.4.1 Stereotype <<atpMixed>>**

<span id="page-33-0"></span>defined. ⌋ ()

⌋ ()

[TPS\_XMLSPR\_00045] XML Configuration of type references ⌈ If the stereotype <<isOfType>> is applied to an association in the AUTOSAR meta-model then the tagged value 'xml.name' of the navigable association end is set to the default

xml.name appended by "-TREF". According to the AUTOSAR Template Profile, the upper multiplicity of an association with stereotype <<isOfType>> is limited to 1. Therefore no multiplicity wrapper is required and no xml.namePlural needs to be

If the stereotype <<atpMixed>> is applied to a class in the AUTOSAR meta-model

[TPS\_XMLSPR\_00046] XML Configuration of classes with <<atpMixed>> ⌈ The following default values are applied to classes with stereotype <<atpMixed>> (if no

unbounded multiplicity. This only applies to properties that are not explicitly mapped

then the properties are represented by XML elements in arbitrary order and

Default values of the properties of the stereotyped meta-class:

35 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[TPS\_XMLSPR\_00047] XML Configuration of classes with <<atpMixedString>> ⌈

The following default values are applied to classes with stereotype

Default values of the stereotyped meta-class:

o upper multiplicity = unbounded

o xml.roleWrapperElement = false

o xml.typeWrapperElement = false

subclasses), false (otherwise)

o xml.ordered=false o xml.text=true

o lower multiplicity = 0

⌋ ()

o xml.roleElement = true

<<atpMixedString>> (if no other values are specified in the meta-model):

Default values of the properties of the stereotyped meta-class:

o xml.typeElement = true (if the type of the property has concrete

36 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-35-0"></span>**5 XML Schema production rules**

Each rule is described by the following information:

chapter [4.](#page-19-0)

**Applies to:**

**Precondition:**

**Target pattern**:

**Description**:

e.g.: <%=my variable %>.

meta-model.

<span id="page-35-1"></span>**5.1 Create model representation**

The following sections describe the mapping rules for an automatic generation of the AUTOSAR XML schema out of the intermediate meta-model. Please note that in the intermediate meta-model all tagged values and multiplicities are set as defined in

The meta-meta-model (UML2.0) element the rule applies to

meta-model are denoted by script tags "<%" and "%>":

The following color code is used in the pattern definition:

These examples illustrate the application of the rule.

the predefined data types and the footer of the schema are created.

The rule can only be applied if the precondition evaluates to true

The target pattern describes how the respective meta-model element is mapped to XML schema. Values that need to be read out of the AUTOSAR

o **Black:** The part of the pattern which directly reflects the model element o **Yellow:** Information that is extracted or calculated from the AUTOSAR

The description explains the target pattern and how it can be parameterized.

**UML example, XML schema example and XML instance example:** 

[Figure 5-1](#page-36-1) depicts how a model is mapped to a XML schema. The header of the schema is created first, followed by XML representations for each class. After that

> **[APRXML0000] Create schema frame - footer**

**Create predefined data types**

ActivityFinal

37 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

targetNamespace="http://autosar.org/schema/r4.0" elementFormDefault="qualified"

*Description* This rule creates the header and footer of the XML schema. By default xmlNsPrefix

«list» **metaclasses : Classes**

**iterativ e for all metclasses**

**Create class Representation**

**Figure 5-1: Model representation**

xmlns:xsd="http://www.w3.org/2001/XMLSchema"

targetNamespace="<%=xmlNsUri%>"

[http://autosar.org/schema/r<realease\\_number>.](http://autosar.org/schema/r%3crealease_number%3e) The body of the XML schema is composed of a namespace import of the XML namespace and representations for

<xsd:schema xmlns:AR="http://autosar.org/schema/r4.0" xmlns:xsd="http://www.w3.org/2001/XMLSchema"

[TPS\_XMLSPR\_00000] XML Schema production rule: xsd:schema ⌈

elementFormDefault="qualified"

<!—call class representation-->

is set to "AR" and the xmlNsUri is set to

each class (including their properties).

attributeFormDefault="unqualified">

<% for all classes { %>

<% } %>

</xsd:schema>

<xsd:schema xmlns:<%=xmlNsPrefix%>="<%=xmlNsUri%>"

schemaLocation="http://www.w3.org/2001/03/xml.xsd"/>

 attributeFormDefault="unqualified"> <xsd:import namespace="http://www.w3.org/XML/1998/namespace"

metaclasses

**[APRXML0000] Create schema frame - header**

<span id="page-36-1"></span><span id="page-36-0"></span>5.1.1 **Create xsd:schema**

*Applies to* Package

*Precondition* n/a

*UML example* n/a

*XML schema example*

*Target pattern*

<… xmlns="http://autosar.org/schema/r4.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

If the stereotype <<enumeration>> is applied, then the class is mapped to an

 If the stereotype <<primitive>> is applied, then the data type denoted by the tagged value 'xml.mds.type' or 'xml.xsd.type' are used to represent the class

o If the class owns properties with 'xml.attribute=true' then an xsd:attributeGroup is created [\[TPS\\_XMLSPR\\_00002\]](=TR_APRXML_00002).

an xsd:group is created [\[TPS\\_XMLSPR\\_00001\]](=TR_APRXML_00001).

created [\[TPS\\_XMLSPR\\_00003\]](=TR_APRXML_00001). If the tagged value

o Additionally if the class owns properties with 'xml.attribute=false' then

o Additionally if the uml:class is referenced then an xsd:simpleType that represents the lists possible concrete instances of the uml:class

o Additionally if the class is not abstract then an xsd:complexType is

'xml.globalElement' is set to true, then a global XML element

xsi:schemaLocation="http://autosar.org/schema/r4.0 autosar.xsd">….

[Figure 5-2](#page-38-1) depicts XML schema fragments created for each class:

xsd:enumeration [\[TPS\\_XMLSPR\\_00007\]](=TR_APRXML_00007).

within the schema [\[TPS\\_XMLSPR\\_00006\]](=TR_APRXML_00006).

declaration is created.

[TPS\_XMLSPR\_00025].

38 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

….

</…>

Otherwise:

*XML instance example*

<span id="page-37-0"></span>⌋ **()**

</xsd:schema>

**5.2 Create class representation**

> [APRXML0006] Create reference to predefined datatype

'xml.mds.type' is set]

[APRXML0026] Create a custom simple type

[no]

['xml.xsd.customType' is set]

[primitive]

has attributes

:[APRXML0001] Create xsd:group

[yes]

Class

[APRXML0007] Create xsd:simpleType for enumeration

[is referenced] [enumeration] ['xml.xsd.type' or

stereotype

[APRXML0025] Create xsd:simpleType for subtypes

**Figure 5-2: Class representation**

*Precondition* None (classes without properties with xml.attribute=false will result in empty groups).

[TPS\_XMLSPR\_00001] XML Schema production rule: xsd:group ⌈

<xsd:group name="<%=xmlName%>">

<xsd:sequence>

<!—call rule

-->

for all properties { %>

[TPS\\_XMLSPR\\_00008](=TR_APRXML_00008) | [TPS\\_XMLSPR\\_00009](=TR_APRXML_00009) | [TPS\\_XMLSPR\\_00023](=TR_APRXML_00023) | [TPS\\_XMLSPR\\_00022](=TR_APRXML_00022) | TPS\_XMLSPR\_00010 | TPS\_XMLSPR\_00011 | TPS\_XMLSPR\_00012 | [TPS\\_XMLSPR\\_00013](=TR_APRXML_00013) | [TPS\\_XMLSPR\\_00014](=TR_APRXML_00014) | [TPS\\_XMLSPR\\_00015](=TR_APRXML_00015) | [TPS\\_XMLSPR\\_00016](=TR_APRXML_00016)

<% } // end for

<xsd:sequence> </xsd:group>

[APRXML003] Create xsd:complexType

[no]

simple content

class is not abstract

global element

[xml.globalElement = false]

simple content = true iff

<<enumeration>>

[APRXML0024] Create xsd:complexType with simple content

[yes]

[APRXML0005] Create global xsd:element

[xml.globalElement = true]

number of (owned and derived) properties which are not mapped to an xml attribute = 1 AND type of property that is not mapped to xml attribute is <<primitive>> or

<span id="page-38-1"></span>upper multiplicity of property that is not mapped to xml attribute is 1 xml.\*Element tagged values of property that is not mapped to xml attribute is false

<span id="page-38-0"></span>**5.2.1 Create xsd:group**

*Applies to* Class

*Target pattern* [APRXML0001] Create xsd:group

[has property with 'xml.attribute = false']

[not enumeration && not primitive]

[APRXML0002] Create xsd:attributeGroup

[has property with 'xml.attribute = true']

39 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

40 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[TPS\_XMLSPR\_00002] XML Schema production rule: xsd:attributeGroup ⌈

*Description* If the class owns at least one property with '**xml.attribute=false**', then a xsd:group is

elements of the class (i.e. all children have **'xml.attribute=false'** or are <<atpAbstract>> or <<atpDerived>>), an empty xsd:sequence is generated.

The XML-elements representing the properties are created by rules [TPS\\_XMLSPR\\_00008,](=TR_APRXML_00008) [TPS\\_XMLSPR\\_00009,](=TR_APRXML_00009) [TPS\\_XMLSPR\\_00023,](=TR_APRXML_00023) [TPS\\_XMLSPR\\_00022,](=TR_APRXML_00022) TPS\_XMLSPR\_00010, TPS\_XMLSPR\_00011, TPS\_XMLSPR\_00012, [TPS\\_XMLSPR\\_00013,](=TR_APRXML_00013) [TPS\\_XMLSPR\\_00014,](=TR_APRXML_00014)

[TPS\\_XMLSPR\\_00015,](=TR_APRXML_00015) [TPS\\_XMLSPR\\_00016](=TR_APRXML_00016)

*Identifiable* + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

<xsd:group name="IDENTIFIABLE">

minOccurs="1" maxOccurs="1">

minOccurs="0" maxOccurs="1">

minOccurs="0" maxOccurs="1">

<xsd:sequence>

[TPS\\_XMLSPR\\_00023,](=TR_APRXML_00023)

 </xsd:sequence> </xsd:group>

<…>

</…>

**5.2.2 Create xsd:attributeGroup**

*UML example*

*XML schema example*

*XML instance example*

*Applies to* Class

<span id="page-39-0"></span>⌋ ()

created. The name of the xsd:group maps to the XML-name of the class. The XML elements nested in the xsd:sequence are ordered as defined in section [3.7.1.](#page-15-1) If the tagged value **'xml.ordered=true'** is set then the contents are listed in an xsd:sequence. Otherwise they are listed within an xsd:choice. If there are no child

> tagged value of shortName: xml.enforceMinimumMuiltiplicity

tagged value of uuid: xml.attribute=true

<!— property representations created by rules [TPS\\_XMLSPR\\_00008,](=TR_APRXML_00008) [TPS\\_XMLSPR\\_00009,](=TR_APRXML_00009)

[TPS\\_XMLSPR\\_00022,](=TR_APRXML_00022) TPS\_XMLSPR\_00010, TPS\_XMLSPR\_00011,

TPS\_XMLSPR\_00012, [TPS\\_XMLSPR\\_00013,](=TR_APRXML_00013) [TPS\\_XMLSPR\\_00014,](=TR_APRXML_00014) [TPS\\_XMLSPR\\_00015,](=TR_APRXML_00015) [TPS\\_XMLSPR\\_00016](=TR_APRXML_00016) -->

<xsd:element name="SHORT-NAME" type="AR:IDENTIFIER"

<xsd:element name="LONG-NAME" type="xsd:string"

<xsd:element name="CATEGORY" type="xsd:string"

<!— end property representations created by rules -->

 <SHORT-NAME>theShortName</SHORT-NAME> <LONG-NAME>theLongtName</LONG-NAME> <CATEGORY>theCategory</ CATEGORY >

41 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Precondition* Exists properties with "xml.attribute=true"

</xsd:attributeGroup>

<% } %}

<xsd:attributeGroup name="<%=xmlName%>">

XML-name of the class which owns the property.

*Identifiable* + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

<xsd:attributeGroup name="IDENTIFIABLE">

</xsd:attributeGroup>

n/a

**5.2.3 Create xsd:complexType**

<!—attributes defined by rule TPS\_XMLSPR\_00019 -->

[TPS\_XMLSPR\_00003] XML Schema production rule: xsd:complexType ⌈

<!— call rule [TPS\\_XMLSPR\\_00019](=TR_APRXML_00019) -->

<% for all properties represented as XML attributes { %>

*Description* If at least one property is marked by the tagged value 'xml.attribute=true', then a

xsd:attributeGroup is created. The name of the xsd:attributeGroup is defined by the

tagged value of shortName: xml.enforceMinimumMuiltiplicity

tagged value of uuid: xml.attribute=true

*Target pattern*

*UML example*

*XML schema example*

*XML instance example*

*Applies to* Class

*Precondition* isAbstract=false

<span id="page-40-0"></span>⌋ ()

42 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:complexType name="<%=xmlName%>" mixed="<%=xmlText%>">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<% for (myclass in {class and all baseclasses}) { %>

<% } // for (class and all baseclasses) %>

<% for (class and all baseclasses) { %>

<xsd:complexType name="AUTOSAR">

<xsd:group ref="AR:AUTOSAR"/>

<xsd:attributeGroup ref="AR:AUTOSAR"/>

<xsd:sequence>

</xsd:sequence>

</xsd:complexType>

n/a

<% } // for (class and all baseclasses) %>

*Description* If the class is not abstract then a xsd:complexType is created. The name of the

class and all super-classes (see rule TPS\_XMLSPR\_00001 and

xsd:sequence. Otherwise they are listed within a xsd:choice.

xsd:complexType is defined by the XML-name of the class. The created

TPS\_XMLSPR\_00002 ). The groups are ordered as defined in section [3.7.2.](#page-15-2) If the tagged value '**xml.ordered=true**' is set then the xsd:groups are listed in a

If '**xml.text=true**' then the attribute 'mixed' of the xsd:complexType is set to 'true'.

**AUTOSAR**

<xsd:group ref="<%=baseclassNsPrefix%>:<%=myclassXmlName%>"/>

<xsd:attributeGroup ref="<%=baseclassNsPrefix%>:<%=baseclassXmlName%>"/>

xsd:complexType doesn't directly define XML representations of properties. Instead it refers to the xsd:groups and xsd:attributeGroups which have been created for the

<% if ( ordered ) { %>

<% if ( ordered ) { %> </xsd:sequence> <% } else { %> </xsd:choice>

</xsd:complexType>

<xsd:sequence> <% } else { %>

<% }

<% }

*UML example*

*XML schema example*

*XML instance example*

⌋ ()

*Target pattern*

43 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-42-0"></span>**5.2.4 Create xsd:complexType with simple content**

content ⌈

*Target pattern*

*Applies to* Class

*Precondition* isAbstract=false AND

= 1 AND

<<enumeration>> AND

<xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent>

</xsd:complexType>

reported.

[TPS\_XMLSPR\_00024] XML Schema production rule: xsd:complexType with simple

type of property that is not mapped to xml attribute is <<primitive>> or

upper multiplicity of property that is not mapped to xml attribute is 1 AND

<xsd:complexType name="<%=xmlName%>" mixed="<%=xmlText%>">

<% for (class and all baseclasses) { %>

ref="<%=baseclassNsPrefix%>:<%=baseclassXmlName%>"/> <% } // for (class and all baseclasses) %>

*Description* If the class is not abstract and it contains exactly one (derived or owned) property

<xsd:attributeGroup

which is not mapped to an xml.attribute.

number of (owned and derived) properties which are not mapped to an xml attribute

xml.\*Element tagged values of property that is not mapped to xml attribute is false

<xsd:extension base="<%=propertyTypeNsPrefix%>:<%=propertyTypeXmlName%>">

that is not mapped to an xml.attribute and this property is not represented by any XML elements (tagged values xml.\*Element=false) then a xsd:complexType with simpleContent is generated. The simpleContent contains the data of the property

If the type of the property that is represented as attribute has properties, then these properties cannot be mapped to simpleContent. In this case an error shall be

> «primitive» **Integer**

44 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

 type="<%typeXmlNsPrefix%>:<%=typeXmlName%>"/> *Description* If the class is marked by the tagged value 'xml.globalElement=true' then a global

> xsd:element is created. The name of the xsd:element is defined by the XML-name of the class and the type is defined by the xsd:complexType which was defined by TPS\_XMLSPR\_00003. The namespace prefix is defined by the tagged value

[TPS\_XMLSPR\_00005] XML Schema production rule: global xsd:element ⌈

<xsd:element name="<%=typeXmlName%>"

**Limit** + limitType: LimitTypeEnum

tagged values of limitType: xml.attribute=true

+ value: Integer

tagged values of value: xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

<xsd:complexType name="LIMIT">

 <xsd:extension base="AR:INTEGER"> <xsd:attributeGroup ref="AR:LIMIT"/>

<xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType>

*example* <... LIMIT-TYPE="CLOSED"> 1000 </...>

**5.2.5 Create global xsd:element**

*Precondition* 'xml.globalElement=true

'xml.nsPrefix'.

*UML example*

*XML schema example*

*XML instance* 

*Applies to* Class

<span id="page-43-0"></span>⌋ ()

*Target pattern*

**AUTOSAR**

**tags** xml.globalElement = true

[TPS\_XMLSPR\_00025] XML Schema production rule: enumeration of subtypes ⌈

*Description* Creates an enumeration which represents the XML names of the class and all its

subtypes. This enumeration is required for describing potential destination types of

<xsd:simpleType name="<%=xmlName%>--SUBTYPES-ENUM">

<xsd:enumeration value="<%=typeXmlName%>"/>

 <xsd:restriction base="xsd:string"> <% for type and all subtypes { %>

<%} // for type and all subtypes %>

<xsd:element name="B—SUBTYPES-ENUM"> <xsd:restriction base="xsd:string"> <xsd:enumeration value="B-1"/> <xsd:enumeration value="B-2"/>

**5.2.7 Create reference to XML predefined data type**

<THE-B-REF DEST="B-1">/shortname</THE-B-REF>

45 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[TPS\_XMLSPR\_00006] XML Schema production rule: reference to XML predefined

*UML example*

*XML schema example*

*XML instance example*

*Applies to* Class

<span id="page-44-0"></span>⌋ ()

*Target pattern*

*XML schema example*

*XML instance example*

data type ⌈

*Precondition* tagged value

or

<span id="page-44-1"></span>⌋ ()

<xsd:element name="AUTOSAR" type="AR:AUTOSAR"/>

<AUTOSAR>

</AUTOSAR>

**5.2.6 Create enumeration of subtypes**

 </xsd:restriction> </xsd:simpleType>

references.

 </restriction> </xsd:element>

*Applies to* class with stereotype <<primitive>>

'xml.xsd.type=…'

*UML example* See [Figure 5-7](#page-69-1).

…

*Precondition* Class is referenced

46 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Description* Each class with stereotype <<primitive>> and tagged value xml.xsd.customType set

<xsd:pattern value="<%=xmlXsdPattern%>"/>

<xsd:extension base="AR: <%=xmlName%>--SIMPLE"> <xsd:attributeGroup ref="AR:AR-OBJECT"/> <% if (class has attributes) { %>

is represented by two elements in the schema, a custom xsd:simpleType and a xsd:complexType with simple content. The name of the xsd:simpleType maps to the XML-name of the class suffixed by "--SIMPLE", the name of the xsd:complexType

<xsd:attributeGroup ref="<%=xmlName%>" /> <% } // end if (class has attributes) %>

'xml.mds.type=…'

case rule XXX is applied.

XML schema ("AR").

class String.

**5.2.8 Create a custom simple type**

defined

*Precondition* tagged value

*Applies to* class with stereotype <<primitive>>

</xsd:simpleType>

'xml.xsd.customType=…'

</xsd:restriction>

<…. type="xsd:string" ….>

*typeXmlNsPrefix* corresponds to "xsd".

…. type="<%=typeXmlNsPrefix%>:<%=xmlXsdType%>" ….

[TPS\_XMLSPR\_00026] XML Schema production rule: custom simple type ⌈

<xsd:simpleType name="<%=xmlName%>--SIMPLE"> <xsd:restriction base="<%=xmlXsdType%>">

<xsd:complexType name="<%=xmlName%>"> <xsd:simpleContent>

</xsd:extension>

</xsd:simpleContent>

</xsd:complexType>

*Description* Each class with the stereotype <<primitive>> is represented by the xsd:simpleType

that is defined by the tagged value 'xml.xsd.type' or 'xml.mds.type', unless a custom xsd:simpleType is defined by the tagged value 'xml.xsd.customType'. In the latter

If *xml.xsd.type* is used, then the type is defined in the W3C xml schema and the

If *xml.mds.type* is used, then the type is defined in the namespace of the generated

«primitive» **String**

**tags** xml.xsd.type = string

The predefined W3C XML schema data type string is used to represent the primitive

defined

*Target pattern*

*UML example*

*XML schema example*

*XML instance example*

<span id="page-45-0"></span>⌋ ()

*Target pattern*

maps to XML-name of the class. The base for the simple type is the type defined in the tagged value xml.xsd.type. The restriction pattern is taken from the tagged value

<xsd:pattern value="[1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*"/>

<xsd:extension base="AR:POSITIVE-INTEGER--SIMPLE"> <xsd:attributeGroup ref="AR:AR-OBJECT"/>

<xsd:simpleType name="POSITIVE-INTEGER--SIMPLE"> <xsd:restriction base="xsd:string">

<xsd:complexType name="POSITIVE-INTEGER">

</xsd:extension>

[TPS\_XMLSPR\_00007] XML Schema production rule: xsd:simpleType for

<xsd:enumeration value="<%=attributeXmlName%>"/>

*Description* A xsd:simpleType is created for each class which is marked by the stereotype

<<enumeration>>. The name of the xsd:element maps to the XML-name of the class. The xsd:simpleType defines an enumeration. The enumeration literals are

> + data: + event:

«enumeration» **EnumerationInfoType**

</xsd:restriction>

<xsd:simpleContent>

</xsd:simpleContent>

<…. type="AR:POSITIVE-INTEGER" ….>

<xsd:simpleType name="<%=xmlName%>"> <xsd:restriction base="xsd:string">

<%} // end for all attributes %>

defined by the property names of the class.

<xsd:simpleType name="ENUMERATION-INFO-TYPE">

<xsd:restriction base="xsd:string"> <xsd:enumeration value="data"/> <xsd:enumeration value="event"/>

</xsd:restriction>

<% for all attributes { %>

xml.xsd.pattern.

</xsd:simpleType>

</xsd:complexType>

**5.2.9 Create xsd:simpleType for enumeration**

*Applies to* class with stereotype <<enumeration>>

 </restriction> </xsd:simpleType>

*UML example*

*XML schema example*

*XML instance example*

enumeration ⌈

*UML example*

*XML schema example*

*Target pattern*

*Precondition* n/a

<span id="page-46-0"></span>⌋ (TPS\_GST\_00166)

47 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

48 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:attribute name="UUID" type="xsd:string" use="optional"/>

</xsd:simpleType>

**5.3 Create composite property representation (mapping to XML** 

[TPS\_XMLSPR\_00019] XML Schema production rule: xsd:attribute ⌈

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"

*Description* An xsd:attribute is created for each property with the tagged value

*Identifiable* + shortName: Identifier + longName: String [0..1] + category: String [0..1] + uuid: String

<…. UUID="12343-23342-12345-2333"/>

the use of the attribute is required, otherwise it is optional.

'**xml.attribute=true**'. The name of the xsd:attribute is defined by the XML name of the represented property. If the lower multiplicity of the property is bigger than 0 then

> tagged value of shortName: xml.enforceMinimumMuiltiplicity

tagged value of uuid: xml.attribute=true

upper multiplicity of property = 1

<xsd:attribute name="<%=xmlName%>"

<% if lowerMultiplicity > 0 { %>

use="required" <% } else { %> use="optional"

<% } %> />

"data"

**attributes)**

*Applies to* Property

<span id="page-47-1"></span>**5.3.1 Create xsd:attribute**

*Precondition* xml.attribute=true

*XML instance example*

<span id="page-47-0"></span>⌋ ()

*Target pattern*

*UML example*

*XML schema example*

*XML instance example*

⌋ ()

49 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-48-0"></span>**5.4 Create composite property representation (mapping to XML** 

Composite properties are properties with 'aggregation=composite'. If the tagged value 'xml.attribute=false' (default), then those properties are mapped to XML-

[Figure 5-3](#page-49-0) illustrates how the rules are chosen based on the tagged values.

elements. Depending on the values of the tagged values 'xml.roleWrapperElement', 'xml.roleElement', 'xml.typeWrapperElement' and 'xml.typeElement' one of the following rules is chosen. All rules that map composite properties to XML elements are called 'Composite Property Representation' extended by a number denoting the settings of the aforementioned tagged values. The first digit reflects the value of 'xml.roleWrapperElement', the second digit reflects the value of 'xml.roleElement', the third digit reflects the value of 'xml.typeWrapperElement' and the last digit reflects

**elements)**

the value of 'xml.typeElement'.

> **[APRXML0011] Create composite property representation (0111)**

[NOT xml. roleWrapperElement && xml.roleElement && xml. typeWrapperElement && xml.typeElement]

[NOT xml. roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

[NOT xml. roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && NOT xml. typeElement]

[NOT xml. roleWrapperElement && NOT xml.roleElement && xml.typeWrapperElement && xml.typeElement]

[NOT xml. roleWrapperElement && NOT xml.roleElement &&

NOT xml. typeWrapperElement && xml.typeElement]

[NOT xml. roleWrapperElement && NOT xml.roleElement &&

NOT xml. typeWrapperElement && NOT xml.typeElement]

**[APRXML0012] Create composite property representation (0101)**

**[APRXML0013] Create composite property representation (0100)**

**[APRXML0014] Create composite property representation (0011)**

**[APRXML0015] Create composite property representation (0001)**

**[APRXML0016] Create composite property representation (0000)**

50 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**Figure 5-3: Property representation (aggregation = composite)**

following mapping rules. The class 'A' owns a property called 'theB' which is of type 'B'. The multiplicity of this property is 0..\*. Additionally the class 'A' owns a property called 'theC' which is of type 'C'. The upper multiplicity of 'theC' is 1 and the lower

<span id="page-49-0"></span>[Figure 5-4](#page-50-1) shows an example meta-model that is used as an example for the

**:Property**

**[APRXML0008] Create composite property representation (1111)**

[xml.roleWrapperElement && xml.roleElement && xml.typeWrapperElement && xml.typeElement]

**[APRXML0009] Create composite property representation (1101)**

[xml.roleWrapperElement && xml.roleElement && NOT xml.typeWrapperElement && xml.typeElement]

**[APRXML0023] Create composite property representation (1100)**

[xml.roleWrapperElement && xml.roleElement && NOT xml. typeWrapperElement && NOT xml.typeElement]

> **[APRXML0022] Create composite property representation (1011)**

[xml.roleWrapperElement && NOT xml.roleElement

typeWrapperElement && xml.typeElement]

&& xml.

multiplicity is 1.

**[APRXML0010] Create composite property representation (1001)**

[xml.roleWrapperElement && NOT xml.roleElement && NOT xml. typeWrapperElement && xml.typeElement]

xml. \*Element ?

**Error**

[otherwise]

> **B2** + attB2: String

{abstract}

**B1** + attB1: String

**Figure 5-4: Example meta-model of composite property**

<span id="page-50-1"></span>[Figure 5-5](#page-50-2) shows an example instance of the meta-model shown in [Figure 5-4.](#page-50-1) This instance is used as a basis for the XML instance examples of the following rules.

> **:B1** attB1 = someValueB1

> **:B2** attB2 = someValueB2

**Figure 5-5: Example instance of composite property**

[TPS\_XMLSPR\_00008] XML Schema production rule: composite property

\*

+theB

51 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**A** *B*

+theB

+theB

<span id="page-50-2"></span><span id="page-50-0"></span>**5.4.1 Create composite property representation (1111)**

xml.typeWrapperElement == true &&

*Precondition* xml.roleWrapperElement == true &&

xml.roleElement == true &&

xml.typeElement == true

**C** + attC: String

**:A**

**:C** attC = someValueC

representation (1111) ⌈ *Applies to* Property

+theC

+theC 1

52 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Target pattern* <xsd:element name="<%=roleXmlNamePlural%>"

<xsd:element name="<%=roleXmlName%>">

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

<xsd:complexType>

maxOccurs="<%=upperMultiplicity%>">

</xsd:choice>

</xsd:element>

type of the property.

type wrapper are allowed.

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* A set of XML elements is created that represent the property:

is defined by the xml.namePlural of the property.

maximum occurrence is the upper multiplicity.

<xsd:complexType>

{%>0<%} else {%>1<%}%>"

<xsd:complexType>

else {%>1<%}%>">

for all types {

maxOccurs="1">

} // end for all types

 </xsd:all> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<%

%>

<%

%>

*UML example* See above

minOccurs="<%if (lowerMultiplicity.equals("0"))

<xsd:all minOccurs="<%if (lowerMultiplicity.equals("0")) {%>0<%}

A role wrapper XML element with maxOccurs=1. The name of the XML element

 Role XML elements are nested within the role wrapper element. The name of these XML-elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity of the property; the

For each type and subtype of the property a type wrapper XML element is

created. The name of the XML element is defined by the xml.namePlural of the

Nested in these type wrappers only elements representing the same types as the

<xsd:element name="<%=typeXmlNamePlural%>" minOccurs="0"

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

<xsd:element name="<%=typeXmlName%>"

</xsd:complexType>

53 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:element name="THE-BS" minOccurs="0" maxOccurs="1">

<xsd:element name="B1" type="AR:B1"/>

<xsd:element name="B2" type="AR:B2"/>

<xsd:element name="THE-CS" minOccurs="0" maxOccurs="1">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

<xsd:element name="THE-C" minOccurs="0" maxOccurs="1">

<xsd:element name="CS" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="1">

<xsd:element name="THE-B" minOccurs="0" maxOccurs="unbounded">

<xsd:element name="B2S" minOccurs="0" maxOccurs="1">

<xsd:element name="B1S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:complexType>

<xsd:complexType>

<xsd:all minOccurs="0">

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:all> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

<xsd:complexType>

<xsd:all minOccurs="0">

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:all> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

*XML schema example*

*XML instance example*

⌋ ()

<…>

 <THE-BS> <THE-B> <B1S> <B1>

 </B1> </B1S> <B2S> <B2>

 </B2> </B2S> </THE-B> </THE-BS>

<THE-CS> <THE-C> <CS> <C>

 </C> </CS> </THE-C> </THE-CS>

</…>

54 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-53-0"></span>**5.4.2 Create composite property representation (1101)**

xml.typeWrapperElement == false &&

maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

<xsd:element name="<%=typeXmlName%>"

*Description* A set of XML elements is created that represent the property:

is defined by the xml.namePlural of the property.

maximum occurrence is the upper multiplicity.

<xsd:element name="<%=roleXmlNamePlural%>"

<xsd:element name="<%=roleXmlName%>">

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>" />

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

*Precondition* xml.roleWrapperElement == true &&

else {%>1<%}%>"

for all types {

<%

%>

<%

%>

<xsd:complexType>

<xsd:complexType>

} // end for all types

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

allowed.

*UML example* See above

xml.roleElement == true &&

xml.typeElement == true

representation (1101) ⌈ *Applies to* Property

*Target pattern*

[TPS\_XMLSPR\_00009] XML Schema production rule: composite property

minOccurs="<%if (lowerMultiplicity.equals("0")) {%>0<%}

<xsd:choice minOccurs="<%=lowerMultiplicity%>" maxOccurs="1">

A role wrapper XML element with maxOccurs=1. The name of the XML element

 Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the

Nested in role element at most one XML-element representing the type is

55 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:element name="THE-BS" minOccurs="0" maxOccurs="1">

<xsd:element name="THE-CS" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="1">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

<xsd:choice minOccurs="0" maxOccurs="unbounded">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="B1" type="AR:B1"/> <xsd:element name="B2" type="AR:B2"/>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

 <xsd:element name="THE-B"> <xsd:complexType>

 <xsd:element name="THE-C"> <xsd:complexType>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.3 Create composite property representation (1100)**

xml.typeWrapperElement == false &&

*Precondition* xml.roleWrapperElement == true &&

xml.roleElement == true &&

xml.typeElement == false

[TPS\_XMLSPR\_00023] XML Schema production rule: composite property

*XML schema example*

*XML instance example*

<span id="page-54-0"></span>⌋ ()

<…>

 <THE-BS> <THE-B> <B1>

 </B1> <B2>

 </B2> </THE-B> </THE-BS>

<THE-CS> <THE-C> <C>

 </C> </THE-C> </THE-CS>

</…>

representation (1100) ⌈ *Applies to* Property

56 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Target pattern* <% if ( types.length > 1 ) { %>

maxOccurs="<%=upperMultiplicity%>">

%>0<%}%>" maxOccurs="1"> <xsd:complexType>

<xsd:complexType>

%>0<%}%>" maxOccurs="1">

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element> <% } else { %>

%>0<%}%>" maxOccurs="1"> <xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<% } %>

*UML example* See above

<% } // end for all types %>

for all types {

<%

%>

<xsd:element name="<%=roleXmlNamePlural%>"

<xsd:element name="<%=roleXmlName%>">

<xsd:element name="<%=roleXmlNamePlural%>"

maxOccurs="<%=upperMultiplicity%>"> <xsd:element name="<%=roleXmlName%>" type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* A set of XML elements is created that represent the property:

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

is defined by the xml.namePlural of the property.

directly shows up within the declaration of this element.

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

minOccurs="<% if (lowerMultiplicity>0) {%>1<% } else {

<xsd:choice minOccurs="<% if (lowerMultiplicity>0) {%>1<% } else {

minOccurs="<% if (lowerMultiplicity>0) {%>1<% } else {

A role wrapper XML element with maxOccurs=1. The name of the XML element

 Role XML elements are nested within the role wrapper element. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type

<xsd:group ref="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

57 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:element name="THE-BS" minOccurs="0" maxOccurs="1">

<xsd:element name="THE-CS" minOccurs="0" maxOccurs="1">

<xsd:element name="THE-C" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:choice minOccurs="0" maxOccurs="1">

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:group ref="AR:C"/>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.4 Create composite property representation (1011)**

*Precondition* xml.roleWrapperElement == true &&

xml.roleElement == false &&

xml.typeElement == true

xml.typeWrapperElement == true &&

[TPS\_XMLSPR\_00022] XML Schema production rule: composite property

 <xsd:element name="THE-B"> <xsd:complexType>

 <xsd:group ref="AR:B1"/> <xsd:group ref="AR:B2"/>

*XML schema example*

*XML instance example*

<span id="page-56-0"></span>⌋ ()

<…>

 <THE-BS> <THE-B>

 </THE-B> <THE-B>

 </THE-B> </THE-BS>

<THE-CS> <THE-C>

 </THE-C> </CS> </THE-CS>

</…>

representation (1011) ⌈ *Applies to* Property

58 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Target pattern* <xsd:element name="<%=roleXmlNamePlural%>"

maxOccurs="<%=types.length%>">

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

<xsd:element name="<%=typeXmlName%>"

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* A set of XML elements is created that represent the property:

is defined by the xml.namePlural of the property.

maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

{%>0<%}%>"

<%

%>

<xsd:complexType>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<% } // end for all types %>

type wrapper are allowed.

for all types {

 </xsd:all> </xsd:complexType> </xsd:element>

created.

*UML example* See above

minOccurs="<%if (lowerMultiplicity>0) {%>1<%} else

<xsd:all minOccurs="<%if (lowerMultiplicity>0) {%>1<%} else {%>0<%}%>"

<xsd:element name="<%=typeXmlNamePlural%>" minOccurs="0" maxOccurs="1">

A role wrapper XML element with maxOccurs=1. The name of the XML element

Nested in these type wrappers only elements representing the same types as the

For each type and subtype of the property a type wrapper XML element is

59 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[TPS\_XMLSPR\_00010] XML Schema production rule: composite property

<xsd:element name="THE-BS" minOccurs="0" maxOccurs="1">

<xsd:element name="B1S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="B2S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="THE-CS" minOccurs="0" maxOccurs="1">

<xsd:element name="CS" minOccurs="0" maxOccurs="1">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

<xsd:all minOccurs="0" maxOccurs="1">

<xsd:element name="B2" type="AR:B2"/>

<xsd:element name="B2" type="AR:B2"/>

<xsd:all minOccurs="0" maxOccurs="2">

<xsd:complexType>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

 </xsd:all> </xsd:complexType> </xsd:element>

<xsd:complexType>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:all> </xsd:complexType> </xsd:element>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.5 Create composite property representation (1001)**

*XML schema example*

*XML instance example*

<span id="page-58-0"></span>⌋ ()

<…>

 <THE-BS> <B1S> <B1>

 </B1> </B1S> <B2S> <B2>

 </B2> </B2S> </THE-BS>

<THE-CS> <CS> <C>

 </C> </CS> </THE-CS>

</…>

representation (1001) ⌈ *Applies to* Property

60 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Precondition* xml.roleWrapperElement == true &&

<xsd:complexType>

for all types {

} // end for all types

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

 </xsd:choice> </xsd:complexType> </xsd:element>

{%>0<%}%>"

<%

%>

<%

%>

*UML example* See above

*XML schema example*

*Target pattern* xml.roleElement == false &&

xml.typeElement == true

xml.typeWrapperElement == false &&

maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

<xsd:element name="<%=typeXmlName%>"

*Description* A set of XML elements is created that represent the property:

<xsd:element name="<%=roleXmlNamePlural%>"

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

minOccurs="<%if (lowerMultiplicity>0) {%>1<%} else

A role wrapper XML element with maxOccurs=1. The name of the XML

 An XML-element representing the type or subtype of the property. The name of this element is defined by the xml.name of the type of the property.

element is defined by the xml.namePlural of the property.

<xsd:element name="THE-BS" minOccurs="0" maxOccurs="1">

<xsd:element name="THE-CS" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

 <xsd:element name="B1" type="AR:B1"/> <xsd:element name="B2" type="AR:B2"/>

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

61 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*XML instance example*

<span id="page-60-0"></span>⌋ ()

*Target pattern* <…>

 <THE-BS> <B1>

 </B1> <B2>

 </B2> </THE-BS>

<THE-CS> <C>

 </C> </THE-CS>

</…>

representation (0111) ⌈ *Applies to* Property

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.6 Create composite property representation (0111)**

xml.typeWrapperElement == true &&

*Precondition* xml.roleWrapperElement == false && xml.roleElement == true &&

<xsd:complexType>

for all types {

{%>1<%}%>">

<%

%>

<%

%>

xml.typeElement == true

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

} // end for all types

 </xsd:all> </xsd:complexType> </xsd:element>

maxOccurs="<%=upperMultiplicity%>">

[TPS\_XMLSPR\_00011] XML Schema production rule: composite property

<xsd:element name="<%=roleXmlName%>" minOccurs="<%=lowerMultiplicity%>"

<xsd:all minOccurs="<%if (lowerMultiplicity.equals("0")) {%>0<%} else

<xsd:element name="<%=typeXmlNamePlural%>" minOccurs="0" maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

<xsd:element name="<%=typeXmlName%>"

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

62 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Description* A set of XML elements is created that represent the property:

is the upper multiplicity.

type of the property.

<xsd:complexType>

*UML example* See above

*XML schema example*

*XML instance example*

<…>

 <THE-B> <B1S> <B1>

 </B1> </B1S> <B2S> <B2>

 </B2> </B2S> </THE-B> <THE-C> <CS> <C>

 </C> </CS> </THE-C>

</…>

type wrapper are allowed.

<xsd:all minOccurs="0">

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:all> </xsd:complexType> </xsd:element>

<xsd:complexType>

<xsd:all minOccurs="0">

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element> </xsd:all> </xsd:complexType> </xsd:element>

XML elements representing the property name. The name of these XML-

For each type and subtype of the property a type wrapper XML element is

<xsd:element name="THE-B" minOccurs="0" maxOccurs="unbounded">

<xsd:element name="B1S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="B2S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="THE-C" minOccurs="0" maxOccurs="1">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

<xsd:element name="CS" minOccurs="0" maxOccurs="1">

<xsd:element name="B1" type="AR:B1"/>

<xsd:element name="B2" type="AR:B2"/>

elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence

created. The name of the XML element is defined by the xml.namePlural of the

Nested in these type wrappers only elements representing the same types as the

63 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:element name="THE-C" minOccurs="0" maxOccurs="1">

<span id="page-62-0"></span>⌋ ()

*Target pattern*

representation (0101) ⌈ *Applies to* Property

**5.4.7 Create composite property representation (0101)**

xml.typeWrapperElement == false &&

 <xsd:element name="<%=typeXmlName%>" type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* A set of XML elements is created that represent the property:

is the upper multiplicity.

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

*Precondition* xml.roleWrapperElement == false && xml.roleElement == true &&

<xsd:complexType>

for all types {

<%

%>

<%

%>

*UML example* See above

*XML schema example*

xml.typeElement == true

} // end for all types

 </xsd:choice> </xsd:complexType> </xsd:element>

allowed.

[TPS\_XMLSPR\_00012] XML Schema production rule: composite property

<xsd:element name="<%=roleXmlName%>" minOccurs="<%=lowerMultiplicity%>"

XML elements representing the property name. The name of these XML-

<xsd:element name="THE-B" minOccurs="0" maxOccurs="unbounded">

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="B1" type="AR:B1"/> <xsd:element name="B2" type="AR:B2"/>

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

elements is defined by the xml.name of the property. The minimum occurrence of these elements is the lower multiplicity of the property; the maximum occurrence

Nested in role XML element at most one XML-element representing the type is

<xsd:choice minOccurs="<%=lowerMultiplicity%>" maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>">

64 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*XML instance example*

<span id="page-63-0"></span>⌋ ()

<…>

 <THE-B> <B1>

 </B1> </THE-B>

 <THE-B> <B2>

 </B2> </THE-B> <THE-C> <C>

 </C> </THE-C>

</…>

representation (0100) ⌈ *Applies to* Property

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.8 Create composite property representation (0100)**

xml.typeWrapperElement == false &&

*Precondition* xml.roleWrapperElement == false && xml.roleElement == true &&

xml.typeElement == false

[TPS\_XMLSPR\_00013] XML Schema production rule: composite property

65 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Target pattern* <%

%>

<%

%>

<%

%>

<% } else {

%>

<% } %>

*UML example* See above

<…>

<THE-B>

</THE-B>

<THE-B>

 </THE-B> <THE-C>

</THE-C>

</…>

*XML schema example*

*XML instance example*

⌋ ()

if (types.length > 1) {

} // end for all types

<xsd:complexType>

for all types {

 </xsd:choice> </xsd:complexType> </xsd:element>

// NOT type.length >1

<xsd:element name="<%=roleXmlName%>"

maxOccurs="<%=upperMultiplicity%>"/>

*Description* An XML element is created that represents the property:

 <xsd:group ref="AR:B1"/> <xsd:group ref="AR:B2"/>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"

shows up within the declaration of this element.

<xsd:choice minOccurs="0" maxOccurs="1">

minOccurs="<%=lowerMultiplicity%>"

The name of the XML element is defined by the xml.name of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly

<xsd:element name="THE-B" minOccurs="0" maxOccurs="unbounded">

<xsd:element name="THE-C" type="AR:C" minOccurs="0" maxOccurs="1"/>

maxOccurs="<%=upperMultiplicity%>">

<xsd:element name="<%=roleXmlName%>" minOccurs="<%=lowerMultiplicity%>"

<xsd:choice minOccurs="<%=lowerMultiplicity%>" maxOccurs="1">

<xsd:group ref="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

66 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-65-0"></span>**5.4.9 Create composite property representation (0011)**

*Precondition* xml.roleWrapperElement == false &&

for all types {

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

} // end for all types

type of the property.

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

<xsd:complexType>

 </xsd:choice> </xsd:complexType> </xsd:element>

type wrapper are allowed.

{%>0<%}%>"

xml.roleElement == false &&

xml.typeElement == true

xml.typeWrapperElement == true &&

<xsd:element name="<%=typeXmlNamePlural%>"

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

maxOccurs="1">

maxOccurs="<%=upperMultiplicity%>"> <xsd:element name="<%=typeXmlName%>" type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* A set of XML elements is created that represent the property:

minOccurs="<%if (lowerMultiplicity>0) {%>1<%} else

For each type and subtype of the property a type wrapper XML element is

<xsd:element name="B1S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="B2S" minOccurs="0" maxOccurs="1">

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:element name="CS" minOccurs="0" maxOccurs="1">

<xsd:element name="B1" type="AR:B1"/>

<xsd:element name="B2" type="AR:B2"/>

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

created. The name of the XML element is defined by the xml.namePlural of the

Nested in these type wrappers only elements representing the same types as the

representation (0011) ⌈ *Applies to* Property

<%

%>

<%

%>

*UML example* See above

*XML schema example*

*Target pattern*

[TPS\_XMLSPR\_00014] XML Schema production rule: composite property

67 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

The name of the XML element is defined by the xml.name of the type of the property. The minimum occurrence of this element is the lower multiplicity of the property; the maximum occurrence is the upper multiplicity. The content model of the type directly

*XML instance example*

<span id="page-66-0"></span>⌋ ()

*Target pattern* <…>

 <B1S> <B1>

 </B1> </B1S> <B2S> <B2>

 </B2> </B2S> <CS> <C>

 </C> </CS>

</…>

representation (0001) ⌈ *Applies to* Property

<%

%>

<%

%>

*UML example* See above

*XML schema example*

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.10 Create composite property representation (0001)**

*Precondition* xml.roleWrapperElement == false &&

for all types {

</xsd:choice>

</xsd:choice>

</xsd:choice>

xml.roleElement == false &&

xml.typeElement == true

} // end for all types

xml.typeWrapperElement == false &&

maxOccurs="<%=upperMultiplicity%>">

<xsd:element name="<%=typeXmlName%>"

*Description* An XML element is created that represents the property:

shows up within the declaration of this element.

 <xsd:element name="B1" type="AR:B1"/> <xsd:element name="B2" type="AR:B2"/>

 <xsd:choice minOccurs="0" maxOccurs="1"> <xsd:element name="C" type="AR:C"/>

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

[TPS\_XMLSPR\_00015] XML Schema production rule: composite property

68 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*XML instance example*

<span id="page-67-0"></span>⌋ ()

*Target pattern* <…>

<B1>

</B1>

<B2>

 </B2> <C>

</C>

</…>

representation (0000) ⌈ *Applies to* Property

<%

%>

<%

%>

<…>

</…>

*UML example* See above

*XML schema example*

*XML instance example*

<span id="page-67-1"></span>⌋ ()

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

**5.4.11 Create composite property representation (0000)**

*Precondition* xml.roleWrapperElement == false &&

for all types {

</xsd:choice>

xml.roleElement == false &&

xml.typeElement == false

} // end for all types

that owns the property.

</xsd:choice>

</xsd:choice>

 <xsd:group ref="AR:B1"/> <xsd:group ref="AR:B2"/>

<xsd:group ref="AR:C"/>

<ATT-B1>someValueB1</ATT-B1>

<ATT-B2>someValueB2</ATT-B2>

<ATT-C>someValueC</ATT-C>

xml.typeWrapperElement == false &&

maxOccurs="<%=upperMultiplicity%>">

[TPS\_XMLSPR\_00016] XML Schema production rule: composite property

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

<xsd:group ref="<%=typeXmlNsPrefix%>:<%=typeXmlName%>"/>

*Description* No XML element is defined for the property. The content model of the type and all

<xsd:choice minOccurs="0" maxOccurs="unbounded">

<xsd:choice minOccurs="0" maxOccurs="1">

subtypes of the property is inserted directly in the xsd:group that represents the class

69 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

ActivityFinal

**Figure 5-6: Property representation (aggregation = none)**

<span id="page-68-1"></span>[Figure 5-7](#page-69-1) shows an example meta-model that uses a reference. This example is

<span id="page-68-0"></span>**5.5 Create reference representation**

**[APRXML0017] Create reference property (1)**

used to illustrate the following two mapping rules.

element is created for the reference.

[Figure 5-6](#page-68-1) shows an overview on mapping rules for references (properties with aggregation=none). References are always mapped to XML-elements. If the tagged value xml.propertyWrapperElement=true is applied to the property, then a wrapper

**:Property**

[NOT propertyWrapperElement] [propertyWrapperElement]

propertyWrapper?

**[APRXML0018] Create reference property (0)**

*Identifiable B* {abstract}

**:B1** shortName = instance1 attB1 = someValueB1

**:B2** shortName = instance2 attB2 = someValueB2

**B2** + attB2: String

**B1** + attB1: String

**Figure 5-7: Example meta-model using a reference**

+theB

**Figure 5-8: Example instance of reference**

[TPS\_XMLSPR\_00017] XML Schema production rule: reference property

+theB

<span id="page-69-1"></span>[Figure 5-8](#page-69-2) shows an example instance of a reference. This example is used to

0..\* +theB

70 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

**D**

illustrate the following two mapping rules.

**:D**

<span id="page-69-2"></span><span id="page-69-0"></span>**5.5.1 Create reference property representation (1)**

representation with role wrapper element ⌈

*Precondition* xml.roleWrapperElement=true

*Applies to* Property

<xsd:element name="<%=roleXmlNamePlural%>" minOccurs="<%=lowerMultiplicity%>"

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>-

 A XML element that wraps several XML-element of the same XML-name. The name of the wrapper is defined by the xml.namePlural of the property. Please not the default xml.namePlural is defined by the default singular XML

An XML element that represents the reference itself. The name of this

element is defined by the xml.name of the property. Please not the default xml.name is defined by the default singular XML name appended by "-REF",

name appended by "-REFS", "-TREFS" (see section [4.2.3\)](#page-29-0).

<xsd:choice minOccurs="<%=lowerMultiplicity%>"

use="required"/>

*Description* The following XML-elements represent a property (if aggregation=none):

"-TREF" (see section [4.2.3\)](#page-29-0).

<xsd:choice minOccurs="0" maxOccurs="unbounded">

 type="B--SUBTYPES-ENUM" use="required"/>

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

 <THE-B-REF DEST="B-1">instance1</THE-B-REF> <THE-B-REF DEST="B-2">instance2</THE-B-REF>

[TPS\_XMLSPR\_00018] XML Schema production rule: reference property

<xsd:element name="THE-B-REFS" >

 </xsd:extension> </xsd:simpleContent> </xsd:complexType>

 <xsd:complexType> <xsd:simpleContent>

<xsd:element name="THE-B-REF">

<xsd:complexType>

 </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

<THE-B-REFS>

</THE-B-REFS>

representation without role wrapper element ⌈

**5.5.2 Create reference property representation (0)**

<xsd:element name="<%=roleXmlName%>">

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

maxOccurs="<%=upperMultiplicity%>">

 </xsd:complexType> <xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType> </xsd:element> </xsd:choice> </xsd:complexType> </xsd:element>

71 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Target pattern*

maxOccurs="1"> <xsd:complexType>

-SUBTYPE-ENUM"

*UML example* See above

*XML schema example*

*XML instance example*

<span id="page-70-0"></span>⌋ ()

<…>

</…>

72 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

*Description* An XML attribute that references attributes from foreign namespaces, e.g. the XML

namespace. The name of the reference is defined by the xml.name of the property concatenated after the namespace prefix. Currently, only the XML namespace

*Applies to* Property

*UML example* See above

*XML schema example*

*XML instance example*

⌋ ()

*Target pattern*

*Target pattern*

*Precondition* Xml.roleWrapperElement=false

-SUBTYPES-ENUM"

 <xsd:complexType> <xsd:simpleContent>

</xsd:element>

<…>

</…>

*Precondition* xml.attributeRef=true

(nsPrefix=xml) is allowed.

<span id="page-71-0"></span>pattern will not occur.

foreign namespaces ⌈ *Applies to* Property

 </xsd:extension> </xsd:simpleContent> </xsd:complexType>

 <xsd:complexType> <xsd:simpleContent>

 </xsd:extension> </xsd:simpleContent> </xsd:complexType> </xsd:element>

<xsd:element name="<%=roleXmlName%>"

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

 minOccurs="<%=lowerMultiplicity%>" maxOccurs="<%=upperMultiplicity%>">

use="required"/>

<xsd:element name="THE-B-REF" type="AR:REF"

 <xsd:extension base="AR:REF"> <xsd:attribute name="DEST"

*Description* An XML element represents the reference. The name of this element is defined by

minOccurs="0" maxOccurs="unbounded">

 type="B--SUBTYPES-ENUM" use="required"/>

 <THE-B-REF DEST="B-1">instance1</THE-B-REF> <THE-B-REF DEST="B-2">instance2</THE-B-REF>

**5.5.3 Create a reference to attributes in foreign namespaces**

Remark: If the transformations specified in [TPS\_GST\_00351] are applied, this

[TPS\_XMLSPR\_00027] XML Schema production rule: reference to attributes in

<xsd:attribute ref="<%=nsPrefix%>:<%=xmlName%>"/>

type="<%=typeXmlNsPrefix%>:<%=typeXmlName%>-

the xml.name of the property. Please not the default xml.name is defined by the default singular XML name appended by "-REF", "-TREF" (see section [4.2.3\)](#page-29-0).

73 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<xsd:attributeGroup name="WHITESPACE-CONTROLLED"> <xsd:attribute ref="xml:space" use="required">

<L-10 L="EN" xml:space="default">English</L-10>

 <xsd:documentation>This attrbute is used to signal an intention that in that element, white space should be preserved by applications. It is defined according to xml:space as declared by W3C.</xsd:documentation>

<xsd:annotation>

 </xsd:annotation> </xsd:attribute> </xsd:attributeGroup>

</USED-LANGUAGES>

 <LANGUAGE>EN</LANGUAGE> <USED-LANGUAGES>

<ADMIN-DATA>

</ADMIN-DATA>

*UML example*

*XML schema example*

*XML instance example*

⌋ ()

74 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-73-0"></span>**6 AUTOSAR XML Schema compliance**

valid in a conforming XML Schema

Schema are not valid in a conforming XML Schema.

AUTOSAR XML Schemas must be equivalent to those generated by the AUTOSAR XML Schema production rules specified in this document. Equivalence means that: XML documents that are valid under the AUTOSAR XML Schema would be

and that those XML documents that are not valid under the AUTOSAR XML

75 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

[http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw\\_v230-eadoc-](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<span id="page-74-0"></span>**7 References**

**[1]** Glossary

<span id="page-74-4"></span>**[3]** Meta-model,

release 4.4.0

2004,

<span id="page-74-3"></span>**[8]** XML Schema 1.0,

**[11]** MSR-TR-CAP,

<span id="page-74-8"></span>**[12]** MSR-SW,

<span id="page-74-9"></span>**[13]** XHTML,

<span id="page-74-1"></span>**7.1 Normative references to AUTOSAR documents**

<span id="page-74-7"></span>**[2]** Specification of Interoperability of AUTOSAR Tools AUTOSAR\_TR\_InteroperabilityOfAutosarTools.pdf

AUTOSAR\_TPS\_GenericStructureTemplate.pdf

AUTOSAR\_TPS\_ARXMLSerializationRules.pdf

<span id="page-74-2"></span>**7.2 Normative references to external documents**

<span id="page-74-5"></span>**[5]** XML Metadata Interchange (XMI) Specification version 2.1, <http://www.omg.org/cgi-bin/apps/doc?formal/05-09-01.pdf> **[6]** XML Metadata Interchange (XMI) Specification version 1.2, <http://www.omg.org/cgi-bin/apps/doc?formal/02-01-01.pdf>

AUTOSAR\_TR\_InteroperabilityOfAutosarTools is set to status "obsolete" in

**[7]** XML Information Set (Second Edition), W3C Recommendation 4 February

**[10]** Namespaces in XML 1.0, W3C Recommendation 4 February 2004,

<http://www.msr-wg.de/medoc/download/msr-tr-cap/msr-tr-cap.pdf>

AUTOSAR\_TR\_Glossary.pdf.

<span id="page-74-10"></span>**[19]** Generic Structure Template

<span id="page-74-6"></span>**[20]** ARXML Serialization Rules

AUTOSAR\_MMOD\_MetaModel.EAP

Note: The referenced deliverables

<http://www.w3.org/TR/xml-infoset/>

<http://www.w3.org/TR/xmlschema-1> **[9]** Extensible Markup Language (XML) 1.0, <http://www.w3.org/TR/REC-xml/>

<http://www.w3.org/TR/xml-names/>

[en/msrsw\\_v2\\_3\\_0.sl-eadoc.pdf](http://www.msr-wg.de/medoc/download/msrsw/v230/msrsw_v230-eadoc-en/msrsw_v2_3_0.sl-eadoc.pdf)

<http://www.w3.org/TR/xhtml11/>

76 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-75-1"></span>**[14]** Unified Modeling Language: Superstructure, Version 2.0, OMG Available

**[15]** Unified Modeling Language: Infrastructure, Version 2.0. OMG Adopted

<span id="page-75-2"></span>**[16]** Unified Modeling Language OCL, Version 2.0, OMG Available Specification,

<span id="page-75-3"></span>**[17]** Meta-Object Facility MOF, Version 2.0, OMG Available Specification, ptc/04-

**[18]** Carlson, David; Modeling XML Applications with UML, Practical e-Business

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04.pdf>

<http://www.omg.org/cgi-bin/apps/doc?ptc/03-09-15.pdf>

<http://www.omg.org/cgi-bin/apps/doc?ptc/05-06-06.pdf>

<http://www.omg.org/cgi-bin/apps/doc?ptc/04-10-15.pdf>

Specification, ptc/05-07-04.

Specification, ptc/03-09-15.

Applications; Addison Wesley; 2001.

ptc/05-06-06.

<span id="page-75-0"></span>**7.3 Other references**

10-15.

77 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

<span id="page-76-0"></span>**A Specification Item History**

item IDs is shown in the table below.

In the course of the migration of this document from a Technical Report (TR) to a

TPS\_APRXML\_00000 TPS\_XMLSPR\_00000 TPS\_APRXML\_00001 TPS\_XMLSPR\_00001 TPS\_APRXML\_00002 TPS\_XMLSPR\_00002 TPS\_APRXML\_00003 TPS\_XMLSPR\_00003 TPS\_APRXML\_00005 TPS\_XMLSPR\_00005 TPS\_APRXML\_00006 TPS\_XMLSPR\_00006 TPS\_APRXML\_00007 TPS\_XMLSPR\_00007 TPS\_APRXML\_00008 TPS\_XMLSPR\_00008 TPS\_APRXML\_00009 TPS\_XMLSPR\_00009 TPS\_APRXML\_00010 TPS\_XMLSPR\_00010 TPS\_APRXML\_00011 TPS\_XMLSPR\_00011 TPS\_APRXML\_00012 TPS\_XMLSPR\_00012 TPS\_APRXML\_00013 TPS\_XMLSPR\_00013 TPS\_APRXML\_00014 TPS\_XMLSPR\_00014 TPS\_APRXML\_00015 TPS\_XMLSPR\_00015 TPS\_APRXML\_00016 TPS\_XMLSPR\_00016 TPS\_APRXML\_00017 TPS\_XMLSPR\_00017 TPS\_APRXML\_00018 TPS\_XMLSPR\_00018 TPS\_APRXML\_00019 TPS\_XMLSPR\_00019 TPS\_APRXML\_00022 TPS\_XMLSPR\_00022 TPS\_APRXML\_00023 TPS\_XMLSPR\_00023 TPS\_APRXML\_00024 TPS\_XMLSPR\_00024 TPS\_APRXML\_00025 TPS\_XMLSPR\_00025 TPS\_APRXML\_00026 TPS\_XMLSPR\_00026 TPS\_APRXML\_00027 TPS\_XMLSPR\_00027 TPS\_APRXML\_00028 TPS\_XMLSPR\_00028 TPS\_APRXML\_00029 TPS\_XMLSPR\_00029 TPS\_APRXML\_00030 TPS\_XMLSPR\_00030 TPS\_APRXML\_00031 TPS\_XMLSPR\_00031 TPS\_APRXML\_00032 TPS\_XMLSPR\_00032 TPS\_APRXML\_00033 TPS\_XMLSPR\_00033 TPS\_APRXML\_00034 TPS\_XMLSPR\_00034 TPS\_APRXML\_00035 TPS\_XMLSPR\_00035 TPS\_APRXML\_00036 TPS\_XMLSPR\_00036 TPS\_APRXML\_00037 TPS\_XMLSPR\_00037 TPS\_APRXML\_00038 TPS\_XMLSPR\_00038 TPS\_APRXML\_00039 TPS\_XMLSPR\_00039

TR\_APRXML\_XXXXX to TPS\_XMLSPR\_XXXXX. The exact mapping of specification

Template Specification (TPS) the specification item IDs were changed from

**Previous ID Effective ID**

78 of 78 Document ID 122: AUTOSAR\_TPS\_XMLSchemaProductionRules - AUTOSAR Confidential -

TPS\_APRXML\_00040 TPS\_XMLSPR\_00040 TPS\_APRXML\_00041 TPS\_XMLSPR\_00041 TPS\_APRXML\_00042 TPS\_XMLSPR\_00042 TPS\_APRXML\_00043 TPS\_XMLSPR\_00043 TPS\_APRXML\_00044 TPS\_XMLSPR\_00044 TPS\_APRXML\_00045 TPS\_XMLSPR\_00045 TPS\_APRXML\_00046 TPS\_XMLSPR\_00046 TPS\_APRXML\_00047 TPS\_XMLSPR\_00047 TPS\_APRXML\_00054 TPS\_XMLSPR\_00054