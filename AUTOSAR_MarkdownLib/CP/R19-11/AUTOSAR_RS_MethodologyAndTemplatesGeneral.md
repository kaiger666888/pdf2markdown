Methodology and Templates

• Document set to obsolete

Final to obsolete

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

• Changed Document Status from

Support variant rich Special Data

**Document Title** General Requirements on

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** obsolete

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 14

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration Initial release

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 604

Templates

2 of 14

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

Templates

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 14

writing from the publisher.

Templates

[1 Introduction](#page-5-0) 6

[2 Requirements](#page-9-0) 10

[2.1 Category: AUTOSAR Main Requirements](#page-9-1) . . . . . . . . . . . . . . . . 10 [2.1.1 Re-usability](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_MTG\\_00001\] AUTOSAR shall ease the re-usability of soft-](#page-9-3)

[2.1.2 Different functional domains](#page-9-4) . . . . . . . . . . . . . . . . . . 10 [\[RS\\_MTG\\_00002\] AUTOSAR shall provide a software architecture](#page-9-5)

[2.1.3 Interoperability with legacy software](#page-9-6) . . . . . . . . . . . . . . 10 [\[RS\\_MTG\\_00003\] AUTOSAR shall provide interoperability with](#page-9-7)

[\[RS\\_MTG\\_00006\] Describe supported combinations of System](#page-10-3)

[\[RS\\_MTG\\_00007\] Describe supported combinations of System](#page-11-0)

[\[RS\\_MTG\\_00008\] Describe Special Data which only applies for](#page-11-1)

[3 Change History](#page-12-0) 13

— AUTOSAR CONFIDENTIAL —

[3.1 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-12-1) . . . . . . . . . . . . 13 [3.1.1 Removed RS Items](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.2 Changed RS Items](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.3 Added RS Items](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Change History for AUTOSAR 4.2.1 against 4.1.1](#page-13-0) . . . . . . . . . . . . 14 [3.2.1 Removed RS Items](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2.2 Changed RS Items](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2.3 Added RS Items](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.2 Category: Variant Handling](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.1 Supported combinations of System Constant Value](#page-10-1) . . . . . 11 [\[RS\\_MTG\\_00005\] Describe supported combinations of System](#page-10-2)

[ware and its concepts and implementations](#page-9-3) . . . . . 10

[that is applicable across different functional domains](#page-9-5) 10

[legacy software](#page-9-7) . . . . . . . . . . . . . . . . . . . . . 10

[Constant Value of an Software Component Type](#page-10-2) . . 11

Constant Value of an [InternalBehavior](#page-10-3) . . . . . 11

[Constant Value of an Implementation](#page-11-0) . . . . . . . . . 12

[specific variants](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Guidelines](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.4 Requirements Tracing](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

4 of 14

Templates

**References**

<span id="page-4-0"></span>[1] Standardization Template

<span id="page-4-2"></span>[3] Main Requirements

5 of 14

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-4-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

Templates

This specification is obsolete and will be removed from the standard in an upcoming

This document has the purpose to collect requirements on Methodology and Templates

• specific to parts of the AUTOSAR meta-model relevant for almost all AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Scope of this document**

• unspecific to single documents

release.

which are

6 of 14

OR

templates

Templates

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

<span id="page-6-0"></span>**1.2 Document Conventions**

([\[1\]](#page-4-0)).

7 of 14

Traceability ([\[1\]](#page-4-0)).

Templates

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-7-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

8 of 14

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

if it cannot be split up in further requirements.

Templates

The following table references the requirements specified in [\[2\]](#page-4-1) and links to the fulfill-

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

**Requirement Description Satisfied by**

component model for Application Software

interoperability with non-AUTOSAR software

<span id="page-8-1"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-8-2"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

<span id="page-8-0"></span>**1.4 Requirements Tracing**

ment of these.

9 of 14

Templates

AUTOSAR CP R19-11

[\[RS\\_MTG\\_00001\]](#page-9-3)

[\[RS\\_MTG\\_00003\]](#page-9-7)

<span id="page-9-0"></span>**2 Requirements**

quirements [\[3\]](#page-4-2).

<span id="page-9-2"></span>**2.1.1 Re-usability**

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00080\)](#page-8-1)*

*Type:* valid

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

c*()*

10 of 14

*Supporting Material:*

**cepts and implementations** d

–

<span id="page-9-4"></span>**2.1.2 Different functional domains**

–

<span id="page-9-6"></span>**2.1.3 Interoperability with legacy software**

**ble across different functional domains** d

different functional domains

<span id="page-9-1"></span>**2.1 Category: AUTOSAR Main Requirements**

implementations *Rationale:* See requirement [\[RS\\_Main\\_00080\]](#page-8-1). *Use Case:* See requirement [\[RS\\_Main\\_00080\]](#page-8-1).

This section re-defines requirements from relevant requirements defined in Main Re-

<span id="page-9-3"></span>**[RS\_MTG\_00001] AUTOSAR shall ease the re-usability of software and its con-**

<span id="page-9-5"></span>**[RS\_MTG\_00002] AUTOSAR shall provide a software architecture that is applica-**

<span id="page-9-7"></span>**[RS\_MTG\_00003] AUTOSAR shall provide interoperability with legacy software** d

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

*Description:* AUTOSAR shall provide a software architecture that is applicable across

*Description:* AUTOSAR shall ease the re-usability of software and its concepts and

Templates

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00190\)](#page-8-2)*

*Supporting Material:*

*Description:* AUTOSAR shall provide interoperability with legacy software

This section defines requirements on AUTOSAR Variant Handling.

<span id="page-10-2"></span>**[RS\_MTG\_00005] Describe supported combinations of System Constant Value**

*Description:* The Generic Structure Template shall support the description of the allowed

*Rationale:* Avoid illegal configuration of a software components, Enable selection of an

<span id="page-10-3"></span>**[RS\_MTG\_00006] Describe supported combinations of System Constant Value**

*Description:* The Generic Structure Template shall support the description of the allowed

*Rationale:* Avoid illegal configuration of a Software Components Enable selection of an

5

— AUTOSAR CONFIDENTIAL —

appropriate InternalBehavior.

combinations of System Constant Values of an InternalBehavior.

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

appropriate Software Component Type.

[RS\_SWCT\_03100]

combinations of System Constant Values of a Software Component Type.

<span id="page-10-1"></span>**2.2.1 Supported combinations of System Constant Value**

*Rationale:* See requirement [RS\_Main\_00190]. *Use Case:* See requirement [RS\_Main\_00190].

–

<span id="page-10-0"></span>**2.2 Category: Variant Handling**

**of an Software Component Type** d

*Type:* valid

*Use Case:* – *Dependencies:* –

**of an InternalBehavior** d

*Type:* valid

*Supporting Material:*

c*()*

11 of 14

Templates

4

**[RS\_MTG\_00007] Describe supported combinations of System Constant Value**

*Description:* The Generic Structure Template shall support the description of the allowed

*Rationale:* Avoid illegal configuration of a Software Components Enable selection of an

<span id="page-11-1"></span>**[RS\_MTG\_00008] Describe Special Data which only applies for specific variants**

*Rationale:* Describe proprietary non-AUTOSAR information which relates to variant rich

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

The Generic Structure Template shall support the description of Special Data (used to store arbitrary data for which no other element exists of the AUTOSAR data model) being subject of variability. Thereby values of special data can be subject of variability and / or the existence of parts of the Special Data can be

combinations of System Constant Values of an Implementation.

*Use Case:* – *Dependencies:* –

**of an Implementation** d

*Type:* valid

*Use Case:* – *Dependencies:* –

*Type:* valid

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

12 of 14

c*()*

d

[RS\_SWCT\_03100]

appropriate Implementation.

[RS\_SWCT\_03100]

subject of variability

AUTOSAR models.

*Supporting Material:*

<span id="page-11-0"></span>c*()*

Templates

<span id="page-12-0"></span>**3 Change History**

<span id="page-12-2"></span>**3.1.1 Removed RS Items**

<span id="page-12-3"></span>**3.1.2 Changed RS Items**

<span id="page-12-4"></span>**3.1.3 Added RS Items**

**Number Heading**

N/A

N/A

13 of 14

<span id="page-12-1"></span>**3.1 Change History for AUTOSAR 4.1.1 against 4.0.3**

[\[RS\\_MTG\\_00001\]](#page-9-3) AUTOSAR shall ease the re-usability of software and its concepts and imple-

[\[RS\\_MTG\\_00002\]](#page-9-5) AUTOSAR shall provide a software architecture that is applicable across different functional domains (former RS\_SWCT\_0050) [\[RS\\_MTG\\_00003\]](#page-9-7) AUTOSAR shall provide interoperability with legacy software (former

[\[RS\\_MTG\\_00005\]](#page-10-2) Describe supported combinations of System Constant Value of an Software

[\[RS\\_MTG\\_00006\]](#page-10-3) Describe supported combinations of System Constant Value of an Internal-

[\[RS\\_MTG\\_00007\]](#page-11-0) Describe supported combinations of System Constant Value of an Implemen-

**Table 3.1: Added Specification Items in 4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

mentations (former RS\_SWCT\_0040)

Component Type (former RS\_SWCT\_3145)

Behavior (former RS\_SWCT\_3146)

tation (former RS\_SWCT\_3147)

RS\_SWCT\_0130)

Templates

<span id="page-13-0"></span>**3.2 Change History for AUTOSAR 4.2.1 against 4.1.1**

[\[RS\\_MTG\\_00008\]](#page-11-1) Describe Special Data which only applies for specific variants

**Table 3.2: Added Specification Items in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 604: AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

<span id="page-13-1"></span>**3.2.1 Removed RS Items**

<span id="page-13-2"></span>**3.2.2 Changed RS Items**

<span id="page-13-3"></span>**3.2.3 Added RS Items**

**Number Heading**

N/A

N/A

14 of 14

Templates