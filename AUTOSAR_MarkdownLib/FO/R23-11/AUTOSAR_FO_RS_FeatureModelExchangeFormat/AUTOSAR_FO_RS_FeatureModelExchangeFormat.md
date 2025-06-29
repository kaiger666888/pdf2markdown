Exchange Format Requirements

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

published

• Document moved to Foundation

• Changed Document Status from Final to

**Document Title** AUTOSAR Feature Model

**Document Change History**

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

**Document Identification No** 605

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

Requirements

4

Administration • Initial release

2 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

• Editorial changes

• Editorial changes

• Editorial changes

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

Requirements

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Requirements

[1 Introduction](#page-5-0) 6

[2 Use Cases](#page-6-0) 7

[3 Requirements](#page-12-0) 13

[A Glossary](#page-17-0) 18

[B Change History](#page-21-0) 22

[R22-11](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [B.1.1 Added Requirements in R22-11](#page-21-2) . . . . . . . . . . . . . . . . . 22 [B.1.2 Changed Requirements in R22-11](#page-21-3) . . . . . . . . . . . . . . . . 22 [B.1.3 Deleted Requirements in R22-11](#page-21-4) . . . . . . . . . . . . . . . . . 22

[R23-11](#page-21-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [B.2.1 Added Requirements in R23-11](#page-21-6) . . . . . . . . . . . . . . . . . 22 [B.2.2 Changed Requirements in R23-11](#page-21-7) . . . . . . . . . . . . . . . . 22 [B.2.3 Deleted Requirements in R23-11](#page-21-8) . . . . . . . . . . . . . . . . . 22

[B.1 Change History of this document according to AUTOSAR Release](#page-21-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-21-5)

4 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

[1.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Requirements Tracing](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Requirements

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-4-1"></span>[2] Software Process Engineering Meta-Model Specification

5 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

Requirements

<span id="page-5-0"></span>**1 Introduction**

([\[1\]](#page-4-0)).

Traceability ([\[1\]](#page-4-0)).

the fulfillments of these.

<span id="page-5-1"></span>**1.1 Document Conventions**

<span id="page-5-2"></span>**1.2 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-5-6"></span><span id="page-5-5"></span><span id="page-5-4"></span>**[UC\_FMDT\_00004]** Restrictions for Features [\[RS\\_FMDT\\_00008\]](#page-13-2) **[UC\_FMDT\_00005]** Complex Restrictions for Features [\[RS\\_FMDT\\_00008\]](#page-13-2) **[UC\_FMDT\_00006]** Relations among Features [\[RS\\_FMDT\\_00008\]](#page-13-2) **[UC\_FMDT\_00007]** Attributes for Features [\[RS\\_FMDT\\_00009\]](#page-14-0)

<span id="page-5-17"></span>**[UC\_FMDT\_00009]** Feature Models are optional [\[RS\\_FMDT\\_00014\]](#page-15-1)

<span id="page-5-11"></span><span id="page-5-10"></span>**[UC\_FMDT\_00011]** Exchange of Feature Configurations [\[RS\\_FMDT\\_00003\]](#page-12-3) **[UC\_FMDT\_00012]** Documentation for Features [\[RS\\_FMDT\\_00004\]](#page-12-4) **[UC\_FMDT\_00013]** Multiplicity of Features [\[RS\\_FMDT\\_00007\]](#page-13-3)

<span id="page-5-15"></span><span id="page-5-13"></span>**[UC\_FMDT\_00008]** Distributed development of Feature Models

<span id="page-5-7"></span>**[UC\_FMDT\_00010]** Define a Feature Configuration for a concrete product

<span id="page-5-14"></span><span id="page-5-12"></span>**[UC\_FMDT\_00014]** Link Feature Modeling and Variant Handling

Development

<span id="page-5-16"></span>**[UC\_FMDT\_00015]** Cooperative Feature Model

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The following table references the uses cases specified in *this document* and links to

[\[RS\\_FMDT\\_00013\]](#page-15-0)

[\[RS\\_FMDT\\_00013\]](#page-15-0)

[\[RS\\_FMDT\\_00003\]](#page-12-3)

[\[RS\\_FMDT\\_00010\]](#page-14-3)

[\[RS\\_FMDT\\_00011\]](#page-14-1) [\[RS\\_FMDT\\_00012\]](#page-14-2)

[\[RS\\_FMDT\\_00011\]](#page-14-1) [\[RS\\_FMDT\\_00012\]](#page-14-2)

<span id="page-5-8"></span>**[UC\_FMDT\_00001]** Overall Workflow [\[RS\\_FMDT\\_00001\]](#page-12-1) [\[RS\\_FMDT\\_00002\]](#page-12-2)

<span id="page-5-9"></span>**[UC\_FMDT\_00002]** Exchange of Feature Models [\[RS\\_FMDT\\_00001\]](#page-12-1) [\[RS\\_FMDT\\_00002\]](#page-12-2)

<span id="page-5-3"></span>**[UC\_FMDT\_00003]** Characteristics of Features [\[RS\\_FMDT\\_00005\]](#page-13-0) [\[RS\\_FMDT\\_00006\]](#page-13-1)

<span id="page-5-18"></span>**[UC\_FMDT\_00016]** BindingTimes for Features [\[RS\\_FMDT\\_00015\]](#page-15-2) [\[RS\\_FMDT\\_00016\]](#page-16-0)

**Table 1.1: RequirementsTracing**

6 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

Requirements

**[UC\_FMDT\_00001] Overall Workflow** dAn OEM develops an AUTOSAR model and a feature model with toolset A. Then both models are passed to the supplier for completion. The supplier then enhances the work with toolset B and passes it back to the OEM. The OEM then re-imports the AUTOSAR model. This may happen several times

Different engineering domains use different feature modeling tools for variant management because specific tools better cover the individual needs; hence toolsets A and B

At several synchronization points during development, not only the solutions but also

**[UC\_FMDT\_00002] Exchange of Feature Models** dAn OEM develops an AUTOSAR model and a feature model. The feature model is actually maintained in an external tool. This may be because the OEMs toolchain does not include a variant management tool that directly supports the AUTOSAR feature model, or because corporate standards call for a specific tool that does not have native support for the AUTOSAR

**[UC\_FMDT\_00003] Characteristics of Features** dA Feature Model developer wants

follows: a feature may only be included into a product if its parent feature is also

• A feature is mandatory for a product. For example, a car must have a steering wheel. It should be noted that (in accordance with the hierarchical structure) this does not mean that the feature is present in every product. A mandatory feature is only (but then, always) included in a product if its parent feature is included

• A feature is optional, that is, it may or may not be present in a product. For

• Two or more features are marked as alternative: exactly one of them must be present in a product. For example, a car may have either a diesel or a gasoline

<span id="page-6-1"></span><sup>1</sup>The hierarchy in question is actually a tree structure, meaning that each element (except the topmost

7 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

there. For example, if a car has a radio, speakers are also mandatory.

Note: the feature model is not changed by the supplier in this use case.c*()*

• For clarity, feature models have a hierarchical structure[1](#page-6-1)

example, a radio or a sunroof is an optional feature.

<span id="page-6-0"></span>**2 Use Cases**

during development cycles.

are expected to be different.

feature model format.

engine.

one) has exactly one parent.

the feature descriptions need to be integrated.c*()*

to express certain characteristics of features:

included in the product.

Requirements

AUTOSAR FO R23-11

, which is interpreted as

-

-

 

 

 

• Two or more features are marked as *multipleFeatures*: at least one of them must be present (the lower limit is not zero because this is already covered by optional

**[UC\_FMDT\_00004] Restrictions for Features** dSometimes, a hierarchy is not suffi-

For example, there are features that are country specific, such as the location of the steering wheel or the default setting of the speedometer. However, it is not desirable to make "country x" a high level feature and arrange all other features below that feature,

Instead, it is easier to position the feature "country x" at an appropriate place in the

An example for a feature model with country-specific restrictions is shown in Figure [2.1.](#page-7-0)

feature tree, and refer to that feature from any location in the feature tree.c*()*

,
-. /#%

,
-. <sup>01</sup>

,
-. 0

,
-. 23\$ ,
-. 4&')\$

,
-. 56)

,
-. )

<span id="page-7-0"></span>**Figure 2.1: Example for Restrictions**

**[UC\_FMDT\_00005] Complex Restrictions for Features** dA feature may be dependent on several other features. That is, it is only included in a product if all those other features are also included in the product. This cannot be expressed with the hierarchy

8 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

features). It is possible to select several features.

cient to express all constraints on a feature model.

because this would lead to unnecessary repetition.

!"#\$%

\$&#' ()

proposed in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3).

More complex types of restrictions may also apply.c*()*

\*!\$ \*&+%

 

c*()*

Requirements

6789:;7<

=>?@A:BC<

For example, Use Case [\[UC\\_FMDT\\_00004\]](#page-5-4) could use more complex formulas of the

**[UC\_FMDT\_00006] Relations among Features** dSimilar to Use Cases [\[UC\\_FMDT\\_00004\]](#page-5-4) and [\[UC\\_FMDT\\_00005\]](#page-5-5), a feature model needs to express relations between feature where feature A requires or excludes the feature B.

This could also be expressed by putting a restriction (see Use Cases [\[UC\\_FMDT\\_00004\]](#page-5-4) and [\[UC\\_FMDT\\_00005\]](#page-5-5)) to feature B, but sometimes it is not possible to make such a change to feature B because its feature model cannot

Furthermore, relations are often easier to understand or use than restrictions because

Figure [2.2](#page-8-0) shows a feature model that follows the example in Figure [2.1](#page-7-0) in Use Case [\[UC\\_FMDT\\_00004\]](#page-5-4), but uses relations instead of restrictions. Note that the relations start at the country related features (*Germany*, *UK*, *US*), while the restrictions in the previous model are located at the *Steering Wheel* and *Speedometer* default

,
-. /#%

,
-. 5

be changed. This may be because feature B is "owned" by a different party.

Hence, feature A must be able to express its relationship with feature B.c*()*

they are simple keywords with a list of features, and not formulas.

-

\$&#' ()

!"#\$%

 

 

\*!\$ \*&+%

,
-. 01\$

,
-. 2&')\$

,
-. 34)

,
-. )

<span id="page-8-0"></span>**Figure 2.2: Example for Relations**

9 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

form

features.

(*Germany* or *US*) and not *UK UK* and not (*Germany* or *US*)

(*UK* or *US*) and not *Germany Germany* or not (*UK* or *US*)

Requirements

Other examples for relations are *recommended for*, *discouraged for* and *impacts*.

corresponding device may use.

c*()*

model.

the bus. This would yield the restriction

comes with its own feature model.

feature models that work together.c*()*

oped independent of feature modeling.c*()*

defined by the feature model.

the same company, or different companies altogether.

**[UC\_FMDT\_00007] Attributes for Features** dA feature modeler wants to supply additional information to a feature, for example the maximum amount of bandwidth that the

Such information is useful if there are several options (*multipleFeatures* as in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3)) where each feature corresponds to a separate device, but the total bandwidth that is available for these devices is limited by the characteristics of

(child1.bandwidth + child2.bandwidth + child3.bandwidth) < maximumBandwidth

**[UC\_FMDT\_00008] Distributed development of Feature Models** dA feature model is developed by different entities. These entities may be different departments within

For example, an AUTOSAR software model (created by an OEM) that already has a feature model is integrated with another software model (created by a supplier) that

As another example, consider two independent AUTOSAR software components, each of which comes with its own feature model. They must be integrated into a large AUTOSAR model which describes the whole system, and also contains its own feature

These examples are handled best if every party is able to edit and write their own file. The overall feature model is distributed over several files, or split into several different

**[UC\_FMDT\_00009] Feature Models are optional** dOEM A develops an AUTOSAR model with the help of feature models, and wants to include software components that are supplied by supplier B. However, B does not use feature modeling (or uses feature

This does not preclude the use of AUTOSAR variant handling, which has been devel-

**[UC\_FMDT\_00010] Define a Feature Configuration for a concrete product** dA feature model describes the features a product line and their interdependencies. Some of these features may be selectable. In contrast, a concrete product is described by a set of selected features. This set of selected features must satisfy the various constraints

10 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

modeling but does not share its feature model for IP or contract reasons).

Requirements

To define the features of a concrete product, an OEM (or supplier) selects the subset of the features of the feature model. Furthermore, it must be checked that the feature selection adheres to the various constraints (see especially Use Cases [\[UC\\_FMDT\\_00003\]](#page-5-3), [\[UC\\_FMDT\\_00004\]](#page-5-4), [\[UC\\_FMDT\\_00005\]](#page-5-5)

This is repeated for every applicable product within the product line. That is, there can

**[UC\_FMDT\_00011] Exchange of Feature Configurations** dAn OEM defines a feature model for a product line, and then selects a number of feature configurations that define individual products as outlined in Use Case [\[UC\\_FMDT\\_00010\]](#page-5-7). Together with the feature model, these feature configurations are handed to a supplier to ensure that the concrete software works for the intended products (i.e., feature configurations).c*()*

**[UC\_FMDT\_00012] Documentation for Features** dExperience has shown that it is a time consuming process to define the structure of a feature model (that is, which features are there, what is their hierarchical structure, what are their characteristics), establish relations between features and define which features are implemented by

This is especially true if a feature model is created for a software product line which already exists. Typically, several people from different departments are involved in such

Hence, the decisions that helped shaping the final version – the why? – of the feature

**[UC\_FMDT\_00013]Multiplicity of Features** dFeatures that are characterized as *multipleFeatures* in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3) may supply a multiplicity constraint. This constraint restricts the number of features that may be included in a feature configura-

For example, there may be 5 *multipleFeatures* features, but any feature configuration must include at least 2 and at most 4 such features. For example, a control panel may

**[UC\_FMDT\_00014] Link Feature Modeling and Variant Handling** dAfter creating a feature model, the developer needs to establish a link between the feature model and

The relationship between features and variation points is not a one-to-one relationship. For example, one feature may influence several variation points, or one variation point

11 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

contain a number of switches, but there is space for at most four switches.c*()*

the variation points in the corresponding AUTOSAR model.

may be influenced by more than one feature.c*()*

and [\[UC\\_FMDT\\_00006\]](#page-5-6)) as defined in the feature model.

be multiple feature configurations.c*()*

which system constants.

model need to be documented.c*()*

a task.

tion.

Requirements

**[UC\_FMDT\_00015] Cooperative Feature Model Development** dAn OEM creates a feature model, exports it to an AUTOSAR feature model and transfers this model to a supplier. The supplier changes this model and hands it back to the OEM. The OEM

**[UC\_FMDT\_00016] BindingTimes for Features** dA developer restricts the possible binding times for the implementation of a feature, for example to define that a feature should at least be implemented as *PreCompileTime*. This is described in the feature

Furthermore, there are two feature selections that are targeted at different customers: one customers wants a *PreCompileTime* implementation, and the other customer

12 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

wants a *PostBuild* solution. This is described in the feature selection.c*()*

then imports this model.c*()*

model.

Requirements

A *Feature Model Exchange Format* should be able to express the basic functionality of a product line in terms of a set of related products which could

<span id="page-12-0"></span>**3 Requirements**

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-12-1"></span>**[RS\_FMDT\_00001] Support Product Lines** d

–

–

c*[\(UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002\)](#page-5-9)*

<span id="page-12-3"></span>**[RS\_FMDT\_00003] Feature Selection** d

–

c*[\(UC\\_FMDT\\_00010,](#page-5-7) [UC\\_FMDT\\_00011\)](#page-5-10)*

feature.

*Use Case:* [\[UC\\_FMDT\\_00012\]](#page-5-11) *Dependencies:* [\[RS\\_FMDT\\_00003\]](#page-12-3)

<span id="page-12-2"></span>**[RS\_FMDT\_00002] Features** d

c*[\(UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002\)](#page-5-9)*

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

*Use Case:* [\[UC\\_FMDT\\_00010\]](#page-5-7),[\[UC\\_FMDT\\_00011\]](#page-5-10)

<span id="page-12-4"></span>**[RS\_FMDT\_00004] Features should have names** d

have identical or shared features.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to express the basic functionality of a product in terms of features.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide a feature selection

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to name and describe a

5

13 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

mechanism that defines the feature set of a concrete product.

Requirements

4

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to decompose a feature into

*Description:* Subfeatures should have different characteristics, for example "Mandatory",

Features should be able to express a multiplicity. This is only relevant for the *multipleFeatures* type composition mentioned in Use Case [\[UC\\_FMDT\\_00013\]](#page-5-12).

Mandatory, optional and alternative features do not have multiplicities.

*Description:* Features should be able to express different relationship w.r.t. to other features,

5

14 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

such as "required", "excluded", and "impacted".

*Supporting Material:*

c*[\(UC\\_FMDT\\_00012\)](#page-5-11)*

*Rationale:* –

c*[\(UC\\_FMDT\\_00003\)](#page-5-3)*

*Rationale:* –

c*[\(UC\\_FMDT\\_00003\)](#page-5-3)*

*Rationale:* –

c*[\(UC\\_FMDT\\_00013\)](#page-5-12)*

*Rationale:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

–

*Use Case:* [\[UC\\_FMDT\\_00003\]](#page-5-3) *Dependencies:* [\[RS\\_FMDT\\_00003\]](#page-12-3)

–

*Use Case:* [\[UC\\_FMDT\\_00003\]](#page-5-3)

–

*Use Case:* [\[UC\\_FMDT\\_00013\]](#page-5-12)

–

<span id="page-13-0"></span>**[RS\_FMDT\_00005] Feature Decomposition** d

subfeatures.

<span id="page-13-1"></span>**[RS\_FMDT\_00006] Characteristics of Subfeatures** d

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00005\]](#page-13-0)

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00007\]](#page-13-3)

<span id="page-13-2"></span>**[RS\_FMDT\_00008] Relationships between features** d

<span id="page-13-3"></span>**[RS\_FMDT\_00007] Multiplicity of Features** d

"Optional", and "Alternative".

Requirements

4

*Use Case:* [\[UC\\_FMDT\\_00004\]](#page-5-4),[\[UC\\_FMDT\\_00005\]](#page-5-5),[\[UC\\_FMDT\\_00006\]](#page-5-6)

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00005\]](#page-13-0)

<span id="page-14-0"></span>**[RS\_FMDT\_00009] Attributes for features** d

c*[\(UC\\_FMDT\\_00004,](#page-5-4) [UC\\_FMDT\\_00005,](#page-5-5) [UC\\_FMDT\\_00006\)](#page-5-6)*

*Description:* Feature should be able to have various attributes.

<span id="page-14-3"></span>**[RS\_FMDT\_00010] Integration with AUTOSAR variant handling** d

AUTOSAR solution for variant handling.

<span id="page-14-1"></span>**[RS\_FMDT\_00011] Feature Model should be splitable** d

<span id="page-14-2"></span>**[RS\_FMDT\_00012] Distributed maintenance of Feature Models** d

maintenance between different parties.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide means to distribute

5

15 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Use Case:* [\[UC\\_FMDT\\_00008\]](#page-5-15),[\[UC\\_FMDT\\_00015\]](#page-5-16)

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be integrated with the existing

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide means to be able to be split the feature model into several different ARXML files.

–

*Use Case:* [\[UC\\_FMDT\\_00007\]](#page-5-13) *Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2)

–

*Use Case:* [\[UC\\_FMDT\\_00014\]](#page-5-14)

–

–

c*[\(UC\\_FMDT\\_00008,](#page-5-15) [UC\\_FMDT\\_00015\)](#page-5-16)*

*Supporting Material:*

*Supporting Material:*

*Rationale:* –

c*[\(UC\\_FMDT\\_00007\)](#page-5-13)*

*Rationale:* –

*Dependencies:* –

c*[\(UC\\_FMDT\\_00014\)](#page-5-14)*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Supporting Material:*

*Supporting Material:*

Requirements

4

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to be integrated into the

The usage of the *Feature Model Exchange Format* is optional in the scope of an AUTOSAR-compliant development cycle. This is similar to AUTOSAR variant handling; an AUTOSAR model that does not use variant handling is still

A feature may define an intended binding time that documents the binding time for the implementation of this feature. This attribute should be regarded as a

16 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Use Case:* [\[UC\\_FMDT\\_00008\]](#page-5-15),[\[UC\\_FMDT\\_00015\]](#page-5-16)

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

<span id="page-15-1"></span>**[RS\_FMDT\_00014] Feature Models are optional** d

a valid model.

<span id="page-15-2"></span>**[RS\_FMDT\_00015] Features may Specify Binding Times** d

<span id="page-15-0"></span>**[RS\_FMDT\_00013] Integration in AUTOSAR Methodology** d

overall AUTOSAR Methodology.

–

–

*Use Case:* [\[UC\\_FMDT\\_00009\]](#page-5-17)

–

hint.

*Use Case:* [\[UC\\_FMDT\\_00016\]](#page-5-18)

–

c*[\(UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002\)](#page-5-9)*

c*[\(UC\\_FMDT\\_00008,](#page-5-15) [UC\\_FMDT\\_00015\)](#page-5-16)*

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(UC\\_FMDT\\_00009\)](#page-5-17)*

*Rationale:* –

*Dependencies:* –

c*[\(UC\\_FMDT\\_00016\)](#page-5-18)*

*Supporting Material:*

Requirements

<span id="page-16-0"></span>**[RS\_FMDT\_00016] Feature Selections may Specify Binding Times** d

regarded as a hint.

A feature selection may define a selected binding time that further refines the intended binding time from [\[RS\\_FMDT\\_00015\]](#page-15-2). This attribute should be

17 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c*[\(UC\\_FMDT\\_00016\)](#page-5-18)*

*Use Case:* [\[UC\\_FMDT\\_00016\]](#page-5-18)

–

Requirements

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[2\]](#page-4-1)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

18 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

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

<span id="page-17-0"></span>**A Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

Requirements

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

19 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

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

Requirements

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

20 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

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

Requirements

This is implemented by vh.LatestBindingtime at the related properties.

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

21 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

Requirements

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-21-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

<span id="page-21-5"></span>**B.2 Change History of this document according to AUTOSAR Re-**

22 of 22 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

specification items do not appear as hyperlinks in the document.

<span id="page-21-0"></span>**B Change History**

**lease R22-11**

none

none

none

none

none

none

<span id="page-21-2"></span>**B.1.1 Added Requirements in R22-11**

<span id="page-21-3"></span>**B.1.2 Changed Requirements in R22-11**

<span id="page-21-4"></span>**B.1.3 Deleted Requirements in R22-11**

<span id="page-21-6"></span>**B.2.1 Added Requirements in R23-11**

<span id="page-21-7"></span>**B.2.2 Changed Requirements in R23-11**

<span id="page-21-8"></span>**B.2.3 Deleted Requirements in R23-11**

**lease R23-11**

Requirements