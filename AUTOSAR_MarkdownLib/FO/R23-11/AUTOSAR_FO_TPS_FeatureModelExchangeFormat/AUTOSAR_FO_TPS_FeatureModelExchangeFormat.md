**Document Title** AUTOSAR Feature Model

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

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

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

Exchange Format

**Document Change History**

• Editorial table updates

• No content changes

ChangeDocumentation.

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

published

• Document moved to Foundation

• Changed Document Status from Final to

• Changed all lower multiplicities in the meta-model to 0 and introduced constraints that define at which time which model elements need to be available. For details please refer to the

• Editorial changes

• Editorial changes

• Added [\[TPS\\_FMDT\\_00064\]](#page-14-0)

4

Administration • Initial release

2 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional Overview](#page-11-0) 12

[2 Terminology](#page-15-0) 16

[3 Overview](#page-18-0) 19

[4 Feature Model](#page-20-0) 21

4.1 Class [FMFeatureModel](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [\[TPS\\_FMDT\\_00043\] Purpose of](#page-21-0) FMFeatureModel . . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00013\] Feature Models are optional](#page-21-1) . . . . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00001\] Feature Models may be empty](#page-21-2) . . . . . . . . . . . . 22 [4.1.1 Reference](#page-21-3) feature . . . . . . . . . . . . . . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00035\] Definition of](#page-21-4) *Features* of a FMFeatureModel . 22

[constr\_5007] FMFeature [shall only be referenced from one](#page-21-5) FM-

[constr\_5019] FMFeatureModel [shall not contain the same](#page-22-0) FM-

[constr\_5020] Every FMFeature [shall be contained in a](#page-22-1) FMFea-

[\[constr\\_5009\] Root feature shall be present if and only if the feature](#page-22-5)

[\[constr\\_5008\] If present, the root feature shall be part of the feature](#page-23-0)

4 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00047\] Feature models are splitable](#page-22-2) . . . . . . . . . . 23 [4.1.2 Reference](#page-22-3) root . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [\[TPS\\_FMDT\\_00036\] Definition of](#page-22-4) *Root Feature* of a FMFeature-

[FeatureModel](#page-21-5) in the role feature . . . . . . . . . . 22

[Feature](#page-22-0) twice . . . . . . . . . . . . . . . . . . . . . . 23

[tureModel](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23

[Model](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[model is not empty](#page-22-5) . . . . . . . . . . . . . . . . . . . . 23

[model](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[3.1 Feature Model](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.2 Feature Selection](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3 Feature Map](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[\[TPS\\_FMDT\\_00002\] Definition of](#page-15-1) *Feature* . . . . . . . . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00003\] Definition of](#page-15-2) *Feature Selection* . . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00004\] Definition of](#page-15-3) *Feature Model* . . . . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00005\] Definition of](#page-16-0) *Product Model* . . . . . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00006\] Definition of](#page-16-1) *Product Line Model* . . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00007\] Definition of](#page-16-2) *Product* . . . . . . . . . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00008\] Definition of](#page-16-3) *Product Line* . . . . . . . . . . . . . . . . . . 17 [2.1 Terminology from graph theory](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Variant Handling in AUTOSAR](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 The case for Feature Models](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.3 Sample Feature Model](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.4 Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.5 Document Conventions](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[TPS\\_FMDT\\_00064\] Usage of](#page-14-0) *Life Cycle* . . . . . . . . . . . . . . . . . . 15

**Contents**

4.2 Class [FMFeature](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [\[TPS\\_FMDT\\_00042\] Purpose of](#page-23-2) FMFeature . . . . . . . . . . . . . . . . 24 [4.2.1 Name and Documentation of a Feature](#page-24-0) . . . . . . . . . . . . . 25 [\[TPS\\_FMDT\\_00039\] Name of a](#page-24-1) FMFeature . . . . . . . . . . . . . 25 [\[TPS\\_FMDT\\_00040\] Description for a](#page-24-2) FMFeature . . . . . . . . . . 25

[4.2.2 Intended Binding Time](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [\[TPS\\_FMDT\\_00054\] Semantics of attributes](#page-25-1) minimumIntended-

[\[TPS\\_FMDT\\_00024\] Attributes](#page-25-2) maximumIntendedBinding-

[\[TPS\\_FMDT\\_00051\] Purpose of](#page-26-1) FMAttributeDef . . . . . . . . . . . . 27

[4.3 Attributes of a Feature](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [\[constr\\_3657\] Multiplicity of](#page-26-0) FMAttributeDef.max and FMAttribut-

[\[constr\\_5026\] Semantics of attributes](#page-26-2) max and min in class FMAt-

4.4 Class [FMFeatureDecomposition](#page-26-3) . . . . . . . . . . . . . . . . . . . . 27 [constr\_3658] Multiplicity of [FMFeatureDecomposition](#page-27-0).category . . 28 [constr\_3659] Multiplicity of [FMFeatureDecomposition](#page-27-1).feature . . . 28 [\[TPS\\_FMDT\\_00041\] Purpose of](#page-27-2) FMFeatureDecomposition . . . . . . 28 [4.4.1 Constraints and Terminology for](#page-27-3) FMFeatureDecomposition 28

BindingTime and [maximumIntendedBindingTime](#page-25-1) 26

[only a hint](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . 26

one [FMFeatureDecomposition](#page-27-5) . . . . . . . . . . . 28

[tureModel](#page-27-6) . . . . . . . . . . . . . . . . . . . . . . . . 28

[root of the underlying tree.](#page-28-1) . . . . . . . . . . . . . . . . 29

[FMFeatureDecomposition](#page-29-2) . . . . . . . . . . . . . . 30

tion reserved for [category MULTIPLEFEATURE](#page-29-3) . . 30

[feature of another feature model, but only once.](#page-30-1) . . . . 31

Time and [minimumIntendedBindingTime](#page-25-2) are

[eDef](#page-26-0).min . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[tributeDef](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[\[TPS\\_FMDT\\_00014\] Definition of](#page-27-4) *Parent Feature*, *Child Feature* . . 28

[\[constr\\_5021\] The underlying graph of a feature model shall be a tree.2](#page-28-0)9

[constr\_5005] FMFeature [shall not be referenced from more than](#page-27-5)

[\[TPS\\_FMDT\\_00034\] Definition of](#page-27-6) *Underlying Graph* of a FMFea-

[\[constr\\_5022\] The root feature of a](#page-28-1) FMFeatureModel refers to the

[4.4.2 Categories of Feature Decompositions](#page-28-2) . . . . . . . . . . . . . 29 [TPS\_FMDT\_00015] [MANDATORYFEATURE](#page-28-3) . . . . . . . . . . . . . . 29 [\[TPS\\_FMDT\\_00016\]](#page-28-4) OPTIONALFEATURE . . . . . . . . . . . . . . . 29 [TPS\_FMDT\_00017] [ALTERNATIVEFEATURE](#page-28-5) . . . . . . . . . . . . . 29 [\[TPS\\_FMDT\\_00018\]](#page-28-6) MULTIPLEFEATURE . . . . . . . . . . . . . . . 29 [\[TPS\\_FMDT\\_00046\] Semantics of](#page-29-0) FMFeatureDecomposition . . 30 [4.4.3 Attributes](#page-29-1) min and max . . . . . . . . . . . . . . . . . . . . . . 30 [\[TPS\\_FMDT\\_00012\] Default values for attributes](#page-29-2) min and max of

[constr\_5013] Attributes min and max of [FMFeatureDecomposi-](#page-29-3)

[4.4.4 Hierarchical decomposition of Feature Models](#page-30-0) . . . . . . . . . 31 [constr\_5010] [FMFeatureDecomposition](#page-30-1) may refer to a root

[4.4.5 Why use referencing for](#page-30-2) FMFeature instead of aggregation? . 31 4.5 Class [FMFeatureRestriction](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . 31

5 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00045\] Semantics of](#page-31-0) FMFeatureRestriction . . . . . . 32 [4.5.1 Identifying and documenting](#page-32-0) FMFeatureRestrictions . . . 33 [\[TPS\\_FMDT\\_00062\] Identifying](#page-32-1) FMFeatureRestrictions . . . . 33 [\[TPS\\_FMDT\\_00063\] Documenting](#page-32-2) FMFeatureRestrictions . . . 33

[4.5.2 Example](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 4.6 Class [FMFeatureRelation](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . . . 33 [\[constr\\_3660\] Multiplicity of](#page-33-0) FMFeatureRelation.feature . . . . . . . 34 [\[TPS\\_FMDT\\_00020\] Structure of](#page-33-1) FMFeatureRelation . . . . . . . . . 34 [constr\_5001] FMFeatureRelation [shall not establish self-references](#page-33-2) . 34 [4.6.1 Attribute](#page-34-0) category . . . . . . . . . . . . . . . . . . . . . . . . 35 [TPS\_FMDT\_00021] category attribute of [FMFeatureRelation](#page-34-1) 35

[\[TPS\\_FMDT\\_00023\] Extensibility of](#page-34-2) category attribute of FM-

[4.6.2 Identifying and documenting](#page-34-3) FMFeatureRelations . . . . . 35 [\[TPS\\_FMDT\\_00052\] Identifying](#page-34-4) FMFeatureRelations . . . . . . . 35 [\[TPS\\_FMDT\\_00061\] Documenting](#page-34-5) FMFeatureRelations . . . . . 35

[4.6.3 Predefined Relations](#page-34-6) . . . . . . . . . . . . . . . . . . . . . . . 35 [\[TPS\\_FMDT\\_00019\] Predefined values for the](#page-34-7) category of FM-

[4.7 Hierarchy, Restrictions and Relations](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

[\[TPS\\_FMDT\\_00060\] Purpose of](#page-37-1) FMFeatureSelectionSet . . . . . . . . . . 38 [5.1 Example](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 5.2 Class [FMFeatureSelection](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [\[constr\\_3661\] Multiplicity of](#page-39-1) FMFeatureSelection.feature . . . . . . 40 [\[constr\\_3662\] Multiplicity of](#page-39-2) FMFeatureSelection.state . . . . . . . . 40 [5.2.1 Reference](#page-40-0) feature . . . . . . . . . . . . . . . . . . . . . . . . 41 [5.2.2 Attribute](#page-40-1) state . . . . . . . . . . . . . . . . . . . . . . . . . . 41 5.2.3 [FMAttributeValue](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . 41 [\[constr\\_3663\] Multiplicity of](#page-41-0) FMAttributeValue.definition . . 42 [\[constr\\_3664\] Multiplicity of](#page-41-1) FMAttributeValue.value . . . . . . 42 [\[TPS\\_FMDT\\_00053\] Semantics of](#page-41-2) FMAttributeValue . . . . . . 42

[\[constr\\_5027\] Semantics of attributes](#page-41-3) max and min of FMAt-

[TPS\_FMDT\_00056] [minimumSelectedBindingTime](#page-42-3) and

[5.3.1 Terminology and constraints](#page-43-0) . . . . . . . . . . . . . . . . . . . 44

5.3 Class [FMFeatureSelectionSet](#page-42-4) . . . . . . . . . . . . . . . . . . . . . 43

6 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[constr\\_5028\] Only one](#page-41-4) FMAttributeValue per FMAttributeDef 42 [5.2.3.1 Example](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [5.2.4 Selected Binding Time](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [\[TPS\\_FMDT\\_00055\] Semantics of](#page-42-2) minimumSelectedBinding-

[5 Feature Selection](#page-37-0) 38

[\[TPS\\_FMDT\\_00044\] Semantics of](#page-35-0) FMFeatureRelation . . . . . . 36

[FeatureRelation](#page-34-2) . . . . . . . . . . . . . . . . . . . 35

[FeatureRelation](#page-34-7) . . . . . . . . . . . . . . . . . . . 35

tributeDef in class [FMAttributeValue](#page-41-3) . . . . . . 42

Time and [maximumSelectedBindingTime](#page-42-2) . . . . . 43

[maximumSelectedBindingTime](#page-42-3) are only hints . . . 43

[same feature twice](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44

[electionSet](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44

Feature[s from the associated](#page-44-0) FMFeatureModel . . 45

the [include](#page-45-0) relation . . . . . . . . . . . . . . . . . . . 46

[of included features](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . 46

[cludes S1](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[of included features](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47

[cludes S1 and S2](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48

[tureMapElement](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58

[ture](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

tributes.[attribute](#page-61-0) . . . . . . . . . . . . . . . . . 62

[tributes](#page-61-1).feature . . . . . . . . . . . . . . . . . . . 62

[constr\_5018] [FMFeatureSelectionSet](#page-43-1) shall not include the

[\[TPS\\_FMDT\\_00009\] Definition of](#page-43-2) *Feature Set* of a FMFeatureS-

[constr\_5023] [FMFeatureSelectionSet](#page-44-0) may only refer to FM-

[5.3.2 Relation](#page-44-1) include . . . . . . . . . . . . . . . . . . . . . . . . . 45 [constr\_5024] [FMFeatureSelectionSet](#page-44-2) shall not include itself . . 45 [TPS\_FMDT\_00032] *Inclusion graph* for [FMFeatureSelectionSet](#page-44-3)s45

[constr\_5002] [FMFeatureSelectionSet](#page-45-0) shall not have cycles in

5.4 state and [include](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [constr\_5003] FMFeatureSelectionSet [shall not overwrite the state](#page-45-2)

[\[TPS\\_FMDT\\_00065\] Summary:](#page-46-0) FMFeatureSelectionSet S in-

[constr\_5025] [FMFeatureSelectionSet](#page-46-1) shall not overwrite the state

[\[TPS\\_FMDT\\_00066\] Summary:](#page-47-0) FMFeatureSelectionSet S in-

[5.5 Valid Feature Selection](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [\[TPS\\_FMDT\\_00030\] Definition of](#page-47-2) *Valid Feature Selection* . . . . . . . . . 48

[6.1 Example](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [6.2 Overview](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 6.3 Class [FMFeatureMap](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 6.4 Class [FMFeatureMapElement](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . 53 [6.5 Relationship with](#page-53-0) PredefinedVariant . . . . . . . . . . . . . . . . . . 54 [6.6 So, how does it work?](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [\[TPS\\_FMDT\\_00037\] Semantics of](#page-54-1) FMFeatureMapElement . . . . . . . 55 [6.7 Which variation points are affected by a particular](#page-55-0) FMFeature? . . . . . 56 [\[TPS\\_FMDT\\_00025\] Set of](#page-57-0) *affected variation points* for a FMFea-

[\[TPS\\_FMDT\\_00038\] Definition of](#page-58-0) *Affected Variation Points* for a FMFea-

[7.1 Special Data in Context of Feature Models](#page-59-1) . . . . . . . . . . . . . . . . . 60 [\[TPS\\_FMDT\\_00033\] Special data for feature models](#page-59-2) . . . . . . . . . . . . 60 [7.2 Formulas that use Features](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 7.2.1 [FMFormulaByFeaturesAndAttributes](#page-60-1) . . . . . . . . . . . 61 [constr\_3665] Multiplicity of [FMFormulaByFeaturesAndAt-](#page-61-0)

[constr\_3666] Multiplicity of [FMFormulaByFeaturesAndAt-](#page-61-1)

7 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[7 Common Concepts](#page-59-0) 60

[6 Feature Map](#page-49-0) 50

[constr\_5011] [FMFormulaByFeaturesAndAttributes](#page-61-2) can re-

7.2.2 [FMConditionByFeaturesAndAttributes](#page-61-3) . . . . . . . . . 62 [\[TPS\\_FMDT\\_00049\] The result of](#page-61-4) FMConditionByFeature-

7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-62-0) . . . . . . . . 63 [constr\_3667] Multiplicity of [FMFormulaByFeaturesAndSwSys-](#page-62-1)

[TPS\_FMDT\_00048] [FMFormulaByFeaturesAndSwSystem-](#page-62-2)

7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-62-3) . . . . . . 63 [\[TPS\\_FMDT\\_00050\] The result of](#page-62-4) FMConditionByFeature-

[7.2.5 Evaluating Expressions that use Features and Attributes](#page-63-0) . . . 64 [\[TPS\\_FMDT\\_00059\] Definition of](#page-63-1) *recursive feature set* of a FM-

[\[TPS\\_FMDT\\_00058\] Definition of](#page-63-2) *state* of a FMFeature in a FM-

[\[TPS\\_FMDT\\_00057\] Evaluating an Expression that uses Features](#page-64-0)

[A Glossary](#page-65-0) 66

[B Reference Material](#page-69-0) 70

[C Mentioned Class Tables](#page-70-0) 71

[D Constraint History](#page-81-0) 82

8 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[D.1 Change History for AUTOSAR R4.1.1](#page-81-1) . . . . . . . . . . . . . . . . . . . 82 [D.1.1 Added Constraints R4.1.1](#page-81-2) . . . . . . . . . . . . . . . . . . . . . 82 [D.1.2 Changed Constraints R4.1.1](#page-81-3) . . . . . . . . . . . . . . . . . . . 82 [D.1.3 Deleted Constraints R4.1.1](#page-81-4) . . . . . . . . . . . . . . . . . . . . 82 [D.1.4 Added Traceables R4.1.1](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [D.1.5 Changed Traceables R4.1.1](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [D.1.6 Deleted Traceables R4.1.1](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84 [D.2 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-83-2) . . . . . . . . . . . 84 [D.2.1 Added Constraints in 4.2.1](#page-83-3) . . . . . . . . . . . . . . . . . . . . 84 [D.2.2 Changed Constraints in 4.2.1](#page-83-4) . . . . . . . . . . . . . . . . . . . 84 [D.2.3 Deleted Constraints in 4.2.1](#page-83-5) . . . . . . . . . . . . . . . . . . . 84 [D.2.4 Added Specification Items in 4.2.1](#page-83-6) . . . . . . . . . . . . . . . . 84 [D.2.5 Changed Specification Items in 4.2.1](#page-84-0) . . . . . . . . . . . . . . 85 [D.2.6 Deleted Specification Items in 4.2.1](#page-84-1) . . . . . . . . . . . . . . . 85 [D.3 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-84-2) . . . . . . . . . . . 85 [D.3.1 Added Constraints in 4.2.2](#page-84-3) . . . . . . . . . . . . . . . . . . . . 85

[B.1 Requirements Tracing](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

fer to FMFeatures and [FMAttributeDef](#page-61-2)s, but not

[to system constants](#page-61-2) . . . . . . . . . . . . . . . . . . . 62

sAndAttributes [is interpreted as a boolean value.](#page-61-4) . 62

[temconsts](#page-62-1).feature . . . . . . . . . . . . . . . . . . 63

consts [can refer to features and system constants](#page-62-2) . 63

[value.](#page-62-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[FeatureSelectionSet](#page-63-1) . . . . . . . . . . . . . . . . 64

[FeatureSelectionSet](#page-63-2) . . . . . . . . . . . . . . . . 64

[and Attributes](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65

sAndSwSystemconsts [is interpreted as a boolean](#page-62-4)

[D.3.2 Changed Constraints in 4.2.2](#page-84-4) . . . . . . . . . . . . . . . . . . . 85 [D.3.3 Deleted Constraints in 4.2.2](#page-84-5) . . . . . . . . . . . . . . . . . . . 85 [D.3.4 Added Specification Items in 4.2.2](#page-84-6) . . . . . . . . . . . . . . . . 85 [D.3.5 Changed Specification Items in 4.2.2](#page-84-7) . . . . . . . . . . . . . . 85 [D.3.6 Deleted Specification Items in 4.2.2](#page-84-8) . . . . . . . . . . . . . . . 85 [D.4 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-85-0) . . . . . . . . . . . 86 [D.4.1 Added Constraints in 4.3.0](#page-85-1) . . . . . . . . . . . . . . . . . . . . 86 [D.4.2 Changed Constraints in 4.3.0](#page-85-2) . . . . . . . . . . . . . . . . . . . 86 [D.4.3 Deleted Constraints in 4.3.0](#page-85-3) . . . . . . . . . . . . . . . . . . . 86 [D.4.4 Added Specification Items in 4.3.0](#page-85-4) . . . . . . . . . . . . . . . . 86 [D.4.5 Changed Specification Items in 4.3.0](#page-85-5) . . . . . . . . . . . . . . 86 [D.4.6 Deleted Specification Items in 4.3.0](#page-85-6) . . . . . . . . . . . . . . . 86 [D.5 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-85-7) . . . . . . . . . . . 86 [D.5.1 Added Constraints in 4.3.1](#page-85-8) . . . . . . . . . . . . . . . . . . . . 86 [D.5.2 Changed Constraints in 4.3.1](#page-85-9) . . . . . . . . . . . . . . . . . . . 86 [D.5.3 Deleted Constraints in 4.3.1](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [D.5.4 Added Specification Items in 4.3.1](#page-86-1) . . . . . . . . . . . . . . . . 87 [D.5.5 Changed Specification Items in 4.3.1](#page-86-2) . . . . . . . . . . . . . . 87 [D.5.6 Deleted Specification Items in 4.3.1](#page-86-3) . . . . . . . . . . . . . . . 87 [D.6 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-86-4) . . . . . . . . . . . 87 [D.6.1 Added Constraints in 4.4.0](#page-86-5) . . . . . . . . . . . . . . . . . . . . 87 [D.6.2 Changed Constraints in 4.4.0](#page-86-6) . . . . . . . . . . . . . . . . . . . 87 [D.6.3 Deleted Constraints in 4.4.0](#page-86-7) . . . . . . . . . . . . . . . . . . . 87 [D.6.4 Added Specification Items in 4.4.0](#page-86-8) . . . . . . . . . . . . . . . . 87 [D.6.5 Changed Specification Items in 4.4.0](#page-87-0) . . . . . . . . . . . . . . 88 [D.6.6 Deleted Specification Items in 4.4.0](#page-87-1) . . . . . . . . . . . . . . . 88 [D.7 Change History for AUTOSAR R19-11 against R4.4.0](#page-87-2) . . . . . . . . . . 88 [D.7.1 Added Constraints in 19-11](#page-87-3) . . . . . . . . . . . . . . . . . . . . 88 [D.7.2 Changed Constraints in 19-11](#page-87-4) . . . . . . . . . . . . . . . . . . 88 [D.7.3 Deleted Constraints in 19-11](#page-87-5) . . . . . . . . . . . . . . . . . . . 88 [D.7.4 Added Specification Items in 19-11](#page-87-6) . . . . . . . . . . . . . . . 88 [D.7.5 Changed Specification Items in 19-11](#page-87-7) . . . . . . . . . . . . . . 88 [D.7.6 Deleted Specification Items in 19-11](#page-87-8) . . . . . . . . . . . . . . . 88 [D.8 Change History for AUTOSAR R20-11 against R19-11](#page-88-0) . . . . . . . . . . 89 [D.8.1 Added Constraints in R20-11](#page-88-1) . . . . . . . . . . . . . . . . . . . 89 [D.8.2 Changed Constraints in R20-11](#page-88-2) . . . . . . . . . . . . . . . . . 89 [D.8.3 Deleted Constraints in R20-11](#page-88-3) . . . . . . . . . . . . . . . . . . 89 [D.8.4 Added Specification Items in R20-11](#page-88-4) . . . . . . . . . . . . . . . 89 [D.8.5 Changed Specification Items in R20-11](#page-88-5) . . . . . . . . . . . . . 89 [D.8.6 Deleted Specification Items in R20-11](#page-88-6) . . . . . . . . . . . . . . 89 [D.9 Change History for AUTOSAR R21-11 against R20-11](#page-88-7) . . . . . . . . . . 89 [D.9.1 Added Constraints in R21-11](#page-88-8) . . . . . . . . . . . . . . . . . . . 89 [D.9.2 Changed Constraints in R21-11](#page-89-0) . . . . . . . . . . . . . . . . . 90 [D.9.3 Deleted Constraints in R21-11](#page-89-1) . . . . . . . . . . . . . . . . . . 90 [D.9.4 Added Specification Items in R21-11](#page-89-2) . . . . . . . . . . . . . . . 90 [D.9.5 Changed Specification Items in R21-11](#page-89-3) . . . . . . . . . . . . . 90

9 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[D.9.6 Deleted Specification Items in R21-11](#page-89-4) . . . . . . . . . . . . . . 90 [D.10 Change History for AUTOSAR R22-11 against R21-11](#page-89-5) . . . . . . . . . . 90 [D.10.1 Added Constraints in R22-11](#page-89-6) . . . . . . . . . . . . . . . . . . . 90 [D.10.2 Changed Constraints in R22-11](#page-90-0) . . . . . . . . . . . . . . . . . 91 [D.10.3 Deleted Constraints in R22-11](#page-90-1) . . . . . . . . . . . . . . . . . . 91 [D.10.4 Added Specification Items in R22-11](#page-90-2) . . . . . . . . . . . . . . . 91 [D.10.5 Changed Specification Items in R22-11](#page-90-3) . . . . . . . . . . . . . 91 [D.10.6 Deleted Specification Items in R22-11](#page-90-4) . . . . . . . . . . . . . . 91 [D.11 Change History for AUTOSAR R23-11 against R22-11](#page-90-5) . . . . . . . . . . 91 [D.11.1 Added Constraints in R23-11](#page-90-6) . . . . . . . . . . . . . . . . . . . 91 [D.11.2 Changed Constraints in R23-11](#page-90-7) . . . . . . . . . . . . . . . . . 91 [D.11.3 Deleted Constraints in R23-11](#page-90-8) . . . . . . . . . . . . . . . . . . 91 [D.11.4 Added Specification Items in R23-11](#page-91-0) . . . . . . . . . . . . . . . 92 [D.11.5 Changed Specification Items in R23-11](#page-91-1) . . . . . . . . . . . . . 92 [D.11.6 Deleted Specification Items in R23-11](#page-91-2) . . . . . . . . . . . . . . 92

10 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**References**

<span id="page-10-0"></span>[1] Generic Structure Template

<span id="page-10-1"></span>[2] Standardization Template

<span id="page-10-2"></span>[3] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-10-3"></span>[4] Software Process Engineering Meta-Model Specification

<span id="page-10-4"></span>[5] AUTOSAR Feature Model Exchange Format Requirements AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

11 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-11-0"></span>**1 Introduction and functional Overview**

Release 4 of AUTOSAR has added support for Variant Handling, which contributes two

First, variation points have been introduced to AUTOSAR models. An AUTOSAR model with variation points describes a set of AUTOSAR models which have a common structure but differ at certain locations. A variant-free AUTOSAR model is created from such a model by binding the variation points, that is, by keeping some variations and discard-

Second, AUTOSAR defines means to express what constitutes a specific variant, for example which variation points are selected in an "economy" variant and which variation points are selected in a "luxury" variant. This is necessary because an AUTOSAR model with variation points may describe a very large number of variants, but few of

Variant Handling in AUTOSAR is described in chapter on variant handling of *the*

To summarize the previous section, AUTOSAR Variation points are intended to exchange information about where variation occurs in an AUTOSAR model, and to state what the relevant variants are. There are however two aspects that are not yet covered

• Variation points are expressed on a rather low level. For example, the variants 'economy' and 'luxury' typically consist of a large number of variation points, but the fact that these variation points act conjointly is not explicitly visible in the

• There are dependencies between variation points. For example, 'economy' and 'luxury' variants are mutually exclusive, but this relationship is again not explicitly visible in the model. For variation points that are not PostBuild, this could be implemented by appropriately extending the formula language used for the conditions, although this would be difficult to maintain and would also intertwine two independent concepts, variation points and feature modeling. However, such an extension would not work for PostBuild because such variation points only use

The *Feature Model Exchange Format* which we are presenting in this document covers

12 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

new aspects to the AUTOSAR metamodel as it was defined in release 3.

<span id="page-11-1"></span>**1.1 Variant Handling in AUTOSAR**

ing others.

them are actually used.

by this concept:

model.

simple conditions.

these additional aspects.

*Generic Structure Template* [\[1\]](#page-10-0).

<span id="page-11-2"></span>**1.2 The case for Feature Models**

<span id="page-12-0"></span>**1.3 Sample Feature Model**

 -

<span id="page-12-1"></span>**1.4 Overview**

--

An example for a feature model is shown in Figure [1.1.](#page-12-2)

 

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

<span id="page-12-2"></span>  ++ %,% \*

**Figure 1.1: A sample Feature Model**

1. Features reside in the "problem domain". They are even independent from the implementation respectively the product architecture. They are much more abstract than variation points which reside in the "solution domain". Features express common and variable characteristics of the finished product instead of annotating individual locations in a model. A feature model provides a high-level view of

2. A feature model describes the dependencies between individual features. Examples for dependencies include hierarchical structuring of features, features that

3. An individual product can be described by selecting a set of features. Of course, such a selection has to obey the dependencies stated in the feature model. A

13 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

model alternatives, and features that require or prohibit other features.

  '\*

 

 

an AUTOSAR model with variations.

 

 

AUTOSAR FO R23-11

/01234056 789:;<= ><?;<= @A<BCA::=C

/01234056 D;=9=: ><?;<=

EFGHI3JK56 LM<CAAN

EFGHI3JK56 OAMC DAAC9

@A<BCA::=C

mapping from features to variation points[1](#page-13-1) specifies which variation points are

4. The *Feature Model Exchange Format* establishes an efficient way to exchange

5. Feature models will be optional in AUTOSAR. This means that feature models are an extension; it is still possible to develop and use AUTOSAR models that do

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-75-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-75-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

<span id="page-13-1"></span><sup>1</sup>More precisely, features will be mapped to values of system constants, which in turn control variation

14 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

feature models between different feature modeling tools.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

affected by the selection.

not contain feature models.

<span id="page-13-0"></span>**1.5 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

tool.

points.

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-70-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

Life Cycles in the FeatureModelExchangeFormat are described by making use of the Life Cycle Support as described in the *Generic Structure Template* [\[1\]](#page-10-0).c*[\(RS\\_FMDT\\_-](#page-69-2)*

15 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the following meaning:

field.

([\[2\]](#page-10-1)).

*[00012\)](#page-69-2)*

ventions of the standard.

Traceability ([\[2\]](#page-10-1)).

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

<span id="page-14-0"></span>**[TPS\_FMDT\_00064] Usage of** *Life Cycle* d

describes

describes

Product Model

bind variabilities

Product Line Model

 

  
-

Implements

Variant Selectors

Provides

!" #"\$%& ' ()%& #"\$%&

<span id="page-15-4"></span>**Figure 2.1: Overview of Feature Model Terminology**

Figure [2.1](#page-15-4) presents an overview of the terminology used for feature modeling. We define seven terms that are specific to the *Feature Model Exchange Format*, namely *Feature*, *Feature Selection*, *Feature Model*, *Product Model*, *Product Line Model*, *Prod-*

A *Feature* describes an essential characteristic of a product. *Features* usually differentiate one product from similar products – in our context, features differentiate

A *Feature Selection* is always paired with a *Feature Model*. All dependencies and relations that are defined in the *Feature Model* shall be obeyed.c*[\(RS\\_FMDT\\_-](#page-69-4)*

A *Feature Model* describes the available features of a product line and their interrelations / interdependencies. In other words, a *Feature Model* describes a

For example, a car may have either a gasoline or a diesel engine, so the features *Gasoline* and *Diesel* are alternatives. A seven-seat configuration of a car might require air conditioning, so the feature *Seven Seats* requires the feature *Air*

A *Feature Model* is usually paired with a Product Line Model.c*[\(RS\\_FMDT\\_00001\)](#page-69-5)*

16 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

A *Feature Selection* is a set of *Features* that describes a specific product.

<span id="page-15-0"></span>**2 Terminology**

Feature Selection

select features

Feature Model

Feature

0..\*


 -

<span id="page-15-1"></span>• **[TPS\_FMDT\_00002] Definition of** *Feature* d

the individual products in a product line.c*[\(RS\\_FMDT\\_00002\)](#page-69-3)*

<span id="page-15-2"></span>• **[TPS\_FMDT\_00003] Definition of** *Feature Selection* d

<span id="page-15-3"></span>• **[TPS\_FMDT\_00004] Definition of** *Feature Model* d

*Product Line Model* in the problem domain.

-- 

*uct* and *Product Line*:

*[00003\)](#page-69-4)*

*Conditioning*.

AUTOSAR FO R23-11

Product

consists of

Product Line

<span id="page-16-0"></span>• **[TPS\_FMDT\_00005] Definition of** *Product Model* d

*Product Line Model* by "binding" the variation points.

<span id="page-16-1"></span>• **[TPS\_FMDT\_00006] Definition of** *Product Line Model* d

in the *Generic Structure Template* [\[1\]](#page-10-0).c*[\(RS\\_FMDT\\_00001\)](#page-69-5)*

described by a *Product Model* on M1 Level.c*[\(RS\\_FMDT\\_00001\)](#page-69-5)*

turn is described by a *Feature Model*.c*[\(RS\\_FMDT\\_00001\)](#page-69-5)*

<span id="page-16-2"></span>• **[TPS\_FMDT\_00007] Definition of** *Product* d

a software that runs on one or more ECUs.

<span id="page-16-3"></span>• **[TPS\_FMDT\_00008] Definition of** *Product Line* d

particular *Product*.

Feature selection).

A note on the terminology

*Product*.

*Template* [\[1\]](#page-10-0).c*[\(RS\\_FMDT\\_00001\)](#page-69-5)*

A *Product Model* describes a product. A *Product Model* does not contain variation points anymore (except for *PostBuild* variation points). It is derived from the

In AUTOSAR, a *Product Model* is a collection of M1 artifacts that describes a

Except for *PostBuild* variation points, The *Product Model* conforms to the Pure Metamodel as defined in the chapter on variant handling in the *Generic Structure*

A *Product Line Model* is similar to a *Product Model*, but contains variation points of all binding times. A *Product Model* is created out of a *Product Line Model* by keeping certain variations, and discarding others (i.e., binding). The only variation points that are still allowed in a *Product Model* are *PostBuild* variation points.

In the context of feature modeling, this selection process is steered by a *Feature Selection* (more precisely, the variant selection Process (binding) is controlled by variant selectors ([SwSystemconst](#page-78-0)) who's values in turn may be derived from

In AUTOSAR, A *Product Line Model* is a collection of M1 artifacts which describe a set of *Product Models* with common characteristics. A *Product Line Model* is an instance of an extended metamodel as defined in the chapter on variant handling

A *Product is* an artifact that is the outcome of some type of process, for example

In AUTOSAR, a *Product* is a collection of M0 artifacts. In our terminology, it is

A *Product Line* is a collection of *Product*s that are related. A *Product Line* usually consists of a set of *Product*s that have a certain amount of common aspects and a number of aspects that differentiate the individual *Products* from each other.

In our terminology, a *Product Line* is described by a *Product Line Model*, which in

In this section, we define several terms that already have a meaning in AUTOSAR or elsewhere. This is especially true for the terms *Feature* and *Product*. A more concise definition might be *AUTOSAR Featuremodel Feature* or *AUTOSAR Featuremodel*

However, it is easy to see that readability of this document would be significantly impacted by such a choice of words. Terms such as Feature have been established in

17 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

the literature on feature modeling for some time, so using a different term would not be

Hence, we have decided to go with the established terms despite the overlap with existing AUTOSAR terminology. Since these terms are only used in the context of

In this document, we do occasionally use concepts from graph theory to provide formal

• A directed[1](#page-17-1) *graph* is a tuple (V, E) where E ⊆ V × V . V are called the *nodes* of

• A *path* p in a graph G = (V, E) is a sequence p = v1, v2, . . . , v<sup>n</sup> of nodes with

, v) ∈ E). In other words, an isolated node is one that has no edges.

1. ∀v ∈ V : ∃ path p = {r, v2, . . . , v}. In other words, for every node v ∈ V , there

<span id="page-17-5"></span>2. ¬∃v ∈ V : (v, r) ∈ E. In other words, the root node has no incoming edge.

<span id="page-17-1"></span>In this document, we need only directed graphs, so we are using the term *graph* synonymous with

18 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-17-4"></span>• A *tree* is a graph G = (V, E) with *root* r ∈ V that has the following properties:

, vi+1) ∈ E. p *starts* at v<sup>1</sup> and *ends* at vn.

, v) ∈ E. In other words, any node that is not the

feature modeling, it should always be clear which definition is intended.

descriptions for constraints. The following sections defines these terms.

• A *circle* in a graph G = (V, E) is a path v1, v2, . . . , v<sup>n</sup> where v<sup>1</sup> = vn.

• An *isolated node* in a graph G = (V, E) is a node v ∈ V where ¬∃v

• A *self loop* in a graph G = (V, E) is an edge (v, v) ∈ E.

exists a path that starts at r and ends at v.

<sup>0</sup> ∈ V : (v

root node has exactly one incoming edge.

<span id="page-17-3"></span><span id="page-17-2"></span>4. G has no circles and no self loops.

0

Note: Items [4](#page-17-2) and [5](#page-17-3) are a consequence of items [1,](#page-17-4) [2](#page-17-5) and [3.](#page-17-6)

helpful for anybody familiar with the field.

<span id="page-17-0"></span>**2.1 Terminology from graph theory**

G, and E are called the *edges* of G.

v<sup>i</sup> ∈ V and ∀i ∈ {1, . . . n − 1} : (v<sup>i</sup>

<span id="page-17-6"></span>3. ∀v ∈ V, v 6= r : ∃˙ v

5. size(V ) = size(E) + 1.

E ∨ (v 0

1

*directed graph*.

AUTOSAR FO R23-11

0

: ((v, v<sup>0</sup>

) ∈

<span id="page-18-0"></span>**3 Overview**

<span id="page-18-1"></span>**3.1 Feature Model**

([FMFeatureRestriction](#page-31-1)).

<span id="page-18-2"></span>**3.2 Feature Selection**

<span id="page-18-3"></span>**3.3 Feature Map**

Publishing Co, 2000

trees.

An AUTOSAR feature model consists of three different structures[1](#page-18-4)

A feature model ([FMFeatureModel](#page-20-2)) consists of a number of features ([FMFeature](#page-23-3)), which are organized hierarchically ([FMFeatureDecomposition](#page-26-4)). That is, each feature may contain a number of subfeatures, which in turn may contain subfeatures of their own and so on. In other words: a feature model consists of one or more feature

As a special case, it is possible to distribute (split) feature models over several

Also, there may be interdependencies between features. For example, features may represent alternatives and are thus mutually exclusive ([FMFeatureDecomposition](#page-26-4)), or a feature may require one or more other features, contradict other features ([FMFea](#page-33-3)[tureRelation](#page-33-3)), or features may include an expression that restricts their applicability

A feature selection is a set of features that describe an actual product. For example, a specific car model is described by its set of features. This is implemented by a [FMFeatureSelectionSet](#page-43-3), which contains a number of [FMFeatureSelection](#page-39-3)s, each of which defines the state of a [FMFeature](#page-23-3) within this particular feature selection.

A feature selection is said to be valid if all the restrictions and relations defined for its

Feature selections are handled separately from feature models because there usually are many different feature selections for a single feature model. For example, different

In AUTOSAR Variant Handling, variation points are controlled by system constants. An expression that is based on system constants is used to determine whether a particular

<span id="page-18-4"></span><sup>1</sup>Many concepts described in this document are adapted from *Generative Programming: Methods, Tools, and Applications*, Krzysztof Czarnecki and Ulrich W. Eisenecker, ACM Press/Addison-Wesley

19 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features as well as the hierarchical structure of the feature model are obeyed.

cars are represented by different feature selections.

AUTOSAR files. It is also possible to partition a large feature tree into subtrees.

itself, the *feature selection*, and finally the *feature map*.

AUTOSAR FO R23-11

: the *feature model*

variation point is 'on' or 'off'. One consequence is that the same system constant may

Hence, features cannot be mapped directly to variation points, but need to choose values for the system constants which are used in the variation points' expressions.

This is done by feature maps ([FMFeatureMap](#page-52-2)). In a nutshell, each element of a feature map ([FMFeatureMapElement](#page-52-3)) contains a set of conditions ([FMFeatureMap-](#page-54-2)[Condition](#page-54-2)) that are based on features and feature attributes and a set of assertions ([FMFeatureMapAssertion](#page-54-3)) that are based on features and system constants. If any of the conditions and all of the assertions evaluate to *true*, then the mapping lists a

20 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

be used to control several variation points.

number of system constants and chooses values for them.

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

«atpSplitable» +feature 0..\*

FMFeatureModel

FMFeatureDecomposition

+decomposition 0..\*

<span id="page-20-3"></span>+ category: CategoryString [0..1] + max: PositiveInteger [0..1] + min: PositiveInteger [0..1]

<span id="page-20-0"></span>**4 Feature Model**

Identifiable

Identifiable

+feature 0..\*

**Figure 4.1: Class [FMFeatureModel](#page-20-2)**

*Note* A Feature model describes the features of a product line and their dependencies. Feature models are an

5

21 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

+attributeDef 0..\*

+relation 0..\*

Identifiable

+restriction 0..\*

FMAttributeDef + defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

<span id="page-20-1"></span>**4.1 Class [FMFeatureModel](#page-20-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Element*, *[Referrable](#page-77-0)*

<span id="page-20-2"></span>optional part of an AUTOSAR model.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=FMFeatureModels

*Class* **FMFeatureModel**

*Aggregated by* ARPackage.element

FMFeatureRelation

FMFeatureRestriction

+restriction 0..1

+restriction 0..1

FMFormulaByFeaturesAndAttributes FMConditionByFeaturesAndAttributes

AUTOSAR FO R23-11

ARElement

+root 0..1

+feature 0..\*

ARElement

FMFeature may be contained twice in this list. Also, each FMFeature may be contained on only one feature model.

<sup>0</sup> be [FMFeatureModel](#page-20-2)s where F

<sup>0</sup> also references f in the role [feature](#page-21-6). Then

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=feature

attribute root points to the root of this tree.

4

<span id="page-21-6"></span>feature [FMFeature](#page-23-3) \* ref "feature" holds the list of features of the feature model. No

**Table 4.1: FMFeatureModel**

<span id="page-21-0"></span>**[TPS\_FMDT\_00043] Purpose of [FMFeatureModel](#page-20-2)** dA [FMFeatureModel](#page-20-2) describes the available features of a product line, as defined in [\[TPS\\_FMDT\\_00004\]](#page-15-3).c*[\(RS\\_-](#page-69-5)*

A feature model is implemented by the class [FMFeatureModel](#page-20-2). As [FMFeature-](#page-20-2)[Model](#page-20-2) is an [ARElement](#page-70-2), an AUTOSAR model may contain any number of feature

<span id="page-21-1"></span>**[TPS\_FMDT\_00013] Feature Models are optional** dAn AUTOSAR model that does

<span id="page-21-2"></span>**[TPS\_FMDT\_00001] Feature Models may be empty** dA [FMFeatureModel](#page-20-2) may have zero references to [FMFeature](#page-23-3) elements in the role [feature](#page-21-6).c*[\(RS\\_FMDT\\_00014\)](#page-69-6)*

If an AUTOSAR model contains more than one feature model, then these feature models may interact with each other in two ways. First, feature models may use other feature models as sub-models, as defined in Section [4.4.4.](#page-30-0) Second, restrictions [\(4.5\)](#page-30-3) and relations [\(4.6\)](#page-32-4) between features may refer to features that are defined in other

Each [FMFeatureModel](#page-20-2) contains a number of [FMFeature](#page-23-3) elements in the role [fea-](#page-21-6)

<span id="page-21-4"></span>**[TPS\_FMDT\_00035] Definition of** *Features* **of a [FMFeatureModel](#page-20-2)** dLet F be a [FM-](#page-20-2)[FeatureModel](#page-20-2) and let {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-3)s that are referenced from F in the role [feature](#page-21-6). Then {f1, f2, . . . , fn} are the *features of* F.c*[\(RS\\_FMDT\\_-](#page-69-3)*

<span id="page-21-5"></span>**[constr\_5007] [FMFeature](#page-23-3) shall only be referenced from one [FMFeatureModel](#page-20-2) in**

22 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

not contain a feature model is still a valid AUTOSAR model.c*[\(RS\\_FMDT\\_00014\)](#page-69-6)*

Especially, feature models may be empty, i.e., contain no features.

[ture](#page-21-6). These elements represent the *features* of the feature model.

A [FMFeature](#page-23-3) can only be part of a single [FMFeatureModel](#page-20-2):

**the role [feature](#page-21-6)** dLet f be a [FMFeature](#page-23-3), and F,F

references f in the role [feature](#page-21-6), and F

<span id="page-21-7"></span>root [FMFeature](#page-23-3) 0..1 ref The features of a feature model define a tree. The

*Class* **FMFeatureModel**

*[FMDT\\_00001\)](#page-69-5)*

feature models.

*[00002\)](#page-69-3)*

F = F 0 .c*()*

<span id="page-21-3"></span>**4.1.1 Reference [feature](#page-21-6)**

models, including *zero*.

Obviously, a [FMFeatureModel](#page-20-2) shall not contain the same feature twice.

0 .c*()*

F in the role [feature](#page-21-6). Then f 6= f

several ARXML files.c*[\(RS\\_FMDT\\_00011\)](#page-69-7)*

[feature](#page-21-6), then [root](#page-21-7) shall be empty.c*()*

extra reference [root](#page-21-7) which points to that feature.

the *root feature* of F.c*[\(RS\\_FMDT\\_00002,](#page-69-3) [RS\\_FMDT\\_00005\)](#page-69-8)*

[FMFeatureModel](#page-20-2).

[feature](#page-21-6).c*()*

in this context.

<span id="page-22-3"></span>**4.1.2 Reference [root](#page-21-7)**

sary.

role [root](#page-21-7).

<span id="page-22-0"></span>**[constr\_5019] [FMFeatureModel](#page-20-2) shall not contain the same [FMFeature](#page-23-3) twice** dLet F be a [FMFeatureModel](#page-20-2), and let f, f<sup>0</sup> be [FMFeature](#page-23-3)s that are referenced from

On the other hand, there are no "isolated" features; every [FMFeature](#page-23-3) is part of a

<span id="page-22-1"></span>**[constr\_5020] Every [FMFeature](#page-23-3) shall be contained in a [FMFeatureModel](#page-20-2)** dFor every [FMFeature](#page-23-3) f, there shall be a [FMFeatureModel](#page-20-2) that refers to f in the role

Constraint [\[constr\\_5020\]](#page-22-1) makes sure that there are no "standalone" features, which would be technically possible because [FMFeature](#page-23-3) is an [ARElement](#page-70-2), but is not useful

Finally, feature models can be distributed over several physical ARXML files if neces-

<span id="page-22-2"></span>**[TPS\_FMDT\_00047] Feature models are splitable** dThe relation [feature](#page-21-6) has the stereotype atpSplitable. That is, a [FMFeatureModel](#page-20-2) may be distributed over

As the features of a feature model are organized in a tree structure (see Section [4.4\)](#page-26-3), there is exactly one feature that sits at the top of the tree. The feature model has an

[root](#page-21-7) is not strictly necessary because it would be possible to infer the root feature from the hierarchical structure of a feature model (see Section [4.4\)](#page-26-3). However, [root](#page-21-7) is included for convenience and to assist tools in checking the integrity of the model.

<span id="page-22-4"></span>**[TPS\_FMDT\_00036] Definition of** *Root Feature* **of a [FMFeatureModel](#page-20-2)** dLet F be a [FMFeatureModel](#page-20-2) that refers to a [FMFeature](#page-23-3) f in the role [root](#page-21-7). Then f is called

We need to define two constraints for the root feature. First, if the feature model is not

<span id="page-22-5"></span>**[constr\_5009] Root feature shall be present if and only if the feature model is not empty** dIf a [FMFeatureModel](#page-20-2) refers to one or more [FMFeature](#page-23-3) elements in the role [feature](#page-21-6), then exactly one of them shall be referenced by [FMFeatureModel](#page-20-2) in the

On the contrary, if [FMFeatureModel](#page-20-2) does not refer to any [FMFeature](#page-23-3)s in the role

23 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

empty – that is, it has features – then one feature shall be the root feature:

Second, the root feature of a feature model shall be one of its own features:

<span id="page-23-0"></span>**[constr\_5008] If present, the root feature shall be part of the feature model** dLet r be the [FMFeature](#page-23-3) referenced from [FMFeatureModel](#page-20-2) in the role [root](#page-21-7), and {f1, f2, . . . , fn} the set of features referenced from the same [FMFeatureModel](#page-20-2) in the

We will come back to the root feature later with constraint [\[constr\\_5022\]](#page-28-1) where we require that the root feature points to the root of the feature tree, and [\[constr\\_5010\]](#page-30-1) where we allow a feature to use the root feature (but only that) of another feature

Each [FMFeatureModel](#page-20-2) consists of a number of [FMFeature](#page-23-3)s, which in turn are organized in a hierarchical, tree-like structure. This hierarchy establishes a parent-child relation among features, where every feature that is not the root feature has exactly

*Note* A FMFeature describes an essential characteristic of a product. Each FMFeature is contained in exactly

\* aggr Lists the sub-features of a feature.

variation points that are associated with the FMFeature. This attribute is meant as a hint for the development

points that are associated with the FMFeature. This attribute is meant as a hint for the development process.

dependencies on other FMFeatures, or conflicts with other FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if all its relations are fulfilled.

its restrictions evaluates to true.

only be part of a FMFeatureSelectionSet if at least one of

BindingTimeEnum 0..1 attr Defines an upper bound for the binding time of the

process.

BindingTimeEnum 0..1 attr Defines a lower bound for the binding time of the variation

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

<span id="page-23-6"></span>attributeDef [FMAttributeDef](#page-25-4) \* aggr This defines the attributes of the given feature.

<span id="page-23-9"></span>relation [FMFeatureRelation](#page-33-3) \* aggr Defines relations for FMFeatures, for example

<span id="page-23-8"></span>restriction [FMFeatureRestriction](#page-31-1) \* aggr Defines restrictions for FMFeatures. A FMFeature can

**Table 4.2: FMFeature**

<span id="page-23-2"></span>**[TPS\_FMDT\_00042] Purpose of [FMFeature](#page-23-3)** dA [FMFeature](#page-23-3) describes an essential characteristic of a product, as defined in [\[TPS\\_FMDT\\_00002\]](#page-15-1).c*[\(RS\\_FMDT\\_00002\)](#page-69-3)*

24 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Then the following condition shall hold: r ∈ {f1, f2, . . . , fn}.c*()*

one parent, and any number of children, including zero.

**Tags:** atp.recommendedPackage=FMFeatureModels

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

A [FMFeature](#page-23-3) aggregates the following elements:

<span id="page-23-3"></span>one FMFeatureModel.

*Element*, *[Referrable](#page-77-0)*

<span id="page-23-7"></span>[Decomposition](#page-26-4)

role [feature](#page-21-6).

model as a subfeature.

*Class* **FMFeature**

*Aggregated by* ARPackage.element

decomposition [FMFeature](#page-26-4)

maximum IntendedBinding

minimum IntendedBinding

<span id="page-23-4"></span>Time

<span id="page-23-5"></span>Time

<span id="page-23-1"></span>**4.2 Class [FMFeature](#page-23-3)**

**[FMFeatureDecomposition](#page-26-4)** A *decomposition* defines how features are organized

**[FMFeatureRestriction](#page-31-1)** A *restriction* contains a formula that constrains the inclu-

**[FMFeatureRelation](#page-33-3)** A *relation* expresses constraints among features. A relation

**[FMAttributeDef](#page-25-4)** An *attribute* defines a numerical attribute of a feature. Attributes

[FMFeature](#page-23-3) has two attributes, [maximumIntendedBindingTime](#page-23-4) and [minimu](#page-23-5)[mIntendedBindingTime](#page-23-5), which specify the intended binding time for the variation

<span id="page-24-1"></span>**[TPS\_FMDT\_00039] Name of a [FMFeature](#page-23-3)** dThe attribute [shortName](#page-77-1) may be used to identify a feature. Furthermore, the attribute [longName](#page-74-1) may be used to provide a

<span id="page-24-2"></span>**[TPS\_FMDT\_00040] Description for a [FMFeature](#page-23-3)** dThe attributes [introduction](#page-74-2) and [desc](#page-74-3) may be used to provide a human readable description for a [FMFeature](#page-23-3).c

• [introduction](#page-74-2) [TPS\_GST\_00103] contains introductory documentation about

• [desc](#page-74-3) [TPS\_GST\_00100] contains a brief description about *what the feature is*.

The attributes [shortName](#page-77-1), [longName](#page-74-1), [introduction](#page-74-2) and [desc](#page-74-3) are not visible in Figure [4.1,](#page-20-3) but stem from the fact that [FMFeature](#page-23-3) is based on [ARElement](#page-70-2), which in

25 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

As outlined in [\[1\]](#page-10-0), [introduction](#page-74-2) and [desc](#page-74-3) are intended to be used as follows:

actual value may be further refined in a feature selection (Section [5\)](#page-37-0).

are used by restrictions (see Section [4.5\)](#page-30-3) and feature maps (see Section [6](#page-49-0) [6.4\)](#page-52-1). Features themselves define only the attribute and an optional default value; the

points from one feature to one or more other features and defines a relationship between these features. For example, relationships may be used to express that one feature *requires* another feature, or *conflicts* with several other features.

*mandatory*, *optional*, *alternative* and *multiple*-features.

selection if at least one its restrictions evaluates to *true*.

Feature restrictions are described in Section [4.5.](#page-30-3)

Feature relations are described in Section [4.6.](#page-32-4)

Feature attributes are described in Section [4.3.](#page-25-3)

<span id="page-24-0"></span>**4.2.1 Name and Documentation of a Feature**

*how the feature may be used*.

turn is based on [Identifiable](#page-73-0) and [Referrable](#page-77-0).

*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

points that are associated with this feature (see Section [4.2.2\)](#page-25-0).

human readable name for a [FMFeature](#page-23-3).c*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

Feature decomposition is described in Section [4.4.](#page-26-3)

hierarchically. It also imposes certain constraints among features: there are

sion of a feature into a valid *feature selection* ([\[TPS\\_FMDT\\_00030\]](#page-47-2)). There may also be more than one restriction. A feature may only be part of a valid feature

The class [FMFeature](#page-23-3) contains two optional attributes [minimumIntendedBind](#page-23-5)[ingTime](#page-23-5) and [maximumIntendedBindingTime](#page-23-4), which define lower and upper bounds for the intended binding time (binding times are explained in the AUTOSAR

<span id="page-25-1"></span>**[TPS\_FMDT\_00054] Semantics of attributes [minimumIntendedBindingTime](#page-23-5) and [maximumIntendedBindingTime](#page-23-4)** dLet f be a [FMFeature](#page-23-3) and V be the set of affected variation points of f as defined in [\[TPS\\_FMDT\\_00038\]](#page-58-0). Then the following

1. If the attribute [minimumIntendedBindingTime](#page-23-5) exists and has value min, then

2. If the attribute [maximumIntendedBindingTime](#page-23-4) exists and has value max, then

[\[TPS\\_FMDT\\_00054\]](#page-25-1) refers to the variation points that are associated with a [FMFea](#page-23-3)[ture](#page-23-3). This information is not available through a [FMFeatureModel](#page-20-2), but is defined in a [FMFeatureMap](#page-52-2) (see Section [6\)](#page-49-0). Hence, the attributes [minimumIntendedBind](#page-23-5)[ingTime](#page-23-5) and [maximumIntendedBindingTime](#page-23-4) can only be interpreted when a [FM-](#page-52-2)

<span id="page-25-2"></span>**[TPS\_FMDT\_00024] Attributes [maximumIntendedBindingTime](#page-23-4) and [minimu](#page-23-5)[mIntendedBindingTime](#page-23-5) are only a hint** dThe values of [maximumIntendedBind](#page-23-4)[ingTime](#page-23-4) and [minimumIntendedBindingTime](#page-23-5) are only meant as a hint for the development process to guide the selection of correct variability implementation.c*[\(RS\\_-](#page-69-3)*

Each [FMFeature](#page-23-3) aggregates zero or more [FMAttributeDef](#page-25-4) elements, each of

<span id="page-25-7"></span><span id="page-25-6"></span><span id="page-25-5"></span>defaultValue Numerical 0..1 attr This represents the default value of the attribute. max Limit 0..1 attr Maximum possible value for the value of this attribute min Limit 0..1 attr Minimum possible value for the value of this attribute **Table 4.3: FMAttributeDef**

26 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Methodology[\[3\]](#page-10-2)) of the variation points that are associated with the [FMFeature](#page-23-3).

<span id="page-25-0"></span>**4.2.2 Intended Binding Time**

min ≤ bindingtime(v).

bindingtime(v) ≤ max.

[FeatureMap](#page-52-2) is also available.

<span id="page-25-3"></span>**4.3 Attributes of a Feature**

which defines an attribute of a feature.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Note* This metaclass represents the ability to define attributes for a feature.

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

<span id="page-25-4"></span>*Class* **FMAttributeDef**

*Aggregated by* [FMFeature](#page-23-3)[.attributeDef](#page-23-6)

*[FMDT\\_00002\)](#page-69-3)*

c*[\(RS\\_FMDT\\_00002,](#page-69-3) [RS\\_FMDT\\_00015\)](#page-69-10)*

conditions are implied for every variation point v ∈ V :

<span id="page-26-0"></span>**[constr\_3657] Multiplicity of [FMAttributeDef](#page-25-4).[max](#page-25-5) and [FMAttributeDef](#page-25-4).[min](#page-25-6)**

<span id="page-26-1"></span>**[TPS\_FMDT\_00051] Purpose of [FMAttributeDef](#page-25-4)** d[FMAttributeDef](#page-25-4) defines attributes for features. Each [FMAttributeDef](#page-25-4) contains an optional [defaultValue](#page-25-7) and defines limits for its value with the attributes [max](#page-25-5) and [min](#page-25-6).c*[\(RS\\_FMDT\\_00009\)](#page-69-11)*

<span id="page-26-2"></span>**[constr\_5026] Semantics of attributes [max](#page-25-5) and [min](#page-25-6) in class [FMAttributeDef](#page-25-4)** dThe following conditions shall hold for all instances of the class [FMAttributeDef](#page-25-4):

• [min](#page-25-6) < [defaultValue](#page-25-7) ≤ [max](#page-25-5) ([min](#page-25-6) is an open interval, [max](#page-25-5) is a closed interval)

• [min](#page-25-6) ≤ [defaultValue](#page-25-7) < [max](#page-25-5) ([min](#page-25-6) is a closed interval, [max](#page-25-5) is an open interval)

Since [FMAttributeDef](#page-25-4)s are [Identifiable](#page-73-0)s, they have a [shortName](#page-77-1) that can be

Each [FMFeature](#page-23-3) aggregates one or more [FMFeatureDecomposition](#page-26-4) elements. A [FMFeatureDecomposition](#page-26-4) contains references to other features, and thus establishes a hierarchical organization of features. This hierarchy imposes certain restrictions on [FMFeature](#page-23-3)s, for example declares some features as optional or mutually exclusive. It may also connect one [FMFeatureModel](#page-20-2) to another [FMFeatureModel](#page-20-2)

*Note* A FMFeatureDecomposition describes dependencies between a list of features and their parent feature

<span id="page-26-5"></span>category CategoryString 0..1 attr The category of a FMFeatureDecomposition defines the

<span id="page-26-6"></span>feature [FMFeature](#page-23-3) \* ref The features that are affected by the dependency defined

5

27 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-26-4"></span>(i.e., the FMFeature that aggregates the FMFeatureDecomposition). The kind of dependency is defined

type of dependency that is defined by the FMFeature Decomposition. There are four different categories: MANDATORYFEATURE, OPTIONALFEATURE, ALTERNATIVEFEATURE, and MULTIPLEFEATURE.

by the FMFeatureDecomposition.

• [min](#page-25-6) ≤ [defaultValue](#page-25-7) ≤ [max](#page-25-5) ([min](#page-25-6) and [max](#page-25-5) are both closed intervals)

• [min](#page-25-6) < [defaultValue](#page-25-7) < [max](#page-25-5) ([min](#page-25-6) and [max](#page-25-5) are both open intervals)

An example on how to use attributes is presented in Section [5.2.3.1.](#page-42-0)

<span id="page-26-3"></span>**4.4 Class [FMFeatureDecomposition](#page-26-4)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

by the attribute category.

c*()*

used as the name of the attribute.

by referring to its [root](#page-21-7) feature.

*Base ARObject*

*Class* **FMFeatureDecomposition**

*Aggregated by* [FMFeature](#page-23-3)[.decomposition](#page-23-7)

dFor each [FMAttributeDef](#page-25-4) the attributes [max](#page-25-5) and [min](#page-25-6) shall exist.c*()*

defines the maximum number of features allowed.

defines the minimum number of features allowed.

0

, and f

0

is a *child feature* of

4

<span id="page-27-8"></span>max [PositiveInteger](#page-75-1) 0..1 attr For a dependency of category MULTIPLEFEATURE, this

<span id="page-27-7"></span>min [PositiveInteger](#page-75-1) 0..1 attr For a dependency of category MULTIPLEFEATURE, this

**Table 4.4: FMFeatureDecomposition**

<span id="page-27-0"></span>**[constr\_3658] Multiplicity of [FMFeatureDecomposition](#page-26-4).[category](#page-26-5)** dFor each

<span id="page-27-1"></span>**[constr\_3659] Multiplicity of [FMFeatureDecomposition](#page-26-4).[feature](#page-26-6)** dFor each [FM-](#page-26-4)[FeatureDecomposition](#page-26-4) at least one reference in the role [feature](#page-26-6) shall exist.c*()*

<span id="page-27-2"></span>**[TPS\_FMDT\_00041] Purpose of [FMFeatureDecomposition](#page-26-4)** dEach [FMFeature](#page-23-3) aggregates zero or more [FMFeatureDecomposition](#page-26-4) elements in the role [decom](#page-23-7)[position](#page-23-7). [FMFeatureDecomposition](#page-26-4) thus establishes a hierarchical organization

A [FMFeature](#page-23-3) that has no [FMFeatureDecomposition](#page-26-4) is a *leaf* in the feature tree.

<span id="page-27-4"></span>**[TPS\_FMDT\_00014] Definition of** *Parent Feature***,** *Child Feature* dLet f be a [FMFea](#page-23-3)[ture](#page-23-3) which aggregates a [FMFeatureDecomposition](#page-26-4) that references a [FMFeature](#page-23-3)

Each feature has at most one *parent* feature, but can have any number of child features, including zero. This is established by the fact that a feature model is organized

<span id="page-27-5"></span>**[constr\_5005] [FMFeature](#page-23-3) shall not be referenced from more than one [FMFea](#page-26-4)[tureDecomposition](#page-26-4)** dLet f be a [FMFeature](#page-23-3) that is referenced from a [FMFeature-](#page-26-4)[Decomposition](#page-26-4) in the role [feature](#page-26-6). Then no other [FMFeatureDecomposition](#page-26-4)

Constraint [\[constr\\_5005\]](#page-27-5) makes sure that every [FMFeature](#page-23-3) has at most one parent feature (the number of child features is not limited for obvious reasons). This paves the way for the following definition of the underlying graph of a [FMFeatureModel](#page-20-2), which

<span id="page-27-6"></span>**[TPS\_FMDT\_00034] Definition of** *Underlying Graph* **of a [FMFeatureModel](#page-20-2)** dLet F be a [FMFeatureModel](#page-20-2) and {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-3)s that are refer-

V = {f1, f2, . . . , fn}

28 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-27-3"></span>**4.4.1 Constraints and Terminology for [FMFeatureDecomposition](#page-26-4)**

in the role [feature](#page-26-6). Then f is the *parent feature* of f

as a tree, as determined by constraint [\[constr\\_5021\]](#page-28-0) below.

Then the *underlying graph* of F is a graph G = (V, E) where

[FMFeatureDecomposition](#page-26-4) the attribute [category](#page-26-5) shall exist.c*()*

*Class* **FMFeatureDecomposition**

of [FMFeature](#page-23-3)s.c*[\(RS\\_FMDT\\_00005\)](#page-69-8)*

shall reference f in the role [feature](#page-26-6).c*()*

is in fact an underlying tree.

enced from F in the role [feature](#page-21-6).

f 0

f.c*[\(RS\\_FMDT\\_00005\)](#page-69-8)*

is the parent feature of fj}

<span id="page-28-0"></span>**[constr\_5021] The underlying graph of a feature model shall be a tree.** dLet F be a [FMFeatureModel](#page-20-2) and G be the underlying graph of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-27-6). Then G shall be a tree. Hence, we also refer to G as the

<span id="page-28-1"></span>**[constr\_5022] The root feature of a [FMFeatureModel](#page-20-2) refers to the root of the underlying tree.** dLet F be a [FMFeatureModel](#page-20-2) and G be the underlying tree of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-27-6). Furthermore, let r be the [FMFeature](#page-23-3) referred to by

The attribute [category](#page-26-5) of a [FMFeatureDecomposition](#page-26-4) defines the semantics for the [FMFeature](#page-23-3)s referenced in the role [feature](#page-26-6). We define four categories for [FM-](#page-26-4)[FeatureDecomposition](#page-26-4), namely MANDATORYFEATURE, OPTIONALFEATURE, AL-

<span id="page-28-3"></span>• **[TPS\_FMDT\_00015] MANDATORYFEATURE** dAll [FMFeature](#page-23-3)s referenced in the role [feature](#page-26-6) from a [FMFeatureDecomposition](#page-26-4) that has the [category](#page-26-5) MANDATORYFEATURE *shall* be present in a feature selection if and only if its par-

<span id="page-28-4"></span>• **[TPS\_FMDT\_00016] OPTIONALFEATURE** d[FMFeature](#page-23-3)s referenced in the role [feature](#page-26-6) from a [FMFeatureDecomposition](#page-26-4) that has the [category](#page-26-5) OPTION-ALFEATURE *may* be present in a feature selection if and only if its parent [FMFea-](#page-23-3)

<span id="page-28-5"></span>• **[TPS\_FMDT\_00017] ALTERNATIVEFEATURE** dExactly one of the [FMFeature](#page-23-3)s referenced in the role [feature](#page-26-6) from a [FMFeatureDecomposition](#page-26-4) that has the [category](#page-26-5) ALTERNATIVEFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-3) is included in the feature selection.c*[\(RS\\_FMDT\\_-](#page-69-12)*

<span id="page-28-6"></span>• **[TPS\_FMDT\_00018] MULTIPLEFEATURE** dOne or more of the [FMFeature](#page-23-3)s referenced in the role [feature](#page-26-6) from a [FMFeatureDecomposition](#page-26-4) that has the [category](#page-26-5) MULTIPLEFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-3) is included in the feature selection. This is further constrained by the attributes [min](#page-27-7) and [max](#page-27-8) (see [\[TPS\\_FMDT\\_00012\]](#page-29-2) and

29 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

ent [FMFeature](#page-23-3) is included in the feature selection.c*[\(RS\\_FMDT\\_00006\)](#page-69-12)*

[ture](#page-23-3) is included in the feature selection.c*[\(RS\\_FMDT\\_00006\)](#page-69-12)*

and

c*[\(RS\\_FMDT\\_00005\)](#page-69-8)*

*underlying tree* of F.c*()*

*[00006\)](#page-69-12)*

E = {(f<sup>i</sup>

the [root](#page-21-7) feature of the [FMFeatureModel](#page-20-2).

<span id="page-28-2"></span>**4.4.2 Categories of Feature Decompositions**

TERNATIVEFEATURE and MULTIPLEFEATURE:

[\[constr\\_5013\]](#page-29-3)).c*[\(RS\\_FMDT\\_00006\)](#page-69-12)*

These definitions are formalized in [\[TPS\\_FMDT\\_00046\]](#page-29-0).

, f<sup>j</sup> ) | f<sup>i</sup>

Then the node in G which corresponds to r is the root of the tree G.c*()*

<span id="page-29-0"></span>**[TPS\_FMDT\_00046] Semantics of [FMFeatureDecomposition](#page-26-4)** dLet S be a set of [FMFeature](#page-23-3)s and let f, f1, f2, . . . , f<sup>n</sup> be [FMFeature](#page-23-3)s where f is the parent feature for f1, f2, . . . , fn. Furthermore, let d be the [FMFeatureDecomposition](#page-26-4) that is aggregated by f in the role [decomposition](#page-23-7) where {f1, f2, . . . , fn} are all referenced from d

Based on the [category](#page-26-5) of the [FMFeatureDecomposition](#page-26-4) d, the following condi-

Note that [\[TPS\\_FMDT\\_00046\]](#page-29-0) does not *require* that the conditions are fulfilled. Only if S is a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-47-2)), then all conditions have to be fulfilled. This is necessary because a feature selection may be incomplete, for example if features are selected in a step-by-step process where only the "final" feature

If the optional attributes [min](#page-27-7) and [max](#page-27-8) are present, they restrict how many *multiple*

<span id="page-29-2"></span>**[TPS\_FMDT\_00012] Default values for attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDe](#page-26-4)[composition](#page-26-4)** dIf [min](#page-27-7) and [max](#page-27-8) are missing, then the values 1 (for [min](#page-27-7)) and ∞ (for

In other words, if [min](#page-27-7) and [max](#page-27-8) are not specified, then a valid feature selection shall contain at least one of the features, but there is no upper bound. Technically, ∞ in [\[TPS\\_FMDT\\_00012\]](#page-29-2) translates to the maximum number that can be represented by

<span id="page-29-3"></span>**[constr\_5013] Attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDecomposition](#page-26-4) reserved for [category](#page-26-5) MULTIPLEFEATURE** dThe optional attributes [min](#page-27-7) and [max](#page-27-8) of [FMFea](#page-26-4)[tureDecomposition](#page-26-4) are only allowed to be present if the [category](#page-26-5) of the [FMFea-](#page-26-4)

30 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[max](#page-27-8)) are assumed in [\[TPS\\_FMDT\\_00046\]](#page-29-0).c*[\(RS\\_FMDT\\_00007\)](#page-69-13)*

[tureDecomposition](#page-26-4) is MULTIPLEFEATURE.c*()*

in the role [feature](#page-26-6).

**MANDATORYFEATURE**

**OPTIONALFEATURE**

**MULTIPLEFEATURE**

c*[\(RS\\_FMDT\\_00006\)](#page-69-12)*

selection fulfills all constraints.

<span id="page-29-1"></span>**4.4.3 Attributes [min](#page-27-7) and [max](#page-27-8)**

features may be selected.

[PositiveInteger](#page-75-1).

**ALTERNATIVEFEATURE**

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = n

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = 1

f ∈ S ⇔ 0 ≤| {f1, f2, . . . , fn} ∩ S | ≤ n

f ∈ S ⇔ min ≤ | {f1, f2, . . . , fn} ∩ S | ≤ max

tions are defined:

<span id="page-30-0"></span>**4.4.4 Hierarchical decomposition of Feature Models**

feature.

c*()*

a tree.

[\[constr\\_5021\]](#page-28-0)).

There is a special case where [FMFeatureDecomposition](#page-26-4) may reference a feature in another [FMFeatureModel](#page-20-2). This is useful for hierarchical decomposition of [FM-](#page-20-2)[FeatureModel](#page-20-2)s. However, this is only allowed if the referenced feature is the [root](#page-21-7)

<span id="page-30-1"></span>**[constr\_5010] [FMFeatureDecomposition](#page-26-4) may refer to a root feature of another feature model, but only once.** dLet f<sup>A</sup> be a [FMFeature](#page-23-3) that is referenced by [FM-](#page-20-2)[FeatureModel](#page-20-2) A in the role [feature](#page-21-6), but is also referenced from a [FMFeatureDe](#page-26-4)[composition](#page-26-4) that is aggregated by a [FMFeature](#page-23-3) f<sup>B</sup> in the role [decomposition](#page-23-7).

Furthermore, let B be the [FMFeatureModel](#page-20-2) that references f<sup>B</sup> in the role [feature](#page-21-6)

2. There is no other [FMFeatureDecomposition](#page-26-4) (neither in B nor in any other

The second condition in [\[constr\\_5010\]](#page-30-1) is necessary to make sure that the overall structure of the combined feature models is still a tree (see also [\[TPS\\_FMDT\\_00034\]](#page-27-6) and

We could also have defined feature models such that [FMFeatureModel](#page-20-2) aggregates a single [FMFeature](#page-23-3) (the [root](#page-21-7) feature), and [FMFeatureModel](#page-20-2) then recursively aggregates other [FMFeature](#page-23-3)s. With this approach, several of the constraints defined earlier in this section would have been unnecessary because this aggregation naturally forms

However, this approach would not work for the decomposition of feature models as described in Section [4.4.4.](#page-30-0) In this case, a [FMFeatureDecomposition](#page-26-4) refers to the [root](#page-21-7) of a different [FMFeatureModel](#page-20-2). This cannot easily be done by aggregation.

The hierarchy established by [FMFeatureDecomposition](#page-26-4) (see Section [4.4\)](#page-26-3) covers many use cases for constraining the inclusion of a feature into a feature selection.

There are however circumstances where more elaborate constraints are necessary. [FMFeatureDecomposition](#page-26-4) defines constraints for features which share the same *parent* features. For example, it may express that several features are *alternatives*

31 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

with A 6= B. That is, f<sup>A</sup> and f<sup>B</sup> belong to different feature models.

[FMFeatureModel](#page-20-2)) that references f<sup>B</sup> in the role [feature](#page-26-6).

<span id="page-30-2"></span>**4.4.5 Why use referencing for [FMFeature](#page-23-3) instead of aggregation?**

Then *both* the following conditions shall hold:

1. f<sup>A</sup> is referenced from A in the role [root](#page-21-7).

<span id="page-30-3"></span>**4.5 Class [FMFeatureRestriction](#page-31-1)**

within the context of their parent (typically, a "Car" either contains a "Diesel" or a "Gasoline" engine, but not both), but it cannot express that a [FMFeature](#page-23-3) depends on another

A [FMFeature](#page-23-3) may aggregate a number of [FMFeatureRestriction](#page-31-1) elements that further limit its inclusion in a feature selection. A [FMFeatureRestriction](#page-31-1) aggregates a boolean[1](#page-31-2) expression in the role [restriction](#page-31-3) which constrains whether a

More precisely, a feature may only become part of a feature selection if *at least one* of its restrictions evaluate to *true*. That is, all the restrictions are merged into a single boolean expression; the individual restrictions are combined by a ∨ operator. For

*Note* Defines restrictions for FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if at least

**Table 4.5: FMFeatureRestriction**

<span id="page-31-0"></span>**[TPS\_FMDT\_00045] Semantics of [FMFeatureRestriction](#page-31-1)** dLet S be a feature selection for a [FMFeatureModel](#page-20-2), and f be a [FMFeature](#page-23-3) with a set of [FMFeatur](#page-31-1)[eRestriction](#page-31-1)s {R1, R2, . . . , Rn}. Let {C1, C2, . . . , Cn} be the [FMFormulaByFea-](#page-60-2)

f ∈ S ⇒ C<sup>1</sup> = true ∨ C<sup>2</sup> = true ∨ . . . ∨ C<sup>n</sup> = true

Note that [\[TPS\\_FMDT\\_00045\]](#page-31-0) only *defines* a condition, but does not require that the condition is fulfilled by the feature selection. Only a *valid feature selection*

The condition stated in [\[TPS\\_FMDT\\_00045\]](#page-31-0) works only in one direction. Even if all conditions are *true*, a specific feature may still be left out of a valid feature selection. On the contrary, if the feature is contained in a valid feature selection, at least one restriction has to be true. This is different from a [FMFeatureRelation](#page-33-3), which may

We do not impose further constraints on the restrictions that can be used with [FMFea](#page-31-1)[tureRestriction](#page-31-1). This means that it is in the responsibility of the creator[2](#page-31-4) of the

32 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-31-1"></span>0..1 aggr A formula that contains the actual restriction.

[FMFeature](#page-23-3) accross the tree, or contradicts a combination of two other features.

particular feature is allowed to become part of a [FMFeatureSelection](#page-39-3).

simlicity, there are no priorities among the restrictions.

one of its restrictions evaluate to true. *Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

[turesAndAttributes](#page-60-2) elements that are aggregated by R<sup>i</sup>

(see [\[TPS\\_FMDT\\_00030\]](#page-47-2)) requires that the condition is fulfilled.

force a feature to be part of a valid feature selection (see Section [4.6\)](#page-32-4).

<span id="page-31-4"></span><sup>2</sup>The creator of the restriction can be one or more people, or even a tool.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

Then the feature defines the following condition:

<span id="page-31-2"></span>I.e., its value is interpreted as a boolean value.

*Class* **FMFeatureRestriction**

*Aggregated by* [FMFeature](#page-23-3)[.restriction](#page-23-8)

<span id="page-31-3"></span>restriction [FMConditionByFeatures](#page-61-5) [AndAttributes](#page-61-5)

c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

1

AUTOSAR FO R23-11

in the role [restriction](#page-31-3).

restriction to make sure that no circular dependencies or conflicts are introduced. For example, it is perfectly legal for a feature f to have the restriction 6= f, although this

Because [FMFeatureRestriction](#page-31-1) is based on [Identifiable](#page-73-0), it may contain the

<span id="page-32-1"></span>**[TPS\_FMDT\_00062] Identifying [FMFeatureRestriction](#page-31-1)s** dThe attribute [short-](#page-77-1)[Name](#page-77-1) can be used to distinguish relations in case a [FMFeature](#page-23-3) aggregates several

<span id="page-32-2"></span>**[TPS\_FMDT\_00063] Documenting [FMFeatureRestriction](#page-31-1)s** dThe attributes [in](#page-74-2)[troduction](#page-74-2) and [desc](#page-74-3) may be used to provide a human readable description for a

f1&&f2&&f<sup>3</sup>

This restriction defines that f may only be part of a feature selection if f1, f<sup>2</sup> and f<sup>3</sup> are also included in that feature selection. This cannot be expressed with a feature tree because f would have to be a mandatory child of all three features, which is clearly a

On the opposite side, it would be possible to define mandatory, optional, alternative and multiple features solely with restrictions. For example, the fact that features f and

<sup>0</sup> are mutually exclusive (that is, alternate features) could be expressed by assigning

By extending this approach, it would be possible to replace the different categories defined for [FMFeatureDecomposition](#page-26-4) in Section [4.4.](#page-26-3) We did not follow this direction because it would be easy to generate such restrictions from a decomposition, but it would be hard to translate them back into decompositions without proper annotation.

As we have seen in Section [4.5,](#page-30-3) a [FMFeatureRestriction](#page-31-1) is a boolean expression that restricts whether a feature may be included in a feature selection or not. In this section, we define [FMFeatureRelation](#page-33-3)s, which work differently in that they impose

33 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0 .

to f and the restriction ¬f to f

may not very useful because the feature can never be selected.

optional attributes [shortName](#page-77-1), [introduction](#page-74-2), and [desc](#page-74-3).

[FMFeatureRestriction](#page-31-1)s.c*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

[FMFeatureRestriction](#page-31-1).c*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

Consider a feature f that has the following restriction:

<span id="page-32-3"></span>**4.5.2 Example**

the restriction ¬f

f

violation of the tree structure.

0

<span id="page-32-4"></span>**4.6 Class [FMFeatureRelation](#page-33-3)**

requirements instead of restrictions.

<span id="page-32-0"></span>**4.5.1 Identifying and documenting [FMFeatureRestriction](#page-31-1)s**

For example, the relation F<sup>1</sup> requiresF<sup>2</sup> states that the inclusion of feature F<sup>1</sup> in a feature selection *requires* that feature F<sup>2</sup> is also selected. Similarly, the relation F<sup>1</sup> excludes F<sup>2</sup> states that if feature F<sup>1</sup> is part of a feature selection then it is *required* that feature F<sup>2</sup>

Relations are implemented by the class [FMFeatureRelation](#page-33-3). A [FMFeatureRela](#page-33-3)[tion](#page-33-3) refers to a number of [FMFeature](#page-23-3)s in the role [feature](#page-33-4); these are the target

*Note* Defines relations for FMFeatures, for example dependencies on other FMFeatures, or conflicts with other

**Table 4.6: FMFeatureRelation**

<span id="page-33-0"></span>**[constr\_3660] Multiplicity of [FMFeatureRelation](#page-33-3).[feature](#page-33-4)** dFor each [FMFea-](#page-33-3)

<span id="page-33-1"></span>**[TPS\_FMDT\_00020] Structure of [FMFeatureRelation](#page-33-3)** dA [FMFeatureRelation](#page-33-3)

<sup>0</sup> which R refers to in the role [feature](#page-33-4).

If R refers to features {f1, f2, . . . , fn} in the role [feature](#page-33-4), then R establishes n such

The particular type of a relation is specified by its [category](#page-74-4) attribute, which is covered in Section [4.6.1.](#page-34-0) We have defined a number of predefined relation types, which are

<span id="page-33-2"></span>**[constr\_5001] [FMFeatureRelation](#page-33-3) shall not establish self-references** dA [FM-](#page-33-3)[FeatureRelation](#page-33-3) that is aggregated by a [FMFeature](#page-23-3) f shall not reference f in the

[\[constr\\_5001\]](#page-33-2) helps to avoid conflicting relations such as "f conflicts f". Note that [\[con](#page-33-2)[str\\_5001\]](#page-33-2) cannot prevent *all* possible conflicts; for example a feature f might require

[lation](#page-33-3) is designed to be extensible (see [\[TPS\\_FMDT\\_00023\]](#page-34-2)), it is not feasible to

34 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<sup>0</sup> which in turn conflicts with f. Since the [category](#page-74-4) of a [FMFeatureRe-](#page-33-3)

[tureRelation](#page-33-3) at least one reference in the role [feature](#page-33-4) shall exist.c*()*

<span id="page-33-4"></span>feature [FMFeature](#page-23-3) \* ref The FMFeature that is targeted by this FMFeature

<span id="page-33-3"></span>FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if all its relations are fulfilled.

Relation.

0..1 aggr If given, the condition shall evaluate to true, in order for the FMFeatureRelation to be active.

> 0 .

is not present.

features of the relation.

*Class* **FMFeatureRelation**

*Aggregated by* [FMFeature](#page-23-3)[.relation](#page-23-9)

<span id="page-33-5"></span>restriction [FMConditionByFeatures](#page-61-5) [AndAttributes](#page-61-5)

2. The [FMFeature](#page-23-3) f

listed in Section [4.6.3.](#page-34-6)

a feature f

binary relations.c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

R establishes a binary relation between two features:

A [FMFeatureRelation](#page-33-3) is always directed from f to f

Obviously, a feature shall not establish a relation to itself.

formulate constraints that cover all possible conflicts.

role [feature](#page-33-4). In other words: self-references are not allowed.c*()*

1. The [FMFeature](#page-23-3) f which aggregates R.

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

Because a [FMFeatureRelation](#page-33-3) is an [Identifiable](#page-73-0), it has a [category](#page-74-4) attribute.

<span id="page-34-1"></span>**[TPS\_FMDT\_00021] [category](#page-74-4) attribute of [FMFeatureRelation](#page-33-3)** dThe attribute [category](#page-74-4) of a [FMFeatureRelation](#page-33-3) specifies the kind of relation that is imple-

<span id="page-34-2"></span>**[TPS\_FMDT\_00023] Extensibility of [category](#page-74-4) attribute of [FMFeatureRelation](#page-33-3)** dThe attribute [category](#page-74-4) of [FMFeatureRelation](#page-33-3) can be extended by proprietary relation types that go beyond those that are defined in this section.c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

For example, a company may define proprietary relations that are only used in-house (or shared with selected customers). It is obviously no longer possible to safely exchange such a model with *everybody*, but it is a valid use case for a limited audience.

Because [FMFeatureRelation](#page-33-3) is based on [Identifiable](#page-73-0), it may contain the op-

<span id="page-34-4"></span>**[TPS\_FMDT\_00052] Identifying [FMFeatureRelation](#page-33-3)s** dThe attribute [shortName](#page-77-1) can be used to distinguish relations in case a [FMFeature](#page-23-3) aggregates several [FMFea-](#page-33-3)

<span id="page-34-5"></span>**[TPS\_FMDT\_00061] Documenting [FMFeatureRelation](#page-33-3)s** dThe attributes [intro](#page-74-2)[duction](#page-74-2) and [desc](#page-74-3) may be used to provide a human readable description for a [FM-](#page-33-3)

<span id="page-34-7"></span>**[TPS\_FMDT\_00019] Predefined values for the [category](#page-74-4) of [FMFeatureRelation](#page-33-3)** dIn the following list, f is the feature that aggregates a [FMFeatureRelation](#page-33-3) R in the role [relation](#page-23-9), and f1, f2, . . . , f<sup>n</sup> are the features that R refers to in the role [feature](#page-33-4).

**REQUIRES** f shall only be part of a feature selection if f1, f2, . . . , f<sup>n</sup> are also part of

**EXCLUDES** If f is part of a feature selection, then f1, f2, . . . , f<sup>n</sup> shall not be part of this

**RECOMMENDED\_FOR** If one or more of the referenced features are selected then it is

**DISCOURAGED\_FOR** Opposite of RECOMMENDED\_FOR: it is not recommended to include this feature if one or more of the referenced features are selected.

35 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Section [4.6.3](#page-34-6) presents an overview of all predefined relations.

<span id="page-34-3"></span>**4.6.2 Identifying and documenting [FMFeatureRelation](#page-33-3)s**

tional attributes [shortName](#page-77-1), [introduction](#page-74-2), and [desc](#page-74-3).

[tureRelation](#page-33-3)s.c*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

[FeatureRelation](#page-33-3).c*[\(RS\\_FMDT\\_00004\)](#page-69-9)*

<span id="page-34-6"></span>**4.6.3 Predefined Relations**

this feature selection.

recommended to also include this one.

feature selection.

<span id="page-34-0"></span>**4.6.1 Attribute [category](#page-74-4)**

mented here.c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

**IMPACTS** Selecting this feature has impact on all of the referenced features. "Impacted

**FUNCTIONAL\_DEPENDENT** There is a functional dependency between this feature and

**PROVIDES** If f1, f2, . . . , f<sup>n</sup> are part of a feature selection, then at least one of

The details for RECOMMENDED\_FOR, DISCOURAGED\_FOR, IMPACTS and FUNC-TIONAL\_DEPENDENT shall be given in attributes [introduction](#page-74-2) and [desc](#page-74-3) because they cannot be formalized. For tools, this means that these relations give hints to the user making the configuration. In contrast, a corresponding restriction can be derived

<span id="page-35-0"></span>**[TPS\_FMDT\_00044] Semantics of [FMFeatureRelation](#page-33-3)** dLet S be a feature selection and f be a [FMFeature](#page-23-3) with a [FMFeatureRelation](#page-33-3) R that references [FMFea](#page-23-3)[ture](#page-23-3)s f1, f2, . . . , f<sup>n</sup> in the role [feature](#page-33-4). Then R defines the following conditions:

, . . . , f<sup>0</sup>

in the role [feature](#page-33-4). Assume that all R<sup>i</sup> have the same [category](#page-74-4), and let

0 <sup>j</sup> ∈ S

All other relations do not define formal relations. Instead, the attributes [introduc](#page-74-2)[tion](#page-74-2) and [desc](#page-74-3) (which exist because [FMFeatureRelation](#page-33-3) is based on [Identifi](#page-73-0)[able](#page-73-0)) may provide a human-readable description of the meaning of the restriction.

<span id="page-35-1"></span><sup>3</sup>The individual R<sup>i</sup> may to refer to additional [FMFeature](#page-23-3)s, but here we are only interested in the

36 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0 1 , f<sup>0</sup> 2

{f1, f2, . . . , fn} = F<sup>1</sup> ∩ F<sup>2</sup> ∩ . . . ∩ F<sup>m</sup> be the common features of all relations R<sup>i</sup>

<sup>m</sup> shall be part of this feature selection.

feature has impact on the selected referenced features.

For the following relation, assume that [FMFeature](#page-23-3)s f

automatically for relations REQUIRES and EXCLUDES.

each of which aggregates a [FMFeatureRelation](#page-33-3) R<sup>i</sup>

the referenced features.

f1, f2, . . . , f<sup>n</sup> are the common[3](#page-35-1)

, . . . , f<sup>0</sup>

c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

**[category](#page-74-4) of** R **is REQUIRES**

**[category](#page-74-4) of** R **is EXCLUDES**

defines the following condition:

**[category](#page-74-4) of** R<sup>i</sup>

c*[\(RS\\_FMDT\\_00008\)](#page-69-14)*

common subset.

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> ∈ S

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> 6∈ S

**is PROVIDES** ∀i ∈ {1, . . . , n} : f<sup>i</sup> ∈ S ⇒ ∃1 ≤ j ≤ m : f

Next, S be a feature selection and f

gregates a [FMFeatureRelation](#page-33-3) R<sup>i</sup>

f 0 1 , f<sup>0</sup> 2

Fi

by" means that if one or more of the referenced features are selected then this

0 1 , f<sup>0</sup> 2

features that all R<sup>i</sup> refer to in the role [feature](#page-33-4).

, . . . , f<sup>0</sup>

<sup>m</sup> be [FMFeature](#page-23-3)s, each of which ag-

. Then R

that references a set of features [FMFeature](#page-23-3)s

AUTOSAR FO R23-11

<sup>m</sup> is a set of features

in the role [relation](#page-23-9), and

in the feature tree. That is, *alternative*

Note that a [FMFeatureRelation](#page-33-3) just *defines* a condition and does not demand that this condition is actually fulfilled. This is because a feature selection might be incomplete. Only in a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-47-2)) the conditions have

In this chapter, we have defined three different ways to introduce relationships between features: the hierarchy (Section [4.4\)](#page-26-3), restrictions (Section [4.5\)](#page-30-3) and relations (Section

1. The *hierarchy* ([FMFeatureDecomposition](#page-26-4)) only affects features of the same

2. Features with *restrictions* ([FMFeatureRestriction](#page-31-1)) depend on other features in the same feature model or even in another feature model. Unlike before, the

This is a more powerful approach than hierarchical dependencies, but restrictions need to be handled with more care than those defined by hierarchy. For example, it is easy to introduce circular dependencies or contradictions with restrictions.

3. *Relations* among features ([FMFeatureRelation](#page-33-3)) may also introduce dependencies between features regardless of their position in the feature tree, but their

However, unlike in a restriction, where a feature depends on other features, a relation may influence other features. If feature A *requires* feature B, then a

<span id="page-36-1"></span><sup>4</sup>More precisely, [FMFeature](#page-23-3) which are referenced from the same [FMFeatureDecomposition](#page-26-4) in

37 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

relative position within the hierarchy does not play a role here.

feature selection which includes A also has to include B.

features only depend on their parent and on siblings that are also alternative features, *multiple* features only depend on their parent and on siblings that are also multiple features, and *optional* and *mandatory* features only depend on their

<span id="page-36-0"></span>**4.7 Hierarchy, Restrictions and Relations**

[category](#page-26-5) that have the same parent[4](#page-36-1)

to be obeyed.

parent.

the role [feature](#page-26-6).

scope is more limited.

[4.6\)](#page-32-4):

A feature model does not describe a single product, but a set of products with common characteristics – a *product line*. An individual product is described by a specific combination of features. To be valid, such a combination of features needs to adhere to the various constrains defined in the feature model: hierarchical structure (Section

<span id="page-37-1"></span>**[TPS\_FMDT\_00060] Purpose of [FMFeatureSelectionSet](#page-43-3)** dIn AUTOSAR, a set of features that describes a product is implemented by the class [FMFeatureSelec-](#page-43-3)

[4.4\)](#page-26-3), restrictions (Section [4.5\)](#page-30-3), and relations (Section [4.6\)](#page-32-4).

ARElement FMFeatureModel

«atpSplitable» +feature 0..\*

ARElement

+featureModel 0..\*

> +feature 0..1

+attributeDef 0..\* +attributeValue 0..\*

+definition 0..1

«atpIdentityContributor»

**Figure 5.1: Class [FMFeatureSelectionSet](#page-43-3)**

38 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Identifiable

<span id="page-37-0"></span>**5 Feature Selection**

[tionSet](#page-43-3).c*[\(RS\\_FMDT\\_00003\)](#page-69-4)*

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

FMAttributeDef

+ defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

AUTOSAR FO R23-11

ARElement

+include 0..\*

Identifiable

«enumeration» FMFeatureSelectionState

 selected deselected undecided

FMAttributeValue

FMFeatureSelectionSet

FMFeatureSelection + maximumSelectedBindingTime: BindingTimeEnum [0..1] + minimumSelectedBindingTime: BindingTimeEnum [0..1]

+selection 0..\*

+ value: Numerical [0..1]

+ state: FMFeatureSelectionState [0..1]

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

<span id="page-38-0"></span>**5.1 Example**

Engine

Doors

Two Doors

Four Doors

Convertible

Electric window lift

engine, while the *Family Edition* uses a diesel engine.

specific variants of *Sports Edition* or *Family Edition*.

, as indicated by the plus sign in example [5.1.](#page-38-1)

Halogen lights

Sunroof

a variant[1](#page-38-2)

feature model.

<span id="page-38-2"></span>1

Gasoline Engine

Engine Controller

Gasoline Engine Controller

Diesel Engine Controller

Diesel Engine

<span id="page-38-1"></span>Table [5.1](#page-38-1) shows an example for a feature selection.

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

We are re-using the example feature model [1.1](#page-12-2) from Section [1.3](#page-12-0) here. In our example, two feature selections are defined: *Sports Edition* and *Family Edition*, which correspond to two different car models. Some features, for example the halogen lights, are available in both models, while others are different: then *Sports Edition* uses a gasoline

So, in its basic form, a feature selection is simply a list of features that are included in

In our specification, we also allow variants to inherit from other variants. For example, all feature selections that are specific for a particular country (the famous "wheel on left/right side" distinction) may be contained in a separate feature model. A car model that is destined for a particular country can then simply include the country specific

In our example, there are only variants for models of complete cars. This is of course an oversimplification; in the real world, variants are much more fine granular. For example, there could be country

39 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Note that a FMFeatureSelection cannot include two FMAttributeValues that refer to the same FMAttributeDef

variation points that are associated with the FMFeature, and refines its maximumIntendedBindingTime. This attribute is meant as a hint for the development process.

points that are associated with the FMFeature, and refines its minimumIntendedBindingTime. This attribute is

FMFeatureSelection contributes to the FMFeature SelectionSet. A FMFeature may have the state selected,

meant as a hint for the development process.

<span id="page-39-0"></span>**5.2 Class [FMFeatureSelection](#page-39-3)**

the selection is supposed to happen.

*Aggregated by* [FMFeatureSelectionSet](#page-43-3)[.selection](#page-43-4)

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

*Class* **FMFeatureSelection**

<span id="page-39-4"></span>state [FMFeatureSelection](#page-40-3) [State](#page-40-3)

maximum SelectedBinding

minimum SelectedBinding

<span id="page-39-5"></span>Time

<span id="page-39-6"></span>Time

A [FMFeatureSelection](#page-39-3) represents a single [FMFeature](#page-23-3). The [FMFeatureSelec](#page-39-3)[tion](#page-39-3) has three attributes, [state](#page-39-4), [minimumSelectedBindingTime](#page-39-5) and [maximum-](#page-39-6)[SelectedBindingTime](#page-39-6). The attribute [state](#page-39-4) defines whether the feature is actually selected or not, or whether this is not yet decided. The attributes [minimumSelect](#page-39-5)[edBindingTime](#page-39-5) and [maximumSelectedBindingTime](#page-39-6) define at which binding time

*Note* A FMFeatureSelection represents the state of a particular FMFeature within a FMFeatureSelectionSet.

<span id="page-39-8"></span>attributeValue [FMAttributeValue](#page-41-5) \* aggr This defines a value for the attribute that is referred to in

<span id="page-39-7"></span>feature [FMFeature](#page-23-3) 0..1 ref The FMFeature whose state is defined by this FMFeature

**Table 5.2: FMFeatureSelection**

<span id="page-39-1"></span>**[constr\_3661] Multiplicity of [FMFeatureSelection](#page-39-3).[feature](#page-39-7)** dFor each [FMFea-](#page-39-3)

<span id="page-39-2"></span>**[constr\_3662] Multiplicity of [FMFeatureSelection](#page-39-3).[state](#page-39-4)** dFor each [FMFea-](#page-39-3)

40 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[tureSelection](#page-39-3) the reference in the role [feature](#page-39-7) shall exist.c*()*

[tureSelection](#page-39-3) the attribute [state](#page-39-4) shall exist.c*()*

<span id="page-39-3"></span>the role definition.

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

The reference [feature](#page-39-7) points to the feature that is described by this [FMFeatureSe-](#page-39-3)

[FMFeatureSelection](#page-39-3) has an attribute [state](#page-39-4) that defines how the feature referred

<span id="page-40-4"></span>undecided It is not yet decided whether the feature shall be included into or excluded from the selection.

[deselected](#page-40-6) (or the [FMFeatureSelection](#page-39-3) should be entirely missing).

useful to set the value of [state](#page-39-4) of a particular feature [FMFeature](#page-23-3) f in F

overridden: [undecided](#page-40-4). For a more detailed explanation, wee Section [5.4.](#page-45-1)

**Table 5.3: FMFeatureSelectionState**

The value [undecided](#page-40-4) needs further explanation. In a [FMFeatureSelectionSet](#page-43-3) F that is not included by another [FMFeatureSelectionSet](#page-43-3), the value [undecided](#page-40-4) is not useful – in this case, a [FMFeature](#page-23-3) should either have the [state](#page-39-4) [selected](#page-40-5) or

F. This cannot be done if f already has a [state](#page-39-4) in F that is it is either [selected](#page-40-5) or [deselected](#page-40-6). Hence, there is the need for a third value for [state](#page-39-4) that can be

In example [5.1,](#page-38-1) '+' corresponds to the state [selected](#page-40-5), and '−' corresponds to the state [deselected](#page-40-6). There are no [undecided](#page-40-4) features because the example has deliberately been kept simple and does not use feature selections that include other

Each [FMFeatureSelection](#page-39-3) aggregates a [FMAttributeValue](#page-41-5) in the role [at](#page-39-8)[tributeValue](#page-39-8). This defines the value for a particular attribute of a feature in the

41 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

0

that includes F, then it may be

0

, and not in

<span id="page-40-0"></span>**5.2.1 Reference [feature](#page-39-7)**

<span id="page-40-1"></span>**5.2.2 Attribute [state](#page-39-4)**

to by [feature](#page-39-7) contributes to the selection.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

<span id="page-40-6"></span>deselected The feature is excluded from the selection.

<span id="page-40-5"></span>selected The feature is included in the selection.

*Note* Defines how a particular FMFeature contributes to a FMFSelectionSet.

<span id="page-40-3"></span>**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

However, if there is a [FMFeatureSelectionSet](#page-43-3) F

*Enumeration* **FMFeatureSelectionState**

*Aggregated by* [FMFeatureSelection.](#page-39-3)[state](#page-39-4)

*Literal Description*

feature selections.

<span id="page-40-2"></span>**5.2.3 [FMAttributeValue](#page-41-5)**

context of this [FMFeatureSelection](#page-39-3).

[lection](#page-39-3).

**Stereotypes:** atpIdentityContributor

*Class* **FMAttributeValue**

*Base ARObject*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

[tributeValue](#page-41-5) the attribute [value](#page-41-7) shall exist.c*()*

be the values of the attributes [min](#page-25-6) and [max](#page-25-5) of D.

The following condition shall hold true:

c*()*

c*()*

condition shall hold:

*Aggregated by* [FMFeatureSelection](#page-39-3)[.attributeValue](#page-39-8)

*Note* This defines a value for the attribute that is referred to in the role definition.

<span id="page-41-6"></span>definition [FMAttributeDef](#page-25-4) 0..1 ref This refers to the definition of this attribute.

<span id="page-41-7"></span>value Numerical 0..1 attr This represents the value of this attribute.

[tributeValue](#page-41-5) the reference in the role [definition](#page-41-6) shall exist.c*()*

The particular value is stored in the attribute [value](#page-41-7).c*[\(RS\\_FMDT\\_00009\)](#page-69-11)*

<span id="page-41-5"></span>**Table 5.4: FMAttributeValue**

<span id="page-41-0"></span>**[constr\_3663] Multiplicity of [FMAttributeValue](#page-41-5).[definition](#page-41-6)** dFor each [FMAt-](#page-41-5)

<span id="page-41-1"></span>**[constr\_3664] Multiplicity of [FMAttributeValue](#page-41-5).[value](#page-41-7)** dFor each [FMAt-](#page-41-5)

<span id="page-41-2"></span>**[TPS\_FMDT\_00053] Semantics of [FMAttributeValue](#page-41-5)** dA [FMAttributeValue](#page-41-5) defines a value for the [FMAttributeDef](#page-25-4) that is referenced in the role [definition](#page-41-6).

<span id="page-41-3"></span>**[constr\_5027] Semantics of attributes [max](#page-25-5) and [min](#page-25-6) of [FMAttributeDef](#page-25-4) in class [FMAttributeValue](#page-41-5)** dLet v be the attribute [value](#page-41-7) of an [FMAttributeValue](#page-41-5) V that refers to [FMAttributeDef](#page-25-4) D in the role [definition](#page-41-6). Furthermore, let min and max

min ≤ v ≤ max

Obviously, we do not want two [FMAttributeValue](#page-41-5)s that refer to the same [FMAt-](#page-25-4)

<span id="page-41-4"></span>**[constr\_5028] Only one [FMAttributeValue](#page-41-5) per [FMAttributeDef](#page-25-4)** dLet S be a [FMFeatureSelectionSet](#page-43-3) whose [FMFeatureSelection](#page-39-3)s aggregate [FMAt-](#page-41-5)

the [FMFeature](#page-23-3) to which v<sup>i</sup> refers to in the role [attributeDef](#page-23-6). Then the following

∀i ∈ {1, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

42 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[tributeDef](#page-25-4). Otherwise, it would not be clear which value to choose.

[tributeValue](#page-41-5)s {v1, v2, . . . , vn} in the role [attributeValue](#page-39-8). For each v<sup>i</sup>

AUTOSAR FO R23-11

, let f<sup>i</sup> be

A feature may define an attribute named "pc" that specifies the power consumption for this feature, and whose values need to lie between 0 and 1000 milliwatt. In this case, the feature defines an [FMAttributeDef](#page-25-4) where attribute [min](#page-25-6) has the value 0, and

Furthermore, assume that [FMFeature](#page-23-3) f has child features f1, f2, f3, and f<sup>4</sup> that are all optional. All these features define an attribute named "pc". Then f could add a [FMFeatureRestriction](#page-31-1) to make sure that the power consumption of its child

f1.pc + f2.pc + f3.pc + f4.pc < f.pc

This can be useful if not every combination of f1, f2, f3, and f<sup>4</sup> adheres to the allocated

Furthermore, assume that the allowed power consumption of f depends on the car type. In this case, the [FMFeatureSelection](#page-39-3) that refers f in the role [feature](#page-39-7) may define a [FMAttributeValue](#page-41-5) that overrides the default value given in f's [FMAt-](#page-25-4)

<span id="page-42-2"></span>**[TPS\_FMDT\_00055] Semantics of [minimumSelectedBindingTime](#page-39-5) and [max](#page-39-6)[imumSelectedBindingTime](#page-39-6)** dThese two attributes refine the attributes [minimu](#page-23-5)[mIntendedBindingTime](#page-23-5) and [minimumIntendedBindingTime](#page-23-5) that are defined at the [FMFeature](#page-23-3) to which the [FMFeatureSelection](#page-39-3) refers to in the role [feature](#page-39-7).c

<span id="page-42-3"></span>**[TPS\_FMDT\_00056] [minimumSelectedBindingTime](#page-39-5) and [maximumSelected-](#page-39-6)[BindingTime](#page-39-6) are only hints** dThe attributes [minimumSelectedBindingTime](#page-39-5) and [maximumSelectedBindingTime](#page-39-6) are only meant as hints for the development process to guide the selection of correct variability implementation.c*[\(RS\\_FMDT\\_00002\)](#page-69-3)*

A [FMFeatureSelectionSet](#page-43-3) aggregates an arbitrary number of [FMFeatureSelec](#page-39-3)[tion](#page-39-3) elements in the role of [selection](#page-43-4). Each [FMFeatureSelection](#page-39-3) corresponds to a particular feature in a feature model, and states whether this feature is included

43 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features does not exceed the power consumption allocated for f:

<span id="page-42-0"></span>**5.2.3.1 Example**

[max](#page-25-5) has the value 1000.

power consumption for f.

<span id="page-42-1"></span>**5.2.4 Selected Binding Time**

into the selection or not.

*[\(RS\\_FMDT\\_00002,](#page-69-3) [RS\\_FMDT\\_00016\)](#page-69-15)*

<span id="page-42-4"></span>**5.3 Class [FMFeatureSelectionSet](#page-43-3)**

[tributeDef](#page-25-4).

part of the referenced FMFeatureModel.

constr\_5025 for details.

SelectionSet.

FMFeatureSelectionSets. This establishes a hierarchy among FMFeatureSelectionSets. See constr\_5003 and

*Class* **FMFeatureSelectionSet**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

<span id="page-43-5"></span><span id="page-43-3"></span>*Element*, *[Referrable](#page-77-0)*

<span id="page-43-0"></span>**5.3.1 Terminology and constraints**

condition shall hold true:

c*()*

fi

*Note* A FMFeatureSelectionSet is a set of FMFeatures that describes a specific product. **Tags:** atp.recommendedPackage=FMFeatureModelSelectionSets

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

featureModel [FMFeatureModel](#page-20-2) \* ref All FMFeatures in this FMFeatureSelectionSet shall be

<span id="page-43-6"></span>include [FMFeatureSelectionSet](#page-43-3) \* ref Each FMFeatureSelectionSet may include one or more

<span id="page-43-4"></span>selection [FMFeatureSelection](#page-39-3) \* aggr The set of FMFeatureSelections of this FMFeature

**Table 5.5: FMFeatureSelectionSet**

[FMFeatureSelectionSet](#page-43-3) aggregates its [FMFeatureSelection](#page-39-3)s, so it is not possible that a particular [FMFeatureSelection](#page-39-3) is contained twice in a [FMFeatureSe](#page-43-3)[lectionSet](#page-43-3). However, two or more [FMFeatureSelection](#page-39-3)s could refer to the same [FMFeature](#page-23-3) in the role [feature](#page-39-7), which could introduce ambiguities if the [state](#page-39-4) of the

<span id="page-43-1"></span>**[constr\_5018][FMFeatureSelectionSet](#page-43-3) shall not include the same feature twice** dLet {s1, s2, . . . , sn} be the set of [FMFeatureSelection](#page-39-3) elements that are aggregated by a [FMFeatureSelectionSet](#page-43-3) in the role [selection](#page-43-4). Furthermore, for each s<sup>i</sup>

let f<sup>i</sup> be the [FMFeature](#page-23-3) that is referred to in the role [feature](#page-39-7). Then the following

∀i, j ∈ {1, 2, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

Constraint [\[constr\\_5018\]](#page-43-1) makes sure that a [FMFeatureSelectionSet](#page-43-3) assigns a

<span id="page-43-2"></span>**[TPS\_FMDT\_00009] Definition of** *Feature Set* **of a [FMFeatureSelectionSet](#page-43-3)** dLet S be a [FMFeatureSelectionSet](#page-43-3) and {s1, s2, . . . , sn} be the set of [FMFeatureSe-](#page-39-3)

Then the *feature set* of S is the set of [FMFeature](#page-23-3)s {f1, f2, . . . , fn} where s<sup>i</sup> refers to

44 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

unique [state](#page-39-4) to each [FMFeature](#page-23-3) in its associated [FMFeatureModel](#page-20-2).

[lection](#page-39-3)s aggregated by S in the role [selection](#page-43-4).

in the role [feature](#page-39-7).c*[\(RS\\_FMDT\\_00003\)](#page-69-4)*

[FMFeatureSelection](#page-39-3)s is different. Hence, we do not allow this.

AUTOSAR FO R23-11

,

[\[constr\\_5018\]](#page-43-1) makes sure that if a [FMFeatureSelectionSet](#page-43-3) aggregates n [FMFea](#page-39-3)[tureSelection](#page-39-3)s, then its *feature set* also has the size n. However, a [FMFeature-](#page-43-3)[SelectionSet](#page-43-3) does not need to enumerate *all* [FMFeature](#page-23-3)s of the associated [FM-](#page-20-2)[FeatureModel](#page-20-2). Nevertheless, all [FMFeature](#page-23-3)s need to come from the same [FMFea-](#page-20-2)

<span id="page-44-0"></span>**[constr\_5023] [FMFeatureSelectionSet](#page-43-3) may only refer to [FMFeature](#page-23-3)s from the associated [FMFeatureModel](#page-20-2)** dLet S be a [FMFeatureSelection-](#page-43-3)[Set](#page-43-3), and {f1, f2, . . . , fn} be its *feature set* ([\[TPS\\_FMDT\\_00009\]](#page-43-2)). Furthermore, let {g1, g2, . . . , gm} be the combined *feature sets* of the [FMFeatureModel](#page-20-2)s to which S

Note that if a [FMFeature](#page-23-3) f is missing from a [FMFeatureSelectionSet](#page-43-3) S, its [state](#page-39-4) is not automatically equivalent to [deselected](#page-40-6). This would only be the case if S does not include another [FMFeatureSelectionSet](#page-43-3) and is not included in another [FM-](#page-43-3)

A [FMFeatureSelectionSet](#page-43-3) may refer to other [FMFeatureSelectionSet](#page-43-3)s in the role [include](#page-43-6). If [FMFeatureSelectionSet](#page-43-3) A includes [FMFeatureSelectionSet](#page-43-3) B, then the total features selected by A is the sum of the features selected by A and

<span id="page-44-2"></span>**[constr\_5024] [FMFeatureSelectionSet](#page-43-3) shall not include itself** dLet S be a [FM-](#page-43-3)

Next, we define a graph structure that describes the [include](#page-43-6) relations among [FM-](#page-43-3)

<span id="page-44-3"></span>**[TPS\_FMDT\_00032]** *Inclusion graph* **for [FMFeatureSelectionSet](#page-43-3)s** dLet {S1, S2, . . . , Sn} be the set of all [FMFeatureSelectionSet](#page-43-3)s in an AUTOSAR model. Then the *inclusion graph* for all [FMFeatureSelectionSet](#page-43-3)s is a graph G = (V, E)

V = {S1, S2, . . . , Sn}

45 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

, S<sup>j</sup> ) | S<sup>i</sup> refers to S<sup>j</sup>

0 .c*()*

<sup>0</sup> be the [FMFeatureSelectionSet](#page-43-3) to which S

in the role [include](#page-43-6) }

Then the following condition shall hold: {f1, f2, . . . , fn} ⊆ {g1, g2, . . . , gm}.c*()*

[tureModel](#page-20-2), as outlined in [\[constr\\_5023\]](#page-44-0):

refers to in the role [featureModel](#page-43-5).

[FeatureSelectionSet](#page-43-3) (see also [5.4\)](#page-45-1).

<span id="page-44-1"></span>**5.3.2 Relation [include](#page-43-6)**

the features selected by B.

refers to in the role [include](#page-43-6).

[FeatureSelectionSet](#page-43-3)s:

c*[\(RS\\_FMDT\\_00003\)](#page-69-4)*

where

[FeatureSelectionSet](#page-43-3) and let S

Then the following condition shall hold: S 6= S

E = {(S<sup>i</sup>

Obviously, the inclusion graph for an AUTOSAR model is allowed to contain isolated nodes – [FMFeatureSelectionSet](#page-43-3)s that stand on their own and do not include other

[\[constr\\_5024\]](#page-44-2) can also be described in terms of the *inclusion graph*: the *inclusion graph* does not allow self loops. With the next constraint, we generalize this constraint and

<span id="page-45-0"></span>**[constr\_5002] [FMFeatureSelectionSet](#page-43-3) shall not have cycles in the [include](#page-43-6) relation** dLet S be a [FMFeatureSelectionSet](#page-43-3) and let G be the *inclusion graph* for all [FMFeatureSelectionSet](#page-43-3)s as defined in [\[TPS\\_FMDT\\_00032\]](#page-44-3). There shall be no

Consider the following situation. [FMFeatureSelectionSet](#page-43-3)s S, S<sup>1</sup> and S<sup>2</sup> include [FMFeatureSelection](#page-39-3)s that refer to the same [FMFeature](#page-23-3) f. Let s, s<sup>1</sup> and s<sup>2</sup> be the value of the attribute [state](#page-39-4) of the [FMFeatureSelection](#page-39-3) that refers to f in S, S<sup>1</sup> and

<span id="page-45-4"></span>2. If S includes S<sup>1</sup> and S2, which combination of values for s<sup>1</sup> and s<sup>2</sup> are allowed and

In case [1,](#page-45-3) s should never override s1. That is, if s<sup>1</sup> is already [selected](#page-40-5), then s cannot be [deselected](#page-40-6), but it may be [undecided](#page-40-4). Vice versa, if s<sup>1</sup> is already [deselected](#page-40-6), then s cannot be [selected](#page-40-5), but it may be [undecided](#page-40-4). Finally, if s<sup>1</sup> is [undecided](#page-40-4),

<span id="page-45-2"></span>**[constr\_5003] [FMFeatureSelectionSet](#page-43-3) shall not overwrite the state of included features** dLet S be a [FMFeatureSelectionSet](#page-43-3) that aggregates a [FMFeatureS](#page-39-3)[election](#page-39-3) that has the [state](#page-39-4) s and which refers to a [FMFeature](#page-23-3) f in the role [feature](#page-39-7). Furthermore, let S<sup>1</sup> be a [FMFeatureSelectionSet](#page-43-3) that aggregates a [FMFeatureSelection](#page-39-3) that has the [state](#page-39-4) s<sup>1</sup> and refers *to the same* [FMFeature](#page-23-3) f

1. If the value of the attribute [state](#page-39-4) of s<sup>1</sup> is [undecided](#page-40-4), then the value of the attribute [state](#page-39-4) of s may be one of [selected](#page-40-5), [deselected](#page-40-6), and [undecided](#page-40-4).

2. If the value of the attribute [state](#page-39-4) of s<sup>1</sup> is [selected](#page-40-5) or [deselected](#page-40-6), then the value of the attribute [state](#page-39-4) of s shall be the same as the attribute [state](#page-39-4) in s1,

46 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

in the role [feature](#page-39-7). Finally assume that S refers to S<sup>1</sup> in the role [include](#page-43-6).

[FMFeatureSelectionSet](#page-43-3) or are included elsewhere.

1. If S includes S1, which values may s assume?

disallow cycles in the [include](#page-43-6) relations:

cycles in the inclusion graph.c*()*

<span id="page-45-1"></span>**5.4 [state](#page-39-4) and [include](#page-43-6)**

<span id="page-45-3"></span>Two questions arise from that:

then s may assume any value.

or [undecided](#page-40-4).

which values may s assume?

Then the following conditions shall hold:

3. Any other constellation is considered an error.

S2, respectively.

<span id="page-46-0"></span>**[TPS\_FMDT\_00065] Summary: [FMFeatureSelectionSet](#page-43-3) S includes S1** d

valid selected selected *invalid selected deselected* valid selected undecided *invalid deselected selected* valid deselected deselected valid deselected undecided valid undecided selected valid undecided deselected valid undecided undecided

The behavior is summarized in [\[TPS\\_FMDT\\_00065\]](#page-46-0). Some combinations are labeled as **invalid**; these are the cases where the [state](#page-39-4) of a feature that is already [se-](#page-40-5)

In case [2,](#page-45-4) the difference is that there is not just a s1, but also a s2. So, we need to make sure that s<sup>1</sup> and s<sup>2</sup> do not make contradictory statements about f. That is, it should not happen that s<sup>1</sup> is [selected](#page-40-5) and s<sup>2</sup> is deselected, or vice versa. Again, an [undecided](#page-40-4)

<span id="page-46-1"></span>**[constr\_5025] [FMFeatureSelectionSet](#page-43-3) shall not overwrite the state of included features** dLet S be a [FMFeatureSelectionSet](#page-43-3) that aggregates a [FMFeatureSe](#page-39-3)[lection](#page-39-3) that has the [state](#page-39-4) s and which refers to a [FMFeature](#page-23-3) f in the role [fea](#page-39-7)[ture](#page-39-7). Furthermore, let S<sup>1</sup> (S2) be a [FMFeatureSelectionSet](#page-43-3) that aggregates a [FMFeatureSelection](#page-39-3) that has the [state](#page-39-4) s<sup>1</sup> (s2) and refers *to the same* [FMFeature](#page-23-3) f in the role [feature](#page-39-7). Finally assume that S refers to S<sup>1</sup> *and* S<sup>2</sup> in the role [include](#page-43-6).

1. If the values of the attributes [state](#page-39-4) of s<sup>1</sup> and s<sup>2</sup> are both [undecided](#page-40-4), then the value of the attribute [state](#page-39-4) of s may be [selected](#page-40-5), [deselected](#page-40-6) or [unde-](#page-40-4)

2. If the value of the attribute [state](#page-39-4) of s<sup>1</sup> is [undecided](#page-40-4) and the value of the attribute [state](#page-39-4) of s<sup>2</sup> is [selected](#page-40-5) or [deselected](#page-40-6), then the value of the attribute

3. If the value of the attribute [state](#page-39-4) of s<sup>2</sup> is [undecided](#page-40-4) and the value of the attribute [state](#page-39-4) of s<sup>1</sup> is [selected](#page-40-5) or [deselected](#page-40-6), then the value of the attribute

[state](#page-39-4) of s shall be the same as the attribute [state](#page-39-4) in s2, or [undecided](#page-40-4).

[state](#page-39-4) of s shall be the same as the attribute [state](#page-39-4) in s1, or [undecided](#page-40-4).

4. If the values of the attributes [state](#page-39-4) of s<sup>1</sup> and s<sup>2</sup> are both either [selected](#page-40-5) or [deselected](#page-40-6), then the value of the attribute [state](#page-39-4) of s shall be the same as in

47 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[lected](#page-40-5) or [deselected](#page-40-6) would be overwritten with a different value.

s ([state](#page-39-4) in S) s<sup>1</sup> ([state](#page-39-4) in S1)

c*()*

c*()*

in s<sup>1</sup> or s<sup>2</sup> is uncritical.

[cided](#page-40-4).

Then the following conditions shall hold:

attribute s1, or [undecided](#page-40-4).

5. Any other constellation is considered an error.

This behavior is summarized in [\[TPS\\_FMDT\\_00066\]](#page-47-0).

<span id="page-47-0"></span>**[TPS\_FMDT\_00066] Summary: [FMFeatureSelectionSet](#page-43-3) S includes S1 and S2**

<span id="page-47-2"></span>**[TPS\_FMDT\_00030] Definition of** *Valid Feature Selection* dLet S be a [FMFeature-](#page-43-3)[SelectionSet](#page-43-3) and F be the *feature set* of S. S is a *valid feature selection* if all the

48 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

valid selected selected selected *invalid selected selected deselected* valid selected selected undecided *invalid selected deselected selected invalid selected deselected deselected invalid selected deselected undecided* valid selected undecided selected *invalid selected undecided deselected* valid selected undecided undecided *invalid deselected selected selected invalid deselected selected deselected invalid deselected selected undecided invalid deselected deselected selected* valid deselected deselected deselected valid deselected deselected undecided *invalid deselected undecided selected* valid deselected undecided deselected valid deselected undecided undecided valid undecided selected selected *invalid undecided selected deselected* valid undecided selected undecided *invalid undecided deselected selected* valid undecided deselected deselected valid undecided deselected undecided valid undecided undecided selected valid undecided undecided deselected valid undecided undecided undecided

s ([state](#page-39-4) in S) s<sup>1</sup> ([state](#page-39-4) in S1) s<sup>2</sup> ([state](#page-39-4) in S2)

c*()*

d

c*()*

<span id="page-47-1"></span>**5.5 Valid Feature Selection**

following constraints are obeyed:

• [\[TPS\\_FMDT\\_00046\]](#page-29-0) (Semantics of [FMFeatureDecomposition](#page-26-4))

49 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

• [\[TPS\\_FMDT\\_00045\]](#page-31-0) (Semantics of [FMFeatureRestriction](#page-31-1))

• [\[TPS\\_FMDT\\_00044\]](#page-35-0) (Semantics of [FMFeatureRelation](#page-33-3))

c*[\(RS\\_FMDT\\_00003,](#page-69-4) [RS\\_FMDT\\_00005,](#page-69-8) [RS\\_FMDT\\_00008\)](#page-69-14)*

In AUTOSAR variant handling, variation points are controlled by system constants. Each variation point contains a boolean expression[1](#page-49-2) which determines whether this variation point is "on" or "off". The AUTOSAR formula language allows references to [SwSystemconst](#page-78-0)s as operands (see [TPS\_GST\_00001]). This is the same type of expressions that are used to model restrictions for [FMFeature](#page-23-3)s, except that those are based on references to other [FMFeature](#page-23-3)s in place of references to [SwSystem-](#page-78-0)

So, in order to associate features with variation points, we need a data structure that assigns values to [SwSystemconst](#page-78-0)s based on which features are selected. This is

In example [1.1,](#page-12-2) we introduced an optional feature "Four Doors" which adds two more doors to the car model. Example [6.1](#page-49-3) shows a small clipping of the XML representation for a car model which contains two [SwComponentPrototype](#page-78-1)s named LeftDoor-

<span id="page-49-3"></span>**<SW-COMPONENT-PROTOTYPE>** <sup>1</sup> **<SHORT-NAME>**LeftDoorController**</SHORT-NAME>** <sup>2</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**DoorController**</TYPE-TREF** <sup>3</sup>

**<VARIATION-POINT>** <sup>4</sup> **<SHORT-LABEL>**Left**</SHORT-LABEL>** <sup>5</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>6</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_LEFT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>7</sup> **</SW-SYSCOND>** <sup>8</sup> **</VARIATION-POINT>** <sup>9</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>10</sup> **<SW-COMPONENT-PROTOTYPE>** <sup>11</sup> **<SHORT-NAME>**RightDoorController**</SHORT-NAME>** <sup>12</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**DoorController**</TYPE-TREF** <sup>13</sup>

**<VARIATION-POINT>** <sup>14</sup> **<SHORT-LABEL>**Right**</SHORT-LABEL>** <sup>15</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>16</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_RIGHT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>17</sup> **</SW-SYSCOND>** <sup>18</sup> **</VARIATION-POINT>** <sup>19</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>20</sup> **Listing 6.1: Sample variation points LeftDoorController and RightDoorController**

<span id="page-49-2"></span><sup>1</sup>We are simplifying here a bit; this is strictly true only for non-PostBuild variation points. PostBuild variation points do not use expressions, but compare the value of a system constant to a particular

50 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Controller and RightDoorController that are subject to variation.

<span id="page-49-0"></span>**6 Feature Map**

implemented by the class [FMFeatureMap](#page-52-2).

[const](#page-78-0)s.

<span id="page-49-1"></span>**6.1 Example**

**>**

**>**

[PostBuildVariantCondition](#page-75-2).

The conditions for the variation points are in lines 9 and 21. In these conditions, we refer to system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR

Assume we have a [FMFeatureSelectionSet](#page-43-3) which contains a [FMFeatureSelec](#page-39-3)[tion](#page-39-3) that refers to the feature named "Four Doors" and has the [state](#page-39-4) [selected](#page-40-5) (see Section [5.2.2\)](#page-40-1). Then we need to make sure that the value 1 gets assigned to *both* the system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR. In a

To extend our example further, lets assume that there is a constraint that prevents the controllers in this example to be used in non-european countries. (This could also be added as a restriction to the feature model, but such technical constraints are sometimes handled as part of the mapping.) Instead, an alternate controller is used in these

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 1 then

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 0 then

Now, we have *two* sets of assignments to system constants as well as complex condi-

51 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

**Figure 6.1: Class [FMFeatureMap](#page-52-2)**

• In the simplest case, a [FMFeatureMapElement](#page-52-3) chooses a value for a system

• In the general case, a [FMFeatureMapElement](#page-52-3) chooses values for a set of system constants and postbuild variant criteria if a certain combination of features is

We use the term "chooses" instead of "assigns" in the previous paragraph because an assignment would imply that a system constant behaves like a variable in a typical programming language that can be declared, perhaps initialized and later assigned a

This is not the case here. First, AUTOSAR does not have a concept akin to "assign a value later". System constants can only be declared and initialized, but not changed afterwords. Second, feature models are optional, so all systems constants need to be declared and initialized in the non-optional part of the AUTOSAR model, which does

52 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

A [FMFeatureMap](#page-52-2) aggregates a number of [FMFeatureMapElement](#page-52-3)s:

constant if a certain feature is selected or deselected.

Identifiable

+condition 0..\*

+assertion 0..\*

Identifiable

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

<span id="page-51-0"></span>**6.2 Overview**

AUTOSAR FO R23-11

Identifiable

ARElement

PostBuildVariantCriterionValueSet

+postBuildVariantCriterionValueSet 0..\*

ARElement

A [FMFeatureMap](#page-52-2) aggregates a number of [FMFeatureMapElement](#page-52-3)s in the role [map-](#page-52-4)

*Note* A FMFeatureMap associates FMFeatures with variation points in the AUTOSAR model. To do this, it

certain combination of features (and system constants) is encountered.

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

<span id="page-52-4"></span>mapping [FMFeatureMapElement](#page-52-3) \* aggr Set of mappings defined by this FMFeatureMap.

**Table 6.1: FMFeatureMap**

*Note* Defines value sets for system constants and postbuild variant criterions that shall be chosen whenever a

**Table 6.2: FMFeatureMapElement**

A [FMFeatureMapCondition](#page-54-2) aggregates a boolean expression of class [FM-](#page-60-2)[FormulaByFeaturesAndAttributes](#page-60-2) in the role [fmCond](#page-54-4) (see Section [7.2.1\)](#page-60-1). This is the same kind of expression that is used by [FMFeature](#page-23-3) to implement

53 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Each [FMFeatureMapElement](#page-52-3) contains two kinds of assertions:

• A number of [FMFeatureMapCondition](#page-54-2)s in the role [condition](#page-52-5).

\* aggr Defines a boolean expression based on features and

\* aggr Defines a condition which needs to be fulfilled for this mapping to become active.

\* ref Selects a set of values for postbuild variant criterions.

mapping to become active.

\* ref Selects a set of values for system constants.

system constants which needs to evaluate to true for this

<span id="page-52-3"></span>certain combination of features (and system constants) is encountered.

**Tags:** atp.recommendedPackage=FMFeatureMaps

<span id="page-52-2"></span>defines value sets for system constants and postbuild variant criterions that shall be chosen whenever a

<span id="page-52-0"></span>**6.3 Class [FMFeatureMap](#page-52-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-77-0)*

<span id="page-52-1"></span>**6.4 Class [FMFeatureMapElement](#page-52-3)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

*Class* **FMFeatureMap**

*Aggregated by* ARPackage.element

*Class* **FMFeatureMapElement**

*Aggregated by* [FMFeatureMap](#page-52-2)[.mapping](#page-52-4)

[Assertion](#page-54-3)

[Condition](#page-54-2)

[ValueSet](#page-55-2)

[PostBuildVariant](#page-55-1) [CriterionValueSet](#page-55-1)

[SwSystemconstant](#page-55-2)

<span id="page-52-6"></span>assertion [FMFeatureMap](#page-54-3)

<span id="page-52-5"></span>condition [FMFeatureMap](#page-54-2)

postBuildVariant CriterionValue

<span id="page-52-7"></span>Systemconstant ValueSet

<span id="page-52-8"></span>Set

sw

[ping](#page-52-4).

[FMFeatureRestriction](#page-31-1)s. In fact, it serves a very similar purpose: the [FM-](#page-52-3)[FeatureMapElement](#page-52-3) is only active if *at least one* of its [FMFeatureMapCon-](#page-54-2)

An [FMFeatureMapAssertion](#page-54-3) aggregates a boolean expression [FMCondi](#page-62-5)[tionByFeaturesAndSwSystemconsts](#page-62-5) in the role [fmSyscond](#page-55-3) (see Section [7.2.4\)](#page-62-3). The [FMFeatureMapElement](#page-52-3) is only active if *all* its [FMFeatureMa](#page-54-3)[pAssertion](#page-54-3)s (more precisely, the formulas aggregated in the role [fmSyscond](#page-55-3))

Both [FMFeatureMapCondition](#page-54-2) and [FMFeatureMapAssertion](#page-54-3) are [Identifi](#page-73-0)[able](#page-73-0)s, which means that each of them has a [shortName](#page-77-1) attribute that can be used to identify individual conditions and assertions, as well as [desc](#page-74-3) and [introduction](#page-74-2)

There are also two elements that choose values for system constants resp. values for

• A number of [SwSystemconstantValueSet](#page-55-2) that are referenced in the role

• A number of [PostBuildVariantCriterionValueSet](#page-55-1)s that are referenced in

The rationale for using choosing values for more than one system constant or postbuild variant criterion per feature is that features are a more high-level concept than variation points. For example, a feature that switches between two different software components (such as a "basic" and a "comfort" variant) actually triggers several variation points: not just the software components change, but also their ports and their connectors. Unless all variation points depend on the same system constant, this

The classes [SwSystemconstantValueSet](#page-55-2) and [PostBuildVariantCriterion-](#page-55-1)[ValueSet](#page-55-1) are originally part of the [PredefinedVariant](#page-76-0) structure from variant handling ([\[1\]](#page-10-0)). A [PredefinedVariant](#page-76-0) represents a particular variant as a given combination of settings of variant selectors represented by [SwSystemconstValue](#page-79-0) respec-

A [PredefinedVariant](#page-76-0) can be seen as a list of [SwSystemconstantValueSet](#page-55-2)s and [PostBuildVariantCriterionValueSet](#page-55-1)s. This is very similar to a mapping

54 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

• A number of [FMFeatureMapAssertion](#page-54-3)s in the role [assertion](#page-52-6).

[dition](#page-54-2)s evaluates to *true*.

evaluate to *true*.

for documentation purposes.

[swSystemconstantValueSet](#page-52-7).

the role [postBuildVariantCriterionValueSet](#page-52-8).

means that we need to choose values for several system constants.

tively [PostBuildVariantCriterionValue](#page-76-1) ([TPS\_GST\_00280]).

<span id="page-53-0"></span>**6.5 Relationship with [PredefinedVariant](#page-76-0)**

that has no [condition](#page-52-5)s and no [assertion](#page-52-6)s.

postbuild variant criteria:

Indeed, we could have used a reference to a [PredefinedVariant](#page-76-0) instead of references to [SwSystemconstantValueSet](#page-55-2)s and [PostBuildVariantCriterion-](#page-55-1)[ValueSet](#page-55-1)s. However, [PredefinedVariant](#page-76-0)s usually have a much coarser granularity than what is needed in a [FMFeatureMapElement](#page-52-3). So, instead of requiring to adapt the granularity of [PredefinedVariant](#page-76-0)s, we refer to individual [SwSystemcon](#page-55-2)[stantValueSet](#page-55-2)s and [PostBuildVariantCriterionValueSet](#page-55-1)s. Usually, these

A typical way to construct a [FMFeatureMapElement](#page-52-3) is to look at the corresponding [PredefinedVariant](#page-76-0) and then select those [SwSystemconstantValueSet](#page-55-2)s and [PostBuildVariantCriterionValueSet](#page-55-1)s that are relevant for the given mapping.

<span id="page-54-1"></span>**[TPS\_FMDT\_00037] Semantics of [FMFeatureMapElement](#page-52-3)** dLet M be a [FMFea-](#page-52-3)

1. At least one of the [FMFeatureMapCondition](#page-54-2) elements that are referenced

2. All [FMFeatureMapAssertion](#page-54-3)s that are referenced from M in the role [asser-](#page-52-6)

then a processor shall use the [SwSystemconstantValueSet](#page-55-2)s which are referenced from M in the role [swSystemconstantValueSet](#page-52-7) as well as the [PostBuild-](#page-55-1)[VariantCriterionValueSet](#page-55-1)s which are referenced from M in the role [post-](#page-52-8)[BuildVariantCriterionValueSet](#page-52-8) to choose values for the associated [SwSys](#page-78-0)[temconst](#page-78-0)s respectively [PostBuildVariantCriterion](#page-75-3)s.c*[\(RS\\_FMDT\\_00010\)](#page-69-16)*

*Note* Defines a condition which needs to be fulfilled for this mapping to become active. The condition is

implemented as formula that is based on features and attributes and is defined by fmCond.

<span id="page-54-3"></span>**Table 6.3: FMFeatureMapCondition**

5

55 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

expression is a formula that is based on features and system constants, and is defined by fmSyscond.

*Note* Defines a boolean expression which shall evaluate to true for this mapping to become active. The

<span id="page-54-2"></span>0..1 aggr The formula that implements the condition.

will be a subset of the same [PredefinedVariant](#page-76-0).

[tureMapElement](#page-52-3). If the following expressions evaluate to *true*

<span id="page-54-0"></span>**6.6 So, how does it work?**

*Class* **FMFeatureMapCondition**

*Aggregated by* [FMFeatureMapElement](#page-52-3)[.condition](#page-52-5)

<span id="page-54-4"></span>fmCond [FMConditionByFeatures](#page-61-5) [AndAttributes](#page-61-5)

*Class* **FMFeatureMapAssertion**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

*Base ARObject*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

[tion](#page-52-6)

from M in the role [condition](#page-52-5)

0..1 aggr The formula that implements the assertion.

\* aggr This is is one particular postbuild variant criterion/value pair being part of the PostBuildVariantSet.

4

<span id="page-55-2"></span>**Table 6.4: FMFeatureMapAssertion**

*Class* **FMFeatureMapAssertion** *Aggregated by* [FMFeatureMapElement](#page-52-3)[.assertion](#page-52-6)

fmSyscond [FMConditionByFeatures](#page-62-5)

*Class* **SwSystemconstantValueSet**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

sw

<span id="page-55-4"></span>Value

Systemconstant

postBuildVariant CriterionValue

**[ture](#page-23-3)?**

this.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:** atp.recommendedPackage=SwSystemconstantValueSets

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

[SwSystemconstValue](#page-79-0) \* aggr This is one particular value of a system constant.

<span id="page-55-1"></span>**Table 6.5: SwSystemconstantValueSet**

**Table 6.6: PostBuildVariantCriterionValueSet**

<span id="page-55-0"></span>**6.7 Which variation points are affected by a particular [FMFea-](#page-23-3)**

Because a [FMFeatureMap](#page-52-2) does not directly refer to [VariationPoint](#page-79-1) elements, it is not straightforward to see which variation points are affected by a particular feature.

First, we need to look at [SwSystemconstantValueSet](#page-55-2) and [PostBuildVari](#page-55-1)[antCriterionValueSet](#page-55-1) to see which [SwSystemconst](#page-78-0) and [PostBuildVari](#page-75-3)[antCriterion](#page-75-3) elements are actually affected by these. Figures [6.2](#page-56-0) and [6.3](#page-56-1) illustrate

56 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Note* This meta-class represents the ability to denote one set of postBuildVariantCriterionValues. **Tags:** atp.recommendedPackage=PostBuildVariantCriterionValueSets *Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

<span id="page-55-3"></span>[AndSwSystemconsts](#page-62-5)

*Element*, *[Referrable](#page-77-0)*

*Class* **PostBuildVariantCriterionValueSet**

*Element*, *[Referrable](#page-77-0)*

<span id="page-55-5"></span>[PostBuildVariant](#page-76-1) [CriterionValue](#page-76-1)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

ARElement AtpDefinition

GeneralAnnotation

PostBuildVariantCondition «atpVariation» + value: Integer

GeneralAnnotation

ARElement AtpDefinition

Annotation

PostBuildVariantCriterion

SwSystemconst

Annotation

SwSystemconstValue

PostBuildVariantCriterionValue

<span id="page-56-0"></span>PostBuildVariantCriterionValueSet

«atpVariation» + value: Integer

**[rionValue](#page-76-1)**

SwSystemconstantValueSet

ARElement

+swSystemconst

+annotation 0..\*

+variantCriterion

+annotation 0..\*

1

**Figure 6.2: [SwSystemconstantValueSet](#page-55-2) and [SwSystemconstValue](#page-79-0)**

ARElement

+postBuildVariantCriterionValue 0..\* +matchingCriterion 1

<span id="page-56-1"></span>**Figure 6.3: [PostBuildVariantCriterionValueSet](#page-55-1) and [PostBuildVariantCrite-](#page-76-1)**

Next, we need to look at all variation points to see where those [SwSystemconst](#page-78-0) and [PostBuildVariantCriterion](#page-75-3) are referenced. Figure [6.4](#page-57-1) shows the structure of a variation point. While the [PostBuildVariantCriterion](#page-75-3) is directly visible in Figure

57 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[6.4,](#page-57-1) a [SwSystemconst](#page-78-0) would be referenced from a [ConditionByFormula](#page-72-0).

1

«atpVariation» + value: Numerical

+swSystemconstantValue 0..\*

ARElement AtpDefinition +sdg 0..1

+desc 0..1

postBuild

.

that are aggregated by the [Variation-](#page-79-1)

is used in the condition of one or more [Varia-](#page-79-1)

+ gid: NameToken

PostBuildVariantCriterion

<span id="page-57-1"></span>SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

**Figure 6.4: Variation Point**

The algorithm to find out which variation points are affected by a single [FMFea-](#page-52-3)

<span id="page-57-0"></span>**[TPS\_FMDT\_00025] Set of** *affected variation points* **for a [FMFeatureMapElement](#page-52-3)**

2. Let S = {s1, s2, . . . , sn} the set of [SwSystemconstantValueSet](#page-55-2) elements ag-

3. Each [SwSystemconstantValueSet](#page-55-2) s<sup>i</sup> aggregates a number of [SwSystem](#page-79-0)[constValue](#page-79-0) elements in the role [swSystemconstantValue](#page-55-4), which in turn refer to a single [SwSystemconst](#page-78-0) element in the role [swSystemconst](#page-79-2). Let SC<sup>i</sup>

[tionPoint](#page-79-1)s. More precisely, the [SwSystemconst](#page-78-0)s are referenced from the

[Point](#page-79-1) in the role [swSyscond](#page-80-0). Let V<sup>i</sup> be the set of these variation points for

5. Let P = {p1, p2, . . . , pm} be the set of [PostBuildVariantCriterionValue-](#page-55-1)[Set](#page-55-1) elements aggregated by e in the role [postBuildVariantCriterionVa-](#page-52-8)

<span id="page-57-2"></span><sup>2</sup>[ConditionByFormula](#page-72-0) elements are expressions which use [SwSystemconst](#page-78-0) elements as vari-

58 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

gregated by e in the role [swSystemconstantValueSet](#page-52-7).

be the set of these [SwSystemconst](#page-78-0) elements for each s<sup>i</sup>

PostBuildVariantCondition

«atpVariation» + value: Integer

+postBuildVariantCondition 0..\*

+matchingCriterion 1

- 

VariationPoint

«atpIdentityContributor» + shortLabel: Identifier [0..1]

+swSyscond 0..1

d

SwSystemconstDependentFormula ConditionByFormula + bindingTime: BindingTimeEnum

> «atpMixed» DocumentationBlock

> > +introduction 0..1

BlueprintGenerator + expression: VerbatimString [0..1]

1. Let e be a [FMFeatureMapElement](#page-52-3).

4. Each [SwSystemconst](#page-78-0) in SC<sup>i</sup>

all elements in SC<sup>i</sup>

[lueSet](#page-52-8).

ables.

[ConditionByFormula](#page-72-0) elements[2](#page-57-2)

.

+blueprintCondition 0..1

+formalBlueprintGenerator 0..1

[tureMapElement](#page-52-3) is outlined in [\[TPS\\_FMDT\\_00025\]](#page-57-0).

AUTOSAR FO R23-11

«enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime

MultiLanguageOverviewParagraph

Sdg

.

i

V<sup>i</sup> ∪ [ j V 0 j

6. Each [PostBuildVariantCriterionValueSet](#page-55-1) p<sup>j</sup> aggregates a number of [PostBuildVariantCriterionValue](#page-76-1) elements in the role [postBuildVari](#page-55-5)[antCriterionValue](#page-55-5), which in turn refer to a [PostBuildVariantCrite](#page-75-3)[rion](#page-75-3) in the role [variantCriterion](#page-76-2). Let P C<sup>j</sup> be the set of [PostBuildVari-](#page-75-3)

7. Each [PostBuildVariantCriterion](#page-75-3) element is used in a variation point. More precisely, a [VariationPoint](#page-79-1) aggregates a [PostBuildVariantCon](#page-75-2)[dition](#page-75-2) which in turn references a [PostBuildVariantCriterion](#page-75-3). Let V

The *affected variation points* for the [FMFeatureMapElement](#page-52-3) e is now defined as fol-

With [\[TPS\\_FMDT\\_00025\]](#page-57-0) in place, we can now collect the affected variation points for

2. Let C be the set of [FMFeatureMapElement](#page-52-3) elements that aggregate a [FM-](#page-54-2)[FeatureMapCondition](#page-54-2) in the role [fmCond](#page-54-4) whose aggregated [FMFormula-](#page-60-2)

3. Let A be the set of [FMFeatureMapElement](#page-52-3) elements that aggregate a [FM-](#page-54-3)[FeatureMapAssertion](#page-54-3) in the role [fmSyscond](#page-55-3) whose aggregated [FMCondi-](#page-62-5)

affected variation points(f) = affected variation points(C)∪affected variation points(A)

59 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-58-0"></span>**[TPS\_FMDT\_00038] Definition of** *Affected Variation Points* **for a [FMFeature](#page-23-3)** d

affected variation points(e) = [

the set of these variation points for all elements in P C<sup>j</sup>

[ByFeaturesAndAttributes](#page-60-2) element refers to f.

[tionByFeaturesAndSwSystemconsts](#page-62-5) element refers to f.

[antCriterion](#page-75-3) elements.

lows:

c*[\(RS\\_FMDT\\_00010\)](#page-69-16)*

c*[\(RS\\_FMDT\\_00010\)](#page-69-16)*

1. Let f be a [FMFeature](#page-23-3).

a [FMFeature](#page-23-3).

AUTOSAR FO R23-11

0 <sup>j</sup> be

<span id="page-59-0"></span>**7 Common Concepts**

custom identifier, to the feature model.

• [FMFeatureSelectionSet](#page-43-3)

• [FMFeatureRestriction](#page-31-1)

• [FMFeatureMapCondition](#page-54-2)

• [FMFeatureMapAssertion](#page-54-3)

*[RS\\_FMDT\\_00012,](#page-69-2) [RS\\_FMDT\\_00013\)](#page-69-17)*

• [FMFeatureRelation](#page-33-3)

• [FMAttributeDef](#page-25-4)

it.

• [FMFeatureModel](#page-20-2)

• [FMFeature](#page-23-3)

• [FMFeatureMap](#page-52-2)

<span id="page-59-1"></span>**7.1 Special Data in Context of Feature Models**

Usually, a feature model is maintained in an external system, and the AUTOSAR representation of a feature model is an export of that model. In order to maintain the relationship with the external model (or with other systems that might interact with the feature model), it is usually necessary to add application specific data, for example a

<span id="page-59-2"></span>**[TPS\_FMDT\_00033] Special data for feature models** dSeveral of the major classes

These classes aggregate [AdminData](#page-71-0)in the role [adminData](#page-73-1), which aggregates a [Sdg](#page-77-2) (special data group) in the role [sdg](#page-72-1). [Sdg](#page-77-2) is a container that is designed to hold proprietary, application specific data that may be used by the application that exports the feature model into the AUTOSAR model to add its own data.c*[\(RS\\_FMDT\\_00001,](#page-69-5)*

Obviously, this also means that the data that is contained in the [Sdg](#page-77-2) is not suited for exchange between arbitrary parties, but only between those who know how to interpret

60 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

in the feature model concept are based on the abstract class [ARElement](#page-70-2):

The following classes are based on the abstract class [Identifiable](#page-73-0):

FMFeature + maximumIntendedBindingTime: BindingTimeEnum [0..1] + minimumIntendedBindingTime: BindingTimeEnum [0..1]

+attributeDef 0..\*

SwSystemconst

<span id="page-60-2"></span>Attributes may refer to attributes of FMFeatures.

Attributes may refer to FMFeatures.

FMAttributeDef

+ defaultValue: Numerical [0..1] + max: Limit [0..1] + min: Limit [0..1]

<span id="page-60-0"></span>**7.2 Formulas that use Features**

«atpMixedString» FormulaExpression

<span id="page-60-1"></span>**7.2.1 [FMFormulaByFeaturesAndAttributes](#page-60-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-72-2) Subclasses* [FMConditionByFeaturesAndAttributes](#page-61-5)

*Class* <<atpMixedString>> *FMFormulaByFeaturesAndAttributes* (abstract)

FMFormulaByFeaturesAndSwSystemconsts

FMConditionByFeaturesAndSwSystemconsts

FMFormulaByFeaturesAndAttributes

SwSystemconstDependentFormula ARElement

{subsets atpReference}

**Figure 7.1: Formulas used in Feature Modeling**

*Note* An expression that has the syntax of the AUTOSAR formula language but uses only references to

<span id="page-60-3"></span>attribute [FMAttributeDef](#page-25-4) 0..1 ref An expression of type FMFormulaByFeaturesAnd

<span id="page-60-4"></span>feature [FMFeature](#page-23-3) 0..1 ref An expression of type FMFormulaByFeaturesAnd

**Table 7.1: FMFormulaByFeaturesAndAttributes**

61 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

features or feature attributes (not system constants) as operands.

{subsets atpReference}

{subsets atpReference}

{subsets atpStringReference}

+syscString 0..1

> +sysc 0..1

+feature 0..1

+feature 0..1

+attribute 0..1 {subsets atpReference}

FMConditionByFeaturesAndAttributes

AUTOSAR FO R23-11

ARElement

AtpDefinition

Identifiable

<span id="page-61-0"></span>**[constr\_3665] Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-60-2).[at](#page-60-3)[tribute](#page-60-3)** dFor each [FMFormulaByFeaturesAndAttributes](#page-60-2) the reference in the

<span id="page-61-1"></span>**[constr\_3666] Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-60-2).[feature](#page-60-4)** dFor each [FMFormulaByFeaturesAndAttributes](#page-60-2) the reference in the role [fea-](#page-60-4)

The class [FMFormulaByFeaturesAndAttributes](#page-60-2) defines expressions that employ the same structure as the standard AUTOSAR formula language (see [\[1\]](#page-10-0)), but use

This is expressed by the abstract class [FMFormulaByFeaturesAndAttributes](#page-60-2), which is based on [FormulaExpression](#page-72-2) but restricts formulas so that they can only

<span id="page-61-2"></span>**[constr\_5011] [FMFormulaByFeaturesAndAttributes](#page-60-2) can refer to [FMFeature](#page-23-3)s and [FMAttributeDef](#page-25-4)s, but not to system constants** dA formula of class [FMFor](#page-60-2)[mulaByFeaturesAndAttributes](#page-60-2) is an expression that can use [FMFeature](#page-23-3)s and

System constants are not allowed in this class of formulas because system constants are considered part of the implementation, whereas features (and feature attributes)

*Note* A boolean expression that has the syntax of the AUTOSAR formula language but uses only references to

**Table 7.2: FMConditionByFeaturesAndAttributes**

<span id="page-61-4"></span>**[TPS\_FMDT\_00049] The result of [FMConditionByFeaturesAndAttributes](#page-61-5) is interpreted as a boolean value.** dThe result of a formula of class [FMCondition-](#page-61-5)[ByFeaturesAndAttributes](#page-61-5) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted as *true*. This is the same approach as used by [ConditionByFormula](#page-72-0).c*[\(RS\\_FMDT\\_00008,](#page-69-14) [RS\\_-](#page-69-16)*

An element of class [FMConditionByFeaturesAndAttributes](#page-61-5) is aggregated by class [FMFeatureRestriction](#page-31-1) in the role [restriction](#page-31-3) and by class [FMFea-](#page-54-2)

62 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Aggregated by* [FMFeatureMapCondition.](#page-54-2)[fmCond,](#page-54-4) [FMFeatureRelation](#page-33-3)[.restriction,](#page-33-5) [FMFeatureRestriction](#page-31-1)[.restriction](#page-31-3)

<span id="page-61-5"></span>features or feature attributes (not system constants) as operands.

refer to [FMFeature](#page-23-3)s and [FMAttributeDef](#page-25-4)s, but not to [SwSystemconst](#page-78-0)s.

[FMAttributeDef](#page-25-4)s, but is not allowed to use [SwSystemconst](#page-78-0)s.c*()*

<span id="page-61-3"></span>**7.2.2 [FMConditionByFeaturesAndAttributes](#page-61-5)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note* – – – – –

[tureMapCondition](#page-54-2) in the role [fmCond](#page-54-4).

*Class* <<atpMixedString>> **FMConditionByFeaturesAndAttributes**

*Base ARObject*, *[FMFormulaByFeaturesAndAttributes](#page-60-2)*, *[FormulaExpression](#page-72-2)*

features and feature attributes instead of system constants.

role [attribute](#page-60-3) shall exist.c*()*

abstract from the implementation.

*[FMDT\\_00010\)](#page-69-16)*

[ture](#page-60-4) shall exist.c*()*

<span id="page-62-6"></span>Systemconsts may refer to FMFeatures.

<span id="page-62-0"></span>**7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6)**

features or system constants as operands. *Base ARObject*, *[FormulaExpression](#page-72-2)*, *[SwSystemconstDependentFormula](#page-78-2)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Subclasses* [FMConditionByFeaturesAndSwSystemconsts](#page-62-5) *Attribute Type Mult. Kind Note*

[temconst](#page-78-0)s.c*[\(RS\\_FMDT\\_00008,](#page-69-14) [RS\\_FMDT\\_00010\)](#page-69-16)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mult. Kind Note* – – – – –

*[Formula](#page-78-2) Aggregated by* [FMFeatureMapAssertion](#page-54-3)[.fmSyscond](#page-55-3)

<span id="page-62-3"></span>**7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-62-5)**

<span id="page-62-5"></span>features or system constants as operands.

*Class* <<atpMixedString>> **FMConditionByFeaturesAndSwSystemconsts**

role [feature](#page-62-7) shall exist.c*()*

*and* [FMFeature](#page-23-3)s.

*Class* <<atpMixedString>> *FMFormulaByFeaturesAndSwSystemconsts* (abstract)

*Note* An expression that has the syntax of the AUTOSAR formula language and may use references to

<span id="page-62-7"></span>feature [FMFeature](#page-23-3) 0..1 ref An expression of type FMFormulaByFeaturesAndSw

**Table 7.3: FMFormulaByFeaturesAndSwSystemconsts**

<span id="page-62-1"></span>**[constr\_3667] Multiplicity of [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6).[fea](#page-62-7)[ture](#page-62-7)** dFor each [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6) the reference in the

The class [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6) uses the standard AUTOSAR formula language but extends it with features. That is, unlike [SwSystem](#page-78-2)[constDependentFormula](#page-78-2), which only allows references to [SwSystemconst](#page-78-0)s, [FM-](#page-62-6)[FormulaByFeaturesAndSwSystemconsts](#page-62-6) allows references to [SwSystemconst](#page-78-0)s

<span id="page-62-2"></span>**[TPS\_FMDT\_00048] [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6) can refer to features and system constants** dA formula of class [FMFormulaByFeature](#page-62-6)[sAndSwSystemconsts](#page-62-6) is an expression that can use both [FMFeature](#page-23-3)s and [SwSys-](#page-78-0)

*Note* A boolean expression that has the syntax of the AUTOSAR formula language and may use references to

*Base ARObject*, *[FMFormulaByFeaturesAndSwSystemconsts](#page-62-6)*, *[FormulaExpression](#page-72-2)*, *[SwSystemconstDependent](#page-78-2)*

**Table 7.4: FMConditionByFeaturesAndSwSystemconsts**

<span id="page-62-4"></span>**[TPS\_FMDT\_00050] The result of [FMConditionByFeaturesAndSwSystemcon](#page-62-5)[sts](#page-62-5) is interpreted as a boolean value.** dThe result of a formula of class [FMCon](#page-62-5)[ditionByFeaturesAndSwSystemconsts](#page-62-5) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted

63 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

as *true*. This is the same approach as used by [ConditionByFormula](#page-72-0).c*[\(RS\\_FMDT\\_-](#page-69-14)*

An element of class [FMConditionByFeaturesAndSwSystemconsts](#page-62-5) is aggregated by [FMFeatureMapAssertion](#page-54-3) in the role [fmSyscond](#page-55-3) to define assertions for feature

An expression that uses features or feature attributes can only be evaluated in the context of a [FMFeatureSelectionSet](#page-43-3). The reason is that in order to evaluate the expression, we need to substitute values for the references to features (1 if selected and 0 otherwise) and for the references to feature attributes (the default value or the one defined in the [FMFeatureSelection](#page-39-3)). This information is only available as part

First, we need to extend the definition of the *feature set* of a [FMFeatureSelection-](#page-43-3)

<span id="page-63-1"></span>**[TPS\_FMDT\_00059] Definition of** *recursive feature set* **of a [FMFeatureSelec](#page-43-3)[tionSet](#page-43-3)** dLet S be a [FMFeatureSelectionSet](#page-43-3) that refers to [FMFeatureSelec-](#page-43-3)

Next, we define the [state](#page-39-4) of a [FMFeature](#page-23-3) in a [FMFeatureSelectionSet](#page-43-3). Again,

<span id="page-63-2"></span>**[TPS\_FMDT\_00058] Definition of** *state* **of a [FMFeature](#page-23-3) in a [FMFeatureSelec](#page-43-3)[tionSet](#page-43-3)** dLet f be a [FMFeature](#page-23-3) and S be a [FMFeatureSelection](#page-39-3) where f is in

1. If f is in the *feature set* of S, let s be the [FMFeatureSelection](#page-39-3) that refers to f

2. If f is not in the *feature set* of S, let {S1, S2, . . . , Sn} be the [FMFeatureSelec](#page-43-3)[tionSet](#page-43-3)s that S refers to in the role [include](#page-43-6). Because f is in the *recursive*

64 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

.

this definition includes all [include](#page-43-6) and [FMFeatureSelectionSet](#page-43-3)s:

the *recursive feature set* of S. Then the *state* of f in S is defined as follows:

Then the *state* of f in S is the value of the attribute [state](#page-39-4) of s.

[ Si

recursive feature set(Si)

that defines the *state* of f.

[Set](#page-43-3) to add all features in the [include](#page-43-6) and [FMFeatureSelectionSet](#page-43-3)s:

<span id="page-63-0"></span>**7.2.5 Evaluating Expressions that use Features and Attributes**

*[00008,](#page-69-14) [RS\\_FMDT\\_00010\)](#page-69-16)*

of a [FMFeatureSelectionSet](#page-43-3).

c*[\(RS\\_FMDT\\_00003\)](#page-69-4)*

c*[\(RS\\_FMDT\\_00003\)](#page-69-4)*

in the role [feature](#page-39-7).

[tionSet](#page-43-3)s {S1, S2, . . . , Sn} in the role [include](#page-43-6).

Then the *recursive feature set* of S is defined as

recursive feature set(S) = feature set(S) ∪

*feature set* of S, there shall be at least one S<sup>i</sup>

Then the *state* of f in S is the state of f in S<sup>i</sup>

mappings.

Note that the second step in [\[TPS\\_FMDT\\_00058\]](#page-63-2) retrieves a consistent result (i.e., no conflicting *states* such as [selected](#page-40-5) and [deselected](#page-40-6)) because of constraint [\[con-](#page-45-2)

<span id="page-64-0"></span>**[TPS\_FMDT\_00057] Evaluating an Expression that uses Features and Attributes** dLet S be a [FMFeatureSelectionSet](#page-43-3). To evaluate an expression that uses at-

2. For each reference to a [FMFeature](#page-23-3) f, we distinguish between two cases.

i. If the *state* of f in S is [selected](#page-40-5), then the reference to f is replaced by

ii. If the *state* of f in S is [deselected](#page-40-6), then the reference to f is replaced

iii. If the *state* of f in S is [undecided](#page-40-4), then this is considered an *error*.

(a) If S aggregates a [FMFeatureSelection](#page-39-3) s in the role [selection](#page-43-4) that aggregates an [FMAttributeValue](#page-41-5) v which refers to a in the role [defini](#page-41-6)[tion](#page-41-6), then the reference is replaced by the contents of the attribute [value](#page-41-7)

(b) Otherwise, let {S1, S2, . . . , Sn} be the [FMFeatureSelectionSet](#page-43-3)s that S refers to in the role [include](#page-43-6). Repeat the previous step recursively for all S<sup>i</sup>

(c) Otherwise, if a has a [defaultValue](#page-25-7), then the reference is replaced by the

(d) It is considered an error if none of the above steps can find a value.

Note that when we look for the value of an attribute in [\[TPS\\_FMDT\\_00057\]](#page-64-0), then do *not* look at the [state](#page-39-4) of a [FMFeatureSelection](#page-39-3). That is, [FMAttributeValue](#page-41-5) could also be taken from a [FMFeatureSelection](#page-39-3) whose [state](#page-39-4) is [deselected](#page-40-6). It is up to the party that creates the feature model, feature selection and feature mapping to

65 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

decide if this is appropriate and eventually adapt the condition appropriately.

(b) f is *not* in the *recursive feature set* of S. This is considered an *error*.

[str\\_5003\]](#page-45-2) and constraint [\[constr\\_5025\]](#page-46-1).

the value 1.

of v.

elements.

c*[\(RS\\_FMDT\\_00008,](#page-69-14) [RS\\_FMDT\\_00010\)](#page-69-16)*

by the value 0.

tributes, the following steps shall be performed.

(a) f is in the *recursive feature set* of S.

3. For each reference to a [FMAttributeDef](#page-25-4),

contents of the attribute [defaultValue](#page-25-7) of a.

1. Replace all reference to [SwSystemconst](#page-78-0)s by their values.

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[4\]](#page-10-3)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

66 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-65-0"></span>**A Glossary**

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

67 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

68 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

69 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

[\[TPS\\_FMDT\\_00006\]](#page-16-1) [\[TPS\\_FMDT\\_00007\]](#page-16-2) [\[TPS\\_FMDT\\_00008\]](#page-16-3) [\[TPS\\_FMDT\\_00033\]](#page-59-2)

[\[TPS\\_FMDT\\_00035\]](#page-21-4) [\[TPS\\_FMDT\\_00036\]](#page-22-4) [\[TPS\\_FMDT\\_00042\]](#page-23-2) [\[TPS\\_FMDT\\_00054\]](#page-25-1) [\[TPS\\_FMDT\\_00055\]](#page-42-2) [\[TPS\\_FMDT\\_00056\]](#page-42-3)

[\[TPS\\_FMDT\\_00030\]](#page-47-2) [\[TPS\\_FMDT\\_00032\]](#page-44-3) [\[TPS\\_FMDT\\_00058\]](#page-63-2) [\[TPS\\_FMDT\\_00059\]](#page-63-1)

[\[TPS\\_FMDT\\_00052\]](#page-34-4) [\[TPS\\_FMDT\\_00061\]](#page-34-5) [\[TPS\\_FMDT\\_00062\]](#page-32-1) [\[TPS\\_FMDT\\_00063\]](#page-32-2)

[\[TPS\\_FMDT\\_00034\]](#page-27-6) [\[TPS\\_FMDT\\_00036\]](#page-22-4)

[\[TPS\\_FMDT\\_00017\]](#page-28-5) [\[TPS\\_FMDT\\_00018\]](#page-28-6)

[\[TPS\\_FMDT\\_00021\]](#page-34-1) [\[TPS\\_FMDT\\_00023\]](#page-34-2) [\[TPS\\_FMDT\\_00030\]](#page-47-2) [\[TPS\\_FMDT\\_00044\]](#page-35-0) [\[TPS\\_FMDT\\_00045\]](#page-31-0) [\[TPS\\_FMDT\\_00048\]](#page-62-2) [\[TPS\\_FMDT\\_00049\]](#page-61-4) [\[TPS\\_FMDT\\_00050\]](#page-62-4)

[\[TPS\\_FMDT\\_00025\]](#page-57-0) [\[TPS\\_FMDT\\_00037\]](#page-54-1) [\[TPS\\_FMDT\\_00038\]](#page-58-0) [\[TPS\\_FMDT\\_00048\]](#page-62-2) [\[TPS\\_FMDT\\_00049\]](#page-61-4) [\[TPS\\_FMDT\\_00050\]](#page-62-4)

[\[TPS\\_FMDT\\_00033\]](#page-59-2) [\[TPS\\_FMDT\\_00064\]](#page-14-0)

[\[TPS\\_FMDT\\_00043\]](#page-21-0)

[\[TPS\\_FMDT\\_00060\]](#page-37-1)

[\[TPS\\_FMDT\\_00041\]](#page-27-2)

[\[TPS\\_FMDT\\_00046\]](#page-29-0)

[\[TPS\\_FMDT\\_00057\]](#page-64-0)

[\[TPS\\_FMDT\\_00057\]](#page-64-0)

[\[TPS\\_FMDT\\_00033\]](#page-59-2)

[\[TPS\\_FMDT\\_00055\]](#page-42-2)

The following table references the requirements specified in [\[5\]](#page-10-4) and links to the fulfill-

<span id="page-69-5"></span>**[RS\_FMDT\_00001]** Support Product Lines [\[TPS\\_FMDT\\_00004\]](#page-15-3) [\[TPS\\_FMDT\\_00005\]](#page-16-0)

<span id="page-69-3"></span>**[RS\_FMDT\_00002]** Features [\[TPS\\_FMDT\\_00002\]](#page-15-1) [\[TPS\\_FMDT\\_00024\]](#page-25-2)

<span id="page-69-4"></span>**[RS\_FMDT\_00003]** Feature Selection [\[TPS\\_FMDT\\_00003\]](#page-15-2) [\[TPS\\_FMDT\\_00009\]](#page-43-2)

<span id="page-69-9"></span>**[RS\_FMDT\_00004]** Features should have names [\[TPS\\_FMDT\\_00039\]](#page-24-1) [\[TPS\\_FMDT\\_00040\]](#page-24-2)

<span id="page-69-8"></span>**[RS\_FMDT\_00005]** Feature Decomposition [\[TPS\\_FMDT\\_00014\]](#page-27-4) [\[TPS\\_FMDT\\_00030\]](#page-47-2)

<span id="page-69-12"></span>**[RS\_FMDT\_00006]** Characteristics of Subfeatures [\[TPS\\_FMDT\\_00015\]](#page-28-3) [\[TPS\\_FMDT\\_00016\]](#page-28-4)

<span id="page-69-14"></span>**[RS\_FMDT\_00008]** Relationships between features [\[TPS\\_FMDT\\_00019\]](#page-34-7) [\[TPS\\_FMDT\\_00020\]](#page-33-1)

<span id="page-69-11"></span>**[RS\_FMDT\_00009]** Attributes for features [\[TPS\\_FMDT\\_00051\]](#page-26-1) [\[TPS\\_FMDT\\_00053\]](#page-41-2)

<span id="page-69-6"></span>**[RS\_FMDT\_00014]** Feature Models are optional [\[TPS\\_FMDT\\_00001\]](#page-21-2) [\[TPS\\_FMDT\\_00013\]](#page-21-1)

**Table B.1: RequirementsTracing**

70 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-69-13"></span>**[RS\_FMDT\_00007]** Multiplicity of Features [\[TPS\\_FMDT\\_00012\]](#page-29-2)

<span id="page-69-7"></span>**[RS\_FMDT\_00011]** Feature Model should be splitable [\[TPS\\_FMDT\\_00047\]](#page-22-2)

<span id="page-69-10"></span>**[RS\_FMDT\_00015]** Features may Specify Binding Times [\[TPS\\_FMDT\\_00054\]](#page-25-1)

<span id="page-69-16"></span>**[RS\_FMDT\_00010]** Integration with AUTOSAR variant handling

<span id="page-69-2"></span>**[RS\_FMDT\_00012]** Distributed maintenance of Feature Models

<span id="page-69-15"></span>**[RS\_FMDT\_00016]** Feature Selections may Specify

Methodology

Binding Times

<span id="page-69-17"></span>**[RS\_FMDT\_00013]** Integration in AUTOSAR

<span id="page-69-0"></span>**B Reference Material**

<span id="page-69-1"></span>**B.1 Requirements Tracing**

**Requirement Description Satisfied by**

ments of these.

<span id="page-70-0"></span>**C Mentioned Class Tables**

<span id="page-70-2"></span>packages of course).

*Element*, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-70-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class* **AUTOSAR**

*Base ARObject*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *PackageableElement*, *[Referrable](#page-77-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicabilityInfoSet, *AutosarData*

**Table C.1: ARElement**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

<span id="page-70-3"></span>adminData [AdminData](#page-71-0) 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

5

71 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=30

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

atp.Splitkey=adminData xml.sequenceOffset=10

*Type*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, ClientId DefinitionSet, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmp Props, EthTcpIpProps, EvaluatedVariantSet, [FMFeature,](#page-23-3) [FMFeatureMap,](#page-52-2) [FMFeatureModel,](#page-20-2) [FMFeature](#page-43-3) [SelectionSet,](#page-43-3) FirewallRule, GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722 TpConnection*, IPSecConfigProps, *IdsCommonElement*, IdsDesign, ImpositionTimeDefinitionGroup, InterpolationRoutineMappingSet, KeywordSet, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAnd TraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMapping Set, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, PortPrototype Blueprint, [PostBuildVariantCriterion,](#page-75-3) [PostBuildVariantCriterionValueSet,](#page-55-1) [PredefinedVariant,](#page-76-0) Rapid PrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroupTiming Config, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSd ServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponentType*, SwRecordLayout, [Sw](#page-78-0) [Systemconst,](#page-78-0) [SwSystemconstantValueSet,](#page-55-2) System, SystemSignal, SystemSignalGroup, *Timing Extension*, TlvDataIdDefinitionSet, TransformationPropsSet, Unit, UnitGroup, *UploadablePackage*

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

*Aggregated by* [AUTOSAR](#page-70-1)[.adminData,](#page-70-3) *Describable*.adminData, *[Identifiable](#page-73-0)*[.adminData](#page-73-1)

*Attribute Type Mult. Kind Note*

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

<span id="page-71-0"></span>element. This administration information is to be treated as meta-data such as revision id or state of the

• Revision information covering e.g. revision number, state, release date, changes. Note that this

DocRevision \* aggr This allows to denote information about the current

first. **Tags:**

language LEnum 0..1 attr This attribute specifies the master language of the

5

72 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

<span id="page-72-2"></span>**Tags:** xml.attribute=true

keep e.g. tool specific data. **Stereotypes:** atpSplitable

<span id="page-72-0"></span>**Tags:** xml.sequenceOffset=30

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

atp.Splitkey=sdg.sdgCaption.shortName

4

**Tags:**

<span id="page-72-1"></span>sdg [Sdg](#page-77-2) \* aggr This property allows to keep special data which is not

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

**Table C.3: AdminData**

*Note* This class represents a condition which is computed based on system constants according to the specified expression. The expected result is considered as boolean value.

bindingTime BindingTimeEnum 1 attr This attribute specifies the point in time when condition

**Table C.4: ConditionByFormula**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, *[FMFormulaByFeaturesAndAttributes](#page-60-2)*, *[SwSystemconstDependentFormula](#page-78-2)*, TDEvent

5

73 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

order to be specialized into particular use cases. For each use case the referable objects might be

*Class* **AdminData**

*Class* <<atpMixedString>> **ConditionByFormula**

• "0" represents "false";

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

OccurrenceExpressionFormula, TimingConditionFormula

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• a value other than zero is considered "true" *Base ARObject*, *[FormulaExpression](#page-72-2)*, *[SwSystemconstDependentFormula](#page-78-2) Aggregated by* [VariationPoint](#page-79-1)[.swSyscond,](#page-80-0) VariationPointProxy.conditionAccess

The result of the expression is interpreted as a condition.

4

value.

[Referrable](#page-77-0) \* ref The referable object shall yield a string value.

<span id="page-73-0"></span>**Table C.5: FormulaExpression**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer

*CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEvent Group, CouplingPort, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, Dlt Argument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *Execution Time*, [FMAttributeDef,](#page-25-4) [FMFeatureMapAssertion,](#page-54-3) [FMFeatureMapCondition,](#page-54-2) [FMFeatureMapElement,](#page-52-3) [FM](#page-33-3) [FeatureRelation,](#page-33-3) [FMFeatureRestriction,](#page-31-1) [FMFeatureSelection,](#page-39-3) FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *Heap Usage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722Tp AcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEvent ContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

<span id="page-73-1"></span>adminData [AdminData](#page-71-0) 0..1 aggr This represents the administrative data for the identifiable

5

74 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

*Attribute Type Mult. Kind Note*

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

atpReference [Referrable](#page-77-0) \* ref The referable object shall yield a numerical / boolean

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

atpString Reference

*Class Identifiable* (abstract)

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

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

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-74-4"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-74-2"></span>introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-74-0"></span>**Table C.6: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table C.7: MultilanguageReferrable**

75 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-73-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-74-3"></span>desc MultiLanguageOverview Paragraph

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-77-0)*

<span id="page-74-1"></span>longName MultilanguageLong Name

<span id="page-75-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

<span id="page-75-1"></span>**Table C.8: PortPrototype**

*Note* This is a positive integer which can be denoted in decimal, binary, octal and hexadecimal. The value is

<span id="page-75-2"></span>**Table C.9: PositiveInteger**

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

variation point. If multiple criterion/value pairs are specified, they shall all match to bind the variation

criterion.

1 ref This is the criterion which needs to match the value in

**Stereotypes:** atpVariation

order to make the PostbuildVariantCondition to be true.

**Tags:** vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=0|[\+]?[1-9][0-9]\*|0[xX][0-9a-fA-F]+|0[bB][0-1]+|0[0-7]+

*Aggregated by* [VariationPoint](#page-79-1)[.postBuildVariantCondition,](#page-79-3) VariationPointProxy.postBuildVariantCondition

value Integer 1 attr This is the particular value of the post-build variant

*Base [ARElement](#page-70-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*,

5

76 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-75-3"></span>**Table C.10: PostBuildVariantCondition**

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

*PackageableElement*, *[Referrable](#page-77-0)*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

[PostBuildVariant](#page-75-3) [Criterion](#page-75-3)

*Class* **PostBuildVariantCriterion**

*Aggregated by* ARPackage.element

<span id="page-76-1"></span>variant criterion serving as an enumerator.

4

compuMethod CompuMethod 1 ref The compuMethod specifies the possible values for the

**Table C.11: PostBuildVariantCriterion**

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

annotation Annotation \* aggr This provides the ability to add information why the value

<span id="page-76-0"></span>**Table C.12: PostBuildVariantCriterionValue**

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and

build variant criterion value sets plus the value sets of the included variants.

*Base [ARElement](#page-70-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *Packageable*

includedVariant [PredefinedVariant](#page-76-0) \* ref The associated variants are considered part of this

**Table C.13: PredefinedVariant**

77 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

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

variantCriterion [PostBuildVariant](#page-75-3)

*Class* **PredefinedVariant**

*Aggregated by* ARPackage.element

postBuildVariant CriterionValue

Systemconstant ValueSet

Set

sw

<span id="page-76-2"></span>[Criterion](#page-75-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Aggregated by* [PostBuildVariantCriterionValueSet.](#page-55-1)[postBuildVariantCriterionValue](#page-55-5)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Element*, *[Referrable](#page-77-0)*

[PostBuildVariant](#page-55-1) [CriterionValueSet](#page-55-1)

[SwSystemconstant](#page-55-2)

[ValueSet](#page-55-2)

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

<span id="page-77-2"></span>explicitly modeled in the meta-model.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-77-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

<span id="page-77-0"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *[MultilanguageReferrable](#page-74-0)*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table C.14: Referrable**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not

moderately since all elements should be defined in the meta-model.

InfoComment.sdg, RptHook.sdg, SdgContents.sdg, [VariationPoint.](#page-79-1)[sdg](#page-80-1)

Caption is available, it is possible to establish a reference to the sdg structure.

*Aggregated by* [AdminData](#page-71-0)[.sdg,](#page-72-1) BuildActionEnvironment.sdg, BuildActionInvocator.sdg, BuildActionIoElement.sdg, File

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

sdgCaption SdgCaption 0..1 aggr This aggregation allows to assign the properties of

SdgContents 0..1 aggr This is the content of the Sdg.

**Table C.15: Sdg**

78 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

Sdg can have various contents as defined by sdgContentsType. Special Data should only be used

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdg

**Stereotypes:** isOfType

*Class* **SwComponentPrototype**

*Class* **SwSystemconst**

point.

*Aggregated by* ARPackage.element

swDataDef Props

constants.

*Base ARObject*, *[FormulaExpression](#page-72-2)*

*[Systemconsts](#page-62-6)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type SwComponentType 0..1 tref Type of the instance.

**Tags:** atp.recommendedPackage=SwSystemconsts

*Class* <<atpMixedString>> *SwSystemconstDependentFormula* (abstract)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class represents an expression depending on system constants.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*, *[Referrable](#page-77-0)*

<span id="page-78-1"></span><span id="page-78-0"></span>**Table C.16: SwComponentPrototype**

*Note* This element defines a system constant which serves an input to select a particular variation point. In

*Base [ARElement](#page-70-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-73-0)*, *[MultilanguageReferrable](#page-74-0)*,

particular a system constant serves as an operand of the binding function (swSyscond) in a Variation

Note that the binding process can only happen if a value was assigned to to the referenced system

SwDataDefProps 0..1 aggr This denotes the data definition properties of the system

**Tags:**

**Table C.17: SwSystemconst**

*Subclasses AttributeValueVariationPoint*, BlueprintFormula, [ConditionByFormula,](#page-72-0) *[FMFormulaByFeaturesAndSw](#page-62-6)*

sysc [SwSystemconst](#page-78-0) 0..1 ref This refers to a system constant. The internal (coded)

syscString [SwSystemconst](#page-78-0) 0..1 ref syscString indicates that the referenced system constant

**Table C.18: SwSystemconstDependentFormula**

79 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

values by a compu method. **Stereotypes:** atpSplitable

<span id="page-78-2"></span>atp.Splitkey=swDataDefProps xml.sequenceOffset=40

constant. This supports to express the limits and optionally a conversion within the internal to physical

value of the system constant shall be used.

shall be evaluated as a string according to

**Tags:** xml.sequenceOffset=50

[TPS\_SWCT\_01431].

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::SystemConstant

*PackageableElement*, *[Referrable](#page-77-0)*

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

> [PostBuildVariant](#page-75-2) [Condition](#page-75-2)

blueprint Condition

formalBlueprint Generator

<span id="page-79-3"></span>postBuildVariant Condition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This meta-class assigns a particular value to a system constant.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

annotation Annotation \* aggr This provides the ability to add information why the value

<span id="page-79-2"></span>swSystemconst [SwSystemconst](#page-78-0) 1 ref This is the system constant to which the value applies.

value Numerical 1 attr This is the particular value of a system constant. It is

<span id="page-79-1"></span>**Table C.19: SwSystemconstValue**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

<span id="page-79-0"></span>is set like it is.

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

80 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Tags:** xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

**Tags:** xml.sequenceOffset=40

the definition of the system constant.

vh.latestBindingTime=preCompileTime

*Aggregated by* [SwSystemconstantValueSet](#page-55-2)[.swSystemconstantValue](#page-55-4) *Attribute Type Mult. Kind Note*

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the multiplicity is 0..1 in order to support

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:** xml.sequenceOffset=30

4

<span id="page-80-1"></span>sdg [Sdg](#page-77-2) 0..1 aggr An optional special data group is attached to every

shortLabel Identifier 0..1 attr This provides a name to the particular variation point to

<span id="page-80-0"></span>swSyscond [ConditionByFormula](#page-72-0) 0..1 aggr This condition acts as Binding Function for the Variation

**Table C.20: VariationPoint**

81 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

*Class* **VariationPoint**

<span id="page-81-0"></span>**D Constraint History**

<span id="page-81-2"></span>**D.1.1 Added Constraints R4.1.1**

**Id Heading**

<span id="page-81-1"></span>**D.1 Change History for AUTOSAR R4.1.1**

[position](#page-26-4)

[feature](#page-21-6)

tree.

<span id="page-81-3"></span>**D.1.2 Changed Constraints R4.1.1**

<span id="page-81-4"></span>**D.1.3 Deleted Constraints R4.1.1**

none

none

[\[constr\\_5001\]](#page-33-2) [FMFeatureRelation](#page-33-3) shall not establish self-references

[\[constr\\_5008\]](#page-23-0) If present, the root feature shall be part of the feature model

model, but only once.

gory MULTIPLEFEATURE

ated [FMFeatureModel](#page-20-2) [\[constr\\_5024\]](#page-44-2) [FMFeatureSelectionSet](#page-43-3) shall not include itself

[\[constr\\_5028\]](#page-41-4) Only one [FMAttributeValue](#page-41-5) per [FMAttributeDef](#page-25-4)

[tributeValue](#page-41-5)

[\[constr\\_5002\]](#page-45-0) [FMFeatureSelectionSet](#page-43-3) shall not have cycles in the [include](#page-43-6) relation [\[constr\\_5003\]](#page-45-2) [FMFeatureSelectionSet](#page-43-3) shall not overwrite the state of included features [\[constr\\_5005\]](#page-27-5) [FMFeature](#page-23-3) shall not be referenced from more than one [FMFeatureDecom-](#page-26-4)

[\[constr\\_5007\]](#page-21-5) [FMFeature](#page-23-3) shall only be referenced from one [FMFeatureModel](#page-20-2) in the role

[\[constr\\_5009\]](#page-22-5) Root feature shall be present if and only if the feature model is not empty [\[constr\\_5010\]](#page-30-1) [FMFeatureDecomposition](#page-26-4) may refer to a root feature of another feature

[\[constr\\_5011\]](#page-61-2) [FMFormulaByFeaturesAndAttributes](#page-60-2) can refer to [FMFeature](#page-23-3)s and [FMAttributeDef](#page-25-4)s, but not to system constants [\[constr\\_5013\]](#page-29-3) Attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDecomposition](#page-26-4) reserved for cate-

[\[constr\\_5022\]](#page-28-1) The root feature of a [FMFeatureModel](#page-20-2) refers to the root of the underlying

[\[constr\\_5023\]](#page-44-0) [FMFeatureSelectionSet](#page-43-3) may only refer to [FMFeature](#page-23-3)s from the associ-

[\[constr\\_5027\]](#page-41-3) Semantics of attributes [max](#page-25-5) and [min](#page-25-6) of [FMAttributeDef](#page-25-4) in class [FMAt-](#page-41-5)

**Table D.1: changed Constraints in 4.1.1**

82 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[constr\\_5018\]](#page-43-1) [FMFeatureSelectionSet](#page-43-3) shall not include the same feature twice [\[constr\\_5019\]](#page-22-0) [FMFeatureModel](#page-20-2) shall not contain the same [FMFeature](#page-23-3) twice [\[constr\\_5020\]](#page-22-1) Every [FMFeature](#page-23-3) shall be contained in a [FMFeatureModel](#page-20-2) [\[constr\\_5021\]](#page-28-0) The underlying graph of a feature model shall be a tree.

[\[constr\\_5025\]](#page-46-1) Multiple [include](#page-43-6) in [FMFeatureSelectionSet](#page-43-3) shall be consistent [\[constr\\_5026\]](#page-26-2) Semantics of attributes [max](#page-25-5) and [min](#page-25-6) in class [FMAttributeDef](#page-25-4)

<span id="page-82-0"></span>**D.1.4 Added Traceables R4.1.1**

[\[TPS\\_FMDT\\_00001\]](#page-21-2) Feature Models may be empty

[\[TPS\\_FMDT\\_00003\]](#page-15-2) Definition of *Feature Selection* [\[TPS\\_FMDT\\_00004\]](#page-15-3) Definition of *Feature Model* [\[TPS\\_FMDT\\_00005\]](#page-16-0) Definition of *Product Model* [\[TPS\\_FMDT\\_00006\]](#page-16-1) Definition of *Product Line Model*

[\[TPS\\_FMDT\\_00013\]](#page-21-1) Feature Models are optional

[\[TPS\\_FMDT\\_00009\]](#page-43-2) Definition of *Feature Set* of a [FMFeatureSelectionSet](#page-43-3)

[\[TPS\\_FMDT\\_00019\]](#page-34-7) Predefined values for the [category](#page-74-4) of [FMFeatureRelation](#page-33-3)

[\[TPS\\_FMDT\\_00023\]](#page-34-2) Extensibility of [category](#page-74-4) attribute of [FMFeatureRelation](#page-33-3)

[BindingTime](#page-23-5) are only a hint [\[TPS\\_FMDT\\_00025\]](#page-57-0) Set of *affected variation points* for a [FMFeatureMapElement](#page-52-3)

[\[TPS\\_FMDT\\_00034\]](#page-27-6) Definition of *Underlying Graph* of a [FMFeatureModel](#page-20-2)

[\[TPS\\_FMDT\\_00038\]](#page-58-0) Definition of *Affected Variation Points* for a [FMFeature](#page-23-3)

[\[TPS\\_FMDT\\_00032\]](#page-44-3) *Inclusion graph* for [FMFeatureSelectionSet](#page-43-3)s

[\[TPS\\_FMDT\\_00035\]](#page-21-4) Definition of *Features* of a [FMFeatureModel](#page-20-2) [\[TPS\\_FMDT\\_00036\]](#page-22-4) Definition of *Root Feature* of a [FMFeatureModel](#page-20-2)

[\[TPS\\_FMDT\\_00037\]](#page-54-1) Semantics of [FMFeatureMapElement](#page-52-3)

[\[TPS\\_FMDT\\_00041\]](#page-27-2) Purpose of [FMFeatureDecomposition](#page-26-4)

system constants

a boolean value.

preted as a boolean value.

[mIntendedBindingTime](#page-23-4)

[\[TPS\\_FMDT\\_00024\]](#page-25-2) Attributes [maximumIntendedBindingTime](#page-23-4) and [minimumIntended-](#page-23-5)

[\[TPS\\_FMDT\\_00048\]](#page-62-2) [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6) can refer to features and

[\[TPS\\_FMDT\\_00049\]](#page-61-4) The result of [FMConditionByFeaturesAndAttributes](#page-61-5) is interpreted as

[\[TPS\\_FMDT\\_00050\]](#page-62-4) The result of [FMConditionByFeaturesAndSwSystemconsts](#page-62-5) is inter-

[\[TPS\\_FMDT\\_00054\]](#page-25-1) Semantics of attributes [minimumIntendedBindingTime](#page-23-5) and [maximu-](#page-23-4)

83 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00012\]](#page-29-2) Default values for attributes [min](#page-27-7) and [max](#page-27-8)

[\[TPS\\_FMDT\\_00014\]](#page-27-4) Definition of *Parent Feature*, *Child Feature*

[\[TPS\\_FMDT\\_00021\]](#page-34-1) [category](#page-74-4) attribute of [FMFeatureRelation](#page-33-3)

[\[TPS\\_FMDT\\_00020\]](#page-33-1) Structure of [FMFeatureRelation](#page-33-3)

[\[TPS\\_FMDT\\_00030\]](#page-47-2) Definition of *Valid Feature Selection*

[\[TPS\\_FMDT\\_00033\]](#page-59-2) Special data for feature models

[\[TPS\\_FMDT\\_00039\]](#page-24-1) Name of a [FMFeature](#page-23-3) [\[TPS\\_FMDT\\_00040\]](#page-24-2) Description for a [FMFeature](#page-23-3)

[\[TPS\\_FMDT\\_00042\]](#page-23-2) Purpose of [FMFeature](#page-23-3) [\[TPS\\_FMDT\\_00043\]](#page-21-0) Purpose of [FMFeatureModel](#page-20-2) [\[TPS\\_FMDT\\_00044\]](#page-35-0) Semantics of [FMFeatureRelation](#page-33-3) [\[TPS\\_FMDT\\_00045\]](#page-31-0) Semantics of [FMFeatureRestriction](#page-31-1) [\[TPS\\_FMDT\\_00046\]](#page-29-0) Semantics of [FMFeatureDecomposition](#page-26-4)

[\[TPS\\_FMDT\\_00047\]](#page-22-2) Feature models are splitable

[\[TPS\\_FMDT\\_00051\]](#page-26-1) Purpose of [FMAttributeDef](#page-25-4) [\[TPS\\_FMDT\\_00052\]](#page-34-4) Identifying [FMFeatureRelation](#page-33-3)s [\[TPS\\_FMDT\\_00053\]](#page-41-2) Semantics of [FMAttributeValue](#page-41-5)

[\[TPS\\_FMDT\\_00002\]](#page-15-1) Definition of *Feature*

[\[TPS\\_FMDT\\_00007\]](#page-16-2) Definition of *Product* [\[TPS\\_FMDT\\_00008\]](#page-16-3) Definition of *Product Line*

[\[TPS\\_FMDT\\_00015\]](#page-28-3) MANDATORYFEATURE [\[TPS\\_FMDT\\_00016\]](#page-28-4) OPTIONALFEATURE [\[TPS\\_FMDT\\_00017\]](#page-28-5) ALTERNATIVEFEATURE [\[TPS\\_FMDT\\_00018\]](#page-28-6) MULTIPLEFEATURE

**Id Heading**

[\[TPS\\_FMDT\\_00055\]](#page-42-2) Semantics of [minimumSelectedBindingTime](#page-39-5) and [maximumSelected-](#page-39-6)

[\[TPS\\_FMDT\\_00056\]](#page-42-3) [minimumSelectedBindingTime](#page-39-5) and [maximumSelectedBindingTime](#page-39-6)

**Table D.2: changed Constraints in 4.1.1**

**Table D.3: Added Traceables in 4.2.1**

84 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00057\]](#page-64-0) Evaluating an Expression that uses Features and Attributes

<span id="page-83-2"></span>**D.2 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[TPS\\_FMDT\\_00058\]](#page-63-2) Definition of *state* of a [FMFeature](#page-23-3) in a [FMFeatureSelectionSet](#page-43-3) [\[TPS\\_FMDT\\_00059\]](#page-63-1) Definition of *recursive feature set* of a [FMFeatureSelectionSet](#page-43-3)

[BindingTime](#page-39-6)

are only hints

[\[TPS\\_FMDT\\_00060\]](#page-37-1) Purpose of [FMFeatureSelectionSet](#page-43-3) [\[TPS\\_FMDT\\_00061\]](#page-34-5) Documenting [FMFeatureRelation](#page-33-3)s [\[TPS\\_FMDT\\_00062\]](#page-32-1) Identifying [FMFeatureRestriction](#page-31-1)s [\[TPS\\_FMDT\\_00063\]](#page-32-2) Documenting [FMFeatureRestriction](#page-31-1)s

<span id="page-83-0"></span>**D.1.5 Changed Traceables R4.1.1**

<span id="page-83-1"></span>**D.1.6 Deleted Traceables R4.1.1**

<span id="page-83-3"></span>**D.2.1 Added Constraints in 4.2.1**

<span id="page-83-4"></span>**D.2.2 Changed Constraints in 4.2.1**

<span id="page-83-5"></span>**D.2.3 Deleted Constraints in 4.2.1**

**Id Heading**

<span id="page-83-6"></span>**D.2.4 Added Specification Items in 4.2.1**

[\[TPS\\_FMDT\\_00064\]](#page-14-0) Usage of *Life Cycle*

none

none

none

none

none

<span id="page-84-0"></span>**D.2.5 Changed Specification Items in 4.2.1**

<span id="page-84-1"></span>**D.2.6 Deleted Specification Items in 4.2.1**

<span id="page-84-3"></span>**D.3.1 Added Constraints in 4.2.2**

<span id="page-84-4"></span>**D.3.2 Changed Constraints in 4.2.2**

<span id="page-84-5"></span>**D.3.3 Deleted Constraints in 4.2.2**

<span id="page-84-6"></span>**D.3.4 Added Specification Items in 4.2.2**

<span id="page-84-7"></span>**D.3.5 Changed Specification Items in 4.2.2**

<span id="page-84-8"></span>**D.3.6 Deleted Specification Items in 4.2.2**

85 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-84-2"></span>**D.3 Change History for AUTOSAR R4.2.2 against R4.2.1**

none

none

none

none

none

none

none

none

<span id="page-85-0"></span>**D.4 Change History for AUTOSAR R4.3.0 against R4.2.2**

<span id="page-85-1"></span>**D.4.1 Added Constraints in 4.3.0**

<span id="page-85-2"></span>**D.4.2 Changed Constraints in 4.3.0**

<span id="page-85-3"></span>**D.4.3 Deleted Constraints in 4.3.0**

<span id="page-85-4"></span>**D.4.4 Added Specification Items in 4.3.0**

<span id="page-85-5"></span>**D.4.5 Changed Specification Items in 4.3.0**

<span id="page-85-6"></span>**D.4.6 Deleted Specification Items in 4.3.0**

<span id="page-85-8"></span>**D.5.1 Added Constraints in 4.3.1**

<span id="page-85-9"></span>**D.5.2 Changed Constraints in 4.3.1**

<span id="page-85-7"></span>**D.5 Change History for AUTOSAR R4.3.1 against R4.3.0**

86 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-86-0"></span>**D.5.3 Deleted Constraints in 4.3.1**

<span id="page-86-1"></span>**D.5.4 Added Specification Items in 4.3.1**

<span id="page-86-2"></span>**D.5.5 Changed Specification Items in 4.3.1**

<span id="page-86-3"></span>**D.5.6 Deleted Specification Items in 4.3.1**

<span id="page-86-5"></span>**D.6.1 Added Constraints in 4.4.0**

<span id="page-86-6"></span>**D.6.2 Changed Constraints in 4.4.0**

<span id="page-86-7"></span>**D.6.3 Deleted Constraints in 4.4.0**

<span id="page-86-8"></span>**D.6.4 Added Specification Items in 4.4.0**

<span id="page-86-4"></span>**D.6 Change History for AUTOSAR R4.4.0 against R4.3.1**

87 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-87-0"></span>**D.6.5 Changed Specification Items in 4.4.0**

<span id="page-87-1"></span>**D.6.6 Deleted Specification Items in 4.4.0**

<span id="page-87-3"></span>**D.7.1 Added Constraints in 19-11**

<span id="page-87-4"></span>**D.7.2 Changed Constraints in 19-11**

<span id="page-87-5"></span>**D.7.3 Deleted Constraints in 19-11**

<span id="page-87-6"></span>**D.7.4 Added Specification Items in 19-11**

<span id="page-87-7"></span>**D.7.5 Changed Specification Items in 19-11**

<span id="page-87-8"></span>**D.7.6 Deleted Specification Items in 19-11**

88 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

<span id="page-87-2"></span>**D.7 Change History for AUTOSAR R19-11 against R4.4.0**

none

none

none

none

none

none

none

none

<span id="page-88-0"></span>**D.8 Change History for AUTOSAR R20-11 against R19-11**

<span id="page-88-1"></span>**D.8.1 Added Constraints in R20-11**

<span id="page-88-2"></span>**D.8.2 Changed Constraints in R20-11**

<span id="page-88-3"></span>**D.8.3 Deleted Constraints in R20-11**

<span id="page-88-4"></span>**D.8.4 Added Specification Items in R20-11**

<span id="page-88-5"></span>**D.8.5 Changed Specification Items in R20-11**

<span id="page-88-6"></span>**D.8.6 Deleted Specification Items in R20-11**

<span id="page-88-8"></span>**D.9.1 Added Constraints in R21-11**

**Number Heading**

<span id="page-88-7"></span>**D.9 Change History for AUTOSAR R21-11 against R20-11**

[\[constr\\_3657\]](#page-26-0) Multiplicity of [FMAttributeDef](#page-25-4).[max](#page-25-5) and [FMAttributeDef](#page-25-4).[min](#page-25-6)

5

89 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

[\[constr\\_3658\]](#page-27-0) Multiplicity of [FMFeatureDecomposition](#page-26-4).[category](#page-26-5) [\[constr\\_3659\]](#page-27-1) Multiplicity of [FMFeatureDecomposition](#page-26-4).[feature](#page-26-6)

[\[constr\\_3660\]](#page-33-0) Multiplicity of [FMFeatureRelation](#page-33-3).[feature](#page-33-4)

none

none

none

none

none

none

4

**Table D.4: Added Constraints in R21-11**

[\[constr\\_3665\]](#page-61-0) Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-60-2).[attribute](#page-60-3) [\[constr\\_3666\]](#page-61-1) Multiplicity of [FMFormulaByFeaturesAndAttributes](#page-60-2).[feature](#page-60-4) [\[constr\\_3667\]](#page-62-1) Multiplicity of [FMFormulaByFeaturesAndSwSystemconsts](#page-62-6).[feature](#page-62-7)

[\[constr\\_3661\]](#page-39-1) Multiplicity of [FMFeatureSelection](#page-39-3).[feature](#page-39-7) [\[constr\\_3662\]](#page-39-2) Multiplicity of [FMFeatureSelection](#page-39-3).[state](#page-39-4) [\[constr\\_3663\]](#page-41-0) Multiplicity of [FMAttributeValue](#page-41-5).[definition](#page-41-6)

[\[constr\\_3664\]](#page-41-1) Multiplicity of [FMAttributeValue](#page-41-5).[value](#page-41-7)

<span id="page-89-0"></span>**D.9.2 Changed Constraints in R21-11**

<span id="page-89-1"></span>**D.9.3 Deleted Constraints in R21-11**

<span id="page-89-2"></span>**D.9.4 Added Specification Items in R21-11**

<span id="page-89-3"></span>**D.9.5 Changed Specification Items in R21-11**

<span id="page-89-4"></span>**D.9.6 Deleted Specification Items in R21-11**

<span id="page-89-6"></span>**D.10.1 Added Constraints in R22-11**

<span id="page-89-5"></span>**D.10 Change History for AUTOSAR R22-11 against R21-11**

90 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Number Heading**

none

none

none

none

none

none

<span id="page-90-0"></span>**D.10.2 Changed Constraints in R22-11**

<span id="page-90-1"></span>**D.10.3 Deleted Constraints in R22-11**

<span id="page-90-2"></span>**D.10.4 Added Specification Items in R22-11**

<span id="page-90-3"></span>**D.10.5 Changed Specification Items in R22-11**

<span id="page-90-4"></span>**D.10.6 Deleted Specification Items in R22-11**

<span id="page-90-6"></span>**D.11.1 Added Constraints in R23-11**

<span id="page-90-7"></span>**D.11.2 Changed Constraints in R23-11**

<span id="page-90-8"></span>**D.11.3 Deleted Constraints in R23-11**

<span id="page-90-5"></span>**D.11 Change History for AUTOSAR R23-11 against R22-11**

91 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

<span id="page-91-0"></span>**D.11.4 Added Specification Items in R23-11**

<span id="page-91-1"></span>**D.11.5 Changed Specification Items in R23-11**

<span id="page-91-2"></span>**D.11.6 Deleted Specification Items in R23-11**

[\[TPS\\_FMDT\\_00065\]](#page-46-0) Summary: [FMFeatureSelectionSet](#page-43-3) S includes S1

[\[TPS\\_FMDT\\_00066\]](#page-47-0) Summary: [FMFeatureSelectionSet](#page-43-3) S includes S1 and S2

**Table D.5: Added Specification Items in R23-11**

92 of 92 Document ID 606: AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

**Number Heading**

none

none