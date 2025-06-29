**Document Title** AUTOSAR Feature Model

**Document Change History**

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

• Added [\[TPS\\_FMDT\\_00064\]](#page-13-0)

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 606

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 84

2013-03-15 4.1.1 AUTOSAR

Exchange Format

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 84

writing from the publisher.

[1 Introduction and functional Overview](#page-9-0) 10

[2 Terminology](#page-15-0) 16

[3 Overview](#page-18-0) 19

[4 Feature Model](#page-20-0) 21

4.1 Class [FMFeatureModel](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [\[TPS\\_FMDT\\_00043\] Purpose of](#page-21-0) FMFeatureModel . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00013\] Feature Models are optional](#page-21-1) . . . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00001\] Feature Models may be empty](#page-21-2) . . . . . . . . . . . 22 [4.1.1 Reference](#page-21-3) feature . . . . . . . . . . . . . . . . . . . . . . . 22 [\[TPS\\_FMDT\\_00035\] Definition of](#page-21-4) *Features* of a FMFeatureModel 22

[constr\_5007] FMFeature [shall only be referenced from one](#page-21-5) FM-

[constr\_5019] FMFeatureModel [shall not contain the same](#page-22-0) FM-

[constr\_5020] Every FMFeature [shall be contained in a](#page-22-1) FMFea-

[\[constr\\_5009\] Root feature shall be present if and only if the feature](#page-22-5)

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_FMDT\\_00047\] Feature models are splitable](#page-22-2) . . . . . . . . . 23 [4.1.2 Reference](#page-22-3) root . . . . . . . . . . . . . . . . . . . . . . . . . 23 [\[TPS\\_FMDT\\_00036\] Definition of](#page-22-4) *Root Feature* of a FMFeature-

[FeatureModel](#page-21-5) in the role feature . . . . . . . . . 22

[Feature](#page-22-0) twice . . . . . . . . . . . . . . . . . . . . . 23

[tureModel](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23

[Model](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[model is not empty](#page-22-5) . . . . . . . . . . . . . . . . . . . 23

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[3.1 Feature Model](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.2 Feature Selection](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3 Feature Map](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[\[TPS\\_FMDT\\_00002\] Definition of](#page-15-1) *Feature* . . . . . . . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00003\] Definition of](#page-15-2) *Feature Selection* . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00004\] Definition of](#page-15-3) *Feature Model* . . . . . . . . . . . . . . . . 16 [\[TPS\\_FMDT\\_00005\] Definition of](#page-16-0) *Product Model* . . . . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00006\] Definition of](#page-16-1) *Product Line Model* . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00007\] Definition of](#page-16-2) *Product* . . . . . . . . . . . . . . . . . . . . 17 [\[TPS\\_FMDT\\_00008\] Definition of](#page-16-3) *Product Line* . . . . . . . . . . . . . . . . . 17 [2.1 Terminology from graph theory](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Variant Handling in AUTOSAR](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 The case for Feature Models](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Sample Feature Model](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4 Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.5 Document Conventions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [\[TPS\\_FMDT\\_00064\] Usage of](#page-13-0) *Life Cycle* . . . . . . . . . . . . . . . . . 14 [1.6 Requirements Tracing](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

3 of 84

[model](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24

BindingTime and [maximumIntendedBinding-](#page-25-1)

Time and [minimumIntendedBindingTime](#page-25-2) are

[tributeDef](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[\[TPS\\_FMDT\\_00014\] Definition of](#page-27-2) *Parent Feature*, *Child Feature* . 28

[constr\_5005] FMFeature [shall not be referenced from more than](#page-27-3)

[\[TPS\\_FMDT\\_00034\] Definition of](#page-28-0) *Underlying Graph* of a FMFea-

[\[constr\\_5021\] The underlying graph of a feature model shall be a](#page-28-1)

[\[constr\\_5022\] The root feature of a](#page-28-2) FMFeatureModel refers to the

[4.4.2 Categories of Feature Decompositions](#page-28-3) . . . . . . . . . . . . 29 [TPS\_FMDT\_00015] [MANDATORYFEATURE](#page-28-4) . . . . . . . . . . . . . 29 [\[TPS\\_FMDT\\_00016\]](#page-28-5) OPTIONALFEATURE . . . . . . . . . . . . . . 29 [TPS\_FMDT\_00017] [ALTERNATIVEFEATURE](#page-28-6) . . . . . . . . . . . . 29 [\[TPS\\_FMDT\\_00018\]](#page-29-0) MULTIPLEFEATURE . . . . . . . . . . . . . . 30 [\[TPS\\_FMDT\\_00046\] Semantics of](#page-29-1) FMFeatureDecomposition . 30 [4.4.3 Attributes](#page-29-2) min and max . . . . . . . . . . . . . . . . . . . . . 30 [\[TPS\\_FMDT\\_00012\] Default values for attributes](#page-29-3) min and max of

[constr\_5013] Attributes min and max of [FMFeatureDecomposi-](#page-30-0)

[4.4.4 Hierarchical decomposition of Feature Models](#page-30-1) . . . . . . . . 31 [constr\_5010] [FMFeatureDecomposition](#page-30-2) may refer to a root

[4.4.5 Why use referencing for](#page-30-3) FMFeature instead of aggregation? 31 4.5 Class [FMFeatureRestriction](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32

— AUTOSAR CONFIDENTIAL —

4 of 84

[Time](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[only a hint](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26

one [FMFeatureDecomposition](#page-27-3) . . . . . . . . . . 28

[tureModel](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29

[tree.](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[root of the underlying tree.](#page-28-2) . . . . . . . . . . . . . . . 29

[FMFeatureDecomposition](#page-29-3) . . . . . . . . . . . . . 30

tion reserved for [category MULTIPLEFEATURE](#page-30-0) . 31

[feature of another feature model, but only once.](#page-30-2) . . . 31

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[\[constr\\_5008\] If present, the root feature shall be part of the feature](#page-23-0)

[4.2.2 Intended Binding Time](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [\[TPS\\_FMDT\\_00054\] Semantics of attributes](#page-25-1) minimumIntended-

[\[TPS\\_FMDT\\_00024\] Attributes](#page-25-2) maximumIntendedBinding-

[4.3 Attributes of a Feature](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [\[TPS\\_FMDT\\_00051\] Purpose of](#page-26-1) FMAttributeDef . . . . . . . . . . . 27

[\[constr\\_5026\] Semantics of attributes](#page-26-2) max and min in class FMAt-

4.4 Class [FMFeatureDecomposition](#page-26-3) . . . . . . . . . . . . . . . . . . . 27 [\[TPS\\_FMDT\\_00041\] Purpose of](#page-27-0) FMFeatureDecomposition . . . . . 28 [4.4.1 Constraints and Terminology for](#page-27-1) FMFeatureDecomposition 28

4.2 Class [FMFeature](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [\[TPS\\_FMDT\\_00042\] Purpose of](#page-24-0) FMFeature . . . . . . . . . . . . . . . 25 [4.2.1 Name and Documentation of a Feature](#page-24-1) . . . . . . . . . . . . 25 [\[TPS\\_FMDT\\_00039\] Name of a](#page-24-2) FMFeature . . . . . . . . . . . . 25 [\[TPS\\_FMDT\\_00040\] Description for a](#page-24-3) FMFeature . . . . . . . . . 26

[\[TPS\\_FMDT\\_00045\] Semantics of](#page-31-1) FMFeatureRestriction . . . . . 32 [4.5.1 Identifying and documenting](#page-32-0) FMFeatureRestrictions . . 33 [\[TPS\\_FMDT\\_00062\] Identifying](#page-32-1) FMFeatureRestrictions . . . 33 [\[TPS\\_FMDT\\_00063\] Documenting](#page-32-2) FMFeatureRestrictions . . 33

[4.5.2 Example](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 4.6 Class [FMFeatureRelation](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [\[TPS\\_FMDT\\_00020\] Structure of](#page-33-1) FMFeatureRelation . . . . . . . . 34 [constr\_5001] FMFeatureRelation [shall not establish self-references](#page-34-0) 35 [4.6.1 Attribute](#page-34-1) category . . . . . . . . . . . . . . . . . . . . . . . 35 [TPS\_FMDT\_00021] category attribute of [FMFeatureRelation](#page-34-2) 35

[\[TPS\\_FMDT\\_00023\] Extensibility of](#page-34-3) category attribute of FM-

[4.6.2 Identifying and documenting](#page-34-4) FMFeatureRelations . . . . 35 [\[TPS\\_FMDT\\_00052\] Identifying](#page-34-5) FMFeatureRelations . . . . . . 35 [\[TPS\\_FMDT\\_00061\] Documenting](#page-34-6) FMFeatureRelations . . . . 35

[4.6.3 Predefined Relations](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [\[TPS\\_FMDT\\_00019\] Predefined values for the](#page-35-1) category of FM-

[4.7 Hierarchy, Restrictions and Relations](#page-36-0) . . . . . . . . . . . . . . . . . . . 37

[\[TPS\\_FMDT\\_00060\] Purpose of](#page-38-1) FMFeatureSelectionSet . . . . . . . . . 39 [5.1 Example](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 5.2 Class [FMFeatureSelection](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40 [5.2.1 Reference](#page-40-0) feature . . . . . . . . . . . . . . . . . . . . . . . 41 [5.2.2 Attribute](#page-41-0) state . . . . . . . . . . . . . . . . . . . . . . . . . 42 5.2.3 [FMAttributeValue](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42 [\[TPS\\_FMDT\\_00053\] Semantics of](#page-42-0) FMAttributeValue . . . . . 43

[\[constr\\_5027\] Semantics of attributes](#page-42-1) max and min of FMAt-

[\[constr\\_5028\] Only one](#page-42-2) FMAttributeValue per FMAttribut-

[TPS\_FMDT\_00056] [minimumSelectedBindingTime](#page-43-2) and

[5.3.1 Terminology and constraints](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [constr\_5018] [FMFeatureSelectionSet](#page-44-1) shall not include the

[\[TPS\\_FMDT\\_00009\] Definition of](#page-44-2) *Feature Set* of a FMFeatureS-

5.3 Class [FMFeatureSelectionSet](#page-43-3) . . . . . . . . . . . . . . . . . . . . 44

— AUTOSAR CONFIDENTIAL —

5 of 84

[5.2.3.1 Example](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [5.2.4 Selected Binding Time](#page-43-0) . . . . . . . . . . . . . . . . . . . . . 44 [\[TPS\\_FMDT\\_00055\] Semantics of](#page-43-1) minimumSelectedBinding-

[5 Feature Selection](#page-38-0) 39

[\[TPS\\_FMDT\\_00044\] Semantics of](#page-35-2) FMFeatureRelation . . . . . 36

[FeatureRelation](#page-34-3) . . . . . . . . . . . . . . . . . . 35

[FeatureRelation](#page-35-1) . . . . . . . . . . . . . . . . . . 36

tributeDef in class [FMAttributeValue](#page-42-1) . . . . . 43

[eDef](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

Time and [maximumSelectedBindingTime](#page-43-1) . . . . 44

[maximumSelectedBindingTime](#page-43-2) are only hints . . 44

[same feature twice](#page-44-1) . . . . . . . . . . . . . . . . . . . 45

[electionSet](#page-44-2) . . . . . . . . . . . . . . . . . . . . . 45

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

Feature[s from the associated](#page-44-3) FMFeatureModel . 45

[Set](#page-45-2)s . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

the [include](#page-45-3) relation . . . . . . . . . . . . . . . . . . 46

[of included features](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47

[of included features](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48

[tureMapElement](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58

[ture](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

fer to FMFeatures and [FMAttributeDef](#page-61-0)s, but not

[to system constants](#page-61-0) . . . . . . . . . . . . . . . . . . 62

sAndAttributes [is interpreted as a boolean value.](#page-61-2) 62

consts [can refer to features and system constants](#page-62-0) 63

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[constr\_5023] [FMFeatureSelectionSet](#page-44-3) may only refer to FM-

[5.3.2 Relation](#page-45-0) include . . . . . . . . . . . . . . . . . . . . . . . . 46 [constr\_5024] [FMFeatureSelectionSet](#page-45-1) shall not include itself . 46

[TPS\_FMDT\_00032] *Inclusion graph* for [FMFeatureSelection-](#page-45-2)

[constr\_5002] [FMFeatureSelectionSet](#page-45-3) shall not have cycles in

5.4 state and [include](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [constr\_5003] [FMFeatureSelectionSet](#page-46-1) shall not overwrite the state

[constr\_5025] [FMFeatureSelectionSet](#page-47-0) shall not overwrite the state

[5.5 Valid Feature Selection](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [\[TPS\\_FMDT\\_00030\] Definition of](#page-48-1) *Valid Feature Selection* . . . . . . . . 49

[6.1 Example](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [6.2 Overview](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 6.3 Class [FMFeatureMap](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 6.4 Class [FMFeatureMapElement](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . 53 [6.5 Relationship with](#page-53-0) PredefinedVariant . . . . . . . . . . . . . . . . . 54 [6.6 So, how does it work?](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [\[TPS\\_FMDT\\_00037\] Semantics of](#page-54-1) FMFeatureMapElement . . . . . . 55 [6.7 Which variation points are affected by a particular](#page-55-0) FMFeature? . . . . 56 [\[TPS\\_FMDT\\_00025\] Set of](#page-57-0) *affected variation points* for a FMFea-

[\[TPS\\_FMDT\\_00038\] Definition of](#page-58-0) *Affected Variation Points* for a FMFea-

[7.1 Special Data in Context of Feature Models](#page-59-1) . . . . . . . . . . . . . . . . 60 [\[TPS\\_FMDT\\_00033\] Special data for feature models](#page-59-2) . . . . . . . . . . . 60 [7.2 Formulas that use Features](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 7.2.1 [FMFormulaByFeaturesAndAttributes](#page-60-1) . . . . . . . . . . 61 [constr\_5011] [FMFormulaByFeaturesAndAttributes](#page-61-0) can re-

7.2.2 [FMConditionByFeaturesAndAttributes](#page-61-1) . . . . . . . . 62 [\[TPS\\_FMDT\\_00049\] The result of](#page-61-2) FMConditionByFeature-

7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-61-3) . . . . . . . 62 [TPS\_FMDT\_00048] [FMFormulaByFeaturesAndSwSystem-](#page-62-0)

7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-62-1) . . . . . 63

— AUTOSAR CONFIDENTIAL —

6 of 84

[7 Common Concepts](#page-59-0) 60

[6 Feature Map](#page-49-0) 50

[\[TPS\\_FMDT\\_00050\] The result of](#page-62-2) FMConditionByFeature-

[7.2.5 Evaluating Expressions that use Features and Attributes](#page-63-0) . . 64 [\[TPS\\_FMDT\\_00059\] Definition of](#page-63-1) *recursive feature set* of a FM-

[\[TPS\\_FMDT\\_00058\] Definition of](#page-63-2) *state* of a FMFeature in a FM-

[\[TPS\\_FMDT\\_00057\] Evaluating an Expression that uses Features](#page-63-3)

[A Glossary](#page-65-0) 66

[B Mentioned Class Tables](#page-68-0) 69

[C Constraint History](#page-78-0) 79

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

7 of 84

[C.1 Change History for AUTOSAR R4.1.1](#page-78-1) . . . . . . . . . . . . . . . . . . 79 [C.1.1 Added Constraints R4.1.1](#page-78-2) . . . . . . . . . . . . . . . . . . . . 79 [C.1.2 Changed Constraints R4.1.1](#page-78-3) . . . . . . . . . . . . . . . . . . 79 [C.1.3 Deleted Constraints R4.1.1](#page-78-4) . . . . . . . . . . . . . . . . . . . 79 [C.1.4 Added Traceables R4.1.1](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [C.1.5 Changed Traceables R4.1.1](#page-80-0) . . . . . . . . . . . . . . . . . . 81 [C.1.6 Deleted Traceables R4.1.1](#page-80-1) . . . . . . . . . . . . . . . . . . . 81 [C.2 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-80-2) . . . . . . . . . . 81 [C.2.1 Added Constraints in 4.2.1](#page-80-3) . . . . . . . . . . . . . . . . . . . 81 [C.2.2 Changed Constraints in 4.2.1](#page-80-4) . . . . . . . . . . . . . . . . . . 81 [C.2.3 Deleted Constraints in 4.2.1](#page-80-5) . . . . . . . . . . . . . . . . . . 81 [C.2.4 Added Traceables in 4.2.1](#page-80-6) . . . . . . . . . . . . . . . . . . . . 81 [C.2.5 Changed Traceables in 4.2.1](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [C.2.6 Deleted Traceables in 4.2.1](#page-81-1) . . . . . . . . . . . . . . . . . . . 82 [C.3 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-81-2) . . . . . . . . . . 82 [C.3.1 Added Constraints in 4.2.2](#page-81-3) . . . . . . . . . . . . . . . . . . . 82 [C.3.2 Changed Constraints in 4.2.2](#page-81-4) . . . . . . . . . . . . . . . . . . 82 [C.3.3 Deleted Constraints in 4.2.2](#page-81-5) . . . . . . . . . . . . . . . . . . 82 [C.3.4 Added Traceables in 4.2.2](#page-81-6) . . . . . . . . . . . . . . . . . . . . 82 [C.3.5 Changed Traceables in 4.2.2](#page-81-7) . . . . . . . . . . . . . . . . . . 82 [C.3.6 Deleted Traceables in 4.2.2](#page-81-8) . . . . . . . . . . . . . . . . . . . 82 [C.4 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-82-0) . . . . . . . . . . 83 [C.4.1 Added Constraints in 4.3.0](#page-82-1) . . . . . . . . . . . . . . . . . . . 83 [C.4.2 Changed Constraints in 4.3.0](#page-82-2) . . . . . . . . . . . . . . . . . . 83 [C.4.3 Deleted Constraints in 4.3.0](#page-82-3) . . . . . . . . . . . . . . . . . . 83 [C.4.4 Added Traceables in 4.3.0](#page-82-4) . . . . . . . . . . . . . . . . . . . . 83 [C.4.5 Changed Traceables in 4.3.0](#page-82-5) . . . . . . . . . . . . . . . . . . 83 [C.4.6 Deleted Traceables in 4.3.0](#page-82-6) . . . . . . . . . . . . . . . . . . . 83 [C.5 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-82-7) . . . . . . . . . . 83 [C.5.1 Added Constraints in 4.3.1](#page-82-8) . . . . . . . . . . . . . . . . . . . 83 [C.5.2 Changed Constraints in 4.3.1](#page-82-9) . . . . . . . . . . . . . . . . . . 83

sAndSwSystemconsts [is interpreted as a boolean](#page-62-2)

[value.](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[FeatureSelectionSet](#page-63-1) . . . . . . . . . . . . . . . 64

[FeatureSelectionSet](#page-63-2) . . . . . . . . . . . . . . . 64

[and Attributes](#page-63-3) . . . . . . . . . . . . . . . . . . . . . . 64

[C.5.3 Deleted Constraints in 4.3.1](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [C.5.4 Added Traceables in 4.3.1](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84 [C.5.5 Changed Traceables in 4.3.1](#page-83-2) . . . . . . . . . . . . . . . . . . 84 [C.5.6 Deleted Traceables in 4.3.1](#page-83-3) . . . . . . . . . . . . . . . . . . . 84

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

8 of 84

**Bibliography**

<span id="page-8-3"></span>[4] Methodology

9 of 84

<span id="page-8-0"></span>[1] Generic Structure Template

<span id="page-8-1"></span>[2] Standardization Template

AUTOSAR\_TR\_Methodology

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_RS\_FeatureModelExchangeFormat

<span id="page-8-2"></span>[3] AUTOSAR Feature Model Exchange Format Requirements

<span id="page-8-4"></span>[5] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-9-0"></span>**1 Introduction and functional Overview**

Release 4 of AUTOSAR has added support for Variant Handling, which contributes two

First, variation points have been introduced to AUTOSAR models. An AUTOSAR model with variation points describes a set of AUTOSAR models which have a common structure but differ at certain locations. A variant-free AUTOSAR model is created from such a model by binding the variation points, that is, by keeping some variations and discard-

Second, AUTOSAR defines means to express what constitutes a specific variant, for example which variation points are selected in an "economy" variant and which variation points are selected in a "luxury" variant. This is necessary because an AUTOSAR model with variation points may describe a very large number of variants, but few of

Variant Handling in AUTOSAR is described in chapter on variant handling of *the*

To summarize the previous section, AUTOSAR Variation points are intended to exchange information about where variation occurs in an AUTOSAR model, and to state what the relevant variants are. There are however two aspects that are not yet covered

• Variation points are expressed on a rather low level. For example, the variants 'economy' and 'luxury' typically consist of a large number of variation points, but the fact that these variation points act conjointly is not explicitly visible in the

• There are dependencies between variation points. For example, 'economy' and 'luxury' variants are mutually exclusive, but this relationship is again not explicitly visible in the model. For variation points that are not PostBuild, this could be implemented by appropriately extending the formula language used for the conditions, although this would be difficult to maintain and would also intertwine two independent concepts, variation points and feature modeling. However, such an extension would not work for PostBuild because such variation points only use

The *Feature Model Exchange Format* which we are presenting in this document covers

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

new aspects to the AUTOSAR metamodel as it was defined in release 3.

<span id="page-9-1"></span>**1.1 Variant Handling in AUTOSAR**

ing others.

them are actually used.

by this concept:

model.

simple conditions.

these additional aspects.

10 of 84

*Generic Structure Template* [\[1\]](#page-8-0).

<span id="page-9-2"></span>**1.2 The case for Feature Models**

<span id="page-10-0"></span>**1.3 Sample Feature Model**

**Mandatory:** Engine

**Mandatory:** Doors

**Optional:** Extras

<span id="page-10-1"></span>**1.4 Overview**

11 of 84

**Mandatory:** Engine Controller

**Feature Model:** Sample Car

An example for a feature model is shown in Figure [1.1.](#page-10-2)

**Alternative:** Gasoline Engine

**Alternative:** Gasoline Engine Controller

**Alternative:** Diesel Engine Controller

**Alternative:** Diesel Engine

**Mandatory:** Two Doors

**Optional:** Four Doors

**Optional:** Convertible

**Mandatory:** Electric window lift

<span id="page-10-2"></span>**Figure 1.1: A sample Feature Model**

1. Features reside in the "problem domain". They are even independent from the implementation respectively the product architecture. They are much more abstract than variation points which reside in the "solution domain". Features express common and variable characteristics of the finished product instead of annotating individual locations in a model. A feature model provides a high-level view of

2. A feature model describes the dependencies between individual features. Examples for dependencies include hierarchical structuring of features, features that

model alternatives, and features that require or prohibit other features.

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

**Optional:** Halogen lights

**Optional:** Sunroof

an AUTOSAR model with variations.

AUTOSAR CP Release 4.3.1

**Requires:** Gasline Engine Controller

**Requires:** Diesel Engine Controller

**Conflicts:** Sunroof

**Conflicts:** Four Doors

3. An individual product can be described by selecting a set of features. Of course, such a selection has to obey the dependencies stated in the feature model. A mapping from features to variation points[1](#page-11-1) specifies which variation points are

4. The *Feature Model Exchange Format* establishes an efficient way to exchange

5. Feature models will be optional in AUTOSAR. This means that feature models are an extension; it is still possible to develop and use AUTOSAR models that do

Technical terms are typeset in mono spaced font, e.g. PortPrototype. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. PortPrototypes. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

*Note* Root element of an AUTOSAR description, also the root element in corresponding

adminData [AdminData](#page-68-1) 0..1 aggr This represents the administrative data of an

Autosar file.

<span id="page-11-1"></span><sup>1</sup>More precisely, features will be mapped to values of system constants, which in turn control variation

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=10

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

feature models between different feature modeling tools.

text starting after the d character and terminated by the c character.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

behavior implemented in an instance of the meta-model (i.e. on M1 level).

affected by the selection.

not contain feature models.

<span id="page-11-0"></span>**1.5 Document Conventions**

AUTOSAR XML Schema.

*Class* **AUTOSAR**

*Base* ARObject

XML documents.

tool.

points.

12 of 84

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

structured comment in an AUTOSAR file.

Offset=-10; xml.typeElement=false

0..1 aggr This represents an introduction on the Autosar file.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.roleElement=true; xml.sequence

It is intended for example to rpresent disclaimers

vh.latestBindingTime=blueprintDerivationTime

*Attribute Type Mul. Kind Note*

FileInfoComme

Documentation

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

nt

Block

fileInfoCo mment

introductio

n

field.

13 of 84

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR

model.

Point.shortLabel

and legal notes.

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

xml.sequenceOffset=30

0..1 aggr This represents a possibility to provide a

[\[TPS\\_FMDT\\_00006\]](#page-16-1) [\[TPS\\_FMDT\\_00007\]](#page-16-2) [\[TPS\\_FMDT\\_00008\]](#page-16-3) [\[TPS\\_FMDT\\_00033\]](#page-59-2)

[\[TPS\\_FMDT\\_00035\]](#page-21-4) [\[TPS\\_FMDT\\_00036\]](#page-22-4) [\[TPS\\_FMDT\\_00042\]](#page-24-0) [\[TPS\\_FMDT\\_00054\]](#page-25-1) [\[TPS\\_FMDT\\_00055\]](#page-43-1) [\[TPS\\_FMDT\\_00056\]](#page-43-2)

[\[TPS\\_FMDT\\_00030\]](#page-48-1) [\[TPS\\_FMDT\\_00032\]](#page-45-2) [\[TPS\\_FMDT\\_00058\]](#page-63-2) [\[TPS\\_FMDT\\_00059\]](#page-63-1)

[\[TPS\\_FMDT\\_00039\]](#page-24-2) [\[TPS\\_FMDT\\_00040\]](#page-24-3) [\[TPS\\_FMDT\\_00052\]](#page-34-5) [\[TPS\\_FMDT\\_00061\]](#page-34-6) [\[TPS\\_FMDT\\_00062\]](#page-32-1) [\[TPS\\_FMDT\\_00063\]](#page-32-2)

[\[TPS\\_FMDT\\_00034\]](#page-28-0) [\[TPS\\_FMDT\\_00036\]](#page-22-4)

[\[TPS\\_FMDT\\_00015\]](#page-28-4) [\[TPS\\_FMDT\\_00016\]](#page-28-5) [\[TPS\\_FMDT\\_00017\]](#page-28-6) [\[TPS\\_FMDT\\_00018\]](#page-29-0)

[\[TPS\\_FMDT\\_00019\]](#page-35-1) [\[TPS\\_FMDT\\_00020\]](#page-33-1) [\[TPS\\_FMDT\\_00021\]](#page-34-2) [\[TPS\\_FMDT\\_00023\]](#page-34-3) [\[TPS\\_FMDT\\_00030\]](#page-48-1) [\[TPS\\_FMDT\\_00044\]](#page-35-2) [\[TPS\\_FMDT\\_00045\]](#page-31-1) [\[TPS\\_FMDT\\_00048\]](#page-62-0) [\[TPS\\_FMDT\\_00049\]](#page-61-2) [\[TPS\\_FMDT\\_00050\]](#page-62-2)

[\[TPS\\_FMDT\\_00043\]](#page-21-0)

[\[TPS\\_FMDT\\_00060\]](#page-38-1)

[\[TPS\\_FMDT\\_00041\]](#page-27-0)

[\[TPS\\_FMDT\\_00046\]](#page-29-1)

[\[TPS\\_FMDT\\_00057\]](#page-63-3)

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

Life Cycles in the FeatureModelExchangeFormat are described by making use of the Life Cycle Support as described in the *Generic Structure Template* [\[1\]](#page-8-0). c

The following table references the requirements specified in [\[3\]](#page-8-2) and links to the fulfill-

<span id="page-13-4"></span>**[RS\_FMDT\_00001]** Support Product Lines [\[TPS\\_FMDT\\_00004\]](#page-15-3) [\[TPS\\_FMDT\\_00005\]](#page-16-0)

<span id="page-13-2"></span>**[RS\_FMDT\_00002]** Features [\[TPS\\_FMDT\\_00002\]](#page-15-1) [\[TPS\\_FMDT\\_00024\]](#page-25-2)

<span id="page-13-3"></span>**[RS\_FMDT\_00003]** Feature Selection [\[TPS\\_FMDT\\_00003\]](#page-15-2) [\[TPS\\_FMDT\\_00009\]](#page-44-2)

<span id="page-13-5"></span>**[RS\_FMDT\_00005]** Feature Decomposition [\[TPS\\_FMDT\\_00014\]](#page-27-2) [\[TPS\\_FMDT\\_00030\]](#page-48-1)

<span id="page-13-7"></span>**[RS\_FMDT\_00009]** Attributes for features [\[TPS\\_FMDT\\_00051\]](#page-26-1) [\[TPS\\_FMDT\\_00053\]](#page-42-0)

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

ventions of the standard.

**[TPS\_FMDT\_00064] Usage of** *Life Cycle* d

<span id="page-13-1"></span>**1.6 Requirements Tracing**

<span id="page-13-6"></span>**[RS\_FMDT\_00004]** Features should have

<span id="page-13-8"></span>**[RS\_FMDT\_00006]** Characteristics of

<span id="page-13-10"></span>**[RS\_FMDT\_00008]** Relationships between

names

Subfeatures

features

<span id="page-13-9"></span>**[RS\_FMDT\_00007]** Multiplicity of Features [\[TPS\\_FMDT\\_00012\]](#page-29-3)

Traceability ([\[2\]](#page-8-1)).

*[\(RS\\_FMDT\\_00012\)](#page-14-0)*

ments of these.

14 of 84

<span id="page-13-0"></span>([\[2\]](#page-8-1)).

[\[TPS\\_FMDT\\_00057\]](#page-63-3)

[\[TPS\\_FMDT\\_00047\]](#page-22-2)

[\[TPS\\_FMDT\\_00033\]](#page-59-2)

[\[TPS\\_FMDT\\_00054\]](#page-25-1)

[\[TPS\\_FMDT\\_00055\]](#page-43-1)

[\[TPS\\_FMDT\\_00025\]](#page-57-0) [\[TPS\\_FMDT\\_00037\]](#page-54-1) [\[TPS\\_FMDT\\_00038\]](#page-58-0) [\[TPS\\_FMDT\\_00048\]](#page-62-0) [\[TPS\\_FMDT\\_00049\]](#page-61-2) [\[TPS\\_FMDT\\_00050\]](#page-62-2)

[\[TPS\\_FMDT\\_00033\]](#page-59-2) [\[TPS\\_FMDT\\_00064\]](#page-13-0)

[\[TPS\\_FMDT\\_00001\]](#page-21-2) [\[TPS\\_FMDT\\_00013\]](#page-21-1)

<span id="page-14-5"></span>**[RS\_FMDT\_00010]** Integration with AUTOSAR

<span id="page-14-2"></span>**[RS\_FMDT\_00011]** Feature Model should be

<span id="page-14-0"></span>**[RS\_FMDT\_00012]** Distributed maintenance of

<span id="page-14-6"></span>**[RS\_FMDT\_00013]** Integration in AUTOSAR

<span id="page-14-1"></span>**[RS\_FMDT\_00014]** Feature Models are

<span id="page-14-3"></span>**[RS\_FMDT\_00015]** Features may Specify

<span id="page-14-4"></span>**[RS\_FMDT\_00016]** Feature Selections may

15 of 84

splitable

optional

variant handling

Feature Models

Methodology

Binding Times

Specify Binding Times

**Table 1.2: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

describes

Product Model

Provides describes

bind variabilities

Product Line Model

Additions by Feature Model Concept Already exists in AUTOSAR 4.0

Implements

• **[TPS\_FMDT\_00002] Definition of** *Feature* d

Variant Selectors

**Problem Domain Solution Domain**

the individual products in a product line. c*[\(RS\\_FMDT\\_00002\)](#page-13-2)*

<span id="page-15-2"></span>• **[TPS\_FMDT\_00003] Definition of** *Feature Selection* d

<span id="page-15-3"></span>• **[TPS\_FMDT\_00004] Definition of** *Feature Model* d

*Product Line Model* in the problem domain.

<span id="page-15-4"></span>**Figure 2.1: Overview of Feature Model Terminology**

Figure [2.1](#page-15-4) presents an overview of the terminology used for feature modeling. We define seven terms that are specific to the *Feature Model Exchange Format*, namely *Feature*, *Feature Selection*, *Feature Model*, *Product Model*, *Product Line Model*, *Prod-*

A *Feature* describes an essential characteristic of a product. *Features* usually differentiate one product from similar products – in our context, features differentiate

A *Feature Selection* is always paired with a *Feature Model*. All dependencies and relations that are defined in the *Feature Model* shall be obeyed. c

A *Feature Model* describes the available features of a product line and their interrelations / interdependencies. In other words, a *Feature Model* describes a

For example, a car may have either a gasoline or a diesel engine, so the features *Gasoline* and *Diesel* are alternatives. A seven-seat configuration of a car might require air conditioning, so the feature *Seven Seats* requires the feature *Air*

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

— AUTOSAR CONFIDENTIAL —

A *Feature Selection* is a set of *Features* that describes a specific product.

<span id="page-15-0"></span>**2 Terminology**

Feature Selection

select features

Feature Model

Feature

<span id="page-15-1"></span>*uct* and *Product Line*:

*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

*Conditioning*.

16 of 84

0..\*

AUTOSAR CP Release 4.3.1

Product

Product Line

consists of

A *Feature Model* is usually paired with a Product Line Model. c

A *Product Model* describes a product. A *Product Model* does not contain variation points anymore (except for *PostBuild* variation points). It is derived from the

In AUTOSAR, a *Product Model* is a collection of M1 artifacts that describes a

Except for *PostBuild* variation points, The *Product Model* conforms to the Pure Metamodel as defined in the chapter on variant handling in the *Generic Structure*

A *Product Line Model* is similar to a *Product Model*, but contains variation points of all binding times. A *Product Model* is created out of a *Product Line Model* by keeping certain variations, and discarding others (i.e., binding). The only variation points that are still allowed in a *Product Model* are *PostBuild* variation points.

In the context of feature modeling, this selection process is steered by a *Feature Selection* (more precisely, the variant selection Process (binding) is controlled by variant selectors ([SwSystemconst](#page-75-0)) who's values in turn may be derived from

In AUTOSAR, A *Product Line Model* is a collection of M1 artifacts which describe a set of *Product Models* with common characteristics. A *Product Line Model* is an instance of an extended metamodel as defined in the chapter on variant handling

A *Product is* an artifact that is the outcome of some type of process, for example

In AUTOSAR, a *Product* is a collection of M0 artifacts. In our terminology, it is

A *Product Line* is a collection of *Product*s that are related. A *Product Line* usually consists of a set of *Product*s that have a certain amount of common aspects and a number of aspects that differentiate the individual *Products* from each other.

In our terminology, a *Product Line* is described by a *Product Line Model*, which in

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-16-0"></span>• **[TPS\_FMDT\_00005] Definition of** *Product Model* d

*Product Line Model* by "binding" the variation points.

<span id="page-16-1"></span>• **[TPS\_FMDT\_00006] Definition of** *Product Line Model* d

in the *Generic Structure Template* [\[1\]](#page-8-0). c*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

described by a *Product Model* on M1 Level. c*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

turn is described by a *Feature Model*. c*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

<span id="page-16-2"></span>• **[TPS\_FMDT\_00007] Definition of** *Product* d

a software that runs on one or more ECUs.

<span id="page-16-3"></span>• **[TPS\_FMDT\_00008] Definition of** *Product Line* d

*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

particular *Product*.

Feature selection).

17 of 84

*Template* [\[1\]](#page-8-0). c*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

In this section, we define several terms that already have a meaning in AUTOSAR or elsewhere. This is especially true for the terms *Feature* and *Product*. A more concise definition might be *AUTOSAR Featuremodel Feature* or *AUTOSAR Featuremodel*

However, it is easy to see that readability of this document would be significantly impacted by such a choice of words. Terms such as Feature have been established in the literature on feature modeling for some time, so using a different term would not be

Hence, we have decided to go with the established terms despite the overlap with existing AUTOSAR terminology. Since these terms are only used in the context of

In this document, we do occasionally use concepts from graph theory to provide formal

• A directed[1](#page-17-1) *graph* is a tuple (V, E) where E ⊆ V × V . V are called the *nodes* of

• A *path* p in a graph G = (V, E) is a sequence p = v1, v2, . . . , v<sup>n</sup> of nodes with

, v) ∈ E). In other words, an isolated node is one that has no edges.

1. ∀v ∈ V : ∃ path p = {r, v2, . . . , v}. In other words, for every node v ∈ V , there

<span id="page-17-5"></span>2. ¬∃v ∈ V : (v, r) ∈ E. In other words, the root node has no incoming edge.

<span id="page-17-1"></span>In this document, we need only directed graphs, so we are using the term *graph* synonymous with

— AUTOSAR CONFIDENTIAL —

<span id="page-17-4"></span>• A *tree* is a graph G = (V, E) with *root* r ∈ V that has the following properties:

, vi+1) ∈ E. p *starts* at v<sup>1</sup> and *ends* at vn.

, v) ∈ E. In other words, any node that is not the

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

0

: ((v, v<sup>0</sup>

) ∈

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

**A note on the terminology**

helpful for anybody familiar with the field.

<span id="page-17-0"></span>**2.1 Terminology from graph theory**

G, and E are called the *edges* of G.

v<sup>i</sup> ∈ V and ∀i ∈ {1, . . . n − 1} : (v<sup>i</sup>

<span id="page-17-6"></span>3. ∀v ∈ V, v 6= r : ∃˙ v

5. size(V ) = size(E) + 1.

E ∨ (v 0

1

18 of 84

*directed graph*.

*Product*.

<span id="page-18-0"></span>**3 Overview**

<span id="page-18-1"></span>**3.1 Feature Model**

([FMFeatureRestriction](#page-31-2)).

<span id="page-18-2"></span>**3.2 Feature Selection**

<span id="page-18-3"></span>**3.3 Feature Map**

Publishing Co, 2000

19 of 84

trees.

An AUTOSAR feature model consists of three different structures[1](#page-18-4)

A feature model ([FMFeatureModel](#page-20-2)) consists of a number of features ([FMFeature](#page-23-2)), which are organized hierarchically ([FMFeatureDecomposition](#page-27-4)). That is, each feature may contain a number of subfeatures, which in turn may contain subfeatures of their own and so on. In other words: a feature model consists of one or more feature

As a special case, it is possible to distribute (split) feature models over several

Also, there may be interdependencies between features. For example, features may represent alternatives and are thus mutually exclusive ([FMFeatureDecomposition](#page-27-4)), or a feature may require one or more other features, contradict other features ([FMFea](#page-33-2)[tureRelation](#page-33-2)), or features may include an expression that restricts their applicability

A feature selection is a set of features that describe an actual product. For example, a specific car model is described by its set of features. This is implemented by a [FMFeatureSelectionSet](#page-43-4), which contains a number of [FMFeatureSelection](#page-40-1)s, each of which defines the state of a [FMFeature](#page-23-2) within this particular feature selection.

A feature selection is said to be valid if all the restrictions and relations defined for its

Feature selections are handled separately from feature models because there usually are many different feature selections for a single feature model. For example, different

In AUTOSAR Variant Handling, variation points are controlled by system constants. An expression that is based on system constants is used to determine whether a particular

<span id="page-18-4"></span><sup>1</sup>Many concepts described in this document are adapted from *Generative Programming: Methods, Tools, and Applications*, Krzysztof Czarnecki and Ulrich W. Eisenecker, ACM Press/Addison-Wesley

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

features as well as the hierarchical structure of the feature model are obeyed.

cars are represented by different feature selections.

AUTOSAR files. It is also possible to partition a large feature tree into subtrees.

itself, the *feature selection*, and finally the *feature map*.

AUTOSAR CP Release 4.3.1

: the *feature model*

variation point is 'on' or 'off'. One consequence is that the same system constant may

Hence, features cannot be mapped directly to variation points, but need to choose values for the system constants which are used in the variation points' expressions.

This is done by feature maps ([FMFeatureMap](#page-52-2)). In a nutshell, each element of a feature map ([FMFeatureMapElement](#page-52-3)) contains a set of conditions ([FMFeatureMap-](#page-54-2)[Condition](#page-54-2)) that are based on features and feature attributes and a set of assertions ([FMFeatureMapAssertion](#page-55-1)) that are based on features and system constants. If any of the conditions and all of the assertions evaluate to *true*, then the mapping lists a

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

be used to control several variation points.

20 of 84

number of system constants and chooses values for them.

FMFeature + maximumIntendedBindingTime :BindingTimeEnum [0..1] + minimumIntendedBindingTime :BindingTimeEnum [0..1]

«atpSplitable» +feature 0..\*

FMFeatureModel

FMFeatureDecomposition

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

+decomposition 0..\*

+feature 1..\*

<span id="page-20-3"></span>+ category :CategoryString + max :PositiveInteger [0..1] + min :PositiveInteger [0..1]

<span id="page-20-0"></span>**4 Feature Model**

Identifiable

+attributeDef 0..\*

+relation 0..\*

+feature 1..\*

<span id="page-20-2"></span>**Figure 4.1: Class [FMFeatureModel](#page-20-2)**

*Note* A Feature model describes the features of a product line and their dependencies. Feature models are an optional part of an AUTOSAR model.

*Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=FMFeatureModels

+restriction 0..\*

Identifiable

Identifiable

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

FMAttributeDef + defaultValue :Numerical [0..1]

FMFeatureRestriction

+restriction 1

FMFormulaByFeaturesAndAttributes FMConditionByFeaturesAndAttributes

FMFeatureRelation

<span id="page-20-1"></span>**4.1 Class [FMFeatureModel](#page-20-2)**

*Class* **FMFeatureModel**

21 of 84

+ max :Limit + min :Limit

AUTOSAR CP Release 4.3.1

ARElement

+root 0..1

ARElement

model. No FMFeature may be contained twice in this list. Also, each FMFeature may be contained

attribute root points to the root of this tree.

on only one feature model.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=feature

*Attribute Type Mul. Kind Note*

*[\(RS\\_FMDT\\_00001\)](#page-13-4)*

<span id="page-21-1"></span>models, including *zero*.

*[\(RS\\_FMDT\\_00014\)](#page-14-1)*

feature models.

*[\(RS\\_FMDT\\_00002\)](#page-13-2)*

22 of 84

<span id="page-21-3"></span>**4.1.1 Reference [feature](#page-21-6)**

<span id="page-21-6"></span>feature [FMFeature](#page-23-2) \* ref "feature" holds the list of features of the feature

<span id="page-21-7"></span>root [FMFeature](#page-23-2) 0..1 ref The features of a feature model define a tree. The

**Table 4.1: FMFeatureModel**

<span id="page-21-0"></span>**[TPS\_FMDT\_00043] Purpose of [FMFeatureModel](#page-20-2)** d A [FMFeatureModel](#page-20-2) describes the available features of a product line, as defined in [\[TPS\\_FMDT\\_00004\]](#page-15-3). c

A feature model is implemented by the class [FMFeatureModel](#page-20-2). As [FMFeature-](#page-20-2)[Model](#page-20-2) is an [ARElement](#page-68-2), an AUTOSAR model may contain any number of feature

**[TPS\_FMDT\_00013] Feature Models are optional** d An AUTOSAR model that does not contain a feature model is still a valid AUTOSAR model. c*[\(RS\\_FMDT\\_00014\)](#page-14-1)*

**[TPS\_FMDT\_00001] Feature Models may be empty** d A [FMFeatureModel](#page-20-2) may have zero references to [FMFeature](#page-23-2) elements in the role [feature](#page-21-6). c

If an AUTOSAR model contains more than one feature model, then these feature models may interact with each other in two ways. First, feature models may use other feature models as sub-models, as defined in Section [4.4.4.](#page-30-1) Second, restrictions [\(4.5\)](#page-31-0) and relations [\(4.6\)](#page-33-0) between features may refer to features that are defined in other

Each [FMFeatureModel](#page-20-2) contains a number of [FMFeature](#page-23-2) elements in the role [fea-](#page-21-6)

<span id="page-21-4"></span>**[TPS\_FMDT\_00035] Definition of** *Features* **of a [FMFeatureModel](#page-20-2)** d Let F be a [FMFeatureModel](#page-20-2) and let {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-2)s that are referenced from F in the role [feature](#page-21-6). Then {f1, f2, . . . , fn} are the *features of* F. c

**[constr\_5007] [FMFeature](#page-23-2) shall only be referenced from one [FMFeatureModel](#page-20-2) in**

— AUTOSAR CONFIDENTIAL —

<span id="page-21-2"></span>Especially, feature models may be empty, i.e., contain no features.

[ture](#page-21-6). These elements represent the *features* of the feature model.

<span id="page-21-5"></span>A [FMFeature](#page-23-2) can only be part of a single [FMFeatureModel](#page-20-2):

**the role [feature](#page-21-6)** d Let f be a [FMFeature](#page-23-2), and F,F

AUTOSAR CP Release 4.3.1

<sup>0</sup> be [FMFeatureModel](#page-20-2)s where

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<sup>0</sup> also references f in the role [feature](#page-21-6).

F references f in the role [feature](#page-21-6), and F

<span id="page-22-0"></span>Obviously, a [FMFeatureModel](#page-20-2) shall not contain the same feature twice.

0 . c*()*

**[constr\_5019] [FMFeatureModel](#page-20-2) shall not contain the same [FMFeature](#page-23-2) twice** d Let F be a [FMFeatureModel](#page-20-2), and let f, f<sup>0</sup> be [FMFeature](#page-23-2)s that are referenced from

On the other hand, there are no "isolated" features; every [FMFeature](#page-23-2) is part of a

**[constr\_5020] Every [FMFeature](#page-23-2) shall be contained in a [FMFeatureModel](#page-20-2)** d For every [FMFeature](#page-23-2) f, there shall be a [FMFeatureModel](#page-20-2) that refers to f in the role

Constraint [\[constr\\_5020\]](#page-22-1) makes sure that there are no "standalone" features, which would be technically possible because [FMFeature](#page-23-2) is an [ARElement](#page-68-2), but is not useful

Finally, feature models can be distributed over several physical ARXML files if neces-

**[TPS\_FMDT\_00047] Feature models are splitable** d The relation [feature](#page-21-6) has the stereotype atpSplitable. That is, a [FMFeatureModel](#page-20-2) may be distributed over

As the features of a feature model are organized in a tree structure (see Section [4.4\)](#page-26-3), there is exactly one feature that sits at the top of the tree. The feature model has an

[root](#page-21-7) is not strictly necessary because it would be possible to infer the root feature from the hierarchical structure of a feature model (see Section [4.4\)](#page-26-3). However, [root](#page-21-7) is included for convenience and to assist tools in checking the integrity of the model.

<span id="page-22-4"></span>**[TPS\_FMDT\_00036] Definition of** *Root Feature* **of a [FMFeatureModel](#page-20-2)** d Let F be a [FMFeatureModel](#page-20-2) that refers to a [FMFeature](#page-23-2) f in the role [root](#page-21-7). Then f is called

We need to define two constraints for the root feature. First, if the feature model is not

**[constr\_5009] Root feature shall be present if and only if the feature model is not empty** d If a [FMFeatureModel](#page-20-2) refers to one or more [FMFeature](#page-23-2) elements in the role [feature](#page-21-6), then exactly one of them shall be referenced by [FMFeatureModel](#page-20-2) in the

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-22-5"></span>empty – that is, it has features – then one feature shall be the root feature:

Then F = F

0 . c*()*

<span id="page-22-1"></span>[FMFeatureModel](#page-20-2).

[feature](#page-21-6). c*()*

in this context.

<span id="page-22-3"></span>**4.1.2 Reference [root](#page-21-7)**

<span id="page-22-2"></span>sary.

role [root](#page-21-7).

23 of 84

F in the role [feature](#page-21-6). Then f 6= f

several ARXML files. c*[\(RS\\_FMDT\\_00011\)](#page-14-2)*

extra reference [root](#page-21-7) which points to that feature.

the *root feature* of F. c*[\(RS\\_FMDT\\_00002,](#page-13-2) [RS\\_FMDT\\_00005\)](#page-13-5)*

On the contrary, if [FMFeatureModel](#page-20-2) does not refer to any [FMFeature](#page-23-2)s in the role

**[constr\_5008] If present, the root feature shall be part of the feature model** d Let r be the [FMFeature](#page-23-2) referenced from [FMFeatureModel](#page-20-2) in the role [root](#page-21-7), and {f1, f2, . . . , fn} the set of features referenced from the same [FMFeatureModel](#page-20-2) in the

We will come back to the root feature later with constraint [\[constr\\_5022\]](#page-28-2) where we require that the root feature points to the root of the feature tree, and [\[constr\\_5010\]](#page-30-2) where we allow a feature to use the root feature (but only that) of another feature

Each [FMFeatureModel](#page-20-2) consists of a number of [FMFeature](#page-23-2)s, which in turn are organized in a hierarchical, tree-like structure. This hierarchy establishes a parent-child relation among features, where every feature that is not the root feature has exactly

*Note* A FMFeature describes an essential characteristic of a product. Each FMFeature is

*Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

[FMAttributeDef](#page-26-4) \* aggr This defines the attributes of the given feature.

are fulfilled.

— AUTOSAR CONFIDENTIAL —

\* aggr Lists the sub-features of a feature.

the development process.

the development process.

0..1 attr Defines an upper bound for the binding time of the

0..1 attr Defines a lower bound for the binding time of the

\* aggr Defines relations for FMFeatures, for example

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

variation points that are associated with the FMFeature. This attribute is meant as a hint for

variation points that are associated with the FMFeature. This attribute is meant as a hint for

dependencies on other FMFeatures, or conflicts with other FMFeatures. A FMFeature can only be part of a FMFeatureSelectionSet if all its relations

<span id="page-23-0"></span>Second, the root feature of a feature model shall be one of its own features:

Then the following condition shall hold: r ∈ {f1, f2, . . . , fn}. c*()*

one parent, and any number of children, including zero.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

[FMFeatureDeco](#page-27-4) [mposition](#page-27-4)

BindingTimeEn

BindingTimeEn

um

um

<span id="page-23-6"></span>relation [FMFeatureRelat](#page-33-2) [ion](#page-33-2)

<span id="page-23-2"></span>contained in exactly one FMFeatureModel.

**Tags:** atp.recommendedPackage=FMFeatureModels

[feature](#page-21-6), then [root](#page-21-7) shall be empty. c*()*

role [feature](#page-21-6).

model as a subfeature.

*Class* **FMFeature**

<span id="page-23-7"></span>attributeDe

<span id="page-23-5"></span>decomposi

<span id="page-23-3"></span>maximumI ntendedBi ndingTime

<span id="page-23-4"></span>minimumIn tendedBin dingTime

24 of 84

f

tion

<span id="page-23-1"></span>**4.2 Class [FMFeature](#page-23-2)**

can only be part of a FMFeatureSelectionSet if at least one of its restrictions evaluates to true.

\* aggr Defines restrictions for FMFeatures. A FMFeature

**Table 4.2: FMFeature**

<span id="page-24-0"></span>**[TPS\_FMDT\_00042] Purpose of [FMFeature](#page-23-2)** d A [FMFeature](#page-23-2) describes an essential characteristic of a product, as defined in [\[TPS\\_FMDT\\_00002\]](#page-15-1). c*[\(RS\\_FMDT\\_00002\)](#page-13-2)*

**[FMFeatureDecomposition](#page-27-4)** A *decomposition* defines how features are organized

**[FMFeatureRestriction](#page-31-2)** A *restriction* contains a formula that constrains the inclu-

**[FMFeatureRelation](#page-33-2)** A *relation* expresses constraints among features. A relation

**[FMAttributeDef](#page-26-4)** An *attribute* defines a numerical attribute of a feature. Attributes

[FMFeature](#page-23-2) has two attributes, [maximumIntendedBindingTime](#page-23-3) and [minimu](#page-23-4)[mIntendedBindingTime](#page-23-4), which specify the intended binding time for the variation

<span id="page-24-2"></span>**[TPS\_FMDT\_00039] Name of a [FMFeature](#page-23-2)** d The attribute [shortName](#page-74-1) may be used to identify a feature. Furthermore, the attribute [longName](#page-71-1) may be used to provide a

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

actual value may be further refined in a feature selection (Section [5\)](#page-38-0).

are used by restrictions (see Section [4.5\)](#page-31-0) and feature maps (see Section [6](#page-49-0) [6.4\)](#page-52-1). Features themselves define only the attribute and an optional default value; the

points from one feature to one or more other features and defines a relationship between these features. For example, relationships may be used to express that one feature *requires* another feature, or *conflicts* with several other features.

hierarchically. It also imposes certain constraints among features: there are

sion of a feature into a valid *feature selection* ([\[TPS\\_FMDT\\_00030\]](#page-48-1)). There may also be more than one restriction. A feature may only be part of a valid feature

*Attribute Type Mul. Kind Note*

A [FMFeature](#page-23-2) aggregates the following elements:

*mandatory*, *optional*, *alternative* and *multiple*-features.

selection if at least one its restrictions evaluates to *true*.

Feature restrictions are described in Section [4.5.](#page-31-0)

Feature relations are described in Section [4.6.](#page-33-0)

Feature attributes are described in Section [4.3.](#page-26-0)

<span id="page-24-1"></span>**4.2.1 Name and Documentation of a Feature**

25 of 84

points that are associated with this feature (see Section [4.2.2\)](#page-25-0).

<span id="page-24-3"></span>human readable name for a [FMFeature](#page-23-2). c*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

Feature decomposition is described in Section [4.4.](#page-26-3)

restriction [FMFeatureRestr](#page-31-2) [iction](#page-31-2)

**[TPS\_FMDT\_00040] Description for a [FMFeature](#page-23-2)** d The attributes [introduction](#page-71-2) and [desc](#page-70-1) may be used to provide a human readable description for a [FMFeature](#page-23-2). c

• [introduction](#page-71-2) [TPS\_GST\_00103] contains introductory documentation about

• [desc](#page-70-1) [TPS\_GST\_00100] contains a brief description about *what the feature is*.

The attributes [shortName](#page-74-1), [longName](#page-71-1), [introduction](#page-71-2) and [desc](#page-70-1) are not visible in Figure [4.1,](#page-20-3) but stem from the fact that [FMFeature](#page-23-2) is based on [ARElement](#page-68-2), which in

The class [FMFeature](#page-23-2) contains two optional attributes [minimumIntendedBind](#page-23-4)[ingTime](#page-23-4) and [maximumIntendedBindingTime](#page-23-3), which define lower and upper bounds for the intended binding time (binding times are explained in the AUTOSAR

**[TPS\_FMDT\_00054] Semantics of attributes [minimumIntendedBindingTime](#page-23-4) and [maximumIntendedBindingTime](#page-23-3)** d Let f be a [FMFeature](#page-23-2) and V be the set of affected variation points of f as defined in [\[TPS\\_FMDT\\_00038\]](#page-58-0). Then the following

1. If the attribute [minimumIntendedBindingTime](#page-23-4) exists and has value min, then

2. If the attribute [maximumIntendedBindingTime](#page-23-3) exists and has value max, then

[\[TPS\\_FMDT\\_00054\]](#page-25-1) refers to the variation points that are associated with a [FMFea](#page-23-2)[ture](#page-23-2). This information is not available through a [FMFeatureModel](#page-20-2), but is defined in a [FMFeatureMap](#page-52-2) (see Section [6\)](#page-49-0). Hence, the attributes [minimumIntendedBind](#page-23-4)[ingTime](#page-23-4) and [maximumIntendedBindingTime](#page-23-3) can only be interpreted when a [FM-](#page-52-2)

**[TPS\_FMDT\_00024] Attributes [maximumIntendedBindingTime](#page-23-3) and [minimu](#page-23-4)[mIntendedBindingTime](#page-23-4) are only a hint** d The values of [maximumIntendedBind](#page-23-3)[ingTime](#page-23-3) and [minimumIntendedBindingTime](#page-23-4) are only meant as a hint for the development process to guide the selection of correct variability implementation. c

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-25-1"></span>Methodology[\[4\]](#page-8-3)) of the variation points that are associated with the [FMFeature](#page-23-2).

As outlined in [\[1\]](#page-8-0), [introduction](#page-71-2) and [desc](#page-70-1) are intended to be used as follows:

*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

*how the feature may be used*.

<span id="page-25-0"></span>**4.2.2 Intended Binding Time**

min ≤ bindingtime(v).

bindingtime(v) ≤ max.

<span id="page-25-2"></span>[FeatureMap](#page-52-2) is also available.

*[\(RS\\_FMDT\\_00002\)](#page-13-2)*

26 of 84

c*[\(RS\\_FMDT\\_00002,](#page-13-2) [RS\\_FMDT\\_00015\)](#page-14-3)*

turn is based on [Identifiable](#page-70-0) and [Referrable](#page-74-0).

conditions are implied for every variation point v ∈ V :

Each [FMFeature](#page-23-2) aggregates zero or more [FMAttributeDef](#page-26-4) elements, each of

<span id="page-26-4"></span>Numerical 0..1 attr This represents the default value of the attribute.

attribute

attribute

**Table 4.3: FMAttributeDef**

<span id="page-26-1"></span>**[TPS\_FMDT\_00051] Purpose of [FMAttributeDef](#page-26-4)** d [FMAttributeDef](#page-26-4) defines attributes for features. Each [FMAttributeDef](#page-26-4) contains an optional [defaultValue](#page-26-5) and defines limits for its value with the attributes [max](#page-26-6) and [min](#page-26-7). c*[\(RS\\_FMDT\\_00009\)](#page-13-7)*

<span id="page-26-2"></span>**[constr\_5026] Semantics of attributes [max](#page-26-6) and [min](#page-26-7) in class [FMAttributeDef](#page-26-4)** d The following conditions shall hold for all instances of the class [FMAttributeDef](#page-26-4):

• [min](#page-26-7) < [defaultValue](#page-26-5) ≤ [max](#page-26-6) ([min](#page-26-7) is an open interval, [max](#page-26-6) is a closed interval)

• [min](#page-26-7) ≤ [defaultValue](#page-26-5) < [max](#page-26-6) ([min](#page-26-7) is a closed interval, [max](#page-26-6) is an open interval)

Since [FMAttributeDef](#page-26-4)s are [Identifiable](#page-70-0)s, they have a [shortName](#page-74-1) that can be

Each [FMFeature](#page-23-2) aggregates one or more [FMFeatureDecomposition](#page-27-4) elements. A [FMFeatureDecomposition](#page-27-4) contains references to other features, and thus establishes a hierarchical organization of features. This hierarchy imposes certain restrictions on [FMFeature](#page-23-2)s, for example declares some features as optional or mutually exclusive. It may also connect one [FMFeatureModel](#page-20-2) to another [FMFeatureModel](#page-20-2)

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

• [min](#page-26-7) ≤ [defaultValue](#page-26-5) ≤ [max](#page-26-6) ([min](#page-26-7) and [max](#page-26-6) are both closed intervals)

• [min](#page-26-7) < [defaultValue](#page-26-5) < [max](#page-26-6) ([min](#page-26-7) and [max](#page-26-6) are both open intervals)

An example on how to use attributes is presented in Section [5.2.3.1.](#page-42-3)

<span id="page-26-3"></span>**4.4 Class [FMFeatureDecomposition](#page-27-4)**

<span id="page-26-0"></span>**4.3 Attributes of a Feature**

which defines an attribute of a feature.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note*

*Note* This metaclass represents the ability to define attributes for a feature.

<span id="page-26-6"></span>max Limit 1 attr Maximum possible value for the value of this

<span id="page-26-7"></span>min Limit 1 attr Minimum possible value for the value of this

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

*Class* **FMAttributeDef**

<span id="page-26-5"></span>defaultValu

e

c*()*

27 of 84

used as the name of the attribute.

by referring to its [root](#page-21-7) feature.

<span id="page-27-4"></span>defines the type of dependency that is defined by the FMFeatureDecomposition. There are four different categories: MANDATORYFEATURE, OPTIONALFEATURE, ALTERNATIVEFEATURE,

defined by the FMFeatureDecomposition.

MULTIPLEFEATURE, this defines the maximum

MULTIPLEFEATURE, this defines the minimum

0 , and f

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

0

is a *child feature*

and MULTIPLEFEATURE.

number of features allowed.

number of features allowed.

*Class* **FMFeatureDecomposition**

category.

of [FMFeature](#page-23-2)s. c*[\(RS\\_FMDT\\_00005\)](#page-13-5)*

[ture](#page-23-2) f

28 of 84

0

of f. c*[\(RS\\_FMDT\\_00005\)](#page-13-5)*

*Base* ARObject

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note*

*Note* A FMFeatureDecomposition describes dependencies between a list of features and

<span id="page-27-6"></span>category CategoryString 1 attr The category of a FMFeatureDecomposition

<span id="page-27-5"></span>feature [FMFeature](#page-23-2) 1..\* ref The features that are affected by the dependency

**Table 4.4: FMFeatureDecomposition**

<span id="page-27-0"></span>**[TPS\_FMDT\_00041] Purpose of [FMFeatureDecomposition](#page-27-4)** d Each [FMFeature](#page-23-2) aggregates zero or more [FMFeatureDecomposition](#page-27-4) elements in the role [decom](#page-23-5)[position](#page-23-5). [FMFeatureDecomposition](#page-27-4) thus establishes a hierarchical organization

A [FMFeature](#page-23-2) that has no [FMFeatureDecomposition](#page-27-4) is a *leaf* in the feature tree.

<span id="page-27-2"></span>**[TPS\_FMDT\_00014] Definition of** *Parent Feature***,** *Child Feature* d Let f be a [FM-](#page-23-2)[Feature](#page-23-2) which aggregates a [FMFeatureDecomposition](#page-27-4) that references a [FMFea-](#page-23-2)

Each feature has at most one *parent* feature, but can have any number of child features, including zero. This is established by the fact that a feature model is organized

**[constr\_5005] [FMFeature](#page-23-2) shall not be referenced from more than one [FMFea](#page-27-4)[tureDecomposition](#page-27-4)** d Let f be a [FMFeature](#page-23-2) that is referenced from a [FMFea](#page-27-4)[tureDecomposition](#page-27-4) in the role [feature](#page-27-5). Then no other [FMFeatureDecomposi-](#page-27-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-27-1"></span>**4.4.1 Constraints and Terminology for [FMFeatureDecomposition](#page-27-4)**

in the role [feature](#page-27-5). Then f is the *parent feature* of f

<span id="page-27-3"></span>as a tree, as determined by constraint [\[constr\\_5021\]](#page-28-1) below.

[tion](#page-27-4) shall reference f in the role [feature](#page-27-5). c*()*

<span id="page-27-8"></span>max [PositiveInteger](#page-72-0) 0..1 attr For a dependency of category

<span id="page-27-7"></span>min [PositiveInteger](#page-72-0) 0..1 attr For a dependency of category

FMFeatureDecomposition). The kind of dependency is defined by the attribute

their parent feature (i.e., the FMFeature that aggregates the

Constraint [\[constr\\_5005\]](#page-27-3) makes sure that every [FMFeature](#page-23-2) has at most one parent feature (the number of child features is not limited for obvious reasons). This paves the way for the following definition of the underlying graph of a [FMFeatureModel](#page-20-2), which

<span id="page-28-0"></span>**[TPS\_FMDT\_00034] Definition of** *Underlying Graph* **of a [FMFeatureModel](#page-20-2)** d Let F be a [FMFeatureModel](#page-20-2) and {f1, f2, . . . , fn} be the set of [FMFeature](#page-23-2)s that are ref-

V = {f1, f2, . . . , fn}

<span id="page-28-1"></span>**[constr\_5021] The underlying graph of a feature model shall be a tree.** d Let F be a [FMFeatureModel](#page-20-2) and G be the underlying graph of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-28-0). Then G shall be a tree. Hence, we also refer to G as the

<span id="page-28-2"></span>**[constr\_5022] The root feature of a [FMFeatureModel](#page-20-2) refers to the root of the underlying tree.** d Let F be a [FMFeatureModel](#page-20-2) and G be the underlying tree of F as defined in [\[TPS\\_FMDT\\_00034\]](#page-28-0). Furthermore, let r be the [FMFeature](#page-23-2) referred to

The attribute [category](#page-27-6) of a [FMFeatureDecomposition](#page-27-4) defines the semantics for the [FMFeature](#page-23-2)s referenced in the role [feature](#page-27-5). We define four categories for [FM-](#page-27-4)[FeatureDecomposition](#page-27-4), namely MANDATORYFEATURE, OPTIONALFEATURE, AL-

• **[TPS\_FMDT\_00015] MANDATORYFEATURE** d All [FMFeature](#page-23-2)s referenced in the role [feature](#page-27-5) from a [FMFeatureDecomposition](#page-27-4) that has the [category](#page-27-6) MANDATORYFEATURE *shall* be present in a feature selection if and only if its par-

<span id="page-28-5"></span>• **[TPS\_FMDT\_00016] OPTIONALFEATURE** d [FMFeature](#page-23-2)s referenced in the role [feature](#page-27-5) from a [FMFeatureDecomposition](#page-27-4) that has the [category](#page-27-6) OPTION-ALFEATURE *may* be present in a feature selection if and only if its parent [FMFea-](#page-23-2)

<span id="page-28-6"></span>• **[TPS\_FMDT\_00017] ALTERNATIVEFEATURE** d Exactly one of the [FMFeature](#page-23-2)s referenced in the role [feature](#page-27-5) from a [FMFeatureDecomposition](#page-27-4) that has the [category](#page-27-6) ALTERNATIVEFEATURE *shall* be present in a feature selection

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

ent [FMFeature](#page-23-2) is included in the feature selection. c*[\(RS\\_FMDT\\_00006\)](#page-13-8)*

[ture](#page-23-2) is included in the feature selection. c*[\(RS\\_FMDT\\_00006\)](#page-13-8)*

is the parent feature of fj}

is in fact an underlying tree.

c*[\(RS\\_FMDT\\_00005\)](#page-13-5)*

*underlying tree* of F. c*()*

and

29 of 84

erenced from F in the role [feature](#page-21-6).

Then the *underlying graph* of F is a graph G = (V, E) where

, f<sup>j</sup> ) | f<sup>i</sup>

Then the node in G which corresponds to r is the root of the tree G. c*()*

E = {(f<sup>i</sup>

by the [root](#page-21-7) feature of the [FMFeatureModel](#page-20-2).

<span id="page-28-3"></span>**4.4.2 Categories of Feature Decompositions**

<span id="page-28-4"></span>TERNATIVEFEATURE and MULTIPLEFEATURE:

if and only if its parent [FMFeature](#page-23-2) is included in the feature selection. c

<span id="page-29-0"></span>• **[TPS\_FMDT\_00018] MULTIPLEFEATURE** d One or more of the [FMFeature](#page-23-2)s referenced in the role [feature](#page-27-5) from a [FMFeatureDecomposition](#page-27-4) that has the [category](#page-27-6) MULTIPLEFEATURE *shall* be present in a feature selection if and only if its parent [FMFeature](#page-23-2) is included in the feature selection. This is further constrained by the attributes [min](#page-27-7) and [max](#page-27-8) (see [\[TPS\\_FMDT\\_00012\]](#page-29-3) and [\[con-](#page-30-0)

<span id="page-29-1"></span>**[TPS\_FMDT\_00046] Semantics of [FMFeatureDecomposition](#page-27-4)** d Let S be a set of [FMFeature](#page-23-2)s and let f, f1, f2, . . . , f<sup>n</sup> be [FMFeature](#page-23-2)s where f is the parent feature for f1, f2, . . . , fn. Furthermore, let d be the [FMFeatureDecomposition](#page-27-4) that is aggregated by f in the role [decomposition](#page-23-5) where {f1, f2, . . . , fn} are all referenced from d

Based on the [category](#page-27-6) of the [FMFeatureDecomposition](#page-27-4) d, the following condi-

Note that [\[TPS\\_FMDT\\_00046\]](#page-29-1) does not *require* that the conditions are fulfilled. Only if S is a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-48-1)), then all conditions have to be fulfilled. This is necessary because a feature selection may be incomplete, for example if features are selected in a step-by-step process where only the "final" feature

If the optional attributes [min](#page-27-7) and [max](#page-27-8) are present, they restrict how many *multiple*

**[TPS\_FMDT\_00012] Default values for attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDe](#page-27-4)[composition](#page-27-4)** d If [min](#page-27-7) and [max](#page-27-8) are missing, then the values 1 (for [min](#page-27-7)) and ∞ (for

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[max](#page-27-8)) are assumed in [\[TPS\\_FMDT\\_00046\]](#page-29-1). c*[\(RS\\_FMDT\\_00007\)](#page-13-9)*

*[\(RS\\_FMDT\\_00006\)](#page-13-8)*

in the role [feature](#page-27-5).

**MANDATORYFEATURE**

**OPTIONALFEATURE**

**MULTIPLEFEATURE**

c*[\(RS\\_FMDT\\_00006\)](#page-13-8)*

selection fulfills all constraints.

<span id="page-29-2"></span>**4.4.3 Attributes [min](#page-27-7) and [max](#page-27-8)**

<span id="page-29-3"></span>features may be selected.

30 of 84

**ALTERNATIVEFEATURE**

tions are defined:

[str\\_5013\]](#page-30-0)). c*[\(RS\\_FMDT\\_00006\)](#page-13-8)*

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = n

f ∈ S ⇔| {f1, f2, . . . , fn} ∩ S | = 1

f ∈ S ⇔ 0 ≤| {f1, f2, . . . , fn} ∩ S | ≤ n

f ∈ S ⇔ min ≤ | {f1, f2, . . . , fn} ∩ S | ≤ max

These definitions are formalized in [\[TPS\\_FMDT\\_00046\]](#page-29-1).

In other words, if [min](#page-27-7) and [max](#page-27-8) are not specified, then a valid feature selection shall contain at least one of the features, but there is no upper bound. Technically, ∞ in [\[TPS\\_FMDT\\_00012\]](#page-29-3) translates to the maximum number that can be represented by

**[constr\_5013] Attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDecomposition](#page-27-4) reserved for [category](#page-27-6) MULTIPLEFEATURE** d The optional attributes [min](#page-27-7) and [max](#page-27-8) of [FMFea](#page-27-4)[tureDecomposition](#page-27-4) are only allowed to be present if the [category](#page-27-6) of the [FMFea-](#page-27-4)

There is a special case where [FMFeatureDecomposition](#page-27-4) may reference a feature in another [FMFeatureModel](#page-20-2). This is useful for hierarchical decomposition of [FM-](#page-20-2)[FeatureModel](#page-20-2)s. However, this is only allowed if the referenced feature is the [root](#page-21-7)

**[constr\_5010] [FMFeatureDecomposition](#page-27-4) may refer to a root feature of another feature model, but only once.** d Let f<sup>A</sup> be a [FMFeature](#page-23-2) that is referenced by [FM-](#page-20-2)[FeatureModel](#page-20-2) A in the role [feature](#page-21-6), but is also referenced from a [FMFeatureDe](#page-27-4)[composition](#page-27-4) that is aggregated by a [FMFeature](#page-23-2) f<sup>B</sup> in the role [decomposition](#page-23-5).

Furthermore, let B be the [FMFeatureModel](#page-20-2) that references f<sup>B</sup> in the role [feature](#page-21-6)

2. There is no other [FMFeatureDecomposition](#page-27-4) (neither in B nor in any other

The second condition in [\[constr\\_5010\]](#page-30-2) is necessary to make sure that the overall structure of the combined feature models is still a tree (see also [\[TPS\\_FMDT\\_00034\]](#page-28-0) and

We could also have defined feature models such that [FMFeatureModel](#page-20-2) aggregates a single [FMFeature](#page-23-2) (the [root](#page-21-7) feature), and [FMFeatureModel](#page-20-2) then recursively aggregates other [FMFeature](#page-23-2)s. With this approach, several of the constraints defined earlier in this section would have been unnecessary because this aggregation naturally forms

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

with A 6= B. That is, f<sup>A</sup> and f<sup>B</sup> belong to different feature models.

[FMFeatureModel](#page-20-2)) that references f<sup>B</sup> in the role [feature](#page-27-5).

<span id="page-30-3"></span>**4.4.5 Why use referencing for [FMFeature](#page-23-2) instead of aggregation?**

Then *both* the following conditions shall hold:

1. f<sup>A</sup> is referenced from A in the role [root](#page-21-7).

<span id="page-30-0"></span>[PositiveInteger](#page-72-0).

<span id="page-30-2"></span>feature.

c*()*

a tree.

31 of 84

[\[constr\\_5021\]](#page-28-1)).

[tureDecomposition](#page-27-4) is MULTIPLEFEATURE. c*()*

<span id="page-30-1"></span>**4.4.4 Hierarchical decomposition of Feature Models**

However, this approach would not work for the decomposition of feature models as described in Section [4.4.4.](#page-30-1) In this case, a [FMFeatureDecomposition](#page-27-4) refers to the [root](#page-21-7) of a different [FMFeatureModel](#page-20-2). This cannot easily be done by aggregation.

The hierarchy established by [FMFeatureDecomposition](#page-27-4) (see Section [4.4\)](#page-26-3) covers many use cases for constraining the inclusion of a feature into a feature selection.

There are however circumstances where more elaborate constraints are necessary. [FMFeatureDecomposition](#page-27-4) defines constraints for features which share the same *parent* features. For example, it may express that several features are *alternatives* within the context of their parent (typically, a "Car" either contains a "Diesel" or a "Gasoline" engine, but not both), but it cannot express that a [FMFeature](#page-23-2) depends on another

A [FMFeature](#page-23-2) may aggregate a number of [FMFeatureRestriction](#page-31-2) elements that further limit its inclusion in a feature selection. A [FMFeatureRestriction](#page-31-2) aggregates a boolean[1](#page-31-3) expression in the role [restriction](#page-31-4) which constrains whether a

More precisely, a feature may only become part of a feature selection if *at least one* of its restrictions evaluate to *true*. That is, all the restrictions are merged into a single boolean expression; the individual restrictions are combined by a ∨ operator. For

FMFeatureSelectionSet if at least one of its restrictions evaluate to true.

**Table 4.5: FMFeatureRestriction**

<span id="page-31-1"></span>**[TPS\_FMDT\_00045] Semantics of [FMFeatureRestriction](#page-31-2)** d Let S be a feature selection for a [FMFeatureModel](#page-20-2), and f be a [FMFeature](#page-23-2) with a set of [FMFeatur](#page-31-2)[eRestriction](#page-31-2)s {R1, R2, . . . , Rn}. Let {C1, C2, . . . , Cn} be the [FMFormulaByFea-](#page-60-2)

f ∈ S ⇒ C<sup>1</sup> = true ∨ C<sup>2</sup> = true ∨ . . . ∨ C<sup>n</sup> = true

— AUTOSAR CONFIDENTIAL —

<span id="page-31-2"></span>1 aggr A formula that contains the actual restriction.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

in the role [restriction](#page-31-4).

[FMFeature](#page-23-2) accross the tree, or contradicts a combination of two other features.

particular feature is allowed to become part of a [FMFeatureSelection](#page-40-1).

*Note* Defines restrictions for FMFeatures. A FMFeature can only be part of a

simlicity, there are no priorities among the restrictions.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note*

Then the feature defines the following condition:

<span id="page-31-3"></span>I.e., its value is interpreted as a boolean value.

[FeaturesAndAttr](#page-61-4)

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

[turesAndAttributes](#page-60-2) elements that are aggregated by R<sup>i</sup>

*Class* **FMFeatureRestriction**

<span id="page-31-4"></span>restriction [FMConditionBy](#page-61-4)

1

32 of 84

[ibutes](#page-61-4)

<span id="page-31-0"></span>**4.5 Class [FMFeatureRestriction](#page-31-2)**

Note that [\[TPS\\_FMDT\\_00045\]](#page-31-1) only *defines* a condition, but does not require that the condition is fulfilled by the feature selection. Only a *valid feature selection*

The condition stated in [\[TPS\\_FMDT\\_00045\]](#page-31-1) works only in one direction. Even if all conditions are *true*, a specific feature may still be left out of a valid feature selection. On the contrary, if the feature is contained in a valid feature selection, at least one restriction has to be true. This is different from a [FMFeatureRelation](#page-33-2), which may

We do not impose further constraints on the restrictions that can be used with [FMFea](#page-31-2)[tureRestriction](#page-31-2). This means that it is in the responsibility of the creator[2](#page-32-4) of the restriction to make sure that no circular dependencies or conflicts are introduced. For example, it is perfectly legal for a feature f to have the restriction 6= f, although this

Because [FMFeatureRestriction](#page-31-2) is based on [Identifiable](#page-70-0), it may contain the

**[TPS\_FMDT\_00062] Identifying [FMFeatureRestriction](#page-31-2)s** d The attribute [short-](#page-74-1)[Name](#page-74-1) can be used to distinguish relations in case a [FMFeature](#page-23-2) aggregates several

<span id="page-32-2"></span>**[TPS\_FMDT\_00063] Documenting [FMFeatureRestriction](#page-31-2)s** d The attributes [in](#page-71-2)[troduction](#page-71-2) and [desc](#page-70-1) may be used to provide a human readable description for a

f<sup>1</sup> && f<sup>2</sup> && f<sup>3</sup>

This restriction defines that f may only be part of a feature selection if f1, f<sup>2</sup> and f<sup>3</sup> are also included in that feature selection. This cannot be expressed with a feature tree because f would have to be a mandatory child of all three features, which is clearly a

On the opposite side, it would be possible to define mandatory, optional, alternative and multiple features solely with restrictions. For example, the fact that features f and

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-32-4"></span><sup>2</sup>The creator of the restriction can be one or more people, or even a tool.

(see [\[TPS\\_FMDT\\_00030\]](#page-48-1)) requires that the condition is fulfilled.

may not very useful because the feature can never be selected.

<span id="page-32-1"></span>optional attributes [shortName](#page-74-1), [introduction](#page-71-2), and [desc](#page-70-1).

[FMFeatureRestriction](#page-31-2)s. c*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

[FMFeatureRestriction](#page-31-2). c*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

Consider a feature f that has the following restriction:

<span id="page-32-3"></span>**4.5.2 Example**

33 of 84

violation of the tree structure.

<span id="page-32-0"></span>**4.5.1 Identifying and documenting [FMFeatureRestriction](#page-31-2)s**

force a feature to be part of a valid feature selection (see Section [4.6\)](#page-33-0).

c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

<sup>0</sup> are mutually exclusive (that is, alternate features) could be expressed by assigning

By extending this approach, it would be possible to replace the different categories defined for [FMFeatureDecomposition](#page-27-4) in Section [4.4.](#page-26-3) We did not follow this direction because it would be easy to generate such restrictions from a decomposition, but it would be hard to translate them back into decompositions without proper annotation.

As we have seen in Section [4.5,](#page-31-0) a [FMFeatureRestriction](#page-31-2) is a boolean expression that restricts whether a feature may be included in a feature selection or not. In this section, we define [FMFeatureRelation](#page-33-2)s, which work differently in that they impose

For example, the relation F<sup>1</sup> requiresF<sup>2</sup> states that the inclusion of feature F<sup>1</sup> in a feature selection *requires* that feature F<sup>2</sup> is also selected. Similarly, the relation F<sup>1</sup> excludes F<sup>2</sup> states that if feature F<sup>1</sup> is part of a feature selection then it is *required* that feature F<sup>2</sup>

Relations are implemented by the class [FMFeatureRelation](#page-33-2). A [FMFeatureRela](#page-33-2)[tion](#page-33-2) refers to a number of [FMFeature](#page-23-2)s in the role [feature](#page-33-3); these are the target

*Note* Defines relations for FMFeatures, for example dependencies on other FMFeatures, or conflicts with other FMFeatures. A FMFeature can only be part of a

**Table 4.6: FMFeatureRelation**

<span id="page-33-1"></span>**[TPS\_FMDT\_00020] Structure of [FMFeatureRelation](#page-33-2)** d A [FMFeatureRelation](#page-33-2)

<sup>0</sup> which R refers to in the role [feature](#page-33-3).

If R refers to features {f1, f2, . . . , fn} in the role [feature](#page-33-3), then R establishes n such

— AUTOSAR CONFIDENTIAL —

FMFeatureRelation.

0 .

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

0 .

to f and the restriction ¬f to f

f

the restriction ¬f

is not present.

features of the relation.

*Class* **FMFeatureRelation**

2. The [FMFeature](#page-23-2) f

34 of 84

binary relations. c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note*

R establishes a binary relation between two features:

A [FMFeatureRelation](#page-33-2) is always directed from f to f

1. The [FMFeature](#page-23-2) f which aggregates R.

<span id="page-33-2"></span>FMFeatureSelectionSet if all its relations are fulfilled.

<span id="page-33-3"></span>feature [FMFeature](#page-23-2) 1..\* ref The FMFeature that is targeted by this

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

0

<span id="page-33-0"></span>**4.6 Class [FMFeatureRelation](#page-33-2)**

requirements instead of restrictions.

The particular type of a relation is specified by its [category](#page-70-2) attribute, which is covered in Section [4.6.1.](#page-34-1) We have defined a number of predefined relation types, which are

<span id="page-34-0"></span>**[constr\_5001] [FMFeatureRelation](#page-33-2) shall not establish self-references** d A [FM-](#page-33-2)[FeatureRelation](#page-33-2) that is aggregated by a [FMFeature](#page-23-2) f shall not reference f in the

[\[constr\\_5001\]](#page-34-0) helps to avoid conflicting relations such as "f conflicts f". Note that [\[con](#page-34-0)[str\\_5001\]](#page-34-0) cannot prevent *all* possible conflicts; for example a feature f might require

[lation](#page-33-2) is designed to be extensible (see [\[TPS\\_FMDT\\_00023\]](#page-34-3)), it is not feasible to

<span id="page-34-2"></span>Because a [FMFeatureRelation](#page-33-2) is an [Identifiable](#page-70-0), it has a [category](#page-70-2) attribute.

**[TPS\_FMDT\_00021] [category](#page-70-2) attribute of [FMFeatureRelation](#page-33-2)** d The attribute [category](#page-70-2) of a [FMFeatureRelation](#page-33-2) specifies the kind of relation that is imple-

<span id="page-34-3"></span>**[TPS\_FMDT\_00023] Extensibility of [category](#page-70-2) attribute of [FMFeatureRelation](#page-33-2)** d The attribute [category](#page-70-2) of [FMFeatureRelation](#page-33-2) can be extended by proprietary relation types that go beyond those that are defined in this section. c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

For example, a company may define proprietary relations that are only used in-house (or shared with selected customers). It is obviously no longer possible to safely exchange such a model with *everybody*, but it is a valid use case for a limited audience.

Because [FMFeatureRelation](#page-33-2) is based on [Identifiable](#page-70-0), it may contain the op-

**[TPS\_FMDT\_00052] Identifying [FMFeatureRelation](#page-33-2)s** d The attribute [shortName](#page-74-1) can be used to distinguish relations in case a [FMFeature](#page-23-2) aggregates several [FMFea-](#page-33-2)

<span id="page-34-6"></span>**[TPS\_FMDT\_00061] Documenting [FMFeatureRelation](#page-33-2)s** d The attributes [intro](#page-71-2)[duction](#page-71-2) and [desc](#page-70-1) may be used to provide a human readable description for a [FM-](#page-33-2)

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<sup>0</sup> which in turn conflicts with f. Since the [category](#page-70-2) of a [FMFeatureRe-](#page-33-2)

Obviously, a feature shall not establish a relation to itself.

formulate constraints that cover all possible conflicts.

Section [4.6.3](#page-35-0) presents an overview of all predefined relations.

<span id="page-34-4"></span>**4.6.2 Identifying and documenting [FMFeatureRelation](#page-33-2)s**

<span id="page-34-5"></span>tional attributes [shortName](#page-74-1), [introduction](#page-71-2), and [desc](#page-70-1).

[tureRelation](#page-33-2)s. c*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

[FeatureRelation](#page-33-2). c*[\(RS\\_FMDT\\_00004\)](#page-13-6)*

35 of 84

role [feature](#page-33-3). In other words: self-references are not allowed. c*()*

listed in Section [4.6.3.](#page-35-0)

<span id="page-34-1"></span>**4.6.1 Attribute [category](#page-70-2)**

mented here. c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

a feature f

<span id="page-35-1"></span>**[TPS\_FMDT\_00019] Predefined values for the [category](#page-70-2) of [FMFeatureRelation](#page-33-2)** d In the following list, f is the feature that aggregates a [FMFeatureRelation](#page-33-2) R in the role [relation](#page-23-6), and f1, f2, . . . , f<sup>n</sup> are the features that R refers to in the role [feature](#page-33-3).

**REQUIRES** f shall only be part of a feature selection if f1, f2, . . . , f<sup>n</sup> are also part of

**EXCLUDES** If f is part of a feature selection, then f1, f2, . . . , f<sup>n</sup> shall not be part of this

**RECOMMENDED\_FOR** If one or more of the referenced features are selected then it is

**DISCOURAGED\_FOR** Opposite of RECOMMENDED\_FOR: it is not recommended to include this feature if one or more of the referenced features are selected.

**IMPACTS** Selecting this feature has impact on all of the referenced features. "Impacted

**FUNCTIONAL\_DEPENDENT** There is a functional dependency between this feature and

**PROVIDES** If f1, f2, . . . , f<sup>n</sup> are part of a feature selection, then at least one of

The details for RECOMMENDED\_FOR, DISCOURAGED\_FOR, IMPACTS and FUNC-TIONAL\_DEPENDENT shall be given in attributes [introduction](#page-71-2) and [desc](#page-70-1) because they cannot be formalized. For tools, this means that these relations give hints to the user making the configuration. In contrast, a corresponding restriction can be derived

<span id="page-35-2"></span>**[TPS\_FMDT\_00044] Semantics of [FMFeatureRelation](#page-33-2)** d Let S be a feature selection and f be a [FMFeature](#page-23-2) with a [FMFeatureRelation](#page-33-2) R that references [FMFea](#page-23-2)[ture](#page-23-2)s f1, f2, . . . , f<sup>n</sup> in the role [feature](#page-33-3). Then R defines the following conditions:

<span id="page-35-3"></span><sup>3</sup>The individual R<sup>i</sup> may to refer to additional [FMFeature](#page-23-2)s, but here we are only interested in the

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<sup>m</sup> shall be part of this feature selection.

feature has impact on the selected referenced features.

by" means that if one or more of the referenced features are selected then this

0 1 , f<sup>0</sup> 2

features that all R<sup>i</sup> refer to in the role [feature](#page-33-3).

, . . . , f<sup>0</sup>

<sup>m</sup> is a set of features

in the role [relation](#page-23-6), and

<span id="page-35-0"></span>**4.6.3 Predefined Relations**

this feature selection.

the referenced features.

f1, f2, . . . , f<sup>n</sup> are the common[3](#page-35-3)

, . . . , f<sup>0</sup>

c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

common subset.

36 of 84

**[category](#page-70-2) of** R **is REQUIRES**

**[category](#page-70-2) of** R **is EXCLUDES**

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> ∈ S

∀i ∈ {1, . . . , n} : f ∈ S ⇒ f<sup>i</sup> 6∈ S

f 0 1 , f<sup>0</sup> 2

recommended to also include this one.

For the following relation, assume that [FMFeature](#page-23-2)s f

automatically for relations REQUIRES and EXCLUDES.

each of which aggregates a [FMFeatureRelation](#page-33-2) R<sup>i</sup>

feature selection.

that references a set of features [FMFeature](#page-23-2)s

<sup>m</sup> be [FMFeature](#page-23-2)s, each of which ag-

in the feature tree. That is, *alternative*

Next, S be a feature selection and f

gregates a [FMFeatureRelation](#page-33-2) R<sup>i</sup>

**is PROVIDES** ∀i ∈ {1, . . . , n} : f<sup>i</sup> ∈ S ⇒ ∃1 ≤ j ≤ m : f

<span id="page-36-0"></span>**4.7 Hierarchy, Restrictions and Relations**

[category](#page-27-6) that have the same parent[4](#page-36-1)

defines the following condition:

**[category](#page-70-2) of** R<sup>i</sup>

c*[\(RS\\_FMDT\\_00008\)](#page-13-10)*

to be obeyed.

(Section [4.6\)](#page-33-0):

parent.

the role [feature](#page-27-5).

37 of 84

scope is more limited.

Fi

0 1 , f<sup>0</sup> 2

{f1, f2, . . . , fn} = F<sup>1</sup> ∩ F<sup>2</sup> ∩ . . . ∩ F<sup>m</sup> be the common features of all relations R<sup>i</sup>

, . . . , f<sup>0</sup>

in the role [feature](#page-33-3). Assume that all R<sup>i</sup> have the same [category](#page-70-2), and let

0 <sup>j</sup> ∈ S

All other relations do not define formal relations. Instead, the attributes [introduc](#page-71-2)[tion](#page-71-2) and [desc](#page-70-1) (which exist because [FMFeatureRelation](#page-33-2) is based on [Identifi](#page-70-0)[able](#page-70-0)) may provide a human-readable description of the meaning of the restriction.

Note that a [FMFeatureRelation](#page-33-2) just *defines* a condition and does not demand that this condition is actually fulfilled. This is because a feature selection might be incomplete. Only in a *valid feature selection* (see [\[TPS\\_FMDT\\_00030\]](#page-48-1)) the conditions have

In this chapter, we have defined three different ways to introduce relationships between features: the hierarchy (Section [4.4\)](#page-26-3), restrictions (Section [4.5\)](#page-31-0) and relations

1. The *hierarchy* ([FMFeatureDecomposition](#page-27-4)) only affects features of the same

2. Features with *restrictions* ([FMFeatureRestriction](#page-31-2)) depend on other features in the same feature model or even in another feature model. Unlike before, the

This is a more powerful approach than hierarchical dependencies, but restrictions need to be handled with more care than those defined by hierarchy. For example, it is easy to introduce circular dependencies or contradictions with restrictions.

3. *Relations* among features ([FMFeatureRelation](#page-33-2)) may also introduce dependencies between features regardless of their position in the feature tree, but their

<span id="page-36-1"></span><sup>4</sup>More precisely, [FMFeature](#page-23-2) which are referenced from the same [FMFeatureDecomposition](#page-27-4) in

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

relative position within the hierarchy does not play a role here.

features only depend on their parent and on siblings that are also alternative features, *multiple* features only depend on their parent and on siblings that are also multiple features, and *optional* and *mandatory* features only depend on their

AUTOSAR CP Release 4.3.1

. Then R

However, unlike in a restriction, where a feature depends on other features, a relation may influence other features. If feature A *requires* feature B, then a

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

feature selection which includes A also has to include B.

38 of 84

A feature model does not describe a single product, but a set of products with common characteristics – a *product line*. An individual product is described by a specific combination of features. To be valid, such a combination of features needs to adhere to the various constrains defined in the feature model: hierarchical structure (Section [4.4\)](#page-26-3),

**[TPS\_FMDT\_00060] Purpose of [FMFeatureSelectionSet](#page-43-4)** d In AUTOSAR, a set of features that describes a product is implemented by the class [FMFeatureSelec-](#page-43-4)

<span id="page-38-0"></span>**5 Feature Selection**

[tionSet](#page-43-4). c*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

FMFeature + maximumIntendedBindingTime :BindingTimeEnum [0..1] + minimumIntendedBindingTime :BindingTimeEnum [0..1]

FMAttributeDef

+ defaultValue :Numerical [0..1]

+ max :Limit + min :Limit

39 of 84

<span id="page-38-1"></span>restrictions (Section [4.5\)](#page-31-0), and relations (Section [4.6\)](#page-33-0).

ARElement FMFeatureModel

«atpSplitable» +feature 0..\*

ARElement

0..\*

Identifiable

+definition 1

+attributeDef 0..\* +attributeValue 0..\*

+feature 1

AUTOSAR CP Release 4.3.1

ARElement

Identifiable

«enumeration» FMFeatureSelectionState

 selected deselected undecided

FMFeatureSelectionSet

+include 0..\* +featureModel

+selection 0..\*

FMFeatureSelection + maximumSelectedBindingTime :BindingTimeEnum [0..1] + minimumSelectedBindingTime :BindingTimeEnum [0..1]

FMAttributeValue

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

+ state :FMFeatureSelectionState

+ value :Numerical

**Figure 5.1: Class [FMFeatureSelectionSet](#page-43-4)**

— AUTOSAR CONFIDENTIAL —

<span id="page-39-0"></span>**5.1 Example**

a variant[1](#page-39-3)

feature model.

<span id="page-39-3"></span>1

40 of 84

<span id="page-39-2"></span>Table [5.1](#page-39-2) shows an example for a feature selection.

engine, while the *Family Edition* uses a diesel engine.

<span id="page-39-1"></span>**5.2 Class [FMFeatureSelection](#page-40-1)**

the selection is supposed to happen.

specific variants of *Sports Edition* or *Family Edition*.

, as indicated by the plus sign in example [5.1.](#page-39-2)

**Feature Sports Edition Family Edition** Engine + + Gasoline Engine + − Diesel Engine − + Engine Controller + + Gasoline Engine Controller + − Diesel Engine Controller − + Doors + + Two Doors + + Four Doors − + Convertible + − Sunroof − + Electric window lift + + Halogen lights + +

**Table 5.1: Sample Feature Selection**

We are re-using the example feature model [1.1](#page-10-2) from Section [1.3](#page-10-0) here. In our example, two feature selections are defined: *Sports Edition* and *Family Edition*, which correspond to two different car models. Some features, for example the halogen lights, are available in both models, while others are different: then *Sports Edition* uses a gasoline

So, in its basic form, a feature selection is simply a list of features that are included in

In our specification, we also allow variants to inherit from other variants. For example, all feature selections that are specific for a particular country (the famous "wheel on left/right side" distinction) may be contained in a separate feature model. A car model that is destined for a particular country can then simply include the country specific

A [FMFeatureSelection](#page-40-1) represents a single [FMFeature](#page-23-2). The [FMFeatureSelec](#page-40-1)[tion](#page-40-1) has three attributes, [state](#page-40-2), [minimumSelectedBindingTime](#page-40-3) and [maximum-](#page-40-4)[SelectedBindingTime](#page-40-4). The attribute [state](#page-40-2) defines whether the feature is actually selected or not, or whether this is not yet decided. The attributes [minimumSelect](#page-40-3)[edBindingTime](#page-40-3) and [maximumSelectedBindingTime](#page-40-4) define at which binding time

In our example, there are only variants for models of complete cars. This is of course an oversimplification; in the real world, variants are much more fine granular. For example, there could be country

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

— AUTOSAR CONFIDENTIAL —

Note that a FMFeatureSelection cannot include two FMAttributeValues that refer to the same

<span id="page-40-1"></span>\* aggr This defines a value for the attribute that is referred to in the role definition.

FMAttributeDef in the role definition.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

**Table 5.2: FMFeatureSelection**

The reference [feature](#page-40-5) points to the feature that is described by this [FMFeatureSe-](#page-40-1)

— AUTOSAR CONFIDENTIAL —

1 attr Defines how the FMFeature that is described by

FMFeature, and refines its

0..1 attr Defines a lower bound for the binding time of the

FMFeature, and refines its

0..1 attr Defines an upper bound for the binding time of the

variation points that are associated with the

variation points that are associated with the

this FMFeatureSelection contributes to the FMFeatureSelectionSet. A FMFeature may have the state selected, deselected or undecided.

minimumIntendedBindingTime. This attribute is meant as a hint for the development process.

maximumIntendedBindingTime. This attribute is meant as a hint for the development process.

FMFeatureSelection.

*Class* **FMFeatureSelection**

[e](#page-42-4)

<span id="page-40-6"></span>attributeVa

<span id="page-40-4"></span>maximumS electedBin dingTime

<span id="page-40-3"></span>minimumS electedBin dingTime

[lection](#page-40-1).

41 of 84

lue

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

FMFeatureSelectionSet.

*Attribute Type Mul. Kind Note*

[FMAttributeValu](#page-42-4)

BindingTimeEn

BindingTimeEn

um

um

<span id="page-40-2"></span>state [FMFeatureSele](#page-41-2)

<span id="page-40-0"></span>**5.2.1 Reference [feature](#page-40-5)**

[ctionState](#page-41-2)

*Note* A FMFeatureSelection represents the state of a particular FMFeature within a

<span id="page-40-5"></span>feature [FMFeature](#page-23-2) 1 ref The FMFeature whose state is defined by this

[FMFeatureSelection](#page-40-1) has an attribute [state](#page-40-2) that defines how the feature referred

<span id="page-41-3"></span>undecided It is not yet decided whether the feature shall be included into or excluded from the

**Table 5.3: FMFeatureSelectionState**

The value [undecided](#page-41-3) needs further explanation. In a [FMFeatureSelectionSet](#page-43-4) F that is not included by another [FMFeatureSelectionSet](#page-43-4), the value [undecided](#page-41-3) is not useful – in this case, a [FMFeature](#page-23-2) should either have the [state](#page-40-2) [selected](#page-41-4) or

F. This cannot be done if f already has a [state](#page-40-2) in F that is it is either [selected](#page-41-4) or [deselected](#page-41-5). Hence, there is the need for a third value for [state](#page-40-2) that can be

In example [5.1,](#page-39-2) '+' corresponds to the state [selected](#page-41-4), and '−' corresponds to the state [deselected](#page-41-5). There are no [undecided](#page-41-3) features because the example has deliberately been kept simple and does not use feature selections that include other

Each [FMFeatureSelection](#page-40-1) aggregates a [FMAttributeValue](#page-42-4) in the role [at](#page-40-6)[tributeValue](#page-40-6). This defines the value for a particular attribute of a feature in the

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

0

[deselected](#page-41-5) (or the [FMFeatureSelection](#page-40-1) should be entirely missing).

useful to set the value of [state](#page-40-2) of a particular feature [FMFeature](#page-23-2) f in F

overridden: [undecided](#page-41-3). For a more detailed explanation, wee Section [5.4.](#page-46-0)

*Note* Defines how a particular FMFeature contributes to a FMFSelectionSet.

<span id="page-41-0"></span>**5.2.2 Attribute [state](#page-40-2)**

*Literal Description*

feature selections.

42 of 84

<span id="page-41-1"></span>**5.2.3 [FMAttributeValue](#page-42-4)**

context of this [FMFeatureSelection](#page-40-1).

to by [feature](#page-40-5) contributes to the selection.

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

<span id="page-41-5"></span>deselected The feature is excluded from the selection.

<span id="page-41-4"></span>selected The feature is included in the selection.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

However, if there is a [FMFeatureSelectionSet](#page-43-4) F

*Enumeration* **FMFeatureSelectionState**

selection.

<span id="page-41-2"></span>AUTOSAR CP Release 4.3.1

that includes F, then it may be

0

, and not in

*Class* **FMAttributeValue**

*Base* ARObject

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note*

be the values of the attributes [min](#page-26-7) and [max](#page-26-6) of D.

The following condition shall hold true:

c*()*

c*()*

43 of 84

condition shall hold:

<span id="page-42-3"></span>**5.2.3.1 Example**

[max](#page-26-6) has the value 1000.

*Note* This defines a value for the attribute that is referred to in the role definition.

<span id="page-42-6"></span><span id="page-42-5"></span>definition [FMAttributeDef](#page-26-4) 1 ref This refers to the definition of this attribute. value Numerical 1 attr This represents the value of this attribute.

The particular value is stored in the attribute [value](#page-42-6). c*[\(RS\\_FMDT\\_00009\)](#page-13-7)*

<span id="page-42-4"></span>**Table 5.4: FMAttributeValue**

<span id="page-42-0"></span>**[TPS\_FMDT\_00053] Semantics of [FMAttributeValue](#page-42-4)** d A [FMAttributeValue](#page-42-4) defines a value for the [FMAttributeDef](#page-26-4) that is referenced in the role [definition](#page-42-5).

<span id="page-42-1"></span>**[constr\_5027] Semantics of attributes [max](#page-26-6) and [min](#page-26-7) of [FMAttributeDef](#page-26-4) in class [FMAttributeValue](#page-42-4)** d Let v be the attribute [value](#page-42-6) of an [FMAttributeValue](#page-42-4) V that refers to [FMAttributeDef](#page-26-4) D in the role [definition](#page-42-5). Furthermore, let min and max

min ≤ v ≤ max

Obviously, we do not want two [FMAttributeValue](#page-42-4)s that refer to the same [FMAt-](#page-26-4)

**[constr\_5028] Only one [FMAttributeValue](#page-42-4) per [FMAttributeDef](#page-26-4)** d Let S be a [FMFeatureSelectionSet](#page-43-4) whose [FMFeatureSelection](#page-40-1)s aggregate [FMAt-](#page-42-4)

the [FMFeature](#page-23-2) to which v<sup>i</sup> refers to in the role [attributeDef](#page-23-7). Then the following

∀i ∈ {1, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

A feature may define an attribute named "pc" that specifies the power consumption for this feature, and whose values need to lie between 0 and 1000 milliwatt. In this case, the feature defines an [FMAttributeDef](#page-26-4) where attribute [min](#page-26-7) has the value 0, and

Furthermore, assume that [FMFeature](#page-23-2) f has child features f1, f2, f3, and f<sup>4</sup> that are all optional. All these features define an attribute named "pc". Then f could add

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-42-2"></span>[tributeDef](#page-26-4). Otherwise, it would not be clear which value to choose.

[tributeValue](#page-42-4)s {v1, v2, . . . , vn} in the role [attributeValue](#page-40-6). For each v<sup>i</sup>

AUTOSAR CP Release 4.3.1

, let f<sup>i</sup> be

a [FMFeatureRestriction](#page-31-2) to make sure that the power consumption of its child

f1.pc + f2.pc + f3.pc + f4.pc < f.pc

This can be useful if not every combination of f1, f2, f3, and f<sup>4</sup> adheres to the allocated

Furthermore, assume that the allowed power consumption of f depends on the car type. In this case, the [FMFeatureSelection](#page-40-1) that refers f in the role [feature](#page-40-5) may define a [FMAttributeValue](#page-42-4) that overrides the default value given in f's [FMAt-](#page-26-4)

<span id="page-43-1"></span>**[TPS\_FMDT\_00055] Semantics of [minimumSelectedBindingTime](#page-40-3) and [maxi](#page-40-4)[mumSelectedBindingTime](#page-40-4)** d These two attributes refine the attributes [minimu](#page-23-4)[mIntendedBindingTime](#page-23-4) and [minimumIntendedBindingTime](#page-23-4) that are defined at the [FMFeature](#page-23-2) to which the [FMFeatureSelection](#page-40-1) refers to in the role [feature](#page-40-5). c

<span id="page-43-2"></span>**[TPS\_FMDT\_00056] [minimumSelectedBindingTime](#page-40-3) and [maximumSelected-](#page-40-4)[BindingTime](#page-40-4) are only hints** d The attributes [minimumSelectedBindingTime](#page-40-3) and [maximumSelectedBindingTime](#page-40-4) are only meant as hints for the development process to guide the selection of correct variability implementation. c*[\(RS\\_FMDT\\_00002\)](#page-13-2)*

A [FMFeatureSelectionSet](#page-43-4) aggregates an arbitrary number of [FMFeatureSelec](#page-40-1)[tion](#page-40-1) elements in the role of [selection](#page-44-4). Each [FMFeatureSelection](#page-40-1) corresponds to a particular feature in a feature model, and states whether this feature is included

*Note* A FMFeatureSelectionSet is a set of FMFeatures that describes a specific product.

— AUTOSAR CONFIDENTIAL —

<span id="page-43-4"></span>\* ref All FMFeatures in this FMFeatureSelectionSet

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

shall be part of the referenced FMFeatureModel.

**Tags:** atp.recommendedPackage=FMFeatureModelSelectionSets *Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

features does not exceed the power consumption allocated for f:

power consumption for f.

<span id="page-43-0"></span>**5.2.4 Selected Binding Time**

into the selection or not.

<span id="page-43-5"></span>featureMo del

44 of 84

*Class* **FMFeatureSelectionSet**

*[\(RS\\_FMDT\\_00002,](#page-13-2) [RS\\_FMDT\\_00016\)](#page-14-4)*

<span id="page-43-3"></span>**5.3 Class [FMFeatureSelectionSet](#page-43-4)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

[FMFeatureMod](#page-20-2)

[el](#page-20-2)

[tributeDef](#page-26-4).

more FMFeatureSelectionSets. This establishes a hierarchy among FMFeatureSelectionSets. See constr\_5003 and constr\_5025 for details.

\* ref Each FMFeatureSelectionSet may include one or

\* aggr The set of FMFeatureSelections of this FMFeatureSelectionSet.

**Table 5.5: FMFeatureSelectionSet**

[FMFeatureSelectionSet](#page-43-4) aggregates its [FMFeatureSelection](#page-40-1)s, so it is not possible that a particular [FMFeatureSelection](#page-40-1) is contained twice in a [FMFeatureSe](#page-43-4)[lectionSet](#page-43-4). However, two or more [FMFeatureSelection](#page-40-1)s could refer to the same [FMFeature](#page-23-2) in the role [feature](#page-40-5), which could introduce ambiguities if the [state](#page-40-2) of the

**[constr\_5018] [FMFeatureSelectionSet](#page-43-4) shall not include the same feature twice** d Let {s1, s2, . . . , sn} be the set of [FMFeatureSelection](#page-40-1) elements that are aggregated by a [FMFeatureSelectionSet](#page-43-4) in the role [selection](#page-44-4). Furthermore,

∀i, j ∈ {1, 2, . . . , n} : i 6= j ⇒ f<sup>i</sup> 6= f<sup>j</sup>

Constraint [\[constr\\_5018\]](#page-44-1) makes sure that a [FMFeatureSelectionSet](#page-43-4) assigns a

<span id="page-44-2"></span>**[TPS\_FMDT\_00009] Definition of** *Feature Set* **of a [FMFeatureSelectionSet](#page-43-4)** d Let S be a [FMFeatureSelectionSet](#page-43-4) and {s1, s2, . . . , sn} be the set of [FMFeature-](#page-40-1)

Then the *feature set* of S is the set of [FMFeature](#page-23-2)s {f1, f2, . . . , fn} where s<sup>i</sup> refers to

[\[constr\\_5018\]](#page-44-1) makes sure that if a [FMFeatureSelectionSet](#page-43-4) aggregates n [FMFea](#page-40-1)[tureSelection](#page-40-1)s, then its *feature set* also has the size n. However, a [FMFeature-](#page-43-4)[SelectionSet](#page-43-4) does not need to enumerate *all* [FMFeature](#page-23-2)s of the associated [FM-](#page-20-2)[FeatureModel](#page-20-2). Nevertheless, all [FMFeature](#page-23-2)s need to come from the same [FMFea-](#page-20-2)

<span id="page-44-3"></span>**[constr\_5023] [FMFeatureSelectionSet](#page-43-4) may only refer to [FMFeature](#page-23-2)s from the associated [FMFeatureModel](#page-20-2)** d Let S be a [FMFeatureSelectionSet](#page-43-4), and {f1, f2, . . . , fn} be its *feature set* ([\[TPS\\_FMDT\\_00009\]](#page-44-2)). Furthermore, let {g1, g2, . . . , gm} be the combined *feature sets* of the [FMFeatureModel](#page-20-2)s to which S

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

unique [state](#page-40-2) to each [FMFeature](#page-23-2) in its associated [FMFeatureModel](#page-20-2).

[Selection](#page-40-1)s aggregated by S in the role [selection](#page-44-4).

in the role [feature](#page-40-5). c*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

[tureModel](#page-20-2), as outlined in [\[constr\\_5023\]](#page-44-3):

refers to in the role [featureModel](#page-43-5).

, let f<sup>i</sup> be the [FMFeature](#page-23-2) that is referred to in the role [feature](#page-40-5). Then the

<span id="page-44-1"></span>[FMFeatureSelection](#page-40-1)s is different. Hence, we do not allow this.

*Attribute Type Mul. Kind Note*

<span id="page-44-5"></span>include [FMFeatureSele](#page-43-4) [ctionSet](#page-43-4)

<span id="page-44-4"></span>selection [FMFeatureSele](#page-40-1) [ction](#page-40-1)

for each s<sup>i</sup>

c*()*

fi

45 of 84

<span id="page-44-0"></span>**5.3.1 Terminology and constraints**

following condition shall hold true:

<sup>0</sup> be the [FMFeatureSelectionSet](#page-43-4) to which S

in the role [include](#page-44-5) }

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

Then the following condition shall hold: {f1, f2, . . . , fn} ⊆ {g1, g2, . . . , gm}. c*()*

[FeatureSelectionSet](#page-43-4) (see also [5.4\)](#page-46-0).

<span id="page-45-0"></span>**5.3.2 Relation [include](#page-44-5)**

<span id="page-45-1"></span>the features selected by B.

refers to in the role [include](#page-44-5).

<span id="page-45-2"></span>[FeatureSelectionSet](#page-43-4)s:

c*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

where

46 of 84

[FeatureSelectionSet](#page-43-4) and let S

Then the following condition shall hold: S 6= S

E = {(S<sup>i</sup>

<span id="page-45-3"></span>disallow cycles in the [include](#page-44-5) relations:

cycles in the inclusion graph. c*()*

[FMFeatureSelectionSet](#page-43-4) or are included elsewhere.

Note that if a [FMFeature](#page-23-2) f is missing from a [FMFeatureSelectionSet](#page-43-4) S, its [state](#page-40-2) is not automatically equivalent to [deselected](#page-41-5). This would only be the case if S does not include another [FMFeatureSelectionSet](#page-43-4) and is not included in another [FM-](#page-43-4)

A [FMFeatureSelectionSet](#page-43-4) may refer to other [FMFeatureSelectionSet](#page-43-4)s in the role [include](#page-44-5). If [FMFeatureSelectionSet](#page-43-4) A includes [FMFeatureSelectionSet](#page-43-4) B, then the total features selected by A is the sum of the features selected by A and

**[constr\_5024] [FMFeatureSelectionSet](#page-43-4) shall not include itself** d Let S be a [FM-](#page-43-4)

Next, we define a graph structure that describes the [include](#page-44-5) relations among [FM-](#page-43-4)

**[TPS\_FMDT\_00032]** *Inclusion graph* **for [FMFeatureSelectionSet](#page-43-4)s** d Let {S1, S2, . . . , Sn} be the set of all [FMFeatureSelectionSet](#page-43-4)s in an AUTOSAR model. Then the *inclusion graph* for all [FMFeatureSelectionSet](#page-43-4)s is a graph G = (V, E)

V = {S1, S2, . . . , Sn}

Obviously, the inclusion graph for an AUTOSAR model is allowed to contain isolated nodes – [FMFeatureSelectionSet](#page-43-4)s that stand on their own and do not include other

[\[constr\\_5024\]](#page-45-1) can also be described in terms of the *inclusion graph*: the *inclusion graph* does not allow self loops. With the next constraint, we generalize this constraint and

**[constr\_5002] [FMFeatureSelectionSet](#page-43-4) shall not have cycles in the [include](#page-44-5) relation** d Let S be a [FMFeatureSelectionSet](#page-43-4) and let G be the *inclusion graph* for all [FMFeatureSelectionSet](#page-43-4)s as defined in [\[TPS\\_FMDT\\_00032\]](#page-45-2). There shall be no

— AUTOSAR CONFIDENTIAL —

, S<sup>j</sup> ) | S<sup>i</sup> refers to S<sup>j</sup>

0 . c*()*

Consider the following situation. [FMFeatureSelectionSet](#page-43-4)s S, S<sup>1</sup> and S<sup>2</sup> include [FMFeatureSelection](#page-40-1)s that refer to the same [FMFeature](#page-23-2) f. Let s, s<sup>1</sup> and s<sup>2</sup> be the value of the attribute [state](#page-40-2) of the [FMFeatureSelection](#page-40-1) that refers to f in S, S<sup>1</sup> and

2. If S includes S<sup>1</sup> and S2, which combination of values for s<sup>1</sup> and s<sup>2</sup> are allowed and

In case [1,](#page-46-2) s should never override s1. That is, if s<sup>1</sup> is already [selected](#page-41-4), then s cannot be [deselected](#page-41-5), but it may be [undecided](#page-41-3). Vice versa, if s<sup>1</sup> is already [deselected](#page-41-5), then s cannot be [selected](#page-41-4), but it may be [undecided](#page-41-3). Finally, if s<sup>1</sup> is [undecided](#page-41-3),

**[constr\_5003] [FMFeatureSelectionSet](#page-43-4) shall not overwrite the state of included features** d Let S be a [FMFeatureSelectionSet](#page-43-4) that aggregates a [FMFeature-](#page-40-1)[Selection](#page-40-1) that has the [state](#page-40-2) s and which refers to a [FMFeature](#page-23-2) f in the role [feature](#page-40-5). Furthermore, let S<sup>1</sup> be a [FMFeatureSelectionSet](#page-43-4) that aggregates a [FMFeatureSelection](#page-40-1) that has the [state](#page-40-2) s<sup>1</sup> and refers *to the same* [FMFeature](#page-23-2) f

1. If the value of the attribute [state](#page-40-2) of s<sup>1</sup> is [undecided](#page-41-3), then the value of the attribute [state](#page-40-2) of s may be one of [selected](#page-41-4), [deselected](#page-41-5), and [undecided](#page-41-3).

2. If the value of the attribute [state](#page-40-2) of s<sup>1</sup> is [selected](#page-41-4) or [deselected](#page-41-5), then the value of the attribute [state](#page-40-2) of s shall be the same as the attribute [state](#page-40-2) in s1,

s ([state](#page-40-2) in S) s<sup>1</sup> ([state](#page-40-2) in S1)

valid selected selected *invalid selected deselected* valid selected undecided *invalid deselected selected* valid deselected deselected valid deselected undecided valid undecided selected valid undecided deselected valid undecided undecided

**Table 5.6: Summary: [FMFeatureSelectionSet](#page-43-4)** S **includes** S1**.**

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

in the role [feature](#page-40-5). Finally assume that S refers to S<sup>1</sup> in the role [include](#page-44-5).

<span id="page-46-0"></span>**5.4 [state](#page-40-2) and [include](#page-44-5)**

<span id="page-46-2"></span>Two questions arise from that:

<span id="page-46-1"></span>then s may assume any value.

or [undecided](#page-41-3).

<span id="page-46-3"></span>c*()*

47 of 84

which values may s assume?

Then the following conditions shall hold:

3. Any other constellation is considered an error.

<span id="page-46-4"></span>1. If S includes S1, which values may s assume?

S2, respectively.

The behavior is summarized in Table [5.6.](#page-46-3) Some combinations are labeled as **invalid**; these are the cases where the [state](#page-40-2) of a feature that is already [selected](#page-41-4)

In case [2,](#page-46-4) the difference is that there is not just a s1, but also a s2. So, we need to make sure that s<sup>1</sup> and s<sup>2</sup> do not make contradictory statements about f. That is, it should not happen that s<sup>1</sup> is [selected](#page-41-4) and s<sup>2</sup> is deselected, or vice versa. Again, an [undecided](#page-41-3)

**[constr\_5025] [FMFeatureSelectionSet](#page-43-4) shall not overwrite the state of included features** d Let S be a [FMFeatureSelectionSet](#page-43-4) that aggregates a [FMFeatureSe](#page-40-1)[lection](#page-40-1) that has the [state](#page-40-2) s and which refers to a [FMFeature](#page-23-2) f in the role [fea](#page-40-5)[ture](#page-40-5). Furthermore, let S<sup>1</sup> (S2) be a [FMFeatureSelectionSet](#page-43-4) that aggregates a [FMFeatureSelection](#page-40-1) that has the [state](#page-40-2) s<sup>1</sup> (s2) and refers *to the same* [FMFea](#page-23-2)[ture](#page-23-2) f in the role [feature](#page-40-5). Finally assume that S refers to S<sup>1</sup> *and* S<sup>2</sup> in the role

1. If the values of the attributes [state](#page-40-2) of s<sup>1</sup> and s<sup>2</sup> are both [undecided](#page-41-3), then the value of the attribute [state](#page-40-2) of s may be [selected](#page-41-4), [deselected](#page-41-5) or [unde-](#page-41-3)

2. If the value of the attribute [state](#page-40-2) of s<sup>1</sup> is [undecided](#page-41-3) and the value of the attribute [state](#page-40-2) of s<sup>2</sup> is [selected](#page-41-4) or [deselected](#page-41-5), then the value of the attribute

3. If the value of the attribute [state](#page-40-2) of s<sup>2</sup> is [undecided](#page-41-3) and the value of the attribute [state](#page-40-2) of s<sup>1</sup> is [selected](#page-41-4) or [deselected](#page-41-5), then the value of the attribute

4. If the values of the attributes [state](#page-40-2) of s<sup>1</sup> and s<sup>2</sup> are both either [selected](#page-41-4) or [deselected](#page-41-5), then the value of the attribute [state](#page-40-2) of s shall be the same as in

s ([state](#page-40-2) in S) s<sup>1</sup> ([state](#page-40-2) in S1) s<sup>2</sup> ([state](#page-40-2) in S2)

valid selected selected selected *invalid* selected selected deselected valid selected selected undecided *invalid* selected deselected selected *invalid* selected deselected deselected *invalid* selected deselected undecided valid selected undecided selected *invalid* selected undecided deselected valid selected undecided undecided *invalid* deselected selected selected *invalid* deselected selected deselected

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[state](#page-40-2) of s shall be the same as the attribute [state](#page-40-2) in s2, or [undecided](#page-41-3).

[state](#page-40-2) of s shall be the same as the attribute [state](#page-40-2) in s1, or [undecided](#page-41-3).

or [deselected](#page-41-5) would be overwritten with a different value.

<span id="page-47-0"></span>in s<sup>1</sup> or s<sup>2</sup> is uncritical.

Then the following conditions shall hold:

attribute s1, or [undecided](#page-41-3).

<span id="page-47-1"></span>This behavior is summarized in Table [5.7.](#page-47-1)

5. Any other constellation is considered an error.

[include](#page-44-5).

c*()*

48 of 84

[cided](#page-41-3).

*invalid* deselected selected undecided *invalid* deselected deselected selected valid deselected deselected deselected valid deselected deselected undecided *invalid* deselected undecided selected valid deselected undecided deselected valid deselected undecided undecided valid undecided selected selected *invalid* undecided selected deselected valid undecided selected undecided *invalid* undecided deselected selected valid undecided deselected deselected valid undecided deselected undecided valid undecided undecided selected valid undecided undecided deselected valid undecided undecided undecided

**Table 5.7: Summary: [FMFeatureSelectionSet](#page-43-4)** S **includes** S<sup>1</sup> **and** S2**.**

<span id="page-48-1"></span>**[TPS\_FMDT\_00030] Definition of** *Valid Feature Selection* d Let S be a [FMFeature-](#page-43-4)[SelectionSet](#page-43-4) and F be the *feature set* of S. S is a *valid feature selection* if all the

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

• [\[TPS\\_FMDT\\_00046\]](#page-29-1) (Semantics of [FMFeatureDecomposition](#page-27-4))

• [\[TPS\\_FMDT\\_00045\]](#page-31-1) (Semantics of [FMFeatureRestriction](#page-31-2))

• [\[TPS\\_FMDT\\_00044\]](#page-35-2) (Semantics of [FMFeatureRelation](#page-33-2))

c*[\(RS\\_FMDT\\_00003,](#page-13-3) [RS\\_FMDT\\_00005,](#page-13-5) [RS\\_FMDT\\_00008\)](#page-13-10)*

<span id="page-48-0"></span>**5.5 Valid Feature Selection**

following constraints are obeyed:

49 of 84

In AUTOSAR variant handling, variation points are controlled by system constants. Each variation point contains a boolean expression[1](#page-49-2) which determines whether this variation point is "on" or "off". The AUTOSAR formula language allows references to [SwSystemconst](#page-75-0)s as operands (see [TPS\_GST\_00001]). This is the same type of expressions that are used to model restrictions for [FMFeature](#page-23-2)s, except that those are based on references to other [FMFeature](#page-23-2)s in place of references to [SwSystem-](#page-75-0)

So, in order to associate features with variation points, we need a data structure that assigns values to [SwSystemconst](#page-75-0)s based on which features are selected. This is

In example [1.1,](#page-10-2) we introduced an optional feature "Four Doors" which adds two more doors to the car model. Example [6.1](#page-49-3) shows a small clipping of the XML representation for a car model which contains two [SwComponentPrototype](#page-75-1)s named LeftDoor-

<span id="page-49-3"></span>**Listing 6.1: Sample variation points LeftDoorController and RightDoorController <SW-COMPONENT-PROTOTYPE>** <sup>1</sup> **<SHORT-NAME>**LeftDoorController**</SHORT-NAME>** <sup>2</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>** <sup>3</sup> DoorController <sup>4</sup> **</TYPE-TREF>** <sup>5</sup> **<VARIATION-POINT>** <sup>6</sup> **<SHORT-LABEL>**Left**</SHORT-LABEL>** <sup>7</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>8</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_LEFT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>9</sup> **</SW-SYSCOND>** <sup>10</sup> **</VARIATION-POINT>** <sup>11</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>12</sup> **<SW-COMPONENT-PROTOTYPE>** <sup>13</sup> **<SHORT-NAME>**RightDoorController**</SHORT-NAME>** <sup>14</sup> **<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>** <sup>15</sup> DoorController <sup>16</sup> **</TYPE-TREF>** <sup>17</sup> **<VARIATION-POINT>** <sup>18</sup> **<SHORT-LABEL>**Right**</SHORT-LABEL>** <sup>19</sup> **<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>** <sup>20</sup> **<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**HAS\_RIGHT\_DOOR\_CNTLR**</SYSC-REF>** == 1 <sup>21</sup> **</SW-SYSCOND>** <sup>22</sup> **</VARIATION-POINT>** <sup>23</sup> **</SW-COMPONENT-PROTOTYPE>** <sup>24</sup>

<span id="page-49-2"></span><sup>1</sup>We are simplifying here a bit; this is strictly true only for non-PostBuild variation points. PostBuild variation points do not use expressions, but compare the value of a system constant to a particular

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

Controller and RightDoorController that are subject to variation.

<span id="page-49-0"></span>**6 Feature Map**

implemented by the class [FMFeatureMap](#page-52-2).

[const](#page-75-0)s.

<span id="page-49-1"></span>**6.1 Example**

[PostBuildVariantCondition](#page-72-1).

50 of 84

The conditions for the variation points are in lines 9 and 21. In these conditions, we refer to system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR

Assume we have a [FMFeatureSelectionSet](#page-43-4) which contains a [FMFeatureSelec](#page-40-1)[tion](#page-40-1) that refers to the feature named "Four Doors" and has the [state](#page-40-2) [selected](#page-41-4) (see Section [5.2.2\)](#page-41-0). Then we need to make sure that the value 1 gets assigned to *both* the system constants HAS\_LEFT\_DOOR\_CNTLR and HAS\_RIGHT\_DOOR\_CNTLR. In a

To extend our example further, lets assume that there is a constraint that prevents the controllers in this example to be used in non-european countries. (This could also be added as a restriction to the feature model, but such technical constraints are sometimes handled as part of the mapping.) Instead, an alternate controller is used in these

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 1 then

if has\_feature('Four Doors') == 1 && has\_feature('EuropeanCountry') == 0 then

Now, we have *two* sets of assignments to system constants as well as complex condi-

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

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

51 of 84

FMFeatureMapElement

+mapping 0..\*

ARElement

+swSystemconstantValueSet 0..\* +postBuildVariantCriterionValueSet 0..\*

SwSystemconstantValueSet

**Figure 6.1: Class [FMFeatureMap](#page-52-2)**

• In the simplest case, a [FMFeatureMapElement](#page-52-3) chooses a value for a system

• In the general case, a [FMFeatureMapElement](#page-52-3) chooses values for a set of system constants and postbuild variant criteria if a certain combination of features is

We use the term "chooses" instead of "assigns" in the previous paragraph because an assignment would imply that a system constant behaves like a variable in a typical programming language that can be declared, perhaps initialized and later assigned a

This is not the case here. First, AUTOSAR does not have a concept akin to "assign a value later". System constants can only be declared and initialized, but not changed afterwords. Second, feature models are optional, so all systems constants need to be declared and initialized in the non-optional part of the AUTOSAR model, which does

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

A [FMFeatureMap](#page-52-2) aggregates a number of [FMFeatureMapElement](#page-52-3)s:

constant if a certain feature is selected or deselected.

FMFeatureMap

<span id="page-51-0"></span>**6.2 Overview**

Identifiable

Identifiable

+assertion 0..\*

+condition 0..\*

FMFeatureMapCondition

FMFeatureMapAssertion

+fmSyscond 1

selected.

value.

52 of 84

FMConditionByFeaturesAndAttributes

+fmCond 1

FMFormulaByFeaturesAndSwSystemconsts FMConditionByFeaturesAndSwSystemconsts

not (and cannot) know about feature models.

FMFormulaByFeaturesAndAttributes

AUTOSAR CP Release 4.3.1

Identifiable

ARElement

PostBuildVariantCriterionValueSet

ARElement

A [FMFeatureMap](#page-52-2) aggregates a number of [FMFeatureMapElement](#page-52-3)s in the role [map-](#page-52-4)

*Note* A FMFeatureMap associates FMFeatures with variation points in the AUTOSAR

*Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

<span id="page-52-3"></span>**Table 6.1: FMFeatureMap**

*Note* Defines value sets for system constants and postbuild variant criterions that shall be

chosen whenever a certain combination of features (and system constants) is

criterions.

**Table 6.2: FMFeatureMapElement**

— AUTOSAR CONFIDENTIAL —

<span id="page-52-2"></span>model. To do this, it defines value sets for system constants and postbuild variant criterions that shall be chosen whenever a certain combination of features (and

\* aggr Set of mappings defined by this FMFeatureMap.

\* aggr Defines a boolean expression based on features

\* aggr Defines a condition which needs to be fulfilled for this mapping to become active.

\* ref Selects a set of values for postbuild variant

\* ref Selects a set of values for system constants.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

true for this mapping to become active.

and system constants which needs to evaluate to

<span id="page-52-0"></span>**6.3 Class [FMFeatureMap](#page-52-2)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

system constants) is encountered.

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

<span id="page-52-1"></span>**6.4 Class [FMFeatureMapElement](#page-52-3)**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

Each [FMFeatureMapElement](#page-52-3) contains two kinds of assertions:

• A number of [FMFeatureMapCondition](#page-54-2)s in the role [condition](#page-52-5).

*Class* **FMFeatureMapElement**

encountered.

[Assertion](#page-55-1)

[Condition](#page-54-2)

[PostBuildVarian](#page-55-2) [tCriterionValueS](#page-55-2)

[SwSystemconst](#page-55-3) [antValueSet](#page-55-3)

<span id="page-52-6"></span>assertion [FMFeatureMap](#page-55-1)

<span id="page-52-5"></span>condition [FMFeatureMap](#page-54-2)

[et](#page-55-2)

<span id="page-52-8"></span>postBuildV ariantCriter ionValueS

<span id="page-52-7"></span>swSystem constantVa lueSet

et

53 of 84

**Tags:** atp.recommendedPackage=FMFeatureMaps

*Class* **FMFeatureMap**

<span id="page-52-4"></span>mapping [FMFeatureMap](#page-52-3) [Element](#page-52-3)

[ping](#page-52-4).

A [FMFeatureMapCondition](#page-54-2) aggregates a boolean expression of class [FM-](#page-60-2)[FormulaByFeaturesAndAttributes](#page-60-2) in the role [fmCond](#page-54-3) (see Section [7.2.1\)](#page-60-1). This is the same kind of expression that is used by [FMFeature](#page-23-2) to implement [FMFeatureRestriction](#page-31-2)s. In fact, it serves a very similar purpose: the [FM-](#page-52-3)[FeatureMapElement](#page-52-3) is only active if *at least one* of its [FMFeatureMapCon-](#page-54-2)

An [FMFeatureMapAssertion](#page-55-1) aggregates a boolean expression [FMCondi](#page-62-3)[tionByFeaturesAndSwSystemconsts](#page-62-3) in the role [fmSyscond](#page-55-4) (see Section [7.2.4\)](#page-62-1). The [FMFeatureMapElement](#page-52-3) is only active if *all* its [FMFeatureMa](#page-55-1)[pAssertion](#page-55-1)s (more precisely, the formulas aggregated in the role [fmSyscond](#page-55-4))

Both [FMFeatureMapCondition](#page-54-2) and [FMFeatureMapAssertion](#page-55-1) are [Identifi](#page-70-0)[able](#page-70-0)s, which means that each of them has a [shortName](#page-74-1) attribute that can be used to identify individual conditions and assertions, as well as [desc](#page-70-1) and [introduction](#page-71-2)

There are also two elements that choose values for system constants resp. values for

• A number of [SwSystemconstantValueSet](#page-55-3) that are referenced in the role

• A number of [PostBuildVariantCriterionValueSet](#page-55-2)s that are referenced in

The rationale for using choosing values for more than one system constant or postbuild variant criterion per feature is that features are a more high-level concept than variation points. For example, a feature that switches between two different software components (such as a "basic" and a "comfort" variant) actually triggers several variation points: not just the software components change, but also their ports and their connectors. Unless all variation points depend on the same system constant, this

The classes [SwSystemconstantValueSet](#page-55-3) and [PostBuildVariantCriterion-](#page-55-2)[ValueSet](#page-55-2) are originally part of the [PredefinedVariant](#page-73-0) structure from variant handling ([\[1\]](#page-8-0)). A [PredefinedVariant](#page-73-0) represents a particular variant as a given combination of settings of variant selectors represented by [SwSystemconstValue](#page-76-0) respec-

A [PredefinedVariant](#page-73-0) can be seen as a list of [SwSystemconstantValueSet](#page-55-3)s and [PostBuildVariantCriterionValueSet](#page-55-2)s. This is very similar to a mapping

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

• A number of [FMFeatureMapAssertion](#page-55-1)s in the role [assertion](#page-52-6).

[dition](#page-54-2)s evaluates to *true*.

evaluate to *true*.

for documentation purposes.

[swSystemconstantValueSet](#page-52-7).

the role [postBuildVariantCriterionValueSet](#page-52-8).

means that we need to choose values for several system constants.

tively [PostBuildVariantCriterionValue](#page-73-1) ([TPS\_GST\_00280]).

<span id="page-53-0"></span>**6.5 Relationship with [PredefinedVariant](#page-73-0)**

that has no [condition](#page-52-5)s and no [assertion](#page-52-6)s.

54 of 84

postbuild variant criteria:

Indeed, we could have used a reference to a [PredefinedVariant](#page-73-0) instead of references to [SwSystemconstantValueSet](#page-55-3)s and [PostBuildVariantCriterion-](#page-55-2)[ValueSet](#page-55-2)s. However, [PredefinedVariant](#page-73-0)s usually have a much coarser granularity than what is needed in a [FMFeatureMapElement](#page-52-3). So, instead of requiring to adapt the granularity of [PredefinedVariant](#page-73-0)s, we refer to individual [SwSystemcon](#page-55-3)[stantValueSet](#page-55-3)s and [PostBuildVariantCriterionValueSet](#page-55-2)s. Usually, these

A typical way to construct a [FMFeatureMapElement](#page-52-3) is to look at the corresponding [PredefinedVariant](#page-73-0) and then select those [SwSystemconstantValueSet](#page-55-3)s and [PostBuildVariantCriterionValueSet](#page-55-2)s that are relevant for the given mapping.

<span id="page-54-1"></span>**[TPS\_FMDT\_00037] Semantics of [FMFeatureMapElement](#page-52-3)** d Let M be a [FMFea-](#page-52-3)

1. At least one of the [FMFeatureMapCondition](#page-54-2) elements that are referenced

2. All [FMFeatureMapAssertion](#page-55-1)s that are referenced from M in the role [asser-](#page-52-6)

then a processor shall use the [SwSystemconstantValueSet](#page-55-3)s which are referenced from M in the role [swSystemconstantValueSet](#page-52-7) as well as the [PostBuild-](#page-55-2)[VariantCriterionValueSet](#page-55-2)s which are referenced from M in the role [post-](#page-52-8)[BuildVariantCriterionValueSet](#page-52-8) to choose values for the associated [SwSys](#page-75-0)[temconst](#page-75-0)s respectively [PostBuildVariantCriterion](#page-72-2)s. c*[\(RS\\_FMDT\\_00010\)](#page-14-5)*

*Note* Defines a condition which needs to be fulfilled for this mapping to become active. The

**Table 6.3: FMFeatureMapCondition**

— AUTOSAR CONFIDENTIAL —

condition is implemented as formula that is based on features and attributes and is

<span id="page-54-2"></span>1 aggr The formula that implements the condition.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

will be a subset of the same [PredefinedVariant](#page-73-0).

[tureMapElement](#page-52-3). If the following expressions evaluate to *true*

<span id="page-54-0"></span>**6.6 So, how does it work?**

[tion](#page-52-6)

from M in the role [condition](#page-52-5)

*Class* **FMFeatureMapCondition**

<span id="page-54-3"></span>fmCond [FMConditionBy](#page-61-4)

55 of 84

[ibutes](#page-61-4)

defined by fmCond.

[FeaturesAndAttr](#page-61-4)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

*Class* **FMFeatureMapAssertion**

<span id="page-55-4"></span>fmSyscond [FMConditionBy](#page-62-3)

<span id="page-55-5"></span>swSystem constantVa

<span id="page-55-6"></span>postBuildV ariantCriter ionValue

56 of 84

**[ture](#page-23-2)?**

lue

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Base* ARObject, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This meta-class represents the ability to denote one set of

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

*Class* **PostBuildVariantCriterionValueSet**

postBuildVariantCriterionValues.

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

[PostBuildVarian](#page-73-1) [tCriterionValue](#page-73-1)

and is defined by fmSyscond.

*Attribute Type Mul. Kind Note*

[FeaturesAndSw](#page-62-3) [Systemconsts](#page-62-3)

*Class* **SwSystemconstantValueSet**

[SwSystemconst](#page-76-0)

[Value](#page-76-0)

*Note* Defines a boolean expression which must evaluate to true for this mapping to become

<span id="page-55-3"></span>**Table 6.4: FMFeatureMapAssertion**

*Note* This meta-class represents the ability to specify a set of system constant values.

**Tags:** atp.recommendedPackage=SwSystemconstantValueSets *Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

**Table 6.5: SwSystemconstantValueSet**

**Tags:** atp.recommendedPackage=PostBuildVariantCriterionValueSets *Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

**Table 6.6: PostBuildVariantCriterionValueSet**

<span id="page-55-0"></span>**6.7 Which variation points are affected by a particular [FMFea-](#page-23-2)**

Because a [FMFeatureMap](#page-52-2) does not directly refer to [VariationPoint](#page-76-1) elements, it is not straightforward to see which variation points are affected by a particular feature.

— AUTOSAR CONFIDENTIAL —

active. The expression is a formula that is based on features and system constants,

<span id="page-55-1"></span>1 aggr The formula that implements the assertion.

<span id="page-55-2"></span>\* aggr This is one particular value of a system constant.

\* aggr This is is one particular postbuild variant

PostBuildVariantSet.

criterion/value pair being part of the

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

ARElement AtpDefinition

GeneralAnnotation

GeneralAnnotation

ARElement AtpDefinition

Annotation

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

PostBuildVariantCriterion

SwSystemconst

Annotation

First, we need to look at [SwSystemconstantValueSet](#page-55-3) and [PostBuildVari](#page-55-2)[antCriterionValueSet](#page-55-2) to see which [SwSystemconst](#page-75-0) and [PostBuildVari](#page-72-2)[antCriterion](#page-72-2) elements are actually affected by these. Figures [6.2](#page-56-0) and [6.3](#page-56-1) illustrate

> +annotation 0..\*

**Figure 6.2: [SwSystemconstantValueSet](#page-55-3) and [SwSystemconstValue](#page-76-0)**

ARElement

+swSystemconst

1

+annotation 0..\*

<span id="page-56-1"></span>**Figure 6.3: [PostBuildVariantCriterionValueSet](#page-55-2) and [PostBuildVariantCrite-](#page-73-1)**

Next, we need to look at all variation points to see where those [SwSystemconst](#page-75-0) and [PostBuildVariantCriterion](#page-72-2) are referenced. Figure [6.4](#page-57-1) shows the structure of a variation point. While the [PostBuildVariantCriterion](#page-72-2) is directly visible in Figure [6.4,](#page-57-1) a [SwSystemconst](#page-75-0) would be referenced from a [ConditionByFormula](#page-69-0).

— AUTOSAR CONFIDENTIAL —

+variantCriterion

1

ARElement

SwSystemconstValue

PostBuildVariantCriterionValue

<span id="page-56-0"></span>PostBuildVariantCriterionValueSet

«atpVariation» + value :Integer

+postBuildVariantCriterionValue 0..\*

SwSystemconstantValueSet

«atpVariation» + value :Numerical

+swSystemconstantValue 0..\*

this.

**[rionValue](#page-73-1)**

57 of 84

+desc 0..1

> +sdg 0..1

ARElement AtpDefinition

vh.latestBindingtime=preCompileTime

PostBuildVariantCriterion

<span id="page-57-1"></span>**Figure 6.4: Variation Point**

The algorithm to find out which variation points are affected by a single [FMFea-](#page-52-3)

<span id="page-57-0"></span>**[TPS\_FMDT\_00025] Set of** *affected variation points* **for a [FMFeatureMapElement](#page-52-3)**

2. Let S = {s1, s2, . . . , sn} the set of [SwSystemconstantValueSet](#page-55-3) elements ag-

3. Each [SwSystemconstantValueSet](#page-55-3) s<sup>i</sup> aggregates a number of [SwSystem](#page-76-0)[constValue](#page-76-0) elements in the role [swSystemconstantValue](#page-55-5), which in turn refer to a single [SwSystemconst](#page-75-0) element in the role [swSystemconst](#page-76-2). Let SC<sup>i</sup>

[tionPoint](#page-76-1)s. More precisely, the [SwSystemconst](#page-75-0)s are referenced from the

[Point](#page-76-1) in the role [swSyscond](#page-77-0). Let V<sup>i</sup> be the set of these variation points for

<span id="page-57-2"></span><sup>2</sup>[ConditionByFormula](#page-69-0) elements are expressions which use [SwSystemconst](#page-75-0) elements as vari-

— AUTOSAR CONFIDENTIAL —

gregated by e in the role [swSystemconstantValueSet](#page-52-7).

be the set of these [SwSystemconst](#page-75-0) elements for each s<sup>i</sup>

PostBuildVariantCondition

«atpVariation» + value :Integer

VariationPoint

+swSyscond 0..1 +postBuildVariantCondition 0..\*

SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

[tureMapElement](#page-52-3) is outlined in [\[TPS\\_FMDT\\_00025\]](#page-57-0).

1. Let e be a [FMFeatureMapElement](#page-52-3).

4. Each [SwSystemconst](#page-75-0) in SC<sup>i</sup>

all elements in SC<sup>i</sup>

[ConditionByFormula](#page-69-0) elements[2](#page-57-2)

.

+blueprintCondition 0..1 +matchingCriterion 1

+formalBlueprintCondition 0..1

+ shortLabel :Identifier [0..1]

SwSystemconstDependentFormula ConditionByFormula + bindingTime :BindingTimeEnum

> «atpMixed» DocumentationBlock

d

ables.

58 of 84

AUTOSAR CP Release 4.3.1

MultiLanguageOverviewParagraph

Sdg

+ gid :NameToken

«enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime

postBuild

.

that are aggregated by the [Variation-](#page-76-1)

is used in the condition of one or more [Varia-](#page-76-1)

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

.

i

V<sup>i</sup> ∪ [ j V 0 j

5. Let P = {p1, p2, . . . , pm} be the set of [PostBuildVariantCriterionValue-](#page-55-2)[Set](#page-55-2) elements aggregated by e in the role [postBuildVariantCriterionVa-](#page-52-8)

6. Each [PostBuildVariantCriterionValueSet](#page-55-2) p<sup>j</sup> aggregates a number of [PostBuildVariantCriterionValue](#page-73-1) elements in the role [postBuildVari](#page-55-6)[antCriterionValue](#page-55-6), which in turn refer to a [PostBuildVariantCrite](#page-72-2)[rion](#page-72-2) in the role [variantCriterion](#page-73-2). Let P C<sup>j</sup> be the set of [PostBuildVari-](#page-72-2)

7. Each [PostBuildVariantCriterion](#page-72-2) element is used in a variation point. More precisely, a [VariationPoint](#page-76-1) aggregates a [PostBuildVariantCon](#page-72-1)[dition](#page-72-1) which in turn references a [PostBuildVariantCriterion](#page-72-2). Let V

The *affected variation points* for the [FMFeatureMapElement](#page-52-3) e is now defined as fol-

With [\[TPS\\_FMDT\\_00025\]](#page-57-0) in place, we can now collect the affected variation points for

2. Let C be the set of [FMFeatureMapElement](#page-52-3) elements that aggregate a [FM-](#page-54-2)[FeatureMapCondition](#page-54-2) in the role [fmCond](#page-54-3) whose aggregated [FMFormula-](#page-60-2)

3. Let A be the set of [FMFeatureMapElement](#page-52-3) elements that aggregate a [FM-](#page-55-1)[FeatureMapAssertion](#page-55-1) in the role [fmSyscond](#page-55-4) whose aggregated [FMCondi-](#page-62-3)

affected variation points(f) = affected variation points(C)∪affected variation points(A)

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

**[TPS\_FMDT\_00038] Definition of** *Affected Variation Points* **for a [FMFeature](#page-23-2)** d

affected variation points(e) = [

the set of these variation points for all elements in P C<sup>j</sup>

[ByFeaturesAndAttributes](#page-60-2) element refers to f.

[tionByFeaturesAndSwSystemconsts](#page-62-3) element refers to f.

[lueSet](#page-52-8).

c*[\(RS\\_FMDT\\_00010\)](#page-14-5)*

c*[\(RS\\_FMDT\\_00010\)](#page-14-5)*

59 of 84

1. Let f be a [FMFeature](#page-23-2).

<span id="page-58-0"></span>a [FMFeature](#page-23-2).

lows:

[antCriterion](#page-72-2) elements.

AUTOSAR CP Release 4.3.1

0 <sup>j</sup> be

<span id="page-59-0"></span>**7 Common Concepts**

<span id="page-59-2"></span>custom identifier, to the feature model.

• [FMFeatureSelectionSet](#page-43-4)

• [FMFeatureRestriction](#page-31-2)

• [FMFeatureMapCondition](#page-54-2)

• [FMFeatureMapAssertion](#page-55-1)

*[RS\\_FMDT\\_00012,](#page-14-0) [RS\\_FMDT\\_00013\)](#page-14-6)*

• [FMFeatureRelation](#page-33-2)

• [FMAttributeDef](#page-26-4)

it.

60 of 84

• [FMFeatureModel](#page-20-2)

• [FMFeature](#page-23-2)

• [FMFeatureMap](#page-52-2)

<span id="page-59-1"></span>**7.1 Special Data in Context of Feature Models**

Usually, a feature model is maintained in an external system, and the AUTOSAR representation of a feature model is an export of that model. In order to maintain the relationship with the external model (or with other systems that might interact with the feature model), it is usually necessary to add application specific data, for example a

**[TPS\_FMDT\_00033] Special data for feature models** d Several of the major classes

These classes aggregate [AdminData](#page-68-1)in the role [adminData](#page-70-3), which aggregates a [Sdg](#page-74-2) (special data group) in the role [sdg](#page-69-1). [Sdg](#page-74-2) is a container that is designed to hold proprietary, application specific data that may be used by the application that exports the feature model into the AUTOSAR model to add its own data. c*[\(RS\\_FMDT\\_00001,](#page-13-4)*

Obviously, this also means that the data that is contained in the [Sdg](#page-74-2) is not suited for exchange between arbitrary parties, but only between those who know how to interpret

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

in the feature model concept are based on the abstract class [ARElement](#page-68-2):

The following classes are based on the abstract class [Identifiable](#page-70-0):

<span id="page-60-0"></span>**7.2 Formulas that use Features**

«atpMixedString» FormulaLanguage::FormulaExpression

<span id="page-60-1"></span>**7.2.1 [FMFormulaByFeaturesAndAttributes](#page-60-2)**

*Base* ARObject, [FormulaExpression](#page-70-4)

61 of 84

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

attribute [FMAttributeDef](#page-26-4) 1 ref An expression of type

feature [FMFeature](#page-23-2) 1 ref An expression of type

FMFormulaByFeaturesAndSwSystemconsts

VariantHandling:: SwSystemconstDependentFormula

FMConditionByFeaturesAndSwSystemconsts

FMFormulaByFeaturesAndAttributes

1 {subsets atpReference}

1 {subsets atpReference}

1 {subsets atpReference}

1 {subsets atpReference}

1 {subsets atpStringReference}

FMConditionByFeaturesAndAttributes

AUTOSAR CP Release 4.3.1

ARElement

ARElement AtpDefinition

Identifiable

FMFeature + maximumIntendedBindingTime :BindingTimeEnum [0..1] + minimumIntendedBindingTime :BindingTimeEnum [0..1]

+attributeDef 0..\*

SystemConstant::SwSystemconst

<span id="page-60-2"></span>FMFormulaByFeaturesAndAttributes may refer to

FMFormulaByFeaturesAndAttributes may refer to

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

FMAttributeDef

+ defaultValue :Numerical [0..1]

+ max :Limit + min :Limit

+sysc

+syscString

**Figure 7.1: Formulas used in Feature Modeling**

*Class* **atpMixedString FMFormulaByFeaturesAndAttributes (abstract)**

*Note* An expression that has the syntax of the AUTOSAR formula language but uses only

references to features or feature attributes (not system constants) as operands.

FMFeatures.

**Table 7.1: FMFormulaByFeaturesAndAttributes**

— AUTOSAR CONFIDENTIAL —

attributes of FMFeatures.

+feature

+attribute

+feature

The class [FMFormulaByFeaturesAndAttributes](#page-60-2) defines expressions that employ the same structure as the standard AUTOSAR formula language (see [\[1\]](#page-8-0)), but use

This is expressed by the abstract class [FMFormulaByFeaturesAndAttributes](#page-60-2), which is based on [FormulaExpression](#page-70-4) but restricts formulas so that they can only

**[constr\_5011] [FMFormulaByFeaturesAndAttributes](#page-60-2) can refer to [FMFeature](#page-23-2)s and [FMAttributeDef](#page-26-4)s, but not to system constants** d A formula of class [FMFor](#page-60-2)[mulaByFeaturesAndAttributes](#page-60-2) is an expression that can use [FMFeature](#page-23-2)s and

System constants are not allowed in this class of formulas because system constants are considered part of the implementation, whereas features (and feature attributes)

*Note* A boolean expression that has the syntax of the AUTOSAR formula language but

<span id="page-61-4"></span>**Table 7.2: FMConditionByFeaturesAndAttributes**

<span id="page-61-2"></span>**[TPS\_FMDT\_00049] The result of [FMConditionByFeaturesAndAttributes](#page-61-4) is interpreted as a boolean value.** d The result of a formula of class [FMCondition-](#page-61-4)[ByFeaturesAndAttributes](#page-61-4) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted as *true*. This is the same approach as used by [ConditionByFormula](#page-69-0). c*[\(RS\\_FMDT\\_00008,](#page-13-10)*

An element of class [FMConditionByFeaturesAndAttributes](#page-61-4) is aggregated by class [FMFeatureRestriction](#page-31-2) in the role [restriction](#page-31-4) and by class [FMFea-](#page-54-2)

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

uses only references to features or feature attributes (not system constants) as

<span id="page-61-0"></span>refer to [FMFeature](#page-23-2)s and [FMAttributeDef](#page-26-4)s, but not to [SwSystemconst](#page-75-0)s.

[FMAttributeDef](#page-26-4)s, but is not allowed to use [SwSystemconst](#page-75-0)s. c*()*

*Class* **atpMixedString FMConditionByFeaturesAndAttributes**

*Base* ARObject, [FMFormulaByFeaturesAndAttributes,](#page-60-2) [FormulaExpression](#page-70-4)

features and feature attributes instead of system constants.

<span id="page-61-1"></span>**7.2.2 [FMConditionByFeaturesAndAttributes](#page-61-4)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

*Attribute Type Mul. Kind Note* – – – – –

[tureMapCondition](#page-54-2) in the role [fmCond](#page-54-3).

<span id="page-61-3"></span>**7.2.3 [FMFormulaByFeaturesAndSwSystemconsts](#page-62-4)**

abstract from the implementation.

operands.

*[RS\\_FMDT\\_00010\)](#page-14-5)*

62 of 84

<span id="page-62-4"></span>FMFormulaByFeaturesAndSwSystemconsts may

*Class* **atpMixedString FMFormulaByFeaturesAndSwSystemconsts (abstract)**

*Note* An expression that has the syntax of the AUTOSAR formula language and may use

**Table 7.3: FMFormulaByFeaturesAndSwSystemconsts**

The class [FMFormulaByFeaturesAndSwSystemconsts](#page-62-4) uses the standard AUTOSAR formula language but extends it with features. That is, unlike [SwSystem](#page-75-2)[constDependentFormula](#page-75-2), which only allows references to [SwSystemconst](#page-75-0)s, [FM-](#page-62-4)[FormulaByFeaturesAndSwSystemconsts](#page-62-4) allows references to [SwSystemconst](#page-75-0)s

**[TPS\_FMDT\_00048] [FMFormulaByFeaturesAndSwSystemconsts](#page-62-4) can refer to features and system constants** d A formula of class [FMFormulaByFeature](#page-62-4)[sAndSwSystemconsts](#page-62-4) is an expression that can use both [FMFeature](#page-23-2)s and [SwSys-](#page-75-0)

<span id="page-62-3"></span>refer to FMFeatures.

references to features or system constants as operands. *Base* ARObject, [FormulaExpression,](#page-70-4) [SwSystemconstDependentFormula](#page-75-2)

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

feature [FMFeature](#page-23-2) 1 ref An expression of type

*Attribute Type Mul. Kind Note*

[temconst](#page-75-0)s. c*[\(RS\\_FMDT\\_00008,](#page-13-10) [RS\\_FMDT\\_00010\)](#page-14-5)*

<span id="page-62-1"></span>**7.2.4 [FMConditionByFeaturesAndSwSystemconsts](#page-62-3)**

*Package* M2::AUTOSARTemplates::FeatureModelTemplate

[SystemconstDependentFormula](#page-75-2) *Attribute Type Mul. Kind Note* – – – – –

*[\(RS\\_FMDT\\_00008,](#page-13-10) [RS\\_FMDT\\_00010\)](#page-14-5)*

mappings.

63 of 84

*Class* **atpMixedString FMConditionByFeaturesAndSwSystemconsts**

*Note* A boolean expression that has the syntax of the AUTOSAR formula language and may use references to features or system constants as operands. *Base* ARObject, [FMFormulaByFeaturesAndSwSystemconsts,](#page-62-4) [FormulaExpression,](#page-70-4) [Sw](#page-75-2)

**Table 7.4: FMConditionByFeaturesAndSwSystemconsts**

<span id="page-62-2"></span>**[TPS\_FMDT\_00050] The result of [FMConditionByFeaturesAndSwSystemcon](#page-62-3)[sts](#page-62-3) is interpreted as a boolean value.** d The result of a formula of class [FMCon](#page-62-3)[ditionByFeaturesAndSwSystemconsts](#page-62-3) shall be interpreted as a boolean value where 0 shall be interpreted as *false* and any value different from 0 shall be interpreted as *true*. This is the same approach as used by [ConditionByFormula](#page-69-0). c

An element of class [FMConditionByFeaturesAndSwSystemconsts](#page-62-3) is aggregated by [FMFeatureMapAssertion](#page-55-1) in the role [fmSyscond](#page-55-4) to define assertions for feature

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-62-0"></span>*and* [FMFeature](#page-23-2)s.

recursive feature set(Si)

that defines the *state* of f.

<span id="page-63-0"></span>**7.2.5 Evaluating Expressions that use Features and Attributes**

of a [FMFeatureSelectionSet](#page-43-4).

c*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

c*[\(RS\\_FMDT\\_00003\)](#page-13-3)*

64 of 84

in the role [feature](#page-40-5).

<span id="page-63-3"></span>[str\\_5003\]](#page-46-1) and constraint [\[constr\\_5025\]](#page-47-0).

tributes, the following steps shall be performed.

1. Replace all reference to [SwSystemconst](#page-75-0)s by their values.

[tionSet](#page-43-4)s {S1, S2, . . . , Sn} in the role [include](#page-44-5).

Then the *recursive feature set* of S is defined as

recursive feature set(S) = feature set(S) ∪

*feature set* of S, there shall be at least one S<sup>i</sup>

Then the *state* of f in S is the state of f in S<sup>i</sup>

An expression that uses features or feature attributes can only be evaluated in the context of a [FMFeatureSelectionSet](#page-43-4). The reason is that in order to evaluate the expression, we need to substitute values for the references to features (1 if selected and 0 otherwise) and for the references to feature attributes (the default value or the one defined in the [FMFeatureSelection](#page-40-1)). This information is only available as part

First, we need to extend the definition of the *feature set* of a [FMFeatureSelection-](#page-43-4)

**[TPS\_FMDT\_00059] Definition of** *recursive feature set* **of a [FMFeatureSelec](#page-43-4)[tionSet](#page-43-4)** d Let S be a [FMFeatureSelectionSet](#page-43-4) that refers to [FMFeatureSelec-](#page-43-4)

Next, we define the [state](#page-40-2) of a [FMFeature](#page-23-2) in a [FMFeatureSelectionSet](#page-43-4). Again,

**[TPS\_FMDT\_00058] Definition of** *state* **of a [FMFeature](#page-23-2) in a [FMFeatureSelec](#page-43-4)[tionSet](#page-43-4)** d Let f be a [FMFeature](#page-23-2) and S be a [FMFeatureSelection](#page-40-1) where f is in

1. If f is in the *feature set* of S, let s be the [FMFeatureSelection](#page-40-1) that refers to f

2. If f is not in the *feature set* of S, let {S1, S2, . . . , Sn} be the [FMFeatureSelec](#page-43-4)[tionSet](#page-43-4)s that S refers to in the role [include](#page-44-5). Because f is in the *recursive*

Note that the second step in [\[TPS\\_FMDT\\_00058\]](#page-63-2) retrieves a consistent result (i.e., no conflicting *states* such as [selected](#page-41-4) and [deselected](#page-41-5)) because of constraint [\[con-](#page-46-1)

**[TPS\_FMDT\_00057] Evaluating an Expression that uses Features and Attributes** d Let S be a [FMFeatureSelectionSet](#page-43-4). To evaluate an expression that uses at-

2. For each reference to a [FMFeature](#page-23-2) f, we distinguish between two cases.

— AUTOSAR CONFIDENTIAL —

.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-63-2"></span>this definition includes all [include](#page-44-5) and [FMFeatureSelectionSet](#page-43-4)s:

the *recursive feature set* of S. Then the *state* of f in S is defined as follows:

Then the *state* of f in S is the value of the attribute [state](#page-40-2) of s.

[ Si

<span id="page-63-1"></span>[Set](#page-43-4) to add all features in the [include](#page-44-5) and [FMFeatureSelectionSet](#page-43-4)s:

i. If the *state* of f in S is [selected](#page-41-4), then the reference to f is replaced by

ii. If the *state* of f in S is [deselected](#page-41-5), then the reference to f is replaced

iii. If the *state* of f in S is [undecided](#page-41-3), then this is considered an *error*.

(a) If S aggregates a [FMFeatureSelection](#page-40-1) s in the role [selection](#page-44-4) that aggregates an [FMAttributeValue](#page-42-4) v which refers to a in the role [defini](#page-42-5)[tion](#page-42-5), then the reference is replaced by the contents of the attribute [value](#page-42-6)

(b) Otherwise, let {S1, S2, . . . , Sn} be the [FMFeatureSelectionSet](#page-43-4)s that S refers to in the role [include](#page-44-5). Repeat the previous step recursively for all S<sup>i</sup>

(c) Otherwise, if a has a [defaultValue](#page-26-5), then the reference is replaced by the

(d) It is considered an error if none of the above steps can find a value.

Note that when we look for the value of an attribute in [\[TPS\\_FMDT\\_00057\]](#page-63-3), then do *not* look at the [state](#page-40-2) of a [FMFeatureSelection](#page-40-1). That is, [FMAttributeValue](#page-42-4) could also be taken from a [FMFeatureSelection](#page-40-1) whose [state](#page-40-2) is [deselected](#page-41-5). It is up to the party that creates the feature model, feature selection and feature mapping to

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

decide if this is appropriate and eventually adapt the condition appropriately.

(b) f is *not* in the *recursive feature set* of S. This is considered an *error*.

(a) f is in the *recursive feature set* of S.

3. For each reference to a [FMAttributeDef](#page-26-4),

contents of the attribute [defaultValue](#page-26-5) of a.

the value 1.

of v.

65 of 84

elements.

c*[\(RS\\_FMDT\\_00008,](#page-13-10) [RS\\_FMDT\\_00010\)](#page-14-5)*

by the value 0.

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[5\]](#page-8-4)).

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

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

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

66 of 84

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

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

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

67 of 84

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

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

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

68 of 84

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

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0) Packageable

<span id="page-68-1"></span>**Table B.1: ARElement**

element. This administration information is to be treated as meta-data such as revision id or state of the file. There are basically four kinds of meta-data

• Revision information covering e.g. revision number, state, release date,

DocRevision \* aggr This allows to denote information about the

— AUTOSAR CONFIDENTIAL —

changes. Note that this information can be given in general as well as related

current revision of the object. Note that

logged here. The entries shall be sorted

current version is denoted first.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

information about previous revisions can also be

descendant by date in order to reflect the history. Therefore the most recent entry representing the

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=50; xml.type Element=false; xml.typeWrapperElement=false

*Note* AdminData represents the ability to express administrative information for an

• The language and/or used languages.

• Document meta-data specific for a company

to a particular company.

*Attribute Type Mul. Kind Note*

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

<span id="page-68-2"></span>element (except for packages of course).

<span id="page-68-0"></span>**B Mentioned Class Tables**

Element, [Referrable](#page-74-0) *Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::AsamHdo::AdminData

*Class* **ARElement (abstract)**

*Class* **AdminData**

*Base* ARObject

docRevisio n (ordered)

69 of 84

system context for the selection / setting of a concrete variant.

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages

not represented by the standard model. It can be

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=60; xml.type Element=false; xml.typeWrapperElement=false

provided in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlainText. The content of each entry can be used for illustration of the language. The used language itself depends on

are derived from. In particular in case of inconsistencies, the information in the master

utilized to keep e.g. tool specific data.

0..1 aggr This property specifies the languages which are

the language attribute in the entry.

<span id="page-69-0"></span>**Tags:** xml.sequenceOffset=30

1 attr This attribute specifies the point in time when

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

**Tags:** xml.attribute=true

condition may be evaluated at earliest. At this point in time all referenced system constants shall

language is priority.

**Tags:** xml.sequenceOffset=20

*Attribute Type Mul. Kind Note*

MultiLanguageP

*Class* **atpMixedString ConditionByFormula**

• "0" represents "false";

*Attribute Type Mul. Kind Note*

BindingTimeEn

um

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

lainText

value.

usedLangu ages

bindingTim

e

70 of 84

language LEnum 0..1 attr This attribute specifies the master language of the

<span id="page-69-1"></span>sdg [Sdg](#page-74-2) \* aggr This property allows to keep special data which is

**Table B.2: AdminData**

*Note* This class represents a condition which is computed based on system constants

The result of the expression is interpreted as a condition.

• a value other than zero is considered "true"

*Base* ARObject, [FormulaExpression,](#page-70-4) [SwSystemconstDependentFormula](#page-75-2)

according to the specified expression. The expected result is considered as boolean

have a value.

**Table B.3: ConditionByFormula**

— AUTOSAR CONFIDENTIAL —

*Class* **atpMixedString FormulaExpression (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject

*Class* **Identifiable (abstract)**

<span id="page-70-1"></span>desc MultiLanguage

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, [MultilanguageReferrable,](#page-71-0) [Referrable](#page-74-0)

atpReferen

atpStringR eference

71 of 84

ce

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

*Note* This class represents the syntax of the formula language. The class is modeled as an

the referable objects might be specified in the specialization.

abstract class in order to be specialized into particular use cases. For each use case

<span id="page-70-4"></span>**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-70-2"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

<span id="page-70-3"></span>adminData [AdminData](#page-68-1) 0..1 aggr This represents the administrative data for the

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

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

applicability of constraints.

identifiable object.

[Referrable](#page-74-0) \* ref The referable object shall yield a numerical / boolean value.

[Referrable](#page-74-0) \* ref The referable object shall yield a string value.

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

<span id="page-70-0"></span>**Table B.4: FormulaExpression**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

defining a model element (e.g. the ECU

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

0..1 aggr This specifies the long name of the object. Long

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

name is targeted to human readers and acts like a

**Tags:** xml.attribute=true

<span id="page-71-0"></span>**Table B.5: Identifiable**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

namespace borders). They also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In

headline.

**Table B.6: MultilanguageReferrable**

— AUTOSAR CONFIDENTIAL —

*Note* Instances of this class can be referred to by their identifier (while adhering to

particular it does not contain other Referrables.

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

Documentation

*Class* **MultilanguageReferrable (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-74-0)

ongName

<span id="page-71-1"></span>longName MultilanguageL

72 of 84

Block

<span id="page-71-2"></span>introductio

n

annotation Annotation \* aggr Possibility to provide additional notes while

uuid String 0..1 attr The purpose of this attribute is to provide a

notes.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

**Tags:** xml.xsd.customType=POSITIVE-INTEGER; xml.xsd.pattern=[1-9][0-9]\*|0[x

in order to bind the variation point. If multiple criterion/value pairs are specified, they

1 ref This is the criterion which needs to match the value in order to make the

**Stereotypes:** atpVariation

PostbuildVariantCondition to be true.

<span id="page-72-2"></span>**Tags:** vh.latestBindingTime=preCompileTime

for the variant criterion serving as an enumerator.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-72-1"></span>**Table B.7: PositiveInteger**

*Note* This class specifies the value which must be assigned to a particular variant criterion

value Integer 1 attr This is the particular value of the post-build variant

**Table B.8: PostBuildVariantCondition**

*Base* [ARElement,](#page-68-2) ARObject, AtpDefinition, CollectableElement, [Identifiable,](#page-70-0) [Multilanguage](#page-71-0)

**Table B.9: PostBuildVariantCriterion**

— AUTOSAR CONFIDENTIAL —

CompuMethod 1 ref The compuMethod specifies the possible values

criterion.

*Note* This is a positive integer which can be denoted in decimal, binary, octal and hexadecimal. The value is between 0 and 4294967295.

X][0-9a-fA-F]+|0[bB][0-1]+|0[0-7]\*; xml.xsd.type=string

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

shall all match to bind the variation point.

*Attribute Type Mul. Kind Note*

[PostBuildVarian](#page-72-2) [tCriterion](#page-72-2)

*Class* **PostBuildVariantCriterion**

In other words binding can be represented by

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

[Referrable,](#page-71-0) PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

(criterion1 == value1) && (condition2 == value2) ...

*Primitive* **PositiveInteger**

<span id="page-72-0"></span>Types

*Class* **PostBuildVariantCondition**

*Base* ARObject

matchingC riterion

compuMet hod

73 of 84

*Class* **PostBuildVariantCriterionValue**

*Attribute Type Mul. Kind Note*

[PostBuildVarian](#page-72-2) [tCriterion](#page-72-2)

*Class* **PredefinedVariant**

*Base* ARObject

<span id="page-73-2"></span>variantCrit erion

includedVa riant

postBuildV ariantCriter ionValueS

swSystem constantVa lueSet

et

74 of 84

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:** atp.recommendedPackage=PredefinedVariants

the value sets of the included variants.

PackageableElement, [Referrable](#page-74-0)

*Attribute Type Mul. Kind Note*

[PredefinedVaria](#page-73-0)

[PostBuildVarian](#page-55-2) [tCriterionValueS](#page-55-2)

[SwSystemconst](#page-55-3) [antValueSet](#page-55-3)

[nt](#page-73-0)

[et](#page-55-2)

*Note* This class specifies a the value which must be assigned to a particular variant

specified, they all must must match to bind the variation point.

annotation Annotation \* aggr This provides the ability to add information why

value Integer 1 attr This is the particular value of the post-build variant

<span id="page-73-0"></span>**Table B.10: PostBuildVariantCriterionValue**

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and post-build variant criterion values aggregated within all

*Base* [ARElement,](#page-68-2) ARObject, CollectableElement, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

**Table B.11: PredefinedVariant**

— AUTOSAR CONFIDENTIAL —

referenced system constant value sets and post build variant criterion value sets plus

criterion.

criterion in order to bind the variation point. If multiple criterion/value pairs are

<span id="page-73-1"></span>the value is set like it is.

**Tags:** xml.sequenceOffset=30

**Stereotypes:** atpVariation

1 ref This association selects the variant criterion whose value is specified.

**Tags:** xml.sequenceOffset=10

\* ref The associated variants are considered part of

\* ref This is the postBuildVariantCriterionValueSet

\* ref This ist the set of Systemconstant Values

of the referencing PredefinedVariant. Nevertheless the included variants might be included in several predefined variants.

contributing to the predefinded variant.

contributing to the predefined variant.

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

this PredefinedVariant. This means the settings of the included variants are included in the settings

xml.sequenceOffset=20

**Tags:** vh.latestBindingTime=preCompileTime

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

from the SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the same as the name of an XML -

Identifiable to the sdg. By this, a shortName etc.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-74-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table B.12: Referrable**

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not explicitly modeled in the meta-model.

gid NameToken 1 attr This attributes specifies an identifier. Gid comes

element.

SdgCaption 0..1 ref This association allows to reuse an already

— AUTOSAR CONFIDENTIAL —

SdgCaption 0..1 aggr This aggregation allows to assign the properties of

existing caption.

xml.sequenceOffset=25

**Tags:** xml.attribute=true

can be assigned to the Sdg.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.name=SDG-CAPTION-REF;

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-74-2"></span>Sdg can have various contents as defined by sdgContentsType. Special Data should only be used moderately since all elements should be defined in the meta-model.

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdgCaption is available, it is possible to establish a reference to the

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

*Class* **Sdg**

*Base* ARObject

sdgCaptio

sdgCaptio nRef

75 of 84

n

<span id="page-74-0"></span>namespace borders).

ShortNameFrag

*Package* M2::MSR::AsamHdo::SpecialData

sdg structure.

*Attribute Type Mul. Kind Note*

ment

*Attribute Type Mul. Kind Note*

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

*Attribute Type Mul. Kind Note*

*Class* **SwComponentPrototype**

[Referrable](#page-74-0)

type SwComponentT ype

*Class* **SwSystemconst**

swDataDef Props

76 of 84

SdgContents 0..1 aggr This is the content of the Sdg.

<span id="page-75-1"></span>**Table B.13: Sdg**

1 tref Type of the instance.

<span id="page-75-0"></span>**Table B.14: SwComponentPrototype**

*Note* This element defines a system constant which serves an input to select a particular

*Base* [ARElement,](#page-68-2) ARObject, AtpDefinition, CollectableElement, [Identifiable,](#page-70-0) [Multilanguage](#page-71-0)

**Table B.15: SwSystemconst**

— AUTOSAR CONFIDENTIAL —

*Class* **atpMixedString SwSystemconstDependentFormula (abstract)**

*Note* This class represents an expression depending on system constants.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

variation point. In particular a system constant serves as an operand of the binding

Note that the binding process can only happen if a value was assigned to to the

**Stereotypes:** isOfType

0..1 aggr This denotes the data defintion properties of the

<span id="page-75-2"></span>**Tags:** xml.sequenceOffset=40

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

system constant. This supports to express the limits and optionally a conversion within the internal to physical values by a compu method.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-70-0) [MultilanguageReferrable,](#page-71-0)

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::SystemConstant

referenced system constants.

*Attribute Type Mul. Kind Note*

SwDataDefProp

*Base* ARObject, [FormulaExpression](#page-70-4)

*Attribute Type Mul. Kind Note*

s

function (swSyscond) in a Variation point.

**Tags:** atp.recommendedPackage=SwSystemconsts

[Referrable,](#page-71-0) PackageableElement, [Referrable](#page-74-0)

sdgConten tsType

(coded) value of the system constant shall be

constant shall be evaluated as a string according

**Tags:** xml.sequenceOffset=50

to [TPS\_SWCT\_01431].

the value is set like it is.

Formula Language.

**Stereotypes:** atpVariation

0..1 aggr This allows to describe shortly the purpose of the

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

**Tags:** xml.sequenceOffset=20

xml.sequenceOffset=20

[SwSystemconst](#page-75-0) 1 ref This is the system constant to which the value applies.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

is specified as Numerical. Further restrictions may apply by the definition of the system constant.

The value attribute defines the internal value of the SwSystemconst as it is processed in the

**Tags:** vh.latestBindingTime=preCompileTime

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **SwSystemconstValue**

*Base* ARObject

*Class* **VariationPoint**

*Base* ARObject

77 of 84

desc MultiLanguage

aph

<span id="page-76-2"></span>swSystem const

sysc [SwSystemconst](#page-75-0) 1 ref This refers to a system constant. The internal

syscString [SwSystemconst](#page-75-0) 1 ref syscString indicates that the referenced system

<span id="page-76-0"></span>**Table B.16: SwSystemconstDependentFormula**

annotation Annotation \* aggr This provides the ability to add information why

value Numerical 1 attr This is the particular value of a system constant. It

<span id="page-76-1"></span>**Table B.17: SwSystemconstValue**

*Note* This meta-class represents the ability to express a "structural variation point". The

— AUTOSAR CONFIDENTIAL —

container of the variation point is part of the selected variant if swSyscond evaluates

variation point.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mul. Kind Note*

OverviewParagr

to true and each postBuildVariantCriterion is fulfilled.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This meta-class assigns a particular value to a system constant.

used.

the variation point shall be resolved when deriving

Note that variationPoints are not allowed within a

blueprintCondition. It is recommanded only to use

which all shall be fulfilled in order to (postbuild)

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an identifier, an URL or a

point to support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with the same

VariationPoint. Note that the mulitplicity is 0..1 in

order to support pure postBuild variants.

0..1 aggr This represents a description that documents how

objects from the blueprint.

**Tags:** xml.sequenceOffset=28

0..1 aggr This denotes a formal blueprintCondition. This shall be not in contradiction with

**Tags:** xml.sequenceOffset=29

\* aggr This is the set of post build variant conditions

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

0..1 aggr This condition acts as Binding Function for the

**Tags:** xml.sequenceOffset=30

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

bind the variation point.

specific classifier.

ShortName.

blueprintCondition.

one of the two.

sdg [Sdg](#page-74-2) 0..1 aggr An optional special data group is attached to every

shortLabel Identifier 0..1 attr This provides a name to the particular variation

**Table B.18: VariationPoint**

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

Documentation

BlueprintFormul

[PostBuildVarian](#page-72-1) [tCondition](#page-72-1)

[ConditionByFor](#page-69-0)

[mula](#page-69-0)

Block

a

blueprintC ondition

formalBlue printCondit

postBuildV ariantCond ition

<span id="page-77-0"></span>swSyscon

d

78 of 84

ion

<span id="page-78-0"></span>**C Constraint History**

<span id="page-78-2"></span>**C.1.1 Added Constraints R4.1.1**

**Id Heading**

<span id="page-78-1"></span>**C.1 Change History for AUTOSAR R4.1.1**

[position](#page-27-4)

[feature](#page-21-6)

tree.

<span id="page-78-3"></span>**C.1.2 Changed Constraints R4.1.1**

<span id="page-78-4"></span>**C.1.3 Deleted Constraints R4.1.1**

none

none

79 of 84

[\[constr\\_5001\]](#page-34-0) [FMFeatureRelation](#page-33-2) shall not establish self-references

[\[constr\\_5008\]](#page-23-0) If present, the root feature shall be part of the feature model

model, but only once.

gory MULTIPLEFEATURE

ated [FMFeatureModel](#page-20-2) [\[constr\\_5024\]](#page-45-1) [FMFeatureSelectionSet](#page-43-4) shall not include itself

[\[constr\\_5028\]](#page-42-2) Only one [FMAttributeValue](#page-42-4) per [FMAttributeDef](#page-26-4)

[tributeValue](#page-42-4)

[\[constr\\_5002\]](#page-45-3) [FMFeatureSelectionSet](#page-43-4) shall not have cycles in the [include](#page-44-5) relation [\[constr\\_5003\]](#page-46-1) [FMFeatureSelectionSet](#page-43-4) shall not overwrite the state of included features [\[constr\\_5005\]](#page-27-3) [FMFeature](#page-23-2) shall not be referenced from more than one [FMFeatureDecom-](#page-27-4)

[\[constr\\_5007\]](#page-21-5) [FMFeature](#page-23-2) shall only be referenced from one [FMFeatureModel](#page-20-2) in the role

[\[constr\\_5011\]](#page-61-0) [FMFormulaByFeaturesAndAttributes](#page-60-2) can refer to [FMFeature](#page-23-2)s and [FMAttributeDef](#page-26-4)s, but not to system constants [\[constr\\_5013\]](#page-30-0) Attributes [min](#page-27-7) and [max](#page-27-8) of [FMFeatureDecomposition](#page-27-4) reserved for cate-

[\[constr\\_5022\]](#page-28-2) The root feature of a [FMFeatureModel](#page-20-2) refers to the root of the underlying

[\[constr\\_5023\]](#page-44-3) [FMFeatureSelectionSet](#page-43-4) may only refer to [FMFeature](#page-23-2)s from the associ-

[\[constr\\_5027\]](#page-42-1) Semantics of attributes [max](#page-26-6) and [min](#page-26-7) of [FMAttributeDef](#page-26-4) in class [FMAt-](#page-42-4)

**Table C.1: changed Constraints in 4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[\[constr\\_5009\]](#page-22-5) Root feature shall be present if and only if the feature model is not empty [\[constr\\_5010\]](#page-30-2) [FMFeatureDecomposition](#page-27-4) may refer to a root feature of another feature

[\[constr\\_5018\]](#page-44-1) [FMFeatureSelectionSet](#page-43-4) shall not include the same feature twice [\[constr\\_5019\]](#page-22-0) [FMFeatureModel](#page-20-2) shall not contain the same [FMFeature](#page-23-2) twice [\[constr\\_5020\]](#page-22-1) Every [FMFeature](#page-23-2) shall be contained in a [FMFeatureModel](#page-20-2) [\[constr\\_5021\]](#page-28-1) The underlying graph of a feature model shall be a tree.

[\[constr\\_5025\]](#page-47-0) Multiple [include](#page-44-5) in [FMFeatureSelectionSet](#page-43-4) shall be consistent [\[constr\\_5026\]](#page-26-2) Semantics of attributes [max](#page-26-6) and [min](#page-26-7) in class [FMAttributeDef](#page-26-4)

<span id="page-79-0"></span>**C.1.4 Added Traceables R4.1.1**

[\[TPS\\_FMDT\\_00001\]](#page-21-2) Feature Models may be empty

[\[TPS\\_FMDT\\_00003\]](#page-15-2) Definition of *Feature Selection* [\[TPS\\_FMDT\\_00004\]](#page-15-3) Definition of *Feature Model* [\[TPS\\_FMDT\\_00005\]](#page-16-0) Definition of *Product Model* [\[TPS\\_FMDT\\_00006\]](#page-16-1) Definition of *Product Line Model*

[\[TPS\\_FMDT\\_00013\]](#page-21-1) Feature Models are optional

[\[TPS\\_FMDT\\_00009\]](#page-44-2) Definition of *Feature Set* of a [FMFeatureSelectionSet](#page-43-4)

[\[TPS\\_FMDT\\_00019\]](#page-35-1) Predefined values for the [category](#page-70-2) of [FMFeatureRelation](#page-33-2)

[\[TPS\\_FMDT\\_00023\]](#page-34-3) Extensibility of [category](#page-70-2) attribute of [FMFeatureRelation](#page-33-2)

[BindingTime](#page-23-4) are only a hint [\[TPS\\_FMDT\\_00025\]](#page-57-0) Set of *affected variation points* for a [FMFeatureMapElement](#page-52-3)

[\[TPS\\_FMDT\\_00034\]](#page-28-0) Definition of *Underlying Graph* of a [FMFeatureModel](#page-20-2)

[\[TPS\\_FMDT\\_00038\]](#page-58-0) Definition of *Affected Variation Points* for a [FMFeature](#page-23-2)

[\[TPS\\_FMDT\\_00032\]](#page-45-2) *Inclusion graph* for [FMFeatureSelectionSet](#page-43-4)s

[\[TPS\\_FMDT\\_00035\]](#page-21-4) Definition of *Features* of a [FMFeatureModel](#page-20-2) [\[TPS\\_FMDT\\_00036\]](#page-22-4) Definition of *Root Feature* of a [FMFeatureModel](#page-20-2)

[\[TPS\\_FMDT\\_00037\]](#page-54-1) Semantics of [FMFeatureMapElement](#page-52-3)

[\[TPS\\_FMDT\\_00041\]](#page-27-0) Purpose of [FMFeatureDecomposition](#page-27-4)

system constants

a boolean value.

preted as a boolean value.

[mIntendedBindingTime](#page-23-3)

[\[TPS\\_FMDT\\_00024\]](#page-25-2) Attributes [maximumIntendedBindingTime](#page-23-3) and [minimumIntended-](#page-23-4)

[\[TPS\\_FMDT\\_00048\]](#page-62-0) [FMFormulaByFeaturesAndSwSystemconsts](#page-62-4) can refer to features and

[\[TPS\\_FMDT\\_00049\]](#page-61-2) The result of [FMConditionByFeaturesAndAttributes](#page-61-4) is interpreted as

[\[TPS\\_FMDT\\_00050\]](#page-62-2) The result of [FMConditionByFeaturesAndSwSystemconsts](#page-62-3) is inter-

[\[TPS\\_FMDT\\_00054\]](#page-25-1) Semantics of attributes [minimumIntendedBindingTime](#page-23-4) and [maximu-](#page-23-3)

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

[\[TPS\\_FMDT\\_00012\]](#page-29-3) Default values for attributes [min](#page-27-7) and [max](#page-27-8)

[\[TPS\\_FMDT\\_00014\]](#page-27-2) Definition of *Parent Feature*, *Child Feature*

[\[TPS\\_FMDT\\_00021\]](#page-34-2) [category](#page-70-2) attribute of [FMFeatureRelation](#page-33-2)

[\[TPS\\_FMDT\\_00020\]](#page-33-1) Structure of [FMFeatureRelation](#page-33-2)

[\[TPS\\_FMDT\\_00030\]](#page-48-1) Definition of *Valid Feature Selection*

[\[TPS\\_FMDT\\_00033\]](#page-59-2) Special data for feature models

[\[TPS\\_FMDT\\_00039\]](#page-24-2) Name of a [FMFeature](#page-23-2) [\[TPS\\_FMDT\\_00040\]](#page-24-3) Description for a [FMFeature](#page-23-2)

[\[TPS\\_FMDT\\_00042\]](#page-24-0) Purpose of [FMFeature](#page-23-2) [\[TPS\\_FMDT\\_00043\]](#page-21-0) Purpose of [FMFeatureModel](#page-20-2) [\[TPS\\_FMDT\\_00044\]](#page-35-2) Semantics of [FMFeatureRelation](#page-33-2) [\[TPS\\_FMDT\\_00045\]](#page-31-1) Semantics of [FMFeatureRestriction](#page-31-2) [\[TPS\\_FMDT\\_00046\]](#page-29-1) Semantics of [FMFeatureDecomposition](#page-27-4)

[\[TPS\\_FMDT\\_00047\]](#page-22-2) Feature models are splitable

[\[TPS\\_FMDT\\_00051\]](#page-26-1) Purpose of [FMAttributeDef](#page-26-4) [\[TPS\\_FMDT\\_00052\]](#page-34-5) Identifying [FMFeatureRelation](#page-33-2)s [\[TPS\\_FMDT\\_00053\]](#page-42-0) Semantics of [FMAttributeValue](#page-42-4)

80 of 84

[\[TPS\\_FMDT\\_00002\]](#page-15-1) Definition of *Feature*

[\[TPS\\_FMDT\\_00007\]](#page-16-2) Definition of *Product* [\[TPS\\_FMDT\\_00008\]](#page-16-3) Definition of *Product Line*

[\[TPS\\_FMDT\\_00015\]](#page-28-4) MANDATORYFEATURE [\[TPS\\_FMDT\\_00016\]](#page-28-5) OPTIONALFEATURE [\[TPS\\_FMDT\\_00017\]](#page-28-6) ALTERNATIVEFEATURE [\[TPS\\_FMDT\\_00018\]](#page-29-0) MULTIPLEFEATURE

**Id Heading**

[\[TPS\\_FMDT\\_00055\]](#page-43-1) Semantics of [minimumSelectedBindingTime](#page-40-3) and [maximumSelected-](#page-40-4)

[\[TPS\\_FMDT\\_00056\]](#page-43-2) [minimumSelectedBindingTime](#page-40-3) and [maximumSelectedBindingTime](#page-40-4)

**Table C.2: changed Constraints in 4.1.1**

**Table C.3: Added Traceables in 4.2.1**

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_FMDT\\_00057\]](#page-63-3) Evaluating an Expression that uses Features and Attributes

<span id="page-80-2"></span>**C.2 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[TPS\\_FMDT\\_00058\]](#page-63-2) Definition of *state* of a [FMFeature](#page-23-2) in a [FMFeatureSelectionSet](#page-43-4) [\[TPS\\_FMDT\\_00059\]](#page-63-1) Definition of *recursive feature set* of a [FMFeatureSelectionSet](#page-43-4)

[BindingTime](#page-40-4)

are only hints

[\[TPS\\_FMDT\\_00060\]](#page-38-1) Purpose of [FMFeatureSelectionSet](#page-43-4) [\[TPS\\_FMDT\\_00061\]](#page-34-6) Documenting [FMFeatureRelation](#page-33-2)s [\[TPS\\_FMDT\\_00062\]](#page-32-1) Identifying [FMFeatureRestriction](#page-31-2)s [\[TPS\\_FMDT\\_00063\]](#page-32-2) Documenting [FMFeatureRestriction](#page-31-2)s

<span id="page-80-0"></span>**C.1.5 Changed Traceables R4.1.1**

<span id="page-80-1"></span>**C.1.6 Deleted Traceables R4.1.1**

<span id="page-80-3"></span>**C.2.1 Added Constraints in 4.2.1**

<span id="page-80-4"></span>**C.2.2 Changed Constraints in 4.2.1**

<span id="page-80-5"></span>**C.2.3 Deleted Constraints in 4.2.1**

<span id="page-80-6"></span>**C.2.4 Added Traceables in 4.2.1**

[\[TPS\\_FMDT\\_00064\]](#page-13-0) Usage of *Life Cycle*

**Id Heading**

none

none

none

none

none

81 of 84

<span id="page-81-0"></span>**C.2.5 Changed Traceables in 4.2.1**

<span id="page-81-1"></span>**C.2.6 Deleted Traceables in 4.2.1**

<span id="page-81-3"></span>**C.3.1 Added Constraints in 4.2.2**

<span id="page-81-4"></span>**C.3.2 Changed Constraints in 4.2.2**

<span id="page-81-5"></span>**C.3.3 Deleted Constraints in 4.2.2**

<span id="page-81-6"></span>**C.3.4 Added Traceables in 4.2.2**

<span id="page-81-7"></span>**C.3.5 Changed Traceables in 4.2.2**

<span id="page-81-8"></span>**C.3.6 Deleted Traceables in 4.2.2**

<span id="page-81-2"></span>**C.3 Change History for AUTOSAR R4.2.2 against R4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

none

none

none

none

none

none

none

none

82 of 84

<span id="page-82-0"></span>**C.4 Change History for AUTOSAR R4.3.0 against R4.2.2**

<span id="page-82-7"></span>**C.5 Change History for AUTOSAR R4.3.1 against R4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat

<span id="page-82-1"></span>**C.4.1 Added Constraints in 4.3.0**

<span id="page-82-2"></span>**C.4.2 Changed Constraints in 4.3.0**

<span id="page-82-3"></span>**C.4.3 Deleted Constraints in 4.3.0**

<span id="page-82-4"></span>**C.4.4 Added Traceables in 4.3.0**

<span id="page-82-5"></span>**C.4.5 Changed Traceables in 4.3.0**

<span id="page-82-6"></span>**C.4.6 Deleted Traceables in 4.3.0**

<span id="page-82-8"></span>**C.5.1 Added Constraints in 4.3.1**

<span id="page-82-9"></span>**C.5.2 Changed Constraints in 4.3.1**

none

none

none

none

none

none

none

none

83 of 84

<span id="page-83-0"></span>**C.5.3 Deleted Constraints in 4.3.1**

<span id="page-83-1"></span>**C.5.4 Added Traceables in 4.3.1**

<span id="page-83-2"></span>**C.5.5 Changed Traceables in 4.3.1**

<span id="page-83-3"></span>**C.5.6 Deleted Traceables in 4.3.1**

none

none

none

none

84 of 84

— AUTOSAR CONFIDENTIAL —

Document ID 606: AUTOSAR\_TPS\_FeatureModelExchangeFormat