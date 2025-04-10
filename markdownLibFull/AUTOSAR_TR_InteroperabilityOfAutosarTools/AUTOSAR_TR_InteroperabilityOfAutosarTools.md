• Marked the specification as obsolete

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please

• minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

refer to the BWCStatement

• Add formal specification items • Support for the processor manifest

• Support for roles and rights

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• Editorial changes

<span id="page-0-0"></span>**Document Title** Interoperability of AUTOSAR Tools

**Document Change History**

• Clean-up

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 204

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 89

2013-03-15 4.1.1 AUTOSAR

• Editorial changes including tagged

• Refined scope to AUTOSAR tools • Added R4 aspects (Variant handling,

AUTOSAR-Products (Meta-model

• Added description on how to merge

• Removed dependencies to no longer

• Added requirements on extension

• Added requirements on handling /

• Document meta information

• Small layout adaptations made

• NonSplitableElements are the minimum granularity of most

AUTOSAR descriptions. In case a smaller granularity is required, the meta-model may explicitly define

splittable, relative reference) • More details on XML serialization • More details on error reporting

• Improved recommendation of usecases for AUTOSAR files

• Refined definition of XML

• More details on merging • Removed requirements on

specification items

serialization

and Schema)

existing documents

exchanging errors

SplitableElements • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Administration • Legal disclaimer revised

models

mechanism

extended

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 89

Administration

Administration

Administration

Administration

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 89

writing from the publisher.

