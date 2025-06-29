Exchange Format Requirements

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

published

• Document moved to Foundation

• Changed Document Status from Final to

**Document Title** AUTOSAR Feature Model

**Document Change History**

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

**Document Identification No** 605

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

Requirements

4

Administration • Initial release

2 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

Requirements

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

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

[A Change History](#page-18-0) 19

[R22-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Requirements in R22-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Requirements in R22-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Requirements in R22-11](#page-18-4) . . . . . . . . . . . . . . . . . 19

[R23-11](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.2.1 Added Requirements in R23-11](#page-18-6) . . . . . . . . . . . . . . . . . 19 [A.2.2 Changed Requirements in R23-11](#page-18-7) . . . . . . . . . . . . . . . . 19 [A.2.3 Deleted Requirements in R23-11](#page-18-8) . . . . . . . . . . . . . . . . . 19

[R24-11](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.3.1 Added Requirements in R24-11](#page-19-1) . . . . . . . . . . . . . . . . . 20 [A.3.2 Changed Requirements in R24-11](#page-19-2) . . . . . . . . . . . . . . . . 20 [A.3.3 Deleted Requirements in R24-11](#page-19-3) . . . . . . . . . . . . . . . . . 20

[A.1 Change History of this document according to AUTOSAR Release](#page-18-1)

[A.2 Change History of this document according to AUTOSAR Release](#page-18-5)

[A.3 Change History of this document according to AUTOSAR Release](#page-19-0)

4 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

[1.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Requirements Tracing](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Requirements

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

Requirements

<span id="page-5-0"></span>**1 Introduction**

([\[1\]](#page-4-0)).

Traceability ([\[1\]](#page-4-0)).

the fulfillments of these.

<span id="page-5-1"></span>**1.1 Document Conventions**

<span id="page-5-2"></span>**1.2 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-5-6"></span><span id="page-5-5"></span><span id="page-5-4"></span>**[UC\_FMDT\_00004]** Restrictions for Features [\[RS\\_FMDT\\_00008\]](#page-14-0) **[UC\_FMDT\_00005]** Complex Restrictions for Features [\[RS\\_FMDT\\_00008\]](#page-14-0) **[UC\_FMDT\_00006]** Relations among Features [\[RS\\_FMDT\\_00008\]](#page-14-0) **[UC\_FMDT\_00007]** Attributes for Features [\[RS\\_FMDT\\_00009\]](#page-14-1)

<span id="page-5-17"></span>**[UC\_FMDT\_00009]** Feature Models are optional [\[RS\\_FMDT\\_00014\]](#page-16-1)

<span id="page-5-11"></span><span id="page-5-10"></span>**[UC\_FMDT\_00011]** Exchange of Feature Configurations [\[RS\\_FMDT\\_00003\]](#page-12-3) **[UC\_FMDT\_00012]** Documentation for Features [\[RS\\_FMDT\\_00004\]](#page-13-2) **[UC\_FMDT\_00013]** Multiplicity of Features [\[RS\\_FMDT\\_00007\]](#page-14-2)

<span id="page-5-15"></span><span id="page-5-13"></span>**[UC\_FMDT\_00008]** Distributed development of Feature Models

<span id="page-5-7"></span>**[UC\_FMDT\_00010]** Define a Feature Configuration for a concrete product

<span id="page-5-14"></span><span id="page-5-12"></span>**[UC\_FMDT\_00014]** Link Feature Modeling and Variant Handling

Development

<span id="page-5-16"></span>**[UC\_FMDT\_00015]** Cooperative Feature Model

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The following table references the uses cases specified in *this document* and links to

[\[RS\\_FMDT\\_00013\]](#page-16-0)

[\[RS\\_FMDT\\_00013\]](#page-16-0)

[\[RS\\_FMDT\\_00003\]](#page-12-3)

[\[RS\\_FMDT\\_00010\]](#page-15-2)

[\[RS\\_FMDT\\_00011\]](#page-15-0) [\[RS\\_FMDT\\_00012\]](#page-15-1)

[\[RS\\_FMDT\\_00011\]](#page-15-0) [\[RS\\_FMDT\\_00012\]](#page-15-1)

<span id="page-5-8"></span>**[UC\_FMDT\_00001]** Overall Workflow [\[RS\\_FMDT\\_00001\]](#page-12-1) [\[RS\\_FMDT\\_00002\]](#page-12-2)

<span id="page-5-9"></span>**[UC\_FMDT\_00002]** Exchange of Feature Models [\[RS\\_FMDT\\_00001\]](#page-12-1) [\[RS\\_FMDT\\_00002\]](#page-12-2)

<span id="page-5-3"></span>**[UC\_FMDT\_00003]** Characteristics of Features [\[RS\\_FMDT\\_00005\]](#page-13-0) [\[RS\\_FMDT\\_00006\]](#page-13-1)

<span id="page-5-18"></span>**[UC\_FMDT\_00016]** BindingTimes for Features [\[RS\\_FMDT\\_00015\]](#page-16-2) [\[RS\\_FMDT\\_00016\]](#page-17-0)

**Table 1.1: Requirements Tracing**

6 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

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

7 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

there. For example, if a car has a radio, speakers are also mandatory.

Note: the feature model is not changed by the supplier in this use case.c

• For clarity, feature models have a hierarchical structure[1](#page-6-1)

example, a radio or a sunroof is an optional feature.

<span id="page-6-0"></span>**2 Use Cases**

during development cycles.

are expected to be different.

feature model format.

engine.

one) has exactly one parent.

the feature descriptions need to be integrated.c

to express certain characteristics of features:

included in the product.

Requirements

AUTOSAR FO R24-11

, which is interpreted as

-

-

 

 

 

• Two or more features are marked as *multipleFeatures*: at least one of them must be present (the lower limit is not zero because this is already covered by optional

**[UC\_FMDT\_00004] Restrictions for Features** dSometimes, a hierarchy is not suffi-

For example, there are features that are country specific, such as the location of the steering wheel or the default setting of the speedometer. However, it is not desirable to make "country x" a high level feature and arrange all other features below that feature,

Instead, it is easier to position the feature "country x" at an appropriate place in the

An example for a feature model with country-specific restrictions is shown in Figure [2.1.](#page-7-0)

feature tree, and refer to that feature from any location in the feature tree.c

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

8 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

features). It is possible to select several features.

cient to express all constraints on a feature model.

because this would lead to unnecessary repetition.

!"#\$%

\$&#' ()

proposed in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3).

More complex types of restrictions may also apply.c

\*!\$ \*&+%

 

c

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

Hence, feature A must be able to express its relationship with feature B.c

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

9 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

form

features.

(*Germany* or *US*) and not *UK UK* and not (*Germany* or *US*)

(*UK* or *US*) and not *Germany Germany* or not (*UK* or *US*)

Requirements

Other examples for relations are *recommended for*, *discouraged for* and *impacts*.

the corresponding device may use.

the bus. This would yield the restriction

comes with its own feature model.

feature models that work together.c

oped independent of feature modeling.c

defined by the feature model.

the same company, or different companies altogether.

c

model.

**[UC\_FMDT\_00007] Attributes for Features** dA feature modeler wants to supply additional information to a feature, for example the maximum amount of bandwidth that

Such information is useful if there are several options (*multipleFeatures* as in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3)) where each feature corresponds to a separate device, but the total bandwidth that is available for these devices is limited by the characteristics of

(child1.bandwidth + child2.bandwidth + child3.bandwidth) < maximumBandwidth

**[UC\_FMDT\_00008] Distributed development of Feature Models** dA feature model is developed by different entities. These entities may be different departments within

For example, an AUTOSAR software model (created by an OEM) that already has a feature model is integrated with another software model (created by a supplier) that

As another example, consider two independent AUTOSAR software components, each of which comes with its own feature model. They must be integrated into a large AUTOSAR model which describes the whole system, and also contains its own feature

These examples are handled best if every party is able to edit and write their own file. The overall feature model is distributed over several files, or split into several different

**[UC\_FMDT\_00009] Feature Models are optional** dOEM A develops an AUTOSAR model with the help of feature models, and wants to include software components that are supplied by supplier B. However, B does not use feature modeling (or uses feature

This does not preclude the use of AUTOSAR variant handling, which has been devel-

**[UC\_FMDT\_00010] Define a Feature Configuration for a concrete product** dA feature model describes the features a product line and their interdependencies. Some of these features may be selectable. In contrast, a concrete product is described by a set of selected features. This set of selected features must satisfy the various constraints

10 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

modeling but does not share its feature model for IP or contract reasons).

Requirements

To define the features of a concrete product, an OEM (or supplier) selects the subset of the features of the feature model. Furthermore, it must be checked that the feature selection adheres to the various constraints (see especially Use Cases [\[UC\\_FMDT\\_00003\]](#page-5-3), [\[UC\\_FMDT\\_00004\]](#page-5-4), [\[UC\\_FMDT\\_00005\]](#page-5-5)

This is repeated for every applicable product within the product line. That is, there can

**[UC\_FMDT\_00011] Exchange of Feature Configurations** dAn OEM defines a feature model for a product line, and then selects a number of feature configurations that define individual products as outlined in Use Case [\[UC\\_FMDT\\_00010\]](#page-5-7). Together with the feature model, these feature configurations are handed to a supplier to ensure that the

**[UC\_FMDT\_00012] Documentation for Features** dExperience has shown that it is a time consuming process to define the structure of a feature model (that is, which features are there, what is their hierarchical structure, what are their characteristics), establish relations between features and define which features are implemented by

This is especially true if a feature model is created for a software product line which already exists. Typically, several people from different departments are involved in such

Hence, the decisions that helped shaping the final version – the why? – of the feature

**[UC\_FMDT\_00013] Multiplicity of Features** dFeatures that are characterized as *multipleFeatures* in Use Case [\[UC\\_FMDT\\_00003\]](#page-5-3) may supply a multiplicity constraint. This constraint restricts the number of features that may be included in a feature con-

For example, there may be 5 *multipleFeatures* features, but any feature configuration must include at least 2 and at most 4 such features. For example, a control panel may

**[UC\_FMDT\_00014] Link Feature Modeling and Variant Handling** dAfter creating a feature model, the developer needs to establish a link between the feature model and

The relationship between features and variation points is not a one-to-one relationship. For example, one feature may influence several variation points, or one variation point

**[UC\_FMDT\_00015] Cooperative Feature Model Development** dAn OEM creates a feature model, exports it to an AUTOSAR feature model and transfers this model to a

11 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

contain a number of switches, but there is space for at most four switches.c

the variation points in the corresponding AUTOSAR model.

may be influenced by more than one feature.c

concrete software works for the intended products (i.e., feature configurations).c

and [\[UC\\_FMDT\\_00006\]](#page-5-6)) as defined in the feature model.

be multiple feature configurations.c

which system constants.

model need to be documented.c

a task.

figuration.

Requirements

supplier. The supplier changes this model and hands it back to the OEM. The OEM

**[UC\_FMDT\_00016] BindingTimes for Features** dA developer restricts the possible binding times for the implementation of a feature, for example to define that a feature should at least be implemented as *PreCompileTime*. This is described in the feature

Furthermore, there are two feature selections that are targeted at different customers: one customers wants a *PreCompileTime* implementation, and the other customer

12 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

wants a *PostBuild* solution. This is described in the feature selection.c

then imports this model.c

model.

Requirements

<span id="page-12-0"></span>**3 Requirements**

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-12-1"></span>**[RS\_FMDT\_00001] Support Product Lines**

*Upstream requirements:* [UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002](#page-5-9)

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

*Upstream requirements:* [UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002](#page-5-9)

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

*Upstream requirements:* [UC\\_FMDT\\_00010,](#page-5-7) [UC\\_FMDT\\_00011](#page-5-10)

*Use Case:* [\[UC\\_FMDT\\_00010\]](#page-5-7),[\[UC\\_FMDT\\_00011\]](#page-5-10)

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to express the basic functionality of a product in terms of features.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide a feature selection

mechanism that defines the feature set of a concrete product.

13 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

–

–

<span id="page-12-3"></span>**[RS\_FMDT\_00003] Feature Selection**

–

<span id="page-12-2"></span>**[RS\_FMDT\_00002] Features**

have identical or shared features.

A *Feature Model Exchange Format* should be able to express the basic functionality of a product line in terms of a set of related products which could

Requirements

<span id="page-13-2"></span>**[RS\_FMDT\_00004] Features should have names**

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to name and describe a

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to decompose a feature into

*Description:* Subfeatures should have different characteristics, for example "Mandatory",

14 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Upstream requirements:* [UC\\_FMDT\\_00012](#page-5-11)

feature.

<span id="page-13-0"></span>**[RS\_FMDT\_00005] Feature Decomposition**

subfeatures.

<span id="page-13-1"></span>**[RS\_FMDT\_00006] Characteristics of Subfeatures**

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00005\]](#page-13-0)

"Optional", and "Alternative".

*Upstream requirements:* [UC\\_FMDT\\_00003](#page-5-3)

*Use Case:* [\[UC\\_FMDT\\_00003\]](#page-5-3) *Dependencies:* [\[RS\\_FMDT\\_00003\]](#page-12-3)

–

*Upstream requirements:* [UC\\_FMDT\\_00003](#page-5-3)

*Use Case:* [\[UC\\_FMDT\\_00003\]](#page-5-3)

–

*Use Case:* [\[UC\\_FMDT\\_00012\]](#page-5-11) *Dependencies:* [\[RS\\_FMDT\\_00003\]](#page-12-3)

–

d

c

d

c

d

c

*Rationale:* –

*Rationale:* –

*Rationale:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

Requirements

Features should be able to express a multiplicity. This is only relevant for the *multipleFeatures* type composition mentioned in Use Case [\[UC\\_FMDT\\_00013\]](#page-5-12).

Mandatory, optional and alternative features do not have multiplicities.

<span id="page-14-2"></span>**[RS\_FMDT\_00007] Multiplicity of Features**

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00007\]](#page-14-2)

<span id="page-14-0"></span>**[RS\_FMDT\_00008] Relationships between features**

*Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2), [\[RS\\_FMDT\\_00005\]](#page-13-0)

*Description:* Feature should be able to have various attributes.

*Upstream requirements:* [UC\\_FMDT\\_00004,](#page-5-4) [UC\\_FMDT\\_00005,](#page-5-5) [UC\\_FMDT\\_00006](#page-5-6)

such as "required", "excluded", and "impacted".

*Use Case:* [\[UC\\_FMDT\\_00004\]](#page-5-4),[\[UC\\_FMDT\\_00005\]](#page-5-5),[\[UC\\_FMDT\\_00006\]](#page-5-6)

*Description:* Features should be able to express different relationship w.r.t. to other features,

15 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Upstream requirements:* [UC\\_FMDT\\_00013](#page-5-12)

*Use Case:* [\[UC\\_FMDT\\_00013\]](#page-5-12)

–

–

*Use Case:* [\[UC\\_FMDT\\_00007\]](#page-5-13) *Dependencies:* [\[RS\\_FMDT\\_00002\]](#page-12-2)

–

<span id="page-14-1"></span>**[RS\_FMDT\_00009] Attributes for features** *Upstream requirements:* [UC\\_FMDT\\_00007](#page-5-13)

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Rationale:* –

*Rationale:* –

*Supporting Material:*

*Supporting Material:*

Requirements

<span id="page-15-2"></span>**[RS\_FMDT\_00010] Integration with AUTOSAR variant handling**

AUTOSAR solution for variant handling.

<span id="page-15-0"></span>**[RS\_FMDT\_00011] Feature Model should be splitable** *Upstream requirements:* [UC\\_FMDT\\_00008,](#page-5-15) [UC\\_FMDT\\_00015](#page-5-16)

*Use Case:* [\[UC\\_FMDT\\_00008\]](#page-5-15),[\[UC\\_FMDT\\_00015\]](#page-5-16)

<span id="page-15-1"></span>**[RS\_FMDT\_00012] Distributed maintenance of Feature Models**

maintenance between different parties.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide means to distribute

16 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Upstream requirements:* [UC\\_FMDT\\_00008,](#page-5-15) [UC\\_FMDT\\_00015](#page-5-16)

*Use Case:* [\[UC\\_FMDT\\_00008\]](#page-5-15),[\[UC\\_FMDT\\_00015\]](#page-5-16)

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be integrated with the existing

*Description:* <sup>A</sup> *Feature Model Exchange Format* should provide means to be able to be split the feature model into several different ARXML files.

*Upstream requirements:* [UC\\_FMDT\\_00014](#page-5-14)

*Use Case:* [\[UC\\_FMDT\\_00014\]](#page-5-14)

–

–

–

d

c

d

c

d

c

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

Requirements

<span id="page-16-0"></span>**[RS\_FMDT\_00013] Integration in AUTOSAR Methodology**

overall AUTOSAR Methodology.

*Description:* <sup>A</sup> *Feature Model Exchange Format* should be able to be integrated into the

The usage of the *Feature Model Exchange Format* is optional in the scope of an AUTOSAR-compliant development cycle. This is similar to AUTOSAR variant handling; an AUTOSAR model that does not use variant handling is still

A feature may define an intended binding time that documents the binding time for the implementation of this feature. This attribute should be regarded as a

17 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Upstream requirements:* [UC\\_FMDT\\_00001,](#page-5-8) [UC\\_FMDT\\_00002](#page-5-9)

*Use Case:* [\[UC\\_FMDT\\_00001\]](#page-5-8),[\[UC\\_FMDT\\_00002\]](#page-5-9)

<span id="page-16-1"></span>**[RS\_FMDT\_00014] Feature Models are optional**

a valid model.

<span id="page-16-2"></span>**[RS\_FMDT\_00015] Features may Specify Binding Times**

–

*Upstream requirements:* [UC\\_FMDT\\_00009](#page-5-17)

*Use Case:* [\[UC\\_FMDT\\_00009\]](#page-5-17)

–

*Upstream requirements:* [UC\\_FMDT\\_00016](#page-5-18)

hint.

*Use Case:* [\[UC\\_FMDT\\_00016\]](#page-5-18)

–

d

c

d

c

d

c

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

Requirements

<span id="page-17-0"></span>**[RS\_FMDT\_00016] Feature Selections may Specify Binding Times**

A feature selection may define a selected binding time that further refines the intended binding time from [\[RS\\_FMDT\\_00015\]](#page-16-2). This attribute should be

18 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

*Upstream requirements:* [UC\\_FMDT\\_00016](#page-5-18)

*Use Case:* [\[UC\\_FMDT\\_00016\]](#page-5-18)

–

regarded as a hint.

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

Requirements

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-18-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

<span id="page-18-5"></span>**A.2 Change History of this document according to AUTOSAR Re-**

19 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

specification items do not appear as hyperlinks in the document.

<span id="page-18-0"></span>**A Change History**

**lease R22-11**

none

none

none

none

none

none

<span id="page-18-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-18-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-18-4"></span>**A.1.3 Deleted Requirements in R22-11**

<span id="page-18-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-18-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-18-8"></span>**A.2.3 Deleted Requirements in R23-11**

**lease R23-11**

Requirements

<span id="page-19-0"></span>**A.3 Change History of this document according to AUTOSAR Re-**

20 of 20 Document ID 605: AUTOSAR\_FO\_RS\_FeatureModelExchangeFormat

**lease R24-11**

none

none

none

<span id="page-19-1"></span>**A.3.1 Added Requirements in R24-11**

<span id="page-19-2"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-19-3"></span>**A.3.3 Deleted Requirements in R24-11**

Requirements