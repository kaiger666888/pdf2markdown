**Document Title** ARXML Serialization Rules

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• no content changes

Final to published

Schema location hint

• Initial document structure

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

• editorial changes

• Changed Document Status from

• update of pattern for AUTOSAR XML

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

1 of 26

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 779

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 26

writing from the publisher.

**Table of Contents**

3 of 26

[1 Introduction](#page-4-0) 5

[2 ARXML Serialization Rules](#page-8-0) 9

[3 Glossary](#page-17-0) 18

[A Change History](#page-21-0) 22

[B Mentioned Class Tables](#page-24-8) 25

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

[A.1 Change History of R4.3.0](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.1.1 Added Traceables](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.1.2 Changed Traceables](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [A.1.3 Deleted Traceables](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2 Change History of R4.3.1](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.1 Added Traceables in R4.3.1](#page-22-3) . . . . . . . . . . . . . . . . . . . 23 [A.2.2 Changed Traceables in R4.3.1](#page-22-4) . . . . . . . . . . . . . . . . . 23 [A.2.3 Deleted Traceables in R4.3.1](#page-22-5) . . . . . . . . . . . . . . . . . . 23 [A.2.4 Added Constraints in R4.3.1](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [A.2.5 Changed Constraints in R4.3.1](#page-23-1) . . . . . . . . . . . . . . . . . 24 [A.2.6 Deleted Constraints in R4.3.1](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [A.3 Change History of R4.4.0](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.3.1 Added Traceables in R4.4.0](#page-23-4) . . . . . . . . . . . . . . . . . . . 24 [A.3.2 Changed Traceables in R4.4.0](#page-23-5) . . . . . . . . . . . . . . . . . 24 [A.3.3 Deleted Traceables in R4.4.0](#page-23-6) . . . . . . . . . . . . . . . . . . 24 [A.3.4 Added Constraints in R4.4.0](#page-23-7) . . . . . . . . . . . . . . . . . . 24 [A.3.5 Changed Constraints in R4.4.0](#page-23-8) . . . . . . . . . . . . . . . . . 24 [A.3.6 Deleted Constraints in R4.4.0](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [A.4 Change History of R19-11](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.4.1 Added Traceables in R19-11](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [A.4.2 Changed Traceables in R19-11](#page-24-3) . . . . . . . . . . . . . . . . . 25 [A.4.3 Deleted Traceables in R19-11](#page-24-4) . . . . . . . . . . . . . . . . . 25 [A.4.4 Added Constraints in R19-11](#page-24-5) . . . . . . . . . . . . . . . . . . 25 [A.4.5 Changed Constraints in R19-11](#page-24-6) . . . . . . . . . . . . . . . . 25 [A.4.6 Deleted Constraints in R19-11](#page-24-7) . . . . . . . . . . . . . . . . . 25

[1.1 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Physical Level](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.1.1 File separation](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.1.2 File names](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Data Format](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 XML Character Encoding](#page-8-5) . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 XML Version](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 XML Comments and Processing Instructions](#page-9-1) . . . . . . . . . 10 [2.2.4 XML Root Element](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.5 XML Formating / Indention](#page-13-0) . . . . . . . . . . . . . . . . . . . 14

**References**

<span id="page-3-2"></span>[3] System Template

<span id="page-3-4"></span>[5] Meta Model

<span id="page-3-0"></span>[1] XML Schema Production Rules

<span id="page-3-1"></span>[2] Software Component Template

AUTOSAR\_TPS\_SystemTemplate

<span id="page-3-3"></span>[4] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_MMOD\_MetaModel

<span id="page-3-6"></span>[7] Standardization Template

<span id="page-3-9"></span>[10] Generic Structure Template

cation, ptc/05-07-04

4 of 26

<span id="page-3-8"></span>[9] XML Schema 1.0

<span id="page-3-5"></span>[6] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<span id="page-3-11"></span>[12] Software Process Engineering Meta-Model Specification

<span id="page-3-10"></span>[11] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

<span id="page-3-7"></span>[8] Extensible Markup Language (XML), v1.0

<http://www.w3.org/TR/xmlschema-1>

<http://www.omg.org/spec/SPEM/2.0/>

<http://www.w3.org/TR/REC-xml/>

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-4-0"></span>**1 Introduction**

encoding.

etc.

5 of 26

AUTOSAR XML schema. Benefits include:

specification) and other template specifications:

AUTOSAR TPS GenericStructureTemplate

AUTOSAR TPS SoftwareComponentTemplate

the physical representation and the XML data format.

AUTOSAR TPS ARXMLSerializationRules

Template [\[4\]](#page-3-3), etc. address the data structure and its semantics.

This document specifies rules on how AUTOSAR models are serialized into AUTOSAR XML descriptions. The intention of this specification is to support the interoperability between AUTOSAR tools by specifying additional constraints on the AUTOSAR XML descriptions that go beyond the definition of the XML structure that is defined by the

• Comparison of AUTOSAR XML descriptions is simplified by defining a normalized representation that avoids meaningless differences such as indention, character

• Effort for tool implementation is reduced by restricting the amount of different flavors of XML. E.g. different namespace prefixes, character encoding, files names,

AUTOSAR template specifications define the AUTOSAR Data Exchange Format. Figure [1.1](#page-4-1) shows the relationship between the AUTOSAR ARXML Serialization Rules (this

• The AUTOSAR XML Schema Production Rules [\[1\]](#page-3-0) and this document focus on

• The Software Component Template [\[2\]](#page-3-1), System Template [\[3\]](#page-3-2), ECU Configuration

Content and Semantics (AUTOSAR Specific Data Structure and Semantics)

> AUTOSAR TPS SystemTemplate

Physical Representation and XML Data Format (General File System and XML Processing)

<span id="page-4-1"></span>**Figure 1.1: Overview Template Specifications**

AUTOSAR formalizes and maintains the data structure and semantics of the AUTOSAR Data Exchange Format in the AUTOSAR Meta Model [\[5\]](#page-3-4). The mapping between that meta model and the AUTOSAR XML Schema [\[6\]](#page-3-5) is described in AUTOSAR XML Schema Production Rules [\[1\]](#page-3-0) (see figure [1.2\)](#page-5-1). An AUTOSAR Tool that produces an AUTOSAR XML Description has to serialize the AUTOSAR model in a way that it

— AUTOSAR CONFIDENTIAL —

AUTOSAR TPS StandardizationTemplate

> AUTOSAR TPS XMLSchemaProductionRules

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

AUTOSAR TPS ECUConfigurationTemplate

> AUTOSAR TPS <other>

AUTOSAR MMOD XMLSchema

AUTOSAR XML Description

instanceOf

validates successfully against the AUTOSAR XML Schema. Additional constraints that

AUTOSAR TPS XMLSchemaProductionRules

AUTOSAR TPS ARXMLSerializationRules

**Figure 1.2: Relationship between XML Schema Production Rules and ARXML Serializa-**

Technical terms are typeset in mono spaced font, e.g. PortPrototype. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. PortPrototypes. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

go beyond XML Schema validation are described in this document.

AUTOSAR MMOD MetaModel

instanceOf

<span id="page-5-1"></span>AUTOSAR User Model

<span id="page-5-0"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

**tion Rules**

tool.

*Class* **AUTOSAR**

*Base ARObject*

fileInfo

field.

7 of 26

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

The first rows in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

**Tags:**

notes.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

Comment FileInfoComment 0..1 aggr This represents a possibility to provide a structured

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

**Tags:**xml.sequenceOffset=10

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

intended for example to rpresent disclaimers and legal

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding conventions of the standard. The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

and UML tags of the class are also denoted here.

Template, chapter Support for Traceability ([\[7\]](#page-3-6)).

([\[7\]](#page-3-6)).

<span id="page-8-0"></span>**2 ARXML Serialization Rules**

<span id="page-8-8"></span>**[TPS\_ASR\_00001] File separation** dAn AUTOSAR model may be shipped in several

<span id="page-8-9"></span>**[TPS\_ASR\_00002] File Name Extension: .arxml** dAUTOSAR XML descriptions shall

<span id="page-8-10"></span>**[TPS\_ASR\_00003] File Name Length** dThe maximum length of the filename is re-

In order to support a direct comparison of AUTOSAR XML descriptions with a text comparison tool it is essential that the XML is generated in a reliable and standardized

<span id="page-8-6"></span>**[TPS\_ASR\_00004] UTF-8 Character Encoding** dThe character encoding of

<span id="page-8-7"></span>**[TPS\_ASR\_00005] UTF-8 Encoding in XML Declaration** dAUTOSAR XML descrip-

<span id="page-8-11"></span>**[TPS\_ASR\_00006] Avoid UTF BOM** dAUTOSAR XML descriptions should NOT start

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

AUTOSAR XML descriptions shall be UTF-8. No other encodings are allowed.c*()*

tions shall start with an XML declaration that declares UTF-8 encoding.c*()*

Some files could contain data types others could contain interfaces, etc.

use the file extension ".arxml" (short for AUTOSAR XML).c*()*

<span id="page-8-1"></span>**2.1 Physical Level**

<span id="page-8-2"></span>**2.1.1 File separation**

**Example 2.1**

<span id="page-8-3"></span>**2.1.2 File names**

stricted to 255 characters.c*()*

<span id="page-8-5"></span>**2.2.1 XML Character Encoding**

<?xml .... encoding="UTF-8"?>

with a "UTF Byte Order Mask" (BOM).c*()*

<span id="page-8-4"></span>**2.2 Data Format**

manner.

**Example 2.2**

9 of 26

AUTOSAR XML description files.c*()*

The byte order mask is a unicode character that can be used at the start of a text

According to [\[TPS\\_ASR\\_00004\]](#page-8-6) and [\[TPS\\_ASR\\_00005\]](#page-8-7) the character encoding of AUTOSAR XML descriptions shall be UTF-8 and this information shall be explicitly described in the XML declaration. Additionally, UTF-8 doesn't support different endi-

<span id="page-9-4"></span>**[TPS\_ASR\_00007] XML Version 1.0** dAUTOSAR XML descriptions shall conform to

<span id="page-9-3"></span>**[TPS\_ASR\_00008] XML Version 1.0 in XML Declaration** dAUTOSAR XML descrip-

<span id="page-9-5"></span>**[TPS\_ASR\_00009] XML Comments** dAUTOSAR XML descriptions may contain XML

Note: XML comments do not contribute to the actual AUTOSAR model. AUTOSAR tools may silently ignore XML comments and do not need to serialize them again.

<span id="page-9-6"></span>**[TPS\_ASR\_00010] XML Processing Instructions** dAn AUTOSAR XML description

Note: AUTOSAR tools may silently ignore XML Processing instructions and do not

<span id="page-9-2"></span><sup>1</sup>The only exception from this rule is the declaration of the XML version and the XML character encoding. These processing instructions shall be supported as required by [\[TPS\\_ASR\\_00005\]](#page-8-7) and

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

c*()*

tions shall start with an XML declaration that declares XML version 1.0 [\[8\]](#page-3-7).c*()*

stream in order to communicate information about:

• The endianness of the unicode encoding

annesses.

**Example 2.3**

comments.c*()*

[\[TPS\\_ASR\\_00008\]](#page-9-3)

10 of 26

<span id="page-9-0"></span>**2.2.2 XML Version**

<?xml version="1.0" .... ?>

• The fact that the stream is encoded in unicode

Thus, using a BOM does not add additional information.

XML version 1.0 [\[8\]](#page-3-7). No other XML version is allowed.c*()*

<span id="page-9-1"></span>**2.2.3 XML Comments and Processing Instructions**

may contain XML processing instructions. [1](#page-9-2)

need to serialize them again.

• Which unicode encoding is used (UTF-8, UTF-16, ...)

<span id="page-10-0"></span>**2.2.4 XML Root Element**

models for the adaptive platform.

compatible to a given ARXML file.

adaptive platform.

ter.

11 of 26

Traditionally, AUTOSAR has implemented a three-element version scheme consisting of major, minor, and patch version. Versions specified this way have been used in ARXML files as part of the definition of the xsi:schemaLocation, for example:

With the advent of the AUTOSAR adaptive platform, AUTOSAR decided to implement a different versioning scheme for the releases of the adaptive platform (the classic platform would just keep the existing approach to versioning). This new version scheme for the adaptive platform consists of just two elements, the year and month of release.

The original approach was to simply use the two-element scheme of the adaptive releases also for the definition of the xsi:schemaLocation for ARXML files containing

Over time, this approach would have created a hard-to-disentangle history of threeelement and two-element values for xsi:schemaLocation and it would have been hard to guess which releases of the AUTOSAR XML Schema were actually backwards-

In order to mitigate the problem, AUTOSAR also decided to invent a completely new versioning scheme for the schema releases, independent of whether the individual schema release would be triggered by the AUTOSAR classic platform or the AUTOSAR

The new versioning scheme for being used in the xsi:schemaLocation foresees the existence of just one element, a positive number that is increased with every AUTOSAR release, whether the release focuses on the classic or adaptive platform does not mat-

Each value of the one element in the xsi:schemaLocation can be unambiguously identified with a specific AUTOSAR release. Plus, it is still easily possible to understand

The XML schema contains the latest releases of the AUTOSAR standards. This means that there is no dedicated AUTOSAR XML schema that contains only model elements

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_00044.xsd"

the backwards compatibility status of a given ARXML file.

of AUTOSAR classic or adaptive platform. See also figure [2.1.](#page-11-0)

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_2017-03.xsd"

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-3-0.xsd"

<span id="page-11-0"></span>**Figure 2.1: Releases of AUTOSAR standards that are contained in the AUTOSAR XML**

<span id="page-11-2"></span>**[TPS\_ASR\_00011] AUTOSAR XML Namespace** dThe AUTOSAR XML namespace for all AUTOSAR XML elements and attributes is http://autosar.org/schema/r<major>.<minor>. The namespace is kept across multiple releases of the AUTOSAR XML Schema as long as backward compatibility is kept. <major> and <minor> are the major and minor version numbers of the AUTOSAR release that starts a sequence of backwards compatible AUTOSAR XML Schema.c*()*

The XML namespace http://autosar.org/schema/r4.0 corresponds to the AUTOSAR XML Schema of AUTOSAR releases 4.0.1. The AUTOSAR XML Schema of the following releases (4.0.2, 4.0.3, 4.1.0, 4.1.1, 4.1.2, 4.1.3, 4,2.1, 4.2.2, 4.3.0, etc.) are

<span id="page-11-1"></span>**[TPS\_ASR\_00017] AUTOSAR XML Namespace Declaration** dThe AUTOSAR XML namespace is the default namespace. No namespace prefix shall be applied for

<span id="page-11-3"></span>**[TPS\_ASR\_00018] No Third-Party XML Namespaces** dThe only valid XML names-

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

• the AUTOSAR XML namespace (http://autosar.org/schema/r<major>.<minor>)

intended to be backwards compatible to this release.

<AUTOSAR xmlns="http://autosar.org/schema/r4.0" ... >

paces that are allowed in AUTOSAR XML descriptions are:

<AR:AUTOSAR xmlns:AR="http://autosar.org/schema/r4.0" ... >

**Schema**

**Example 2.4**

**Example 2.5**

instead of

12 of 26

AUTOSAR elements.c*()*

[\[TPS\\_ASR\\_00017\]](#page-11-1) and

• the XML Schema Instance namespace (http://www.w3.org/2001/XMLSchema-

<span id="page-12-2"></span>**[TPS\_ASR\_00012] AUTOSAR Revision Declaration** dThe AUTOSAR XML description shall declare the AUTOSAR revision which was the basis for its **creation** via the schema location hint URI [\[TPS\\_ASR\\_00013\]](#page-12-0) that is mapped to the AUTOSAR namespace [\[TPS\\_ASR\\_00011\]](#page-11-2) in the xsi:schemaLocation attribute. The attribute xsi:schemaLocation and the declaration of the AUTOSAR schema location hint for

Note: According to the W3C XML Schema specification [\[9\]](#page-3-8), chapter 4.3.2 "How schema definitions are located on the Web", the attribute xsi:schemalocation specifies pairs of URI references (one for the XML namespace, and one for a hint as to the location of a schema document defining names for that XML namespace). It is expected that a tool that validates a AUTOSAR XML descriptions is able to identify an

This approach allows the validation of AUTOSAR XML descriptions against newer AUTOSAR XML Schema as long as the AUTOSAR XML Schema is backwards compatible. Additionally, the tool can try to validate the AUTOSAR XML description against an older AUTOSAR XML Schema as long as the AUTOSAR XML description does not

Example of a AUTOSAR revision declaration for AUTOSAR revision 4.3.0:

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-3-0.xsd>

<span id="page-12-0"></span>**[TPS\_ASR\_00013] Pattern for AUTOSAR XML Schema location hint URI** dThe AUTOSAR XML Schema location hint URI in the AUTOSAR XML description shall be the file name of a XML Schema document provided by AUTOSAR. This file

{number} corresponds to the specific AUTOSAR release the given AUTOSAR XML

In particular no path shall be part of the AUTOSAR XML Schema location hint

**Listing 2.1: AUTOSAR XML Root Element**

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

<span id="page-12-1"></span>Example of AUTOSAR XML Root Element is provided in listing [2.1:](#page-12-1)

instance)

use newer features.

**Example 2.6**

<AUTOSAR ...

name follows the pattern:

Schema belongs to.

URI.c*()*

13 of 26

AUTOSAR\_{number}.xsd

</AUTOSAR>

No other Third-Party XML namespaces are allowed.c*()*

appropriate XML Schema document in its own resources.

the AUTOSAR namespace is mandatory.c*()*

**<?xml version=**"1.0" **encoding=**"UTF8"**?>**

**xmlns=**"{AUTOSAR XML Namespace}"**>**

tion should be formatted as shown in Table [2.1](#page-13-1)c*()*

<span id="page-13-1"></span>**Applied to Strategy Description**

block of its own

*OneLine* Element is displayed in one line

*InLine*: Element is floating within text

<span id="page-13-0"></span>**2.2.5 XML Formating / Indention**

default approach *NewLine*: Element is a

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

**xsi:schemaLocation=**"{AUTOSAR XML Namespace} {Revision Hint URI}"

The formating and indention that is specified in this section does not change the semantics of the AUTOSAR model. The main purpose is the reduction of meaningless differences when comparing two AUTOSAR XML descriptions using textual diff tools.

<span id="page-13-2"></span>**[TPS\_ASR\_00019] Formating of AUTOSAR XML Descriptions** dThe XML descrip-

NewLine means in particular:

XML tag

start tag

<L-1 L="EN">This

*keepWhitespace* White space in the element should be kept as is.

5

— AUTOSAR CONFIDENTIAL —

tag

• indentation should be 2 characters per level • the start tag of the element should be on a new line • the XML attributes should be sorted alphabetically. If more than one XML attribute, each one should be on its own line • the start should be indented according to the nesting level of

• the end tag should be on a new line and indented like the

The element should start on a new line. The end tag should be in the same line as the start tag and the content of the element.

Surrounding whitespace of the element should not be changed. No new line should be inserted before or after the tags. Whitespace within the element should not be changed. In the following example the element <E> is formatted according to the *InLine* approach.

is <E>bold</E> style </L-1>

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

• the content should be indented one step more than the start

**<AUTOSAR**

**</AUTOSAR>**

Primitives (either modeled as UML-attribute or as aggregation of a primitive

Properties of

atpMixedString

[VerbatimString](#page-25-0) elements with xml:space set to preserve

14 of 26

...

**NormalizeWhitespace**

• leading and trailing whitespace should be removed • consecutive white spaces should be replaced by a single

**-->**

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

• carriage returns should be replaced by blank • child(inline)-elements should be treated as one non

• no wrapping should be performed

whitespace character

4

**Table 2.1: Approaches for formating XML serialization**

**Listing 2.2: Serialization Example**

**<SHORT-NAME>**Perc**</SHORT-NAME> <!-- OneLine --> <DESC> <!-- NewLine --> <L-2 L=**"EN"**>**a percentage...**</L-2> <!-- OneLine -->**

**<DISPLAY-NAME>**%**</DISPLAY-NAME> <!-- OneLine -->**

**<SHORT-NAME>**PercPerSec**</SHORT-NAME> <!-- OneLine --> <DESC> <!-- NewLine --> <L-2 L=**"EN"**>**time-derivative of percent**</L-2> <!-- NewLine**

**<DISPLAY-NAME>**%/s**</DISPLAY-NAME> <!-- OneLine -->**

ements should be serialized as start/end tag, not as 'emptytag'.c*()*

of those incomplete hierarchies is equivalent to "the value is not set".

<span id="page-14-2"></span>**[TPS\_ASR\_00015] Empty elements represented by start-end tag pairs** dEmpty el-

An empty VALUE tag should be serialized as <VALUE></VALUE> instead of the tech-

<span id="page-14-1"></span>**[TPS\_ASR\_00016] No empty wrappers** dSome attributes and references in AUTOSAR models are mapped to a hierarchy of two or more XML elements. The AUTOSAR XML description should not contain incomplete hierarchies. The semantics

This rules applies for attributes, aggregations and references for which the following

— AUTOSAR CONFIDENTIAL —

• [TPS\_XMLSPR\_00008] XML Schema production rule: composite property rep-

<span id="page-14-0"></span>The following example [2.2](#page-14-0) illustrates these approaches:

blank

*normalizeWhitespace* Normalize whitespace includes:

elements with no xml:space or set to

default

**<UNIT>**

**</DESC>**

**</DESC>**

**Example 2.7**

15 of 26

nically possible alternative <VALUE/>.

XML Schema production rules apply [\[1\]](#page-3-0):

resentation (1111)

**</UNIT>**

**</UNIT> <UNIT>**

• [TPS\_XMLSPR\_00009] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00023] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00022] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00010] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00011] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00012] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00014] XML Schema production rule: composite property rep-

• [TPS\_XMLSPR\_00017] XML Schema production rule: reference property repre-

Example of a **valid** AUTOSAR XML description according to [\[TPS\\_ASR\\_00016\]](#page-14-1):

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00044.xsd"**>**

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00044.xsd"**>**

Example of an **invalid** AUTOSAR XML description according to [\[TPS\\_ASR\\_00016\]](#page-14-1):

**Listing 2.4: Invalid example for hierarchy**

The AUTOSAR meta model explicitly defines if the order of elements that are owned

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

**Listing 2.3: Valid example for hierarchy**

resentation (1101)

resentation (1100)

resentation (1011)

resentation (1001)

resentation (0111)

resentation (0101)

resentation (0011)

c*()*

**<AUTOSAR**

**</AUTOSAR>**

**<AUTOSAR**

**</AUTOSAR>**

16 of 26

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

Tools shall not change the order of elements whose order is semantically relevant. However, if the order of elements is not relevant, then a tool may serialize the elements in an arbitrary order. This often results in meaningless differences when comparing AUTOSAR XML descriptions using textual diff tools. In order to reduce those

**[TPS\_ASR\_00014] Sorting elements if their order is semantically meaningless** dAttributes with upper multiplicity > 1 whose order of elements is semantically meaningless (not flagged as {ordered} and not owned by a class with stereotype «atp-Mixed» or «atpMixedString») should be serialized using the following heuristics:

1. If the AUTOSAR meta model defines an atp.Splitkey (see [TPS\_GST\_00050]

the contained elements shall be sorted alphabetically in ascending order using a key that is calculated according to the expression mentioned in the

E.g. if atp.Splitkey="shortName,variationPoint.shortLabel" then the elements are sorted by a key that is calculated by concatenation of the values

2. If no atp.Splitkey is defined, then the following expression for calculation of the key is assumed: short-Name,shortLabel,variationPoint.shortLabel. If the shortName, shortLabel or variationPoint.shortLabel is not defined then its value

1. The absolute short name path of the referenced target shall be used even if it is a relative reference. See also [TPS\_GST\_00169] and [TPS\_GST\_00352] in [\[10\]](#page-3-9).

The strategy for calculation of the sort key might not be able to calculate unique keys for all sets of elements. This is a known limitation. For those cases the producing tool should define its own custom strategy in order to ensure deterministic serialization of

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

00025], [TPS\_GST\_00032] in [\[10\]](#page-3-9)) or

<span id="page-16-0"></span>meaningless differences the following rules should apply.

of the OCL expressions in the atp.Splitkey:

shortName + "," + variationPoint.shortLabel.

If the attribute is of kind reference then the following rule applies

elements for which the order is semantically meaningless.c*()*

UML specification [\[11\]](#page-3-10).

in [\[10\]](#page-3-9)) at the aggregation then

is assumed to be an empty string.

atp.Splitkey.

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[12\]](#page-3-11)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

— AUTOSAR CONFIDENTIAL —

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-17-0"></span>**3 Glossary**

temconst.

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

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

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

19 of 26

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

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

ties have been set respectively selected. The software system has no variability

the variability of the system by assigning particular values/selections to all the

variants are characterized by variant specific property settings and / or selections. As an example, such a system property selection manifests itself in a particular

type. In other words a type may contain Prototypes that in turn are typed by "Types". Each one of these prototypes becomes an instance when this type is

model assets (blueprints)

assistance using more formal algorithms.

has the properties "receive port" and "send port"

**Value** This is a particular value assigned to a "Definition".

This is implemented using the atpVariation.

This is implemented using EvaluatedVariantSet.

anymore with respect to the binding time.

This is implemented by VariationPoint.

"receive port" for a connection.

system's properties.

20 of 26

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

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

21 of 26

system context for the selection / setting of a concrete variant.

[TR\_IOAT\_00010] AUTOSAR tool SHALL sup-

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_APRXML\_00049] UTF-8 Character Encod-

[TR\_APRXML\_00050] UTF-8 Encoding in XML

[TR\_IOAT\_00012] AUTOSAR tool SHALL sup-

[TR\_IOAT\_00012] AUTOSAR tool SHALL sup-

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_APRXML\_00035] XML schema version,

[TR\_APRXML\_00052] AUTOSAR namespace

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_APRXML\_00051] Avoid UTF BOM

port AUTOSAR XML descriptions

port AUTOSAR XML descriptions

port sets of files

[TR\_IOAT\_00069]

text)

ing

Replaces:

Declaration

Subset of:

text)

text)

text)

text)

— AUTOSAR CONFIDENTIAL —

Subset of:

declaration

Subset of:

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

<span id="page-21-0"></span>**A Change History**

<span id="page-21-2"></span>**A.1.1 Added Traceables**

<span id="page-21-1"></span>**A.1 Change History of R4.3.0**

**Id Heading Origin in R4.2.2**

[\[TPS\\_ASR\\_00001\]](#page-8-8) File separation Extends:

[\[TPS\\_ASR\\_00002\]](#page-8-9) File Name Extension: .arxml Subset of:

[\[TPS\\_ASR\\_00003\]](#page-8-10) File Name Length Subset of:

[\[TPS\\_ASR\\_00004\]](#page-8-6) UTF-8 Character Encoding Replaces:

[\[TPS\\_ASR\\_00006\]](#page-8-11) Avoid UTF BOM Replaces:

[\[TPS\\_ASR\\_00007\]](#page-9-4) XML version 1.0 Subset of:

[\[TPS\\_ASR\\_00009\]](#page-9-5) XML Comments Subset of:

[\[TPS\\_ASR\\_00010\]](#page-9-6) XML Processing Instructions Subset of:

[\[TPS\\_ASR\\_00011\]](#page-11-2) AUTOSAR XML Namespace Supplements:

[\[TPS\\_ASR\\_00012\]](#page-12-2) AUTOSAR Revision Declaration Subset of:

[\[TPS\\_ASR\\_00013\]](#page-12-0) Pattern for AUTOSAR Revision Hint URI

22 of 26

[\[TPS\\_ASR\\_00005\]](#page-8-7) UTF-8 Encoding in XML Declaration

[\[TPS\\_ASR\\_00008\]](#page-9-3) XML version 1.0 in XML Declaration

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[TR\_APRXML\_00052] AUTOSAR namespace

[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization (incl. explanatory

[\[1\]](#page-3-0) chapter "XML description production"

text)

text)

pers

[\[TPS\\_ASR\\_00016\]](#page-14-1) No empty wrappers Replaces: [TR\_IOAT\_00075] No empty wrap-

**Table A.1: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

Subset of:

Subset of:

declaration

Subset of:

Subset of:

text)

[\[TPS\\_ASR\\_00014\]](#page-16-0) Order of Elements Subset of:

[\[TPS\\_ASR\\_00015\]](#page-14-2) Empty elements represented by

[\[TPS\\_ASR\\_00017\]](#page-11-1) AUTOSAR XML Namespace Declaration

[\[TPS\\_ASR\\_00018\]](#page-11-3) No Third-Party XML Namespaces

[\[TPS\\_ASR\\_00019\]](#page-13-2) Formating of AUTOSAR XML Descriptions

<span id="page-22-0"></span>**A.1.2 Changed Traceables**

<span id="page-22-1"></span>**A.1.3 Deleted Traceables**

<span id="page-22-2"></span>**A.2 Change History of R4.3.1**

<span id="page-22-3"></span>**A.2.1 Added Traceables in R4.3.1**

<span id="page-22-4"></span>**A.2.2 Changed Traceables in R4.3.1**

<span id="page-22-5"></span>**A.2.3 Deleted Traceables in R4.3.1**

none

none

none

none

none

23 of 26

start-end tag pairs

<span id="page-23-0"></span>**A.2.4 Added Constraints in R4.3.1**

<span id="page-23-1"></span>**A.2.5 Changed Constraints in R4.3.1**

<span id="page-23-2"></span>**A.2.6 Deleted Constraints in R4.3.1**

<span id="page-23-3"></span>**A.3 Change History of R4.4.0**

<span id="page-23-4"></span>**A.3.1 Added Traceables in R4.4.0**

<span id="page-23-5"></span>**A.3.2 Changed Traceables in R4.4.0**

<span id="page-23-6"></span>**A.3.3 Deleted Traceables in R4.4.0**

<span id="page-23-7"></span>**A.3.4 Added Constraints in R4.4.0**

<span id="page-23-8"></span>**A.3.5 Changed Constraints in R4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

none

none

none

none

none

none

none

none

<span id="page-24-0"></span>**A.3.6 Deleted Constraints in R4.4.0**

<span id="page-24-1"></span>**A.4 Change History of R19-11**

<span id="page-24-3"></span>**A.4.2 Changed Traceables in R19-11**

<span id="page-24-4"></span>**A.4.3 Deleted Traceables in R19-11**

<span id="page-24-5"></span>**A.4.4 Added Constraints in R19-11**

<span id="page-24-6"></span>**A.4.5 Changed Constraints in R19-11**

<span id="page-24-7"></span>**A.4.6 Deleted Constraints in R19-11**

<span id="page-24-8"></span>**B Mentioned Class Tables**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

directly in the scope of describing specific meta-model semantics.

<span id="page-24-2"></span>**A.4.1 Added Traceables in R19-11**

none

none

none

none

none

none

none

value shall be defined when deriving objects from the

element, white space should be preserved by applications. It is defined according to xml:space as

atp.Status=shallBecomeMandatory

*Primitive* **VerbatimString**

26 of 26

<span id="page-25-0"></span>**Tags:**

xml.xsd.type=string

xml.xsd.whiteSpace=preserve *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive represents a string in which white-space needs to be preserved.

blueprintValue String 0..1 attr This represents a description that documents how the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table B.1: VerbatimString**

— AUTOSAR CONFIDENTIAL —

Document ID 779: AUTOSAR\_TPS\_ARXMLSerializationRules

blueprint. **Tags:**

**Tags:**

atp.Status=draft xml.attribute=true

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.name=space xml.nsPrefix=xml

xml.xsd.customType=VERBATIM-STRING