• Added imposition time to constraints.

• Changed all lower multiplicities in the meta-model to 0 and introduced constraints that define at which time which model elements need to be available. For details please refer to the

• Editorial table updates

• No content changes

ChangeDocumentation.

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

published

• Document moved to Foundation

• Changed Document Status from Final to

<span id="page-0-0"></span>**Document Title** AUTOSAR Feature Model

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

**Document Identification No** 606

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

Exchange Format

**Document Change History**

• Editorial changes

• Editorial changes

• Editorial changes

• Added [\[TPS\\_FMDT\\_00064\]](#page-12-0)

4

Administration • Initial release

2 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional Overview](#page-8-0) 9

[2 Terminology](#page-13-0) 14

[3 Overview](#page-17-0) 18

[4 Feature Model](#page-19-0) 20

[5 Feature Selection](#page-40-0) 41

4 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[5.1 Example](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 5.2 Class [FMFeatureSelection](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [5.2.1 Reference](#page-43-0) feature . . . . . . . . . . . . . . . . . . . . . . . 44 [5.2.2 Attribute](#page-43-1) state . . . . . . . . . . . . . . . . . . . . . . . . . 44 5.2.3 [FMAttributeValue](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44

4.1 Class [FMFeatureModel](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.1.1 Reference](#page-20-0) feature . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.2 Reference](#page-22-0) root . . . . . . . . . . . . . . . . . . . . . . . . . 23 4.2 Class [FMFeature](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[4.2.1 Name and Documentation of a Feature](#page-24-0) . . . . . . . . . . . . 25 [4.2.2 Intended Binding Time](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [4.3 Attributes of a Feature](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 4.4 Class [FMFeatureDecomposition](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [4.4.1 Constraints and Terminology for](#page-28-0) FMFeatureDecomposition 29 [4.4.2 Categories of Feature Decompositions](#page-29-0) . . . . . . . . . . . . 30 [4.4.3 Attributes](#page-30-0) min and max . . . . . . . . . . . . . . . . . . . . . 31 [4.4.4 Hierarchical decomposition of Feature Models](#page-31-0) . . . . . . . . 32 [4.4.5 Why use referencing for](#page-32-0) FMFeature instead of aggregation? 33 4.5 Class [FMFeatureRestriction](#page-32-1) . . . . . . . . . . . . . . . . . . . . . 33 [4.5.1 Identifying and documenting](#page-33-0) FMFeatureRestrictions . . 34 [4.5.2 Example](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 4.6 Class [FMFeatureRelation](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [4.6.1 Attribute](#page-36-0) category . . . . . . . . . . . . . . . . . . . . . . . 37 [4.6.2 Identifying and documenting](#page-36-1) FMFeatureRelations . . . . 37 [4.6.3 Predefined Relations](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [4.7 Hierarchy, Restrictions and Relations](#page-38-0) . . . . . . . . . . . . . . . . . . . 39

[2.1 Terminology from graph theory](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Feature Model](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2 Feature Selection](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3 Feature Map](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Variant Handling in AUTOSAR](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 The case for Feature Models](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Sample Feature Model](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.4 Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.5 Document Conventions](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[5.2.3.1 Example](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [5.2.4 Selected Binding Time](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 5.3 Class [FMFeatureSelectionSet](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47

[5.3.1 Terminology and constraints](#page-46-1) . . . . . . . . . . . . . . . . . . 47 [5.3.2 Relation](#page-48-0) include . . . . . . . . . . . . . . . . . . . . . . . . 49 5.4 state and [include](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [5.5 Valid Feature Selection](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[6 Feature Map](#page-53-0) 54

[7 Common Concepts](#page-63-0) 64

[A Glossary](#page-70-0) 71

[B Reference Material](#page-74-0) 75

[C Mentioned Class Tables](#page-76-0) 77

[D Constraint History](#page-88-0) 89

5 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[D.1 Change History for AUTOSAR R4.1.1](#page-88-1) . . . . . . . . . . . . . . . . . . 89 [D.1.1 Added Constraints R4.1.1](#page-88-2) . . . . . . . . . . . . . . . . . . . . 89 [D.1.2 Changed Constraints R4.1.1](#page-88-3) . . . . . . . . . . . . . . . . . . 89 [D.1.3 Deleted Constraints R4.1.1](#page-88-4) . . . . . . . . . . . . . . . . . . . 89 [D.1.4 Added Traceables R4.1.1](#page-89-0) . . . . . . . . . . . . . . . . . . . . 90 [D.1.5 Changed Traceables R4.1.1](#page-90-0) . . . . . . . . . . . . . . . . . . 91 [D.1.6 Deleted Traceables R4.1.1](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 [D.2 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-90-2) . . . . . . . . . . 91 [D.2.1 Added Constraints in 4.2.1](#page-90-3) . . . . . . . . . . . . . . . . . . . 91 [D.2.2 Changed Constraints in 4.2.1](#page-90-4) . . . . . . . . . . . . . . . . . . 91 [D.2.3 Deleted Constraints in 4.2.1](#page-90-5) . . . . . . . . . . . . . . . . . . 91 [D.2.4 Added Specification Items in 4.2.1](#page-90-6) . . . . . . . . . . . . . . . 91

[B.1 Imposition Times of Constraints](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . 75 [B.2 Requirements Tracing](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[7.1 Special Data in Context of Feature Models](#page-63-1) . . . . . . . . . . . . . . . . 64 [7.2 Formulas that use Features](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 7.2.1 [FMFormulaByFeaturesAndAttributes](#page-64-1) . . . . . . . . . . 65 7.2.2 [FMConditionByFeaturesAndAttributes](#page-65-0) . . . . . . . . 66 7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-66-0) . . . . . . . 67 7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-67-0) . . . . . 68 [7.2.5 Evaluating Expressions that use Features and Attributes](#page-67-1) . . 68

[6.1 Example](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [6.2 Overview](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 6.3 Class [FMFeatureMap](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 6.4 Class [FMFeatureMapElement](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [6.5 Relationship with](#page-57-0) PredefinedVariant . . . . . . . . . . . . . . . . . 58 [6.6 So, how does it work?](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.7 Which variation points are affected by a particular](#page-59-0) FMFeature? . . . . 60

[D.2.5 Changed Specification Items in 4.2.1](#page-91-0) . . . . . . . . . . . . . 92 [D.2.6 Deleted Specification Items in 4.2.1](#page-91-1) . . . . . . . . . . . . . . 92 [D.3 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-91-2) . . . . . . . . . . 92 [D.3.1 Added Constraints in 4.2.2](#page-91-3) . . . . . . . . . . . . . . . . . . . 92 [D.3.2 Changed Constraints in 4.2.2](#page-91-4) . . . . . . . . . . . . . . . . . . 92 [D.3.3 Deleted Constraints in 4.2.2](#page-91-5) . . . . . . . . . . . . . . . . . . 92 [D.3.4 Added Specification Items in 4.2.2](#page-91-6) . . . . . . . . . . . . . . . 92 [D.3.5 Changed Specification Items in 4.2.2](#page-91-7) . . . . . . . . . . . . . 92 [D.3.6 Deleted Specification Items in 4.2.2](#page-91-8) . . . . . . . . . . . . . . 92 [D.4 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-92-0) . . . . . . . . . . 93 [D.4.1 Added Constraints in 4.3.0](#page-92-1) . . . . . . . . . . . . . . . . . . . 93 [D.4.2 Changed Constraints in 4.3.0](#page-92-2) . . . . . . . . . . . . . . . . . . 93 [D.4.3 Deleted Constraints in 4.3.0](#page-92-3) . . . . . . . . . . . . . . . . . . 93 [D.4.4 Added Specification Items in 4.3.0](#page-92-4) . . . . . . . . . . . . . . . 93 [D.4.5 Changed Specification Items in 4.3.0](#page-92-5) . . . . . . . . . . . . . 93 [D.4.6 Deleted Specification Items in 4.3.0](#page-92-6) . . . . . . . . . . . . . . 93 [D.5 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-92-7) . . . . . . . . . . 93 [D.5.1 Added Constraints in 4.3.1](#page-92-8) . . . . . . . . . . . . . . . . . . . 93 [D.5.2 Changed Constraints in 4.3.1](#page-92-9) . . . . . . . . . . . . . . . . . . 93 [D.5.3 Deleted Constraints in 4.3.1](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [D.5.4 Added Specification Items in 4.3.1](#page-93-1) . . . . . . . . . . . . . . . 94 [D.5.5 Changed Specification Items in 4.3.1](#page-93-2) . . . . . . . . . . . . . 94 [D.5.6 Deleted Specification Items in 4.3.1](#page-93-3) . . . . . . . . . . . . . . 94 [D.6 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-93-4) . . . . . . . . . . 94 [D.6.1 Added Constraints in 4.4.0](#page-93-5) . . . . . . . . . . . . . . . . . . . 94 [D.6.2 Changed Constraints in 4.4.0](#page-93-6) . . . . . . . . . . . . . . . . . . 94 [D.6.3 Deleted Constraints in 4.4.0](#page-93-7) . . . . . . . . . . . . . . . . . . 94 [D.6.4 Added Specification Items in 4.4.0](#page-93-8) . . . . . . . . . . . . . . . 94 [D.6.5 Changed Specification Items in 4.4.0](#page-94-0) . . . . . . . . . . . . . 95 [D.6.6 Deleted Specification Items in 4.4.0](#page-94-1) . . . . . . . . . . . . . . 95 [D.7 Change History for AUTOSAR R19-11 against R4.4.0](#page-94-2) . . . . . . . . . 95 [D.7.1 Added Constraints in 19-11](#page-94-3) . . . . . . . . . . . . . . . . . . . 95 [D.7.2 Changed Constraints in 19-11](#page-94-4) . . . . . . . . . . . . . . . . . 95 [D.7.3 Deleted Constraints in 19-11](#page-94-5) . . . . . . . . . . . . . . . . . . 95 [D.7.4 Added Specification Items in 19-11](#page-94-6) . . . . . . . . . . . . . . 95 [D.7.5 Changed Specification Items in 19-11](#page-94-7) . . . . . . . . . . . . . 95 [D.7.6 Deleted Specification Items in 19-11](#page-94-8) . . . . . . . . . . . . . . 95 [D.8 Change History for AUTOSAR R20-11 against R19-11](#page-95-0) . . . . . . . . . 96 [D.8.1 Added Constraints in R20-11](#page-95-1) . . . . . . . . . . . . . . . . . . 96 [D.8.2 Changed Constraints in R20-11](#page-95-2) . . . . . . . . . . . . . . . . 96 [D.8.3 Deleted Constraints in R20-11](#page-95-3) . . . . . . . . . . . . . . . . . 96 [D.8.4 Added Specification Items in R20-11](#page-95-4) . . . . . . . . . . . . . . 96 [D.8.5 Changed Specification Items in R20-11](#page-95-5) . . . . . . . . . . . . 96 [D.8.6 Deleted Specification Items in R20-11](#page-95-6) . . . . . . . . . . . . . 96 [D.9 Change History for AUTOSAR R21-11 against R20-11](#page-95-7) . . . . . . . . . 96 [D.9.1 Added Constraints in R21-11](#page-95-8) . . . . . . . . . . . . . . . . . . 96

6 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[D.9.2 Changed Constraints in R21-11](#page-96-0) . . . . . . . . . . . . . . . . 97 [D.9.3 Deleted Constraints in R21-11](#page-96-1) . . . . . . . . . . . . . . . . . 97 [D.9.4 Added Specification Items in R21-11](#page-96-2) . . . . . . . . . . . . . . 97 [D.9.5 Changed Specification Items in R21-11](#page-96-3) . . . . . . . . . . . . 97 [D.9.6 Deleted Specification Items in R21-11](#page-96-4) . . . . . . . . . . . . . 97 [D.10 Change History for AUTOSAR R22-11 against R21-11](#page-96-5) . . . . . . . . . 97 [D.10.1 Added Constraints in R22-11](#page-96-6) . . . . . . . . . . . . . . . . . . 97 [D.10.2 Changed Constraints in R22-11](#page-97-0) . . . . . . . . . . . . . . . . 98 [D.10.3 Deleted Constraints in R22-11](#page-97-1) . . . . . . . . . . . . . . . . . 98 [D.10.4 Added Specification Items in R22-11](#page-97-2) . . . . . . . . . . . . . . 98 [D.10.5 Changed Specification Items in R22-11](#page-97-3) . . . . . . . . . . . . 98 [D.10.6 Deleted Specification Items in R22-11](#page-97-4) . . . . . . . . . . . . . 98 [D.11 Change History for AUTOSAR R23-11 against R22-11](#page-97-5) . . . . . . . . . 98 [D.11.1 Added Constraints in R23-11](#page-97-6) . . . . . . . . . . . . . . . . . . 98 [D.11.2 Changed Constraints in R23-11](#page-97-7) . . . . . . . . . . . . . . . . 98 [D.11.3 Deleted Constraints in R23-11](#page-97-8) . . . . . . . . . . . . . . . . . 98 [D.11.4 Added Specification Items in R23-11](#page-98-0) . . . . . . . . . . . . . . 99 [D.11.5 Changed Specification Items in R23-11](#page-98-1) . . . . . . . . . . . . 99 [D.11.6 Deleted Specification Items in R23-11](#page-98-2) . . . . . . . . . . . . . 99 [D.12 Change History for AUTOSAR R24-11 against R23-11](#page-98-3) . . . . . . . . . 99 [D.12.1 Added Constraints in R24-11](#page-98-4) . . . . . . . . . . . . . . . . . . 99 [D.12.2 Changed Constraints in R24-11](#page-98-5) . . . . . . . . . . . . . . . . 99 [D.12.3 Deleted Constraints in R24-11](#page-98-6) . . . . . . . . . . . . . . . . . 99 [D.12.4 Added Specification Items in R24-11](#page-98-7) . . . . . . . . . . . . . . 99 [D.12.5 Changed Specification Items in R24-11](#page-98-8) . . . . . . . . . . . . 99 [D.12.6 Deleted Specification Items in R24-11](#page-99-0) . . . . . . . . . . . . . 100

7 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**References**

<span id="page-7-0"></span>[1] Generic Structure Template

<span id="page-7-1"></span>[2] Standardization Template

<span id="page-7-2"></span>[3] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-7-3"></span>[4] Software Process Engineering Meta-Model Specification

<span id="page-7-4"></span>[5] AUTOSAR Feature Model Exchange Format Requirements AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

8 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-8-0"></span>**1 Introduction and functional Overview**

Release 4 of AUTOSAR has added support for Variant Handling, which contributes two

First, variation points have been introduced to AUTOSAR models. An AUTOSAR model with variation points describes a set of AUTOSAR models which have a common structure but differ at certain locations. A variant-free AUTOSAR model is created from such a model by binding the variation points, that is, by keeping some variations and discard-

Second, AUTOSAR defines means to express what constitutes a specific variant, for example which variation points are selected in an "economy" variant and which variation points are selected in a "luxury" variant. This is necessary because an AUTOSAR model with variation points may describe a very large number of variants, but few of

Variant Handling in AUTOSAR is described in chapter on variant handling of *the*

To summarize the previous section, AUTOSAR Variation points are intended to exchange information about where variation occurs in an AUTOSAR model, and to state what the relevant variants are. There are however two aspects that are not yet covered

• Variation points are expressed on a rather low level. For example, the variants 'economy' and 'luxury' typically consist of a large number of variation points, but the fact that these variation points act conjointly is not explicitly visible in the

• There are dependencies between variation points. For example, 'economy' and 'luxury' variants are mutually exclusive, but this relationship is again not explicitly visible in the model. For variation points that are not PostBuild, this could be implemented by appropriately extending the formula language used for the conditions, although this would be difficult to maintain and would also intertwine two independent concepts, variation points and feature modeling. However, such an extension would not work for PostBuild because such variation points only use

The *Feature Model Exchange Format* which we are presenting in this document covers

9 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

new aspects to the AUTOSAR metamodel as it was defined in release 3.

<span id="page-8-1"></span>**1.1 Variant Handling in AUTOSAR**

ing others.

them are actually used.

by this concept:

model.

simple conditions.

these additional aspects.

*Generic Structure Template* [\[1\]](#page-7-0).

<span id="page-8-2"></span>**1.2 The case for Feature Models**

<span id="page-9-0"></span>**1.3 Sample Feature Model**

 -

<span id="page-9-1"></span>**1.4 Overview**

--

An example for a feature model is shown in Figure [1.1.](#page-9-2)

 

!-

!-

!-

!-

 

"-

"-

"-

"-

 #

 #

 

  \$%

  &'

  ()

  - .

<span id="page-9-2"></span>  ++ %,% \*

**Figure 1.1: A sample Feature Model**

1. Features reside in the "problem domain". They are even independent from the implementation respectively the product architecture. They are much more abstract than variation points which reside in the "solution domain". Features express common and variable characteristics of the finished product instead of annotating individual locations in a model. A feature model provides a high-level view of

2. A feature model describes the dependencies between individual features. Examples for dependencies include hierarchical structuring of features, features that

3. An individual product can be described by selecting a set of features. Of course, such a selection has to obey the dependencies stated in the feature model. A

10 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

model alternatives, and features that require or prohibit other features.

  '\*

 

 

an AUTOSAR model with variations.

 

 

AUTOSAR FO R24-11

/01234056 789:;<= ><?;<= @A<BCA::=C

/01234056 D;=9=: ><?;<=

EFGHI3JK56 LM<CAAN

EFGHI3JK56 OAMC DAAC9

@A<BCA::=C

mapping from features to variation points[1](#page-10-1) specifies which variation points are

4. The *Feature Model Exchange Format* establishes an efficient way to exchange

5. Feature models will be optional in AUTOSAR. This means that feature models are an extension; it is still possible to develop and use AUTOSAR models that do

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-82-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-82-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

<span id="page-10-1"></span><sup>1</sup>More precisely, features will be mapped to values of system constants, which in turn control variation

11 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

feature models between different feature modeling tools.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

affected by the selection.

not contain feature models.

<span id="page-10-0"></span>**1.5 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

tool.

points.

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-76-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

12 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the following meaning:

field.

([\[2\]](#page-7-1)).

ventions of the standard.

Traceability ([\[2\]](#page-7-1)).

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

<span id="page-12-0"></span>**[TPS\_FMDT\_00064] Usage of** *Life Cycle Upstream requirements:* [RS\\_FMDT\\_00012](#page-75-0)

Life Cycles in the FeatureModelExchangeFormat are described by making use of the

13 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Life Cycle Support as described in the *Generic Structure Template* [\[1\]](#page-7-0).c

d

Product Model

Product Line Model

describes

describes

 

  
-

Variant Selectors

select features bind variabilities

Provides

Implements

!" #"\$%& ' ()%& #"\$%&

<span id="page-13-1"></span>**Figure 2.1: Overview of Feature Model Terminology**

Figure [2.1](#page-13-1) presents an overview of the terminology used for feature modeling. We define seven terms that are specific to the *Feature Model Exchange Format*, namely *Feature*, *Feature Selection*, *Feature Model*, *Product Model*, *Product Line Model*, *Prod-*

A *Feature* describes an essential characteristic of a product. *Features* usually differentiate one product from similar products – in our context, features differentiate

A *Feature Selection* is a set of *Features* that describes a specific product.

14 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

relations that are defined in the *Feature Model* shall be obeyed.c

A *Feature Selection* is always paired with a *Feature Model*. All dependencies and

<span id="page-13-0"></span>**2 Terminology**

Feature Selection

Feature Model

Feature

0..\*


 -

<span id="page-13-2"></span>• **[TPS\_FMDT\_00002] Definition of** *Feature Upstream requirements:* [RS\\_FMDT\\_00002](#page-74-3)

the individual products in a product line.c

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

<span id="page-13-3"></span>• **[TPS\_FMDT\_00003] Definition of** *Feature Selection*

-- 

*uct* and *Product Line*:

d

d

AUTOSAR FO R24-11

Product

consists of

Product Line

<span id="page-14-0"></span>• **[TPS\_FMDT\_00004] Definition of** *Feature Model*

A *Feature Model* describes the available features of a product line and their interrelations / interdependencies. In other words, a *Feature Model* describes a

For example, a car may have either a gasoline or a diesel engine, so the features *Gasoline* and *Diesel* are alternatives. A seven-seat configuration of a car might require air conditioning, so the feature *Seven Seats* requires the feature *Air*

A *Product Model* describes a product. A *Product Model* does not contain variation points anymore (except for *PostBuild* variation points). It is derived from the

In AUTOSAR, a *Product Model* is a collection of M1 artifacts that describes a

Except for *PostBuild* variation points, The *Product Model* conforms to the Pure Metamodel as defined in the chapter on variant handling in the *Generic Structure*

A *Product Line Model* is similar to a *Product Model*, but contains variation points of all binding times. A *Product Model* is created out of a *Product Line Model* by keeping certain variations, and discarding others (i.e., binding). The only variation points that are still allowed in a *Product Model* are *PostBuild* variation points.

In the context of feature modeling, this selection process is steered by a *Feature Selection* (more precisely, the variant selection Process (binding) is controlled by variant selectors ([SwSystemconst](#page-85-0)) who's values in turn may be derived from

In AUTOSAR, A *Product Line Model* is a collection of M1 artifacts which describe a set of *Product Models* with common characteristics. A *Product Line Model* is an instance of an extended metamodel as defined in the chapter on variant handling

15 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

A *Feature Model* is usually paired with a Product Line Model.c

*Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

*Product Line Model* in the problem domain.

<span id="page-14-1"></span>• **[TPS\_FMDT\_00005] Definition of** *Product Model*

*Product Line Model* by "binding" the variation points.

<span id="page-14-2"></span>• **[TPS\_FMDT\_00006] Definition of** *Product Line Model*

*Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

in the *Generic Structure Template* [\[1\]](#page-7-0).c

*Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

d

d

d

*Conditioning*.

particular *Product*.

Feature selection).

*Template* [\[1\]](#page-7-0).c

<span id="page-15-2"></span>• **[TPS\_FMDT\_00007] Definition of** *Product Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

a software that runs on one or more ECUs.

described by a *Product Model* on M1 Level.c

<span id="page-15-3"></span>• **[TPS\_FMDT\_00008] Definition of** *Product Line*

*Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

turn is described by a *Feature Model*.c

helpful for anybody familiar with the field.

<span id="page-15-0"></span>**2.1 Terminology from graph theory**

G, and E are called the *edges* of G.

A *Product is* an artifact that is the outcome of some type of process, for example

In AUTOSAR, a *Product* is a collection of M0 artifacts. In our terminology, it is

A *Product Line* is a collection of *Product*s that are related. A *Product Line* usually consists of a set of *Product*s that have a certain amount of common aspects and a number of aspects that differentiate the individual *Products* from each other.

In our terminology, a *Product Line* is described by a *Product Line Model*, which in

In this section, we define several terms that already have a meaning in AUTOSAR or elsewhere. This is especially true for the terms *Feature* and *Product*. A more concise definition might be *AUTOSAR Featuremodel Feature* or *AUTOSAR Featuremodel*

However, it is easy to see that readability of this document would be significantly impacted by such a choice of words. Terms such as Feature have been established in the literature on feature modeling for some time, so using a different term would not be

Hence, we have decided to go with the established terms despite the overlap with existing AUTOSAR terminology. Since these terms are only used in the context of

In this document, we do occasionally use concepts from graph theory to provide formal

• A directed[1](#page-15-1) *graph* is a tuple (V, E) where E ⊆ V × V . V are called the *nodes* of

<span id="page-15-1"></span>In this document, we need only directed graphs, so we are using the term *graph* synonymous with

16 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

feature modeling, it should always be clear which definition is intended.

descriptions for constraints. The following sections defines these terms.

d

d

*Product*.

1

*directed graph*.

A note on the terminology

, vi+1) ∈ E. p *starts* at v<sup>1</sup> and *ends* at vn.

, v) ∈ E. In other words, any node that is not the

• A *path* p in a graph G = (V, E) is a sequence p = v1, v2, . . . , v<sup>n</sup> of nodes with

, v) ∈ E). In other words, an isolated node is one that has no edges.

1. ∀v ∈ V : ∃ path p = {r, v2, . . . , v}. In other words, for every node v ∈ V , there

2. ¬∃v ∈ V : (v, r) ∈ E. In other words, the root node has no incoming edge.

• A *tree* is a graph G = (V, E) with *root* r ∈ V that has the following properties:

17 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

• A *circle* in a graph G = (V, E) is a path v1, v2, . . . , v<sup>n</sup> where v<sup>1</sup> = vn.

• An *isolated node* in a graph G = (V, E) is a node v ∈ V where ¬∃v

• A *self loop* in a graph G = (V, E) is an edge (v, v) ∈ E.

exists a path that starts at r and ends at v.

<sup>0</sup> ∈ V : (v

root node has exactly one incoming edge.

4. G has no circles and no self loops.

0

Note: Items 4 and 5 are a consequence of items 1, 2 and 3.

v<sup>i</sup> ∈ V and ∀i ∈ {1, . . . n − 1} : (v<sup>i</sup>

3. ∀v ∈ V, v 6= r : ∃˙ v

5. size(V ) = size(E) + 1.

E ∨ (v 0 AUTOSAR FO R24-11

0

: ((v, v<sup>0</sup>

) ∈

<span id="page-17-0"></span>**3 Overview**

<span id="page-17-1"></span>**3.1 Feature Model**

([FMFeatureRestriction](#page-32-2)).

<span id="page-17-2"></span>**3.2 Feature Selection**

<span id="page-17-3"></span>**3.3 Feature Map**

Publishing Co, 2000

trees.

An AUTOSAR feature model consists of three different structures[1](#page-17-4)

A feature model ([FMFeatureModel](#page-19-2)) consists of a number of features ([FMFeature](#page-23-1)), which are organized hierarchically ([FMFeatureDecomposition](#page-27-1)). That is, each feature may contain a number of subfeatures, which in turn may contain subfeatures of their own and so on. In other words: a feature model consists of one or more feature

As a special case, it is possible to distribute (split) feature models over several

Also, there may be interdependencies between features. For example, features may represent alternatives and are thus mutually exclusive ([FMFeatureDecomposition](#page-27-1)), or a feature may require one or more other features, contradict other features ([FMFea](#page-35-0)[tureRelation](#page-35-0)), or features may include an expression that restricts their applicability

A feature selection is a set of features that describe an actual product. For example, a specific car model is described by its set of features. This is implemented by a [FMFeatureSelectionSet](#page-46-2), which contains a number of [FMFeatureSelection](#page-42-1)s, each of which defines the state of a [FMFeature](#page-23-1) within this particular feature selection.

A feature selection is said to be valid if all the restrictions and relations defined for its

Feature selections are handled separately from feature models because there usually are many different feature selections for a single feature model. For example, different

In AUTOSAR Variant Handling, variation points are controlled by system constants. An expression that is based on system constants is used to determine whether a particular

<span id="page-17-4"></span><sup>1</sup>Many concepts described in this document are adapted from *Generative Programming: Methods, Tools, and Applications*, Krzysztof Czarnecki and Ulrich W. Eisenecker, ACM Press/Addison-Wesley

18 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features as well as the hierarchical structure of the feature model are obeyed.

cars are represented by different feature selections.

AUTOSAR files. It is also possible to partition a large feature tree into subtrees.

itself, the *feature selection*, and finally the *feature map*.

AUTOSAR FO R24-11

: the *feature model*

variation point is 'on' or 'off'. One consequence is that the same system constant may

Hence, features cannot be mapped directly to variation points, but need to choose values for the system constants which are used in the variation points' expressions.

This is done by feature maps ([FMFeatureMap](#page-56-2)). In a nutshell, each element of a feature map ([FMFeatureMapElement](#page-56-3)) contains a set of conditions ([FMFeatureMap-](#page-58-1)[Condition](#page-58-1)) that are based on features and feature attributes and a set of assertions ([FMFeatureMapAssertion](#page-59-1)) that are based on features and system constants. If any of the conditions and all of the assertions evaluate to *true*, then the mapping lists a

19 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

be used to control several variation points.

number of system constants and chooses values for them.

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

«atpSplitable» +feature 0..\*

FMFeatureModel

FMFeatureDecomposition

+feature 0..\*

+decomposition 0..\*

<span id="page-19-3"></span>+ category: CategoryString [0..1] + max: PositiveInteger [0..1] + min: PositiveInteger [0..1]

<span id="page-19-0"></span>**4 Feature Model**

Identifiable

+attributeDef 0..\*

+relation 0..\*

> +feature 0..\*

**Figure 4.1: Class [FMFeatureModel](#page-19-2)**

*Note* A Feature model describes the features of a product line and their dependencies. Feature models are an

5

20 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

+restriction 0..\*

Identifiable

Identifiable

FMAttributeDef + defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

<span id="page-19-1"></span>**4.1 Class [FMFeatureModel](#page-19-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Element*, *[Referrable](#page-84-0)*

<span id="page-19-2"></span>optional part of an AUTOSAR model.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=FMFeatureModels

*Class* **FMFeatureModel**

*Aggregated by* ARPackage.element

FMFeatureRelation

FMFeatureRestriction

+restriction 0..1

+restriction 0..1

FMFormulaByFeaturesAndAttributes FMConditionByFeaturesAndAttributes

AUTOSAR FO R24-11

ARElement

+root 0..1

ARElement

FMFeature may be contained twice in this list. Also, each FMFeature may be contained on only one feature model.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=feature

attribute root points to the root of this tree.

4

<span id="page-20-1"></span>feature [FMFeature](#page-23-1) \* ref "feature" holds the list of features of the feature model. No

**Table 4.1: FMFeatureModel**

dA [FMFeatureModel](#page-19-2) describes the available features of a product line, as defined in

A feature model is implemented by the class [FMFeatureModel](#page-19-2). As [FMFeature-](#page-19-2)[Model](#page-19-2) is an [ARElement](#page-76-2), an AUTOSAR model may contain any number of feature

dAn AUTOSAR model that does not contain a feature model is still a valid AUTOSAR

dA [FMFeatureModel](#page-19-2) may have zero references to [FMFeature](#page-23-1) elements in the role

If an AUTOSAR model contains more than one feature model, then these feature models may interact with each other in two ways. First, feature models may use other feature models as sub-models, as defined in Section [4.4.4.](#page-31-0) Second, restrictions [\(4.5\)](#page-32-1) and relations [\(4.6\)](#page-34-1) between features may refer to features that are defined in other

Each [FMFeatureModel](#page-19-2) contains a number of [FMFeature](#page-23-1) elements in the role [fea-](#page-20-1)

21 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[ture](#page-20-1). These elements represent the *features* of the feature model.

<span id="page-20-2"></span>root [FMFeature](#page-23-1) 0..1 ref The features of a feature model define a tree. The

<span id="page-20-3"></span>**[TPS\_FMDT\_00043] Purpose of [FMFeatureModel](#page-19-2)**

<span id="page-20-5"></span>**[TPS\_FMDT\_00013] Feature Models are optional**

<span id="page-20-4"></span>**[TPS\_FMDT\_00001] Feature Models may be empty**

Especially, feature models may be empty, i.e., contain no features.

*Upstream requirements:* [RS\\_FMDT\\_00001](#page-74-5)

*Upstream requirements:* [RS\\_FMDT\\_00014](#page-75-1)

*Upstream requirements:* [RS\\_FMDT\\_00014](#page-75-1)

*Class* **FMFeatureModel**

[\[TPS\\_FMDT\\_00004\]](#page-14-0).c

models, including *zero*.

model.c

[feature](#page-20-1).c

feature models.

<span id="page-20-0"></span>**4.1.1 Reference [feature](#page-20-1)**

<sup>0</sup> be [FMFeatureModel](#page-19-2)s where F references f in

<sup>0</sup> also references f in the role [feature](#page-20-1). Then F = F

<span id="page-21-1"></span>**[TPS\_FMDT\_00035] Definition of** *Features* **of a [FMFeatureModel](#page-19-2)**

A [FMFeature](#page-23-1) can only be part of a single [FMFeatureModel](#page-19-2):

Obviously, a [FMFeatureModel](#page-19-2) shall not contain the same feature twice.

0 .c

<span id="page-21-4"></span>**[constr\_5019] [FMFeatureModel](#page-19-2) shall not contain the same [FMFeature](#page-23-1) twice**

dLet F be a [FMFeatureModel](#page-19-2), and let f, f<sup>0</sup> be [FMFeature](#page-23-1)s that are referenced from

On the other hand, there are no "isolated" features; every [FMFeature](#page-23-1) is part of a

dFor every [FMFeature](#page-23-1) f, there shall be a [FMFeatureModel](#page-19-2) that refers to f in the

Constraint [\[constr\\_5020\]](#page-21-0) makes sure that there are no "standalone" features, which would be technically possible because [FMFeature](#page-23-1) is an [ARElement](#page-76-2), but is not useful

Finally, feature models can be distributed over several physical ARXML files if neces-

dThe relation [feature](#page-20-1) has the stereotype atpSplitable. That is, a [FMFea-](#page-19-2)

22 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-21-0"></span>**[constr\_5020] Every [FMFeature](#page-23-1) shall be contained in a [FMFeatureModel](#page-19-2)**

dLet F be a [FMFeatureModel](#page-19-2) and let {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-1)s that are referenced from F in the role [feature](#page-20-1). Then {f1, f2, . . . , fn} are the *features of*

<span id="page-21-3"></span>**[constr\_5007] [FMFeature](#page-23-1) shall only be referenced from one [FMFeatureModel](#page-19-2) in**

*Upstream requirements:* [RS\\_FMDT\\_00002](#page-74-3)

F.c

**the role [feature](#page-20-1)**

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

<span id="page-21-2"></span>**[TPS\_FMDT\_00047] Feature models are splitable**

[tureModel](#page-19-2) may be distributed over several ARXML files.c

*Upstream requirements:* [RS\\_FMDT\\_00011](#page-75-2)

[FMFeatureModel](#page-19-2).

role [feature](#page-20-1).c

in this context.

sary.

F in the role [feature](#page-20-1). Then f 6= f

the role [feature](#page-20-1), and F

dLet f be a [FMFeature](#page-23-1), and F,F

AUTOSAR FO R24-11

0 .c

As the features of a feature model are organized in a tree structure (see Section [4.4\)](#page-27-0), there is exactly one feature that sits at the top of the tree. The feature model has an

[root](#page-20-2) is not strictly necessary because it would be possible to infer the root feature from the hierarchical structure of a feature model (see Section [4.4\)](#page-27-0). However, [root](#page-20-2) is included for convenience and to assist tools in checking the integrity of the model.

dLet F be a [FMFeatureModel](#page-19-2) that refers to a [FMFeature](#page-23-1) f in the role [root](#page-20-2). Then

We need to define two constraints for the root feature. First, if the feature model is not

<span id="page-22-3"></span>**[constr\_5009] Root feature shall be present if and only if the feature model is not**

dIf a [FMFeatureModel](#page-19-2) refers to one or more [FMFeature](#page-23-1) elements in the role [fea](#page-20-1)[ture](#page-20-1), then exactly one of them shall be referenced by [FMFeatureModel](#page-19-2) in the role

On the contrary, if [FMFeatureModel](#page-19-2) does not refer to any [FMFeature](#page-23-1)s in the role

Second, the root feature of a feature model shall be one of its own features:

Then the following condition shall hold: r ∈ {f1, f2, . . . , fn}.c

<span id="page-22-2"></span>**[constr\_5008] If present, the root feature shall be part of the feature model**

dLet r be the [FMFeature](#page-23-1) referenced from [FMFeatureModel](#page-19-2) in the role [root](#page-20-2), and {f1, f2, . . . , fn} the set of features referenced from the same [FMFeatureModel](#page-19-2) in the

We will come back to the root feature later with constraint [\[constr\\_5022\]](#page-29-1) where we require that the root feature points to the root of the feature tree, and [\[constr\\_5010\]](#page-31-1) where we allow a feature to use the root feature (but only that) of another feature

23 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-22-1"></span>**[TPS\_FMDT\_00036] Definition of** *Root Feature* **of a [FMFeatureModel](#page-19-2)**

empty – that is, it has features – then one feature shall be the root feature:

<span id="page-22-0"></span>**4.1.2 Reference [root](#page-20-2)**

f is called the *root feature* of F.c

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

role [feature](#page-20-1).

model as a subfeature.

[feature](#page-20-1), then [root](#page-20-2) shall be empty.c

**empty**

[root](#page-20-2).

extra reference [root](#page-20-2) which points to that feature.

*Upstream requirements:* [RS\\_FMDT\\_00002,](#page-74-3) [RS\\_FMDT\\_00005](#page-75-3)

variation points that are associated with the FMFeature. This attribute is meant as a hint for the development

points that are associated with the FMFeature. This attribute is meant as a hint for the development process.

dependencies on other FMFeatures, or conflicts with other FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if all its relations are fulfilled.

its restrictions evaluates to true.

only be part of a FMFeatureSelectionSet if at least one of

Each [FMFeatureModel](#page-19-2) consists of a number of [FMFeature](#page-23-1)s, which in turn are organized in a hierarchical, tree-like structure. This hierarchy establishes a parent-child relation among features, where every feature that is not the root feature has exactly

*Note* A FMFeature describes an essential characteristic of a product. Each FMFeature is contained in exactly

\* aggr Lists the sub-features of a feature.

BindingTimeEnum 0..1 attr Defines an upper bound for the binding time of the

process.

BindingTimeEnum 0..1 attr Defines a lower bound for the binding time of the variation

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

<span id="page-23-4"></span>attributeDef [FMAttributeDef](#page-26-0) \* aggr This defines the attributes of the given feature.

<span id="page-23-7"></span>relation [FMFeatureRelation](#page-35-0) \* aggr Defines relations for FMFeatures, for example

<span id="page-23-6"></span>restriction [FMFeatureRestriction](#page-32-2) \* aggr Defines restrictions for FMFeatures. A FMFeature can

**Table 4.2: FMFeature**

dA [FMFeature](#page-23-1) describes an essential characteristic of a product, as defined

**[FMFeatureDecomposition](#page-27-1)** A *decomposition* defines how features are organized

**[FMFeatureRestriction](#page-32-2)** A *restriction* contains a formula that constrains the inclu-

24 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

hierarchically. It also imposes certain constraints among features: there are

sion of a feature into a valid *feature selection* ([\[TPS\\_FMDT\\_00030\]](#page-52-1)). There may

<span id="page-23-0"></span>**4.2 Class [FMFeature](#page-23-1)**

*Class* **FMFeature**

*Aggregated by* ARPackage.element

decomposition [FMFeature](#page-27-1)

maximum IntendedBinding

minimum IntendedBinding

<span id="page-23-2"></span>Time

<span id="page-23-3"></span>Time

one parent, and any number of children, including zero.

**Tags:** atp.recommendedPackage=FMFeatureModels

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

<span id="page-23-8"></span>**[TPS\_FMDT\_00042] Purpose of [FMFeature](#page-23-1)**

A [FMFeature](#page-23-1) aggregates the following elements:

*mandatory*, *optional*, *alternative* and *multiple*-features.

Feature decomposition is described in Section [4.4.](#page-27-0)

*Upstream requirements:* [RS\\_FMDT\\_00002](#page-74-3)

in [\[TPS\\_FMDT\\_00002\]](#page-13-2).c

<span id="page-23-1"></span>one FMFeatureModel.

*Element*, *[Referrable](#page-84-0)*

<span id="page-23-5"></span>[Decomposition](#page-27-1)

also be more than one restriction. A feature may only be part of a valid feature

points from one feature to one or more other features and defines a relationship between these features. For example, relationships may be used to express that one feature *requires* another feature, or *conflicts* with several other features.

**[FMFeatureRelation](#page-35-0)** A *relation* expresses constraints among features. A relation

**[FMAttributeDef](#page-26-0)** An *attribute* defines a numerical attribute of a feature. Attributes

[FMFeature](#page-23-1) has two attributes, [maximumIntendedBindingTime](#page-23-2) and [minimu](#page-23-3)[mIntendedBindingTime](#page-23-3), which specify the intended binding time for the variation

dThe attribute [shortName](#page-84-1) may be used to identify a feature. Furthermore, the attribute

dThe attributes [introduction](#page-81-2) and [desc](#page-81-3) may be used to provide a human readable

• [introduction](#page-81-2) [TPS\_GST\_00103] contains introductory documentation about

• [desc](#page-81-3) [TPS\_GST\_00100] contains a brief description about *what the feature is*.

The attributes [shortName](#page-84-1), [longName](#page-81-1), [introduction](#page-81-2) and [desc](#page-81-3) are not visible in Figure [4.1,](#page-19-3) but stem from the fact that [FMFeature](#page-23-1) is based on [ARElement](#page-76-2), which in

25 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

As outlined in [\[1\]](#page-7-0), [introduction](#page-81-2) and [desc](#page-81-3) are intended to be used as follows:

[longName](#page-81-1) may be used to provide a human readable name for a [FMFeature](#page-23-1).c

actual value may be further refined in a feature selection (Section [5\)](#page-40-0).

are used by restrictions (see Section [4.5\)](#page-32-1) and feature maps (see Section [6](#page-53-0) [6.4\)](#page-56-1). Features themselves define only the attribute and an optional default value; the

selection if at least one its restrictions evaluates to *true*.

Feature restrictions are described in Section [4.5.](#page-32-1)

Feature relations are described in Section [4.6.](#page-34-1)

Feature attributes are described in Section [4.3.](#page-25-1)

<span id="page-24-0"></span>**4.2.1 Name and Documentation of a Feature**

<span id="page-24-2"></span>**[TPS\_FMDT\_00040] Description for a [FMFeature](#page-23-1)**

turn is based on [Identifiable](#page-80-0) and [Referrable](#page-84-0).

<span id="page-24-1"></span>**[TPS\_FMDT\_00039] Name of a [FMFeature](#page-23-1)**

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

*how the feature may be used*.

description for a [FMFeature](#page-23-1).c

points that are associated with this feature (see Section [4.2.2\)](#page-25-0).

The class [FMFeature](#page-23-1) contains two optional attributes [minimumIntendedBind](#page-23-3)[ingTime](#page-23-3) and [maximumIntendedBindingTime](#page-23-2), which define lower and upper bounds for the intended binding time (binding times are explained in the AUTOSAR

<span id="page-25-2"></span>**[TPS\_FMDT\_00054] Semantics of attributes [minimumIntendedBindingTime](#page-23-3)**

dLet f be a [FMFeature](#page-23-1) and V be the set of affected variation points of f as defined in [\[TPS\\_FMDT\\_00038\]](#page-62-0). Then the following conditions are implied for every variation

1. If the attribute [minimumIntendedBindingTime](#page-23-3) exists and has value min, then

2. If the attribute [maximumIntendedBindingTime](#page-23-2) exists and has value max, then

[\[TPS\\_FMDT\\_00054\]](#page-25-2) refers to the variation points that are associated with a [FMFea](#page-23-1)[ture](#page-23-1). This information is not available through a [FMFeatureModel](#page-19-2), but is defined in a [FMFeatureMap](#page-56-2) (see Section [6\)](#page-53-0). Hence, the attributes [minimumIntendedBind](#page-23-3)[ingTime](#page-23-3) and [maximumIntendedBindingTime](#page-23-2) can only be interpreted when a [FM-](#page-56-2)

<span id="page-25-3"></span>**[TPS\_FMDT\_00024] Attributes [maximumIntendedBindingTime](#page-23-2) and [minimu-](#page-23-3)**

dThe values of [maximumIntendedBindingTime](#page-23-2) and [minimumIntendedBind](#page-23-3)[ingTime](#page-23-3) are only meant as a hint for the development process to guide the selection

Each [FMFeature](#page-23-1) aggregates zero or more [FMAttributeDef](#page-26-0) elements, each of

26 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Methodology[\[3\]](#page-7-2)) of the variation points that are associated with the [FMFeature](#page-23-1).

<span id="page-25-0"></span>**4.2.2 Intended Binding Time**

**and [maximumIntendedBindingTime](#page-23-2)**

min ≤ bindingtime(v).

bindingtime(v) ≤ max.

[FeatureMap](#page-56-2) is also available.

**[mIntendedBindingTime](#page-23-3) are only a hint** *Upstream requirements:* [RS\\_FMDT\\_00002](#page-74-3)

of correct variability implementation.c

<span id="page-25-1"></span>**4.3 Attributes of a Feature**

which defines an attribute of a feature.

point v ∈ V :

c

*Upstream requirements:* [RS\\_FMDT\\_00002,](#page-74-3) [RS\\_FMDT\\_00015](#page-75-4)

<span id="page-26-0"></span>*Class* **FMAttributeDef**

*Aggregated by* [FMFeature](#page-23-1)[.attributeDef](#page-23-4)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

used as the name of the attribute.

[min](#page-26-2).c

c

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

<span id="page-26-4"></span>**[TPS\_FMDT\_00051] Purpose of [FMAttributeDef](#page-26-0)**

*Upstream requirements:* [RS\\_FMDT\\_00009](#page-75-5)

*Note* This metaclass represents the ability to define attributes for a feature.

<span id="page-26-3"></span><span id="page-26-2"></span><span id="page-26-1"></span>defaultValue Numerical 0..1 attr This represents the default value of the attribute. max Limit 0..1 attr Maximum possible value for the value of this attribute min Limit 0..1 attr Minimum possible value for the value of this attribute **Table 4.3: FMAttributeDef**

<span id="page-26-6"></span>**[constr\_3657] Multiplicity of [FMAttributeDef](#page-26-0).[max](#page-26-1) and [FMAttributeDef](#page-26-0).[min](#page-26-2)**

d[FMAttributeDef](#page-26-0) defines attributes for features. Each [FMAttributeDef](#page-26-0) contains an optional [defaultValue](#page-26-3) and defines limits for its value with the attributes [max](#page-26-1) and

<span id="page-26-5"></span>**[constr\_5026] Semantics of attributes [max](#page-26-1) and [min](#page-26-2) in class [FMAttributeDef](#page-26-0)**

dThe following conditions shall hold for all instances of the class [FMAttributeDef](#page-26-0):

• [min](#page-26-2) < [defaultValue](#page-26-3) ≤ [max](#page-26-1) ([min](#page-26-2) is an open interval, [max](#page-26-1) is a closed interval)

• [min](#page-26-2) ≤ [defaultValue](#page-26-3) < [max](#page-26-1) ([min](#page-26-2) is a closed interval, [max](#page-26-1) is an open interval)

Since [FMAttributeDef](#page-26-0)s are [Identifiable](#page-80-0)s, they have a [shortName](#page-84-1) that can be

27 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

• [min](#page-26-2) ≤ [defaultValue](#page-26-3) ≤ [max](#page-26-1) ([min](#page-26-2) and [max](#page-26-1) are both closed intervals)

• [min](#page-26-2) < [defaultValue](#page-26-3) < [max](#page-26-1) ([min](#page-26-2) and [max](#page-26-1) are both open intervals)

An example on how to use attributes is presented in Section [5.2.3.1.](#page-45-0)

dFor each [FMAttributeDef](#page-26-0) the attributes [max](#page-26-1) and [min](#page-26-2) shall exist.c

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

type of dependency that is defined by the FMFeature Decomposition. There are four different categories: MANDATORYFEATURE, OPTIONALFEATURE, ALTERNATIVEFEATURE, and MULTIPLEFEATURE.

defines the maximum number of features allowed.

defines the minimum number of features allowed.

by the FMFeatureDecomposition.

<span id="page-27-0"></span>**4.4 Class [FMFeatureDecomposition](#page-27-1)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

by the attribute category.

by referring to its [root](#page-20-2) feature.

*Base ARObject*

*Class* **FMFeatureDecomposition**

*Aggregated by* [FMFeature](#page-23-1)[.decomposition](#page-23-5)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Upstream requirements:* [RS\\_FMDT\\_00005](#page-75-3)

chical organization of [FMFeature](#page-23-1)s.c

shall exist.c

Each [FMFeature](#page-23-1) aggregates one or more [FMFeatureDecomposition](#page-27-1) elements. A [FMFeatureDecomposition](#page-27-1) contains references to other features, and thus establishes a hierarchical organization of features. This hierarchy imposes certain restrictions on [FMFeature](#page-23-1)s, for example declares some features as optional or mutually exclusive. It may also connect one [FMFeatureModel](#page-19-2) to another [FMFeatureModel](#page-19-2)

*Note* A FMFeatureDecomposition describes dependencies between a list of features and their parent feature

<span id="page-27-2"></span>category CategoryString 0..1 attr The category of a FMFeatureDecomposition defines the

<span id="page-27-3"></span>feature [FMFeature](#page-23-1) \* ref The features that are affected by the dependency defined

<span id="page-27-5"></span>max [PositiveInteger](#page-82-1) 0..1 attr For a dependency of category MULTIPLEFEATURE, this

<span id="page-27-4"></span>min [PositiveInteger](#page-82-1) 0..1 attr For a dependency of category MULTIPLEFEATURE, this

**Table 4.4: FMFeatureDecomposition**

dFor each [FMFeatureDecomposition](#page-27-1) at least one reference in the role [feature](#page-27-3)

dEach [FMFeature](#page-23-1) aggregates zero or more [FMFeatureDecomposition](#page-27-1) elements in the role [decomposition](#page-23-5). [FMFeatureDecomposition](#page-27-1) thus establishes a hierar-

A [FMFeature](#page-23-1) that has no [FMFeatureDecomposition](#page-27-1) is a *leaf* in the feature tree.

28 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-27-7"></span>**[constr\_3658] Multiplicity of [FMFeatureDecomposition](#page-27-1).[category](#page-27-2)**

<span id="page-27-8"></span>**[constr\_3659] Multiplicity of [FMFeatureDecomposition](#page-27-1).[feature](#page-27-3)**

<span id="page-27-6"></span>**[TPS\_FMDT\_00041] Purpose of [FMFeatureDecomposition](#page-27-1)**

dFor each [FMFeatureDecomposition](#page-27-1) the attribute [category](#page-27-2) shall exist.c

<span id="page-27-1"></span>(i.e., the FMFeature that aggregates the FMFeatureDecomposition). The kind of dependency is defined

<span id="page-28-0"></span>**4.4.1 Constraints and Terminology for [FMFeatureDecomposition](#page-27-1)**

dLet f be a [FMFeature](#page-23-1) which aggregates a [FMFeatureDecomposition](#page-27-1) that refer-

Each feature has at most one *parent* feature, but can have any number of child features, including zero. This is established by the fact that a feature model is organized

<span id="page-28-2"></span>**[constr\_5005] [FMFeature](#page-23-1) shall not be referenced from more than one [FMFea-](#page-27-1)**

dLet f be a [FMFeature](#page-23-1) that is referenced from a [FMFeatureDecomposition](#page-27-1) in the role [feature](#page-27-3). Then no other [FMFeatureDecomposition](#page-27-1) shall reference f in the

Constraint [\[constr\\_5005\]](#page-28-2) makes sure that every [FMFeature](#page-23-1) has at most one parent feature (the number of child features is not limited for obvious reasons). This paves the way for the following definition of the underlying graph of a [FMFeatureModel](#page-19-2), which

dLet F be a [FMFeatureModel](#page-19-2) and {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-1)s that are

V = {f1, f2, . . . , fn}

dLet F be a [FMFeatureModel](#page-19-2) and G be the underlying graph of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-28-3). Then G shall be a tree. Hence, we also refer to G as the

29 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

is the parent feature of fj}

<span id="page-28-3"></span>**[TPS\_FMDT\_00034] Definition of** *Underlying Graph* **of a [FMFeatureModel](#page-19-2)**

in the role [feature](#page-27-3). Then f is the *parent feature* of f

<span id="page-28-4"></span>**[TPS\_FMDT\_00014] Definition of** *Parent Feature***,** *Child Feature*

as a tree, as determined by constraint [\[constr\\_5021\]](#page-28-1) below.

*Upstream requirements:* [RS\\_FMDT\\_00005](#page-75-3)

0

ences a [FMFeature](#page-23-1) f

is a *child feature* of f.c

**[tureDecomposition](#page-27-1)**

role [feature](#page-27-3).c

and

c

*Imposition time:* [IT\\_FeatMod](#page-74-6)

is in fact an underlying tree.

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*underlying tree* of F.c

*Upstream requirements:* [RS\\_FMDT\\_00005](#page-75-3)

referenced from F in the role [feature](#page-20-1).

Then the *underlying graph* of F is a graph G = (V, E) where

, f<sup>j</sup> ) | f<sup>i</sup>

<span id="page-28-1"></span>**[constr\_5021] The underlying graph of a feature model shall be a tree.**

E = {(f<sup>i</sup>

AUTOSAR FO R24-11

0 , and f 0

<span id="page-29-1"></span>**[constr\_5022] The root feature of a [FMFeatureModel](#page-19-2) refers to the root of the**

dLet F be a [FMFeatureModel](#page-19-2) and G be the underlying tree of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-28-3). Furthermore, let r be the [FMFeature](#page-23-1) referred to by the

The attribute [category](#page-27-2) of a [FMFeatureDecomposition](#page-27-1) defines the semantics for the [FMFeature](#page-23-1)s referenced in the role [feature](#page-27-3). We define four categories for [FM-](#page-27-1)[FeatureDecomposition](#page-27-1), namely MANDATORYFEATURE, OPTIONALFEATURE, AL-

dAll [FMFeature](#page-23-1)s referenced in the role [feature](#page-27-3) from a [FMFeatureDecom](#page-27-1)[position](#page-27-1) that has the [category](#page-27-2) MANDATORYFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-1) is included in the feature

d[FMFeature](#page-23-1)s referenced in the role [feature](#page-27-3) from a [FMFeatureDecomposi](#page-27-1)[tion](#page-27-1) that has the [category](#page-27-2) OPTIONALFEATURE *may* be present in a feature selection if and only if its parent [FMFeature](#page-23-1) is included in the feature selection.c

dExactly one of the [FMFeature](#page-23-1)s referenced in the role [feature](#page-27-3) from a [FMFea](#page-27-1)[tureDecomposition](#page-27-1) that has the [category](#page-27-2) ALTERNATIVEFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-1) is included in

30 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Then the node in G which corresponds to r is the root of the tree G.c

**underlying tree.**

selection.c

*Imposition time:* [IT\\_FeatMod](#page-74-6)

[root](#page-20-2) feature of the [FMFeatureModel](#page-19-2).

<span id="page-29-0"></span>**4.4.2 Categories of Feature Decompositions**

TERNATIVEFEATURE and MULTIPLEFEATURE:

<span id="page-29-2"></span>• **[TPS\_FMDT\_00015] MANDATORYFEATURE** *Upstream requirements:* [RS\\_FMDT\\_00006](#page-75-6)

<span id="page-29-3"></span>• **[TPS\_FMDT\_00016] OPTIONALFEATURE** *Upstream requirements:* [RS\\_FMDT\\_00006](#page-75-6)

<span id="page-29-4"></span>• **[TPS\_FMDT\_00017] ALTERNATIVEFEATURE** *Upstream requirements:* [RS\\_FMDT\\_00006](#page-75-6)

the feature selection.c

dOne or more of the [FMFeature](#page-23-1)s referenced in the role [feature](#page-27-3) from a [FM-](#page-27-1)[FeatureDecomposition](#page-27-1) that has the [category](#page-27-2) MULTIPLEFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-1) is included in the feature selection. This is further constrained by the attributes [min](#page-27-4) and [max](#page-27-5)

dLet S be a set of [FMFeature](#page-23-1)s and let f, f1, f2, . . . , f<sup>n</sup> be [FMFeature](#page-23-1)s where f is the parent feature for f1, f2, . . . , fn. Furthermore, let d be the [FMFeatureDecomposi](#page-27-1)[tion](#page-27-1) that is aggregated by f in the role [decomposition](#page-23-5) where {f1, f2, . . . , fn} are all

Based on the [category](#page-27-2) of the [FMFeatureDecomposition](#page-27-1) d, the following condi-

Note that [\[TPS\\_FMDT\\_00046\]](#page-30-1) does not *require* that the conditions are fulfilled. Only if S is a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-52-1)), then all conditions have to be fulfilled. This is necessary because a feature selection may be incomplete, for example if features are selected in a step-by-step process where only the "final" feature

If the optional attributes [min](#page-27-4) and [max](#page-27-5) are present, they restrict how many *multiple*

31 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-30-2"></span>• **[TPS\_FMDT\_00018] MULTIPLEFEATURE** *Upstream requirements:* [RS\\_FMDT\\_00006](#page-75-6)

(see [\[TPS\\_FMDT\\_00012\]](#page-31-2) and [\[constr\\_5013\]](#page-31-3)).c

These definitions are formalized in [\[TPS\\_FMDT\\_00046\]](#page-30-1).

*Upstream requirements:* [RS\\_FMDT\\_00006](#page-75-6)

referenced from d in the role [feature](#page-27-3).

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = n

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = 1

f ∈ S ⇔ 0 ≤| {f1, f2, . . . , fn} ∩ S | ≤ n

f ∈ S ⇔ min ≤ | {f1, f2, . . . , fn} ∩ S | ≤ max

tions are defined:

**MANDATORYFEATURE**

**OPTIONALFEATURE**

**MULTIPLEFEATURE**

c

**ALTERNATIVEFEATURE**

selection fulfills all constraints.

<span id="page-30-0"></span>**4.4.3 Attributes [min](#page-27-4) and [max](#page-27-5)**

features may be selected.

<span id="page-30-1"></span>**[TPS\_FMDT\_00046] Semantics of [FMFeatureDecomposition](#page-27-1)**

<span id="page-31-2"></span>**[TPS\_FMDT\_00012] Default values for attributes [min](#page-27-4) and [max](#page-27-5) of [FMFeatureDe-](#page-27-1)**

dIf [min](#page-27-4) and [max](#page-27-5) are missing, then the values 1 (for [min](#page-27-4)) and ∞ (for [max](#page-27-5)) are assumed

In other words, if [min](#page-27-4) and [max](#page-27-5) are not specified, then a valid feature selection shall contain at least one of the features, but there is no upper bound. Technically, ∞ in [\[TPS\\_FMDT\\_00012\]](#page-31-2) translates to the maximum number that can be represented by

<span id="page-31-3"></span>**[constr\_5013] Attributes [min](#page-27-4) and [max](#page-27-5) of [FMFeatureDecomposition](#page-27-1) reserved**

dThe optional attributes [min](#page-27-4) and [max](#page-27-5) of [FMFeatureDecomposition](#page-27-1) are only allowed to be present if the [category](#page-27-2) of the [FMFeatureDecomposition](#page-27-1) is MULTIPLEFEA-

There is a special case where [FMFeatureDecomposition](#page-27-1) may reference a feature in another [FMFeatureModel](#page-19-2). This is useful for hierarchical decomposition of [FM-](#page-19-2)[FeatureModel](#page-19-2)s. However, this is only allowed if the referenced feature is the [root](#page-20-2)

<span id="page-31-1"></span>**[constr\_5010] [FMFeatureDecomposition](#page-27-1) may refer to a root feature of another**

dLet f<sup>A</sup> be a [FMFeature](#page-23-1) that is referenced by [FMFeatureModel](#page-19-2) A in the role [fea](#page-20-1)[ture](#page-20-1), but is also referenced from a [FMFeatureDecomposition](#page-27-1) that is aggregated

Furthermore, let B be the [FMFeatureModel](#page-19-2) that references f<sup>B</sup> in the role [feature](#page-20-1)

2. There is no other [FMFeatureDecomposition](#page-27-1) (neither in B nor in any other

32 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**[composition](#page-27-1)**

in [\[TPS\\_FMDT\\_00046\]](#page-30-1).c

[PositiveInteger](#page-82-1).

TURE.c

feature.

c

*Upstream requirements:* [RS\\_FMDT\\_00007](#page-75-7)

**for [category](#page-27-2) MULTIPLEFEATURE**

<span id="page-31-0"></span>**4.4.4 Hierarchical decomposition of Feature Models**

by a [FMFeature](#page-23-1) f<sup>B</sup> in the role [decomposition](#page-23-5).

Then *both* the following conditions shall hold:

1. f<sup>A</sup> is referenced from A in the role [root](#page-20-2).

with A 6= B. That is, f<sup>A</sup> and f<sup>B</sup> belong to different feature models.

[FMFeatureModel](#page-19-2)) that references f<sup>B</sup> in the role [feature](#page-27-3).

*Imposition time:* [IT\\_FeatMod](#page-74-6)

**feature model, but only once.** *Imposition time:* [IT\\_FeatMod](#page-74-6)

The second condition in [\[constr\\_5010\]](#page-31-1) is necessary to make sure that the overall structure of the combined feature models is still a tree (see also [\[TPS\\_FMDT\\_00034\]](#page-28-3) and

We could also have defined feature models such that [FMFeatureModel](#page-19-2) aggregates a single [FMFeature](#page-23-1) (the [root](#page-20-2) feature), and [FMFeatureModel](#page-19-2) then recursively aggregates other [FMFeature](#page-23-1)s. With this approach, several of the constraints defined earlier in this section would have been unnecessary because this aggregation naturally forms

However, this approach would not work for the decomposition of feature models as described in Section [4.4.4.](#page-31-0) In this case, a [FMFeatureDecomposition](#page-27-1) refers to the [root](#page-20-2) of a different [FMFeatureModel](#page-19-2). This cannot easily be done by aggregation.

The hierarchy established by [FMFeatureDecomposition](#page-27-1) (see Section [4.4\)](#page-27-0) covers many use cases for constraining the inclusion of a feature into a feature selection.

There are however circumstances where more elaborate constraints are necessary. [FMFeatureDecomposition](#page-27-1) defines constraints for features which share the same *parent* features. For example, it may express that several features are *alternatives* within the context of their parent (typically, a "Car" either contains a "Diesel" or a "Gasoline" engine, but not both), but it cannot express that a [FMFeature](#page-23-1) depends on another

[FMFeature](#page-23-1) accross the tree, or contradicts a combination of two other features.

particular feature is allowed to become part of a [FMFeatureSelection](#page-42-1).

simlicity, there are no priorities among the restrictions.

one of its restrictions evaluate to true. *Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

<span id="page-32-3"></span>I.e., its value is interpreted as a boolean value.

*Class* **FMFeatureRestriction**

1

A [FMFeature](#page-23-1) may aggregate a number of [FMFeatureRestriction](#page-32-2) elements that further limit its inclusion in a feature selection. A [FMFeatureRestriction](#page-32-2) aggregates a boolean[1](#page-32-3) expression in the role [restriction](#page-33-1) which constrains whether a

More precisely, a feature may only become part of a feature selection if *at least one* of its restrictions evaluate to *true*. That is, all the restrictions are merged into a single boolean expression; the individual restrictions are combined by a ∨ operator. For

*Note* Defines restrictions for FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if at least

<span id="page-32-2"></span>5

33 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-32-0"></span>**4.4.5 Why use referencing for [FMFeature](#page-23-1) instead of aggregation?**

<span id="page-32-1"></span>**4.5 Class [FMFeatureRestriction](#page-32-2)**

[\[constr\\_5021\]](#page-28-1)).

a tree.

0..1 aggr A formula that contains the actual restriction.

4

**Table 4.5: FMFeatureRestriction**

dLet S be a feature selection for a [FMFeatureModel](#page-19-2), and f be a [FMFeature](#page-23-1) with a set of [FMFeatureRestriction](#page-32-2)s {R1, R2, . . . , Rn}. Let {C1, C2, . . . , Cn} be the [FM-](#page-64-2)

f ∈ S ⇒ C<sup>1</sup> = true ∨ C<sup>2</sup> = true ∨ . . . ∨ C<sup>n</sup> = true

Note that [\[TPS\\_FMDT\\_00045\]](#page-33-2) only *defines* a condition, but does not require that the condition is fulfilled by the feature selection. Only a *valid feature selection*

The condition stated in [\[TPS\\_FMDT\\_00045\]](#page-33-2) works only in one direction. Even if all conditions are *true*, a specific feature may still be left out of a valid feature selection. On the contrary, if the feature is contained in a valid feature selection, at least one restriction has to be true. This is different from a [FMFeatureRelation](#page-35-0), which may

We do not impose further constraints on the restrictions that can be used with [FMFea](#page-32-2)[tureRestriction](#page-32-2). This means that it is in the responsibility of the creator[2](#page-33-3) of the restriction to make sure that no circular dependencies or conflicts are introduced. For example, it is perfectly legal for a feature f to have the restriction 6= f, although this

Because [FMFeatureRestriction](#page-32-2) is based on [Identifiable](#page-80-0), it may contain the

34 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[FormulaByFeaturesAndAttributes](#page-64-2) elements that are aggregated by R<sup>i</sup>

role [restriction](#page-33-1). Then the feature defines the following condition:

(see [\[TPS\\_FMDT\\_00030\]](#page-52-1)) requires that the condition is fulfilled.

may not very useful because the feature can never be selected.

optional attributes [shortName](#page-84-1), [introduction](#page-81-2), and [desc](#page-81-3).

<span id="page-33-0"></span>**4.5.1 Identifying and documenting [FMFeatureRestriction](#page-32-2)s**

<span id="page-33-3"></span><sup>2</sup>The creator of the restriction can be one or more people, or even a tool.

force a feature to be part of a valid feature selection (see Section [4.6\)](#page-34-1).

*Class* **FMFeatureRestriction** *Aggregated by* [FMFeature](#page-23-1)[.restriction](#page-23-6)

<span id="page-33-1"></span>restriction [FMConditionByFeatures](#page-65-1) [AndAttributes](#page-65-1)

c

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

*Attribute Type Mult. Kind Note*

<span id="page-33-2"></span>**[TPS\_FMDT\_00045] Semantics of [FMFeatureRestriction](#page-32-2)**

AUTOSAR FO R24-11

in the

<span id="page-34-2"></span>**[TPS\_FMDT\_00062] Identifying [FMFeatureRestriction](#page-32-2)s**

<span id="page-34-3"></span>**[TPS\_FMDT\_00063] Documenting [FMFeatureRestriction](#page-32-2)s**

dThe attribute [shortName](#page-84-1) can be used to distinguish relations in case a [FMFeature](#page-23-1)

dThe attributes [introduction](#page-81-2) and [desc](#page-81-3) may be used to provide a human readable

f1&&f2&&f<sup>3</sup>

This restriction defines that f may only be part of a feature selection if f1, f<sup>2</sup> and f<sup>3</sup> are also included in that feature selection. This cannot be expressed with a feature tree because f would have to be a mandatory child of all three features, which is clearly a

On the opposite side, it would be possible to define mandatory, optional, alternative and multiple features solely with restrictions. For example, the fact that features f and

<sup>0</sup> are mutually exclusive (that is, alternate features) could be expressed by assigning

By extending this approach, it would be possible to replace the different categories defined for [FMFeatureDecomposition](#page-27-1) in Section [4.4.](#page-27-0) We did not follow this direction because it would be easy to generate such restrictions from a decomposition, but it would be hard to translate them back into decompositions without proper annotation.

As we have seen in Section [4.5,](#page-32-1) a [FMFeatureRestriction](#page-32-2) is a boolean expression that restricts whether a feature may be included in a feature selection or not. In this section, we define [FMFeatureRelation](#page-35-0)s, which work differently in that they impose

For example, the relation F<sup>1</sup> requiresF<sup>2</sup> states that the inclusion of feature F<sup>1</sup> in a feature selection *requires* that feature F<sup>2</sup> is also selected. Similarly, the relation F<sup>1</sup> excludes F<sup>2</sup> states that if feature F<sup>1</sup> is part of a feature selection then it is *required* that feature F<sup>2</sup>

35 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0 .

to f and the restriction ¬f to f

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

<span id="page-34-0"></span>**4.5.2 Example**

the restriction ¬f

is not present.

f

violation of the tree structure.

0

<span id="page-34-1"></span>**4.6 Class [FMFeatureRelation](#page-35-0)**

requirements instead of restrictions.

description for a [FMFeatureRestriction](#page-32-2).c

Consider a feature f that has the following restriction:

aggregates several [FMFeatureRestriction](#page-32-2)s.c

Relations are implemented by the class [FMFeatureRelation](#page-35-0). A [FMFeatureRela](#page-35-0)[tion](#page-35-0) refers to a number of [FMFeature](#page-23-1)s in the role [feature](#page-35-1); these are the target

*Note* Defines relations for FMFeatures, for example dependencies on other FMFeatures, or conflicts with other

**Table 4.6: FMFeatureRelation**

dFor each [FMFeatureRelation](#page-35-0) at least one reference in the role [feature](#page-35-1) shall

dA [FMFeatureRelation](#page-35-0) R establishes a binary relation between two features:

<sup>0</sup> which R refers to in the role [feature](#page-35-1).

If R refers to features {f1, f2, . . . , fn} in the role [feature](#page-35-1), then R establishes n such

The particular type of a relation is specified by its [category](#page-80-1) attribute, which is covered in Section [4.6.1.](#page-36-0) We have defined a number of predefined relation types, which are

dA [FMFeatureRelation](#page-35-0) that is aggregated by a [FMFeature](#page-23-1) f shall not reference f

36 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-35-2"></span>**[constr\_5001] [FMFeatureRelation](#page-35-0) shall not establish self-references**

in the role [feature](#page-35-1). In other words: self-references are not allowed.c

0 .

<span id="page-35-1"></span>feature [FMFeature](#page-23-1) \* ref The FMFeature that is targeted by this FMFeature

<span id="page-35-0"></span>FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if all its relations are fulfilled.

Relation.

0..1 aggr If given, the condition shall evaluate to true, in order for the FMFeatureRelation to be active.

features of the relation.

*Class* **FMFeatureRelation**

*Aggregated by* [FMFeature](#page-23-1)[.relation](#page-23-7)

<span id="page-35-3"></span>restriction [FMConditionByFeatures](#page-65-1) [AndAttributes](#page-65-1)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

2. The [FMFeature](#page-23-1) f

binary relations.c

listed in Section [4.6.3.](#page-37-0)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

1. The [FMFeature](#page-23-1) f which aggregates R.

A [FMFeatureRelation](#page-35-0) is always directed from f to f

Obviously, a feature shall not establish a relation to itself.

exist.c

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

<span id="page-35-5"></span>**[constr\_3660] Multiplicity of [FMFeatureRelation](#page-35-0).[feature](#page-35-1)**

<span id="page-35-4"></span>**[TPS\_FMDT\_00020] Structure of [FMFeatureRelation](#page-35-0)**

[\[constr\\_5001\]](#page-35-2) helps to avoid conflicting relations such as "f conflicts f". Note that [\[con](#page-35-2)[str\\_5001\]](#page-35-2) cannot prevent *all* possible conflicts; for example a feature f might require

[lation](#page-35-0) is designed to be extensible (see [\[TPS\\_FMDT\\_00023\]](#page-36-2)), it is not feasible to

Because a [FMFeatureRelation](#page-35-0) is an [Identifiable](#page-80-0), it has a [category](#page-80-1) attribute.

dThe attribute [category](#page-80-1) of a [FMFeatureRelation](#page-35-0) specifies the kind of relation that

<span id="page-36-2"></span>**[TPS\_FMDT\_00023] Extensibility of [category](#page-80-1) attribute of [FMFeatureRelation](#page-35-0)**

dThe attribute [category](#page-80-1) of [FMFeatureRelation](#page-35-0) can be extended by proprietary

For example, a company may define proprietary relations that are only used in-house (or shared with selected customers). It is obviously no longer possible to safely exchange such a model with *everybody*, but it is a valid use case for a limited audience.

Because [FMFeatureRelation](#page-35-0) is based on [Identifiable](#page-80-0), it may contain the op-

dThe attribute [shortName](#page-84-1) can be used to distinguish relations in case a [FMFeature](#page-23-1)

37 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-36-4"></span>**[TPS\_FMDT\_00021] [category](#page-80-1) attribute of [FMFeatureRelation](#page-35-0)**

Section [4.6.3](#page-37-0) presents an overview of all predefined relations.

relation types that go beyond those that are defined in this section.c

<span id="page-36-1"></span>**4.6.2 Identifying and documenting [FMFeatureRelation](#page-35-0)s**

tional attributes [shortName](#page-84-1), [introduction](#page-81-2), and [desc](#page-81-3).

<span id="page-36-3"></span>**[TPS\_FMDT\_00052] Identifying [FMFeatureRelation](#page-35-0)s**

formulate constraints that cover all possible conflicts.

<sup>0</sup> which in turn conflicts with f. Since the [category](#page-80-1) of a [FMFeatureRe-](#page-35-0)

a feature f

<span id="page-36-0"></span>**4.6.1 Attribute [category](#page-80-1)**

is implemented here.c

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

aggregates several [FMFeatureRelation](#page-35-0)s.c

<span id="page-37-2"></span>**[TPS\_FMDT\_00061] Documenting [FMFeatureRelation](#page-35-0)s**

dThe attributes [introduction](#page-81-2) and [desc](#page-81-3) may be used to provide a human readable

<span id="page-37-3"></span>**[TPS\_FMDT\_00019] Predefined values for the [category](#page-80-1) of [FMFeatureRelation](#page-35-0)**

dIn the following list, f is the feature that aggregates a [FMFeatureRelation](#page-35-0) R in the role [relation](#page-23-7), and f1, f2, . . . , f<sup>n</sup> are the features that R refers to in the role [feature](#page-35-1).

**REQUIRES** f shall only be part of a feature selection if f1, f2, . . . , f<sup>n</sup> are also part of

**EXCLUDES** If f is part of a feature selection, then f1, f2, . . . , f<sup>n</sup> shall not be part of this

**RECOMMENDED\_FOR** If one or more of the referenced features are selected then it is

**DISCOURAGED\_FOR** Opposite of RECOMMENDED\_FOR: it is not recommended to include this feature if one or more of the referenced features are selected.

**IMPACTS** Selecting this feature has impact on all of the referenced features. "Impacted

**FUNCTIONAL\_DEPENDENT** There is a functional dependency between this feature and

**PROVIDES** If f1, f2, . . . , f<sup>n</sup> are part of a feature selection, then at least one of

The details for RECOMMENDED\_FOR, DISCOURAGED\_FOR, IMPACTS and FUNC-TIONAL\_DEPENDENT shall be given in attributes [introduction](#page-81-2) and [desc](#page-81-3) because they cannot be formalized. For tools, this means that these relations give hints to the

<span id="page-37-1"></span><sup>3</sup>The individual R<sup>i</sup> may to refer to additional [FMFeature](#page-23-1)s, but here we are only interested in the

38 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<sup>m</sup> shall be part of this feature selection.

feature has impact on the selected referenced features.

by" means that if one or more of the referenced features are selected then this

0 1 , f<sup>0</sup> 2

features that all R<sup>i</sup> refer to in the role [feature](#page-35-1).

, . . . , f<sup>0</sup>

<sup>m</sup> is a set of features

in the role [relation](#page-23-7), and

*Upstream requirements:* [RS\\_FMDT\\_00004](#page-74-7)

description for a [FMFeatureRelation](#page-35-0).c

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

recommended to also include this one.

For the following relation, assume that [FMFeature](#page-23-1)s f

each of which aggregates a [FMFeatureRelation](#page-35-0) R<sup>i</sup>

<span id="page-37-0"></span>**4.6.3 Predefined Relations**

this feature selection.

the referenced features.

f1, f2, . . . , f<sup>n</sup> are the common[3](#page-37-1)

, . . . , f<sup>0</sup>

f 0 1 , f<sup>0</sup> 2

common subset.

feature selection.

<sup>m</sup> be [FMFeature](#page-23-1)s, each of which ag-

in the feature tree. That is, *alternative*

. Then R

that references a set of features [FMFeature](#page-23-1)s

user making the configuration. In contrast, a corresponding restriction can be derived

dLet S be a feature selection and f be a [FMFeature](#page-23-1) with a [FMFeatureRelation](#page-35-0) R that references [FMFeature](#page-23-1)s f1, f2, . . . , f<sup>n</sup> in the role [feature](#page-35-1). Then R defines the

, . . . , f<sup>0</sup>

in the role [feature](#page-35-1). Assume that all R<sup>i</sup> have the same [category](#page-80-1), and let

0 <sup>j</sup> ∈ S

All other relations do not define formal relations. Instead, the attributes [introduc](#page-81-2)[tion](#page-81-2) and [desc](#page-81-3) (which exist because [FMFeatureRelation](#page-35-0) is based on [Identifi](#page-80-0)[able](#page-80-0)) may provide a human-readable description of the meaning of the restriction.

Note that a [FMFeatureRelation](#page-35-0) just *defines* a condition and does not demand that this condition is actually fulfilled. This is because a feature selection might be incomplete. Only in a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-52-1)) the conditions have

In this chapter, we have defined three different ways to introduce relationships between features: the hierarchy (Section [4.4\)](#page-27-0), restrictions (Section [4.5\)](#page-32-1) and relations (Section

1. The *hierarchy* ([FMFeatureDecomposition](#page-27-1)) only affects features of the same

<span id="page-38-1"></span><sup>4</sup>More precisely, [FMFeature](#page-23-1) which are referenced from the same [FMFeatureDecomposition](#page-27-1) in

39 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0 1 , f<sup>0</sup> 2

{f1, f2, . . . , fn} = F<sup>1</sup> ∩ F<sup>2</sup> ∩ . . . ∩ F<sup>m</sup> be the common features of all relations R<sup>i</sup>

automatically for relations REQUIRES and EXCLUDES.

*Upstream requirements:* [RS\\_FMDT\\_00008](#page-75-8)

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> ∈ S

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> 6∈ S

**is PROVIDES** ∀i ∈ {1, . . . , n} : f<sup>i</sup> ∈ S ⇒ ∃1 ≤ j ≤ m : f

<span id="page-38-0"></span>**4.7 Hierarchy, Restrictions and Relations**

[category](#page-27-2) that have the same parent[4](#page-38-1)

Next, S be a feature selection and f

gregates a [FMFeatureRelation](#page-35-0) R<sup>i</sup>

following conditions:

**[category](#page-80-1) of** R **is REQUIRES**

**[category](#page-80-1) of** R **is EXCLUDES**

defines the following condition:

**[category](#page-80-1) of** R<sup>i</sup>

to be obeyed.

the role [feature](#page-27-3).

[4.6\)](#page-34-1):

<span id="page-38-2"></span>**[TPS\_FMDT\_00044] Semantics of [FMFeatureRelation](#page-35-0)**

c

Fi

c

features only depend on their parent and on siblings that are also alternative features, *multiple* features only depend on their parent and on siblings that are also multiple features, and *optional* and *mandatory* features only depend on their

2. Features with *restrictions* ([FMFeatureRestriction](#page-32-2)) depend on other features in the same feature model or even in another feature model. Unlike before, the

This is a more powerful approach than hierarchical dependencies, but restrictions need to be handled with more care than those defined by hierarchy. For example, it is easy to introduce circular dependencies or contradictions with restrictions.

3. *Relations* among features ([FMFeatureRelation](#page-35-0)) may also introduce dependencies between features regardless of their position in the feature tree, but their

However, unlike in a restriction, where a feature depends on other features, a relation may influence other features. If feature A *requires* feature B, then a

40 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

relative position within the hierarchy does not play a role here.

feature selection which includes A also has to include B.

parent.

scope is more limited.

A feature model does not describe a single product, but a set of products with common characteristics – a *product line*. An individual product is described by a specific combination of features. To be valid, such a combination of features needs to adhere to the various constrains defined in the feature model: hierarchical structure (Section

dIn AUTOSAR, a set of features that describes a product is implemented by the class

[4.4\)](#page-27-0), restrictions (Section [4.5\)](#page-32-1), and relations (Section [4.6\)](#page-34-1).

ARElement FMFeatureModel

«atpSplitable» +feature 0..\*

<span id="page-40-1"></span>**[TPS\_FMDT\_00060] Purpose of [FMFeatureSelectionSet](#page-46-2)**

ARElement

+featureModel 0..\*

Identifiable

+definition 0..1

+attributeDef 0..\* +attributeValue 0..\*

+feature 0..1

<span id="page-40-0"></span>**5 Feature Selection**

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

FMAttributeDef

+ defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

[FMFeatureSelectionSet](#page-46-2).c

AUTOSAR FO R24-11

ARElement

+include 0..\*

Identifiable

FMAttributeValue

«enumeration» FMFeatureSelectionState literals selected deselected undecided

FMFeatureSelectionSet

FMFeatureSelection + maximumSelectedBindingTime: BindingTimeEnum [0..1] + minimumSelectedBindingTime: BindingTimeEnum [0..1]

+selection 0..\*

+ value: Numerical [0..1]

+ state: FMFeatureSelectionState [0..1]

«atpIdentityContributor»

**Figure 5.1: Class [FMFeatureSelectionSet](#page-46-2)**

41 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

+

-

+

+

-

+

+

+

+

-

+

+

+

<span id="page-41-0"></span>**5.1 Example**

Engine

Doors

Two Doors

Four Doors

Convertible

Electric window lift

engine, while the *Family Edition* uses a diesel engine.

specific variants of *Sports Edition* or *Family Edition*.

, as indicated by the plus sign in example [5.1.](#page-0-0)

Halogen lights

Sunroof

a variant[1](#page-41-1)

feature model.

<span id="page-41-1"></span>1

Gasoline Engine

Engine Controller

Gasoline Engine Controller

Diesel Engine Controller

Diesel Engine

Table [5.1](#page-0-0) shows an example for a feature selection.

**Feature Sports Edition Family Edition**

+

+

-

+

+

-

+

+

-

+

-

+

+

**Table 5.1: Sample Feature Selection**

We are re-using the example feature model [1.1](#page-9-2) from Section [1.3](#page-9-0) here. In our example, two feature selections are defined: *Sports Edition* and *Family Edition*, which correspond to two different car models. Some features, for example the halogen lights, are available in both models, while others are different: then *Sports Edition* uses a gasoline

So, in its basic form, a feature selection is simply a list of features that are included in

In our specification, we also allow variants to inherit from other variants. For example, all feature selections that are specific for a particular country (the famous "wheel on left/right side" distinction) may be contained in a separate feature model. A car model that is destined for a particular country can then simply include the country specific

In our example, there are only variants for models of complete cars. This is of course an oversimplification; in the real world, variants are much more fine granular. For example, there could be country

42 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Note that a FMFeatureSelection cannot include two FMAttributeValues that refer to the same FMAttributeDef

variation points that are associated with the FMFeature, and refines its maximumIntendedBindingTime. This attribute is meant as a hint for the development process.

points that are associated with the FMFeature, and refines its minimumIntendedBindingTime. This attribute is

FMFeatureSelection contributes to the FMFeature SelectionSet. A FMFeature may have the state selected,

meant as a hint for the development process.

<span id="page-42-0"></span>**5.2 Class [FMFeatureSelection](#page-42-1)**

the selection is supposed to happen.

*Aggregated by* [FMFeatureSelectionSet](#page-46-2)[.selection](#page-46-3)

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

*Class* **FMFeatureSelection**

<span id="page-42-2"></span>state [FMFeatureSelection](#page-43-3) [State](#page-43-3)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

maximum SelectedBinding

minimum SelectedBinding

<span id="page-42-3"></span>Time

<span id="page-42-4"></span>Time

A [FMFeatureSelection](#page-42-1) represents a single [FMFeature](#page-23-1). The [FMFeatureSelec](#page-42-1)[tion](#page-42-1) has three attributes, [state](#page-42-2), [minimumSelectedBindingTime](#page-42-3) and [maximum-](#page-42-4)[SelectedBindingTime](#page-42-4). The attribute [state](#page-42-2) defines whether the feature is actually selected or not, or whether this is not yet decided. The attributes [minimumSelect](#page-42-3)[edBindingTime](#page-42-3) and [maximumSelectedBindingTime](#page-42-4) define at which binding time

*Note* A FMFeatureSelection represents the state of a particular FMFeature within a FMFeatureSelectionSet.

<span id="page-42-6"></span>attributeValue [FMAttributeValue](#page-44-0) \* aggr This defines a value for the attribute that is referred to in

<span id="page-42-5"></span>feature [FMFeature](#page-23-1) 0..1 ref The FMFeature whose state is defined by this FMFeature

**Table 5.2: FMFeatureSelection**

dFor each [FMFeatureSelection](#page-42-1) the reference in the role [feature](#page-42-5) shall exist.c

43 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-42-7"></span>**[constr\_3661] Multiplicity of [FMFeatureSelection](#page-42-1).[feature](#page-42-5)**

<span id="page-42-8"></span>**[constr\_3662] Multiplicity of [FMFeatureSelection](#page-42-1).[state](#page-42-2)**

dFor each [FMFeatureSelection](#page-42-1) the attribute [state](#page-42-2) shall exist.c

<span id="page-42-1"></span>the role definition.

in the role definition.

Selection.

BindingTimeEnum 0..1 attr Defines a lower bound for the binding time of the variation

BindingTimeEnum 0..1 attr Defines an upper bound for the binding time of the

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

deselected or undecided. **Tags:** xml.sequenceOffset=20

0..1 attr Defines how the FMFeature that is described by this

The reference [feature](#page-42-5) points to the feature that is described by this [FMFeatureSe-](#page-42-1)

[FMFeatureSelection](#page-42-1) has an attribute [state](#page-42-2) that defines how the feature referred

<span id="page-43-4"></span>undecided It is not yet decided whether the feature shall be included into or excluded from the selection.

[deselected](#page-43-6) (or the [FMFeatureSelection](#page-42-1) should be entirely missing).

useful to set the value of [state](#page-42-2) of a particular feature [FMFeature](#page-23-1) f in F

overridden: [undecided](#page-43-4). For a more detailed explanation, wee Section [5.4.](#page-49-0)

**Table 5.3: FMFeatureSelectionState**

The value [undecided](#page-43-4) needs further explanation. In a [FMFeatureSelectionSet](#page-46-2) F that is not included by another [FMFeatureSelectionSet](#page-46-2), the value [undecided](#page-43-4) is not useful – in this case, a [FMFeature](#page-23-1) should either have the [state](#page-42-2) [selected](#page-43-5) or

F. This cannot be done if f already has a [state](#page-42-2) in F that is it is either [selected](#page-43-5) or [deselected](#page-43-6). Hence, there is the need for a third value for [state](#page-42-2) that can be

In example [5.1,](#page-0-0) '+' corresponds to the state [selected](#page-43-5), and '−' corresponds to the state [deselected](#page-43-6). There are no [undecided](#page-43-4) features because the example has deliberately been kept simple and does not use feature selections that include other

Each [FMFeatureSelection](#page-42-1) aggregates a [FMAttributeValue](#page-44-0) in the role [at](#page-42-6)[tributeValue](#page-42-6). This defines the value for a particular attribute of a feature in the

44 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0

that includes F, then it may be

0

, and not in

<span id="page-43-0"></span>**5.2.1 Reference [feature](#page-42-5)**

<span id="page-43-1"></span>**5.2.2 Attribute [state](#page-42-2)**

to by [feature](#page-42-5) contributes to the selection.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

<span id="page-43-6"></span>deselected The feature is excluded from the selection.

<span id="page-43-5"></span>selected The feature is included in the selection.

*Note* Defines how a particular FMFeature contributes to a FMFSelectionSet.

<span id="page-43-3"></span>**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

However, if there is a [FMFeatureSelectionSet](#page-46-2) F

*Enumeration* **FMFeatureSelectionState**

*Aggregated by* [FMFeatureSelection.](#page-42-1)[state](#page-42-2)

*Literal Description*

feature selections.

<span id="page-43-2"></span>**5.2.3 [FMAttributeValue](#page-44-0)**

context of this [FMFeatureSelection](#page-42-1).

[lection](#page-42-1).

**Stereotypes:** atpIdentityContributor

*Class* **FMAttributeValue**

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

**[FMAttributeValue](#page-44-0)**

c

*Imposition time:* [IT\\_FeatMod](#page-74-6)

of the attributes [min](#page-26-2) and [max](#page-26-1) of D.

The following condition shall hold true:

*Upstream requirements:* [RS\\_FMDT\\_00009](#page-75-5)

*Base ARObject*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Aggregated by* [FMFeatureSelection](#page-42-1)[.attributeValue](#page-42-6)

*Note* This defines a value for the attribute that is referred to in the role definition.

<span id="page-44-5"></span>**[constr\_3663] Multiplicity of [FMAttributeValue](#page-44-0).[definition](#page-44-1)**

<span id="page-44-6"></span>**[constr\_3664] Multiplicity of [FMAttributeValue](#page-44-0).[value](#page-44-2)**

<span id="page-44-3"></span>**[TPS\_FMDT\_00053] Semantics of [FMAttributeValue](#page-44-0)**

dFor each [FMAttributeValue](#page-44-0) the attribute [value](#page-44-2) shall exist.c

<span id="page-44-1"></span>definition [FMAttributeDef](#page-26-0) 0..1 ref This refers to the definition of this attribute.

<span id="page-44-2"></span>value Numerical 0..1 attr This represents the value of this attribute.

<span id="page-44-0"></span>**Table 5.4: FMAttributeValue**

dFor each [FMAttributeValue](#page-44-0) the reference in the role [definition](#page-44-1) shall exist.c

dA [FMAttributeValue](#page-44-0) defines a value for the [FMAttributeDef](#page-26-0) that is referenced

<span id="page-44-4"></span>**[constr\_5027] Semantics of attributes [max](#page-26-1) and [min](#page-26-2) of [FMAttributeDef](#page-26-0) in class**

dLet v be the attribute [value](#page-44-2) of an [FMAttributeValue](#page-44-0) V that refers to [FMAt](#page-26-0)[tributeDef](#page-26-0) D in the role [definition](#page-44-1). Furthermore, let min and max be the values

min ≤ v ≤ max

Obviously, we do not want two [FMAttributeValue](#page-44-0)s that refer to the same [FMAt-](#page-26-0)

45 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[tributeDef](#page-26-0). Otherwise, it would not be clear which value to choose.

in the role [definition](#page-44-1). The particular value is stored in the attribute [value](#page-44-2).c

<span id="page-45-3"></span>**[constr\_5028] Only one [FMAttributeValue](#page-44-0) per [FMAttributeDef](#page-26-0)**

dLet S be a [FMFeatureSelectionSet](#page-46-2) whose [FMFeatureSelection](#page-42-1)s aggregate

be the [FMFeature](#page-23-1) to which v<sup>i</sup> refers to in the role [attributeDef](#page-23-4). Then the following

∀i ∈ {1, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

A feature may define an attribute named "pc" that specifies the power consumption for this feature, and whose values need to lie between 0 and 1000 milliwatt. In this case, the feature defines an [FMAttributeDef](#page-26-0) where attribute [min](#page-26-2) has the value 0, and

Furthermore, assume that [FMFeature](#page-23-1) f has child features f1, f2, f3, and f<sup>4</sup> that are all optional. All these features define an attribute named "pc". Then f could add a [FMFeatureRestriction](#page-32-2) to make sure that the power consumption of its child

f1.pc + f2.pc + f3.pc + f4.pc < f.pc

This can be useful if not every combination of f1, f2, f3, and f<sup>4</sup> adheres to the allocated

Furthermore, assume that the allowed power consumption of f depends on the car type. In this case, the [FMFeatureSelection](#page-42-1) that refers f in the role [feature](#page-42-5) may define a [FMAttributeValue](#page-44-0) that overrides the default value given in f's [FMAt-](#page-26-0)

<span id="page-45-2"></span>**[TPS\_FMDT\_00055] Semantics of [minimumSelectedBindingTime](#page-42-3) and [maxi-](#page-42-4)**

dThese two attributes refine the attributes [minimumIntendedBindingTime](#page-23-3) and [minimumIntendedBindingTime](#page-23-3) that are defined at the [FMFeature](#page-23-1) to which the

46 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features does not exceed the power consumption allocated for f:

[FMAttributeValue](#page-44-0)s {v1, v2, . . . , vn} in the role [attributeValue](#page-42-6). For each v<sup>i</sup>

*Imposition time:* [IT\\_FeatMod](#page-74-6)

condition shall hold:

<span id="page-45-0"></span>**5.2.3.1 Example**

[max](#page-26-1) has the value 1000.

power consumption for f.

<span id="page-45-1"></span>**5.2.4 Selected Binding Time**

**[mumSelectedBindingTime](#page-42-4)**

*Upstream requirements:* [RS\\_FMDT\\_00002,](#page-74-3) [RS\\_FMDT\\_00016](#page-75-9)

[FMFeatureSelection](#page-42-1) refers to in the role [feature](#page-42-5).c

[tributeDef](#page-26-0).

c

AUTOSAR FO R24-11

, let f<sup>i</sup>

<span id="page-46-6"></span>**[TPS\_FMDT\_00056] [minimumSelectedBindingTime](#page-42-3) and [maximumSelected-](#page-42-4)**

dThe attributes [minimumSelectedBindingTime](#page-42-3) and [maximumSelectedBind](#page-42-4)[ingTime](#page-42-4) are only meant as hints for the development process to guide the selection

A [FMFeatureSelectionSet](#page-46-2) aggregates an arbitrary number of [FMFeatureSelec](#page-42-1)[tion](#page-42-1) elements in the role of [selection](#page-46-3). Each [FMFeatureSelection](#page-42-1) corresponds to a particular feature in a feature model, and states whether this feature is included

*Note* A FMFeatureSelectionSet is a set of FMFeatures that describes a specific product. **Tags:** atp.recommendedPackage=FMFeatureModelSelectionSets

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

featureModel [FMFeatureModel](#page-19-2) \* ref All FMFeatures in this FMFeatureSelectionSet shall be

<span id="page-46-5"></span>include [FMFeatureSelectionSet](#page-46-2) \* ref Each FMFeatureSelectionSet may include one or more

<span id="page-46-3"></span>selection [FMFeatureSelection](#page-42-1) \* aggr The set of FMFeatureSelections of this FMFeature

**Table 5.5: FMFeatureSelectionSet**

[FMFeatureSelectionSet](#page-46-2) aggregates its [FMFeatureSelection](#page-42-1)s, so it is not possible that a particular [FMFeatureSelection](#page-42-1) is contained twice in a [FMFeatureSe](#page-46-2)[lectionSet](#page-46-2). However, two or more [FMFeatureSelection](#page-42-1)s could refer to the same [FMFeature](#page-23-1) in the role [feature](#page-42-5), which could introduce ambiguities if the [state](#page-42-2) of the

47 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[FMFeatureSelection](#page-42-1)s is different. Hence, we do not allow this.

part of the referenced FMFeatureModel.

constr\_5025 for details.

SelectionSet.

FMFeatureSelectionSets. This establishes a hierarchy among FMFeatureSelectionSets. See constr\_5003 and

**[BindingTime](#page-42-4) are only hints**

into the selection or not.

*Class* **FMFeatureSelectionSet**

*Aggregated by* ARPackage.element

*Upstream requirements:* [RS\\_FMDT\\_00002](#page-74-3)

of correct variability implementation.c

<span id="page-46-0"></span>**5.3 Class [FMFeatureSelectionSet](#page-46-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

<span id="page-46-4"></span><span id="page-46-2"></span>*Element*, *[Referrable](#page-84-0)*

<span id="page-46-1"></span>**5.3.1 Terminology and constraints**

<span id="page-47-0"></span>**[constr\_5018][FMFeatureSelectionSet](#page-46-2) shall not include the same feature twice**

dLet {s1, s2, . . . , sn} be the set of [FMFeatureSelection](#page-42-1) elements that are aggregated by a [FMFeatureSelectionSet](#page-46-2) in the role [selection](#page-46-3). Furthermore, for each

, let f<sup>i</sup> be the [FMFeature](#page-23-1) that is referred to in the role [feature](#page-42-5). Then the following

∀i, j ∈ {1, 2, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

Constraint [\[constr\\_5018\]](#page-47-0) makes sure that a [FMFeatureSelectionSet](#page-46-2) assigns a

dLet S be a [FMFeatureSelectionSet](#page-46-2) and {s1, s2, . . . , sn} be the set of [FMFeature-](#page-42-1)

Then the *feature set* of S is the set of [FMFeature](#page-23-1)s {f1, f2, . . . , fn} where s<sup>i</sup> refers to

[\[constr\\_5018\]](#page-47-0) makes sure that if a [FMFeatureSelectionSet](#page-46-2) aggregates n [FMFea](#page-42-1)[tureSelection](#page-42-1)s, then its *feature set* also has the size n. However, a [FMFeature-](#page-46-2)[SelectionSet](#page-46-2) does not need to enumerate *all* [FMFeature](#page-23-1)s of the associated [FM-](#page-19-2)[FeatureModel](#page-19-2). Nevertheless, all [FMFeature](#page-23-1)s need to come from the same [FMFea-](#page-19-2)

<span id="page-47-1"></span>**[constr\_5023] [FMFeatureSelectionSet](#page-46-2) may only refer to [FMFeature](#page-23-1)s from the**

dLet S be a [FMFeatureSelectionSet](#page-46-2), and {f1, f2, . . . , fn} be its *feature set* ([\[TPS\\_FMDT\\_00009\]](#page-47-2)). Furthermore, let {g1, g2, . . . , gm} be the combined *feature sets*

Note that if a [FMFeature](#page-23-1) f is missing from a [FMFeatureSelectionSet](#page-46-2) S, its [state](#page-42-2) is not automatically equivalent to [deselected](#page-43-6). This would only be the case if S does not include another [FMFeatureSelectionSet](#page-46-2) and is not included in another [FM-](#page-46-2)

48 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

of the [FMFeatureModel](#page-19-2)s to which S refers to in the role [featureModel](#page-46-4).

Then the following condition shall hold: {f1, f2, . . . , fn} ⊆ {g1, g2, . . . , gm}.c

<span id="page-47-2"></span>**[TPS\_FMDT\_00009] Definition of** *Feature Set* **of a [FMFeatureSelectionSet](#page-46-2)**

unique [state](#page-42-2) to each [FMFeature](#page-23-1) in its associated [FMFeatureModel](#page-19-2).

*Imposition time:* [IT\\_FeatMod](#page-74-6)

condition shall hold true:

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

[tureModel](#page-19-2), as outlined in [\[constr\\_5023\]](#page-47-1):

[FeatureSelectionSet](#page-46-2) (see also [5.4\)](#page-49-0).

**associated [FMFeatureModel](#page-19-2)** *Imposition time:* [IT\\_FeatMod](#page-74-6)

in the role [feature](#page-42-5).c

[Selection](#page-42-1)s aggregated by S in the role [selection](#page-46-3).

si

c

fi

<sup>0</sup> be the [FMFeatureSelectionSet](#page-46-2)

A [FMFeatureSelectionSet](#page-46-2) may refer to other [FMFeatureSelectionSet](#page-46-2)s in the role [include](#page-46-5). If [FMFeatureSelectionSet](#page-46-2) A includes [FMFeatureSelectionSet](#page-46-2) B, then the total features selected by A is the sum of the features selected by A and

> 0 .zc

Next, we define a graph structure that describes the [include](#page-46-5) relations among [FM-](#page-46-2)

dLet {S1, S2, . . . , Sn} be the set of all [FMFeatureSelectionSet](#page-46-2)s in an AUTOSAR model. Then the *inclusion graph* for all [FMFeatureSelectionSet](#page-46-2)s is a graph G =

V = {S1, S2, . . . , Sn}

Obviously, the inclusion graph for an AUTOSAR model is allowed to contain isolated nodes – [FMFeatureSelectionSet](#page-46-2)s that stand on their own and do not include other

[\[constr\\_5024\]](#page-48-1) can also be described in terms of the *inclusion graph*: the *inclusion graph* does not allow self loops. With the next constraint, we generalize this constraint and

<span id="page-48-3"></span>**[constr\_5002] [FMFeatureSelectionSet](#page-46-2) shall not have cycles in the [include](#page-46-5)**

dLet S be a [FMFeatureSelectionSet](#page-46-2) and let G be the *inclusion graph* for all [FM-](#page-46-2)[FeatureSelectionSet](#page-46-2)s as defined in [\[TPS\\_FMDT\\_00032\]](#page-48-2). There shall be no cy-

49 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

in the role [include](#page-46-5) }

<span id="page-48-1"></span>**[constr\_5024] [FMFeatureSelectionSet](#page-46-2) shall not include itself**

<span id="page-48-2"></span>**[TPS\_FMDT\_00032]** *Inclusion graph* **for [FMFeatureSelectionSet](#page-46-2)s**

, S<sup>j</sup> ) | S<sup>i</sup> refers to S<sup>j</sup>

dLet S be a [FMFeatureSelectionSet](#page-46-2) and let S

to which S refers to in the role [include](#page-46-5).

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

E = {(S<sup>i</sup>

disallow cycles in the [include](#page-46-5) relations:

*Imposition time:* [IT\\_FeatMod](#page-74-6)

cles in the inclusion graph.c

[FMFeatureSelectionSet](#page-46-2) or are included elsewhere.

Then the following condition shall hold: S 6= S

<span id="page-48-0"></span>**5.3.2 Relation [include](#page-46-5)**

the features selected by B.

*Imposition time:* [IT\\_FeatMod](#page-74-6)

[FeatureSelectionSet](#page-46-2)s:

(V, E) where

c

**relation**

Consider the following situation. [FMFeatureSelectionSet](#page-46-2)s S, S<sup>1</sup> and S<sup>2</sup> include [FMFeatureSelection](#page-42-1)s that refer to the same [FMFeature](#page-23-1) f. Let s, s<sup>1</sup> and s<sup>2</sup> be the value of the attribute [state](#page-42-2) of the [FMFeatureSelection](#page-42-1) that refers to f in S, S<sup>1</sup> and

2. If S includes S<sup>1</sup> and S2, which combination of values for s<sup>1</sup> and s<sup>2</sup> are allowed and

In case 1, s should never override s1. That is, if s<sup>1</sup> is already [selected](#page-43-5), then s cannot be [deselected](#page-43-6), but it may be [undecided](#page-43-4). Vice versa, if s<sup>1</sup> is already [deselected](#page-43-6), then s cannot be [selected](#page-43-5), but it may be [undecided](#page-43-4). Finally, if s<sup>1</sup> is [undecided](#page-43-4),

<span id="page-49-1"></span>**[constr\_5003] [FMFeatureSelectionSet](#page-46-2) shall not overwrite the state of included**

dLet S be a [FMFeatureSelectionSet](#page-46-2) that aggregates a [FMFeatureSelection](#page-42-1) that has the [state](#page-42-2) s and which refers to a [FMFeature](#page-23-1) f in the role [feature](#page-42-5). Furthermore, let S<sup>1</sup> be a [FMFeatureSelectionSet](#page-46-2) that aggregates a [FMFeatureS](#page-42-1)[election](#page-42-1) that has the [state](#page-42-2) s<sup>1</sup> and refers *to the same* [FMFeature](#page-23-1) f in the role

1. If the value of the attribute [state](#page-42-2) of s<sup>1</sup> is [undecided](#page-43-4), then the value of the attribute [state](#page-42-2) of s may be one of [selected](#page-43-5), [deselected](#page-43-6), and [undecided](#page-43-4).

2. If the value of the attribute [state](#page-42-2) of s<sup>1</sup> is [selected](#page-43-5) or [deselected](#page-43-6), then the value of the attribute [state](#page-42-2) of s shall be the same as the attribute [state](#page-42-2) in s1,

50 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[feature](#page-42-5). Finally assume that S refers to S<sup>1</sup> in the role [include](#page-46-5).

3. Any other constellation is considered an error.

<span id="page-49-0"></span>**5.4 [state](#page-42-2) and [include](#page-46-5)**

Two questions arise from that:

then s may assume any value.

*Imposition time:* [IT\\_FeatMod](#page-74-6)

or [undecided](#page-43-4).

which values may s assume?

Then the following conditions shall hold:

1. If S includes S1, which values may s assume?

S2, respectively.

**features**

c

<span id="page-50-0"></span>**[TPS\_FMDT\_00065] Summary: [FMFeatureSelectionSet](#page-46-2) S includes S1** d

valid selected selected *invalid selected deselected* valid selected undecided *invalid deselected selected* valid deselected deselected valid deselected undecided valid undecided selected valid undecided deselected valid undecided undecided

The behavior is summarized in [\[TPS\\_FMDT\\_00065\]](#page-50-0). Some combinations are labeled as **invalid**; these are the cases where the [state](#page-42-2) of a feature that is already [se-](#page-43-5)

In case 2, the difference is that there is not just a s1, but also a s2. So, we need to make sure that s<sup>1</sup> and s<sup>2</sup> do not make contradictory statements about f. That is, it should not happen that s<sup>1</sup> is [selected](#page-43-5) and s<sup>2</sup> is deselected, or vice versa. Again, an [undecided](#page-43-4)

<span id="page-50-1"></span>**[constr\_5025] [FMFeatureSelectionSet](#page-46-2) shall not overwrite the state of included**

dLet S be a [FMFeatureSelectionSet](#page-46-2) that aggregates a [FMFeatureSelection](#page-42-1) that has the [state](#page-42-2) s and which refers to a [FMFeature](#page-23-1) f in the role [feature](#page-42-5). Furthermore, let S<sup>1</sup> (S2) be a [FMFeatureSelectionSet](#page-46-2) that aggregates a [FMFeature-](#page-42-1)[Selection](#page-42-1) that has the [state](#page-42-2) s<sup>1</sup> (s2) and refers *to the same* [FMFeature](#page-23-1) f in the role

1. If the values of the attributes [state](#page-42-2) of s<sup>1</sup> and s<sup>2</sup> are both [undecided](#page-43-4), then the value of the attribute [state](#page-42-2) of s may be [selected](#page-43-5), [deselected](#page-43-6) or [unde-](#page-43-4)

2. If the value of the attribute [state](#page-42-2) of s<sup>1</sup> is [undecided](#page-43-4) and the value of the attribute [state](#page-42-2) of s<sup>2</sup> is [selected](#page-43-5) or [deselected](#page-43-6), then the value of the attribute

3. If the value of the attribute [state](#page-42-2) of s<sup>2</sup> is [undecided](#page-43-4) and the value of the attribute [state](#page-42-2) of s<sup>1</sup> is [selected](#page-43-5) or [deselected](#page-43-6), then the value of the attribute

[state](#page-42-2) of s shall be the same as the attribute [state](#page-42-2) in s2, or [undecided](#page-43-4).

[state](#page-42-2) of s shall be the same as the attribute [state](#page-42-2) in s1, or [undecided](#page-43-4).

51 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[feature](#page-42-5). Finally assume that S refers to S<sup>1</sup> *and* S<sup>2</sup> in the role [include](#page-46-5).

[lected](#page-43-5) or [deselected](#page-43-6) would be overwritten with a different value.

c

in s<sup>1</sup> or s<sup>2</sup> is uncritical.

[cided](#page-43-4).

*Imposition time:* [IT\\_FeatMod](#page-74-6)

Then the following conditions shall hold:

**features**

s ([state](#page-42-2) in S) s<sup>1</sup> ([state](#page-42-2) in S1)

4. If the values of the attributes [state](#page-42-2) of s<sup>1</sup> and s<sup>2</sup> are both either [selected](#page-43-5) or [deselected](#page-43-6), then the value of the attribute [state](#page-42-2) of s shall be the same as in

<span id="page-51-0"></span>**[TPS\_FMDT\_00066] Summary: [FMFeatureSelectionSet](#page-46-2) S includes S1 and S2**

52 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

valid selected selected selected *invalid selected selected deselected* valid selected selected undecided *invalid selected deselected selected invalid selected deselected deselected invalid selected deselected undecided* valid selected undecided selected *invalid selected undecided deselected* valid selected undecided undecided *invalid deselected selected selected invalid deselected selected deselected invalid deselected selected undecided invalid deselected deselected selected* valid deselected deselected deselected valid deselected deselected undecided *invalid deselected undecided selected* valid deselected undecided deselected valid deselected undecided undecided valid undecided selected selected *invalid undecided selected deselected* valid undecided selected undecided *invalid undecided deselected selected* valid undecided deselected deselected valid undecided deselected undecided valid undecided undecided selected valid undecided undecided deselected valid undecided undecided undecided

s ([state](#page-42-2) in S) s<sup>1</sup> ([state](#page-42-2) in S1) s<sup>2</sup> ([state](#page-42-2) in S2)

attribute s1, or [undecided](#page-43-4).

c

d

c

5. Any other constellation is considered an error.

This behavior is summarized in [\[TPS\\_FMDT\\_00066\]](#page-51-0).

<span id="page-52-0"></span>**5.5 Valid Feature Selection**

c

<span id="page-52-1"></span>**[TPS\_FMDT\_00030] Definition of** *Valid Feature Selection*

*feature selection* if all the following constraints are obeyed:

*Upstream requirements:* [RS\\_FMDT\\_00003,](#page-74-4) [RS\\_FMDT\\_00005,](#page-75-3) [RS\\_FMDT\\_00008](#page-75-8)

• [\[TPS\\_FMDT\\_00046\]](#page-30-1) (Semantics of [FMFeatureDecomposition](#page-27-1))

• [\[TPS\\_FMDT\\_00045\]](#page-33-2) (Semantics of [FMFeatureRestriction](#page-32-2))

• [\[TPS\\_FMDT\\_00044\]](#page-38-2) (Semantics of [FMFeatureRelation](#page-35-0))

dLet S be a [FMFeatureSelectionSet](#page-46-2) and F be the *feature set* of S. S is a *valid*

53 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

In AUTOSAR variant handling, variation points are controlled by system constants. Each variation point contains a boolean expression[1](#page-53-2) which determines whether this variation point is "on" or "off". The AUTOSAR formula language allows references to [SwSystemconst](#page-85-0)s as operands (see [TPS\_GST\_00001]). This is the same type of expressions that are used to model restrictions for [FMFeature](#page-23-1)s, except that those are based on references to other [FMFeature](#page-23-1)s in place of references to [SwSystem-](#page-85-0)

So, in order to associate features with variation points, we need a data structure that assigns values to [SwSystemconst](#page-85-0)s based on which features are selected. This is

In example [1.1,](#page-9-2) we introduced an optional feature "Four Doors" which adds two more doors to the car model. Example [6.1](#page-53-3) shows a small clipping of the XML representation for a car model which contains two [SwComponentPrototype](#page-85-1)s named LeftDoor-

<span id="page-53-3"></span>**<SW-COMPONENT-PROTOTYPE>** <sup>1</sup> **<SHORT-NAME>**LeftDoorController**</SHORT-NAME>** <sup>2</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**DoorController**</TYPE-TREF** <sup>3</sup>

**<VARIATION-POINT>** <sup>4</sup> **<SHORT-LABEL>**Left**</SHORT-LABEL>** <sup>5</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>6</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_LEFT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>7</sup> **</SW-SYSCOND>** <sup>8</sup> **</VARIATION-POINT>** <sup>9</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>10</sup> **<SW-COMPONENT-PROTOTYPE>** <sup>11</sup> **<SHORT-NAME>**RightDoorController**</SHORT-NAME>** <sup>12</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**DoorController**</TYPE-TREF** <sup>13</sup>

**<VARIATION-POINT>** <sup>14</sup> **<SHORT-LABEL>**Right**</SHORT-LABEL>** <sup>15</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>16</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_RIGHT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>17</sup> **</SW-SYSCOND>** <sup>18</sup> **</VARIATION-POINT>** <sup>19</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>20</sup> **Listing 6.1: Sample variation points LeftDoorController and RightDoorController**

<span id="page-53-2"></span><sup>1</sup>We are simplifying here a bit; this is strictly true only for non-PostBuild variation points. PostBuild variation points do not use expressions, but compare the value of a system constant to a particular

54 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Controller and RightDoorController that are subject to variation.

<span id="page-53-0"></span>**6 Feature Map**

implemented by the class [FMFeatureMap](#page-56-2).

[const](#page-85-0)s.

<span id="page-53-1"></span>**6.1 Example**

**>**

**>**

[PostBuildVariantCondition](#page-82-2).

The conditions for the variation points are in lines 9 and 21. In these conditions, we refer to system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR

Assume we have a [FMFeatureSelectionSet](#page-46-2) which contains a [FMFeatureSelec](#page-42-1)[tion](#page-42-1) that refers to the feature named "Four Doors" and has the [state](#page-42-2) [selected](#page-43-5) (see Section [5.2.2\)](#page-43-1). Then we need to make sure that the value 1 gets assigned to *both* the system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR. In a

To extend our example further, lets assume that there is a constraint that prevents the controllers in this example to be used in non-european countries. (This could also be added as a restriction to the feature model, but such technical constraints are sometimes handled as part of the mapping.) Instead, an alternate controller is used in these

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 1 then

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 0 then

Now, we have *two* sets of assignments to system constants as well as complex condi-

55 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

pseudo programming language notion, this would look as follows:

This shows that a feature can affect more than one system constant.

countries. We need to extend the above pseudo code accordingly:

and check whether they have the value 1.

if has\_feature('Four Doors') == 1 then set\_sysc('HAS\_LEFT\_DOOR\_CNTLR', 1) set\_sysc('HAS\_RIGHT\_DOOR\_CNTLR', 1)

set\_sysc('HAS\_LEFT\_DOOR\_CNTLR', 0) set\_sysc('HAS\_RIGHT\_DOOR\_CNTLR', 0)

set\_sysc('HAS\_ALTERNATE\_LEFT\_DOOR\_CNTLR', 1) set\_sysc('HAS\_ALTERNATE\_RIGHT\_DOOR\_CNTLR', 1)

end

end

end

tions.

FMFeatureMapElement

+mapping 0..\*

ARElement

SwSystemconstantValueSet

+swSystemconstantValueSet 0..\*

**Figure 6.1: Class [FMFeatureMap](#page-56-2)**

• In the simplest case, a [FMFeatureMapElement](#page-56-3) chooses a value for a system

• In the general case, a [FMFeatureMapElement](#page-56-3) chooses values for a set of system constants and postbuild variant criteria if a certain combination of features is

We use the term "chooses" instead of "assigns" in the previous paragraph because an assignment would imply that a system constant behaves like a variable in a typical programming language that can be declared, perhaps initialized and later assigned a

This is not the case here. First, AUTOSAR does not have a concept akin to "assign a value later". System constants can only be declared and initialized, but not changed afterwords. Second, feature models are optional, so all systems constants need to be declared and initialized in the non-optional part of the AUTOSAR model, which does

56 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

A [FMFeatureMap](#page-56-2) aggregates a number of [FMFeatureMapElement](#page-56-3)s:

constant if a certain feature is selected or deselected.

Identifiable

Identifiable

+assertion 0..\*

+condition 0..\*

FMFeatureMapCondition

FMFeatureMapAssertion

not (and cannot) know about feature models.

+fmSyscond 0..1

selected.

value.

FMConditionByFeaturesAndAttributes

+fmCond 0..1

FMFormulaByFeaturesAndSwSystemconsts FMConditionByFeaturesAndSwSystemconsts

FMFormulaByFeaturesAndAttributes

FMFeatureMap

<span id="page-55-0"></span>**6.2 Overview**

AUTOSAR FO R24-11

Identifiable

ARElement

PostBuildVariantCriterionValueSet

+postBuildVariantCriterionValueSet 0..\*

ARElement

A [FMFeatureMap](#page-56-2) aggregates a number of [FMFeatureMapElement](#page-56-3)s in the role [map-](#page-56-4)

*Note* A FMFeatureMap associates FMFeatures with variation points in the AUTOSAR model. To do this, it

certain combination of features (and system constants) is encountered.

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

<span id="page-56-4"></span>mapping [FMFeatureMapElement](#page-56-3) \* aggr Set of mappings defined by this FMFeatureMap.

**Table 6.1: FMFeatureMap**

*Note* Defines value sets for system constants and postbuild variant criterions that shall be chosen whenever a

**Table 6.2: FMFeatureMapElement**

A [FMFeatureMapCondition](#page-58-1) aggregates a boolean expression of class [FM-](#page-64-2)[FormulaByFeaturesAndAttributes](#page-64-2) in the role [fmCond](#page-58-2) (see Section [7.2.1\)](#page-64-1). This is the same kind of expression that is used by [FMFeature](#page-23-1) to implement

57 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Each [FMFeatureMapElement](#page-56-3) contains two kinds of assertions:

• A number of [FMFeatureMapCondition](#page-58-1)s in the role [condition](#page-56-5).

\* aggr Defines a boolean expression based on features and

\* aggr Defines a condition which needs to be fulfilled for this mapping to become active.

\* ref Selects a set of values for postbuild variant criterions.

mapping to become active.

\* ref Selects a set of values for system constants.

system constants which needs to evaluate to true for this

<span id="page-56-3"></span>certain combination of features (and system constants) is encountered.

**Tags:** atp.recommendedPackage=FMFeatureMaps

<span id="page-56-2"></span>defines value sets for system constants and postbuild variant criterions that shall be chosen whenever a

<span id="page-56-0"></span>**6.3 Class [FMFeatureMap](#page-56-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-84-0)*

<span id="page-56-1"></span>**6.4 Class [FMFeatureMapElement](#page-56-3)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

*Class* **FMFeatureMap**

*Aggregated by* ARPackage.element

*Class* **FMFeatureMapElement**

*Aggregated by* [FMFeatureMap](#page-56-2)[.mapping](#page-56-4)

[Assertion](#page-59-1)

[Condition](#page-58-1)

[ValueSet](#page-59-3)

[PostBuildVariant](#page-59-2) [CriterionValueSet](#page-59-2)

[SwSystemconstant](#page-59-3)

<span id="page-56-6"></span>assertion [FMFeatureMap](#page-59-1)

<span id="page-56-5"></span>condition [FMFeatureMap](#page-58-1)

postBuildVariant CriterionValue

<span id="page-56-7"></span>Systemconstant ValueSet

<span id="page-56-8"></span>Set

sw

[ping](#page-56-4).

[FMFeatureRestriction](#page-32-2)s. In fact, it serves a very similar purpose: the [FM-](#page-56-3)[FeatureMapElement](#page-56-3) is only active if *at least one* of its [FMFeatureMapCon-](#page-58-1)

An [FMFeatureMapAssertion](#page-59-1) aggregates a boolean expression [FMCondi](#page-67-2)[tionByFeaturesAndSwSystemconsts](#page-67-2) in the role [fmSyscond](#page-59-4) (see Section [7.2.4\)](#page-67-0). The [FMFeatureMapElement](#page-56-3) is only active if *all* its [FMFeatureMa](#page-59-1)[pAssertion](#page-59-1)s (more precisely, the formulas aggregated in the role [fmSyscond](#page-59-4))

Both [FMFeatureMapCondition](#page-58-1) and [FMFeatureMapAssertion](#page-59-1) are [Identifi](#page-80-0)[able](#page-80-0)s, which means that each of them has a [shortName](#page-84-1) attribute that can be used to identify individual conditions and assertions, as well as [desc](#page-81-3) and [introduction](#page-81-2)

There are also two elements that choose values for system constants resp. values for

• A number of [SwSystemconstantValueSet](#page-59-3) that are referenced in the role

• A number of [PostBuildVariantCriterionValueSet](#page-59-2)s that are referenced in

The rationale for using choosing values for more than one system constant or postbuild variant criterion per feature is that features are a more high-level concept than variation points. For example, a feature that switches between two different software components (such as a "basic" and a "comfort" variant) actually triggers several variation points: not just the software components change, but also their ports and their connectors. Unless all variation points depend on the same system constant, this

The classes [SwSystemconstantValueSet](#page-59-3) and [PostBuildVariantCriterion-](#page-59-2)[ValueSet](#page-59-2) are originally part of the [PredefinedVariant](#page-83-0) structure from variant handling ([\[1\]](#page-7-0)). A [PredefinedVariant](#page-83-0) represents a particular variant as a given combination of settings of variant selectors represented by [SwSystemconstValue](#page-86-0) respec-

A [PredefinedVariant](#page-83-0) can be seen as a list of [SwSystemconstantValueSet](#page-59-3)s and [PostBuildVariantCriterionValueSet](#page-59-2)s. This is very similar to a mapping

58 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

• A number of [FMFeatureMapAssertion](#page-59-1)s in the role [assertion](#page-56-6).

[dition](#page-58-1)s evaluates to *true*.

evaluate to *true*.

for documentation purposes.

[swSystemconstantValueSet](#page-56-7).

the role [postBuildVariantCriterionValueSet](#page-56-8).

means that we need to choose values for several system constants.

tively [PostBuildVariantCriterionValue](#page-83-1) ([TPS\_GST\_00280]).

<span id="page-57-0"></span>**6.5 Relationship with [PredefinedVariant](#page-83-0)**

that has no [condition](#page-56-5)s and no [assertion](#page-56-6)s.

postbuild variant criteria:

Indeed, we could have used a reference to a [PredefinedVariant](#page-83-0) instead of references to [SwSystemconstantValueSet](#page-59-3)s and [PostBuildVariantCriterion-](#page-59-2)[ValueSet](#page-59-2)s. However, [PredefinedVariant](#page-83-0)s usually have a much coarser granularity than what is needed in a [FMFeatureMapElement](#page-56-3). So, instead of requiring to adapt the granularity of [PredefinedVariant](#page-83-0)s, we refer to individual [SwSystemcon](#page-59-3)[stantValueSet](#page-59-3)s and [PostBuildVariantCriterionValueSet](#page-59-2)s. Usually, these

A typical way to construct a [FMFeatureMapElement](#page-56-3) is to look at the corresponding [PredefinedVariant](#page-83-0) and then select those [SwSystemconstantValueSet](#page-59-3)s and [PostBuildVariantCriterionValueSet](#page-59-2)s that are relevant for the given mapping.

dLet M be a [FMFeatureMapElement](#page-56-3). If the following expressions evaluate to *true*

1. At least one of the [FMFeatureMapCondition](#page-58-1) elements that are referenced

2. All [FMFeatureMapAssertion](#page-59-1)s that are referenced from M in the role [asser-](#page-56-6)

then a processor shall use the [SwSystemconstantValueSet](#page-59-3)s which are referenced from M in the role [swSystemconstantValueSet](#page-56-7) as well as the [PostBuild-](#page-59-2)[VariantCriterionValueSet](#page-59-2)s which are referenced from M in the role [post-](#page-56-8)[BuildVariantCriterionValueSet](#page-56-8) to choose values for the associated [SwSys-](#page-85-0)

*Note* Defines a condition which needs to be fulfilled for this mapping to become active. The condition is

implemented as formula that is based on features and attributes and is defined by fmCond.

**Table 6.3: FMFeatureMapCondition**

59 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-58-1"></span>0..1 aggr The formula that implements the condition.

will be a subset of the same [PredefinedVariant](#page-83-0).

<span id="page-58-3"></span>**[TPS\_FMDT\_00037] Semantics of [FMFeatureMapElement](#page-56-3)**

[temconst](#page-85-0)s respectively [PostBuildVariantCriterion](#page-82-3)s.c

<span id="page-58-0"></span>**6.6 So, how does it work?**

*Upstream requirements:* [RS\\_FMDT\\_00010](#page-75-10)

from M in the role [condition](#page-56-5)

*Class* **FMFeatureMapCondition**

*Aggregated by* [FMFeatureMapElement](#page-56-3)[.condition](#page-56-5)

<span id="page-58-2"></span>fmCond [FMConditionByFeatures](#page-65-1) [AndAttributes](#page-65-1)

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

[tion](#page-56-6)

*Class* **FMFeatureMapAssertion**

*Aggregated by* [FMFeatureMapElement](#page-56-3)[.assertion](#page-56-6)

<span id="page-59-4"></span>[AndSwSystemconsts](#page-67-2)

*Element*, *[Referrable](#page-84-0)*

*Class* **PostBuildVariantCriterionValueSet**

*Element*, *[Referrable](#page-84-0)*

<span id="page-59-6"></span>[PostBuildVariant](#page-83-1) [CriterionValue](#page-83-1)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

fmSyscond [FMConditionByFeatures](#page-67-2)

*Class* **SwSystemconstantValueSet**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

sw

<span id="page-59-5"></span>Value

Systemconstant

postBuildVariant CriterionValue

**[ture](#page-23-1)?**

this.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:** atp.recommendedPackage=SwSystemconstantValueSets

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

[SwSystemconstValue](#page-86-0) \* aggr This is one particular value of a system constant.

<span id="page-59-2"></span>**Table 6.5: SwSystemconstantValueSet**

**Table 6.6: PostBuildVariantCriterionValueSet**

<span id="page-59-0"></span>**6.7 Which variation points are affected by a particular [FMFea-](#page-23-1)**

Because a [FMFeatureMap](#page-56-2) does not directly refer to [VariationPoint](#page-86-1) elements, it is not straightforward to see which variation points are affected by a particular feature.

First, we need to look at [SwSystemconstantValueSet](#page-59-3) and [PostBuildVari](#page-59-2)[antCriterionValueSet](#page-59-2) to see which [SwSystemconst](#page-85-0) and [PostBuildVari](#page-82-3)[antCriterion](#page-82-3) elements are actually affected by these. Figures [6.2](#page-60-0) and [6.3](#page-60-1) illustrate

60 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Note* This meta-class represents the ability to denote one set of postBuildVariantCriterionValues. **Tags:** atp.recommendedPackage=PostBuildVariantCriterionValueSets *Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

*Note* Defines a boolean expression which shall evaluate to true for this mapping to become active. The

<span id="page-59-3"></span>**Table 6.4: FMFeatureMapAssertion**

expression is a formula that is based on features and system constants, and is defined by fmSyscond.

<span id="page-59-1"></span>0..1 aggr The formula that implements the assertion.

\* aggr This is is one particular postbuild variant criterion/value pair being part of the PostBuildVariantSet.

ARElement AtpDefinition

GeneralAnnotation

PostBuildVariantCondition «atpVariation» + value: Integer

GeneralAnnotation

ARElement AtpDefinition

Annotation

PostBuildVariantCriterion

+matchingCriterion 1

SwSystemconst

Annotation

SwSystemconstValue

PostBuildVariantCriterionValue

<span id="page-60-0"></span>PostBuildVariantCriterionValueSet

«atpVariation» + value: Integer

+postBuildVariantCriterionValue 0..\*

**[rionValue](#page-83-1)**

SwSystemconstantValueSet

ARElement

+swSystemconst

+annotation 0..\*

+variantCriterion

+annotation 0..\*

1

**Figure 6.2: [SwSystemconstantValueSet](#page-59-3) and [SwSystemconstValue](#page-86-0)**

<span id="page-60-1"></span>**Figure 6.3: [PostBuildVariantCriterionValueSet](#page-59-2) and [PostBuildVariantCrite-](#page-83-1)**

Next, we need to look at all variation points to see where those [SwSystemconst](#page-85-0) and [PostBuildVariantCriterion](#page-82-3) are referenced. Figure [6.4](#page-61-0) shows the structure of a variation point. While the [PostBuildVariantCriterion](#page-82-3) is directly visible in Figure

61 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[6.4,](#page-61-0) a [SwSystemconst](#page-85-0) would be referenced from a [ConditionByFormula](#page-78-0).

ARElement

1

«atpVariation» + value: Numerical

+swSystemconstantValue 0..\*

+desc 0..1

> +sdg 0..1

ARElement AtpDefinition postBuild

.

that are aggregated by the [Variation-](#page-86-1)

is used in the condition of one or more [Varia-](#page-86-1)

+ gid: NameToken

PostBuildVariantCriterion

<span id="page-61-0"></span>SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

**Figure 6.4: Variation Point**

The algorithm to find out which variation points are affected by a single [FMFea-](#page-56-3)

<span id="page-61-1"></span>**[TPS\_FMDT\_00025] Set of** *affected variation points* **for a [FMFeatureMapElement](#page-56-3)**

2. Let S = {s1, s2, . . . , sn} the set of [SwSystemconstantValueSet](#page-59-3) elements ag-

3. Each [SwSystemconstantValueSet](#page-59-3) s<sup>i</sup> aggregates a number of [SwSystem](#page-86-0)[constValue](#page-86-0) elements in the role [swSystemconstantValue](#page-59-5), which in turn refer to a single [SwSystemconst](#page-85-0) element in the role [swSystemconst](#page-86-2). Let SC<sup>i</sup>

[tionPoint](#page-86-1)s. More precisely, the [SwSystemconst](#page-85-0)s are referenced from the

[Point](#page-86-1) in the role [swSyscond](#page-87-0). Let V<sup>i</sup> be the set of these variation points for

<span id="page-61-2"></span><sup>2</sup>[ConditionByFormula](#page-78-0) elements are expressions which use [SwSystemconst](#page-85-0) elements as vari-

62 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

gregated by e in the role [swSystemconstantValueSet](#page-56-7).

be the set of these [SwSystemconst](#page-85-0) elements for each s<sup>i</sup>

PostBuildVariantCondition

«atpVariation» + value: Integer

+matchingCriterion 1

+postBuildVariantCondition 0..\*

- 

VariationPoint

«atpIdentityContributor» + shortLabel: Identifier [0..1]

+swSyscond 0..1

SwSystemconstDependentFormula ConditionByFormula + bindingTime: BindingTimeEnum

> «atpMixed» DocumentationBlock

> > +introduction 0..1

*Upstream requirements:* [RS\\_FMDT\\_00010](#page-75-10)

4. Each [SwSystemconst](#page-85-0) in SC<sup>i</sup>

all elements in SC<sup>i</sup>

[ConditionByFormula](#page-78-0) elements[2](#page-61-2)

.

1. Let e be a [FMFeatureMapElement](#page-56-3).

d

ables.

BlueprintGenerator + expression: VerbatimString [0..1]

+blueprintCondition 0..1

+formalBlueprintGenerator 0..1

[tureMapElement](#page-56-3) is outlined in [\[TPS\\_FMDT\\_00025\]](#page-61-1).

AUTOSAR FO R24-11

«enumeration» BindingTimeEnum literals systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum literals blueprintDerivationTime

MultiLanguageOverviewParagraph

Sdg

.

i

V<sup>i</sup> ∪ [ j V 0 j

5. Let P = {p1, p2, . . . , pm} be the set of [PostBuildVariantCriterionValue-](#page-59-2)[Set](#page-59-2) elements aggregated by e in the role [postBuildVariantCriterionVa-](#page-56-8)

6. Each [PostBuildVariantCriterionValueSet](#page-59-2) p<sup>j</sup> aggregates a number of [PostBuildVariantCriterionValue](#page-83-1) elements in the role [postBuildVari](#page-59-6)[antCriterionValue](#page-59-6), which in turn refer to a [PostBuildVariantCrite](#page-82-3)[rion](#page-82-3) in the role [variantCriterion](#page-83-2). Let P C<sup>j</sup> be the set of [PostBuildVari-](#page-82-3)

7. Each [PostBuildVariantCriterion](#page-82-3) element is used in a variation point. More precisely, a [VariationPoint](#page-86-1) aggregates a [PostBuildVariantCon](#page-82-2)[dition](#page-82-2) which in turn references a [PostBuildVariantCriterion](#page-82-3). Let V

The *affected variation points* for the [FMFeatureMapElement](#page-56-3) e is now defined as fol-

With [\[TPS\\_FMDT\\_00025\]](#page-61-1) in place, we can now collect the affected variation points for

2. Let C be the set of [FMFeatureMapElement](#page-56-3) elements that aggregate a [FM-](#page-58-1)[FeatureMapCondition](#page-58-1) in the role [fmCond](#page-58-2) whose aggregated [FMFormula-](#page-64-2)

3. Let A be the set of [FMFeatureMapElement](#page-56-3) elements that aggregate a [FM-](#page-59-1)[FeatureMapAssertion](#page-59-1) in the role [fmSyscond](#page-59-4) whose aggregated [FMCondi-](#page-67-2)

affected variation points(f) = affected variation points(C)∪affected variation points(A)

63 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-62-0"></span>**[TPS\_FMDT\_00038] Definition of** *Affected Variation Points* **for a [FMFeature](#page-23-1)**

affected variation points(e) = [

the set of these variation points for all elements in P C<sup>j</sup>

[ByFeaturesAndAttributes](#page-64-2) element refers to f.

[tionByFeaturesAndSwSystemconsts](#page-67-2) element refers to f.

[lueSet](#page-56-8).

lows:

c

d

c

a [FMFeature](#page-23-1).

[antCriterion](#page-82-3) elements.

*Upstream requirements:* [RS\\_FMDT\\_00010](#page-75-10)

1. Let f be a [FMFeature](#page-23-1).

AUTOSAR FO R24-11

0 <sup>j</sup> be

<span id="page-63-0"></span>**7 Common Concepts**

custom identifier, to the feature model.

• [FMFeatureSelectionSet](#page-46-2)

• [FMFeatureRestriction](#page-32-2)

• [FMFeatureMapCondition](#page-58-1)

• [FMFeatureMapAssertion](#page-59-1)

• [FMFeatureRelation](#page-35-0)

• [FMAttributeDef](#page-26-0)

it.

class [ARElement](#page-76-2):

• [FMFeature](#page-23-1)

• [FMFeatureMap](#page-56-2)

• [FMFeatureModel](#page-19-2)

<span id="page-63-1"></span>**7.1 Special Data in Context of Feature Models**

<span id="page-63-2"></span>**[TPS\_FMDT\_00033] Special data for feature models**

*Upstream requirements:* [RS\\_FMDT\\_00001,](#page-74-5) [RS\\_FMDT\\_00012,](#page-75-0) [RS\\_FMDT\\_00013](#page-75-11)

The following classes are based on the abstract class [Identifiable](#page-80-0):

the feature model into the AUTOSAR model to add its own data.c

Usually, a feature model is maintained in an external system, and the AUTOSAR representation of a feature model is an export of that model. In order to maintain the relationship with the external model (or with other systems that might interact with the feature model), it is usually necessary to add application specific data, for example a

dSeveral of the major classes in the feature model concept are based on the abstract

These classes aggregate [AdminData](#page-77-0)in the role [adminData](#page-80-2), which aggregates a [Sdg](#page-84-2) (special data group) in the role [sdg](#page-78-1). [Sdg](#page-84-2) is a container that is designed to hold proprietary, application specific data that may be used by the application that exports

Obviously, this also means that the data that is contained in the [Sdg](#page-84-2) is not suited for exchange between arbitrary parties, but only between those who know how to interpret

64 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

+attributeDef 0..\*

SwSystemconst

<span id="page-64-2"></span>Attributes may refer to attributes of FMFeatures.

Attributes may refer to FMFeatures.

FMAttributeDef

+ defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

<span id="page-64-0"></span>**7.2 Formulas that use Features**

«atpMixedString» FormulaExpression

<span id="page-64-1"></span>**7.2.1 [FMFormulaByFeaturesAndAttributes](#page-64-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-79-0) Subclasses* [FMConditionByFeaturesAndAttributes](#page-65-1)

*Class* «atpMixedString» *FMFormulaByFeaturesAndAttributes* (abstract)

FMFormulaByFeaturesAndSwSystemconsts

FMConditionByFeaturesAndSwSystemconsts

FMFormulaByFeaturesAndAttributes

SwSystemconstDependentFormula ARElement

{subsets atpReference}

{subsets atpReference}

{subsets atpReference}

{subsets atpStringReference}

**Figure 7.1: Formulas used in Feature Modeling**

*Note* An expression that has the syntax of the AUTOSAR formula language but uses only references to

<span id="page-64-3"></span>attribute [FMAttributeDef](#page-26-0) 0..1 ref An expression of type FMFormulaByFeaturesAnd

<span id="page-64-4"></span>feature [FMFeature](#page-23-1) 0..1 ref An expression of type FMFormulaByFeaturesAnd

**Table 7.1: FMFormulaByFeaturesAndAttributes**

65 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features or feature attributes (not system constants) as operands.

+syscString 0..1

> +sysc 0..1

+attribute 0..1 {subsets atpReference}

> +feature 0..1

> +feature 0..1

FMConditionByFeaturesAndAttributes

AUTOSAR FO R24-11

ARElement

AtpDefinition

Identifiable

<span id="page-65-3"></span>**[constr\_3665] Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-64-2).[at-](#page-64-3)**

dFor each [FMFormulaByFeaturesAndAttributes](#page-64-2) the reference in the role [at-](#page-64-3)

<span id="page-65-4"></span>**[constr\_3666] Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-64-2).[feature](#page-64-4)**

dFor each [FMFormulaByFeaturesAndAttributes](#page-64-2) the reference in the role [fea-](#page-64-4)

The class [FMFormulaByFeaturesAndAttributes](#page-64-2) defines expressions that employ the same structure as the standard AUTOSAR formula language (see [\[1\]](#page-7-0)), but use

This is expressed by the abstract class [FMFormulaByFeaturesAndAttributes](#page-64-2), which is based on [FormulaExpression](#page-79-0) but restricts formulas so that they can only

<span id="page-65-2"></span>**[constr\_5011] [FMFormulaByFeaturesAndAttributes](#page-64-2) can refer to [FMFeature](#page-23-1)s**

dA formula of class [FMFormulaByFeaturesAndAttributes](#page-64-2) is an expression that can use [FMFeature](#page-23-1)s and [FMAttributeDef](#page-26-0)s, but is not allowed to use [SwSystem-](#page-85-0)

System constants are not allowed in this class of formulas because system constants are considered part of the implementation, whereas features (and feature attributes)

*Note* A boolean expression that has the syntax of the AUTOSAR formula language but uses only references to

<span id="page-65-1"></span>5

66 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Aggregated by* [FMFeatureMapCondition.](#page-58-1)[fmCond,](#page-58-2) [FMFeatureRelation](#page-35-0)[.restriction,](#page-35-3) [FMFeatureRestriction](#page-32-2)[.restriction](#page-33-1)

features or feature attributes (not system constants) as operands.

refer to [FMFeature](#page-23-1)s and [FMAttributeDef](#page-26-0)s, but not to [SwSystemconst](#page-85-0)s.

features and feature attributes instead of system constants.

**and [FMAttributeDef](#page-26-0)s, but not to system constants**

<span id="page-65-0"></span>**7.2.2 [FMConditionByFeaturesAndAttributes](#page-65-1)**

*Class* «atpMixedString» **FMConditionByFeaturesAndAttributes**

*Base ARObject*, *[FMFormulaByFeaturesAndAttributes](#page-64-2)*, *[FormulaExpression](#page-79-0)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

**[tribute](#page-64-3)**

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

*Imposition time:* [IT\\_FeatMod](#page-74-6)

abstract from the implementation.

[const](#page-85-0)s.c

[tribute](#page-64-3) shall exist.c

[ture](#page-64-4) shall exist.c

4

**Table 7.2: FMConditionByFeaturesAndAttributes**

<span id="page-66-3"></span>**[TPS\_FMDT\_00049] The result of [FMConditionByFeaturesAndAttributes](#page-65-1) is**

dThe result of a formula of class [FMConditionByFeaturesAndAttributes](#page-65-1) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted as *true*. This is the same approach as used by

An element of class [FMConditionByFeaturesAndAttributes](#page-65-1) is aggregated by class [FMFeatureRestriction](#page-32-2) in the role [restriction](#page-33-1) and by class [FMFea-](#page-58-1)

*Note* An expression that has the syntax of the AUTOSAR formula language and may use references to

<span id="page-66-2"></span>feature [FMFeature](#page-23-1) 0..1 ref An expression of type FMFormulaByFeaturesAndSw

**Table 7.3: FMFormulaByFeaturesAndSwSystemconsts**

<span id="page-66-4"></span>**[constr\_3667] Multiplicity of [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1).[fea-](#page-66-2)**

dFor each [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1) the reference in the role

The class [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1) uses the standard AUTOSAR formula language but extends it with features. That is, unlike [SwSystem](#page-85-2)[constDependentFormula](#page-85-2), which only allows references to [SwSystemconst](#page-85-0)s, [FM-](#page-66-1)[FormulaByFeaturesAndSwSystemconsts](#page-66-1) allows references to [SwSystemconst](#page-85-0)s

67 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-66-1"></span>Systemconsts may refer to FMFeatures.

*Class* «atpMixedString» **FMConditionByFeaturesAndAttributes**

*Upstream requirements:* [RS\\_FMDT\\_00008,](#page-75-8) [RS\\_FMDT\\_00010](#page-75-10)

<span id="page-66-0"></span>**7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1)**

features or system constants as operands. *Base ARObject*, *[FormulaExpression](#page-79-0)*, *[SwSystemconstDependentFormula](#page-85-2)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Subclasses* [FMConditionByFeaturesAndSwSystemconsts](#page-67-2) *Attribute Type Mult. Kind Note*

*Class* «atpMixedString» *FMFormulaByFeaturesAndSwSystemconsts* (abstract)

– – – – –

**interpreted as a boolean value.**

[tureMapCondition](#page-58-1) in the role [fmCond](#page-58-2).

[ConditionByFormula](#page-78-0).c

**[ture](#page-66-2)**

*Imposition time:* [IT\\_FeatMod](#page-74-6)

[feature](#page-66-2) shall exist.c

*and* [FMFeature](#page-23-1)s.

<span id="page-67-3"></span>**[TPS\_FMDT\_00048] [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1) can refer to**

dA formula of class [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1) is an expression

*Note* A boolean expression that has the syntax of the AUTOSAR formula language and may use references to

*Base ARObject*, *[FMFormulaByFeaturesAndSwSystemconsts](#page-66-1)*, *[FormulaExpression](#page-79-0)*, *[SwSystemconstDependent](#page-85-2)*

**Table 7.4: FMConditionByFeaturesAndSwSystemconsts**

<span id="page-67-4"></span>**[TPS\_FMDT\_00050] The result of [FMConditionByFeaturesAndSwSystemcon-](#page-67-2)**

dThe result of a formula of class [FMConditionByFeaturesAndSwSystemconsts](#page-67-2) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted as *true*. This is the same approach as used

An element of class [FMConditionByFeaturesAndSwSystemconsts](#page-67-2) is aggregated by [FMFeatureMapAssertion](#page-59-1) in the role [fmSyscond](#page-59-4) to define assertions for feature

An expression that uses features or feature attributes can only be evaluated in the context of a [FMFeatureSelectionSet](#page-46-2). The reason is that in order to evaluate the expression, we need to substitute values for the references to features (1 if selected and 0 otherwise) and for the references to feature attributes (the default value or the one defined in the [FMFeatureSelection](#page-42-1)). This information is only available as part

68 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-67-1"></span>**7.2.5 Evaluating Expressions that use Features and Attributes**

**features and system constants**

*[Formula](#page-85-2) Aggregated by* [FMFeatureMapAssertion](#page-59-1)[.fmSyscond](#page-59-4)

**[sts](#page-67-2) is interpreted as a boolean value.**

by [ConditionByFormula](#page-78-0).c

of a [FMFeatureSelectionSet](#page-46-2).

mappings.

*Upstream requirements:* [RS\\_FMDT\\_00008,](#page-75-8) [RS\\_FMDT\\_00010](#page-75-10)

that can use both [FMFeature](#page-23-1)s and [SwSystemconst](#page-85-0)s.c

<span id="page-67-0"></span>**7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-67-2)**

*Class* «atpMixedString» **FMConditionByFeaturesAndSwSystemconsts**

<span id="page-67-2"></span>features or system constants as operands.

*Upstream requirements:* [RS\\_FMDT\\_00008,](#page-75-8) [RS\\_FMDT\\_00010](#page-75-10)

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note* – – – – –

recursive feature set(Si)

that defines the *state* of f.

First, we need to extend the definition of the *feature set* of a [FMFeatureSelection-](#page-46-2)

<span id="page-68-2"></span>**[TPS\_FMDT\_00059] Definition of** *recursive feature set* **of a [FMFeatureSelec-](#page-46-2)**

dLet S be a [FMFeatureSelectionSet](#page-46-2) that refers to [FMFeatureSelectionSet](#page-46-2)s

Next, we define the [state](#page-42-2) of a [FMFeature](#page-23-1) in a [FMFeatureSelectionSet](#page-46-2). Again,

<span id="page-68-0"></span>**[TPS\_FMDT\_00058] Definition of** *state* **of a [FMFeature](#page-23-1) in a [FMFeatureSelec-](#page-46-2)**

dLet f be a [FMFeature](#page-23-1) and S be a [FMFeatureSelection](#page-42-1) where f is in the *recursive*

1. If f is in the *feature set* of S, let s be the [FMFeatureSelection](#page-42-1) that refers to f

2. If f is not in the *feature set* of S, let {S1, S2, . . . , Sn} be the [FMFeatureSelec](#page-46-2)[tionSet](#page-46-2)s that S refers to in the role [include](#page-46-5). Because f is in the *recursive*

Note that the second step in [\[TPS\\_FMDT\\_00058\]](#page-68-0) retrieves a consistent result (i.e., no conflicting *states* such as [selected](#page-43-5) and [deselected](#page-43-6)) because of constraint [\[con-](#page-49-1)

<span id="page-68-1"></span>**[TPS\_FMDT\_00057] Evaluating an Expression that uses Features and Attributes**

dLet S be a [FMFeatureSelectionSet](#page-46-2). To evaluate an expression that uses at-

69 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

.

this definition includes all [include](#page-46-5) and [FMFeatureSelectionSet](#page-46-2)s:

Then the *state* of f in S is the value of the attribute [state](#page-42-2) of s.

*feature set* of S. Then the *state* of f in S is defined as follows:

*feature set* of S, there shall be at least one S<sup>i</sup>

Then the *state* of f in S is the state of f in S<sup>i</sup>

*Upstream requirements:* [RS\\_FMDT\\_00008,](#page-75-8) [RS\\_FMDT\\_00010](#page-75-10)

tributes, the following steps shall be performed.

[ Si

[Set](#page-46-2) to add all features in the [include](#page-46-5) and [FMFeatureSelectionSet](#page-46-2)s:

**[tionSet](#page-46-2)**

c

c

**[tionSet](#page-46-2)**

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

*Upstream requirements:* [RS\\_FMDT\\_00003](#page-74-4)

[str\\_5003\]](#page-49-1) and constraint [\[constr\\_5025\]](#page-50-1).

in the role [feature](#page-42-5).

Then the *recursive feature set* of S is defined as

recursive feature set(S) = feature set(S) ∪

{S1, S2, . . . , Sn} in the role [include](#page-46-5).

1. Replace all reference to [SwSystemconst](#page-85-0)s by their values.

(a) f is in the *recursive feature set* of S.

3. For each reference to a [FMAttributeDef](#page-26-0),

contents of the attribute [defaultValue](#page-26-3) of a.

the value 1.

of v.

c

elements.

by the value 0.

2. For each reference to a [FMFeature](#page-23-1) f, we distinguish between two cases.

i. If the *state* of f in S is [selected](#page-43-5), then the reference to f is replaced by

ii. If the *state* of f in S is [deselected](#page-43-6), then the reference to f is replaced

iii. If the *state* of f in S is [undecided](#page-43-4), then this is considered an *error*.

(a) If S aggregates a [FMFeatureSelection](#page-42-1) s in the role [selection](#page-46-3) that aggregates an [FMAttributeValue](#page-44-0) v which refers to a in the role [defini](#page-44-1)[tion](#page-44-1), then the reference is replaced by the contents of the attribute [value](#page-44-2)

(b) Otherwise, let {S1, S2, . . . , Sn} be the [FMFeatureSelectionSet](#page-46-2)s that S refers to in the role [include](#page-46-5). Repeat the previous step recursively for all S<sup>i</sup>

(c) Otherwise, if a has a [defaultValue](#page-26-3), then the reference is replaced by the

(d) It is considered an error if none of the above steps can find a value.

Note that when we look for the value of an attribute in [\[TPS\\_FMDT\\_00057\]](#page-68-1), then do *not* look at the [state](#page-42-2) of a [FMFeatureSelection](#page-42-1). That is, [FMAttributeValue](#page-44-0) could also be taken from a [FMFeatureSelection](#page-42-1) whose [state](#page-42-2) is [deselected](#page-43-6). It is up to the party that creates the feature model, feature selection and feature mapping to

70 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

decide if this is appropriate and eventually adapt the condition appropriately.

(b) f is *not* in the *recursive feature set* of S. This is considered an *error*.

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[4\]](#page-7-3)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

71 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: [PortPrototype](#page-82-0), [PostBuildVariantCriterion](#page-82-3), [SwSystem-](#page-85-0)

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-70-0"></span>**A Glossary**

[const](#page-85-0).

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

72 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

73 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

ties have been set respectively selected. The software system has no variability

the variability of the system by assigning particular values/selections to all the

variants are characterized by variant specific property settings and / or selections. As an example, such a system property selection manifests itself in a particular

type. In other words a type may contain Prototypes that in turn are typed by "Types". Each one of these prototypes becomes an instance when this type is

model assets (blueprints)

assistance using more formal algorithms.

has the properties "receive port" and "send port"

**Value** This is a particular value assigned to a "Definition".

This is implemented using the atpVariation.

This is implemented using [EvaluatedVariantSet](#page-79-1).

anymore with respect to the binding time.

This is implemented by [VariationPoint](#page-86-1).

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

74 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by [VariationPoint](#page-86-1).

system context for the selection / setting of a concrete variant.

<span id="page-74-0"></span>**B Reference Material**

discussed in the [Table](#page-0-0) [B.1](#page-0-0)

imposition time in [Table](#page-0-0) [B.1.](#page-0-0)

<span id="page-74-2"></span>**B.2 Requirements Tracing**

listed in [Table](#page-0-0) [B.1.](#page-0-0)

ments of these.

posed.

<span id="page-74-1"></span>**B.1 Imposition Times of Constraints**

**Imposition Time Description Motivation**

**Requirement Description Satisfied by**

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

Some imposition times "include" other imposition times, an example for this relation is

The imposition times that are considered applicable in the scope of this document[1](#page-74-8) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

IT\_FeatMod Feature Model is completed This imposition time denotes the step in the workflow, where the

<span id="page-74-6"></span>**Table B.1: Imposition Times of constraints in this document**

The following table references the requirements specified in [\[5\]](#page-7-4) and links to the fulfill-

<span id="page-74-5"></span>**[RS\_FMDT\_00001]** Support Product Lines [\[TPS\\_FMDT\\_00004\]](#page-14-0) [\[TPS\\_FMDT\\_00005\]](#page-14-1)

<span id="page-74-3"></span>**[RS\_FMDT\_00002]** Features [\[TPS\\_FMDT\\_00002\]](#page-13-2) [\[TPS\\_FMDT\\_00024\]](#page-25-3)

<span id="page-74-4"></span>**[RS\_FMDT\_00003]** Feature Selection [\[TPS\\_FMDT\\_00003\]](#page-13-3) [\[TPS\\_FMDT\\_00009\]](#page-47-2)

<span id="page-74-7"></span>**[RS\_FMDT\_00004]** Features should have names [\[TPS\\_FMDT\\_00039\]](#page-24-1) [\[TPS\\_FMDT\\_00040\]](#page-24-2)

5

<span id="page-74-8"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

75 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

feature model is about to be finished.

[\[TPS\\_FMDT\\_00043\]](#page-20-3)

[\[TPS\\_FMDT\\_00060\]](#page-40-1)

[\[TPS\\_FMDT\\_00006\]](#page-14-2) [\[TPS\\_FMDT\\_00007\]](#page-15-2) [\[TPS\\_FMDT\\_00008\]](#page-15-3) [\[TPS\\_FMDT\\_00033\]](#page-63-2)

[\[TPS\\_FMDT\\_00035\]](#page-21-1) [\[TPS\\_FMDT\\_00036\]](#page-22-1) [\[TPS\\_FMDT\\_00042\]](#page-23-8) [\[TPS\\_FMDT\\_00054\]](#page-25-2) [\[TPS\\_FMDT\\_00055\]](#page-45-2) [\[TPS\\_FMDT\\_00056\]](#page-46-6)

[\[TPS\\_FMDT\\_00030\]](#page-52-1) [\[TPS\\_FMDT\\_00032\]](#page-48-2) [\[TPS\\_FMDT\\_00058\]](#page-68-0) [\[TPS\\_FMDT\\_00059\]](#page-68-2)

[\[TPS\\_FMDT\\_00052\]](#page-36-3) [\[TPS\\_FMDT\\_00061\]](#page-37-2) [\[TPS\\_FMDT\\_00062\]](#page-34-2) [\[TPS\\_FMDT\\_00063\]](#page-34-3)

[\[TPS\\_FMDT\\_00034\]](#page-28-3) [\[TPS\\_FMDT\\_00036\]](#page-22-1)

[\[TPS\\_FMDT\\_00017\]](#page-29-4) [\[TPS\\_FMDT\\_00018\]](#page-30-2)

[\[TPS\\_FMDT\\_00021\]](#page-36-4) [\[TPS\\_FMDT\\_00023\]](#page-36-2) [\[TPS\\_FMDT\\_00030\]](#page-52-1) [\[TPS\\_FMDT\\_00044\]](#page-38-2) [\[TPS\\_FMDT\\_00045\]](#page-33-2) [\[TPS\\_FMDT\\_00048\]](#page-67-3) [\[TPS\\_FMDT\\_00049\]](#page-66-3) [\[TPS\\_FMDT\\_00050\]](#page-67-4)

[\[TPS\\_FMDT\\_00025\]](#page-61-1) [\[TPS\\_FMDT\\_00037\]](#page-58-3) [\[TPS\\_FMDT\\_00038\]](#page-62-0) [\[TPS\\_FMDT\\_00048\]](#page-67-3) [\[TPS\\_FMDT\\_00049\]](#page-66-3) [\[TPS\\_FMDT\\_00050\]](#page-67-4)

[\[TPS\\_FMDT\\_00033\]](#page-63-2) [\[TPS\\_FMDT\\_00064\]](#page-12-0)

[\[TPS\\_FMDT\\_00041\]](#page-27-6)

[\[TPS\\_FMDT\\_00046\]](#page-30-1)

[\[TPS\\_FMDT\\_00057\]](#page-68-1)

[\[TPS\\_FMDT\\_00057\]](#page-68-1)

[\[TPS\\_FMDT\\_00033\]](#page-63-2)

[\[TPS\\_FMDT\\_00055\]](#page-45-2)

4

<span id="page-75-3"></span>**[RS\_FMDT\_00005]** Feature Decomposition [\[TPS\\_FMDT\\_00014\]](#page-28-4) [\[TPS\\_FMDT\\_00030\]](#page-52-1)

<span id="page-75-6"></span>**[RS\_FMDT\_00006]** Characteristics of Subfeatures [\[TPS\\_FMDT\\_00015\]](#page-29-2) [\[TPS\\_FMDT\\_00016\]](#page-29-3)

<span id="page-75-8"></span>**[RS\_FMDT\_00008]** Relationships between features [\[TPS\\_FMDT\\_00019\]](#page-37-3) [\[TPS\\_FMDT\\_00020\]](#page-35-4)

<span id="page-75-5"></span>**[RS\_FMDT\_00009]** Attributes for features [\[TPS\\_FMDT\\_00051\]](#page-26-4) [\[TPS\\_FMDT\\_00053\]](#page-44-3)

<span id="page-75-1"></span>**[RS\_FMDT\_00014]** Feature Models are optional [\[TPS\\_FMDT\\_00001\]](#page-20-4) [\[TPS\\_FMDT\\_00013\]](#page-20-5)

**Table B.2: Requirements Tracing**

76 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Requirement Description Satisfied by**

<span id="page-75-7"></span>**[RS\_FMDT\_00007]** Multiplicity of Features [\[TPS\\_FMDT\\_00012\]](#page-31-2)

<span id="page-75-2"></span>**[RS\_FMDT\_00011]** Feature Model should be splitable [\[TPS\\_FMDT\\_00047\]](#page-21-2)

<span id="page-75-4"></span>**[RS\_FMDT\_00015]** Features may Specify Binding Times [\[TPS\\_FMDT\\_00054\]](#page-25-2)

<span id="page-75-10"></span>**[RS\_FMDT\_00010]** Integration with AUTOSAR variant handling

<span id="page-75-0"></span>**[RS\_FMDT\_00012]** Distributed maintenance of Feature Models

<span id="page-75-9"></span>**[RS\_FMDT\_00016]** Feature Selections may Specify

Methodology

Binding Times

<span id="page-75-11"></span>**[RS\_FMDT\_00013]** Integration in AUTOSAR

<span id="page-76-0"></span>**C Mentioned Class Tables**

<span id="page-76-2"></span>packages of course).

*PackageElement*, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-76-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class* **AUTOSAR**

*Base ARObject*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *PackageableElement*, *[Referrable](#page-84-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicabilityInfoSet, *AutosarData*

**Table C.1: ARElement**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

<span id="page-76-3"></span>adminData [AdminData](#page-77-0) 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

5

77 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=30

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

atp.Splitkey=adminData xml.sequenceOffset=10

*Type*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, ClientId DefinitionSet, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmp Props, EthTcpIpProps, [EvaluatedVariantSet,](#page-79-1) [FMFeature,](#page-23-1) [FMFeatureMap,](#page-56-2) [FMFeatureModel,](#page-19-2) [FMFeature](#page-46-2) [SelectionSet,](#page-46-2) FirewallRule, GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722 TpConnection*, IPSecConfigProps, *IdsCommonElement*, IdsDesign, ImpositionTimeDefinitionGroup, InterpolationRoutineMappingSet, KeywordSet, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAnd TraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMapping Set, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, PortPrototype Blueprint, [PostBuildVariantCriterion,](#page-82-3) [PostBuildVariantCriterionValueSet,](#page-59-2) [PredefinedVariant,](#page-83-0) Rapid PrototypingScenario, SdgDef, *SecureComProps*, SignalServiceTranslationPropsSet, SomeipSdClient EventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTiming Config, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponentType*, Sw RecordLayout, [SwSystemconst,](#page-85-0) [SwSystemconstantValueSet,](#page-59-3) System, SystemSignal, SystemSignal Group, *TimingExtension*, TlvDataIdDefinitionSet, TransformationPropsSet, Unit, UnitGroup, *Uploadable*

*Class ARElement* (abstract)

intended for example to represent disclaimers and legal

Note that information about previous revisions can also be logged here. The entries shall be sorted descendant by date in order to reflect the history. Therefore the most recent entry representing the current version is denoted

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages are derived from. In particular in case of inconsistencies, the information in

4

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table C.2: AUTOSAR**

*Note* AdminData represents the ability to express administrative information and custom extensions for an

information can be given in general as well as related to a particular company.

file. There are basically the following kinds of meta-data

Beside that a custom extension of model-data is possible by

• The language and/or used languages.

• Document meta-data specific for a company

*Aggregated by* [AUTOSAR](#page-76-1)[.adminData,](#page-76-3) *Describable*.adminData, *[Identifiable](#page-80-0)*[.adminData](#page-80-2)

*Attribute Type Mult. Kind Note*

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

<span id="page-77-0"></span>element. This administration information is to be treated as meta-data such as revision id or state of the

• Revision information covering e.g. revision number, state, release date, changes. Note that this

DocRevision \* aggr This allows to denote information about the current

first. **Tags:**

language LEnum 0..1 attr This attribute specifies the master language of the

5

78 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

revision of the object.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=50 xml.typeElement=false xml.typeWrapperElement=false

the master language is priority. **Tags:** xml.sequenceOffset=20

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:** xml.sequenceOffset=20

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

*Class* **AUTOSAR**

*Class* **AdminData**

*Base ARObject*

docRevision (ordered)

*Package* M2::MSR::AsamHdo::AdminData

• Special data

fileInfo Comment

represented by the standard model. It can be utilized to

in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlain Text. The content of each entry can be used for illustration of the language. The used language itself depends on the language attribute in the entry.

may be evaluated at earliest. At this point in time all referenced system constants shall have a value.

**Tags:** xml.attribute=true

keep e.g. tool specific data. **Stereotypes:** atpSplitable

<span id="page-78-0"></span>**Tags:** xml.sequenceOffset=30

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

atp.Splitkey=sdg.sdgCaption.shortName

4

**Tags:**

<span id="page-78-1"></span>sdg [Sdg](#page-84-2) \* aggr This property allows to keep special data which is not

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

**Table C.3: AdminData**

*Note* This class represents a condition which is computed based on system constants according to the specified expression. The expected result is considered as boolean value.

bindingTime BindingTimeEnum 1 attr This attribute specifies the point in time when condition

**Table C.4: ConditionByFormula**

79 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Class* **AdminData**

*Class* «atpMixedString» **ConditionByFormula**

• "0" represents "false";

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• a value other than zero is considered "true" *Base ARObject*, *[FormulaExpression](#page-79-0)*, *[SwSystemconstDependentFormula](#page-85-2) Aggregated by* [VariationPoint](#page-86-1)[.swSyscond,](#page-87-0) VariationPointProxy.conditionAccess

The result of the expression is interpreted as a condition.

values are predefined: "APPROVED" and "REJECTED":

Further values can be approved on a per-company basis; within AUTOSAR only "APPROVED" and "REJECTED"

context of the EvaluatedVariants. The approvalStatus applies to this element (and all of its descendants). In other words, the referenced elements are those that were considered when the predefined variant was evaluated.

was evaluated. LowerMultiplicity is set to 0 to support a

• Approved variants are known to work. • Rejected variants are known NOT to work.

should be recognized.

<span id="page-79-0"></span>stepwise approach.

CollectableElement \* ref This represents a particular element which is evaluated in

[PredefinedVariant](#page-83-0) \* ref This metaclass represents one particular variant which

order to be specialized into particular use cases. For each use case the referable objects might be

value.

[Referrable](#page-84-0) \* ref The referable object shall yield a string value.

**Table C.6: FormulaExpression**

80 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

**Table C.5: EvaluatedVariantSet**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, *[FMFormulaByFeaturesAndAttributes](#page-64-2)*, *[SwSystemconstDependentFormula](#page-85-2)*, TDEvent

atpReference [Referrable](#page-84-0) \* ref The referable object shall yield a numerical / boolean

*Class* **EvaluatedVariantSet**

<span id="page-79-1"></span>particular variants.

EvaluatedVariantSets.

*Element*, *[Referrable](#page-84-0)*

*Aggregated by* ARPackage.element

evaluated Element

evaluated Variant

atpString Reference

*Base ARObject*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

valid for the given evaluatedVariants.

*Attribute Type Mult. Kind Note*

*Class* «atpMixedString» *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

OccurrenceExpressionFormula, TimingConditionFormula

be used as an intermediate headline in the table column.

**Tags:** atp.recommendedPackage=EvaluatedVariantSets

*Note* This meta class represents the ability to express if a set of ARElements is able to support one or more

SystemconstantValue resp. postbuildVariantCriterionValue represents one entry.

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

approvalStatus NameToken 1 attr Defines the approval status of a predefined variant. Two

In other words, for a given set of evaluatedElements this meta class represents a table of evaluated variants, where each PredefinedVariant represents one column. In this column each descendant sw

In a graphical representation each swSystemconstantValueSet / postBuildVariantCriterionValueSet could

If the approvalStatus is "APPROVED" it expresses that the collection of CollectableElements is known be

Note that the EvaluatedVariantSet is a CollectableElement. This allows to establish a hierarchy of

*Class Identifiable* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

<span id="page-80-2"></span>adminData [AdminData](#page-77-0) 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-80-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

81 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-80-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoService Mapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, DataTransformation, DdsCp Domain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, [FMAttributeDef,](#page-26-0) [FMFeatureMap](#page-59-1) [Assertion,](#page-59-1) [FMFeatureMapCondition,](#page-58-1) [FMFeatureMapElement,](#page-56-3) [FMFeatureRelation,](#page-35-0) [FMFeatureRestriction,](#page-32-2) [FMFeatureSelection,](#page-42-1) FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteral Def, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggering Point, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKay Participant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitch Point, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ResourceConsumption, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronousTrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

<span id="page-81-2"></span>introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-81-0"></span>**Table C.7: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table C.8: MultilanguageReferrable**

82 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-80-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

uuid String 0..1 attr The purpose of this attribute is to provide a globally

<span id="page-81-3"></span>*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-84-0)*

<span id="page-81-1"></span>longName MultilanguageLong Name

<span id="page-82-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

<span id="page-82-1"></span>**Table C.9: PortPrototype**

*Note* This is a positive integer which can be denoted in decimal, binary, octal and hexadecimal. The value is

<span id="page-82-2"></span>**Table C.10: PositiveInteger**

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

variation point. If multiple criterion/value pairs are specified, they shall all match to bind the variation

criterion.

1 ref This is the criterion which needs to match the value in

**Stereotypes:** atpVariation

order to make the PostbuildVariantCondition to be true.

**Tags:** vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=0|[\+]?[1-9][0-9]\*|0[xX][0-9a-fA-F]+|0[bB][0-1]+|0[0-7]+

*Aggregated by* [VariationPoint](#page-86-1)[.postBuildVariantCondition,](#page-86-3) VariationPointProxy.postBuildVariantCondition

value Integer 1 attr This is the particular value of the post-build variant

*Base [ARElement](#page-76-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*,

5

83 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-82-3"></span>**Table C.11: PostBuildVariantCondition**

*Class PortPrototype* (abstract)

*Primitive* **PositiveInteger**

**Tags:**

*Class* **PostBuildVariantCondition**

point.

*Base ARObject*

matching Criterion

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

between 0 and 4294967295.

xml.xsd.type=string

xml.xsd.customType=POSITIVE-INTEGER

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

In other words binding can be represented by (criterion1 == value1) && (condition2 == value2) ...

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

*PackageableElement*, *[Referrable](#page-84-0)*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

[PostBuildVariant](#page-82-3) [Criterion](#page-82-3)

*Class* **PostBuildVariantCriterion**

*Aggregated by* ARPackage.element

<span id="page-83-1"></span>variant criterion serving as an enumerator.

4

compuMethod CompuMethod 1 ref The compuMethod specifies the possible values for the

**Table C.12: PostBuildVariantCriterion**

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

annotation Annotation \* aggr This provides the ability to add information why the value

<span id="page-83-0"></span>**Table C.13: PostBuildVariantCriterionValue**

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and

build variant criterion value sets plus the value sets of the included variants.

*Base [ARElement](#page-76-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *Packageable*

includedVariant [PredefinedVariant](#page-83-0) \* ref The associated variants are considered part of this

**Table C.14: PredefinedVariant**

84 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

value Integer 1 attr This is the particular value of the post-build variant

variation point. If multiple criterion/value pairs are specified, they all shall match to bind the variation

is set like it is.

criterion.

is specified.

post-build variant criterion values aggregated within all referenced system constant value sets and post

**Tags:**

**Tags:** xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

vh.latestBindingTime=preCompileTime

1 ref This association selects the variant criterion whose value

PredefinedVariant. This means the settings of the included variants are included in the settings of the referencing PredefinedVariant. Nevertheless the included variants might be included in several predefined variants.

\* ref This is the postBuildVariantCriterionValueSet contributing

\* ref This ist the set of Systemconstant Values contributing to

to the predefinded variant.

the predefined variant.

*Class* **PostBuildVariantCriterion**

*Class* **PostBuildVariantCriterionValue**

point.

*Base ARObject*

variantCriterion [PostBuildVariant](#page-82-3)

*Class* **PredefinedVariant**

*Aggregated by* ARPackage.element

postBuildVariant CriterionValue

Systemconstant ValueSet

Set

sw

<span id="page-83-2"></span>[Criterion](#page-82-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Aggregated by* [PostBuildVariantCriterionValueSet.](#page-59-2)[postBuildVariantCriterionValue](#page-59-6)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Element*, *[Referrable](#page-84-0)*

[PostBuildVariant](#page-59-2) [CriterionValueSet](#page-59-2)

[SwSystemconstant](#page-59-3)

[ValueSet](#page-59-3)

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PredefinedVariants

*Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

Identifiable to the sdg. By this, a shortName etc. can be

same as the name of an XML - element.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=20

**Tags:** xml.attribute=true

assigned to the Sdg.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **Sdg**

*Base ARObject*

sdgContents Type

*Package* M2::MSR::AsamHdo::SpecialData

<span id="page-84-2"></span>explicitly modeled in the meta-model.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-84-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

<span id="page-84-0"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *[MultilanguageReferrable](#page-81-0)*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table C.15: Referrable**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not

moderately since all elements should be defined in the meta-model.

InfoComment.sdg, RptHook.sdg, SdgContents.sdg, [VariationPoint.](#page-86-1)[sdg](#page-87-1)

Caption is available, it is possible to establish a reference to the sdg structure.

*Aggregated by* [AdminData](#page-77-0)[.sdg,](#page-78-1) BuildActionEnvironment.sdg, BuildActionInvocator.sdg, BuildActionIoElement.sdg, File

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

sdgCaption SdgCaption 0..1 aggr This aggregation allows to assign the properties of

SdgContents 0..1 aggr This is the content of the Sdg.

**Table C.16: Sdg**

85 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Sdg can have various contents as defined by sdgContentsType. Special Data should only be used

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdg

**Stereotypes:** isOfType

*Class* **SwComponentPrototype**

*Class* **SwSystemconst**

point.

*Aggregated by* ARPackage.element

swDataDef Props

constants.

*Base ARObject*, *[FormulaExpression](#page-79-0)*

*[Systemconsts](#page-66-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type SwComponentType 0..1 tref Type of the instance.

**Tags:** atp.recommendedPackage=SwSystemconsts

*Class* «atpMixedString» *SwSystemconstDependentFormula* (abstract) *Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class represents an expression depending on system constants.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*, *[Referrable](#page-84-0)*

<span id="page-85-1"></span><span id="page-85-0"></span>**Table C.17: SwComponentPrototype**

*Note* This element defines a system constant which serves an input to select a particular variation point. In

*Base [ARElement](#page-76-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[MultilanguageReferrable](#page-81-0)*,

particular a system constant serves as an operand of the binding function (swSyscond) in a Variation

Note that the binding process can only happen if a value was assigned to to the referenced system

SwDataDefProps 0..1 aggr This denotes the data definition properties of the system

**Tags:**

**Table C.18: SwSystemconst**

*Subclasses AttributeValueVariationPoint*, BlueprintFormula, [ConditionByFormula,](#page-78-0) *[FMFormulaByFeaturesAndSw](#page-66-1)*

sysc [SwSystemconst](#page-85-0) 0..1 ref This refers to a system constant. The internal (coded)

syscString [SwSystemconst](#page-85-0) 0..1 ref syscString indicates that the referenced system constant

**Table C.19: SwSystemconstDependentFormula**

86 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

values by a compu method. **Stereotypes:** atpSplitable

<span id="page-85-2"></span>atp.Splitkey=swDataDefProps xml.sequenceOffset=40

constant. This supports to express the limits and optionally a conversion within the internal to physical

value of the system constant shall be used.

shall be evaluated as a string according to

**Tags:** xml.sequenceOffset=50

[TPS\_SWCT\_01431].

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::SystemConstant

*PackageableElement*, *[Referrable](#page-84-0)*

*Attribute Type Mult. Kind Note*

specified as Numerical. Further restrictions may apply by

The value attribute defines the internal value of the Sw Systemconst as it is processed in the Formula Language.

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

Note that variationPoints are not allowed within a

*Class* **SwSystemconstValue**

*Base ARObject*

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

> [PostBuildVariant](#page-82-2) [Condition](#page-82-2)

blueprint Condition

formalBlueprint Generator

<span id="page-86-3"></span>postBuildVariant Condition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This meta-class assigns a particular value to a system constant.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

annotation Annotation \* aggr This provides the ability to add information why the value

<span id="page-86-2"></span>swSystemconst [SwSystemconst](#page-85-0) 1 ref This is the system constant to which the value applies.

value Numerical 1 attr This is the particular value of a system constant. It is

<span id="page-86-1"></span>**Table C.20: SwSystemconstValue**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

<span id="page-86-0"></span>is set like it is.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Stereotypes:** atpVariation

xml.sequenceOffset=20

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

87 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Tags:** xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

**Tags:** xml.sequenceOffset=40

the definition of the system constant.

vh.latestBindingTime=preCompileTime

*Aggregated by* [SwSystemconstantValueSet](#page-59-3)[.swSystemconstantValue](#page-59-5) *Attribute Type Mult. Kind Note*

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the multiplicity is 0..1 in order to support

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:** xml.sequenceOffset=30

4

<span id="page-87-1"></span>sdg [Sdg](#page-84-2) 0..1 aggr An optional special data group is attached to every

shortLabel Identifier 0..1 attr This provides a name to the particular variation point to

<span id="page-87-0"></span>swSyscond [ConditionByFormula](#page-78-0) 0..1 aggr This condition acts as Binding Function for the Variation

**Table C.21: VariationPoint**

88 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Class* **VariationPoint**

<span id="page-88-0"></span>**D Constraint History**

<span id="page-88-2"></span>**D.1.1 Added Constraints R4.1.1**

**Id Heading**

<span id="page-88-1"></span>**D.1 Change History for AUTOSAR R4.1.1**

[position](#page-27-1)

[feature](#page-20-1)

tree.

<span id="page-88-3"></span>**D.1.2 Changed Constraints R4.1.1**

<span id="page-88-4"></span>**D.1.3 Deleted Constraints R4.1.1**

none

none

[\[constr\\_5001\]](#page-35-2) [FMFeatureRelation](#page-35-0) shall not establish self-references

[\[constr\\_5008\]](#page-22-2) If present, the root feature shall be part of the feature model

model, but only once.

gory MULTIPLEFEATURE

ated [FMFeatureModel](#page-19-2) [\[constr\\_5024\]](#page-48-1) [FMFeatureSelectionSet](#page-46-2) shall not include itself

[\[constr\\_5028\]](#page-45-3) Only one [FMAttributeValue](#page-44-0) per [FMAttributeDef](#page-26-0)

[tributeValue](#page-44-0)

[\[constr\\_5002\]](#page-48-3) [FMFeatureSelectionSet](#page-46-2) shall not have cycles in the [include](#page-46-5) relation [\[constr\\_5003\]](#page-49-1) [FMFeatureSelectionSet](#page-46-2) shall not overwrite the state of included features [\[constr\\_5005\]](#page-28-2) [FMFeature](#page-23-1) shall not be referenced from more than one [FMFeatureDecom-](#page-27-1)

[\[constr\\_5007\]](#page-21-3) [FMFeature](#page-23-1) shall only be referenced from one [FMFeatureModel](#page-19-2) in the role

[\[constr\\_5009\]](#page-22-3) Root feature shall be present if and only if the feature model is not empty [\[constr\\_5010\]](#page-31-1) [FMFeatureDecomposition](#page-27-1) may refer to a root feature of another feature

[\[constr\\_5011\]](#page-65-2) [FMFormulaByFeaturesAndAttributes](#page-64-2) can refer to [FMFeature](#page-23-1)s and [FMAttributeDef](#page-26-0)s, but not to system constants [\[constr\\_5013\]](#page-31-3) Attributes [min](#page-27-4) and [max](#page-27-5) of [FMFeatureDecomposition](#page-27-1) reserved for cate-

[\[constr\\_5022\]](#page-29-1) The root feature of a [FMFeatureModel](#page-19-2) refers to the root of the underlying

[\[constr\\_5023\]](#page-47-1) [FMFeatureSelectionSet](#page-46-2) may only refer to [FMFeature](#page-23-1)s from the associ-

[\[constr\\_5027\]](#page-44-4) Semantics of attributes [max](#page-26-1) and [min](#page-26-2) of [FMAttributeDef](#page-26-0) in class [FMAt-](#page-44-0)

**Table D.1: changed Constraints in 4.1.1**

89 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[constr\\_5018\]](#page-47-0) [FMFeatureSelectionSet](#page-46-2) shall not include the same feature twice [\[constr\\_5019\]](#page-21-4) [FMFeatureModel](#page-19-2) shall not contain the same [FMFeature](#page-23-1) twice [\[constr\\_5020\]](#page-21-0) Every [FMFeature](#page-23-1) shall be contained in a [FMFeatureModel](#page-19-2) [\[constr\\_5021\]](#page-28-1) The underlying graph of a feature model shall be a tree.

[\[constr\\_5025\]](#page-50-1) Multiple [include](#page-46-5) in [FMFeatureSelectionSet](#page-46-2) shall be consistent [\[constr\\_5026\]](#page-26-5) Semantics of attributes [max](#page-26-1) and [min](#page-26-2) in class [FMAttributeDef](#page-26-0)

<span id="page-89-0"></span>**D.1.4 Added Traceables R4.1.1**

[\[TPS\\_FMDT\\_00001\]](#page-20-4) Feature Models may be empty

[\[TPS\\_FMDT\\_00003\]](#page-13-3) Definition of *Feature Selection* [\[TPS\\_FMDT\\_00004\]](#page-14-0) Definition of *Feature Model* [\[TPS\\_FMDT\\_00005\]](#page-14-1) Definition of *Product Model* [\[TPS\\_FMDT\\_00006\]](#page-14-2) Definition of *Product Line Model*

[\[TPS\\_FMDT\\_00013\]](#page-20-5) Feature Models are optional

[\[TPS\\_FMDT\\_00009\]](#page-47-2) Definition of *Feature Set* of a [FMFeatureSelectionSet](#page-46-2)

[\[TPS\\_FMDT\\_00019\]](#page-37-3) Predefined values for the [category](#page-80-1) of [FMFeatureRelation](#page-35-0)

[\[TPS\\_FMDT\\_00023\]](#page-36-2) Extensibility of [category](#page-80-1) attribute of [FMFeatureRelation](#page-35-0)

[BindingTime](#page-23-3) are only a hint [\[TPS\\_FMDT\\_00025\]](#page-61-1) Set of *affected variation points* for a [FMFeatureMapElement](#page-56-3)

[\[TPS\\_FMDT\\_00034\]](#page-28-3) Definition of *Underlying Graph* of a [FMFeatureModel](#page-19-2)

[\[TPS\\_FMDT\\_00038\]](#page-62-0) Definition of *Affected Variation Points* for a [FMFeature](#page-23-1)

[\[TPS\\_FMDT\\_00032\]](#page-48-2) *Inclusion graph* for [FMFeatureSelectionSet](#page-46-2)s

[\[TPS\\_FMDT\\_00035\]](#page-21-1) Definition of *Features* of a [FMFeatureModel](#page-19-2) [\[TPS\\_FMDT\\_00036\]](#page-22-1) Definition of *Root Feature* of a [FMFeatureModel](#page-19-2)

[\[TPS\\_FMDT\\_00037\]](#page-58-3) Semantics of [FMFeatureMapElement](#page-56-3)

[\[TPS\\_FMDT\\_00041\]](#page-27-6) Purpose of [FMFeatureDecomposition](#page-27-1)

system constants

a boolean value.

preted as a boolean value.

[mIntendedBindingTime](#page-23-2)

[\[TPS\\_FMDT\\_00024\]](#page-25-3) Attributes [maximumIntendedBindingTime](#page-23-2) and [minimumIntended-](#page-23-3)

[\[TPS\\_FMDT\\_00048\]](#page-67-3) [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1) can refer to features and

[\[TPS\\_FMDT\\_00049\]](#page-66-3) The result of [FMConditionByFeaturesAndAttributes](#page-65-1) is interpreted as

[\[TPS\\_FMDT\\_00050\]](#page-67-4) The result of [FMConditionByFeaturesAndSwSystemconsts](#page-67-2) is inter-

[\[TPS\\_FMDT\\_00054\]](#page-25-2) Semantics of attributes [minimumIntendedBindingTime](#page-23-3) and [maximu-](#page-23-2)

90 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00012\]](#page-31-2) Default values for attributes [min](#page-27-4) and [max](#page-27-5)

[\[TPS\\_FMDT\\_00014\]](#page-28-4) Definition of *Parent Feature*, *Child Feature*

[\[TPS\\_FMDT\\_00021\]](#page-36-4) [category](#page-80-1) attribute of [FMFeatureRelation](#page-35-0)

[\[TPS\\_FMDT\\_00020\]](#page-35-4) Structure of [FMFeatureRelation](#page-35-0)

[\[TPS\\_FMDT\\_00030\]](#page-52-1) Definition of *Valid Feature Selection*

[\[TPS\\_FMDT\\_00033\]](#page-63-2) Special data for feature models

[\[TPS\\_FMDT\\_00039\]](#page-24-1) Name of a [FMFeature](#page-23-1) [\[TPS\\_FMDT\\_00040\]](#page-24-2) Description for a [FMFeature](#page-23-1)

[\[TPS\\_FMDT\\_00042\]](#page-23-8) Purpose of [FMFeature](#page-23-1) [\[TPS\\_FMDT\\_00043\]](#page-20-3) Purpose of [FMFeatureModel](#page-19-2) [\[TPS\\_FMDT\\_00044\]](#page-38-2) Semantics of [FMFeatureRelation](#page-35-0) [\[TPS\\_FMDT\\_00045\]](#page-33-2) Semantics of [FMFeatureRestriction](#page-32-2) [\[TPS\\_FMDT\\_00046\]](#page-30-1) Semantics of [FMFeatureDecomposition](#page-27-1)

[\[TPS\\_FMDT\\_00047\]](#page-21-2) Feature models are splitable

[\[TPS\\_FMDT\\_00051\]](#page-26-4) Purpose of [FMAttributeDef](#page-26-0) [\[TPS\\_FMDT\\_00052\]](#page-36-3) Identifying [FMFeatureRelation](#page-35-0)s [\[TPS\\_FMDT\\_00053\]](#page-44-3) Semantics of [FMAttributeValue](#page-44-0)

[\[TPS\\_FMDT\\_00002\]](#page-13-2) Definition of *Feature*

[\[TPS\\_FMDT\\_00007\]](#page-15-2) Definition of *Product* [\[TPS\\_FMDT\\_00008\]](#page-15-3) Definition of *Product Line*

[\[TPS\\_FMDT\\_00015\]](#page-29-2) MANDATORYFEATURE [\[TPS\\_FMDT\\_00016\]](#page-29-3) OPTIONALFEATURE [\[TPS\\_FMDT\\_00017\]](#page-29-4) ALTERNATIVEFEATURE [\[TPS\\_FMDT\\_00018\]](#page-30-2) MULTIPLEFEATURE

**Id Heading**

[\[TPS\\_FMDT\\_00055\]](#page-45-2) Semantics of [minimumSelectedBindingTime](#page-42-3) and [maximumSelected-](#page-42-4)

[\[TPS\\_FMDT\\_00056\]](#page-46-6) [minimumSelectedBindingTime](#page-42-3) and [maximumSelectedBindingTime](#page-42-4)

**Table D.2: changed Constraints in 4.1.1**

**Table D.3: Added Traceables in 4.2.1**

91 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00057\]](#page-68-1) Evaluating an Expression that uses Features and Attributes

<span id="page-90-2"></span>**D.2 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[TPS\\_FMDT\\_00058\]](#page-68-0) Definition of *state* of a [FMFeature](#page-23-1) in a [FMFeatureSelectionSet](#page-46-2) [\[TPS\\_FMDT\\_00059\]](#page-68-2) Definition of *recursive feature set* of a [FMFeatureSelectionSet](#page-46-2)

[BindingTime](#page-42-4)

are only hints

[\[TPS\\_FMDT\\_00060\]](#page-40-1) Purpose of [FMFeatureSelectionSet](#page-46-2) [\[TPS\\_FMDT\\_00061\]](#page-37-2) Documenting [FMFeatureRelation](#page-35-0)s [\[TPS\\_FMDT\\_00062\]](#page-34-2) Identifying [FMFeatureRestriction](#page-32-2)s [\[TPS\\_FMDT\\_00063\]](#page-34-3) Documenting [FMFeatureRestriction](#page-32-2)s

<span id="page-90-0"></span>**D.1.5 Changed Traceables R4.1.1**

<span id="page-90-1"></span>**D.1.6 Deleted Traceables R4.1.1**

<span id="page-90-3"></span>**D.2.1 Added Constraints in 4.2.1**

<span id="page-90-4"></span>**D.2.2 Changed Constraints in 4.2.1**

<span id="page-90-5"></span>**D.2.3 Deleted Constraints in 4.2.1**

**Id Heading**

<span id="page-90-6"></span>**D.2.4 Added Specification Items in 4.2.1**

[\[TPS\\_FMDT\\_00064\]](#page-12-0) Usage of *Life Cycle*

none

none

none

none

none

<span id="page-91-0"></span>**D.2.5 Changed Specification Items in 4.2.1**

<span id="page-91-1"></span>**D.2.6 Deleted Specification Items in 4.2.1**

<span id="page-91-3"></span>**D.3.1 Added Constraints in 4.2.2**

<span id="page-91-4"></span>**D.3.2 Changed Constraints in 4.2.2**

<span id="page-91-5"></span>**D.3.3 Deleted Constraints in 4.2.2**

<span id="page-91-6"></span>**D.3.4 Added Specification Items in 4.2.2**

<span id="page-91-7"></span>**D.3.5 Changed Specification Items in 4.2.2**

<span id="page-91-8"></span>**D.3.6 Deleted Specification Items in 4.2.2**

92 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-91-2"></span>**D.3 Change History for AUTOSAR R4.2.2 against R4.2.1**

none

none

none

none

none

none

none

none

<span id="page-92-0"></span>**D.4 Change History for AUTOSAR R4.3.0 against R4.2.2**

<span id="page-92-1"></span>**D.4.1 Added Constraints in 4.3.0**

<span id="page-92-2"></span>**D.4.2 Changed Constraints in 4.3.0**

<span id="page-92-3"></span>**D.4.3 Deleted Constraints in 4.3.0**

<span id="page-92-4"></span>**D.4.4 Added Specification Items in 4.3.0**

<span id="page-92-5"></span>**D.4.5 Changed Specification Items in 4.3.0**

<span id="page-92-6"></span>**D.4.6 Deleted Specification Items in 4.3.0**

<span id="page-92-8"></span>**D.5.1 Added Constraints in 4.3.1**

<span id="page-92-9"></span>**D.5.2 Changed Constraints in 4.3.1**

<span id="page-92-7"></span>**D.5 Change History for AUTOSAR R4.3.1 against R4.3.0**

93 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-93-0"></span>**D.5.3 Deleted Constraints in 4.3.1**

<span id="page-93-1"></span>**D.5.4 Added Specification Items in 4.3.1**

<span id="page-93-2"></span>**D.5.5 Changed Specification Items in 4.3.1**

<span id="page-93-3"></span>**D.5.6 Deleted Specification Items in 4.3.1**

<span id="page-93-5"></span>**D.6.1 Added Constraints in 4.4.0**

<span id="page-93-6"></span>**D.6.2 Changed Constraints in 4.4.0**

<span id="page-93-7"></span>**D.6.3 Deleted Constraints in 4.4.0**

<span id="page-93-8"></span>**D.6.4 Added Specification Items in 4.4.0**

<span id="page-93-4"></span>**D.6 Change History for AUTOSAR R4.4.0 against R4.3.1**

94 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-94-0"></span>**D.6.5 Changed Specification Items in 4.4.0**

<span id="page-94-1"></span>**D.6.6 Deleted Specification Items in 4.4.0**

<span id="page-94-3"></span>**D.7.1 Added Constraints in 19-11**

<span id="page-94-4"></span>**D.7.2 Changed Constraints in 19-11**

<span id="page-94-5"></span>**D.7.3 Deleted Constraints in 19-11**

<span id="page-94-6"></span>**D.7.4 Added Specification Items in 19-11**

<span id="page-94-7"></span>**D.7.5 Changed Specification Items in 19-11**

<span id="page-94-8"></span>**D.7.6 Deleted Specification Items in 19-11**

95 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-94-2"></span>**D.7 Change History for AUTOSAR R19-11 against R4.4.0**

none

none

none

none

none

none

none

none

<span id="page-95-0"></span>**D.8 Change History for AUTOSAR R20-11 against R19-11**

<span id="page-95-1"></span>**D.8.1 Added Constraints in R20-11**

<span id="page-95-2"></span>**D.8.2 Changed Constraints in R20-11**

<span id="page-95-3"></span>**D.8.3 Deleted Constraints in R20-11**

<span id="page-95-4"></span>**D.8.4 Added Specification Items in R20-11**

<span id="page-95-5"></span>**D.8.5 Changed Specification Items in R20-11**

<span id="page-95-6"></span>**D.8.6 Deleted Specification Items in R20-11**

<span id="page-95-8"></span>**D.9.1 Added Constraints in R21-11**

**Number Heading**

<span id="page-95-7"></span>**D.9 Change History for AUTOSAR R21-11 against R20-11**

[\[constr\\_3657\]](#page-26-6) Multiplicity of [FMAttributeDef](#page-26-0).[max](#page-26-1) and [FMAttributeDef](#page-26-0).[min](#page-26-2)

5

96 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[constr\\_3658\]](#page-27-7) Multiplicity of [FMFeatureDecomposition](#page-27-1).[category](#page-27-2) [\[constr\\_3659\]](#page-27-8) Multiplicity of [FMFeatureDecomposition](#page-27-1).[feature](#page-27-3)

[\[constr\\_3660\]](#page-35-5) Multiplicity of [FMFeatureRelation](#page-35-0).[feature](#page-35-1)

none

none

none

none

none

none

4

**Table D.4: Added Constraints in R21-11**

[\[constr\\_3665\]](#page-65-3) Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-64-2).[attribute](#page-64-3) [\[constr\\_3666\]](#page-65-4) Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-64-2).[feature](#page-64-4) [\[constr\\_3667\]](#page-66-4) Multiplicity of [FMFormulaByFeaturesAndSwSystemconsts](#page-66-1).[feature](#page-66-2)

[\[constr\\_3661\]](#page-42-7) Multiplicity of [FMFeatureSelection](#page-42-1).[feature](#page-42-5) [\[constr\\_3662\]](#page-42-8) Multiplicity of [FMFeatureSelection](#page-42-1).[state](#page-42-2) [\[constr\\_3663\]](#page-44-5) Multiplicity of [FMAttributeValue](#page-44-0).[definition](#page-44-1)

[\[constr\\_3664\]](#page-44-6) Multiplicity of [FMAttributeValue](#page-44-0).[value](#page-44-2)

<span id="page-96-0"></span>**D.9.2 Changed Constraints in R21-11**

<span id="page-96-1"></span>**D.9.3 Deleted Constraints in R21-11**

<span id="page-96-2"></span>**D.9.4 Added Specification Items in R21-11**

<span id="page-96-3"></span>**D.9.5 Changed Specification Items in R21-11**

<span id="page-96-4"></span>**D.9.6 Deleted Specification Items in R21-11**

<span id="page-96-6"></span>**D.10.1 Added Constraints in R22-11**

<span id="page-96-5"></span>**D.10 Change History for AUTOSAR R22-11 against R21-11**

97 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Number Heading**

none

none

none

none

none

none

<span id="page-97-0"></span>**D.10.2 Changed Constraints in R22-11**

<span id="page-97-1"></span>**D.10.3 Deleted Constraints in R22-11**

<span id="page-97-2"></span>**D.10.4 Added Specification Items in R22-11**

<span id="page-97-3"></span>**D.10.5 Changed Specification Items in R22-11**

<span id="page-97-4"></span>**D.10.6 Deleted Specification Items in R22-11**

<span id="page-97-6"></span>**D.11.1 Added Constraints in R23-11**

<span id="page-97-7"></span>**D.11.2 Changed Constraints in R23-11**

<span id="page-97-8"></span>**D.11.3 Deleted Constraints in R23-11**

<span id="page-97-5"></span>**D.11 Change History for AUTOSAR R23-11 against R22-11**

98 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-98-0"></span>**D.11.4 Added Specification Items in R23-11**

<span id="page-98-1"></span>**D.11.5 Changed Specification Items in R23-11**

<span id="page-98-2"></span>**D.11.6 Deleted Specification Items in R23-11**

<span id="page-98-4"></span>**D.12.1 Added Constraints in R24-11**

<span id="page-98-5"></span>**D.12.2 Changed Constraints in R24-11**

<span id="page-98-6"></span>**D.12.3 Deleted Constraints in R24-11**

<span id="page-98-7"></span>**D.12.4 Added Specification Items in R24-11**

<span id="page-98-8"></span>**D.12.5 Changed Specification Items in R24-11**

[\[TPS\\_FMDT\\_00065\]](#page-50-0) Summary: [FMFeatureSelectionSet](#page-46-2) S includes S1

[\[TPS\\_FMDT\\_00066\]](#page-51-0) Summary: [FMFeatureSelectionSet](#page-46-2) S includes S1 and S2

<span id="page-98-3"></span>**D.12 Change History for AUTOSAR R24-11 against R23-11**

99 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Table D.5: Added Specification Items in R23-11**

**Number Heading**

none

none

none

none

none

none

none

<span id="page-99-0"></span>**D.12.6 Deleted Specification Items in R24-11**

100 of 100 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none