[1 Introduction](#page-10-0) 11

[2 Basic Concepts](#page-17-0) 18

[3 Requirements on AUTOSAR Tools](#page-25-0) 26

[3.1 Support for AUTOSAR XML data exchange](#page-25-1) . . . . . . . . . . . . . . . 26 [3.1.1 Physical level](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.1.1.1 AUTOSAR tool SHALL support sets of files](#page-26-1) . . . . . 27 [3.1.2 Data format level](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.1.2.1 AUTOSAR tool SHALL support AUTOSAR XML de-](#page-27-1)

[3.1.2.2 Authoring tool SHALL be able to import and export](#page-28-0)

[3.1.3.2 Authoring tool SHALL support exchange of partial in-](#page-31-0)

[3.1.3.3 Authoring tool SHALL support AUTOSAR extension](#page-31-1)

— AUTOSAR CONFIDENTIAL —

[3.1.3.4 Authoring tool SHOULD maintain references](#page-31-2) . . . . 32 [3.1.3.5 Authoring tool SHOULD follow specified access rights](#page-32-0) 33 [3.1.4 Semantic level](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.1.4.1 Authoring tool SHALL support validity checks](#page-32-2) . . . . 33 [3.1.4.2 AUTOSAR tool SHALL support variants](#page-33-0) . . . . . . . 34 [3.1.5 Methodology Level](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35

[3.1.2.3 Authoring tool SHALL support well defined serialization](#page-29-0) 30 [3.1.3 Content level](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.1.3.1 Authoring tool SHALL NOT change model contents](#page-30-1)

[scriptions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28

[scriptions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29

[without the intention of the user](#page-30-1) . . . . . . . . . . . . 31

[formation](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32

[mechanism](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[supported model elements as AUTOSAR XML de-](#page-28-0)

[2.1 Data representation](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.1.1 Technological Space: "meta-model"](#page-20-0) . . . . . . . . . . . . . . 21 [2.1.2 Technological Space: "XML"](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [2.1.3 Technological Space: "Tool"](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [2.2 Abstraction levels of information exchange](#page-21-1) . . . . . . . . . . . . . . . . 22 [2.2.1 Physical level](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.2 Data format level](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.3 Content level](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.4 Semantic level](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.5 Methodology Level](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2.6 Presentation level](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2.7 Application level](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[1.1 Classification of AUTOSAR Tools \(non-normative\)](#page-11-0) . . . . . . . . . . . . 12 [1.2 Origins and goals \(non-normative\)](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [1.3 Document Conventions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [1.4 Requirements Tracing](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Table of Contents**

4 of 89

[3.1.5.1 AUTOSAR SHOULD support the Description of Data](#page-34-1)

[3.1.6 Presentation level](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.2 Support for concurrent modeling](#page-34-3) . . . . . . . . . . . . . . . . . . . . . 35 [3.2.1 Detection of differences between models](#page-36-0) . . . . . . . . . . . 37 [3.2.1.1 Authoring tool SHOULD provide a mechanism for](#page-36-1)

> [3.2.1.2 Definition of differences](#page-36-2) . . . . . . . . . . . . . . . . 37 [3.2.1.3 Definition of differences - aggregation](#page-37-0) . . . . . . . . 38 [3.2.1.4 Definition of differences - references](#page-38-0) . . . . . . . . . 39 [3.2.1.5 Algorithm for comparison of model elements](#page-38-1) . . . . . 39

[3.2.1.6 Authoring tool SHALL support unique identification](#page-39-0)

[3.2.1.7 Examples of differences between models \(non nor-](#page-39-1)

[3.2.2 Merging models](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.2.2.1 Authoring tool SHALL be able to handle partial](#page-43-1)

[3.2.2.2 Authoring tool SHALL support the merging of](#page-43-2)

[3.2.2.5 AUTOSAR tools SHALL accept double defined](#page-45-1)

[3.2.2.7 Authoring tool SHOULD provide a mechanism for re-](#page-46-1)

[3.2.2.9 Authoring tool SHOULD prohibit the user from modi-](#page-47-1)

[3.3 Shipment of AUTOSAR models and related artifacts](#page-50-0) . . . . . . . . . . 51 [3.3.1 AUTOSAR tool SHALL be able to interpret and create ASAM](#page-51-0)

[3.4 Naming convention of AUTOSAR XML description files](#page-55-0) . . . . . . . . . 56 [3.5 Specialized AUTOSAR tools](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.5.1 Requirements for predictable tool interoperability](#page-57-1) . . . . . . . 58 [3.5.1.1 Documentation of AUTOSAR tool SHOULD describe](#page-58-0)

[3.5.2 Requirements on the integration of specialized tools](#page-58-1) . . . . . 59 [3.6 Support for different versions of the meta-model](#page-59-0) . . . . . . . . . . . . . 60 [3.6.1 Minor changes in the meta-model](#page-60-0) . . . . . . . . . . . . . . . 61 [3.6.2 Major changes in the meta-model](#page-61-0) . . . . . . . . . . . . . . . 62 [3.6.3 AUTOSAR tool SHALL properly handle Meta-Model versions](#page-62-0) 63 [3.6.4 Authoring tool SHOULD support upgrading AUTOSAR models](#page-63-0) 64

— AUTOSAR CONFIDENTIAL —

5 of 89

[3.2.2.3 AUTOSAR tool SHALL resolve references](#page-44-0) . . . . . . 45 [3.2.2.4 Handling Conflicts](#page-45-0) . . . . . . . . . . . . . . . . . . . 46

[3.2.2.6 Handling merge conflicts: optimistic approach](#page-46-0) . . . . 47

[3.2.2.8 Handling merge conflicts: access control approach](#page-47-0) . 48

[3.2.2.10 Example on merging models](#page-48-0) . . . . . . . . . . . . . 49

[Container Catalog file for meta-data exchange](#page-51-0) . . . . . . . . 52

[Exchange Points](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35

[showing differences between AUTOSAR models](#page-36-1) . . 37

[of model elements](#page-39-0) . . . . . . . . . . . . . . . . . . . 40

[mative\)](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[AUTOSAR models](#page-43-1) . . . . . . . . . . . . . . . . . . . 44

[AUTOSAR models](#page-43-2) . . . . . . . . . . . . . . . . . . . 44

[same](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[solving merging conflicts](#page-46-1) . . . . . . . . . . . . . . . . 47

[fying model elements that are marked read-only](#page-47-1) . . 48

[supported features](#page-58-0) . . . . . . . . . . . . . . . . . . . 59

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

ARElement[s as long as their nonSplitables are the](#page-45-1)

[3.7 Support for versioning of AUTOSAR models](#page-63-1) . . . . . . . . . . . . . . . 64 [3.7.1 Granularity of AUTOSAR models](#page-63-2) . . . . . . . . . . . . . . . . 64

[3.7.2 Annotation of AUTOSAR model elements by version informa-](#page-63-3)

[3.8 Standardized error handling](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [3.8.1 AUTOSAR tools SHALL perform a standardized error handling](#page-64-1) 65 [3.8.2 Error codes on semantic level](#page-65-0) . . . . . . . . . . . . . . . . . 66 [3.8.3 Guidelines for standardized error reporting](#page-65-1) . . . . . . . . . . 66 [3.8.3.1 Interactive authoring tool SHOULD guide the user to](#page-65-2)

[3.8.3.2 Authoring tool SHOULD support exchanging infor-](#page-66-0)

[3.8.3.3 AUTOSAR tool MAY use well structured error mes-](#page-66-1)

[4 Compliance](#page-68-0) 69

[A Glossary](#page-70-0) 71

[B History of Specification Items](#page-74-0) 75

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

6 of 89

[B.1 History of Specification Items according to AUTOSAR R4.0.3](#page-74-1) . . . . . 75 [B.1.1 Added Specification Items in R4.0.3](#page-74-2) . . . . . . . . . . . . . . 75 [B.2 History of Specification Items according to AUTOSAR R4.1.1](#page-75-0) . . . . . 76 [B.2.1 Added Specification Items in R4.1.1](#page-75-1) . . . . . . . . . . . . . . 76 [B.3 History of Specification Items according to AUTOSAR R4.2.2](#page-75-2) . . . . . 76 [B.3.1 Added Traceables in 4.2.2](#page-75-3) . . . . . . . . . . . . . . . . . . . . 76 [B.3.2 Changed Traceables in 4.2.2](#page-75-4) . . . . . . . . . . . . . . . . . . 76 [B.3.3 Deleted Traceables in 4.2.2](#page-75-5) . . . . . . . . . . . . . . . . . . . 76 [B.3.4 Added Constraints in 4.2.2](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [B.3.5 Changed Constraints in 4.2.2](#page-76-1) . . . . . . . . . . . . . . . . . . 77 [B.3.6 Deleted Constraints in 4.2.2](#page-76-2) . . . . . . . . . . . . . . . . . . 77 [B.4 History of Specification Items according to AUTOSAR R4.3.0](#page-76-3) . . . . . 77 [B.4.1 Added Traceables in 4.3.0](#page-76-4) . . . . . . . . . . . . . . . . . . . . 77 [B.4.2 Changed Traceables in 4.3.0](#page-76-5) . . . . . . . . . . . . . . . . . . 77 [B.4.3 Deleted Traceables in 4.3.0](#page-76-6) . . . . . . . . . . . . . . . . . . . 77 [B.4.4 Added Constraints in 4.3.0](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [B.4.5 Changed Constraints in 4.3.0](#page-77-1) . . . . . . . . . . . . . . . . . . 78 [B.4.6 Deleted Constraints in 4.3.0](#page-77-2) . . . . . . . . . . . . . . . . . . 78 [B.5 History of Specification Items according to AUTOSAR R4.3.1](#page-77-3) . . . . . 78 [B.5.1 Added Traceables in 4.3.1](#page-77-4) . . . . . . . . . . . . . . . . . . . . 78 [B.5.2 Changed Traceables in 4.3.1](#page-77-5) . . . . . . . . . . . . . . . . . . 78 [B.5.3 Deleted Traceables in 4.3.1](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [B.5.4 Added Constraints in 4.3.1](#page-78-1) . . . . . . . . . . . . . . . . . . . 79

[4.1 Summary of requirements on AUTOSAR tools](#page-68-1) . . . . . . . . . . . . . . 69 [4.2 Notes on compliance](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [4.2.1 Compliance classes based on coverage of the meta-model](#page-69-1) . 70 [4.2.2 Testing the compliance of an AUTOSAR authoring tool](#page-69-2) . . . 70

[tion](#page-63-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[the locations of errors](#page-65-2) . . . . . . . . . . . . . . . . . 66

[mation about errors](#page-66-0) . . . . . . . . . . . . . . . . . . . 67

[sages](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 67

[B.5.5 Changed Constraints in 4.3.1](#page-78-2) . . . . . . . . . . . . . . . . . . 79 [B.5.6 Deleted Constraints in 4.3.1](#page-78-3) . . . . . . . . . . . . . . . . . . 79

[C Mentioned Class Tables](#page-79-0) 80

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

7 of 89

**Known Limitations**

pliance criteria.

8 of 89

• Requirements were not updated

• Chapter [4](#page-68-0) (Compliance) is incomplete. It specifies aspects but not specific com-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**References**

<span id="page-8-1"></span>[2] Methodology

<span id="page-8-6"></span>[7] System Template

AUTOSAR\_TR\_Methodology

<span id="page-8-3"></span>[4] XML Schema Production Rules

<span id="page-8-4"></span>[5] Software Component Template

<span id="page-8-2"></span>[3] Generic Structure Template

<span id="page-8-0"></span>[1] Requirements on Interoperability of AUTOSAR Tools AUTOSAR\_RS\_InteroperabilityOfAutosarTools

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-5"></span>[6] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

AUTOSAR\_TPS\_SystemTemplate

<span id="page-8-8"></span>[9] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

<span id="page-8-9"></span>[10] Diagnostic Extract Template

cation, ptc/05-07-04

<span id="page-8-12"></span>[13] Standardization Template

<span id="page-8-14"></span>[15] ARXML Serialization Rules

ptc/05-06-06

<span id="page-8-16"></span>[17] XML Schema 1.0

9 of 89

<span id="page-8-7"></span>[8] Basic Software Module Description Template

AUTOSAR\_TPS\_DiagnosticExtractTemplate

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ARXMLSerializationRules

<span id="page-8-13"></span>[14] Technological Spaces: an Initial Appraisal

<span id="page-8-15"></span>[16] Extensible Markup Language (XML), v1.0 <http://www.w3.org/TR/REC-xml/>

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<http://www.omg.org/cgi-bin/apps/doc?ptc/05-06-06.pdf>

<span id="page-8-10"></span>[11] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

<span id="page-8-11"></span>[12] Unified Modeling Language OCL, Version 2.0, OMG Available Specification,

<http://www.sciences.univ-nantes.fr/lina/atl/www/papers/PositionPaperKurtev.pdf>

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

<http://www.w3.org/TR/xmlschema-1>

AUTOSAR\_MMOD\_MetaModel

<span id="page-9-2"></span>[20] Container Catalog XML Model Specification

<http://www.oasis-open.org/specs/a401.htm>

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-9-3"></span>[21] OASIS Web Site: TR 9401:1995 – Entity Management

<span id="page-9-4"></span>[22] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

<span id="page-9-0"></span>[18] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<http://www.asam.net>

<span id="page-9-1"></span>[19] Meta Model

10 of 89

This document describes various aspects of interoperability of AUTOTSAR tools in

• provide more information about how to utilize particular Meta-Model concepts

<span id="page-10-1"></span>**Figure 1.1: DocumentDependencies**

According to Figure [1.1,](#page-10-1) this document depends on the "Requirements on Interoper-

This document defines requirements on AUTOSAR tools. Thereby, it supplements the document "Generic Structure Template" [\[3\]](#page-8-2), the document "ARXML Serialization Rules, " and the document "XML Schema Production Rules" [\[4\]](#page-8-3) under following aspects:

• "XML Schema Production Rules" describes the M2 aspects while "Interoperability

• "ARXML Serialization Rules" describes rules for the serialization of AUTOSAR

• "Generic Structure Template" describes meta-model facilities while "Interoperabil-

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

of AUTOSAR tools" handles M1 (AUTOSAR XML description) aspects.

models. The serialization is typically done by AUTOSAR authoring tools.

ity of AUTOSAR tools" handles implementation specific aspects.

• support proper implementation of AUTOSAR data exchange

• contribute to (but not fulfill) requirements on AUTOSAR Tools

The dependency relationships of this document are depicted in Figure [1.1.](#page-10-1)

• specify more details about XML handling

• discuss essential aspects for tool interoperability

ability of Authoring Tools" [\[1\]](#page-8-0) and the "Methodology" [\[2\]](#page-8-1).

<span id="page-10-0"></span>**1 Introduction**

order to

11 of 89

<span id="page-11-0"></span>**1.1 Classification of AUTOSAR Tools (non-normative)**

It describes the dependencies of work products and tasks.

• Basic Software Module Description Template [\[8\]](#page-8-7),

be integrated in an AUTOSAR Authoring Tool.

converting information from existing ones

ing AUTOSAR XML descriptions

and its configuration as defined in e.g. the

• Software-Component Template [\[5\]](#page-8-4),

• Specification of ECU Configuration [\[9\]](#page-8-8),

• Diagnostic Extract Template [\[10\]](#page-8-9)

• Generic Structure Template [\[3\]](#page-8-2),

• ECU Resource Template [\[6\]](#page-8-5),

• System Template [\[7\]](#page-8-6),

XML descriptions)

in Figure [1.2:](#page-12-0)

12 of 89

The AUTOSAR methodology model [\[2\]](#page-8-1) describes the major steps of a development of a system with AUTOSAR: From the system level to the generation of an ECU executable.

An AUTOSAR tool can support one or more tasks of the AUTOSAR methodology. In other words, the term *AUTOSAR Tool* refers to all tools that support the tasks of creation, modification and interpretation of AUTOSAR models which describe a system

Thus all AUTOSAR tools deal in some way with AUTOSAR XML descriptions (i.e. the XML representation of AUTOSAR models, see [\[4\]](#page-8-3)). Depending on the nature of the interaction with XML, three kind of AUTOSAR tools can be distinguished, as depicted

• *AUTOSAR Importer Tools* used to create AUTOSAR models (as XML descriptions) by importing **non-**AUTOSAR artifacts. Note that an importer tool may also

• *AUTOSAR Authoring Tools* used to create and modify AUTOSAR models (as

• *AUTOSAR Converter Tools* used to produce new AUTOSAR XML descriptions by

• *AUTOSAR Processor Tools* used to produce **non-**AUTOSAR artifacts by process-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**.XML**

**.XML**

non AUTOSAR format

XML description

XML description

**.XML**

XML description

**.XML**

XML description

**.XML**

XML description

non AUTOSAR format

AUTOSAR Tool

ing tools.

13 of 89

on these artifacts.

AUTOSAR Authoring Tool

AUTOSAR Importer Tool

AUTOSAR Converter Tool

AUTOSAR Processor Tool

step, acting as a combination of a converter and a processor tool.

<span id="page-12-0"></span>**Figure 1.2: Categories of AUTOSAR Tools**

A tool can also act as a combination of these three types, e.g. the RTE generator can produce code and XML descriptions (e.g. of its own implementation aspects) in one

Since from these three types only the authoring can modify an already existing AUTOSAR model, in general most requirements for interoperability apply for author-

Figure [1.3](#page-13-0) sketches some descriptions that can be maintained by AUTOSAR authoring tools within the AUTOSAR methodology (for a detailed description of the notation see [\[2\]](#page-8-1)). The figure shows only some examples out of all the task which can be performed

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

The formal description of AUTOSAR software-components does not include a complete formal description of the behavior of the software-component. The latter is inten-

It is therefore necessary to bridge the gap between a software-component model and the corresponding behavior model created by a particular BMT. This task is carried out

> Translation of Behavioral Model into SW-C Description

-

Define BSW Module Intefaces

> Authoring Tool for editing the BSW Module

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Deploy Software Component

- -

 

 

 

 

**.XML**

System Description

**.XML**

Basic Software Module Description

tionally left to dedicate Behavior Modeling Tools (BMT).

Coupling Tool

 !" -

a rough overview, for the full picture refer to [\[2\]](#page-8-1)).

combination of converter and authoring tools.

<span id="page-13-0"></span>Authoring tool for editing the SWC Description

14 of 89

**ioral Model and AUTOSAR Models**

Define VFB Application Software Component

Translation of SW-C Description into Behavioral Model

**.XML**

VFB Atomic Software Component

Authoring tool for editing the System

**Figure 1.3: Examples for tasks of authoring tools including coupling between a Behav-**

Figure [1.4](#page-14-1) shows some examples of "downstream" XML artifacts and tasks, i.e. those used to derive an ECU configuration out of a system description (this figure only gives

In order to create the downstream artifacts, converter tools come into play, also a

— AUTOSAR CONFIDENTIAL —

Behavioral Model

by the "Coupling Tool" mentioned in Figure [1.3.](#page-13-0)

**.XML**

ECU Configuration

**.XML**

 

 --

<span id="page-14-1"></span>Ecu Extractor And Flattener

<span id="page-14-0"></span>**1.2 Origins and goals (non-normative)**

This document is structured as follows:

deal with AUTOSAR authoring tools.

-

**artifacts**

well.

munication.

solved.

15 of 89

**.XML**

 --

-

ECU Extract

Generate Base ECU Configuration

**Figure 1.4: Examples for tasks of converter and authoring tools handling "downstream"**

Whenever data is exchanged between different parties they need to agree on a common understanding about the wording and the semantics. Otherwise there will be misunderstandings. This observation applies to communication between different tools as

AUTOSAR formally defines the structure and semantics of data by means of UML (Unified Modeling Language [\[11\]](#page-8-10)) class diagrams, semantic constraints in the template

In addition to a common data exchange language (specified by the AUTOSAR XML schema) further issues need to be considered in order to support a successful com-

This document points out potential problems when exchanging models between different tools and companies and defines strategies on how these problems could be

All requirements described in this document are summarized in chapter [4.](#page-68-0) These requirements relate to all AUTOSAR tools used to create or interpret AUTOSAR xml

• Chapter [1](#page-10-0) "Introduction" (this chapter) gives an overview of the documents that

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

descriptions. Some requirements are specific to AUTOSAR authoring tools.

specifications as well as by OCL (Object Constraint Language [\[12\]](#page-8-11)).

ECU Configuration generators /

**.XML**

Basic Software Module Description

Generate ECU Extract Configure ECU

System Description

• Chapter [1.4](#page-16-1) "Requirements Tracing" lists the requirements on this document and

• Chapter [2](#page-17-0) "Basic concepts" describes some basic concepts which are used in the

**–** Subchapter [2.1](#page-17-1) "Data representation" explains the relationship between AUTOSAR template, AUTOSAR XML schema, AUTOSAR models,

**–** Subchapter [2.2](#page-21-1) "Abstraction levels of information exchange" shall help to understand the tasks which need to be done when exchanging AUTOSAR models via XML. These tasks are illustrated by different levels. Note: These level are introduced as a concept. This does does not imply that each

AUTOSAR tool must exactly implement this as its architecture.

erability and defines requirements on AUTOSAR tools. E.g.:

• Chapter [3](#page-25-0) "Requirements on AUTOSAR tools" explains aspects for tool interop-

**–** Integration of tools which do not support the full set of information defined in the meta-model: Those tools only need to import and export the information

Merging the results of the input information with the output exported by the authoring tool results in an updated overall model. All authoring tools are required to support this merge for the set of information that is internally

**–** Migration between different versions of the AUTOSAR meta-model: Each tool should support manual or automatic upgrades of AUTOSAR XML descriptions which were created with respect to the last major version of the

**–** Support for concurrent modeling of AUTOSAR systems: e.g. each authoring tool should support working on incomplete AUTOSAR models. It should be

• Chapter [4](#page-68-0) "Compliance" discusses the compliance of AUTOSAR tools and summarizes the requirements defined in this document: A tool may be called AUTOSAR compliant if it implements all mandatory requirements on AUTOSAR

Compliant tools should be able to be used within the AUTOSAR methodology. However, a seamless exchange of AUTOSAR XML descriptions between different

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

possible to merge several AUTOSAR models together.

tools is only possible if they support the same set of information.

associates the chapters where these requirements are addressed.

following chapters.

supported.

AUTOSAR meta-model.

tools defined in this document.

16 of 89

AUTOSAR XML descriptions, etc.

that can be internally represented.

[\[TR\\_IOAT\\_00065\]](#page-64-2)

[\[TR\\_IOAT\\_00064\]](#page-44-1)

[\[TR\\_IOAT\\_00074\]](#page-32-3)

[\[TR\\_IOAT\\_00065\]](#page-64-2)

[\[TR\\_IOAT\\_00076\]](#page-34-4)

[\[TR\\_IOAT\\_00076\]](#page-34-4)

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[\[TR\\_IOAT\\_00035\]](#page-31-3) [\[TR\\_IOAT\\_00063\]](#page-45-2)

[\[TR\\_IOAT\\_00005\]](#page-63-4) [\[TR\\_IOAT\\_00066\]](#page-62-1)

[\[TR\\_IOAT\\_00062\]](#page-29-1) [\[TR\\_IOAT\\_00067\]](#page-31-4)

[\[TR\\_IOAT\\_00035\]](#page-31-3) [\[TR\\_IOAT\\_00065\]](#page-64-2)

[\[TR\\_IOAT\\_00036\]](#page-51-1) [\[TR\\_IOAT\\_00062\]](#page-29-1) [\[TR\\_IOAT\\_00065\]](#page-64-2) [\[TR\\_IOAT\\_00073\]](#page-58-2)

<span id="page-16-0"></span>**1.3 Document Conventions**

<span id="page-16-1"></span>**1.4 Requirements Tracing**

links to the fulfillments of these.

([\[13\]](#page-8-12)).

17 of 89

Traceability" ([\[13\]](#page-8-12)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter "Support for

The following table references the use cases and requirements specified in [\[1\]](#page-8-0) and

<span id="page-16-2"></span>**[RS\_IOAT\_00001]** Support data exchange [\[TR\\_IOAT\\_00071\]](#page-17-2) [\[TR\\_IOAT\\_00072\]](#page-25-2)

<span id="page-16-3"></span>**[RS\_IOAT\_00003]** Provide naming conventions [\[TR\\_IOAT\\_00062\]](#page-29-1) [\[TR\\_IOAT\\_00069\]](#page-55-1)

<span id="page-16-11"></span>**[UC\_IOAT\_00010]** Handling of identical double definitions [\[TR\\_IOAT\\_00063\]](#page-45-2) [\[TR\\_IOAT\\_00064\]](#page-44-1)

**Table 1.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

model of an OEM passed for further refinement and implementation to a

top-down functional development

AUTOSAR models in a tool-chain

artifacts are shipped from one party to

<span id="page-16-8"></span>**[UC\_IOAT\_00030]** Describe Data Exchange Point [\[TR\\_IOAT\\_00076\]](#page-34-4)

<span id="page-16-14"></span>**[RS\_IOAT\_00002]** Standardize the handling of errors in AUTOSAR models

<span id="page-16-6"></span>**[UC\_IOAT\_00001]** Integrate extracts from an AUTOSAR

<span id="page-16-12"></span>**[UC\_IOAT\_00002]** Dealing with changes of the AUTOSAR meta model over time

<span id="page-16-4"></span>**[UC\_IOAT\_00004]** Allowing for concurrent work on the same mode

<span id="page-16-7"></span>**[UC\_IOAT\_00005]** Usage within the different steps of

<span id="page-16-13"></span>**[UC\_IOAT\_00006]** Support for direct exchange of

another.

<span id="page-16-5"></span>**[UC\_IOAT\_00008]** An AUTOSAR model and related

<span id="page-16-10"></span>**[UC\_IOAT\_00014]** Validate Compliance of Models with Respect to Profile

<span id="page-16-9"></span>**[UC\_IOAT\_00041]** Communicate Requirements on Data to Upstream Tool

supplier

<span id="page-17-2"></span>**[TR\_IOAT\_00071] Basic Concepts of Data Exchange** d This chapter is intended to provide the reader with a more detailed insight into the exchange of information among

AUTOSAR has chosen XML as a language for exchange of data between different AUTOSAR tools. Therefore AUTOSAR tools SHALL be able to interpret and create

The following section describes the different data representations which will be used in AUTOSAR and clarifies the relationship between the AUTOSAR meta-model, XML and the internal data structure of AUTOSAR tools. Additionally, common tasks that an

In a development process, many different tools with different representation of AUTOSAR models are used (Excel Sheets, Modeling Tools, UML, XML, etc.). Each tool and its underlying representation of data have their advantages and disadvantages. These tools and representations can be grouped into technological spaces.

A technological space is a working context with a set of associated concepts, body of knowledge, tools, required skills, and possibilities [\[14\]](#page-8-13). Examples for technological spaces which are used within AUTOSAR are: meta-model, XML and AUTOSAR

Technological spaces (e.g. meta-model and XML) are no islands. There are bridges

The deliverable "AUTOSAR Interaction with Behavioral Models" explains how the AUTOSAR meta-model and the AUTOSAR concepts can be mapped to behavioral models and back again. The document "ARXML Serialization Rules" [\[15\]](#page-8-14) for example

Using XML and UML within AUTOSAR combines the strength of both technological

data it was chosen to be the basis for the exchange of AUTOSAR models.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• AUTOSAR defined templates for data that is exchanged in AUTOSAR. Since XML is widely accepted as a standard for representation and exchange of structured

• Due to the complexity of the data and its interrelationships a manual creation of a consistent AUTOSAR XML schema turned out to be time-consuming and error prone. In addition the expressive power of XML schema is not sufficient for

defines how to map an AUTOSAR meta-model to a W3C XML Schema.

expressing content related constraints between data entities.

AUTOSAR authoring tool needs to perform are defined. c*[\(RS\\_IOAT\\_00001\)](#page-16-2)*

<span id="page-17-0"></span>**2 Basic Concepts**

different AUTOSAR tools.

AUTOSAR XML descriptions.

<span id="page-17-1"></span>**2.1 Data representation**

authoring tools (see Figure [2.1\)](#page-19-0).

spaces:

18 of 89

between several technological spaces.

• Therefore a meta-model based approach was chosen to graphically describe the templates by means of UML2.0 class diagrams. Constraints that cannot be formulated graphically are described textually in the template specifications respec-

The UML model which defines all data entities and interrelationships that can be used for describing AUTOSAR systems and related artifacts is called AUTOSAR meta-model. An instance of the meta-model, i.e. a concrete description of soft-

Figure [2.1](#page-19-0) depicts the aforementioned technological spaces. The meta-levels (M0 to M4) show the correspondence of concepts in the different technological spaces. All

Unlike the classical four-layer architecture used by OMG, five meta levels are shown.

This is the realization of an AUTOSAR system at work: For example a real ECUs executing a software image containing for instance the windshield wiper control

Models on this meta level are built by the AUTOSAR developers. They may define a software component called "windshield wiper" with a certain set of ports that is

On this level, all artifacts required to describe an AUTOSAR system are detailed,

The AUTOSAR software is loaded in to individual ECUs for individual vehicles.

Note that such an AUTOSAR model can be represented using various formats

On this meta level the vocabulary for AUTOSAR templates is defined. This vocabulary later can be used by developers of AUTOSAR based ECU systems.

For example it is **defined on M2** that in AUTOSAR we have an entity called "software component" which among others aggregate an entity called "port". This definition ensures that the developer of an AUTOSAR software component can

The AUTOSAR templates on M2 are built according to the meta-model defined on M3. As discussed before this is UML together with a particular UML profile to

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

including re-usable types as well as specific instances of such types.

This description is called an AUTOSAR model and **resides on M1**.

tively as OCL (Object constraint language).

concepts within one meta-level are strongly related.

• **M0: AUTOSAR objects**

• **M1: AUTOSAR models**

software.

19 of 89

Starting at the lowest, most concrete meta level those are:

connected to another software component and so on.

This loading means that the M1 Model is instantiated.

describe his particular component and its ports.

• **M3: UML profile for AUTOSAR templates**

better support template modeling work.

ranging from XML to C, even to PDF.

• **M2: AUTOSAR meta-model**

ware components, etc., is called an AUTOSAR model.

Formally a template on M2 is still an instance of UML, but at the same time the template profile is applied, i.e. that additionally rules set out by the stereotypes in the profile need to be observed. The relevant details of the profile are specified

Just for completeness, OMG's MOF sits on the final metalevel M4. No further

Note that an AUTOSAR model can be represented using various tchnological spaces

The conversion between these formats is called "transformation", while the fact that an

An AUTOSAR model (M1) is therefore called an instance of **the** AUTOSAR meta-model

Metamodel XML TOOL

XSD-Schema

Object in a Car

<span id="page-19-0"></span>Transformation

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**Figure 2.1: Technological spaces**

— AUTOSAR CONFIDENTIAL —

InstanceOf

Object in a Car

InstanceOf

Tool model

InstanceOf

Tool data structure

XML Description

InstanceOf

AUTOSAR XML Schema

InstanceOf

AUTOSAR model follows to the AUTOSAR meta-model is called "instantiation".

MOF

UML MetaModel

InstanceOf

AUTOSAR objects

InstanceOf

AUTOSAR Model

InstanceOf

AUTOSAR MetaModel

InstanceOf

meta-levels are required since MOF is designed to be reflective.

in [\[3\]](#page-8-2).

(M2).

• **M4: Meta Object Facility**

ranging from XML, to C even to PDF.

M3/M4

M0 objects

M1 Models

Instantiation

20 of 89

M2

Meta-Model

<span id="page-20-0"></span>**2.1.1 Technological Space: "meta-model"**

AUTOSAR.

for completeness only.

Template Profile).

structured data.

etc.).

<span id="page-20-3"></span>2

21 of 89

combinations.

this technological space.

<span id="page-20-1"></span>**2.1.2 Technological Space: "XML"**

approach which was recently proposed by the OMG.

Models are written in the language of their meta-model[1](#page-20-2)

AUTOSAR uses an UML Object model.

The Technological Space "meta-model" relates to the Model Driven Architecture (MDA)

According to MDA, the software development process is populated with a number of

The left part in Figure [2.1](#page-19-0) shows the meta-model Technological Space as it is used in

• The lowest part called M0 corresponds to the real world. In the meta-model technological space AUTOSAR has no representation of M0 objects. It is mentioned

• All AUTOSAR models are at the level M1. For some standardized models,

• The M2 AUTOSAR meta-model is described by means of UML2.0 class diagrams and formally identified constraints in the AUTOSAR template specifications[2](#page-20-3)

• A detailed description of the language that can be used for creating the AUTOSAR meta-model is given on the level M3 by the UML2.0 meta-model and the AUTOSAR Template Profile (see [\[3\]](#page-8-2) for more information on the AUTOSAR

• The UML2 meta-model is defined by MOF which constitutes the level M4.

Extensible Markup Language (XML) is a markup language standardized by W3C. It is widely accepted as a standard for representation and exchange of structured and semi

Descriptions are written in a syntax constrained by well-formedness and validity constraints. Well-formedness constraints are defined by the XML grammar rules, whereas the validity constraints are defined in a separate document called XML schema, which is written in a given schema language (W3C XML DTD [\[16\]](#page-8-15), W3C XML Schema [\[17\]](#page-8-16),

In other words: The XML grammar describes that a XML description contains opening and closing tags, etc. The XML schema defines e.g. which tags may be used in which

<span id="page-20-2"></span><sup>1</sup>AUTOSAR uses the database of the UML tool called "Enterprise Architect Database" to represent

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

The XML description is the central concept in the XML technological space.

these constraints may be specified as OCL constraints in future.

.

different models, each representing a particular view on the system being built.

AUTOSAR CP Release 4.4.0

.

The middle part of Figure [2.1](#page-19-0) illustrates the relations between an XML description, the

The technological space XML can be considered as a low level technological space: The AUTOSAR meta-model can be mapped to a XML schema [\[4\]](#page-8-3). But the original AUTOSAR meta-model cannot precisely be reconstructed out of the XML schema.

Each tool has its internal data structure which implements the concepts that can be used within the tool. This internal data structure is located at the meta-model level (M2) and defines the language which can be used to interpret or create descriptions or

The code that can be generated out of the model is again a different representation of the model (e.g. C). The runtime-instances of the code that are executed on an ECU in

In most cases the internal data structure of an AUTOSAR tool is different from the structure defined by the AUTOSAR meta-model, e.g. for performance or historical

In order to allow interoperability it is required to map the models represented by the

This mapping and the tool internal data structure is NOT subject of AUTOSAR stan-

Table [2.1](#page-22-2) depicts several abstraction levels which will be used in this document for structuring the requirements on authoring tool interoperability and the AUTOSAR data

Each abstraction level is based on the underlying levels. For each abstraction level the mechanism that must be supported is described - beginning with the physical level (sets of files) until the semantic layer (semantic constraints formally specified in the

The abstraction levels "presentation level" and "application level" are not relevant for basic authoring tool interoperability but might have an impact on the exchangeability of

In other words: each AUTOSAR authoring tool SHALL support the exchange of AUTOSAR models based on sets of XML-descriptions that can be distributed over sev-

<span id="page-21-2"></span><sup>3</sup>For example, if AUTOSAR authoring tools use a common graphical notation and provide similar mechanism for modifying AUTOSAR models, the effort for introducing another authoring tool is reduced

— AUTOSAR CONFIDENTIAL —

.

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

XML grammar and a XML schema.

<span id="page-21-0"></span>**2.1.3 Technological Space: "Tool"**

a car are represented on meta-level M0.

internal data structure onto an AUTOSAR XML description.

dardization and therefore NOT in the scope of this document.

<span id="page-21-1"></span>**2.2 Abstraction levels of information exchange**

AUTOSAR authoring tools which perform a similar functionality[3](#page-21-2)

models (M1).

reasons.

exchange format.

22 of 89

AUTOSAR meta-model).

Graphical Notation [\[18\]](#page-9-0)

AUTOSAR meta-model [\[19\]](#page-9-1), AUTOSAR Template UML Profile [\[3\]](#page-8-2)

AUTOSAR Methodology [\[2\]](#page-8-1), this document

therefore not covered by AUTOSAR documents.

eral files. Each file in the set of files SHALL validate successfully against the AUTOSAR

The exchanged model SHOULD NOT violate semantic constraints. When exchanging AUTOSAR models an authoring tool needs to create an AUTOSAR XML description out of the internal data structure. Another authoring tool needs to interpret the AUTOSAR

In addition to the common mechanism for exchanging AUTOSAR models, authoring tools can implement additional mechanisms. For example, an authoring tool could provide a plugin-interface which allows direct access to its internal data-structure.

In this case, a plugin and the authoring tool would be interoperable on the content level. However, even if an authoring tool supports additional mechanisms for exchanging AUTOSAR models at least the mechanisms defined in Table [2.1](#page-22-2) SHALL be supported.

<span id="page-22-2"></span>**Abstraction Level Example functionality Document that describes further information**

Methodology Level Data Exchange Point AUTOSAR Standardization Template [\[13\]](#page-8-12),

Content Level Internal data-structure This is subject to tool implementation and

**Table 2.1: Data Exchange Abstraction Levels**

The physical level defines the physical characteristics of the communication path. A

The data format level defines the format of the exchanged data. In AUTOSAR, the data exchange format between different authoring tools is XML. The exchanged data

Additionally the exchanged XML descriptions SHALL be valid with respect to the

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR XML schema. This kind of data is referred to as "XML descriptions".

Data Format Level AUTOSAR XML schema ARXML Serialization Rules [\[15\]](#page-8-14)

Thereby AUTOSAR XML descriptions are the only standardized format.

Application Level e.g.: Advanced automatic features Not specified by AUTOSAR Presentation Level Graphical notation Partly specified by AUTOSAR:

meta-model (e.g.: criteria for compatibility of interfaces)

Physical Level Sets of files This document

physical representation could be one or more files or a data-stream.

SHALL be well-formed as defined in the W3C XML 1.1 Specification [\[16\]](#page-8-15).

This level can be implemented by off-the-shelf XML-parsers.

XML schema that is generated out of the AUTOSAR meta-model.

XML description and create its internal data-representation.

Semantic Level Semantic constraints precisely described in the

<span id="page-22-0"></span>**2.2.1 Physical level**

<span id="page-22-1"></span>**2.2.2 Data format level**

23 of 89

The content level defines the amount of information that can be exchanged. On the one hand, it defines which information is allowed to be given (boundedness). On the other hand, this level defines which information must at least be available (coverage).

Authoring tools which base on this level can assume that at least a minimum and not

This level can be partly implemented by off-the-shelf validating XML-parsers which validate against a strict W3C XML schema (which can be generated out of the meta-

Some checks such as resolving of references must be implemented by the AUTOSAR

Example: An authoring tool might be specialized in the description of interfaces. This authoring tool might not understand any additional XML data. The content level needs to make sure that no data is transferred to the authoring tool which it does not under-

Additionally, the import and export of the AUTOSAR XML descriptions into the

If the AUTOSAR XML description was split up over several files, the represented AUTOSAR model needs to be constructed. During this construction merge conflicts

Example: references are resolved and potential conflicts such as multiple definitions of

The definition of a standardized XML based exchange format is the first step towards

The AUTOSAR XML data exchange format is defined by the AUTOSAR XML schema and therefore can only cover the "data format level" (validity according to the AUTOSAR

In order to allow for seamless authoring tool interoperability all authoring tools must have the same interpretation of the semantics of the AUTOSAR models. For example, all tools must have a common interpretation of the compatibility of instances of

The validation of semantic constraints is not only mandatory for the exchange of AUTOSAR models - it is mandatory in any case (i.e. even if the information would not be exchanged among different tools) because it must be possible to check the consistency of AUTOSAR models during their creation and maintenance and before the

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR authoring tool internal data structure is realized in this level.

<span id="page-23-0"></span>**2.2.3 Content level**

authoring tool.

stand.

more than a maximum of information is available.

model if the subset is formally defined).

can occur and need to be resolved.

successful interoperability of different authoring tools.

model is exported to an AUTOSAR XML description.

the same element are detected.

<span id="page-23-1"></span>**2.2.4 Semantic level**

XML schema).

[PortInterface](#page-85-0)s.

24 of 89

The template specifications released by AUTOSAR [\[3\]](#page-8-2)[\[5\]](#page-8-4)[\[6\]](#page-8-5)[\[7\]](#page-8-6)[\[9\]](#page-8-8)[\[8\]](#page-8-7)[\[10\]](#page-8-9) already contain discussions of particular semantic constraints, which basically implement the structure

<span id="page-24-3"></span>**Figure 2.2: Example of a semantic constraint**

The Methodology level describes which data is required at which step in the methodology. The link between the methodology and the required Meta-Classes, Properties, Constraints, Extensions, etc. is specified via a [DataExchangePoint](#page-82-0) which is de-

In this level a more abstract access to the AUTOSAR model is supported. This can e.g. be realized by an API for a programming language, by a set of text tables and/or a

This level does not support any automatic support for editing the AUTOSAR models. The API and representation of the model is highly depending on the AUTOSAR tool.

The application supports automatic features such as algorithms for tool supported

This document does not specify the behavior of tools on this level, since the behavior is highly depending on the implementation of the tool. Additionally the "automatic"

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

scribed in the AUTOSAR Standardization Template [\[13\]](#page-8-12).

Therefore AUTOSAR only specifies the graphical notation [\[18\]](#page-9-0).

Example: semi-automatic algorithms for mapping signals onto buses.

Example: editor with no automation support

mapping of software components onto ECUs.

features have no impact on tool interoperability.

depicted in Figure [2.2.](#page-24-3)

<span id="page-24-0"></span>**2.2.5 Methodology Level**

<span id="page-24-1"></span>**2.2.6 Presentation level**

<span id="page-24-2"></span>**2.2.7 Application level**

graphical editor.

25 of 89

Tool2

internal representation

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

edit description

Authoring Tool 2

<span id="page-25-0"></span>**3 Requirements on AUTOSAR Tools**

<span id="page-25-1"></span>**3.1 Support for AUTOSAR XML data exchange**

Tool1

changed internal representation

**.XML**

edit description

system description: System

a common wording for the exchanged information.

XML descriptions. c*[\(RS\\_IOAT\\_00001\)](#page-16-2)*

defined in

26 of 89

Authoring Tool 1

> create XML description

interpret XML description

**Figure 3.1: Support for AUTOSAR data exchange format**

<span id="page-25-2"></span>**[TR\_IOAT\_00072] Support for AUTOSAR XML Data Exchange** d When exchanging data between different departments or companies all involved parties need to agree on

Otherwise all parties have a different understanding of the information. The same holds for exchanging AUTOSAR models between AUTOSAR authoring tools: Whenever AUTOSAR models are exchanged they need to be represented as AUTOSAR

If the tools in a tool-chain are all able to deal with the full set of information as described in the AUTOSAR meta-model, they can perfectly exchange their AUTOSAR models.

Of course this requires that all tools have implemented the functionalities which are

— AUTOSAR CONFIDENTIAL —

• The physical level (e.g. they support files),

<span id="page-26-1"></span>**3.1.1.1 AUTOSAR tool SHALL support sets of files**

<span id="page-26-2"></span>**[TR\_IOAT\_00010] AUTOSAR tool SHALL support sets of files** d

*Dependencies:* [\[TR\\_IOAT\\_00036\]](#page-51-1), [\[TR\\_IOAT\\_00042\]](#page-43-3), [\[TR\\_IOAT\\_00063\]](#page-45-2)

ASAM Container Catalog as specified in [\[20\]](#page-9-2)

the template specifications).

schema),

<span id="page-26-0"></span>**3.1.1 Physical level**

tion level.

*Description:*

*Use Case:*

*Supporting Material:*

The following details apply:

file as they were read from.

these two ([\[TR\\_IOAT\\_00063\]](#page-45-2)).

created model element shall be saved.

c*()*

27 of 89

• the data format level (e.g. the files are valid with respect to the AUTOSAR XML

• the content level (e.g. the data can be loaded in the tool internal data model), and

• the semantic level (e.g. ALL semantic constraints can be evaluated according to

AUTOSAR tools SHALL support for reading and writing single files and of sets of files that are stored in a file system. The tool SHALL provide a mechanism to

This allows the transport of models via CD, DVD, Email, etc. Splitting up an AUTOSAR model (represented as AUTOSAR XML descriptions) over several files supports concurrent modeling and a more fine-grained versioning. This

allows development of parts of the model by different users or roles.

Additionally it allows reuse of unchanged parts of the model.

• An AUTOSAR tool SHALL be able to read the files in any order. Changing the order of reading SHALL not result in any change of the semantics of the model.

• An AUTOSAR authoring tool SHALL save changed model elements in the same

• If the same element was read from two artifacts, it needs to be serialized back to

• An AUTOSAR authoring tool SHALL allow the user to specify in which file a newly

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Optionally these tools can use the same graphical notation as defined in the presenta-

select a specific file and sets of files in the file system. *Rationale:* An AUTOSAR XML description can be shipped in several files. Some files could contain data types others could contain interfaces, etc.

• An AUTOSAR tool shall be able to read the files to be processed from an ASAM

<span id="page-27-2"></span>**[TR\_IOAT\_00012] AUTOSAR tool SHALL support AUTOSAR XML descriptions** d

be successfully validated against the AUTOSAR XML schema.

• An AUTOSAR tool SHALL reject XML descriptions with violate XML's **well formedness** constraints as specified in [\[16\]](#page-8-15). Such files need to be fixed outside of AUTOSAR tools using a text editor. Proper error messages SHALL be

• An AUTOSAR tool may accept XML description which do not validate properly against the XML schema. Nevertheless, for the processed subset all semantic constraints and also the schema constraints SHALL be evaluated. This applies in particular to specialized AUTOSAR tools which to not process the entire

• An AUTOSAR tool may process an AUTOSAR description using a well-formed parser. Nevertheless, the result must exactly be the same as if the AUTOSAR

• If an AUTOSAR tool wants to validate an AUTOSAR XML description against an AUTOSAR schema, it SHALL provide the necessary schema files in its own resources. An AUTOSAR tool shall use the SYSTEM-Identifier in the

The SYSTEM-Identifier for the schema in the AUTOSAR XML description indicates the AUTOSAR schema version which was the basis for the **creation**

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

xsi:schemaLocation to identify an appropriate schema file.

*Rationale:* Each AUTOSAR XML description file has to be conform to the AUTOSAR xml

*Dependencies:* A specialization of this requirement is defined in [\[TR\\_IOAT\\_00033\]](#page-28-1).

W3C XML 1.0 Specification [\[16\]](#page-8-15)

provided, e.g. the messages from an XML parser).

description were parsed with validation.

AUTOSAR tools SHALL support the interpretation and creation of AUTOSAR XML descriptions. These descriptions SHALL be "well-formed" and "valid" as defined by the XML recommendation, W3C XML 1.0 Specification [\[16\]](#page-8-15), whether used with or without the document's corresponding AUTOSAR XML schema(s). In other words: Even if the tool does not use standard XML mechanisms for validating the XML descriptions it SHALL ensure that the XML descriptions can

<span id="page-27-1"></span>**3.1.2.1 AUTOSAR tool SHALL support AUTOSAR XML descriptions**

catalog file ([\[TR\\_IOAT\\_00036\]](#page-51-1)).

schema.

<span id="page-27-0"></span>**3.1.2 Data format level**

*Description:*

*Supporting Material:*

c*()*

28 of 89

*Use Case:* –

The following details apply:

AUTOSAR model.

of the description. It is very likely that a subsequent revision of the AUTOSAR

Therefore an AUTOSAR tool may map the SYSTEM-Identifier for the schema to any resource which was declared backwards compatible by AUTOSAR. An AUTOSAR tool MUST NOT use the SYSTEM-Identifier directly as a filename.

AUTOSAR does not specify, **how** this mapping SHALL be performed, as there are various approaches to do this. As one example this may be done using SGML-OPEN-Catalog files [\[21\]](#page-9-3). In Example [3.1](#page-28-2) two SYSTEM-Identifers are

Example [3.2](#page-28-3) illustrates the beginning of an AUTOSAR XML description with the requested attributes for AUTOSAR 4.0.x (see [\[TR\\_IOAT\\_00062\]](#page-29-1) for more details):

**Listing 3.1: Requested attributes for the AUTOSAR element**

**xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_4-0-1.

<span id="page-28-2"></span>mapped to the same schema file using an SGML-OPEN-Catalog-File.

SYSTEM "http://www.w3.org/2001/03/xml.xsd" "resources/xml.xsd"

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance"

<span id="page-28-0"></span>**3.1.2.2 Authoring tool SHALL be able to import and export supported model**

<span id="page-28-1"></span>**[TR\_IOAT\_00033] Authoring tool SHALL be able to import and export supported**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

SYSTEM "AUTOSAR\_4-0-0.XSD" "resources/AUTOSAR\_4-0-1.xsd" SYSTEM "AUTOSAR\_4-0-1.XSD" "resources/AUTOSAR\_4-0-1.xsd"

**<?xml version=**"1.0" **encoding=**"UTF8"**?>**

**xmlns=**"http://autosar.org/schema/r4.0"**>**

**elements as AUTOSAR XML descriptions**

**model elements as AUTOSAR XML descriptions** d

schema can also be utilized to validate the description.

**Example 3.1** OVERRIDE YES

<span id="page-28-3"></span>**Example 3.2**

**<AUTOSAR**

**</AUTOSAR>**

29 of 89

xsd"

...

For all model elements that are defined by AUTOSAR and are supported by an authoring tool, the tool SHALL provide the user with the possibility to import them from XML descriptions and export them as XML descriptions that validate

Even if the tool has non AUTOSAR exchange possibility of models it SHALL nonetheless support the creation of the corresponding AUTOSAR XML

It is possible that between two tools or independent components of the same tool exists some data exchange mechanism. Such mechanism might make it possible for the tool to bypass AUTOSAR XML descriptions even if the model

Avoid proprietary exchange formats that bypass the standardized AUTOSAR XML descriptions and therefore endanger the interoperability of tools from

successfully against the AUTOSAR XML schema.

can be represented by AUTOSAR XML descriptions.

<span id="page-29-0"></span>**3.1.2.3 Authoring tool SHALL support well defined serialization**

<span id="page-29-1"></span>**[TR\_IOAT\_00062] Authoring tool SHALL support well defined serialization** d

*Description:* An AUTOSAR authoring tool shall provide a serialization for XML, the details

In order to support a direct comparison of AUTOSAR XML descriptions with a text comparison tool it is essential that the XML is generated in a reliable and standardized

• XML comments may be silently ignored and need not to be serialized again. XML

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

This requirement also supports a well defined validation against an xml schema.

Therefore an AUTOSAR tool shall support serialization as follows:

comments are not treated as part of the AUTOSAR model.

are explained in the document "TPS ARXML Serialization Rules"

In order to support a direct comparison of AUTOSAR XML descriptions with a text comparison tool it is essential that the XML is generated in a reliable and

description.

different vendors.

standardized manner.

c*[\(RS\\_IOAT\\_00003,](#page-16-3) [UC\\_IOAT\\_00004,](#page-16-4) [UC\\_IOAT\\_00008\)](#page-16-5)*

*Dependencies:* [\[TR\\_IOAT\\_00012\]](#page-27-2)

*Dependencies:* [\[TR\\_IOAT\\_00012\]](#page-27-2)

–

–

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

manner.

30 of 89

c*()*

• XML processing instructions may be silently ignored and need not to be serialized again. It is allowed that an AUTOSAR tool places processing instructions to the

• primitives such as [Numerical](#page-85-1) etc. SHALL be serialized as read from the AUTOSAR XML description respectively as entered by the user in an AUTOSAR

A complete set of rules for the serialization of AUTOSAR models can be found in the

<span id="page-30-1"></span>**3.1.3.1 Authoring tool SHALL NOT change model contents without the intention**

<span id="page-30-2"></span>**[TR\_IOAT\_00007] Authoring tool SHALL NOT change model contents without the**

not available in the input XML description

description. This includes in particular

changed

apply as well.

*Dependencies:* [\[TR\\_IOAT\\_00024\]](#page-39-2)

–

An AUTOSAR authoring tool SHALL NOT perform any changes on the

AUTOSAR model while interpreting and creating AUTOSAR XML descriptions. If the user doesn't explicitly trigger or confirm any changes then the semantics of the AUTOSAR model represented by the original XML description SHALL be equivalent to the semantics of the model represented by the created XML

• that an authoring tool SHALL preserve references even if the target was

• that the format of primitives such as [Numerical](#page-85-1), [Integer](#page-85-2) is not

• that checksums and timestamps are not allowed to be changed

The meta-model contains some elements that are marked by {ordered}. The order in the XML representation may not change without the intention of the user when interpreting and creating the XML description. Other use-cases may

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• that the package structure of the model is not changed • that the [base](#page-86-0) attribute in references is not changed • that uuids are not allowed to be removed or changed

Note that AUTOSAR tools are not required to keep checksums, timestamps, and uuids consistent with the current data. Therefore after importing an XML description, work-

— AUTOSAR CONFIDENTIAL —

AUTOSAR XML description for specific purposes.

Authoring tool.

<span id="page-30-0"></span>**3.1.3 Content level**

**intention of the user** d

*Description:*

*Rationale:* –

*Use Case:*

*Supporting Material:*

c*()*

31 of 89

**of the user**

document "TPS ARXML Serialization Rules".

ing with it, and re-exporting it, the checksums, timestamps, and uuids might become

<span id="page-31-3"></span>**[TR\_IOAT\_00035] Authoring tool SHALL support exchange of partial information**

*Description:* An AUTOSAR authoring tool SHALL support the exchange of AUTOSAR

<span id="page-31-1"></span>**3.1.3.3 Authoring tool SHALL support AUTOSAR extension mechanism**

<span id="page-31-5"></span>**[TR\_IOAT\_00048] Authoring tool SHALL support AUTOSAR extension mecha-**

An AUTOSAR authoring tool MAY support the AUTOSAR extension

mechanism if applicable. Tools that do not need the additional information for its intended purpose SHALL ignore that information. If several extensions are defined then the tool SHOULD support the relevant extensions and SHALL

For some use-cases it is required to exchange information that is not (yet) captured in the standard data exchange format. This additional information is often specific to a tool (e.g. allow for round-trip engineering) or a tool-chain

*Rationale:* It SHALL be possible to exchange intermediate work products.

models that are not complete.

ignore the irrelevant extensions.

within a development process. *Use Case:* Using AUTOSAR descriptions in specific processes.

<span id="page-31-2"></span>**3.1.3.4 Authoring tool SHOULD maintain references**

<span id="page-31-4"></span>**[TR\_IOAT\_00067] AUTOSAR Authoring tool SHOULD maintain references** d

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

*Use Case:* [\[UC\\_IOAT\\_00001\]](#page-16-6), [\[UC\\_IOAT\\_00005\]](#page-16-7)

*Dependencies:* [\[TR\\_IOAT\\_00024\]](#page-39-2)

–

c*[\(UC\\_IOAT\\_00001,](#page-16-6) [UC\\_IOAT\\_00005\)](#page-16-7)*

<span id="page-31-0"></span>**3.1.3.2 Authoring tool SHALL support exchange of partial information**

inconsistent.

*Supporting Material:*

**nism** d

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

32 of 89

*Dependencies:* –

–

d

*Description:* An AUTOSAR authoring tool SHOULD provide means to maintain references

*Rationale:* The implementation of references is part of the AUTOSAR model and shall be

<span id="page-32-3"></span>**[TR\_IOAT\_00074] AUTOSAR Authoring tool SHOULD follow specified access**

*Rationale:* The agreed roles and their permissions need to be supported by a tool.

An AUTOSAR authoring tool SHOULD provide an option to follow access rights. If this option is selected, it SHALL follow the access rights specified

An AUTOSAR authoring tool SHALL support validating the consistency of the AUTOSAR model to the AUTOSAR meta-model, including the semantic

constraints. The validation SHALL be performed when interpreting and creating

5

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

A tool SHOULD allow the user to trigger validity checks manually. The tool SHALL allow for interpreting and creating AUTOSAR XML-descriptions that are

including [referenceBase](#page-80-0) and attribute [base](#page-86-0)

*Dependencies:* [\[TR\\_IOAT\\_00007\]](#page-30-2), [\[TR\\_IOAT\\_00003\]](#page-32-4), [\[TR\\_IOAT\\_00064\]](#page-44-1)

<span id="page-32-0"></span>**3.1.3.5 Authoring tool SHOULD follow specified access rights**

according to [TPS\_GST\_00226]

*Dependencies:* [\[TR\\_IOAT\\_00007\]](#page-30-2), [\[TR\\_IOAT\\_00003\]](#page-32-4), [\[TR\\_IOAT\\_00043\]](#page-36-3)

<span id="page-32-2"></span>**3.1.4.1 Authoring tool SHALL support validity checks**

AUTOSAR models.

<span id="page-32-4"></span>**[TR\_IOAT\_00003] Authoring tool SHALL support validity checks** d

not valid with respect to the semantic constraints.

5

— AUTOSAR CONFIDENTIAL —

handled properly.

*Use Case:* [\[UC\\_IOAT\\_00004\]](#page-16-4)

*Use Case:* [\[UC\\_IOAT\\_00004\]](#page-16-4)

–

–

*Supporting Material:*

**rights** d

*Description:*

*Supporting Material:*

*Description:*

33 of 89

c*[\(UC\\_IOAT\\_00004\)](#page-16-4)*

<span id="page-32-1"></span>**3.1.4 Semantic level**

c*[\(UC\\_IOAT\\_00004\)](#page-16-4)*

4

*Use Case:* Support to create models of appropriate quality. User wants to correct

elements.

–

*Rationale:* –

*Dependencies:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

34 of 89

*Dependencies:* –

c*()*

without notice to the user.

models (see [\[TR\\_IOAT\\_00042\]](#page-43-3).

<span id="page-33-1"></span>**[TR\_IOAT\_00060] AUTOSAR tool SHALL support variants** d

variation point information.

compile time or later.

[\[3\]](#page-8-2).

semantical problems.

<span id="page-33-0"></span>**3.1.4.2 AUTOSAR tool SHALL support variants**

4 If the tool is not able to interpret the file due to the violation of some semantic constraints it SHALL notify the user and indicate the location of the violating

The Tool shall not produce erroneous results from semantically incorrect input

The SHALL perform semantic checks according to the intended task.

Requirement on the Resolution of references in [\[TR\\_IOAT\\_00064\]](#page-44-1). The

[\[TR\\_IOAT\\_00065\]](#page-64-2). Validity checks shall be performed after loading all partial

Starting with AUTOSAR 4.0, AUTOSAR models may contain variation points and tables of evaluated variants. An AUTOSAR tool needs to understand the

An AUTOSAR model which contains variants is subject to relaxed constraints on multiplicity and uniqueness of [shortName](#page-87-0)s. Hence, the model is no longer backward compatible, and a tool which does not understand variant handling cannot interpret such a model correctly; it is not sufficient to just ignore the

Party 1 sends a model which contains variants to party 2, which generates code from this model, but does not resolve all variants. Party 1 gets back a result with some variants bound, and other variants left "open" for binding at

Variant handling is described in Chapter 7 in the Generic Structure Template

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

semantics of variation points and handle variability correctly.

— AUTOSAR CONFIDENTIAL —

violation of semantic constraints shall be reported according to

<span id="page-34-0"></span>**3.1.5 Methodology Level**

**Points** d

*Description:*

*Rationale:*

*Supporting Material:*

level.

*Use Case:* – *Dependencies:* –

<span id="page-34-2"></span>**3.1.6 Presentation level**

need to be resolved.

conflicts.

35 of 89

<span id="page-34-1"></span>**3.1.5.1 AUTOSAR SHOULD support the Description of Data Exchange Points**

according to the Data Exchange Point.

Standardization Template [\[13\]](#page-8-12).

c*[\(UC\\_IOAT\\_00030,](#page-16-8) [UC\\_IOAT\\_00041,](#page-16-9) [UC\\_IOAT\\_00014\)](#page-16-10)*

<span id="page-34-3"></span>**3.2 Support for concurrent modeling**

ent parties (e.g. from OEM to supplier and back).

the models, add new elements, implement the model etc.

<span id="page-34-4"></span>**[TR\_IOAT\_00076] AUTOSAR SHOULD support the Description of Data Exchange**

Starting with AUTOSAR 4.3, AUTOSAR provides means for specifying what data is expected at which point in the methodology. AUTOSAR tools SHOULD be able to read a Profile of Data Exchange Point in order to configure the tool

AUTOSAR tools often support many scenarios. The configuration of the tool can tailor its behavior so that it better support the interoperability according to a specific Data Exchange Point, e.g. by prohibiting the user from using parts of

the Meta-Model that are not supported by the down stream tools.

There are no general requirements on AUTOSAR Tools presentation level. Please refer to chapter [3.8](#page-64-0) "Standardized error handling" which also relates to the presentation

During the development of AUTOSAR systems, models will be passed between differ-

The fact that it is not possible or wanted for all involved parties to work on the same repository, those parties will work on different instances of the same model, e.g. enrich

At some point in time, these models will be merged into one complete model for the entire system: The consistency of the merged model must be ensured and conflicts

Since AUTOSAR models can be stored as AUTOSAR XML descriptions in several files (which could be modified independently), an AUTOSAR authoring tool must support merging the models stored in these files into a consistent internal data representation. This includes providing a mechanism for manually or rule-based resolving of merge

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

The description of data exchange points is specified in the AUTOSAR

Figure [3.2](#page-35-0) shows the concept of handling AUTOSAR models which can be split up over several files. The AUTOSAR authoring tool needs to interpret the contents stored in each single file (partial model) and needs to merge them into the tool internal data

After having finished modifying the model an XML description is created which can again be split up over several files (the granularity of information that can be split up

Note that the merging shall not be performed on the XML text level. It shall be per-

over several files as specified by the AUTOSAR Generic Structure Template [\[3\]](#page-8-2)).

edit model

<span id="page-35-0"></span>**Figure 3.2: Concept of handling AUTOSAR models which can be split up over several**

— AUTOSAR CONFIDENTIAL —

Authoring Tool

formed on the level of the partial models represented by XML.

**.XML**

Original System Description Fragment 1: System

Original Model: System

structure.

Merge Description

**files**

36 of 89

**.XML**

Original System Description Fragment n: System AUTOSAR CP Release 4.4.0

**.XML**

Produce XML description / Spit to Fragments

**.XML**

Modified Model: System

> Modified System Description Fragment x: System

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Modified System Description Fragment a: System

<span id="page-36-0"></span>**3.2.1 Detection of differences between models**

**between AUTOSAR models**

**ferences between AUTOSAR models** d

–

<span id="page-36-2"></span>**3.2.1.2 Definition of differences**

in the models.

37 of 89

if any of the following is changed:

(a) their attributes values are equal,

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

<span id="page-36-1"></span>**3.2.1.1 Authoring tool SHOULD provide a mechanism for showing differences**

<span id="page-36-3"></span>**[TR\_IOAT\_00043] Authoring tool SHOULD provide a mechanism for showing dif-**

represented in textual or in graphical ways.

the supplier.

expected.

*Rationale:* Identification of differences between two versions of an AUTOSAR model.

The reconciliation of two independently modified models involves several activities.

2. Identification of model elements that are available in both models and are identi-

(d) for aggregations with upper multiplicity greater than one, and specified as

(e) for aggregations with upper multiplicity greater than one and **not** specified

3. Identification of model elements that are available in both models and are different

The activities 2 and 3 require a precise definition of the concept of a "changed" model element. In the following section we refer to meta classes that are specializations of meta-class [Identifiable](#page-83-0) as identifiables. An identifiable is considered as "changed"

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

1. Identification of model elements which are only available in one model.

cal in both models. Two model elements are considered identical if

(b) their short-name references to other elements are equal and

{ordered}, the elements appear in the same sequence

(c) they are composed of identical elements (recursiveness).

as {ordered} both sets contain the same elements

An AUTOSAR authoring tool SHOULD provide a mechanism for showing differences between AUTOSAR models. These differences could be

• OEM wants to find out which parts of the model have been modified by

• The user wants to check if a merge of two models was executed as

• Any of its attributes of simple datatype changed its value.

its own for which the difference is indicated separately.

Identifiable A

consideration depending if partial or merged models are compared:

not aware that there is another part.

above.

38 of 89

The following section explains this definition in more details:

<span id="page-37-0"></span>**3.2.1.3 Definition of differences - aggregation**

• The identifiable or any parts (recursive) that are not identifiables themselves are modified. So the granularity of possible detection of changes is the identifiable. The rationale for this is that the Identifiable is considered as having an identity of

Figure [3.3](#page-37-1) illustrates the granularity of modification detection: "A" is a specialization of [Identifiable](#page-83-0). "B" is aggregated by "A" ("B" is a part of "A") and "B1" is aggregated by "B" ("B1" is part of "B"). "A" is considered changed (indicated by dark color) if the underlying structure or any of the structure's elements change. However it depends on the particular use case if nested changes shall be indicated at higher levels to the user.

<span id="page-37-1"></span>**Figure 3.3: Modification detection - aggregated meta classes that are not identifiable**

Difference on aggregations marked as atp.splitable require a more elaborate

1. When comparing a merged model the rule of aggregations apply as mentioned

2. When comparing a partial model, only the partial model which contains the change also indicates the difference. In figure [3.4](#page-38-2) the change of "C" is only indicated in the "Lower Partial Model". Reason is, that the "Upper Partial Model" is

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

B

B1

Lower partial model

<span id="page-38-2"></span>**Figure 3.4: Modification detection - meta classes aggregated as atp.splitable**

If an [Identifiable](#page-83-0) "A" has references to other [Identifiable](#page-83-0)s (see Figure [3.5\)](#page-38-3), "A" is considered changed if a new reference is added/deleted or the string that inter-

Please note that the AUTOSAR references are based on the [shortName](#page-87-0) as explained in the "Generic Structure Template" [\[3\]](#page-8-2) and therefore changing the [shortName](#page-87-0) of an

In this special case, "A" is considered changed if the [shortName](#page-87-0) of "C" is updated (the

<span id="page-38-3"></span>**Figure 3.5: Modification detection - aggregated meta classes that are identifiable**

The concrete algorithm of comparison is left open to the implementation, but it is re-

Possible implementation could be a comparison on a per-attribute basis or the calculation and comparison of a signature value (e.g. calculated by the MD5 algorithm) for

Since somebody might change the content of an XML description with an XML editor without updating the signature values, an authoring tool should not rely on the correct-

— AUTOSAR CONFIDENTIAL —

«atpSplitable»

Identifiable **C**

> Identifiable **C**

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Identifiable **A**

"A" is not considered changed if the referenced element changes.

instance of "C" implies updating all references to the instance.

string representing the reference needed to be updated too).

Identifiable **A**

<span id="page-38-1"></span>**3.2.1.5 Algorithm for comparison of model elements**

quired that it detects all of the changes described above.

ness of the checksums that are transmitted with an XML description.

any [Identifiable](#page-83-0).

39 of 89

<span id="page-38-0"></span>**3.2.1.4 Definition of differences - references**

nally represents the reference is changed.

Identifiable **A**

Upper Partial model

However, if a user can ensure that the checksum values fit to the content then they can

<span id="page-39-0"></span>**3.2.1.6 Authoring tool SHALL support unique identification of model elements**

<span id="page-39-2"></span>**[TR\_IOAT\_00024] Authoring tool SHALL support unique identification of model**

XML description even if uuids are missing.

*Rationale:* Ability to trace model elements independently of content modifications.

*Dependencies:* [\[TR\\_IOAT\\_00042\]](#page-43-3), [\[TR\\_IOAT\\_00035\]](#page-31-3), [\[TR\\_IOAT\\_00007\]](#page-30-2)

<span id="page-39-1"></span>**3.2.1.7 Examples of differences between models (non normative)**

[DataType](#page-80-1) "velocityType" are defined within the [ARPackage](#page-80-2) "OEM".

[tiveDataType](#page-80-1) "velocityType" is set to 10000.

<span id="page-39-3"></span><sup>1</sup>Note that [ValueSpecification](#page-88-2) is simplified in this diagram

The following figures show an original and a changed model. The model elements that are marked in green indicate which element is considered to be changed: Figure [3.6](#page-40-0)

The [SenderReceiverInterface](#page-88-0) "interface" and the [ApplicationPrimitive-](#page-80-1)

The [SenderReceiverInterface](#page-88-0) "interface" has a [VariableDataPrototype](#page-88-1) "velocity" which is of type "velocityType". The invalid value[1](#page-39-3) of the [ApplicationPrimi-](#page-80-1)

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• Upon user request, an AUTOSAR authoring tool MAY create XML

• An AUTOSAR authoring tool SHALL not change the uuid while

• An AUTOSAR authoring tool SHALL continue interpreting an AUTOSAR

processing an AUTOSAR model unless it is explicitly intended by the

Export of data from a database with unique uuids, change data in external tools and then re-import into the database. During the re-import the uuids aid the unambiguous assignment of model elements to data in the database.

descriptions which contains uuids for each Identifiable.

be used in order to increase the performance of the comparison.

user.

–

shows the original model.

**elements** d

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

40 of 89

:SenderReceiverInterface isService = false shortName = interface

:SenderReceiverInterface isService = false shortName = interface

ApplicationPrimitiveDataType: ApplicationPrimitiveDataType shortName = Boolean

+type

:VariableDataPrototype shortName = buttonPressed

+dataElement

+element

+dataElement

:ARPackage shortName = OEM

:ApplicationPrimitiveDataType shortName = velocityType

+displayFormat

+element

:DisplayFormatString value = %f6.2

cause aggregations to the new model elements have been added.

:DisplayFormatString value = %f6.2

+type

+type

:VariableDataPrototype shortName = velocity

<span id="page-40-0"></span>**Figure 3.6: Original Model**

The model which is described in Figure [3.7](#page-40-1) contains two additional model elements: [VariableDataPrototype](#page-88-1) "buttonPressed" and the [ApplicationPrimi-](#page-80-1)

These elements are marked as changed because they were added. The [ARPackage](#page-80-2) "OEM" and the [SenderReceiverInterface](#page-88-0) "interface" are marked as changed be-

> :VariableDataPrototype shortName = velocity

**Figure 3.7: Modified model - added Data Element and Data Types**

— AUTOSAR CONFIDENTIAL —

+dataElement

+element

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

+element

:NumericalValueSpecification value = 10000

+invalidValue

[tiveDataType](#page-80-1) "Boolean".

:ARPackage shortName = OEM

uuid = 6 shortName = OEM

:ApplicationPrimitiveDataType shortName = velocityType

+element

<span id="page-40-1"></span>+displayFormat

:NumericalValueSpecification value = 10000

+invalidValue

41 of 89

:SenderReceiverInterface isService = false shortName = interface

In Figure [3.8](#page-41-0) the invalid value of [ApplicationPrimitiveDataType](#page-80-1) "velocityType" was extended. The change in the object [ValueSpecification](#page-88-2) is propagated to the

> :VariableDataPrototype shortName = velocity

**Figure 3.8: Modified model - changed Invalid Value**

The [shortName](#page-87-0) of the [ApplicationPrimitiveDataType](#page-80-1) in Figure [3.9](#page-42-0) was

Changing the [shortName](#page-87-0) of an object implies a change of the references to this object.

Therefore, the [VariableDataPrototype](#page-88-1) "velocityType" is also changed. All these

If a model element is moved to a different [ARPackage](#page-80-2) then only the source and the target [ARPackage](#page-80-2) are changed (Their list of elements changes). This is described in

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

+dataElement

+element

[Identifiable](#page-83-0) [ApplicationPrimitiveDataType](#page-80-1).

<span id="page-41-0"></span>:DisplayFormatString value = %f6.2

changes are propagated to the containing [ARPackage](#page-80-2) "OEM".

+type

:ARPackage shortName = OEM

:ApplicationPrimitiveDataType shortName = velocityType

changed from "velocityType" to "speedType".

:NumericalValueSpecification value = 10000

+invalidValue +displayFormat

+element

VALUE = 20000 value = 20000

Figure [3.10.](#page-42-1)

42 of 89

:SenderReceiverInterface isService = false shortName = interface

:SenderReceiverInterface isService = false shortName = interface

+elements

:ARPackage shortName = supplier

+element

:ARPackage shortName = OEM

:ApplicationPrimitiveDataType shortName = velocityType

:ARPackage shortName = OEM

shortName = OEM

:ApplicationPrimitiveDataType shortName = velocityType

<span id="page-42-1"></span>+displayFormat

+element

:NumericalValueSpecification value = 10000

+invalidValue

43 of 89

+element

speedType

+displayFormat

<span id="page-42-0"></span>:DisplayFormatString value = %f6.2

:DisplayFormatString value = %f6.2

essarily change depending on the layout of the [referenceBase](#page-80-0)s.

+type

:VariableDataPrototype shortName = velocity

**Figure 3.9: Modified model - renamed Element ("speedType")**

Please note that all absolute references that point to moved elements need to be changed as well. This is required because AUTOSAR uses absolute short name paths

> :VariableDataPrototype shortName = velocity

**Figure 3.10: Modified model - moved Element ("interface") to another Package**

If references would have been relative references then the references would not nec-

— AUTOSAR CONFIDENTIAL —

+dataElement

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

+dataElement +type

:NumericalValueSpecification value = 10000

+invalidValue

for referencing elements.

The following sections describe requirements on interpreting AUTOSAR models that

In order to create an overall model the content described in the partial-models need to

The following algorithm describes a 2-way merge. Due to missing experience with handling complex AUTOSAR models in development processes, strategies for resolv-

In order to reduce manual interaction for resolving merge conflicts, tools may take additional information into consideration. This information can e.g. be derived out of an earlier version of the overall model (origin model, 3-way merge) or out of information

<span id="page-43-1"></span>**3.2.2.1 Authoring tool SHALL be able to handle partial AUTOSAR models**

<span id="page-43-4"></span>**[TR\_IOAT\_00061] Authoring tool SHALL be able to handle partial AUTOSAR mod-**

*Rationale:* Allow for splitting up AUTOSAR models over several sub models which can be

*Use Case:* According to various process approaches, an AUTOSAR model may be split up

stored, versioned, and modified independently.

<span id="page-43-2"></span>**3.2.2.2 Authoring tool SHALL support the merging of AUTOSAR models**

<span id="page-43-3"></span>**[TR\_IOAT\_00042] Authoring tool SHALL support the merging of AUTOSAR mod-**

— AUTOSAR CONFIDENTIAL —

AUTOSAR authoring tools SHALL support handling of partial models. This includes in particular support of dangling references as well as appropriate constraint validation. When storing an AUTOSAR partial model as an AUTOSAR XML description this needs to be valid with respect to the

AUTOSAR XML schema: i.e. each of such files contains a full path beginning

into several files and have to be merged to a complete and consistent model.

See "Generic Structure Template" [\[3\]](#page-8-2) for detailed description on how to mark an

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

have been split up into several partial-models, each stored in an individual file.

ing merge conflicts are left open to implementation of tools.

from the root element AUTOSAR.

aggregation as atpSplitable.

stored in meta-data for data exchange.

<span id="page-43-0"></span>**3.2.2 Merging models**

be merged.

**els** d

*Description:*

*Dependencies:* –

*Supporting Material:*

c*()*

**els** d

44 of 89

An AUTOSAR authoring tools SHALL support the merging of AUTOSAR models that have been split up and stored in multiple partial models. The minimum granularity of an AUTOSAR model is explicitly modeled in the AUTOSAR meta-model: If an aggregation is marked as atpSplitable, then the aggregated elements MAY be described in different files. If the aggregation is not marked as atpSplitable, then the aggregated content SHALL be stored in the same file as the aggregating element.

The tool SHALL be able to read the submodels in any order. There is no

XML description of "S". Each file would contain the description of the [ARPackage](#page-80-2) "pkg". While interpreting the contents of the two files the AUTOSAR authoring tool must make sure that only one instance of "pkg" is

This requirement is refined by [\[TR\\_IOAT\\_00044\]](#page-46-2), [\[TR\\_IOAT\\_00043\]](#page-36-3),

See "Generic Structure Template" [\[3\]](#page-8-2) for detailed description on how to mark an

created in the internal representation of the AUTOSAR model.

[\[TR\\_IOAT\\_00040\]](#page-47-2), [\[TR\\_IOAT\\_00063\]](#page-45-2), [\[TR\\_IOAT\\_00064\]](#page-44-1) and

<span id="page-44-1"></span>**[TR\_IOAT\_00064] AUTOSAR authoring/integration tools SHALL resolve refer-**

artifacts, the references shall be bound

5

— AUTOSAR CONFIDENTIAL —

When an AUTOSAR tools loads partial models, it shall be able to handle

• late binding of references: When a partial model is loaded which

contains [Identifiable](#page-83-0)s which are referenced by previously loaded

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

5

When storing an AUTOSAR model as an AUTOSAR XML description in several files, each file needs to be valid with respect to the AUTOSAR XML schema: i.e. each file contains a full path beginning from the root element AUTOSAR. Let's assume that an AUTOSAR model defines an [AtomicSwComponentType](#page-81-0) "A" and a [SenderReceiverInterface](#page-88-0) "S" within the same [ARPackage](#page-80-2) named "pkg". The XML description of "A" can be located in another file than the

Merging of a model also includes the resolution of references.

*Rationale:* Allow for splitting up AUTOSAR models over several sub models which can be

stored, versioned, and developed independently.

*Description:*

*Use Case:*

*Dependencies:*

*Supporting Material:*

c*()*

**ences** d

45 of 89

*Description:*

preference.

[\[TR\\_IOAT\\_00024\]](#page-39-2).

<span id="page-44-0"></span>**3.2.2.3 AUTOSAR tool SHALL resolve references**

references. This includes:

aggregation as atpSplitable.

4

*Rationale:* Allow for integration of components that have been developed or modified by

In case of conflicts, these need to be resolved with human interaction, since semantic knowledge is needed in most cases for the decisions. Basically, for handling conflicts,

Merging tools might infer suggestions from additional information. If the sub-models are derived from a common origin, the 3-way merge algorithms can be applied. Addi-

For example, a timestamp could be used to indicate the time of modification of an element (the initial creation of an instance is considered as a modification, too), where

The attribute [ARObject](#page-79-1).[timestamp](#page-80-3) is optional since its existence is not critical for the

<span id="page-45-1"></span>**3.2.2.5 AUTOSAR tools SHALL accept double defined [ARElement](#page-79-2)s as long as**

<span id="page-45-2"></span>**[TR\_IOAT\_00063] AUTOSAR tools SHOULD accept double defined elements as**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

there is a need for regulation for mastership and how this is to be applied.

modification means any change as described in the section above.

resolved).

*Use Case:* [\[UC\\_IOAT\\_00010\]](#page-16-11), [\[UC\\_IOAT\\_00001\]](#page-16-6)

tionally meta-data for data exchange could be used.

**their nonSplitables are the same**

**long as their non-splitables are not conflicting** d

*Dependencies:* [\[TR\\_IOAT\\_00067\]](#page-31-4)

–

c*[\(UC\\_IOAT\\_00010,](#page-16-11) [UC\\_IOAT\\_00001\)](#page-16-6)*

<span id="page-45-0"></span>**3.2.2.4 Handling Conflicts**

*Supporting Material:*

process.

46 of 89

4 • handling dangling references: if a reference cannot be bound, it shall be flagged as error, but the partial model shall still be loaded. Open references shall be visible in the authoring systems (e.g. the name of a referenced object shall be shown even if the reference cannot be

different parties but referring common definitions which are not yet available.

AUTOSAR tools should load partial models containing double defined elements as long as their non-splitable elements are non conflicting. An AUTOSAR tool should indicate double defined elements with conflicting non-splitable elements

as error. Elements are considered as conflicting if the same element is

described in different files with different values.

*Use Case:* [\[UC\\_IOAT\\_00010\]](#page-16-11), [\[UC\\_IOAT\\_00001\]](#page-16-6)

<span id="page-46-0"></span>**3.2.2.6 Handling merge conflicts: optimistic approach**

–

c*[\(UC\\_IOAT\\_00010,](#page-16-11) [UC\\_IOAT\\_00001\)](#page-16-6)*

*Rationale:* Ensure robustness and enable fixing of errors, e.g. violations of [constr\_2525].

In the case of an optimistic approach for resolving conflicts, work is allowed on copies of a model and only when the models are synchronized/integrated potential conflicts

Whenever a merge conflict is detected (i.e. two AUTOSAR models contain model elements which have the same [shortName](#page-87-0) but a different description), the conflict

This could be implemented by the tool by interactively asking the user to choose the

Additional meta-data on the model elements can help finding out the correct model element. E.g. if a timestamp is assigned to a model element it can be decided which

Another approach for resolving or even avoiding merge conflicts is described in sec-

<span id="page-46-1"></span>**3.2.2.7 Authoring tool SHOULD provide a mechanism for resolving merging**

<span id="page-46-2"></span>**[TR\_IOAT\_00044] Authoring tool SHOULD provide a mechanism for resolving**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

*Description:*

*Supporting Material:*

are be resolved.

needs to be resolved.

right model element.

tion [3.2.2.8.](#page-47-0)

47 of 89

information is newer than the other.

**conflicts**

**merging conflicts** d

*Dependencies:* –

AUTOSAR authoring tools SHOULD provide a mechanism for resolving

*Rationale:* Allow for integration of models which have been modified by different parties. *Use Case:* When integrating models which have been modified and extended by different

The probability of merge conflicts can be reduced by a well defined work-flow. For example, in a top down development process [\[UC\\_IOAT\\_00005\]](#page-16-7) an OEM could de-

The refinement of the decomposition could be done by different suppliers. If each supplier modifies a disjunctive part of the model no merge conflicts will occur when

In order to support this strategy the supplier needs to know which parts of a model are

These access rights SHOULD be exchanged together with meta-data for supporting data exchange. If access rights are defined an AUTOSAR authoring tool SHOULD

<span id="page-47-1"></span>**3.2.2.9 Authoring tool SHOULD prohibit the user from modifying model ele-**

<span id="page-47-2"></span>**[TR\_IOAT\_00040] Authoring tool SHOULD prohibit the user from modifying**

*Rationale:* Prohibit a user from modifying model elements he is not allowed to change. *Use Case:* OEM wants to send information to tier-1 supplier. OEM wants to lock certain

model elements so that the tier-1 is not allowed to change them. 5

— AUTOSAR CONFIDENTIAL —

An AUTOSAR authoring tool SHOULD only allow the user to modify, create or delete model elements which he is allowed to change. The information if a model element is allowed to be modified should be represented to the user.

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

prohibit the user from modifying model elements that are marked as read-only.

parties merge conflicts are likely to occur.

<span id="page-47-0"></span>**3.2.2.8 Handling merge conflicts: access control approach**

merging the results into the OEMs model of the full system.

**ments that are marked read-only**

**model elements that are marked read-only** d

allowed to be changed and which parts are not allowed to be changed.

merging conflicts. This mechanism could be e.g. implemented by an interactive user interface which allows for choosing from conflicting elements or by using further meta-data such as the timestamp (e.g. the latest version of an element

*Description:*

*Supporting Material:*

*Description:*

48 of 89

c*()*

*Dependencies:* –

–

compose a system down to a given granularity.

shall be used), etc.

4 *Dependencies:* meta-data for data exchange could define the access-rights on model elements.

Figure [3.12,](#page-49-0) Figure [3.13](#page-49-1) and Figure [3.14](#page-50-1) describe two example models and the result after merging them. The underlying meta-model for those examples is described in Figure [3.11.](#page-48-1) Splitable aggregations are marked by the stereotype atpSplitable.

> Identifiable + shortName: Identifier

Package PackageableElement

«atpSplitable» +element

0..\*

+ attribute1: String + attribute2: String

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

+dataSpec 1

 «atpSplitable»

**Figure 3.11: Meta-model of the models described in this section**

— AUTOSAR CONFIDENTIAL —

Element1 Element2

DataSpec

+dataSpec 1

*Supporting Material:*

Root

49 of 89

-- -

-

 -

«atpSplitable»

-- -

<span id="page-48-1"></span>-

 

+package 0..\*

> --

c*()*

–

<span id="page-48-0"></span>**3.2.2.10 Example on merging models**

The access-policies can support the merging of models, see [\[TR\\_IOAT\\_00042\]](#page-43-3).

:Element1 shortName = CentralLockingMaster

> :DataSpec attribute1 = text1

:Element2 shortName = engineControl shortLabel = TwoSpec

:Element1 shortName = PassengerDoorLock

> :DataSpec attribute2 = onother text attribute1 = one text

+dataSpec «atpSplitable»

+dataSpec «atpSplitable»

:Element2

shortName = engineControl

uuid = 3

+element

«atpSplitable»

«atpSplitable»

«atpSplitable» +element

+element «atpSplitable»

:Root

:Root

50 of 89

+package

+package «atpSplitable»

:Package shortName = OEM1

«atpSplitable» +element

<span id="page-49-0"></span>**Figure 3.12: First example model**

<span id="page-49-1"></span>**Figure 3.13: Second example model**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

:Package shortName = OEM1

 

:Element1 shortName = CentralLockingMaster

> :DataSpec attribute1 = text1

+dataSpec «atpSplitable»

:Element1 shortName = PassengerDoorLock

:Element2 shortName = engineControl shortLabel = TwoSpec

:DataSpec attribute1 = text 21 attribute2 = text 22

:DataSpec attribute2 = onother text attribute1 = one text

+dataSpec «atpSplitable»

+dataSpec

:Element2

shortName = engineControl

uuid = 3

 - 

- -

+element

+element «atpSplitable»

«atpSplitable»

+element

«atpSplitable»

<span id="page-50-1"></span>**Figure 3.14: Result of merging the two example models**

As described in the sections above, the minimum required data exchange mechanism of AUTOSAR authoring tools is the interpretation and creation of AUTOSAR XML de-

The separation over several files imposes the risk that a file gets lost during the data exchange or a file was accidentally transmitted incompletely. Listing all files that belong to a shipment as meta-data for data exchange would allow the receiver to check if all

The meta-data for data exchange should contain information that supports the ex-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

<span id="page-50-0"></span>**3.3 Shipment of AUTOSAR models and related artifacts**

scriptions which can be split up over several files.

change of AUTOSAR models and related artifacts:

files have been received.

51 of 89

:Root

+package «atpSplitable»

:Package shortName = OEM1 AUTOSAR CP Release 4.4.0

 -

• List of physical artifacts (e.g. files) that belong to the shipment in order to detect missing or superfluous artifacts. The physical artifacts are represented according

• Access rights on model elements which allow for transmitting information which

• Explicit annotation of deleted, moved and added model elements in order to sup-

<span id="page-51-0"></span>**3.3.1 AUTOSAR tool SHALL be able to interpret and create ASAM Container**

<span id="page-51-1"></span>**[TR\_IOAT\_00036] AUTOSAR tool SHALL be able to interpret and create ASAM**

Catalog file that contains meta-data about the relevant artfacts:

An AUTOSAR tool SHALL be able to interpret and create ASAM Container

the catalog to find the physical file names of the artifacts

Support the exchange of additional information about exchanged

Table [3.1](#page-56-0) illustrates a (practicable) example for a set of [category](#page-84-0)s for [Engi](#page-82-1)[neeringObject](#page-82-1)s / <ABLOCK> for AUTOSAR artifacts containing partial models.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• SHALL be able to load the partial models from the artifacts denoted in

• SHALL be able to resolve [EngineeringObject](#page-82-1) via the meta-data in

• SHOULD be able to interpret / maintain the UPD-Attribute in <ABLOCK> • SHOULD be able to only load a subset of the partial models depending

XML-descriptions and their usage. e.g. access policies, checksum, list of files

The Catalog also allows to find the relevant artifacts independent from the

Per shipment all meta-data for data exchange must be stored in a single file. Meta-data for data exchange is not splitable. Otherwise meta-data for

• Checksum for each file in order to allow for detection of modification.

model elements are allowed to be changed by the receiver.

**Catalog file for meta-data exchange**

**Container Catalog file for meta-data exchange** d

the catalog

on particular use cases

that contain the XML description.

position in the file system.

meta-data would be required.

ASAM container catalog [\[20\]](#page-9-2)

*Use Case:* [\[UC\\_IOAT\\_00008\]](#page-16-5)

to [EngineeringObject](#page-82-1).

port merging.

*Description:*

*Rationale:*

*Dependencies:*

c*[\(UC\\_IOAT\\_00008\)](#page-16-5)*

*Supporting Material:*

52 of 89

Example [3.3](#page-52-0) illustrates a directory structure of AUTOSAR XML descriptions. The correlating ASAM CC is shown in example [3.4.](#page-52-1) Note that for the first entry (SysDescr

**<!DOCTYPE CATALOG PUBLIC** "-//ASAM//DTD CONTAINER CATALOG:V3.0.0:LAI:IAI:CC.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

<span id="page-52-0"></span>"FillerCap") the representation of additional meta-data is illustrated.

+-- FillerCap\_cc.xml <!-- the catalog file -->

+-- RBCentralElements\_Standard.arxml

| +-- FillerCapCompo\_SWCD.arxml | \-- FillerCapCompo\_Doc.arxml

+-- FillerCap\_SWCompo.arxml +-- FillerCap\_SysDescr.arxml

| +-- FCPCtrl\_SWCD.arxml | \-- FCPCtrl\_Doc.arxml

| +-- FCPIdctr\_SWCD.arxml | \-- FCPIdctr\_Doc.arxml

| +-- INTEG\_SWCD.arxml | \-- INTEG\_Doc.arxml

| +-- IOIfc\_SWCD.arxml | \-- IOIfc\_Doc.arxml

> +-- SWTNrm\_SWCD.arxml \-- SWTNrm\_Doc.arxml

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**<SHORT-NAME>**FillerCap**</SHORT-NAME>**

**<CATEGORY>**PRJ**</CATEGORY>**

**<LANGUAGE>**en**</LANGUAGE>**

DTD//EN" "catalog\_V3\_0\_0.sl.dtd" **>**

**<SHORT-NAME>**FillerCap**</SHORT-NAME>**

**<AREF CATEGORY=**"SysDescr"**>**FillerCap**</AREF> <AREF CATEGORY=**"SWCompo"**>**FillerCap**</AREF>**

**Example 3.3**

|

|

|

|

|

|

C:\TEMP\FILLERCAP

+-- FillerCapCompo

+-- FCPCtrl

+-- FCPIdctr

+-- INTEG

+-- IOIfc

\-- SWTNrm

<span id="page-52-1"></span>**Example 3.4**

**<CATALOG>**

53 of 89

**<ADMIN-DATA>**

**</ADMIN-DATA> <ABLOCKS> <ABLOCK>**

**<AREFS>**

**<AREF CATEGORY=**"Standard"**>**RBCentralElements**</AREF>**

**<AREF CATEGORY=**"Doc"**>**FillerCap**</AREF> <AREF CATEGORY=**"SWCD"**>**FillerCap**</AREF> <AREF CATEGORY=**"Doc"**>**SWTNrm**</AREF> <AREF CATEGORY=**"SWCD"**>**SWTNrm**</AREF> <AREF CATEGORY=**"Doc"**>**IOIfc**</AREF> <AREF CATEGORY=**"SWCD"**>**IOIfc**</AREF> <AREF CATEGORY=**"Doc"**>**INTEG**</AREF> <AREF CATEGORY=**"SWCD"**>**INTEG**</AREF> <AREF CATEGORY=**"Doc"**>**FCPIdctr**</AREF> <AREF CATEGORY=**"SWCD"**>**FCPIdctr**</AREF> <AREF CATEGORY=**"Doc"**>**FCPCtrl**</AREF> <AREF CATEGORY=**"SWCD"**>**FCPCtrl**</AREF>**

**<SHORT-NAME>**FillerCap**</SHORT-NAME> <CATEGORY>**SysDescr**</CATEGORY>**

**<REVISION-LABEL>**3.1.0**</REVISION-LABEL>**

**<SD GID=**"MD5"**>**B7296055E71F42807DF5FDB93EE0F50D**</SD>**

**<ISSUED-BY>**TheSender**</ISSUED-BY>**

**<FILE>**FillerCap\_SysDescr.arxml**</FILE>**

**<FILE>**FillerCap\_SWCompo.arxml**</FILE>**

**<SHORT-NAME>**RBCentralElements**</SHORT-NAME>**

**<SHORT-NAME>**FillerCapCompo**</SHORT-NAME>**

**<FILE>**RBCentralElements\_Standard.arxml**</FILE>**

**<FILE>**FillerCapCompo/FillerCap\_SWCD.arxml**</FILE>**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**<SHORT-NAME>**FillerCap**</SHORT-NAME>**

**<CATEGORY>**SWCompo**</CATEGORY>**

**<CATEGORY>**Standard**</CATEGORY>**

**<CATEGORY>**SWCD**</CATEGORY>**

**</AREFS> </ABLOCK>**

**<ABLOCK UPD=**"NEW"**>**

**<ADMIN-DATA>**

**<SDGS>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK>**

54 of 89

**</SDG> </SDGS> </ADMIN-DATA>**

**<DOC-REVISIONS> <DOC-REVISION>**

**</DOC-REVISION> </DOC-REVISIONS>**

**<SDG GID=**"AUTOSAR"**>**

**<ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK>**

55 of 89

**<SHORT-NAME>**FillerCapCompo**</SHORT-NAME>**

**<FILE>**SWNrm/SWTNrm\_SWCD.arxml**</FILE>**

**<FILE>**SWNrm/SWTNrm\_Doc.arxml**</FILE>**

**<FILE>**IOIfc/IOIfc\_SWCD.arxml**</FILE>**

**<FILE>**IOIfc/IOIfc\_Doc.arxml**</FILE>**

**<FILE>**INTEG/INTEG\_SWCD.arxml**</FILE>**

**<FILE>**INTEG/INTEG\_Doc.arxml**</FILE>**

**<FILE>**FCPIdctr/FCPIdctr\_SWCD.arxml**</FILE>**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**<SHORT-NAME>**FCPIdctr**</SHORT-NAME>**

**<FILE>**FillerCapCompo/FillerCap\_Doc.arxml**</FILE>**

**<CATEGORY>**Doc**</CATEGORY>**

**<CATEGORY>**SWCD**</CATEGORY>**

**<CATEGORY>**Doc**</CATEGORY>**

**<SHORT-NAME>**SWTNrm**</SHORT-NAME>**

**<SHORT-NAME>**SWTNrm**</SHORT-NAME>**

**<SHORT-NAME>**IOIfc**</SHORT-NAME> <CATEGORY>**SWCD**</CATEGORY>**

**<SHORT-NAME>**IOIfc**</SHORT-NAME>**

**<SHORT-NAME>**INTEG**</SHORT-NAME> <CATEGORY>**SWCD**</CATEGORY>**

**<SHORT-NAME>**INTEG**</SHORT-NAME>**

**<CATEGORY>**Doc**</CATEGORY>**

**<CATEGORY>**SWCD**</CATEGORY>**

**<CATEGORY>**Doc**</CATEGORY>**

**<ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> <ABLOCK>**

**<FILES>**

**</FILES> </ABLOCK> </ABLOCKS> </CATALOG>**

one of

information.

56 of 89

**<SHORT-NAME>**FCPIdctr**</SHORT-NAME>**

**<SHORT-NAME>**FCPCtrl**</SHORT-NAME>**

**<SHORT-NAME>**FCPCtrl**</SHORT-NAME>**

**<FILE>**FCPIdctr/FCPIdctr\_Doc.arxml**</FILE>**

**<FILE>**FCPCtrl/FCPCtrl\_SWCD.arxml**</FILE>**

**<FILE>**FCPCtrl/FCPCtrl\_Doc.arxml**</FILE>**

<span id="page-55-0"></span>**3.4 Naming convention of AUTOSAR XML description files**

XML descriptions should use the following pattern for the file names:

**–** name of a module according to [TPS\_GST\_00017]

filenames. However, some examples are given by Table [3.1.](#page-56-0)

{module}\_[{SubUseCaseAbbr}\_]{UseCaseAbbr}.arxml

According to [\[TR\\_IOAT\\_00062\]](#page-29-1) AUTOSAR XML descriptions SHALL use the file ex-

**[TR\_IOAT\_00069] Name pattern for AUTOSAR XML description files** d AUTOSAR

• {module} describes the subject of the AUTOSAR XML description, for example

• {SubUseCaseAbbr} (optional) defines the intended sub-usage of the contained

• {UseCaseAbbr} defines the intended usage of the contained information. AUTOSAR has not formally defined the use cases for AUTOSAR XML description

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**<CATEGORY>**Doc**</CATEGORY>**

**<CATEGORY>**SWCD**</CATEGORY>**

**<CATEGORY>**Doc**</CATEGORY>**

<span id="page-55-1"></span>tension ".arxml" (short for AUTOSAR XML).

**–** the name of a component

**–** even a fixed name like "SYS"

**–** the name of the ECU

The maximum length of the filename is restricted to 255 characters. The following

BAMF Build Action Manifest BSWMD BSW Module Description

EcucValues ECU Configuration Values

ISigs Signals of the Interaction Layer

SWCompo Ecu Software Composition

**Table 3.1: Use cases for AUTOSAR XML descriptions**

<span id="page-56-1"></span>**[TR\_IOAT\_00070] Kind-based SubUseCase** d Note that if one wants to use separate artifacts for the elements related to software component or module, it is recommended to use the {kind} as SubUseCaseAbbr. For example the [CompuMethod](#page-81-1)s for a component named foo, would be in an artifact named foo\_CompuMethods\_SWCT.arxml.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Standard Standardized objects SysDescr System description SysExtr System extract SysSigs System Signals

Prot EcucValues Protected ECU Configuration Values

HWT Hardware Topology

Keyword Keyword definitions PDUs Protocol Data Unit SWCD Component Type

Blueprint Blueprints Doc Documentation DiagExtr Diagnostic Extract Example Example objects EcuExtr Ecu Extract STMD, VSMD EcucParamDef ECU Configuration Parameter Definition

restrictions apply:

c*[\(RS\\_IOAT\\_00003\)](#page-16-3)*

c*()*

57 of 89

name ::= [a-zA-Z][a-zA-Z0-9\_]\*

SubUseCaseAbbr ::= [a-zA-Z][a-zA-Z0-9]\* UseCaseAbbr ::= [a-zA-Z][a-zA-Z0-9]\*

<span id="page-56-0"></span>**SubUseCaseAbbr UseCaseAbbr Description**

Can, Lin, Flexray Frames Frames

<span id="page-57-0"></span>**3.5 Specialized AUTOSAR tools**

subset of the AUTOSAR models.

supported by the tool B.

AUTOSAR system.

58 of 89

model.

before and is relevant for the processing step in question.

<span id="page-57-1"></span>**3.5.1 Requirements for predictable tool interoperability**

this formal compatibility check would become questionable.

tool-vendor and ask for implementation of the missing features.

Chapter [4.2](#page-69-0) for more information on those compliance classes.)

choosing tools that are used in an AUTOSAR development process.

Tools that consume AUTOSAR models which have been created in earlier phases should be able to interpret and understand all information which has been defined

This implies that an AUTOSAR tool chain may consist of tools which process only a

Therefore, tools can be considered AUTOSAR compliant even if they are specialized to particular tasks and therefore only handle a special subset of the AUTOSAR meta-

It should be predictable that two tools are able to exchange their models. In an early phase in the development process it should be possible to find out if two tools are able to exchange models which will be created in later phases. This could be a criterion for

The formal validation of this expression would require all AUTOSAR tools to formally describe the supported subset of the AUTOSAR meta-model. It needs to be checked if the structure and semantics of all meta-classes that are supported by the tool A is also

This approach would check if two tools can exchange information if all supported features are used. Usually not all features are always used and therefore the results of

A more pragmatic approach would be to compare features which describe the supported functionalities in a more abstract way. A starting point for these functionalities are the tasks defined in the "AUTOSAR methodology" document [\[2\]](#page-8-1). AUTOSAR should

A more elaborate compatibility test can then be performed which can be based on a number of test-models that are created in early phases of the development of an

In practice the information if two tools can exchange models is not the only criterion for choosing a special tool (consider criteria such as usability, know how with existing tools, etc). It is not very likely that e.g. a supplier switches to another tool because it is not completely compatible with the tool of an OEM. Instead he would approach the

In order to get a set of AUTOSAR authoring tools which have comparable functionalities and are able to exchange their models, a set of compliance classes can help. (See

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

precisely define the required inputs and provided outputs of those tasks.

<span id="page-58-0"></span>**3.5.1.1 Documentation of AUTOSAR tool SHOULD describe supported features**

<span id="page-58-3"></span>**[TR\_IOAT\_00016] Documentation of AUTOSAR tool SHOULD describe supported**

The sections [3.1,](#page-25-1) [3.2](#page-34-3) and [3.3](#page-50-0) described some general concepts and requirements on tool interoperability. The following list describes some observations on handling of AUTOSAR models with special focus on tools that do not cover all information that is

• AUTOSAR models are exchanged via AUTOSAR XML descriptions which can be split up over several partial models. While interpreting an AUTOSAR XML description an AUTOSAR tool must merge the contents of the different partial

• While merging AUTOSAR models conflicts can occur. Often user-interaction is required for the resolving of merge conflicts. A tool can usually only provide

• While merging AUTOSAR models which were created by different parties (e.g.: integration of several independently developed models to an overall model) violations of semantic constraints can show up. Each AUTOSAR model could be valid in itself. However, violations can show up if all sub models are merged and checked together. These violations can only be solved by tools that are able to

• A tool can very well perform its intended function even if some errors exist in the model. Only the information that is required for performing the intended function

<span id="page-58-2"></span>• **[TR\_IOAT\_00073] Utilize BuildActionManifest** d An AUTOSAR tool may be supported by BuildActionManifest (see [TPS\_GST\_00294]) to specify its

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

interaction mechanisms for model elements that are internally represented.

models into the internal data-structure of the tool (see section [3.1.3\)](#page-30-0).

defined in the "AUTOSAR methodology" document [\[2\]](#page-8-1)

between different tools.

<span id="page-58-1"></span>**3.5.2 Requirements on the integration of specialized tools**

The documentation of an AUTOSAR tool SHOULD describe the supported features. The description of the features SHOULD be based on the tasks

When choosing specialized Authoring tools that do not support the full set information described in the AUTOSAR meta-model for use in an AUTOSAR tool chain, it SHALL be predictable if AUTOSAR models can be exchanged

**features** d

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Use Case:* –

*Dependencies:* [\[TR\\_IOAT\\_00076\]](#page-34-4)

–

represented by the AUTOSAR meta-model:

modify the violating information.

needs to be valid.

59 of 89

particular application. This can be supported by providing even blueprints of

The implementation of the "Data Format Level", "Content level", "Semantic level" and all higher levels highly depend on the AUTOSAR meta-model. Changes in the metamodel can be classified in two different classes. The criteria for these classes are

**Minor changes** Extensions in the meta-model that don't influence relations and con-

**Major changes** Changing the structure, semantics and/or the relations in the meta-

An AUTOSAR tool MAY be able to process AUTOSAR XML descriptions created according to different major versions of AUTOSAR. Therefore, it is feasible that content contributed by XML descriptions created according to different major versions can be freely combined inside the tool as long as the tool supports this approach. Nevertheless the default scenario for an AUTOSAR project is expected to use only one revision

Within a minor version, several revisions are created over time as a means to maintain the version. An AUTOSAR tool MAY but is not required to support all revisions of a specific version, e.g. it may support 4.0.1, 4.0.2, and 4.0.4. That is, 4.0.3 is left out in this example. In other words, tool vendors shall **not** be forced to upgrade all tools to support upcoming revisions because the changes implemented into a specific revision

Note that a tool that is e.g. unable to process an XML file created according to revision 4.0.3 MAY still load this file if it uses the XML Schema created for revision 4.0.4 as the

An AUTOSAR tool may be able to write AUTOSAR XML files according to a subset of the published revisions of a version. The tool is neither required to support **all** revisions for writing nor is it required to automatically write the file according to the latest revision.

An AUTOSAR tool MUST not change the AUTOSAR version of an XML description

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

straints between existing classes in the meta-model are considered as minor changes. Existing models are still valid when used in a tool that conforms to

model are considered as major changes. Existing models are no longer valid in

The following sections describe these two types of changes and their impact on

BuildActionManifest. c*[\(UC\\_IOAT\\_00008\)](#page-16-5)*

<span id="page-59-0"></span>**3.6 Support for different versions of the meta-model**

based on the effort that is usually required for adaptation of tools.

newer versions of the tool. They need to be updated.

the aforementioned levels in more details.

a new version of the meta-model.

might be irrelevant for the particular tool.

of XML schema.

basis for validation.

60 of 89

without permission by the user.

<span id="page-60-0"></span>**3.6.1 Minor changes in the meta-model**

• adding new (optional) aggregations,

• setting a class from abstract to concrete.

ing AUTOSAR XML descriptions.

• adding new (optional) references,

• adding new (optional) attributes,

• adding new meta-classes,

tions and

different abstraction levels:

level.

classes.

61 of 89

These changes don't influence the existing structure, interrelationships and constraints within the meta-model: Existing instances of an old meta-model remain valid with re-

• adding semantic constraints which do not effect existing meta-classes and rela-

These minor changes in the meta-model SHOULD result in minor changes in the XML representation (existing XML descriptions remain valid with respect to a new AUTOSAR XML schema). AUTOSAR tools that are implemented according to a new version of the AUTOSAR meta-model (only minor changes have been performed) can interpret existing AUTOSAR XML descriptions. The following sections describe the effect on the

• "Physical level": changes on the meta-model don't have any affect on the physical

• "Data format level": The new AUTOSAR XML schema contains additional XML

Since AUTOSAR tools and the respective AUTOSAR XML schema shall allow

In other words: It is only possible to exchange partially defined AUTOSAR XML descriptions if most of the content is considered to be optional in the AUTOSAR XML schema. Adding a new optional element doesn't violate the validity of exist-

• "Content level": It is expected that new versions of the tool implementations are more powerful with respect to the coverage of meta-classes defined by the AUTOSAR meta-model. Therefore they will be able to interpret existing XML

• "Semantic level": The additional constraints are limited to the extensions. An existing AUTOSAR model is still valid with respect to the new constraints since these constraints have by definition of minor changes no impact on existing meta-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

elements which represent the new content defined by the meta-model.

descriptions remain valid with respect to the new AUTOSAR XML schema.

for exchanging partially described AUTOSAR models[2](#page-60-1)

descriptions and create the internal data-representation.

<span id="page-60-1"></span><sup>2</sup>See requirement on AUTOSAR authoring tools [\[TR\\_IOAT\\_00035\]](#page-31-3)

spect to a new meta-model. The following changes result in minor changes:

AUTOSAR CP Release 4.4.0

, existing AUTOSAR XML

Please note: An old AUTOSAR tool can still fully interpret an AUTOSAR XML descrip-

Additionally, AUTOSAR tools are not required to support the full set of information

They can ignore information they do not understand. Therefore an old tool could still

Of course this old tool is usually not able to modify features that have been introduced

An overview over the compatibility of AUTOSAR tools and AUTOSAR XML descriptions

**description** compatible compatible

Otherwise a tool can still interpret the new XML description. However it is not able to modify information that was not available in the old

XML description[3](#page-0-0)

AUTOSAR format.

• Adding constraints for existing meta-classes and relations

Fully compatible only if new features are not used in the new

.

**Table 3.2: Compatibility matrix for minor changes**

Major changes are modifications on the meta-model which go beyond minor changes.

• Changing the upper multiplicity of attributes, references or composite associations from 1 to a value bigger than one or vice versa (Those changes usually require changing the internal data structure of tools. Lists of elements need to be

• Adding new specializations to meta-classes which did not already have special-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

**Old AUTOSAR tool New AUTOSAR tool**

tion if the new features have not been used in the description.

defined in the meta-model (see section [3.5](#page-57-0) for more details).

in case of **minor changes** is listed in Table [3.2.](#page-61-1)

<span id="page-61-0"></span>**3.6.2 Major changes in the meta-model**

• Removing of meta-classes and relations

• Renaming of meta-classes or relations

• Changes on the semantics

in the extended meta-model.

<span id="page-61-1"></span>**Old AUTOSAR XML**

**New AUTOSAR XML description (minor**

**change)**

These include:

supported)

62 of 89

izations before

interpret the supported features and ignore the additional features.

AUTOSAR CP Release 4.4.0

compatible

Existing AUTOSAR models can no longer be used without modifications in a tool that supports the new version of the meta-model. An AUTOSAR tool SHALL reject the import or provide means to automatically or manually update the model to the new

Please note, that major changes in the meta-model only have an effect on a tool if the changed structures are supported by the tool. E.g. If a tool is specialized on the creation of software components and it doesn't support aspects described in the ECU Resource Template [\[6\]](#page-8-5) then any major change in the meta-model concerning the ECU descriptions doesn't have any impact on that tool: From the point of view of this

An overview over the compatibility of AUTOSAR tools and AUTOSAR XML descriptions

Compatible only if changes in the meta-model do not affect the content described in the new XML description. Otherwise the tool SHOULD reject the XML description.

**Table 3.3: Compatibility matrix for major changes**

<span id="page-62-1"></span>**[TR\_IOAT\_00066] AUTOSAR tool SHALL properly handle Meta-Model versions** d

*Rationale:* The AUTOSAR meta model and the derived AUTOSAR data exchange format

5

— AUTOSAR CONFIDENTIAL —

It should be predictable if tools (potentially with different underlying meta model

• An AUTOSAR tool MAY but is not forced to support multiple versions of

description to another version of the AUTOSAR meta-model without user

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• An AUTOSAR authoring tools MUST not change an AUTOSAR xml

<span id="page-62-0"></span>**3.6.3 AUTOSAR tool SHALL properly handle Meta-Model versions**

versions) can exchange AUTOSAR models.

the AUTOSAR meta-model

interaction.

will change over time.

**Old AUTOSAR tool New AUTOSAR tool**

version. Information on update should be given to the user.

specialized tool, old AUTOSAR models remain compatible.

<span id="page-62-2"></span>in case of **major changes** is listed in Table [3.3.](#page-62-2)

**description** compatible

**Old AUTOSAR XML**

**New AUTOSAR XML**

*Description:*

63 of 89

**description (major change)**

AUTOSAR CP Release 4.4.0

Compatible only if changes in the meta-model do not affect the content described in the old XML description. Otherwise an upgrade mechanism should be provided by the AUTOSAR tool.

compatible

4

<span id="page-63-4"></span>**[TR\_IOAT\_00005] Authoring tool SHOULD support upgrading AUTOSAR models**

The minimum granularity of an AUTOSAR model SHALL be defined in the meta-model. If aggregations in the meta-model are marked as atpSplitable, then the aggregated elements may be stored in different models. Please note that each individual

The AUTOSAR meta-model supports meta-data for storing version information and authorship for each element that is derived from the meta-class Identifiable.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR authoring tools SHOULD support upgrading AUTOSAR models from at least the last major version of the meta-model. It is not required that an authoring tool supports the upgrade of arbitrary AUTOSAR models. Only the content that is internally supported by the tool SHOULD be upgradeable. If the tool doesn't support automatic or manual upgrade of models then it SHALL

It is not required that a tool creates AUTOSAR XML descriptions that are valid

*Dependencies:* XML schema versions see [\[TR\\_IOAT\\_00012\]](#page-27-2) and [\[TR\\_IOAT\\_00062\]](#page-29-1)

<span id="page-63-0"></span>**3.6.4 Authoring tool SHOULD support upgrading AUTOSAR models**

reject the import of old XML description.

<span id="page-63-1"></span>**3.7 Support for versioning of AUTOSAR models**

XML file SHALL be valid with respect to the AUTOSAR XML schema.

<span id="page-63-3"></span>**3.7.2 Annotation of AUTOSAR model elements by version information**

*Rationale:* Reuse of existing AUTOSAR models.

*Use Case:* [\[UC\\_IOAT\\_00002\]](#page-16-12)

–

<span id="page-63-2"></span>**3.7.1 Granularity of AUTOSAR models**

with respect to older AUTOSAR XML schema.

*Use Case:* [\[UC\\_IOAT\\_00002\]](#page-16-12)

–

*Supporting Material:*

*Description:*

*Supporting Material:*

64 of 89

*Dependencies:* –

c*[\(UC\\_IOAT\\_00002\)](#page-16-12)*

d

c*[\(UC\\_IOAT\\_00002\)](#page-16-12)*

<span id="page-64-0"></span>**3.8 Standardized error handling**

d

*Description:*

*Rationale:*

*Supporting Material:*

whenever:

of the tool.

65 of 89

• the user inserts new data,

• the user inserts some specific data or

*Dependencies:* –

<span id="page-64-1"></span>**3.8.1 AUTOSAR tools SHALL perform a standardized error handling**

about those errors while using different tools.

tools for e.g. structural design.

*Use Case:* [\[UC\\_IOAT\\_00005\]](#page-16-7), [\[UC\\_IOAT\\_00006\]](#page-16-13), [\[UC\\_IOAT\\_00008\]](#page-16-5)

for more details see information below.

c*[\(RS\\_IOAT\\_00002,](#page-16-14) [UC\\_IOAT\\_00005,](#page-16-7) [UC\\_IOAT\\_00006,](#page-16-13) [UC\\_IOAT\\_00008\)](#page-16-5)*

work with an AUTOSAR model that contains semantic inconsistencies.

• AUTOSAR XML descriptions are interpreted or created,

• the user explicitly triggers a validation of the model.

(not only meta-model specialists) can solve the problem.

Let, for example, developers at different organizations using different AUTOSAR tools

Now, let the error messages according to the inconsistencies be reported by the particular tools. How can the partners be sure that they talk about the same issue if each

When working with an AUTOSAR authoring tool the validity of an AUTOSAR model can be checked at a wide variety of user interactions. E.g. the model could be checked

According to [\[TR\\_IOAT\\_00003\]](#page-32-4), an AUTOSAR tool SHALL support validity checks. Further details are not specified by AUTOSAR and are left over to the implementation

All error messages SHALL be significant and meaningful enough that ECU developers

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

of the tools reports a different error without a hint to a standardized error case?

<span id="page-64-2"></span>**[TR\_IOAT\_00065] AUTOSAR tools SHALL perform a standardized error handling**

In order to be able to exchange information about errors in models it is required to have a common vocabulary for model errors. This allows for discussing

As a rationale for this proposal, please consider a scenario where different project partners carry out an AUTOSAR software project by means of different

<span id="page-65-0"></span>**3.8.2 Error codes on semantic level**

ing to the following pattern (see chapter [2.2.4\)](#page-23-1):

error-code needs to be created.

straint language.

**errors**

in the AUTOSAR templates

**tions of errors** d

66 of 89

case the constraint is violated[4](#page-65-3)

expressed in the AUTOSAR template specifications.

<span id="page-65-1"></span>**3.8.3 Guidelines for standardized error reporting**

ported:

cations.

Authoring tools shall check the validity of AUTOSAR models against semantic constraints (see requirement [\[TR\\_IOAT\\_00003\]](#page-32-4)). If semantic constraints are violated, an

The semantic constraints are defined in the AUTOSAR template specifications accord-

For each detected semantic constraint violation the following information shall be re-

• **ConstraintId**: The Id mentioned in the template specification which SHALL be displayed in case the constraint is violated. Note that this ConstraintId shall be reported in the error message. The tool may introduce its own tool specific error

• **ConstraintHeadline**: the formal definition of the constraint using the object con-

• **Severity**: The severity {fatal, critical, uncritical} defines the behavior of the tool in

Note that an AUTOSAR Tool might evaluate additional constraints which are not (yet)

In this case it shall **not** define a ConstraintId outside of AUTOSAR. Otherwise such tool specific ConstraintId would potentially be in conflict with future AUTOSAR specifi-

<span id="page-65-2"></span>**3.8.3.1 Interactive authoring tool SHOULD guide the user to the locations of**

<span id="page-65-4"></span>**[TR\_IOAT\_00049] Interactive authoring tool SHOULD guide the user to the loca-**

<span id="page-65-3"></span><sup>4</sup>As the severity is considered from the perspective of the tool, it is **not** specified with the constraints

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

• **ConstraintDescription**: The human readable description of the constraint.

**[constr\_<ConstraintId>] <ConstraintHeadline>** d <Constraint description> c*()*

ids which shall not be confused with any AUTOSAR ConstraintId.

.

• **path** Name and path of the element in the AUTOSAR XML description.

An interactive authoring tool SHOULD guide the user to the locations of errors. If possible the error messages SHOULD contain a hint that describes how the

*Description:*

*Supporting Material:*

c*()*

**errors** d

*Rationale:*

*Supporting Material:*

c*()*

**errors** d

*Use Case:* –

*Supporting Material:*

c*()*

67 of 89

*Use Case:* – *Dependencies:* -

*Use Case:* – *Dependencies:* –

error can be fixed.

–

errors.

–

*Rationale:* Support user while fixing errors in an AUTOSAR model

<span id="page-66-0"></span>**3.8.3.2 Authoring tool SHOULD support exchanging information about errors**

<span id="page-66-2"></span>**[TR\_IOAT\_00050] Authoring tool SHOULD support exchanging information about**

*Description:* An AUTOSAR authoring tool SHOULD support exchanging information about

<span id="page-66-1"></span>**3.8.3.3 AUTOSAR tool MAY use well structured error messages**

*Description:* AUTOSAR tool MAY use well structured error messages.

*Dependencies:* this is an extension of [\[TR\\_IOAT\\_00049\]](#page-65-4)

–

<span id="page-66-3"></span>**[TR\_IOAT\_00068] Authoring tool SHOULD support exchanging information about**

*Rationale:* Provide as much information as suitable for particular error message. Support the recognition of relevant information in error message.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

Some tools (e.g.: highly specialized batch tools) might indicate an error but might only provide limited means for fixing the error. A standardized

representation of information of the errors including the location in the model that can be read into another tool can help identifying and fixing the problems.

An AUTOSAR tool may structure is messages along its own purpose using specific fields. This may be represented even using XML and may be standardized in upcoming

The following list is a collection of proposed information items in particular applicable

**ConstraintCode** Reference to the semantic constraint mentioned in the AUTOSAR

**ShortName** A unique identification which allows to refer to particular error messages.

**Component** Such information item may help the user to locate the problem in the

**BaseUrl** An url for a base directory which can be used as basis for file references in a

**ObjectCategory** The [category](#page-84-0) of for example the involved [ApplicationPrimi-](#page-80-1)

**Object** The shortName based reference to the AUTOSAR element which caused the

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

log file. This is typically the root direactory of a project structure.

**PrimaryErrorReference** Reference to the root cause if applicable

**ToolName** The name of the tool which reported the error

**Value** The actual found value which caused the problem

**ToolVersion** The version of the tools which reported the error

**ScopeEntryReference** Reference to a scoping message if applicable

**IncidentUrl** The Url which refers to the artifact in which the error occurs

This can also be used to establish references between error messages, e.g. for

to log files used for exchanging information about errors.

**Signature** Signature of the message for duplicate checks

Screening and also to trace back to root cause

**StandardErrorCode** The reference to the AUTOSAR error code

**ErrorCode** A symbolic name for the message text

template specification.

**Timestamp** A time stamp for the message

**Desc** The human readable message text.

**ColumNumber** The column of the error position

**LongName** The title of the error message

[tiveDataType](#page-80-1) (e.g.VALUE)

**LineNumber** The line number of the error position

AUTOSAR versions.

model

error

68 of 89

See chapter Physical Data Format Content Semantic Methodology Presentation

An AUTOSAR tool may be called "AUTOSAR compliant" if it implements the mandatory requirements on AUTOSAR authoring tools defined in this document. For better readability the requirements of this document are summarized in the following section.

The following table lists all requirements on AUTOSAR tools which are required for tool interoperability. Note that the mandatory requirements are indicated by the word

Each requirement is assigned to a number of abstraction levels (marked by "x"). This allows for e.g. easily identifying all requirements that are relevant on the content level and all higher level. For example, a plugin for an AUTOSAR authoring tool could directly access the internal data structure of the authoring tool: Plugin and authoring tool would exchange information on content level. For this communication requirements on lower

**Requirements on AUTOSAR Tools Abstraction Level**

[\[TR\\_IOAT\\_00010\]](#page-26-2) AUTOSAR tool SHALL support sets of files [3.1.1.1](#page-26-1) X [\[TR\\_IOAT\\_00012\]](#page-27-2) AUTOSAR tool SHALL support AUTOSAR XML descriptions [3.1.2.1](#page-27-1) X

elements as AUTOSAR XML descriptions [3.1.2.2](#page-28-0) <sup>X</sup> [\[TR\\_IOAT\\_00062\]](#page-29-1) Authoring tool SHALL support well defined serialization [3.1.2.3](#page-29-0) X

[\[TR\\_IOAT\\_00024\]](#page-39-2) Authoring tool SHALL support unique identification of model elements [3.2.1.6](#page-39-0) X

[\[TR\\_IOAT\\_00042\]](#page-43-3) AUTOSAR tool SHALL support the merging of AUTOSAR models [3.2.2.2](#page-43-2) X

their nonSplitables are the same [3.2.2.5](#page-45-1) <sup>X</sup>

Catalog file for meta-data exchange [3.3.1](#page-51-0) <sup>X</sup> <sup>X</sup>

of the user [3.1.3.1](#page-30-1) <sup>X</sup> <sup>X</sup> [\[TR\\_IOAT\\_00035\]](#page-31-3) Authoring tool SHALL support exchange of partial information [3.1.3.2](#page-31-0) X X [\[TR\\_IOAT\\_00003\]](#page-32-4) Authoring tool SHALL support validity checks [3.1.4.1](#page-32-2) X X [\[TR\\_IOAT\\_00060\]](#page-33-1) AUTOSAR tool SHALL support variants [3.1.4.2](#page-33-0) X X

[\[TR\\_IOAT\\_00061\]](#page-43-4) Authoring tool SHALL be able to handle partial AUTOSAR models [3.2.2.1](#page-43-1) X X X

[\[TR\\_IOAT\\_00064\]](#page-44-1) AUTOSAR tool SHALL resolve references [3.2.2.3](#page-44-0) X X

[\[TR\\_IOAT\\_00066\]](#page-62-1) AUTOSAR tool SHALL properly handle Meta-Model versions [3.6.3](#page-62-0) X X X X X 5

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[\[TR\\_IOAT\\_00033\]](#page-28-1) Authoring tool SHALL be able to import and export supported model

[\[TR\\_IOAT\\_00007\]](#page-30-2) Authoring tool SHALL NOT change model contents without the intention

[\[TR\\_IOAT\\_00063\]](#page-45-2) AUTOSAR tools SHALL accept double defined [ARElement](#page-79-2)s as long as

[\[TR\\_IOAT\\_00036\]](#page-51-1) AUTOSAR tool SHALL be able to interpret and create ASAM Container

<span id="page-68-1"></span>**4.1 Summary of requirements on AUTOSAR tools**

<span id="page-68-0"></span>**4 Compliance**

SHALL (instead of SHOULD).

levels are not relevant.

**Mandatory Requirements**

69 of 89

See chapter

4 **Requirements on AUTOSAR Tools Abstraction Level**

[\[TR\\_IOAT\\_00065\]](#page-64-2) AUTOSAR tools SHALL perform a standardized error handling [3.8.1](#page-64-1) X X X X X

between AUTOSAR models [3.2.1.1](#page-36-1) <sup>X</sup> <sup>X</sup>

conflicts [3.2.2.7](#page-46-1) <sup>X</sup> <sup>X</sup>

that are marked read-only [3.2.2.9](#page-47-1) <sup>X</sup> [\[TR\\_IOAT\\_00016\]](#page-58-3) Documentation of AUTOSAR tool SHOULD describe supported features [3.5.1.1](#page-58-0) X [\[TR\\_IOAT\\_00005\]](#page-63-4) Authoring tool SHOULD support upgrading AUTOSAR models [3.6.4](#page-63-0) X X X X X

[\[TR\\_IOAT\\_00050\]](#page-66-2) Authoring tool SHOULD support exchanging information about errors [3.8.3.2](#page-66-0) X [\[TR\\_IOAT\\_00069\]](#page-55-1) Naming convention for the AUTOSAR XML descriptions [3.4](#page-55-0) X

<span id="page-69-1"></span>**4.2.1 Compliance classes based on coverage of the meta-model**

<span id="page-69-2"></span>**4.2.2 Testing the compliance of an AUTOSAR authoring tool**

[\[TR\\_IOAT\\_00076\]](#page-34-4) AUTOSAR SHOULD support the Description of Data Exchange Points [3.1.5.1](#page-34-1) X **Table 4.1: Requirements on AUTOSAR tools**

In order to allow for seamless tool interoperability, AUTOSAR tools should support a common set of features - the tools should implement a common coverage of the

Otherwise one tool would generate AUTOSAR models that cannot be interpreted by another tool. The definition of these common sets of features highly depends on the intended work-flow. The compliance classes should be based on the ability to perform

The compliance of a given tool could be tested by defining a set of AUTOSAR XML descriptions which need to be processed by the AUTOSAR authoring tools. These compliance tests should be performed in early phases of an AUTOSAR system development by the stakeholders who need to exchange AUTOSAR models. This document does not define any models for testing the interoperability of AUTOSAR authoring tools.

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[\[TR\\_IOAT\\_00048\]](#page-31-5) Authoring tool SHOULD support AUTOSAR extension mechanism [3.1.3.3](#page-31-1) X X [\[TR\\_IOAT\\_00067\]](#page-31-4) Authoring tool SHOULD maintain references [3.1.3.4](#page-31-2) X X

[\[TR\\_IOAT\\_00043\]](#page-36-3) Authoring tool SHOULD provide a mechanism for showing differences

[\[TR\\_IOAT\\_00044\]](#page-46-2) Authoring tool SHOULD provide a mechanism for resolving merging

[\[TR\\_IOAT\\_00049\]](#page-65-4) Interactive authoring tool SHOULD guide the user to the locations of

<span id="page-69-0"></span>**4.2 Notes on compliance**

tasks in the AUTOSAR Methodology [\[2\]](#page-8-1).

AUTOSAR meta-model.

70 of 89

[\[TR\\_IOAT\\_00040\]](#page-47-2) Authoring tool SHOULD prohibit the user from modifying model elements

**Optional Requirements**

errors

AUTOSAR CP Release 4.4.0

Physical Data Format Content Semantic Methodology

[3.8.3.1](#page-65-2) X X

Presentation

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[22\]](#page-9-4)).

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

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-70-0"></span>**A Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

71 of 89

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

**Pattern in GST** : This is an approach to simplify the definition of the meta model by ap-

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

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

72 of 89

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

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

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

73 of 89

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties .

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

74 of 89

system context for the selection / setting of a concrete variant.

<span id="page-74-0"></span>**B History of Specification Items**

<span id="page-74-2"></span>**B.1.1 Added Specification Items in R4.0.3**

other. [UC\_IOAT\_00009] Filter and merge AUTOSAR models [\[UC\\_IOAT\\_00010\]](#page-16-11) Handling of identical double definitions

user

models

model

[\[TR\\_IOAT\\_00010\]](#page-26-2) AUTOSAR tool SHALL support sets of files

**Number Heading**

**Use cases**

**Requirements**

75 of 89

<span id="page-74-1"></span>**B.1 History of Specification Items according to AUTOSAR R4.0.3**

[\[UC\\_IOAT\\_00001\]](#page-16-6) Intergrate extracts from an AUTOSAR model of an OEM passed for further

[\[UC\\_IOAT\\_00008\]](#page-16-5) An AUTOSAR model and related artifacts are shipped from one party to an-

[\[TR\\_IOAT\\_00007\]](#page-30-2) Authoring tool SHALL NOT change model contents without the intention of the

[\[TR\\_IOAT\\_00033\]](#page-28-1) Authoring tool SHALL be able to import and export supported model elements

[\[TR\\_IOAT\\_00036\]](#page-51-1) AUTOSAR tool SHALL be able to interpret and create ASAM Container Catalog

[TR\_IOAT\_00037] Meta-data for data exchange SHALL be based on existing standards and

[TR\_IOAT\_00038] Description of access rights SHOULD allow for being mapped to data structures that are different from the AUTOSAR meta-model [TR\_IOAT\_00039] Meta-data for data exchange SHALL NOT change the content of AUTOSAR

[\[TR\\_IOAT\\_00040\]](#page-47-2) Authoring tool SHOULD prohibit the user from modifying model elements that

[\[TR\\_IOAT\\_00043\]](#page-36-3) Authoring tool SHOULD provide a mechanism for showing differences between

[\[TR\\_IOAT\\_00044\]](#page-46-2) Authoring tool SHOULD provide a mechanism for resolving merging conflicts

[\[TR\\_IOAT\\_00049\]](#page-65-4) Interactive authoring tool SHOULD guide the user to the locations of errors [\[TR\\_IOAT\\_00050\]](#page-66-2) Authoring tool SHOULD support exchanging information about errors

[TR\_IOAT\_00055] Meta-data for data exchange SHOULD contain information about errors in the

[TR\_IOAT\_00056] Meta-data for data exchange SHOULD contain information about deleted,

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[\[TR\\_IOAT\\_00048\]](#page-31-5) Authoring tool SHALL support AUTOSAR extension mechanism

[\[TR\\_IOAT\\_00061\]](#page-43-4) Authoring tool SHALL be able to handle partial AUTOSAR models

changed and moved elements

[\[TR\\_IOAT\\_00062\]](#page-29-1) Authoring tool SHALL support well defined serialization

[\[TR\\_IOAT\\_00016\]](#page-58-3) Documentation of AUTOSAR tool SHOULD describe supported features [\[TR\\_IOAT\\_00024\]](#page-39-2) Authoring tool SHALL support unique identification of model elements

refinement and implementation to a supplier [\[UC\\_IOAT\\_00002\]](#page-16-12) Dealing with changes of the AUTOSAR meta model over time [\[UC\\_IOAT\\_00005\]](#page-16-7) Usage within the different steps of top-down functional development [\[UC\\_IOAT\\_00006\]](#page-16-13) Support for direct exchange of AUTOSAR models in a tool-chain

[\[TR\\_IOAT\\_00005\]](#page-63-4) Authoring tool SHOULD support upgrading AUTOSAR models

[\[TR\\_IOAT\\_00012\]](#page-27-2) AUTOSAR tool SHALL support AUTOSAR XML descriptions

as AUTOSAR XML descriptions [\[TR\\_IOAT\\_00035\]](#page-31-3) Authoring tool SHALL support exchange of partial information

SHALL be defined by AUTOSAR

file for meta-data exchange

are marked read-only

AUTOSAR models

[\[TR\\_IOAT\\_00060\]](#page-33-1) AUTOSAR tool SHALL support variants

[\[TR\\_IOAT\\_00063\]](#page-45-2) AUTOSAR tools SHALL accept double defined ARElements as long as their

**Table B.1: Added Specification Items in R4.0.3**

<span id="page-75-0"></span>**B.2 History of Specification Items according to AUTOSAR R4.1.1**

**Table B.2: Added Specification Items in R4.1.1**

<span id="page-75-2"></span>**B.3 History of Specification Items according to AUTOSAR R4.2.2**

**Table B.3: Added Traceables in 4.2.2**

[\[TR\\_IOAT\\_00007\]](#page-30-2) Authoring tool SHALL NOT change model contents without the intention of

**Table B.4: Changed Traceables in 4.2.2**

[\[UC\\_IOAT\\_00001\]](#page-16-6) Integrate extracts from an AUTOSAR model of an OEM passed for further refinement and implementation to a supplier

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

[\[UC\\_IOAT\\_00002\]](#page-16-12) Dealing with changes of the AUTOSAR meta model over time

[\[UC\\_IOAT\\_00005\]](#page-16-7) Usage within the different steps of top-down functional development

[\[UC\\_IOAT\\_00004\]](#page-16-4) Allowing for concurrent work on the same mode

[\[TR\\_IOAT\\_00074\]](#page-32-3) AUTOSAR Authoring tool SHOULD follow specified access rights

nonSplitables are the same

[\[TR\\_IOAT\\_00069\]](#page-55-1) Name pattern for AUTOSAR XML description files

[\[TR\\_IOAT\\_00070\]](#page-56-1) Kind-based SubUseCase

<span id="page-75-1"></span>**B.2.1 Added Specification Items in R4.1.1**

[\[TR\\_IOAT\\_00073\]](#page-58-2) Utilize BuildActionManifest

[\[TR\\_IOAT\\_00071\]](#page-17-2) Basic Concepts of Data Exchange

[\[TR\\_IOAT\\_00072\]](#page-25-2) Support for AUTOSAR XML Data Exchange

**Number Heading**

<span id="page-75-3"></span>**B.3.1 Added Traceables in 4.2.2**

[TR\_IOAT\_00075] No empty wrappers

<span id="page-75-4"></span>**B.3.2 Changed Traceables in 4.2.2**

<span id="page-75-5"></span>**B.3.3 Deleted Traceables in 4.2.2**

**Id Heading**

76 of 89

the user

**Id Heading**

**Id Heading**

[\[TR\\_IOAT\\_00064\]](#page-44-1) AUTOSAR authoring/integration tools SHALL resolve references [\[TR\\_IOAT\\_00066\]](#page-62-1) AUTOSAR tool SHALL properly handle Meta-Model versions [\[TR\\_IOAT\\_00067\]](#page-31-4) AUTOSAR Authoring tool SHOULD maintain references

[\[TR\\_IOAT\\_00068\]](#page-66-3) Authoring tool SHOULD support exchanging information about errors

[\[UC\\_IOAT\\_00006\]](#page-16-13) Support for direct exchange of AUTOSAR models in a tool-chain

other. [UC\_IOAT\_00009] Filter and merge AUTOSAR models [\[UC\\_IOAT\\_00010\]](#page-16-11) Handling of identical double definitions

<span id="page-76-0"></span>**B.3.4 Added Constraints in 4.2.2**

<span id="page-76-1"></span>**B.3.5 Changed Constraints in 4.2.2**

<span id="page-76-2"></span>**B.3.6 Deleted Constraints in 4.2.2**

<span id="page-76-4"></span>**B.4.1 Added Traceables in 4.3.0**

<span id="page-76-5"></span>**B.4.2 Changed Traceables in 4.3.0**

<span id="page-76-6"></span>**B.4.3 Deleted Traceables in 4.3.0**

[TR\_IOAT\_00075] No empty wrappers

**Id Heading**

77 of 89

**Id Heading**

**Id Heading**

none

none

none

[\[UC\\_IOAT\\_00008\]](#page-16-5) An AUTOSAR model and related artifacts are shipped from one party to an-

**Table B.5: Deleted Traceables in 4.2.2**

<span id="page-76-3"></span>**B.4 History of Specification Items according to AUTOSAR R4.3.0**

[\[TR\\_IOAT\\_00076\]](#page-34-4) AUTOSAR SHOULD support the Description of Data Exchange Points

[\[TR\\_IOAT\\_00012\]](#page-27-2) AUTOSAR tool SHALL support AUTOSAR XML descriptions [\[TR\\_IOAT\\_00062\]](#page-29-1) Authoring tool SHALL support well defined serialization [\[TR\\_IOAT\\_00069\]](#page-55-1) Name pattern for AUTOSAR XML description files

**Table B.6: Added Traceables in 4.3.0**

**Table B.7: Changed Traceables in 4.3.0**

**Table B.8: Deleted Traceables in 4.3.0**

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

<span id="page-77-0"></span>**B.4.4 Added Constraints in 4.3.0**

<span id="page-77-1"></span>**B.4.5 Changed Constraints in 4.3.0**

<span id="page-77-2"></span>**B.4.6 Deleted Constraints in 4.3.0**

<span id="page-77-4"></span>**B.5.1 Added Traceables in 4.3.1**

<span id="page-77-5"></span>**B.5.2 Changed Traceables in 4.3.1**

**Number Heading**

[\[TR\\_IOAT\\_00036\]](#page-51-1)

[\[TR\\_IOAT\\_00040\]](#page-47-2)

[\[TR\\_IOAT\\_00063\]](#page-45-2)

78 of 89

<span id="page-77-3"></span>**B.5 History of Specification Items according to AUTOSAR R4.3.1**

[\[TR\\_IOAT\\_00016\]](#page-58-3) Documentation of AUTOSAR tool SHOULD describe supported features

[\[TR\\_IOAT\\_00050\]](#page-66-2) Authoring tool SHOULD support exchanging information about errors

[\[TR\\_IOAT\\_00076\]](#page-34-4) AUTOSAR SHOULD support the Description of Data Exchange Points

**Table B.9: Changed Traceables in 4.3.1**

— AUTOSAR CONFIDENTIAL —

alog file for meta-data exchange

non-splitables are not conflicting

are marked read-only

AUTOSAR tool SHALL be able to interpret and create ASAM Container Cat-

Authoring tool SHOULD prohibit the user from modifying model elements that

AUTOSAR tools SHOULD accept double defined elements as long as their

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

none

none

none

none

<span id="page-78-0"></span>**B.5.3 Deleted Traceables in 4.3.1**

<span id="page-78-1"></span>**B.5.4 Added Constraints in 4.3.1**

<span id="page-78-2"></span>**B.5.5 Changed Constraints in 4.3.1**

<span id="page-78-3"></span>**B.5.6 Deleted Constraints in 4.3.1**

none

none

none

79 of 89

models

model

[TR\_IOAT\_00037] Meta-data for data exchange SHALL be based on existing standards and

[TR\_IOAT\_00038] Description of access rights SHOULD allow for being mapped to data structures that are different from the AUTOSAR meta-model [TR\_IOAT\_00039] Meta-data for data exchange SHALL NOT change the content of AUTOSAR

[TR\_IOAT\_00055] Meta-data for data exchange SHOULD contain information about errors in the

[TR\_IOAT\_00056] Meta-data for data exchange SHOULD contain information about deleted,

**Table B.10: Deleted Traceables in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

SHALL be defined by AUTOSAR

changed and moved elements

**Number Heading**

<span id="page-79-0"></span>**C Mentioned Class Tables**

<span id="page-79-2"></span>packages of course).

*Class ARElement* (abstract)

Set

*Class ARObject* (abstract)

*Subclasses* –all concrete metaclasses–

*Base*

80 of 89

*Attribute Type Mul. Kind Note* – – – – –

*Note* Implicit base class of all classes in meta-model.

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base [ARObject](#page-79-1)*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-87-1) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

<span id="page-79-1"></span>**Table C.1: ARElement**

checksum String 0..1 attr Checksum calculated by the user's tool environment for

5

— AUTOSAR CONFIDENTIAL —

the checksum.

xml.name=S

**Tags:** xml.attribute=true

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

an ArObject. May be used in an own tool environment to determine if an ArObject has changed. The checksum has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ArObject

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModuleDescription, BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-81-1) ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, DataConstr, [DataExchangePoint,](#page-82-0) DataTransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterTo SlaveEventMappingSet, Documentation, EcucDefinitionCollection, EcucDestinationUriDefSet, Ecuc ModuleConfigurationValues, EcucModuleDef, EcucValueCollection, EndToEndProtectionSet, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FlatMap, General PurposeConnection, HwCategory, HwElement, HwType, IPv6ExtHeaderFilterSet, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *[PortInterface](#page-85-0)*, PortInterfaceMappingSet, Port PrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SwAddrMethod, SwAxisType, *SwComponentType*, SwRecord Layout, SwSystemconst, SwSystemconstantValueSet, SwcBswMapping, System, SystemSignal, System SignalGroup, TcpOptionFilterSet, *TimingExtension*, TransformationPropsSet, Unit, UnitGroup, ViewMap

an ArObject. May be used in an own tool environment to determine the last change of an ArObject. The timestamp has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the basis for all relative references within the package. The base needs to be selected according to the base

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

xml.sequenceOffset=30

xml.sequenceOffset=20

attribute within the references. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

4

<span id="page-80-3"></span>timestamp DateTime 0..1 attr Timestamp calculated by the user's tool environment for

**Table C.2: ARObject**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base [ARObject](#page-79-1)*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*,

arPackage [ARPackage](#page-80-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-80-0"></span>referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-80-1"></span>**Table C.3: ARPackage**

*Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *ApplicationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

5

— AUTOSAR CONFIDENTIAL —

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

element PackageableElement \* aggr Elements that are part of this package

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mul. Kind Note*

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Attribute Type Mul. Kind Note*

the timestamp.

xml.name=T

<span id="page-80-2"></span>ARPackages are open sets. This means that in a file based description system multiple files can be used

**Tags:** xml.attribute=true

*Class ARObject* (abstract)

*Class* **ARPackage**

*[Referrable](#page-87-1)*

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-87-1)*

81 of 89

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

<span id="page-81-0"></span>**Table C.4: ApplicationPrimitiveDataType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-83-0)*, *Multilanguage*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

5

— AUTOSAR CONFIDENTIAL —

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-87-1)*

<span id="page-81-1"></span>**Table C.5: AtomicSwComponentType**

*[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-87-1)*, *SwComponentType Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

Label

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=20

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

displayed e.g. in documents or measurement and

ComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Class* **ApplicationPrimitiveDataType**

*Class AtomicSwComponentType* (abstract)

*Class* **CompuMethod**

compuInternal ToPhys

compuPhysTo Internal

82 of 89

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mul. Kind Note*

– – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mul. Kind Note*

The subset and tailoring of the templates specifications (Meta-Classes, Attributes, Sdgs, Constraints, SpecItems)

**Tags:** xml.sequenceOffset=40

• an agreed profile

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

Baseline 1 aggr The baseline of the AUTOSAR standard that is used as a

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

SpecificationScope 0..1 aggr The speficication of the relevant subset of Autosar

<span id="page-82-1"></span>**Table C.7: DataExchangePoint**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

5

— AUTOSAR CONFIDENTIAL —

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Subclasses* AutosarEngineeringObject, BuildEngineeringObject, Graphic

1 attr Specifies the kind of this DataExchangePoint. It provides information if this DataExchangePoint represents • the output of a tool that produce data, • the input of a tool that consumes data or

reference within this Data Exchange Point.

standardized and custom specifications.

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

4

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-82-0"></span>**Table C.6: CompuMethod**

*Note* The Data Exchange Point describes the relationship between a work product and its intended use in the

• agreed profile between partner A and partner B in project xyz

*Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *Packageable*

DataFormatTailoring 0..1 aggr tailoring to the Autosar Exchange Data Format

An informal description is provided by the 'desc' and 'introduction' attributes of the DataExchangePoint. The informal description SHOULD include the subject that is described by this data exchange point.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

• producible data of tool A, version x • consumable data of tool B, version y

methodology with a tailoring of the AUTOSAR templates.

**Tags:** atp.recommendedPackage=DataExchangePoints

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

*Class* **CompuMethod**

*Class* **DataExchangePoint**

E.g.

kind DataExchangePoint Kind

*Class EngineeringObject* (abstract)

*Base [ARObject](#page-79-1)*

dataFormat Tailoring

referenced Baseline

specification Scope

83 of 89

*Element*, *[Referrable](#page-87-1)*

*Attribute Type Mul. Kind Note*

4

development cycle. Categories are such as

> • SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

engineering object.

Further roles need to be defined via Methodology.

Attribute is optional to support a default domain.

that it is modeled as NameToken and not as Identifier

since in ASAM-CC it is also a NameToken.

is stored. This allows to indicate various segments in the repository keeping the engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

category NameToken 1 attr This denotes the role of the engineering object in the

domain NameToken 0..1 attr This denotes the domain in which the engineering object

revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

shortLabel NameToken 1 attr This is the short name of the engineering object. Note

<span id="page-83-0"></span>**Table C.8: EngineeringObject**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

*Subclasses* [ARPackage,](#page-80-2) *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Class EngineeringObject* (abstract)

*Class Identifiable* (abstract)

84 of 89

*Base [ARObject](#page-79-1)*, *MultilanguageReferrable*, *[Referrable](#page-87-1)*

*Attribute Type Mul. Kind Note*

4

CryptoCipherSuite, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

<span id="page-84-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

— AUTOSAR CONFIDENTIAL —

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published 5

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

4 SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceNeeds*, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Structured Req, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls

*Class Identifiable* (abstract)

Point

desc MultiLanguageOverview Paragraph

85 of 89

*Attribute Type Mul. Kind Note*

4 in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

the IDs is not in practice disputed.

An example is

<span id="page-85-2"></span>The value can be expressed in decimal, octal, hexadecimal and binary representation. Negative numbers

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

**Tags:** xml.attribute=true

4

**Table C.9: Identifiable**

**Table C.10: Integer**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-85-0"></span>**Table C.11: Numerical**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-87-1)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* An instance of Integer is an element in the set of integer numbers ( ..., -2, -1, 0, 1, 2, ...).

xml.xsd.pattern=[+\-]?[1-9][0-9]\*|0[xX][0-9a-fA-F]+|0[bB][0-1]+|0[0-7]\*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-85-1"></span>Hexadecimal, Float. See the xsd pattern for details.

**Tags:** xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

expressed in decimal or float notation.

can only be expressed in decimal notation Range is from -2147483648 and 2147483647. **Tags:** xml.xsd.customType=INTEGER

xml.xsd.type=string

xml.xsd.type=string

*Class PortInterface* (abstract)

86 of 89

*Class Identifiable* (abstract)

*Primitive* **Integer**

*Primitive* **Numerical**

4

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

**Table C.12: PortInterface**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive denotes a name based reference. For detailed syntax see the xsd.pattern. • first slash (relative or absolute reference) [optional]

• a sequence of slashes and Identifiers [optional]

This primitive is used by the meta-model tools to create the references.

xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*

<span id="page-86-0"></span>base Identifier 0..1 attr This attribute reflects the base to be used for this

blueprintValue String 0..1 attr This represents a description that documents how the

index PositiveInteger 0..1 attr This attribute supports the use case to point on specific

**Table C.13: Ref**

— AUTOSAR CONFIDENTIAL —

reference.

blueprint.

**Tags:** xml.attribute=true

**Tags:** atp.Status=draft xml.attribute=true

**Tags:** xml.attribute=true

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

value shall be defined when deriving objects from the

elements in an array. This is in particular required if arrays are used to implement particular data objects.

• Identifier [required]

**Tags:** xml.xsd.customType=REF

*Attribute Datatype Mul. Kind Note*

xml.xsd.type=string

communication between an

Otherwise the flag is not set.

the applied service.

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU.

isService Boolean 1 attr This flag is set if the PortInterface is to be used for

*Class PortInterface* (abstract)

*Primitive* **Ref**

87 of 89

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

Identifiable to the sdg. By this, a shortName etc. can be

same as the name of an XML - element.

**Tags:** xml.attribute=true

assigned to the Sdg.

xml.sequenceOffset=25

caption.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.name=SDG-CAPTION-REF

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

TpConnectionIdent

*Package* M2::MSR::AsamHdo::SpecialData

explicitly modeled in the meta-model.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Base [ARObject](#page-79-1)*

shortName Fragment

*Class* **Sdg**

*Base [ARObject](#page-79-1)*

88 of 89

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-87-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Table C.14: Referrable**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not

moderately since all elements should be defined in the meta-model.

Caption is available, it is possible to establish a reference to the sdg structure.

sdgCaption SdgCaption 0..1 aggr This aggregation allows to assign the properties of

sdgCaptionRef SdgCaption 0..1 ref This association allows to reuse an already existing

5

— AUTOSAR CONFIDENTIAL —

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

Sdg can have various contents as defined by sdgContentsType. Special Data should only be used

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdg

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-87-1"></span>VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

4

<span id="page-88-0"></span>**Table C.15: Sdg**

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

SdgContents 0..1 aggr This is the content of the Sdg.

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-79-2)*, *[ARObject](#page-79-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-88-1) 1..\* aggr The data elements of this SenderReceiverInterface.

*Note* Base class for expressions leading to a value which can be used to initialize a data object.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses AbstractRuleBasedValueSpecification*, ApplicationValueSpecification, *CompositeValueSpecification*,

shortLabel Identifier 0..1 attr This can be used to identify particular value specifications

<span id="page-88-1"></span>**Table C.17: ValueSpecification**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base [ARObject](#page-79-1)*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-83-0)*, *Multilanguage*

initValue [ValueSpecification](#page-88-2) 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table C.18: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

Document ID 204: AUTOSAR\_TR\_InteroperabilityOfAutosarTools

might lead to a situation where the memory allocation can be avoided.

ConstantReference, NotAvailableValueSpecification, NumericalValueSpecification, ReferenceValue

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

for human readers, for example elements of a record type.

<span id="page-88-2"></span>**Table C.16: SenderReceiverInterface**

*DataInterface*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-85-0)*, *[Referrable](#page-87-1)*

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

*Class* **Sdg**

*Class* **SenderReceiverInterface**

*Class ValueSpecification* (abstract)

*Class* **VariableDataPrototype**

executes.

*Referrable*, *[Referrable](#page-87-1)*

*Attribute Type Mul. Kind Note*

*Base [ARObject](#page-79-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

Specification, TextValueSpecification *Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

sdgContents Type

invalidation Policy

89 of 89