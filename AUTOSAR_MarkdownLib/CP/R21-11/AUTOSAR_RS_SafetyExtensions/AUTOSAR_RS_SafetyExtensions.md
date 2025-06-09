Changed Document Status from

Updated ISO 26262 references to the

• Changed Document Status from

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Initial release based on Concept

"'Safety Extensions"'

published to obsolete

• No content changes

Final to published

Editorial changes

latest version

**Document Title** Requirements on Safety

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** obsolete

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

**Document Identification No** 670

Extensions

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Use Case Tracing](#page-7-0) 8

[3 Requirements Tracing](#page-10-0) 11

[4 Requirements](#page-11-0) 12

[5 Supported Use Cases](#page-19-0) 20

3 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

[4.1 Safety Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Safety Integrity Level](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Safety Measures and Safety Mechanisms](#page-14-1) . . . . . . . . . . . . . . . . 15 [4.4 Traceability and Allocation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.5 Methodology and Usage](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Scope](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Guidelines](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

**References**

<http://www.iso.org>

<span id="page-3-2"></span>[3] Standardization Template

AUTOSAR\_RS\_Features

<span id="page-3-4"></span>[5] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-3-1"></span>[2] Specification of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions

<span id="page-3-3"></span>[4] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-3-0"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

4 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

This document collects the requirements on the Safety Aspects of AUTOSAR models

The main goal of the Safety Extensions is to enable the exchange of safety related information for an AUTOSAR system as part of the AUTOSAR templates. This will pave the ground for the necessary traceability of safety requirements to AUTOSAR elements, safety measures and AUTOSAR safety mechanisms. It will also ensure, that the appropriate Safety Integrity Levels for AUTOSAR elements are available during system design, realization and configuration and that they can be subject for constraint

In the context of this document, functional safety mechanisms are a concrete product part, such as memory protection. They are considered as specialization of functional safety measures, which also include process steps, like a review. This definition is

The requirements collected in this document will be satisfied by the AUTOSAR Speci-

5 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

inline with the definition given in ISO 26262-1 [\[1\]](#page-3-0) for these terms.

<span id="page-4-0"></span>**1 Introduction**

fication of Safety Extensions [\[2\]](#page-3-1).

and its incorporation into the AUTOSAR templates.

<span id="page-4-1"></span>**1.1 Scope**

checking.

<span id="page-5-0"></span>**1.2 Document Conventions**

([\[3\]](#page-3-2)).

Traceability ([\[3\]](#page-3-2)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-6-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

7 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

if it cannot be split up in further requirements.

<span id="page-7-0"></span>**2 Use Case Tracing**

ments.

Following table references the use cases specified in [5](#page-19-0) and links to the related require-

**Use Case Description Satisfied by**

distributed development of an AUTOSAR system

[\[UC\\_SAFEX\\_00002\]](#page-19-2) Manage Safety Requirements in AUTOSAR [\[RS\\_SAFEX\\_00001\]](#page-11-2)

[\[UC\\_SAFEX\\_00003\]](#page-19-3) ASIL constraint checking [\[RS\\_SAFEX\\_00008\]](#page-13-1)

8 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

[\[UC\\_SAFEX\\_00001\]](#page-19-1) Exchange of safety information in case of a

AUTOSAR CP R21-11

[\[RS\\_SAFEX\\_00001\]](#page-11-2) [\[RS\\_SAFEX\\_00002\]](#page-11-3) [\[RS\\_SAFEX\\_00003\]](#page-11-4) [\[RS\\_SAFEX\\_00004\]](#page-12-0) [\[RS\\_SAFEX\\_00005\]](#page-12-1) [\[RS\\_SAFEX\\_00006\]](#page-12-2) [\[RS\\_SAFEX\\_00007\]](#page-13-0) [\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00015\]](#page-14-4) [\[RS\\_SAFEX\\_00016\]](#page-15-0) [\[RS\\_SAFEX\\_00017\]](#page-15-1) [\[RS\\_SAFEX\\_00023\]](#page-15-2) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2)

[\[RS\\_SAFEX\\_00002\]](#page-11-3) [\[RS\\_SAFEX\\_00003\]](#page-11-4) [\[RS\\_SAFEX\\_00004\]](#page-12-0) [\[RS\\_SAFEX\\_00005\]](#page-12-1) [\[RS\\_SAFEX\\_00006\]](#page-12-2) [\[RS\\_SAFEX\\_00007\]](#page-13-0) [\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2)

[\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2)

**Use Case Description Satisfied by**

[\[UC\\_SAFEX\\_00005\]](#page-20-0) Provision of Safety documentation for an AUTOSAR system

[\[UC\\_SAFEX\\_00006\]](#page-20-1) Provision of appropriate safety mechanisms for an

9 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

AUTOSAR system

[\[UC\\_SAFEX\\_00004\]](#page-19-4) AUTOSAR SEooC development [\[RS\\_SAFEX\\_00001\]](#page-11-2)

AUTOSAR CP R21-11

[\[RS\\_SAFEX\\_00002\]](#page-11-3) [\[RS\\_SAFEX\\_00003\]](#page-11-4) [\[RS\\_SAFEX\\_00004\]](#page-12-0) [\[RS\\_SAFEX\\_00005\]](#page-12-1) [\[RS\\_SAFEX\\_00006\]](#page-12-2) [\[RS\\_SAFEX\\_00007\]](#page-13-0) [\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00015\]](#page-14-4) [\[RS\\_SAFEX\\_00016\]](#page-15-0) [\[RS\\_SAFEX\\_00017\]](#page-15-1) [\[RS\\_SAFEX\\_00023\]](#page-15-2) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2)

[\[RS\\_SAFEX\\_00001\]](#page-11-2) [\[RS\\_SAFEX\\_00002\]](#page-11-3) [\[RS\\_SAFEX\\_00003\]](#page-11-4) [\[RS\\_SAFEX\\_00004\]](#page-12-0) [\[RS\\_SAFEX\\_00005\]](#page-12-1) [\[RS\\_SAFEX\\_00006\]](#page-12-2) [\[RS\\_SAFEX\\_00007\]](#page-13-0) [\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00015\]](#page-14-4) [\[RS\\_SAFEX\\_00016\]](#page-15-0) [\[RS\\_SAFEX\\_00017\]](#page-15-1) [\[RS\\_SAFEX\\_00023\]](#page-15-2) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2)

[\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00015\]](#page-14-4) [\[RS\\_SAFEX\\_00016\]](#page-15-0) [\[RS\\_SAFEX\\_00017\]](#page-15-1) [\[RS\\_SAFEX\\_00023\]](#page-15-2) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2)

**Use Case Description Satisfied by**

10 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

[\[UC\\_SAFEX\\_00007\]](#page-20-2) Observation of constraints resulting from an applied ASIL decomposition

[\[UC\\_SAFEX\\_00008\]](#page-20-3) Obtaining ASIL information for an AUTOSAR

element

AUTOSAR CP R21-11

[\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2)

[\[RS\\_SAFEX\\_00011\]](#page-14-3)

<span id="page-10-0"></span>**3 Requirements Tracing**

ment of these.

The following table references the requirements specified in [\[4\]](#page-3-3) and links to the fulfill-

11 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

**Requirement Description Satisfied by**

safety properties to model elements

<span id="page-10-1"></span>**[RS\_BRF\_02068]** AUTOSAR methodology shall allow to allocate

AUTOSAR CP R21-11

[\[RS\\_SAFEX\\_00001\]](#page-11-2) [\[RS\\_SAFEX\\_00002\]](#page-11-3) [\[RS\\_SAFEX\\_00003\]](#page-11-4) [\[RS\\_SAFEX\\_00004\]](#page-12-0) [\[RS\\_SAFEX\\_00005\]](#page-12-1) [\[RS\\_SAFEX\\_00006\]](#page-12-2) [\[RS\\_SAFEX\\_00007\]](#page-13-0) [\[RS\\_SAFEX\\_00008\]](#page-13-1) [\[RS\\_SAFEX\\_00009\]](#page-13-2) [\[RS\\_SAFEX\\_00010\]](#page-14-2) [\[RS\\_SAFEX\\_00011\]](#page-14-3) [\[RS\\_SAFEX\\_00012\]](#page-16-2) [\[RS\\_SAFEX\\_00013\]](#page-16-3) [\[RS\\_SAFEX\\_00014\]](#page-17-1) [\[RS\\_SAFEX\\_00015\]](#page-14-4) [\[RS\\_SAFEX\\_00016\]](#page-15-0) [\[RS\\_SAFEX\\_00017\]](#page-15-1) [\[RS\\_SAFEX\\_00018\]](#page-16-1) [\[RS\\_SAFEX\\_00020\]](#page-18-0) [\[RS\\_SAFEX\\_00021\]](#page-18-1) [\[RS\\_SAFEX\\_00022\]](#page-17-2) [\[RS\\_SAFEX\\_00023\]](#page-15-2) [\[RS\\_SAFEX\\_00024\]](#page-17-3)

This chapter describes all requirements driving the work to define the Safety Ex-

<span id="page-11-2"></span>**[RS\_SAFEX\_00001] Safety Requirements expressible within AUTOSAR Models** d

*Rationale:* Consistent specification and representation of all requirements including safety requirements and their specification items in AUTOSAR.

<span id="page-11-3"></span>**[RS\_SAFEX\_00002] Safety Requirements at least as expressive as other Re-**

requirements management of ISO 26262-8, see [\[1\]](#page-3-0).

<span id="page-11-4"></span>**[RS\_SAFEX\_00003] Safety Requirements Description by an URI** d

Safety requirements shall at least be able to carry the same kind of information as other requirements in AUTOSAR. In addition, follow the requirements upon

Safety standards like ISO 26262 [\[1\]](#page-3-0) define the minimum requirements towards the definition of safety requirements. Furthermore, a harmonized definition using a similar structure for safety and non-safety requirements in AUTOSAR is

It shall be possible to relate a safety requirement definition within an AUTOSAR model with a specification of that requirement outside of that AUTOSAR model

5

12 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

*Description:* Safety requirements shall be expressed within AUTOSAR models and documents by means of the AUTOSAR meta-model.

*Use Case:* [\[UC\\_SAFEX\\_00002\]](#page-19-2),[\[UC\\_SAFEX\\_00001\]](#page-19-1)

see ISO 26262-8 [\[1\]](#page-3-0).

desired.

by an URI.

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

–

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1),[\[UC\\_SAFEX\\_00002\]](#page-19-2)

<span id="page-11-0"></span>**4 Requirements**

tensions specification [\[2\]](#page-3-1).

*Dependencies:* –

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

*Supporting Material:*

**quirements** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

<span id="page-11-1"></span>**4.1 Safety Requirements**

4

There are several technical approaches of exchanging requirements used in practice. This includes the Requirements Interchange Format (ReqIF) or proprietary tool based interchange. By the possibility to refer to an external requirement definition via an URI, the traceability can be established within AUTOSAR models while the duplication of data with its typical negative effects

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

is avoided.

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

–

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2)

AUTOSAR models

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2)

see ISO 26262-8 [\[1\]](#page-3-0).

<span id="page-12-1"></span>**[RS\_SAFEX\_00005] Safety Requirements uniquely identifiable** d

*Rationale:* This is necessary to fulfill the requirements of safety standards.

<span id="page-12-2"></span>**[RS\_SAFEX\_00006] Status Information for Safety Requirements** d

*Description:* It shall be possible to specify the status of a safety requirement. *Rationale:* This is necessary to fulfill the requirements of safety standards. *Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00004\]](#page-19-4)

5

13 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

*Description:* Safety requirements shall be uniquely identifiable.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2)

see ISO 26262-8 [\[1\]](#page-3-0).

requirements.

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

<span id="page-12-0"></span>**[RS\_SAFEX\_00004] Safety Requirements distinguishable** d

*Description:* Safety requirements shall be distinguishable from other requirements in

Regulations of safety standards need to be applied solely to safety

or constraints. It is therefore necessary to clearly identify the safety

requirements. This holds e.g. for the traceability or ASIL dependent measures

4

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

see ISO 26262-8 [\[1\]](#page-3-0).

<span id="page-13-0"></span>**[RS\_SAFEX\_00007] Hierarchy of Safety Requirements** d

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2)

see ISO 26262-8 [\[1\]](#page-3-0).

*Dependencies:* [\[RS\\_SAFEX\\_00010\]](#page-14-2), [\[RS\\_SAFEX\\_00001\]](#page-11-2)

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2), [\[RS\\_SAFEX\\_00008\]](#page-13-1)

see ISO 26262-9 [\[1\]](#page-3-0)

see ISO 26262-9 [\[1\]](#page-3-0)

*Description:* It shall be possible to specify a hierarchy of safety requirements *Rationale:* This is necessary to fulfill the requirements of safety standards.

<span id="page-13-1"></span>**[RS\_SAFEX\_00008] Decomposition of Safety Requirements** d

two independent safety requirements.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00007\]](#page-20-2)

<span id="page-13-2"></span>**[RS\_SAFEX\_00009] Specification of Independence Requirements** d

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00007\]](#page-20-2)

*Description:* It shall be possible to express the decomposition of a safety requirement into

decomposition should also be available for AUTOSAR systems.

*Description:* It should be possible to specify an independence requirement which is a special

independence which clearly relate to the decomposition.

14 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

safety requirement and relate it to a decomposition of a safety requirement.

ASIL decomposition is only allowed if the independence of the resulting safety requirements with lower ASILs can be ensured. This results in requirements for

ASIL decomposition is a concept provided in ISO 26262 to reduce the ASIL of a safety requirement by splitting it into independent safety requirements. ASIL

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

<span id="page-14-0"></span>**4.2 Safety Integrity Level**

systems.

manner.

see ISO 26262-3 [\[1\]](#page-3-0)

<span id="page-14-3"></span>**[RS\_SAFEX\_00011] ASIL Attribute for AUTOSAR Elements** d

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies: Supporting Material:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

*Rationale:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

<span id="page-14-2"></span>**[RS\_SAFEX\_00010] ASIL Attribute for Safety Requirements** d

in ISO 26262 in an unambiguous manner.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00008\]](#page-20-3)

context approach (SEooC), see ISO 26262-10 [\[1\]](#page-3-0).

<span id="page-14-4"></span>**[RS\_SAFEX\_00015] Safety Measures expressible within AUTOSAR Models** d

5

15 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

*Description:* Safety Measures shall be expressible within AUTOSAR models.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00008\]](#page-20-3)

see ISO 26262-4 and ISO 26262-6 [\[1\]](#page-3-0)

<span id="page-14-1"></span>**4.3 Safety Measures and Safety Mechanisms**

It shall be possible to specify an ASIL attribute for safety requirements. The values of the attribute shall at least carry values for the possible ASILs as listed

The necessary measures for ensuring functional safety of a system depend on the applicable ASIL. The assignment of the ASIL to system elements is done via the safety requirements. Failure to respect the ASIL could lead to unsafe

It shall be possible to specify an ASIL attribute for any AUTOSAR element which is part of an AUTOSAR model. The values of the attribute shall at least carry values for the possible ASILs as listed in ISO 26262 in an unambiguous

This allows for cross checks of ASIL values between safety requirements and AUTOSAR elements. It is important for using e.g. a safety element out of

AUTOSAR provides a number of safety mechanisms. They should be related to

the safety requirements in AUTOSAR models to demonstrate the proper realization of the safety requirements. Furthermore, it is important to also be able to address safety measures that are external to AUTOSAR, but which are important for the AUTOSAR system. By modeling a safety measure it can be used as a proxy and end point for traceability within an AUTOSAR model.

4

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00006\]](#page-20-1)

<span id="page-15-0"></span>**[RS\_SAFEX\_00016] Textual Description of Safety Measures** d

*Description:* Safety Measures shall have at least a textual description.

<span id="page-15-1"></span>**[RS\_SAFEX\_00017] Safety Measures uniquely identifiable** d

*Description:* Safety Measures shall be uniquely identifiable.

*Rationale:* The textual description provides an informal way of describing a safety

*Rationale:* The safety measures are subject for traceability to safety requirements.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00005\]](#page-20-0), [\[UC\\_SAFEX\\_00006\]](#page-20-1)

<span id="page-15-2"></span>**[RS\_SAFEX\_00023] Safety Mechanisms as special Safety Measures** d

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00005\]](#page-20-0), [\[UC\\_SAFEX\\_00006\]](#page-20-1)

16 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

specialization of safety measures

3.141 [\[1\]](#page-3-0) Safety Measure)

*Description:* Safety Mechanisms shall be expressible within AUTOSAR models as

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00005\]](#page-20-0), [\[UC\\_SAFEX\\_00006\]](#page-20-1)

measure. Additional formal properties may be defined in the future.

Without a unique identifier it is not possible to establish such traceability.

ISO 26262 distinguishes between safety measures and safety mechanisms whereas safety measures are including safety mechanisms. This terminology should be reflected in the safety extensions. (see ISO 26262-1, clause

*Dependencies:* –

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

–

*Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4)

–

*Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4)

–

*Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4)

–

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

<span id="page-16-1"></span>**[RS\_SAFEX\_00018] Relation between Safety Requirements and Safety Measures**

It shall be possible to relate safety requirements to safety measures. Such relations shall be clearly distinguishable from any other relations in AUTOSAR

For demonstrating the system safety, it is an advantage to have the relation between safety requirements and safety measures explicitly modeled. That eases documentation and enables consistency checks (e.g. observing

Traceability of safety requirements is a main requirement of safety standards like ISO 26262 [\[1\]](#page-3-0). Establishing traceability directly within AUTOSAR models

Traceability is a main requirement of safety standards (see ISO 26262-8 clause 6.4.3.2. [\[1\]](#page-3-0)). Safety measures are activities or technical solutions that support the fulfillment of safety requirements which includes safety mechanisms provided by AUTOSAR. Establishing traceability directly within AUTOSAR models increases consistency and reduces effort for the provision of safety

d

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

models.

–

<span id="page-16-0"></span>**4.4 Traceability and Allocation**

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

applicable ASIL related rules).

[\[UC\\_SAFEX\\_00004\]](#page-19-4) *Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4), [\[RS\\_SAFEX\\_00001\]](#page-11-2)

<span id="page-16-2"></span>**[RS\_SAFEX\_00012] Safety Requirements traceability** d

see ISO 26262-8 [\[1\]](#page-3-0)

<span id="page-16-3"></span>**[RS\_SAFEX\_00013] Safety Measures traceability** d

documentation.

*Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4)

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00006\]](#page-20-1), [\[UC\\_SAFEX\\_00005\]](#page-20-0),

*Description:* Safety Requirements shall be traceable according to ISO 26262 [\[1\]](#page-3-0).

increases consistency and reduces effort. *Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00005\]](#page-20-0)

*Description:* Safety Measures shall be traceable according to ISO 26262 [\[1\]](#page-3-0).

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00004\]](#page-19-4), [\[UC\\_SAFEX\\_00005\]](#page-20-0)

5

17 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

4

It shall be possible to allocate technical safety requirements to elements of an AUTOSAR model. Such allocation shall be distinguishable from other relations

All Safety Requirements must be allocated to hardware, software or both. Those safety requirements that are to be realized by the AUTOSAR system should be allocated to the corresponding AUTOSAR elements. This is the base for e.g. checking constraints regarding the ASIL or to perform appropriate

It shall be possible to allocate safety measures to elements of an AUTOSAR model. Such allocation shall be distinguishable from other relations in

A safety measure information element describes a safety measure, that can be realized by the AUTOSAR system (e.g. an AUTOSAR safety mechanism like E2E communication protection). In such a case, it is necessary to relate the AUTOSAR elements that realize the safety measure to the safety measure information element. The presence of such relation will ease the required verification process (of the safety requirements related to the safety measure)

and also enable constraint checking (e.g. ASIL obligations.)

<span id="page-17-3"></span>**[RS\_SAFEX\_00024] AUTOSAR Methodology explains Usage of Safety Exten-**

18 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**sions** d

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

–

<span id="page-17-1"></span>**[RS\_SAFEX\_00014] Safety Requirements Allocation** d

in AUTOSAR models.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00002\]](#page-19-2), [\[UC\\_SAFEX\\_00005\]](#page-20-0)

see ISO 26262-4 and ISO 26262-6 [\[1\]](#page-3-0)

safety analysis.

<span id="page-17-2"></span>**[RS\_SAFEX\_00022] Safety Measures Allocation** d

AUTOSAR models.

*Use Case:* [\[UC\\_SAFEX\\_00001\]](#page-19-1), [\[UC\\_SAFEX\\_00005\]](#page-20-0)

see ISO 26262-4 and ISO 26262-6 [\[1\]](#page-3-0)

*Dependencies:* [\[RS\\_SAFEX\\_00001\]](#page-11-2)

*Dependencies:* [\[RS\\_SAFEX\\_00015\]](#page-14-4)

<span id="page-17-0"></span>**4.5 Methodology and Usage**

*Description:* The usage of the safety extensions shall be explained by the AUTOSAR

<span id="page-18-0"></span>**[RS\_SAFEX\_00020] Safety Extensions do not break AUTOSAR Model Processing**

The safety extensions are provided as extensions that can be used in addition

generation purposes, it might not be necessary to include the safety extensions

to the existing models. This ensures backward compatibility. For some

*Description:* The usage of Safety Extensions shall not break the processing of existing

into the generation process to save resources.

<span id="page-18-1"></span>**[RS\_SAFEX\_00021] Safety Extensions for existing AUTOSAR Models** d

a lot of AUTOSAR systems are safety relevant.

*Description:* It shall be possible to specify Safety Extensions for existing AUTOSAR model. *Rationale:* This would allow to extend existing AUTOSAR models by safety extensions as

19 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

The safety extensions can be facilitated for a number of activities that are typically performed during the development of an AUTOSAR system. The AUTOSAR methodology describes such activities. If safety information is necessary for performing existing activities or if new activities or tasks are necessary to consume or produce safety information, then they should be

Methodology.

explained by the methodology.

AUTOSAR models.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

*Supporting Material:*

d

*Use Case:* – *Dependencies:* [\[5\]](#page-3-4)

c*[\(RS\\_BRF\\_02068\)](#page-10-1)*

<span id="page-19-0"></span>**5 Supported Use Cases**

**velopment of an AUTOSAR system** d

can be facilitated.

c*()*

c*()*

c*()*

<span id="page-19-1"></span>**[UC\_SAFEX\_00001] Exchange of safety information in case of a distributed de-**

Distributed development is typical for an AUTOSAR based system. For the final system

The safety requirements relevant for the AUTOSAR system are exchanged as part of AUTOSAR models among the organizations taking part in the distributed development. The safety requirements contain also ASIL attributes and their allocation to AUTOSAR elements is explicitly specified. It is ensured, that safety related information cannot be lost. Traceability is established whenever it is appropriate. At the end, a lot of information for the documentation of system safety is contained in the AUTOSAR model and

In AUTOSAR all requirements are formally captured in requirement documents (RS/Feature/SRS) with a unique id. Specification documents (SWS) contain specification items that formally trace to requirements. Dependencies between requirements on the same level are expressed in the requirement block itself by providing references to the related requirements. Safety requirements (potentially including safety goals) are captured in a separate safety requirements document or in the same document as other requirements. In both cases, traceability is established between such safety

The ASIL of AUTOSAR (i.e. used for their development) must match the ASIL of the allocated safety requirements for these elements. Match means that the ASIL of the element is equal or higher then that of the allocated safety requirement(s). Having all information in the AUTOSAR model (safety requirements, ASIL, allocation) a constraint check can be performed to find invalid allocations. This is especially useful in a context where the development is distributed or existing components are to be integrated.

According to ISO 26262-10 ([\[1\]](#page-3-0)) the development of a Safety Element out of Context is characterized by the fact that the assumptions on the environment of the SEooC are made without knowing the actual context (item) into which the SEooC is integrated. A developer of such an SEooC will provide the assumptions in form of safety requirements with appropriate ASILs and status information in the AUTOSAR model of the SEooC. Furthermore, the safety measures/safety mechanisms will be described and provided. The integrator will facilitate this information to perform the analysis that the

20 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

(item) it has to be demonstrated that it fulfills the needs of functional safety.

<span id="page-19-2"></span>**[UC\_SAFEX\_00002] Manage Safety Requirements in AUTOSAR** d

requirements and safety related specification elements.

<span id="page-19-4"></span>**[UC\_SAFEX\_00004] AUTOSAR SEooC development** d

<span id="page-19-3"></span>**[UC\_SAFEX\_00003] ASIL constraint checking** d

assumptions are met by the environment into which the SEooC is embedded. Again,

<span id="page-20-0"></span>**[UC\_SAFEX\_00005] Provision of Safety documentation for an AUTOSAR system**

An OEM can use the AUTOSAR model of an AUTOSAR system and extract the information in the model on safety requirements, safety measures, their allocation to AUTOSAR elements and the mapping between safety requirements and safety mea-

<span id="page-20-1"></span>**[UC\_SAFEX\_00006] Provision of appropriate safety mechanisms for an**

The OEM can specify requirements for safety mechanisms on the system level. The supplier working on an ECU level can provide such appropriate safety mechanisms and establish required traceability. It is also possible, that the vendor of the AUTOSAR stack (BSW components) provides and describes vendor specific safety mechanisms. The information on safety mechanisms is available for the verification process as it is

<span id="page-20-2"></span>**[UC\_SAFEX\_00007] Observation of constraints resulting from an applied ASIL**

The OEM applies an ASIL decomposition as part of his technical safety concept. This has implications on the independence of software components of the intended system. Both the information on the applied decomposition as well as the independence requirements are submitted by the supplier as part of the AUTOSAR model. The supplier is able to fulfill the independence requirements as they are explicitly known and the

<span id="page-20-3"></span>**[UC\_SAFEX\_00008] Obtaining ASIL information of an AUTOSAR element** d

is exchanged as part of the AUTOSAR model using the safety extensions.

A supplier that is asked to implement a software component needs to know the ASIL of that component in order to apply appropriate development process. Furthermore, the safety requirements that need to be implemented should be known. Both information

21 of 21 Document ID 670: AUTOSAR\_RS\_SafetyExtensions

traceability, allocation and mapping relations are used in the AUTOSAR model.

sures to create Safety Documentation as required by ISO 26262-8 ([\[1\]](#page-3-0)).

c*()*

d

c*()*

c*()*

c*()*

c*()*

**AUTOSAR system** d

**decomposition** d

exchanged as part of the AUTOSAR model.

verification of that is much easier due to traceability.