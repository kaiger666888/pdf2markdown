**Document Title** ARXML Serialization Rules

**Document Change History**

• No content changes

• Minor clarifications

• Minor clarifications

• no content changes

• no content changes

• no content changes

• editorial changes

Schema location hint

• Initial document structure

published

• Changed Document Status from Final to

• update of pattern for AUTOSAR XML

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

AUTOSAR Release Management

AUTOSAR Release Management

1 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

**Document Identification No** 779

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 ARXML Serialization Rules](#page-9-0) 10

[3 Glossary](#page-19-0) 20

[A Change history of AUTOSAR traceable items](#page-23-0) 24

[lease R4.3.0](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.1.1 Added Traceables](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.1.2 Changed Traceables](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.1.3 Deleted Traceables](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25

[lease R4.3.1](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.2.1 Added Specification Items in R4.3.1](#page-24-3) . . . . . . . . . . . . . . . 25 [A.2.2 Changed Specification Items in R4.3.1](#page-25-0) . . . . . . . . . . . . . 26 [A.2.3 Deleted Specification Items in R4.3.1](#page-25-1) . . . . . . . . . . . . . . 26 [A.2.4 Added Constraints in R4.3.1](#page-25-2) . . . . . . . . . . . . . . . . . . . 26 [A.2.5 Changed Constraints in R4.3.1](#page-25-3) . . . . . . . . . . . . . . . . . . 26 [A.2.6 Deleted Constraints in R4.3.1](#page-25-4) . . . . . . . . . . . . . . . . . . . 26

[lease R4.4.0](#page-25-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.3.1 Added Specification Items in R4.4.0](#page-25-6) . . . . . . . . . . . . . . . 26 [A.3.2 Changed Specification Items in R4.4.0](#page-25-7) . . . . . . . . . . . . . 26 [A.3.3 Deleted Specification Items in R4.4.0](#page-25-8) . . . . . . . . . . . . . . 26 [A.3.4 Added Constraints in R4.4.0](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [A.3.5 Changed Constraints in R4.4.0](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [A.3.6 Deleted Constraints in R4.4.0](#page-26-2) . . . . . . . . . . . . . . . . . . . 27

[lease R19-11](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.4.1 Added Specification Items in R19-11](#page-26-4) . . . . . . . . . . . . . . . 27 [A.4.2 Changed Specification Items in R19-11](#page-26-5) . . . . . . . . . . . . . 27 [A.4.3 Deleted Specification Items in R19-11](#page-26-6) . . . . . . . . . . . . . . 27 [A.4.4 Added Constraints in R19-11](#page-26-7) . . . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-24-2)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-25-5)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-26-3)

3 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

[1.1 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Physical Level](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.1 File separation](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.2 File names](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Data Format](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.1 XML Character Encoding](#page-9-5) . . . . . . . . . . . . . . . . . . . . . 10 [2.2.2 XML Version](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.3 XML Comments and Processing Instructions](#page-10-1) . . . . . . . . . . 11 [2.2.4 XML Root Element](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.5 XML Formatting / Indention](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[A.4.5 Changed Constraints in R19-11](#page-26-8) . . . . . . . . . . . . . . . . . 27 [A.4.6 Deleted Constraints in R19-11](#page-27-0) . . . . . . . . . . . . . . . . . . 28

[lease R20-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.5.1 Added Specification Items in R20-11](#page-27-2) . . . . . . . . . . . . . . . 28 [A.5.2 Changed Specification Items in R20-11](#page-27-3) . . . . . . . . . . . . . 28 [A.5.3 Deleted Specification Items in R20-11](#page-27-4) . . . . . . . . . . . . . . 28 [A.5.4 Added Constraints in R20-11](#page-27-5) . . . . . . . . . . . . . . . . . . . 28 [A.5.5 Changed Constraints in R20-11](#page-27-6) . . . . . . . . . . . . . . . . . 28 [A.5.6 Deleted Constraints in R20-11](#page-27-7) . . . . . . . . . . . . . . . . . . 28

[lease R21-11](#page-27-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.6.1 Added Specification Items in R21-11](#page-27-9) . . . . . . . . . . . . . . . 28 [A.6.2 Changed Specification Items in R21-11](#page-28-0) . . . . . . . . . . . . . 29 [A.6.3 Deleted Specification Items in R21-11](#page-28-1) . . . . . . . . . . . . . . 29 [A.6.4 Added Constraints in R21-11](#page-28-2) . . . . . . . . . . . . . . . . . . . 29 [A.6.5 Changed Constraints in R21-11](#page-28-3) . . . . . . . . . . . . . . . . . 29 [A.6.6 Deleted Constraints in R21-11](#page-28-4) . . . . . . . . . . . . . . . . . . 29

[lease R22-11](#page-28-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [A.7.1 Added Specification Items in R22-11](#page-28-6) . . . . . . . . . . . . . . . 29 [A.7.2 Changed Specification Items in R22-11](#page-28-7) . . . . . . . . . . . . . 29 [A.7.3 Deleted Specification Items in R22-11](#page-28-8) . . . . . . . . . . . . . . 29 [A.7.4 Added Constraints in R22-11](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [A.7.5 Changed Constraints in R22-11](#page-29-1) . . . . . . . . . . . . . . . . . 30 [A.7.6 Deleted Constraints in R22-11](#page-29-2) . . . . . . . . . . . . . . . . . . 30

[lease R23-11](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.8.1 Added Specification Items in R23-11](#page-29-4) . . . . . . . . . . . . . . . 30 [A.8.2 Changed Specification Items in R23-11](#page-29-5) . . . . . . . . . . . . . 30 [A.8.3 Deleted Specification Items in R23-11](#page-29-6) . . . . . . . . . . . . . . 30 [A.8.4 Added Constraints in R23-11](#page-29-7) . . . . . . . . . . . . . . . . . . . 30 [A.8.5 Changed Constraints in R23-11](#page-29-8) . . . . . . . . . . . . . . . . . 30 [A.8.6 Deleted Constraints in R23-11](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [A.8.7 Added Advisories in R23-11](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [A.8.8 Changed Advisories in R23-11](#page-30-2) . . . . . . . . . . . . . . . . . . 31 [A.8.9 Deleted Advisories in R23-11](#page-30-3) . . . . . . . . . . . . . . . . . . . 31

[lease R24-11](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.9.1 Added Specification Items in R24-11](#page-30-5) . . . . . . . . . . . . . . . 31 [A.9.2 Changed Specification Items in R24-11](#page-30-6) . . . . . . . . . . . . . 31 [A.9.3 Deleted Specification Items in R24-11](#page-30-7) . . . . . . . . . . . . . . 31 [A.9.4 Added Constraints in R24-11](#page-30-8) . . . . . . . . . . . . . . . . . . . 31 [A.9.5 Changed Constraints in R24-11](#page-31-0) . . . . . . . . . . . . . . . . . 32 [A.9.6 Deleted Constraints in R24-11](#page-31-1) . . . . . . . . . . . . . . . . . . 32 [A.9.7 Added Advisories in R24-11](#page-31-2) . . . . . . . . . . . . . . . . . . . 32

[A.5 Traceable item history of this document according to AUTOSAR Re-](#page-27-1)

[A.6 Traceable item history of this document according to AUTOSAR Re-](#page-27-8)

[A.7 Traceable item history of this document according to AUTOSAR Re-](#page-28-5)

[A.8 Traceable item history of this document according to AUTOSAR Re-](#page-29-3)

[A.9 Traceable item history of this document according to AUTOSAR Re-](#page-30-4)

4 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

[A.9.8 Changed Advisories in R24-11](#page-31-3) . . . . . . . . . . . . . . . . . . 32 [A.9.9 Deleted Advisories in R24-11](#page-31-4) . . . . . . . . . . . . . . . . . . . 32

[B Mentioned Class Tables](#page-32-0) 33

5 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

**References**

<span id="page-5-2"></span>[3] System Template

<span id="page-5-4"></span>[5] Meta Model

<span id="page-5-0"></span>[1] AUTOSAR XML Schema Production Rules

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<span id="page-5-11"></span>[12] Software Process Engineering Meta-Model Specification

<span id="page-5-10"></span>[11] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

6 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-5-7"></span>[8] Extensible Markup Language (XML), v1.0

<http://www.w3.org/TR/xmlschema-1>

<http://www.omg.org/spec/SPEM/2.0/>

<http://www.w3.org/TR/REC-xml/>

<span id="page-5-5"></span>[6] Meta Model-generated XML Schema AUTOSAR\_FO\_MMOD\_XMLSchema

<span id="page-5-6"></span>[7] Standardization Template

<span id="page-5-9"></span>[10] Generic Structure Template

cation, ptc/05-07-04

<span id="page-5-8"></span>[9] XML Schema 1.0

<span id="page-5-3"></span>[4] Specification of ECU Configuration

<span id="page-5-1"></span>[2] Software Component Template

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR TPS ECUConfigurationTemplate

<span id="page-6-0"></span>**1 Introduction**

encoding.

etc.

AUTOSAR XML schema. Benefits include:

specification) and other template specifications:

AUTOSAR TPS SoftwareComponentTemplate

AUTOSAR TPS GenericStructureTemplate

the physical representation and the XML data format.

AUTOSAR TPS ARXMLSerializationRules

XML Schema Production Rules [\[1\]](#page-5-0) (see figure [1.2\)](#page-7-1).

Template [\[4\]](#page-5-3), etc. address the data structure and its semantics.

This document specifies rules on how AUTOSAR models are serialized into AUTOSAR XML descriptions. The intention of this specification is to support the interoperability between AUTOSAR tools by specifying additional constraints on the AUTOSAR XML descriptions that go beyond the definition of the XML structure that is defined by the

• Comparison of AUTOSAR XML descriptions is simplified by defining a normalized representation that avoids meaningless differences such as indention, character

• Effort for tool implementation is reduced by restricting the amount of different flavors of XML. E.g. different namespace prefixes, character encoding, files names,

AUTOSAR template specifications define the AUTOSAR Data Exchange Format. Figure [1.1](#page-6-1) shows the relationship between the AUTOSAR ARXML Serialization Rules (this

• The AUTOSAR XML Schema Production Rules [\[1\]](#page-5-0) and this document focus on

• The Software Component Template [\[2\]](#page-5-1), System Template [\[3\]](#page-5-2), ECU Configuration

Content and Semantics (AUTOSAR specific Data Structure and Semantics

AUTOSAR TPS SystemTemplate

AUTOSAR TPS

Physical Representation and XML Data Format (General File System and XML Processing)

<span id="page-6-1"></span>**Figure 1.1: Overview Template Specifications**

AUTOSAR formalizes and maintains the data structure and semantics of the AUTOSAR Data Exchange Format in the AUTOSAR Meta Model [\[5\]](#page-5-4). The mapping between that meta model and the AUTOSAR XML Schema [\[6\]](#page-5-5) is described in AUTOSAR

An AUTOSAR Tool that produces an AUTOSAR XML Description has to serialize the AUTOSAR model in a way that it validates successfully against the AUTOSAR XML

7 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

StandardizationTemplate AUTOSAR TPS <other>

AUTOSAR TPS XMLSchemaProductionRules

AUTOSAR MMOD XML Schema

AUTOSAR XML Description

InstanceOf

Schema. Additional constraints that go beyond XML Schema validation are described

AUTOSAR TPS XML SchemaProductionRules

AUTOSAR TPS ARXML SerializationRules

<span id="page-7-1"></span>**Figure 1.2: Relationship between XML Schema Production Rules and ARXML Serializa-**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-33-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-33-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

8 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

in this document.

**tion Rules**

tool.

AUTOSAR MMOD Meta-Model

AUTOSAR User Model

<span id="page-7-0"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

InstanceOf

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-32-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

9 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

extract shall be applied when the Ecu configuration for the Com stack is created.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the following meaning:

field.

([\[7\]](#page-5-6)).

ventions of the standard.

Traceability ([\[7\]](#page-5-6)).

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

<span id="page-9-0"></span>**2 ARXML Serialization Rules**

<span id="page-9-8"></span>**[TPS\_ASR\_00001] File separation** dAn AUTOSAR model may be shipped in several

<span id="page-9-9"></span>**[TPS\_ASR\_00002] File Name Extension: .arxml** dAUTOSAR XML descriptions shall

<span id="page-9-10"></span>**[TPS\_ASR\_00003] File Name Length** dThe maximum length of the filename is re-

In order to support a direct comparison of AUTOSAR XML descriptions with a text comparison tool it is essential that the XML is generated in a reliable and standardized

<span id="page-9-6"></span>**[TPS\_ASR\_00004] UTF-8 Character Encoding** dThe character encoding of

<span id="page-9-7"></span>**[TPS\_ASR\_00005] UTF-8 Encoding in XML Declaration** dAUTOSAR XML descrip-

10 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

AUTOSAR XML descriptions shall be UTF-8. No other encodings are allowed.c

tions shall start with an XML declaration that declares UTF-8 encoding.c

Some files could contain data types others could contain interfaces, etc.

use the file extension ".arxml" (short for AUTOSAR XML).c

<span id="page-9-1"></span>**2.1 Physical Level**

<span id="page-9-2"></span>**2.1.1 File separation**

**Example 2.1**

<span id="page-9-3"></span>**2.1.2 File names**

stricted to 255 characters.c

<span id="page-9-5"></span>**2.2.1 XML Character Encoding**

<span id="page-9-4"></span>**2.2 Data Format**

manner.

**Example 2.2**

AUTOSAR XML description files.c

<?xml .... encoding="UTF-8"?>

with a "UTF Byte Order Mask" (BOM).c

described in the XML declaration.

<?xml version="1.0" .... ?>

information.

**Example 2.3**

comments.c

<span id="page-10-0"></span>**2.2.2 XML Version**

stream in order to communicate information about:

• The endianness of the Unicode encoding

• The fact that the stream is encoded in Unicode

XML version 1.0 [\[8\]](#page-5-7). No other XML version is allowed.c

<span id="page-10-1"></span>**2.2.3 XML Comments and Processing Instructions**

• Which Unicode encoding is used (UTF-8, UTF-16, ...)

<span id="page-10-3"></span>**[TPS\_ASR\_00006] Avoid UTF BOM** dAUTOSAR XML descriptions should NOT start

The byte order mask is a Unicode character that can be used at the start of a text

According to [\[TPS\\_ASR\\_00004\]](#page-9-6) and [\[TPS\\_ASR\\_00005\]](#page-9-7) the character encoding of AUTOSAR XML descriptions shall be UTF-8 and this information shall be explicitly

UTF-8 is agnostic of the endianness. Thus, using a BOM does not add additional

<span id="page-10-4"></span>**[TPS\_ASR\_00007] XML Version 1.0** dAUTOSAR XML descriptions shall conform to

<span id="page-10-2"></span>**[TPS\_ASR\_00008] XML Version 1.0 in XML Declaration** dAUTOSAR XML descrip-

<span id="page-10-5"></span>**[TPS\_ASR\_00009] XML Comments** dAUTOSAR XML descriptions may contain XML

Note: XML comments do not contribute to the actual AUTOSAR model. AUTOSAR tools may silently ignore XML comments and do not need to serialize them again.

11 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

tions shall start with an XML declaration that declares XML version 1.0 [\[8\]](#page-5-7).c

<span id="page-11-2"></span>**[TPS\_ASR\_00010] XML Processing Instructions** dAn AUTOSAR XML description

Note: AUTOSAR tools may silently ignore XML Processing instructions and do not

Traditionally, AUTOSAR has implemented a three-element version scheme consisting of major, minor, and patch version. Versions specified this way have been used in ARXML files as part of the definition of the xsi:schemaLocation, for example:

With the advent of the AUTOSAR adaptive platform, AUTOSAR decided to implement a different versioning scheme for the releases of the adaptive platform (the classic

This new version scheme for the adaptive platform consists of just two elements, the

The original approach was to simply use the two-element scheme of the adaptive releases also for the definition of the xsi:schemaLocation for ARXML files containing

Over time, this approach would have created a hard-to-disentangle history of threeelement and two-element values for xsi:schemaLocation and it would have been hard to guess which releases of the AUTOSAR XML Schema were actually backwards-

In order to mitigate the problem, AUTOSAR also decided to invent a completely new versioning scheme for the schema releases, independent of whether the individual schema release would be triggered by the AUTOSAR classic platform or the AUTOSAR

The new versioning scheme for being used in the xsi:schemaLocation foresees the existence of just one element, a positive number that is increased with every AUTOSAR release, whether the release focuses on the classic or adaptive platform does not mat-

<span id="page-11-1"></span><sup>1</sup>The only exception from this rule is the declaration of the XML version and the XML character encoding. These processing instructions shall be supported as required by [\[TPS\\_ASR\\_00005\]](#page-9-7) and

12 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_00044.xsd"

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_2017-03.xsd"

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-3-0.xsd"

platform would just keep the existing approach to versioning).

may contain XML processing instructions.[1](#page-11-1)c

need to serialize them again.

<span id="page-11-0"></span>**2.2.4 XML Root Element**

year and month of release.

models for the adaptive platform.

compatible to a given ARXML file.

adaptive platform.

[\[TPS\\_ASR\\_00008\]](#page-10-2)

ter.

Each value of the one element in the xsi:schemaLocation can be unambiguously identified with a specific AUTOSAR release. Plus, it is still easily possible to understand

The XML schema contains the latest releases of the AUTOSAR standards. This means that there is no dedicated AUTOSAR XML schema that contains only model elements

<span id="page-12-1"></span>**[TPS\_ASR\_00011] AUTOSAR XML Namespace** dThe AUTOSAR XML namespace

The namespace is kept across multiple releases of the AUTOSAR XML Schema as long as backward compatibility is kept. <major> and <minor> are the major and minor version numbers of the AUTOSAR release that starts a sequence of backwards

The XML namespace http://autosar.org/schema/r4.0 corresponds to the AUTOSAR XML Schema of AUTOSAR releases 4.0.1. The AUTOSAR XML Schema of the following releases (4.0.2, 4.0.3, 4.1.0, 4.1.1, 4.1.2, 4.1.3, 4,2.1, 4.2.2, 4.3.0, etc.) are

<span id="page-12-0"></span>**[TPS\_ASR\_00017] AUTOSAR XML Namespace Declaration** dThe AUTOSAR XML namespace is the default namespace. No namespace prefix shall be applied for

<span id="page-12-2"></span>**[TPS\_ASR\_00018] No Third-Party XML Namespaces** dThe only valid XML names-

• the AUTOSAR XML namespace (http://autosar.org/schema/r<major>.<minor>)

• the XML Schema Instance namespace (http://www.w3.org/2001/XMLSchema-

13 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

the backwards compatibility status of a given ARXML file.

of AUTOSAR classic or adaptive platform.

for all AUTOSAR XML elements and attributes is

intended to be backwards compatible to this release.

<AUTOSAR xmlns="http://autosar.org/schema/r4.0" ... >

<AR:AUTOSAR xmlns:AR="http://autosar.org/schema/r4.0" ... >

paces that are allowed in AUTOSAR XML descriptions are:

No other Third-Party XML namespaces are allowed.c

http://autosar.org/schema/r<major>.<minor>.

compatible AUTOSAR XML Schema.c

**Example 2.4**

**Example 2.5**

instead of

AUTOSAR elements.c

[\[TPS\\_ASR\\_00017\]](#page-12-0) and

instance)

<span id="page-13-1"></span>**[TPS\_ASR\_00012] AUTOSAR Revision Declaration** dThe AUTOSAR XML description shall declare the AUTOSAR revision which was the basis for its **creation** via the schema location hint URI [\[TPS\\_ASR\\_00013\]](#page-13-0) that is mapped to the AUTOSAR name-

The attribute xsi:schemaLocation and the declaration of the AUTOSAR schema

Note: According to the W3C XML Schema specification [\[9\]](#page-5-8), chapter 4.3.2 "How schema definitions are located on the Web", the attribute xsi:schemalocation specifies pairs of URI references (one for the XML namespace, and one for a hint as to the location of a

It is expected that a tool that validates a AUTOSAR XML descriptions is able to identify

This approach allows the validation of AUTOSAR XML descriptions against newer AUTOSAR XML Schema as long as the AUTOSAR XML Schema is backwards com-

Additionally, the tool can try to validate the AUTOSAR XML description against an older AUTOSAR XML Schema as long as the AUTOSAR XML description does not

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-3-0.xsd>

<span id="page-13-0"></span>**[TPS\_ASR\_00013] Pattern for AUTOSAR XML Schema location hint URI** dThe AUTOSAR XML Schema location hint URI in the AUTOSAR XML description shall be the file name of a XML Schema document provided by AUTOSAR. This file

{number} corresponds to the specific AUTOSAR release the given AUTOSAR XML

In particular no path shall be part of the AUTOSAR XML Schema location hint

14 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

Example of AUTOSAR XML Root Element is provided in the listing below:

**xmlns:xsi=''http://www.w3.org/2001/XMLSchema-instance**''

**<?xml version=''1.0**'' **encoding=''UTF-8**''**?>**

Example of a AUTOSAR revision declaration for AUTOSAR revision 4.3.0:

space [\[TPS\\_ASR\\_00011\]](#page-12-1) in the xsi:schemaLocation attribute.

location hint for the AUTOSAR namespace is mandatory.c

schema document defining names for that XML namespace).

an appropriate XML Schema document in its own resources.

patible.

use newer features.

name follows the pattern:

Schema belongs to.

**<AUTOSAR**

URI.c

AUTOSAR\_{number}.xsd

**Example 2.6**

<AUTOSAR ...

</AUTOSAR>

**xsi:schemaLocation=''{AUTOSAR XML Namespace} {Revision Hint URI}**''

The formatting and indention that is specified in this section does not change the se-

The main purpose is the reduction of meaningless differences when comparing two AUTOSAR XML descriptions using textual diff tools. The XML description should be

tag

NewLine means in particular:

• indentation should be 2 characters per level • the start tag of the element should be on a new line

<L-1 L="EN">This

*keepWhitespace* White space in the element should be kept as is.

5

15 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

• the XML attributes should be sorted alphabetically. If more than one XML attribute, each one should be on its own line

• the start should be indented according to the nesting level of XML

• the end tag should be on a new line and indented like the start tag • the content should be indented one step more than the start tag

The element should start on a new line. The end tag should be in the same line as the start tag and the content of the element.

Surrounding whitespace of the element should not be changed. No new line should be inserted before or after the tags. Whitespace within the element should not be changed. In the following example the element <E> is formatted according to the *InLine* approach.

is <E>bold</E> style </L-1>

<span id="page-14-1"></span>**[TPS\_ASR\_00019] Formating of AUTOSAR XML Descriptions** d

**xmlns=''{AUTOSAR XML Namespace}**''**>**

**<!-- model content -->**

<span id="page-14-0"></span>**2.2.5 XML Formatting / Indention**

formatted as shown in [\[TPS\\_ASR\\_00019\]](#page-14-1).

default approach *NewLine*: Element is a

Primitives (either modeled as UML-attribute or as aggregation of a primitive)

Properties of

atpMixedString

[VerbatimString](#page-36-0) elements with xml: space set to preserve

**Applied to Strategy Description**

block of its own

*OneLine* Element is displayed in one line

*InLine*: Element is floating within text

mantics of the AUTOSAR model.

**</AUTOSAR>**

**NormalizeWhitespace**

4

character

• leading and trailing whitespace should be removed

• carriage returns should be replaced by blank

• no wrapping should be performed

• consecutive white spaces should be replaced by a single blank

• child(inline)-elements should be treated as one non whitespace

**-->**

*normalizeWhitespace* Normalize whitespace includes:

**<SHORT-NAME>**Perc**</SHORT-NAME> <!-- OneLine --> <DESC> <!-- NewLine --> <L-2 L=**"EN"**>**a percentage...**</L-2> <!-- OneLine -->**

**<DISPLAY-NAME>**%**</DISPLAY-NAME> <!-- OneLine -->**

**<SHORT-NAME>**PercPerSec**</SHORT-NAME> <!-- OneLine --> <DESC> <!-- NewLine --> <L-2 L=**"EN"**>**time-derivative of percent**</L-2> <!-- NewLine**

**<DISPLAY-NAME>**%/s**</DISPLAY-NAME> <!-- OneLine -->**

elements should be serialized as start/end tag, not as 'emptytag'.c

**Listing 2.1: Serialization Example**

<span id="page-15-2"></span>**[TPS\_ASR\_00015] Empty elements represented by start-end tag pairs** dEmpty

An empty VALUE tag should be serialized as <VALUE></VALUE> instead of the tech-

<span id="page-15-1"></span>**[TPS\_ASR\_00016] No empty wrappers** dSome attributes and references in

The AUTOSAR XML description should not contain incomplete hierarchies. The se-

These rules applies for attributes, aggregations and references for which the following

16 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

AUTOSAR models are mapped to a hierarchy of two or more XML elements.

mantics of those incomplete hierarchies is equivalent to "the value is not set".

The following example [2.1](#page-15-0) illustrates these approaches:

elements with no xml: space or set to default

c

<span id="page-15-0"></span>**<UNIT>**

**</DESC>**

**</DESC>**

**Example 2.7**

nically possible alternative <VALUE/>.

XML Schema production rules apply [\[1\]](#page-5-0):

**</UNIT>**

**</UNIT> <UNIT>**

• [TPS\_XMLSPR\_00008] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00009] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00023] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00022] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00010] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00011] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00012] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00014] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00017] XML Schema production rule: reference property repre-

Example of a **valid** AUTOSAR XML description according to [\[TPS\\_ASR\\_00016\]](#page-15-1):

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00053.xsd"**>**

**Listing 2.2: Valid example for hierarchy**

Example of an **invalid** AUTOSAR XML description according to [\[TPS\\_ASR\\_00016\]](#page-15-1):

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00053.xsd"**>**

**Listing 2.3: Invalid example for hierarchy**

The AUTOSAR meta model explicitly defines if the order of elements that are owned

17 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

resentation (1111)

resentation (1101)

resentation (1100)

resentation (1011)

resentation (1001)

resentation (0111)

resentation (0101)

resentation (0011)

c

**<AUTOSAR**

**</AUTOSAR>**

**<AUTOSAR**

**</AUTOSAR>**

**<!-- .... -->**

**<AR-PACKAGES> </AR-PACKAGES>**

sentation with role wrapper element

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**xmlns=**"http://autosar.org/schema/r4.0"

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**xmlns=**"http://autosar.org/schema/r4.0"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

by an attribute is relevant. The order of an attribute is relevant if

• the attribute is owned by a mixed content class (a class with stereotype «atp-Mixed» or «atpMixedString» as defined by [TPS\_GST\_00024], [TPS\_GST\_-

• the attribute with upper multiplicity > 1 is flagged as {ordered} according to the

Tools shall not change the order of elements whose order is semantically relevant. However, if the order of elements is not relevant, then a tool may serialize the elements

This often results in meaningless differences when comparing AUTOSAR XML descriptions using textual diff tools. In order to reduce those meaningless differences the

<span id="page-17-0"></span>**[TPS\_ASR\_00014] Sorting elements if their order is semantically meaningless** d Attributes with upper multiplicity greater than 1 whose order of elements is semantically meaningless (i.e. the collection is not qualified as {ordered} and not owned by a class with stereotype atpMixed or atpMixedString) should be serialized

1. If the AUTOSAR meta model decorates the aggregation or reference with stereotype atpSplitable, then the contained elements shall be sorted alphabetically in ascending order using a key that is calculated according to the expression

If, for example, the tag atp.Splitkey is set to the value "short-Name,variationPoint.shortLabel", then the elements shall be sorted by a sorting key that is calculated out of the concatenation of the values of the OCL

2. If no decoration with atpSplitable exists, then the sorting key shall be constructed of all properties of the aggregated class stereotyped with

An element, where the value of a property that is decorated with the stereotype atpIdentityContributor exists, precedes in the sorting order another

If the attribute is of kind *reference*, then the following rule applies: The sorting key is either the specified absolute [shortName](#page-34-0) path, see [TPS\_GST\_00169], or the combination of the [base](#page-34-1) attribute with the relative path according to [TPS\_-

In case of array elements, the [index](#page-34-2) is also appended to the sorting key.

18 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

00025], [TPS\_GST\_00032] in [\[10\]](#page-5-9)) or

mentioned in the generated atp.Splitkey.

expressions in the atp.Splitkey:

shortName + "," + variationPoint.shortLabel.

shortName,shortLabel,variationPoint.shortLabel.

element where the value of this property does not exist.

atpIdentityContributor, for example:

UML specification [\[11\]](#page-5-10).

in an arbitrary order.

following rules should apply.

using the following heuristics:

GST\_00170].

The strategy for calculation of the sort key might not be able to calculate unique keys

For those cases, the producing tool should define its own custom strategy in order to ensure deterministic serialization of elements for which the order is semantically

19 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

for all sets of elements. This is a known limitation.

meaningless.c

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[12\]](#page-5-11)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

20 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: [PortPrototype](#page-33-0), [PostBuildVariantCriterion](#page-33-1), [SwSystem-](#page-35-0)

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-19-0"></span>**3 Glossary**

[const](#page-35-0).

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

**AUTOSAR Partial Model** In AUTOSAR, the possible partitioning of models is marked

**AUTOSAR Processor Tool** An AUTOSAR Tool used to create non-AUTOSAR files by processing information from AUTOSAR XML files. Example: RTE Generator

**AUTOSAR Specification Element** An AUTOSAR Specification Element is a named

**AUTOSAR Template** The term "Template" is used in AUTOSAR to describe the for-

**AUTOSAR Validation Tool** A specialized AUTOSAR Tool which is able to check an

**AUTOSAR XML Schema** This is a W3C XML schema that defines the language for

**Blueprint** This is a model from which other models can be derived by copy and re-

**Life Cycle** Life Cycle is the course of development/evolutionary stages of a model

**Meta-Model** This defines the building blocks of a model. In that sense, a Meta-Model

**Meta-Data** This includes pertinent information about data, including information about

**Model** A Model is an simplified representation of reality. The model represents the

**Partial Model** This is a part of a model which is intended to be persisted in one par-

**Pattern in GST** This is an approach to simplify the definition of the meta model by ap-

21 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

plying a model transformation. This transformation creates an enhanced model

exchanging AUTOSAR models. This Schema is derived from the AUTOSAR meta-model. The AUTOSAR XML Schema defines the AUTOSAR data exchange

finement. Note that in contrast to meta model resp. types, this process is *not* an

element that is part of an AUTOSAR specification. Examples: requirement, constraint, specification item, class or attribute in the meta model, methodology, de-

mat different kinds of descriptions. The term template comes from the idea, that AUTOSAR defines a kind of form which shall be filled out in order to describe a

fulfill all semantic constraints applicable to an AUTOSAR model.

liverable, methodology activity, model element, bsw module etc.

In fact the AUTOSAR templates are now defined as a meta-model.

model. The filled form is then called the description.

AUTOSAR model against the rules defined by a profile.

**Instance** Generally this is a particular exemplar of a model or of a type.

the authorship, versioning, access-rights, timestamps etc.

format.

instantiation.

ticular artifact.

element during its life time.

out of an annotated model.

represents the language for building models.

aspects suitable for an intended purpose.

in the meta-model by atpSplitable. One partial model is represented in an AUTOSAR XML description by one file. The partial model does not need to

**Profile Authoring Support Data** Data that is used for efficient authoring of a profile.

**Profile Authoring Tool** A specialized AUTOSAR Tool which focuses on the authoring

**Profile Compatibility Checker Tool** A specialized AUTOSAR Tool which focuses on

**Profile Consistency Checker Tool** A specialized AUTOSAR Tool which focuses on

**Property** A property is a structural feature of an object. As an example a "connector"

**Prototype** This is the implementation of a role of a type within the definition of another

**Variability** Variability of a system is its quality to describe a set of variants. These

**Variant** A system variant is a concrete realization of a system, so that all its proper-

**Variation Binding** A variant is the result of a variation binding process that resolves

**Variation Binding Time** The variation binding time determines the step in the methodology at which the variability given by a set of variable properties is resolved.

22 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

ties have been set respectively selected. The software system has no variability

the variability of the system by assigning particular values/selections to all the

variants are characterized by variant specific property settings and / or selections. As an example, such a system property selection manifests itself in a particular

type. In other words a type may contain Prototypes that in turn are typed by "Types". Each one of these prototypes becomes an instance when this type is

model assets (blueprints)

assistance using more formal algorithms.

has the properties "receive port" and "send port"

**Value** This is a particular value assigned to a "Definition".

This is implemented using the atpVariation.

This is implemented using [EvaluatedVariantSet](#page-32-2).

anymore with respect to the binding time.

This is implemented by [VariationPoint](#page-35-1).

"receive port" for a connection.

system's properties.

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties.

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

23 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by [VariationPoint](#page-35-1).

system context for the selection / setting of a concrete variant.

[TR\_IOAT\_00010] AUTOSAR tool SHALL

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_APRXML\_00049] UTF-8 Character

[TR\_APRXML\_00050] UTF-8 Encoding in

[TR\_APRXML\_00051] Avoid UTF BOM

[TR\_IOAT\_00012] AUTOSAR tool SHALL support AUTOSAR XML descriptions

[TR\_IOAT\_00012] AUTOSAR tool SHALL support AUTOSAR XML descriptions

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_APRXML\_00035] XML schema version,

[TR\_APRXML\_00052] AUTOSAR

namespace declaration

<span id="page-23-0"></span>**A Change history of AUTOSAR traceable items**

**ID Heading Origin in R4.2.2**

[\[TPS\\_ASR\\_00003\]](#page-9-10) File Name Length Subset of:

UTF-8 Encoding in XML

[\[TPS\\_ASR\\_00006\]](#page-10-3) Avoid UTF BOM Replaces:

XML version 1.0 in XML

**AUTOSAR Release R4.3.0**

[\[TPS\\_ASR\\_00002\]](#page-9-9) File Name Extension: .arxml

[\[TPS\\_ASR\\_00004\]](#page-9-6) UTF-8 Character Encoding

[\[TPS\\_ASR\\_00007\]](#page-10-4) XML version 1.0

[\[TPS\\_ASR\\_00009\]](#page-10-5) XML Comments

Declaration

Declaration

[\[TPS\\_ASR\\_00010\]](#page-11-2) XML Processing Instructions

[\[TPS\\_ASR\\_00011\]](#page-12-1) AUTOSAR XML Namespace

<span id="page-23-2"></span>**A.1.1 Added Traceables**

[\[TPS\\_ASR\\_00005\]](#page-9-7)

[\[TPS\\_ASR\\_00008\]](#page-10-2)

[\[TPS\\_ASR\\_00001\]](#page-9-8) File separation

<span id="page-23-1"></span>**A.1 Traceable item history of this document according to**

Extends:

Subset of:

Replaces:

Encoding

Replaces:

Subset of:

Subset of:

Subset of:

Subset of:

explanatory text)

explanatory text)

Supplements:

Subset of:

5

24 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

support sets of files

explanatory text)

[TR\_IOAT\_00069]

XML Declaration

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

[\[1\]](#page-5-0) chapter "XML description production"

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl.

4

Subset of:

Subset of:

Subset of:

Subset of:

wrappers

wrappers

Subset of:

Subset of:

explanatory text)

explanatory text)

explanatory text)

explanatory text)

explanatory text)

[\[TPS\\_ASR\\_00012\]](#page-13-1) AUTOSAR Revision Declaration

Hint URI

[\[TPS\\_ASR\\_00014\]](#page-17-0) Order of Elements

Pattern for AUTOSAR Revision

Empty elements represented by

[\[TPS\\_ASR\\_00016\]](#page-15-1) No empty wrappers Replaces: [TR\_IOAT\_00075] No empty

[\[TPS\\_ASR\\_00017\]](#page-12-0) No empty wrappers Replaces: [TR\_IOAT\_00075] No empty

**Table A.1: Changed Specification Items in 4.3.0**

<span id="page-24-2"></span>**A.2 Traceable item history of this document according to**

25 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

start-end tag pairs

No Third-Party XML Namespaces

Descriptions

**AUTOSAR Release R4.3.1**

<span id="page-24-3"></span>**A.2.1 Added Specification Items in R4.3.1**

Formating of AUTOSAR XML

[\[TPS\\_ASR\\_00013\]](#page-13-0)

[\[TPS\\_ASR\\_00015\]](#page-15-2)

[\[TPS\\_ASR\\_00018\]](#page-12-2)

[\[TPS\\_ASR\\_00019\]](#page-14-1)

none

none

none

<span id="page-24-0"></span>**A.1.2 Changed Traceables**

<span id="page-24-1"></span>**A.1.3 Deleted Traceables**

<span id="page-25-0"></span>**A.2.2 Changed Specification Items in R4.3.1**

<span id="page-25-1"></span>**A.2.3 Deleted Specification Items in R4.3.1**

<span id="page-25-2"></span>**A.2.4 Added Constraints in R4.3.1**

<span id="page-25-3"></span>**A.2.5 Changed Constraints in R4.3.1**

<span id="page-25-4"></span>**A.2.6 Deleted Constraints in R4.3.1**

**AUTOSAR Release R4.4.0**

<span id="page-25-6"></span>**A.3.1 Added Specification Items in R4.4.0**

<span id="page-25-7"></span>**A.3.2 Changed Specification Items in R4.4.0**

<span id="page-25-8"></span>**A.3.3 Deleted Specification Items in R4.4.0**

<span id="page-25-5"></span>**A.3 Traceable item history of this document according to**

26 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

none

<span id="page-26-0"></span>**A.3.4 Added Constraints in R4.4.0**

<span id="page-26-1"></span>**A.3.5 Changed Constraints in R4.4.0**

<span id="page-26-2"></span>**A.3.6 Deleted Constraints in R4.4.0**

**AUTOSAR Release R19-11**

<span id="page-26-4"></span>**A.4.1 Added Specification Items in R19-11**

<span id="page-26-5"></span>**A.4.2 Changed Specification Items in R19-11**

<span id="page-26-6"></span>**A.4.3 Deleted Specification Items in R19-11**

<span id="page-26-7"></span>**A.4.4 Added Constraints in R19-11**

<span id="page-26-8"></span>**A.4.5 Changed Constraints in R19-11**

<span id="page-26-3"></span>**A.4 Traceable item history of this document according to**

27 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

none

<span id="page-27-0"></span>**A.4.6 Deleted Constraints in R19-11**

**AUTOSAR Release R20-11**

<span id="page-27-2"></span>**A.5.1 Added Specification Items in R20-11**

<span id="page-27-3"></span>**A.5.2 Changed Specification Items in R20-11**

<span id="page-27-4"></span>**A.5.3 Deleted Specification Items in R20-11**

<span id="page-27-5"></span>**A.5.4 Added Constraints in R20-11**

<span id="page-27-6"></span>**A.5.5 Changed Constraints in R20-11**

<span id="page-27-7"></span>**A.5.6 Deleted Constraints in R20-11**

**AUTOSAR Release R21-11**

<span id="page-27-9"></span>**A.6.1 Added Specification Items in R21-11**

<span id="page-27-1"></span>**A.5 Traceable item history of this document according to**

<span id="page-27-8"></span>**A.6 Traceable item history of this document according to**

28 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

none

<span id="page-28-0"></span>**A.6.2 Changed Specification Items in R21-11**

<span id="page-28-1"></span>**A.6.3 Deleted Specification Items in R21-11**

<span id="page-28-2"></span>**A.6.4 Added Constraints in R21-11**

<span id="page-28-3"></span>**A.6.5 Changed Constraints in R21-11**

<span id="page-28-4"></span>**A.6.6 Deleted Constraints in R21-11**

**AUTOSAR Release R22-11**

<span id="page-28-6"></span>**A.7.1 Added Specification Items in R22-11**

<span id="page-28-7"></span>**A.7.2 Changed Specification Items in R22-11**

<span id="page-28-8"></span>**A.7.3 Deleted Specification Items in R22-11**

**Number Heading**

<span id="page-28-5"></span>**A.7 Traceable item history of this document according to**

**Table A.2: Changed Specification Items in R22-11**

29 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

[\[TPS\\_ASR\\_00014\]](#page-17-0) Sorting elements if their order is semantically meaningless

none

none

none

none

none

none

<span id="page-29-0"></span>**A.7.4 Added Constraints in R22-11**

<span id="page-29-1"></span>**A.7.5 Changed Constraints in R22-11**

<span id="page-29-2"></span>**A.7.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-29-4"></span>**A.8.1 Added Specification Items in R23-11**

<span id="page-29-5"></span>**A.8.2 Changed Specification Items in R23-11**

<span id="page-29-6"></span>**A.8.3 Deleted Specification Items in R23-11**

<span id="page-29-7"></span>**A.8.4 Added Constraints in R23-11**

<span id="page-29-8"></span>**A.8.5 Changed Constraints in R23-11**

[\[TPS\\_ASR\\_00019\]](#page-14-1) Formating of AUTOSAR XML Descriptions

**Number Heading**

<span id="page-29-3"></span>**A.8 Traceable item history of this document according to**

**Table A.3: Changed Specification Items in R23-11**

30 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

<span id="page-30-0"></span>**A.8.6 Deleted Constraints in R23-11**

<span id="page-30-1"></span>**A.8.7 Added Advisories in R23-11**

<span id="page-30-2"></span>**A.8.8 Changed Advisories in R23-11**

<span id="page-30-3"></span>**A.8.9 Deleted Advisories in R23-11**

**AUTOSAR Release R24-11**

<span id="page-30-5"></span>**A.9.1 Added Specification Items in R24-11**

<span id="page-30-6"></span>**A.9.2 Changed Specification Items in R24-11**

<span id="page-30-7"></span>**A.9.3 Deleted Specification Items in R24-11**

<span id="page-30-8"></span>**A.9.4 Added Constraints in R24-11**

<span id="page-30-4"></span>**A.9 Traceable item history of this document according to**

31 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

none

<span id="page-31-0"></span>**A.9.5 Changed Constraints in R24-11**

<span id="page-31-1"></span>**A.9.6 Deleted Constraints in R24-11**

<span id="page-31-2"></span>**A.9.7 Added Advisories in R24-11**

<span id="page-31-3"></span>**A.9.8 Changed Advisories in R24-11**

<span id="page-31-4"></span>**A.9.9 Deleted Advisories in R24-11**

32 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

none

none

none

none

<span id="page-32-0"></span>**B Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-32-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Class* **AUTOSAR**

*Base ARObject*

*Class* **EvaluatedVariantSet**

particular variants.

EvaluatedVariantSets.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

valid for the given evaluatedVariants.

be used as an intermediate headline in the table column.

**Tags:** atp.recommendedPackage=EvaluatedVariantSets

fileInfo Comment

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-32-2"></span>**Table B.1: AUTOSAR**

*Note* This meta class represents the ability to express if a set of ARElements is able to support one or more

SystemconstantValue resp. postbuildVariantCriterionValue represents one entry.

5

33 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

In other words, for a given set of evaluatedElements this meta class represents a table of evaluated variants, where each PredefinedVariant represents one column. In this column each descendant sw

In a graphical representation each swSystemconstantValueSet / postBuildVariantCriterionValueSet could

If the approvalStatus is "APPROVED" it expresses that the collection of CollectableElements is known be

Note that the EvaluatedVariantSet is a CollectableElement. This allows to establish a hierarchy of

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:** xml.sequenceOffset=20

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=adminData xml.sequenceOffset=10

directly in the scope of describing specific meta-model semantics.

values are predefined: "APPROVED" and "REJECTED":

Further values can be approved on a per-company basis; within AUTOSAR only "APPROVED" and "REJECTED"

context of the EvaluatedVariants. The approvalStatus applies to this element (and all of its descendants). In other words, the referenced elements are those that were considered when the predefined variant was evaluated.

was evaluated. LowerMultiplicity is set to 0 to support a

variant criterion serving as an enumerator.

• Approved variants are known to work. • Rejected variants are known NOT to work.

should be recognized.

stepwise approach.

CollectableElement \* ref This represents a particular element which is evaluated in

PredefinedVariant \* ref This metaclass represents one particular variant which

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

<span id="page-33-0"></span>**Table B.2: EvaluatedVariantSet**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-34-3)*

<span id="page-33-1"></span>**Table B.3: PortPrototype**

4

approvalStatus NameToken 1 attr Defines the approval status of a predefined variant. Two

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Class* **EvaluatedVariantSet**

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

*Class* **PostBuildVariantCriterion**

*Aggregated by* ARPackage.element

existence of ports.

evaluated Element

evaluated Variant

*Element*, *[Referrable](#page-34-3)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

*PackageableElement*, *[Referrable](#page-34-3)*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

*Base ARElement*, *ARObject*, *AtpDefinition*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

compuMethod CompuMethod 1 ref The compuMethod specifies the possible values for the

**Table B.4: PostBuildVariantCriterion**

34 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

*Primitive* **Ref**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive denotes a name based reference. For detailed syntax see the xsd.pattern.

This primitive is used by the meta-model tools to create the references.

xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*

<span id="page-34-1"></span>base Identifier 0..1 attr This attribute reflects the base to be used for this

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-34-2"></span>index PositiveInteger 0..1 attr This attribute supports the use case to point on specific

**Table B.5: Ref**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-34-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-34-3"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table B.6: Referrable**

35 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

reference.

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

value shall be defined when deriving objects from the

elements in an array. This is in particular required if arrays are used to implement particular data objects. The counting of array indices starts with the value 0, i.e.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

the index of the first array element is 0.

• first slash (relative or absolute reference) [optional]

• a sequence of slashes and Identifiers [optional]

• Identifier [required]

xml.xsd.customType=REF

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

xml.xsd.type=string

**Tags:**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **SwSystemconst**

point.

*Aggregated by* ARPackage.element

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

> PostBuildVariant Condition

blueprint Condition

formalBlueprint Generator

postBuildVariant Condition

swDataDef Props

constants.

*Package* M2::MSR::DataDictionary::SystemConstant

*PackageableElement*, *[Referrable](#page-34-3)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

*Note* This element defines a system constant which serves an input to select a particular variation point. In

*Base ARElement*, *ARObject*, *AtpDefinition*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

**Tags:** atp.recommendedPackage=SwSystemconsts

<span id="page-35-0"></span>particular a system constant serves as an operand of the binding function (swSyscond) in a Variation

Note that the binding process can only happen if a value was assigned to to the referenced system

SwDataDefProps 0..1 aggr This denotes the data definition properties of the system

**Tags:**

variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

DocumentationBlock 0..1 aggr This represents a description that documents how the

from the blueprint.

blueprintCondition.

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

BlueprintGenerator 0..1 aggr This represents a description that documents how the

**Tags:**

point.

5

36 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

**Tags:** xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

**Tags:** xml.sequenceOffset=40

<span id="page-35-1"></span>**Table B.7: SwSystemconst**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

values by a compu method. **Stereotypes:** atpSplitable

atp.Splitkey=swDataDefProps xml.sequenceOffset=40

constant. This supports to express the limits and optionally a conversion within the internal to physical

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

Note that variationPoints are not allowed within a

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the multiplicity is 0..1 in order to support

value shall be defined when deriving objects from the

element, white space should be preserved by applications. It is defined according to xml:space as

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:** xml.sequenceOffset=30

4

sdg Sdg 0..1 aggr An optional special data group is attached to every

shortLabel Identifier 0..1 attr This provides a name to the particular variation point to

swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

<span id="page-36-0"></span>**Table B.8: VariationPoint**

blueprintValue String 0..1 attr This represents a description that documents how the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table B.9: VerbatimString**

37 of 37 Document ID 779: AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

blueprint. **Tags:**

**Tags:**

atp.Status=draft xml.attribute=true

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.name=space xml.nsPrefix=xml

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive represents a string in which white-space needs to be preserved.

xml.xsd.customType=VERBATIM-STRING

*Class* **VariationPoint**

*Primitive* **VerbatimString**

**Tags:**

xml.xsd.type=string

xml.xsd.whiteSpace=preserve *Attribute Type Mult. Kind Note*