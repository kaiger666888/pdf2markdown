Component Template

• No content changes.

• No content changes.

• No content changes.

• Editorial changes.

valid.

5

1 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

published.

• Editorial changes.

• No content changes.

• Uptrace to RS\_Main\_00050 corrected.

• Changed status of RS\_SWCT\_03320 to

• Changed Document Status from Final to

• Added requirement for definition of optional elements for communication.

**Document Title** Requirements on Software

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

**Document Identification No** 212

• Added requirements for rapid

• Added requirements for configuration of

prototyping support.

data transformation.

• Formatting updated.

• Added requirement for naming

• Editorial changes for AR 4.1.2.

representation of AUTOSAR requirements with respect to

• Deleted superfluous requirements considered in other RS documents

• End-to-end communication protection

• Document meta information extended

[TPS\_STDT\_00078]

Added requirements for: • Record Type subsetting

• Partial networking

• Variant handling

• Documentation

• Triggered events

• Integrity and scaling at ports

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

Added requirements for:

• Added requirements for extensions of the internal behavior and further concepts introduced in AR 4.1.1

• Adaptions due to the requirement on the

• Layout update.

conventions.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

5

2 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

• Legal disclaimer revised

4

Administration • Initial release

3 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

Administration

2006-11-28 2.1.0 AUTOSAR

2006-11-28 2.1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Requirements](#page-11-0) 12

[2.1 Category: AUTOSAR Main Requirements](#page-11-1) . . . . . . . . . . . . . . . . . 12 [2.1.1 Support of ECU-communication](#page-11-2) . . . . . . . . . . . . . . . . . 12 [2.1.2 Interfaces to application software and basic software modules](#page-12-0) 13 [2.1.3 Abstraction and Independence of the application software](#page-12-1) . . . 13 [2.1.4 Functional interface view](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [2.1.5 Protection/unlock mechanisms for software](#page-13-1) . . . . . . . . . . . 14 [2.1.6 Protection of SW-Components from malicious SW-Components](#page-14-0) 15 [2.1.7 Compositionality](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1.8 Diagnostics during runtime, for production and services pur-](#page-15-0)

5 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[2.1.9 Hierarchical design methods](#page-15-1) . . . . . . . . . . . . . . . . . . . 16 [2.1.10 Relations between SW components](#page-16-0) . . . . . . . . . . . . . . . 17 [2.1.11 Protection from illegal access](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [2.1.12 Management of vehicle diversity](#page-17-0) . . . . . . . . . . . . . . . . . 18 [2.1.13 Naming conventions](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.2 Category: AUTOSAR Feature Definition Requirements](#page-18-0) . . . . . . . . . . 19 [2.2.1 Top-down hierarchical design](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [2.2.2 Interfaces of atomic software-components](#page-18-2) . . . . . . . . . . . 19 [2.2.3 Bottom-up design of CompositionTypes](#page-19-0) . . . . . . . . . . . . . 20 [2.2.4 Specification of Communications](#page-19-1) . . . . . . . . . . . . . . . . . 20 [2.2.5 Interaction with basic software](#page-19-2) . . . . . . . . . . . . . . . . . . 20 [2.2.6 Sensor Actuator Components](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [2.2.7 Data-consistency for communication among RunnableEntities](#page-20-1) 21 [2.2.8 Physical units](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [2.2.9 Comments](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.3 Category: Software Component Template Requirements](#page-21-1) . . . . . . . . . 22 [2.3.1 Compositions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.3.2 Interfaces](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.3.3 Behavior](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.3.4 RTE Events](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.3.5 Schedulability](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.3.6 Runnable Entities](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.3.7 Needed and usable sensors and actuators](#page-25-0) . . . . . . . . . . . 26 [2.3.8 Variants](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [2.3.9 Modes](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [2.3.10 Connections between PortInterfaces](#page-27-0) . . . . . . . . . . . . . . . 28 [2.3.11 Conditional existence of Prototypes due to variant handling](#page-29-0) . . 30

[poses](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[1.1 Scope of this document](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Document Conventions](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Guidelines](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.4 Requirements Tracing](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[2.3.12 Configurable size of Arrays](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31

[2.3.14 Conditional existence of RunnableEntitys](#page-31-0) . . . . . . . . . . . . 32 [2.3.15 Conditional existence of RTEEvents](#page-31-1) . . . . . . . . . . . . . . . 32 [2.3.16 Conditional existence of InterRunnableVariables](#page-32-0) . . . . . . . . 33 [2.3.17 Conditional accessibility for measurement](#page-32-1) . . . . . . . . . . . . 33 [2.3.18 Conditional existence of parameter prototypes](#page-32-2) . . . . . . . . . 33 [2.3.19 Support of conditional ports for SW-C](#page-33-0) . . . . . . . . . . . . . . 34 [2.3.20 Support of Interfaces with different resolutions](#page-34-0) . . . . . . . . . 35 [2.3.21 Fixed data exchange](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [2.3.22 M2 support for definition of calibration datasets](#page-35-0) . . . . . . . . . 36 [2.3.23 Support of SAE J1939 Protocol Features](#page-35-1) . . . . . . . . . . . . 36

[adjustable by an System Constant Definition](#page-30-1) . . . . . . . . . . 31

[number of elements within the maximum size](#page-36-0) . . . . . . . . . . 37

[number of elements](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37

[sources of an SWC](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38

[Concept](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[data type](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[Properties](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[2.3.13 Attributes swMinAxisPoints and swMaxAxisPoints shall be](#page-30-1)

[2.3.24 Need data type and access support for arrays of variable](#page-36-0)

[2.3.25 Need data type and access support for byte arrays of variable](#page-36-1)

[2.3.26 Ability to publish/specify the diagnostic capabilities and its re-](#page-37-0)

[2.3.27 Add support for Vehicle and Application Mode Management](#page-38-0)

[2.3.30 Need to add application data type on top of implementation](#page-39-1)

[2.3.35 Allow Port Specific Configuration of Data Transformation](#page-42-0)

[3 Change history of AUTOSAR traceable items](#page-50-0) 51

6 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[2.3.28 Add support for Portgroups](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [2.3.29 Integrity and Scaling at Ports](#page-39-0) . . . . . . . . . . . . . . . . . . . 40

[2.3.31 Application data type](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [2.3.32 Implementation data type](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [2.3.33 Data Types for Primitive Data Mapping](#page-41-0) . . . . . . . . . . . . . 42 [2.3.34 Allow Communication Attributes on Compositions](#page-41-1) . . . . . . . 42

[2.3.36 Error notification of data transformation](#page-42-1) . . . . . . . . . . . . . 43 [2.3.37 Enhancing the Non-Volatile \(NV\) memory interface](#page-43-0) . . . . . . . 44 [2.3.38 Documentation of M1 artifacts](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [2.3.39 Support end-to-end communication protection](#page-44-0) . . . . . . . . . 45 [2.3.40 Partial Networking](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [2.3.41 Bidirectional communication](#page-45-1) . . . . . . . . . . . . . . . . . . . 46 [2.3.42 Initialization of Data](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.3.43 Instance specific timing](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [2.3.44 Rapid Prototyping support](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [2.3.45 Initialization of Runnables](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [2.3.46 Diagnostics over IP](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.3.47 Optional Elements](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . 50

[3.1 Traceable item history of this document according to AUTOSAR Re-](#page-50-1)

[3.2 Traceable item history of this document according to AUTOSAR Re-](#page-52-0)

[3.3 Traceable item history of this document according to AUTOSAR Re-](#page-52-4)

[3.4 Traceable item history of this document according to AUTOSAR Re-](#page-52-8)

[3.5 Traceable item history of this document according to AUTOSAR Re-](#page-54-0)

[3.6 Traceable item history of this document according to AUTOSAR Re-](#page-54-4)

[3.7 Traceable item history of this document according to AUTOSAR Re-](#page-55-0)

[3.8 Traceable item history of this document according to AUTOSAR Re-](#page-55-1)

[3.9 Traceable item history of this document according to AUTOSAR Re-](#page-55-5)

[3.10 Traceable item history of this document according to AUTOSAR Re-](#page-56-0)

7 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[lease R4.0.1](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [3.1.1 Added Specification Items](#page-50-2) . . . . . . . . . . . . . . . . . . . . 51 [3.1.2 Changed Specification Items](#page-51-0) . . . . . . . . . . . . . . . . . . . 52 [3.1.3 Deleted Specification Items](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52

[lease R4.0.2](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [3.2.1 Added Specification Items](#page-52-1) . . . . . . . . . . . . . . . . . . . . 53 [3.2.2 Changed Specification Items](#page-52-2) . . . . . . . . . . . . . . . . . . . 53 [3.2.3 Deleted Specification Items](#page-52-3) . . . . . . . . . . . . . . . . . . . . 53

[lease R4.0.3](#page-52-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [3.3.1 Added Specification Items](#page-52-5) . . . . . . . . . . . . . . . . . . . . 53 [3.3.2 Changed Specification Items](#page-52-6) . . . . . . . . . . . . . . . . . . . 53 [3.3.3 Deleted Specification Items](#page-52-7) . . . . . . . . . . . . . . . . . . . . 53

[lease R4.1.1](#page-52-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [3.4.1 Added Specification Items](#page-52-9) . . . . . . . . . . . . . . . . . . . . 53 [3.4.2 Changed Specification Items](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [3.4.3 Deleted Specification Items](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54

[lease R4.1.2](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [3.5.1 Added Specification Items](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [3.5.2 Changed Specification Items](#page-54-2) . . . . . . . . . . . . . . . . . . . 55 [3.5.3 Deleted Specification Items](#page-54-3) . . . . . . . . . . . . . . . . . . . . 55

[lease R4.2.1](#page-54-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [3.6.1 Added Specification Items](#page-54-5) . . . . . . . . . . . . . . . . . . . . 55 [3.6.2 Changed Specification Items](#page-54-6) . . . . . . . . . . . . . . . . . . . 55 [3.6.3 Deleted Specification Items](#page-54-7) . . . . . . . . . . . . . . . . . . . . 55

[lease R4.2.2](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[lease R4.3.0](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [3.8.1 Added Specification Items](#page-55-2) . . . . . . . . . . . . . . . . . . . . 56 [3.8.2 Changed Specification Items](#page-55-3) . . . . . . . . . . . . . . . . . . . 56 [3.8.3 Deleted Specification Items](#page-55-4) . . . . . . . . . . . . . . . . . . . . 56

[lease R4.3.1](#page-55-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [3.9.1 Added Specification Items](#page-55-6) . . . . . . . . . . . . . . . . . . . . 56 [3.9.2 Changed Specification Items](#page-55-7) . . . . . . . . . . . . . . . . . . . 56 [3.9.3 Deleted Specification Items](#page-55-8) . . . . . . . . . . . . . . . . . . . . 56

[lease R4.4.0](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [3.10.1 Added Specification Items](#page-56-1) . . . . . . . . . . . . . . . . . . . . 57 [3.10.2 Changed Specification Items](#page-56-2) . . . . . . . . . . . . . . . . . . . 57

[3.10.3 Deleted Specification Items](#page-56-3) . . . . . . . . . . . . . . . . . . . . 57

[lease R19-11](#page-56-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [3.11.1 Added Specification Items](#page-56-5) . . . . . . . . . . . . . . . . . . . . 57 [3.11.2 Changed Specification Items](#page-56-6) . . . . . . . . . . . . . . . . . . . 57 [3.11.3 Deleted Specification Items](#page-56-7) . . . . . . . . . . . . . . . . . . . . 57

[lease R20-11](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.12.1 Added Requirements in R20-11](#page-57-1) . . . . . . . . . . . . . . . . . 58 [3.12.2 Changed Requirements in R20-11](#page-57-2) . . . . . . . . . . . . . . . . 58 [3.12.3 Deleted Requirements in R20-11](#page-57-3) . . . . . . . . . . . . . . . . . 58

[lease R21-11](#page-57-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.13.1 Added Requirements in R21-11](#page-57-5) . . . . . . . . . . . . . . . . . 58 [3.13.2 Changed Requirements in R21-11](#page-57-6) . . . . . . . . . . . . . . . . 58 [3.13.3 Deleted Requirements in R21-11](#page-57-7) . . . . . . . . . . . . . . . . . 58

[lease R22-11](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [3.14.1 Added Requirements in R22-11](#page-58-1) . . . . . . . . . . . . . . . . . 59 [3.14.2 Changed Requirements in R22-11](#page-58-2) . . . . . . . . . . . . . . . . 59 [3.14.3 Deleted Requirements in R22-11](#page-59-0) . . . . . . . . . . . . . . . . . 60

[lease R23-11](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [3.15.1 Added Requirements in R23-11](#page-59-2) . . . . . . . . . . . . . . . . . 60 [3.15.2 Changed Requirements in R23-11](#page-59-3) . . . . . . . . . . . . . . . . 60 [3.15.3 Deleted Requirements in R23-11](#page-59-4) . . . . . . . . . . . . . . . . . 60

[lease R24-11](#page-59-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [3.16.1 Added Requirements in R24-11](#page-59-6) . . . . . . . . . . . . . . . . . 60 [3.16.2 Changed Requirements in R24-11](#page-59-7) . . . . . . . . . . . . . . . . 60 [3.16.3 Deleted Requirements in R24-11](#page-59-8) . . . . . . . . . . . . . . . . . 60

[3.11 Traceable item history of this document according to AUTOSAR Re-](#page-56-4)

[3.12 Traceable item history of this document according to AUTOSAR Re-](#page-57-0)

[3.13 Traceable item history of this document according to AUTOSAR Re-](#page-57-4)

[3.14 Traceable item history of this document according to AUTOSAR Re-](#page-58-0)

[3.15 Traceable item history of this document according to AUTOSAR Re-](#page-59-1)

[3.16 Traceable item history of this document according to AUTOSAR Re-](#page-59-5)

8 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**References**

<span id="page-8-0"></span>[1] Software Component Template

<span id="page-8-1"></span>[2] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-8-3"></span>[4] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FeatureDefinition.pdf

AUTOSAR\_CP\_SWS\_E2ELibrary

<span id="page-8-2"></span>[3] Main Requirements

<span id="page-8-4"></span>[5] Feature Definition

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-8-5"></span>[6] Specification of SW-C End-to-End Communication Protection Library

9 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

This document collects the requirements on the Software Component Template

The requirements collected in this document will be satisfied by the Software Component Template specification [\[1\]](#page-8-0). That document implements most of the require-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-9-0"></span>**1 Introduction**

(SWC-T).

([\[2\]](#page-8-1)).

ments stated here.

Traceability ([\[2\]](#page-8-1)).

<span id="page-9-3"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

<span id="page-9-1"></span>**1.1 Scope of this document**

<span id="page-9-2"></span>**1.2 Document Conventions**

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

10 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

if it cannot be split up in further requirements.

[\[RS\\_SWCT\\_00010\]](#page-11-3)

[\[RS\\_SWCT\\_00020\]](#page-11-4)

[\[RS\\_SWCT\\_00160\]](#page-14-2)

[\[RS\\_SWCT\\_03320\]](#page-49-2)

[\[RS\\_SWCT\\_00190\]](#page-15-3)

[\[RS\\_SWCT\\_00200\]](#page-16-2)

The following table references the requirements specified in [\[3\]](#page-8-2) and [\[4\]](#page-8-3) and links to

**Table 1.1: Requirements Tracing**

11 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-10-0"></span>**1.4 Requirements Tracing**

**Requirement Description Satisfied by**

internal control flows

Communication Interface

Framework towards applications to implement concurrent application

<span id="page-10-4"></span><span id="page-10-3"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_SWCT\\_00070\]](#page-12-2) **[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_SWCT\\_00120\]](#page-13-2)

a predefinition of typical roles and

<span id="page-10-6"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_SWCT\\_00170\]](#page-15-2)

Application Software design methods

Communication Protocols

specify system development

<span id="page-10-9"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_SWCT\\_00220\]](#page-17-2)

<span id="page-10-1"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-10-5"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide

activities

<span id="page-10-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-10-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-10-2"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-10-10"></span>**[RS\_Main\_00280]** Standardized Automotive

the fulfillments of these.

This chapter describes all requirements driving the work to define the Software Component Template specification [\[1\]](#page-8-0). The requirements trace back to Main Re-

This section re-defines requirements from relevant requirements defined in Main Re-

<span id="page-11-3"></span>**[RS\_SWCT\_00010] The Software Component Template shall support inter- and**

<span id="page-11-4"></span>**[RS\_SWCT\_00020] The Software Component Template shall provide open and standardized software interfaces for intra-ECU and inter-ECU communication**

12 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-11-0"></span>**2 Requirements**

quirements [\[3\]](#page-8-2).

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

d

c

d

c

quirements [\[3\]](#page-8-2) and AUTOSAR Features [\[4\]](#page-8-3).

<span id="page-11-2"></span>**2.1.1 Support of ECU-communication**

*Upstream requirements:* [RS\\_Main\\_00050](#page-10-1)

–

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

–

*Description:* See requirement [\[RS\\_Main\\_00060\]](#page-10-2). *Rationale:* See requirement [\[RS\\_Main\\_00060\]](#page-10-2). *Use Case:* See requirement [\[RS\\_Main\\_00060\]](#page-10-2).

*Description:* See requirement [\[RS\\_Main\\_00050\]](#page-10-1). *Rationale:* See requirement [\[RS\\_Main\\_00050\]](#page-10-1). *Use Case:* See requirement [\[RS\\_Main\\_00050\]](#page-10-1).

<span id="page-11-1"></span>**2.1 Category: AUTOSAR Main Requirements**

**intra-ECU-communication mechanisms with high reliability**

<span id="page-12-0"></span>**2.1.2 Interfaces to application software and basic software modules**

**interfaces to application software and basic software modules** d

<span id="page-12-1"></span>**2.1.3 Abstraction and Independence of the application software**

*Description:* See requirement [Main70]. *Rationale:* See requirement [Main70]. *Use Case:* See requirement [Main70].

–

**tion of the application software from hardware**

*Description:* See requirement [\[RS\\_Main\\_00130\]](#page-10-3). *Rationale:* See requirement [\[RS\\_Main\\_00130\]](#page-10-3). *Use Case:* See requirement [\[RS\\_Main\\_00130\]](#page-10-3).

*Description:* See requirement [RS\_Main\_00140]. *Rationale:* See requirement [RS\_Main\_00140]. *Use Case:* See requirement [RS\_Main\_00140].

*Upstream requirements:* [RS\\_Main\\_00130](#page-10-3)

–

–

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

d

c

c

<span id="page-12-3"></span>**[RS\_SWCT\_00030] The Software Component Template shall provide complete**

<span id="page-12-2"></span>**[RS\_SWCT\_00070] The Software Component Template shall provide an abstrac-**

<span id="page-12-4"></span>**[RS\_SWCT\_00080] The Software Component Template shall provide an independence of application software from in-vehicle communication technologies** d

13 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-13-3"></span>**[RS\_SWCT\_00090] The Software Component Template should provide an inde-**

<span id="page-13-4"></span>**[RS\_SWCT\_00110] The Software Component Template shall provide a functional**

<span id="page-13-2"></span>**[RS\_SWCT\_00120] The Software Component Template shall provide protection/unlock mechanisms for software through appropriate services in the infras-**

5

14 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**pendence of application software from operating systems** d

*Description:* See requirement [RS\_Main\_00141]. *Rationale:* See requirement [RS\_Main\_00141]. *Use Case:* See requirement [RS\_Main\_00141].

–

<span id="page-13-0"></span>**2.1.4 Functional interface view**

**interface view of the entire system** d

–

*Upstream requirements:* [RS\\_Main\\_00180](#page-10-4)

*Description:* See requirement [\[RS\\_Main\\_00180\]](#page-10-4). *Rationale:* See requirement [\[RS\\_Main\\_00180\]](#page-10-4). *Use Case:* See requirement [\[RS\\_Main\\_00180\]](#page-10-4).

*Description:* See requirement [RS\_Main\_00160]. *Rationale:* See requirement [RS\_Main\_00160]. *Use Case:* See requirement [RS\_Main\_00160].

<span id="page-13-1"></span>**2.1.5 Protection/unlock mechanisms for software**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**tructure**

*Dependencies:* –

d

c

*Supporting Material:*

c

4

<span id="page-14-3"></span>**[RS\_SWCT\_00150] The Software Component Template shall provide means to**

<span id="page-14-2"></span>**[RS\_SWCT\_00160] The Software Component Template shall provide means to**

15 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-14-0"></span>**2.1.6 Protection of SW-Components from malicious SW-Components**

**protect SW-Components from malicious SW-Components** d

*Description:* See requirement [RS\_Main\_00240]. *Rationale:* See requirement [RS\_Main\_00240]. *Use Case:* See requirement [RS\_Main\_00240].

–

*Supporting Material:*

*Dependencies:* –

<span id="page-14-1"></span>**2.1.7 Compositionality**

**achieve compositionality**

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00250](#page-10-5)

–

*Description:* See requirement [\[RS\\_Main\\_00250\]](#page-10-5). *Rationale:* See requirement [\[RS\\_Main\\_00250\]](#page-10-5). *Use Case:* See requirement [\[RS\\_Main\\_00250\]](#page-10-5).

*Supporting Material:*

c

d

c

c

–

<span id="page-15-0"></span>**2.1.8 Diagnostics during runtime, for production and services purposes**

**means during runtime, for production and services purposes**

*Upstream requirements:* [RS\\_Main\\_00260](#page-10-6)

–

<span id="page-15-1"></span>**2.1.9 Hierarchical design methods**

*Upstream requirements:* [RS\\_Main\\_00310](#page-10-7)

–

*Description:* See requirement [\[RS\\_Main\\_00310\]](#page-10-7). *Rationale:* See requirement [\[RS\\_Main\\_00310\]](#page-10-7). *Use Case:* See requirement [\[RS\\_Main\\_00310\]](#page-10-7).

*Description:* See requirement [\[RS\\_Main\\_00260\]](#page-10-6). *Rationale:* See requirement [\[RS\\_Main\\_00260\]](#page-10-6). *Use Case:* See requirement [\[RS\\_Main\\_00260\]](#page-10-6).

d

c

d

c

*Dependencies:* –

**design methods**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-15-2"></span>**[RS\_SWCT\_00170] The Software Component Template shall provide diagnostics**

<span id="page-15-3"></span>**[RS\_SWCT\_00190] The Software Component Template shall support hierarchical**

16 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-16-0"></span>**2.1.10 Relations between SW components**

*Description:* See requirement [\[RS\\_Main\\_00320\]](#page-10-8). *Rationale:* See requirement [\[RS\\_Main\\_00320\]](#page-10-8). *Use Case:* See requirement [\[RS\\_Main\\_00320\]](#page-10-8).

*Upstream requirements:* [RS\\_Main\\_00320](#page-10-8)

–

<span id="page-16-1"></span>**2.1.11 Protection from illegal access**

–

*Description:* See requirement [RS\_Main\_00330]. *Rationale:* See requirement [RS\_Main\_00330]. *Use Case:* See requirement [RS\_Main\_00330].

**tive and formal**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c

*Supporting Material:*

d

c

<span id="page-16-2"></span>**[RS\_SWCT\_00200] Definitions of relations between SW components are exhaus-**

<span id="page-16-3"></span>**[RS\_SWCT\_00210] SW components are protected from illegal access** d

17 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-17-2"></span>**[RS\_SWCT\_00220] The Software Component Template shall support manage-**

<span id="page-17-3"></span>**[RS\_SWCT\_00230] The Software Component Template shall provide the ability**

Allow automatic processing of specification elements

The Software Component Template does not define specific naming conventions. Such

18 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

naming conventions are actually defined in the AUTOSAR AISpecification [\[2\]](#page-8-1).

The Software Component Template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations, meta data and configuration symbols used in the

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

<span id="page-17-0"></span>**2.1.12 Management of vehicle diversity**

*Upstream requirements:* [RS\\_Main\\_00360](#page-10-9)

–

<span id="page-17-1"></span>**2.1.13 Naming conventions**

*Description:* See requirement [\[RS\\_Main\\_00360\]](#page-10-9). *Rationale:* See requirement [\[RS\\_Main\\_00360\]](#page-10-9). *Use Case:* See requirement [\[RS\\_Main\\_00360\]](#page-10-9).

**to define naming conventions for public symbols** d

document of a release

**ment of vehicle diversity**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

d

c

<span id="page-18-0"></span>**2.2 Category: AUTOSAR Feature Definition Requirements**

but it exists in previous releases.

**hierarchical design** d

*Supporting Material:*

c

d

c

*Supporting Material:*

<span id="page-18-1"></span>**2.2.1 Top-down hierarchical design**

*Dependencies:* [\[RS\\_SWCT\\_00190\]](#page-15-3)

–

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.1 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.1 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.1

<span id="page-18-2"></span>**2.2.2 Interfaces of atomic software-components**

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.2 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.2 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.2

*Dependencies:* [\[RS\\_SWCT\\_00020\]](#page-11-4)

–

This section defines the requirements from use cases in chapter 3.2 in Feature Definition [\[5\]](#page-8-4). The referenced document is obsolete from release 4.0 of AUTOSAR,

<span id="page-18-4"></span>**[RS\_SWCT\_02000] The Software Component Template shall support a top-down**

<span id="page-18-3"></span>**[RS\_SWCT\_02010]Interfaces of atomic software-components shall be supported**

19 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-19-0"></span>**2.2.3 Bottom-up design of CompositionTypes**

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.3 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.3 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.3

–

<span id="page-19-1"></span>**2.2.4 Specification of Communications**

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.5 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.5 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.5

–

<span id="page-19-2"></span>**2.2.5 Interaction with basic software**

*Dependencies:* [\[RS\\_SWCT\\_00030\]](#page-12-3)

–

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.9 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.9 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.9

*Dependencies:* [\[RS\\_SWCT\\_00010\]](#page-11-3), [\[RS\\_SWCT\\_00020\]](#page-11-4)

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

c

c

*Dependencies:* [\[RS\\_SWCT\\_00160\]](#page-14-2), [\[RS\\_SWCT\\_00200\]](#page-16-2)

<span id="page-19-3"></span>**[RS\_SWCT\_02020] Bottom-up design of CompositionTypes shall be supported** d

<span id="page-19-5"></span>**[RS\_SWCT\_02030] Specification of Communications shall be supported** d

<span id="page-19-4"></span>**[RS\_SWCT\_02060] Interaction with basic software shall be considered** d

20 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-20-3"></span>**[RS\_SWCT\_02080] Designing a Sensor Actuator Component shall be supported**

<span id="page-20-1"></span>**2.2.7 Data-consistency for communication among RunnableEntities**

<span id="page-20-5"></span>**[RS\_SWCT\_02100] Definition of physical units shall be supported** d

21 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-20-4"></span>**[RS\_SWCT\_02090] Data-consistency for communication among RunnableEnti-**

<span id="page-20-0"></span>**2.2.6 Sensor Actuator Components**

–

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.14 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.14 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.14

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.20 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.20 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.20

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.21 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.21 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.21

–

d

c

*Dependencies:* –

**ties shall be supported** d

*Dependencies:* [\[RS\\_SWCT\\_00010\]](#page-11-3)

–

*Supporting Material:*

*Supporting Material:*

<span id="page-20-2"></span>**2.2.8 Physical units**

*Dependencies:* –

*Supporting Material:*

c

c

<span id="page-21-0"></span>**2.2.9 Comments**

*Dependencies:* –

*Supporting Material:*

c

<span id="page-21-3"></span>**[RS\_SWCT\_02110] Definition of comments shall be supported** d

<span id="page-21-1"></span>**2.3 Category: Software Component Template Requirements**

This section defines requirements from various AUTOSAR Work Packages, e.g. WP

**[RS\_SWCT\_03000] The SW-Component template shall support compositions** d

22 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

SW-Component(s) as a component, which may also be aggregated.

*Description:* The SW-Component template must allow the aggregation of existing

*Dependencies:* [\[RS\\_SWCT\\_02020\]](#page-19-3), [\[RS\\_SWCT\\_00160\]](#page-14-2)

*Description:* See use case in [\[5\]](#page-8-4), chapter 3.2.22 *Rationale:* See use case in [\[5\]](#page-8-4), chapter 3.2.22 *Use Case:* See use case in [\[5\]](#page-8-4), chapter 3.2.22

–

Methodology and Configuration etc.

–

<span id="page-21-2"></span>**2.3.1 Compositions**

*Rationale:* –

*Use Case:*

*Supporting Material:*

c

**[RS\_SWCT\_03010] The SW-Component template shall support interfaces** d

**[RS\_SWCT\_03040] The SW-Component template shall support description of the**

*Description:* The SW-Component Template must allow linking of the SW-Component to a

<span id="page-22-3"></span>**[RS\_SWCT\_03045] The SW-Component template shall allow enabling of RTE-**

5

23 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The Software Component Template shall provide means to request, that the RTE activates the feature to pass the activating RTE-Event to the called Runnable Entity. The request shall be available per Runnable Entity.

"...components are in theory exchangeable as long as they implement the same logic and provide the same public communication..." Thus the functionality / logic of a SW-Component should be describable..

formal description of its behavior.

**Feature to get the activating RTE-Event of Runnable Entity** d

*Use Case:* Exchange / compatibility of SW-components

*Dependencies:* [\[RS\\_SWCT\\_02010\]](#page-18-3), [\[RS\\_SWCT\\_00010\]](#page-11-3), [\[RS\\_SWCT\\_00020\]](#page-11-4)

The SW-Component template must allow specifying interfaces independently from the SW Components. (A definition might exist even if no component uses

<span id="page-22-0"></span>**2.3.2 Interfaces**

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-22-1"></span>**2.3.3 Behavior**

**behavior** d

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-22-2"></span>**2.3.4 RTE Events**

*Description:*

–

c

*Rationale:* –

it.)

–

4

<span id="page-23-1"></span>**[RS\_SWCT\_03046] The SW-Component template shall support instance specific**

*Description:* The Software Component Template shall provide means to describe instance

**[RS\_SWCT\_03050] The SW-Component template shall support the definition of**

multiple SW-Component(s) on one ECU or networked ECUs.

24 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Rationale:* The information needs to be sufficient to enable/support scheduling of

RTE-Events for this Runnable Entity.

In case the RTE-Api is not required by the Runnable Entity code it shall not be

A Runnable Entity is defined to be activated by a "TimingEvent" as well as by a "DataReceivedEvent". During the execution of the Runnable Entity the code needs to distinguish which activation source actually triggered the execution.

Reuse of components in different cycles, i.e. the execution of a timing event is determined by the time base of the controller individually for each instance of a

The SW-Component Template must contain enough information, as far as the component can provide, for generating the runtime environment and integrating

available and the generated RTE shall not keep track of the activating

*Rationale:*

*Use Case:*

*Supporting Material:*

**RTE-Events** d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-23-0"></span>**2.3.5 Schedulability**

**schedulability** d

*Description:*

*Use Case:*

*Supporting Material:*

c

c

*Dependencies:* –

–

*Rationale:* s. Use Case

–

components

*Dependencies:* [\[RS\\_SWCT\\_00090\]](#page-13-3)

–

specific RTE-Events.

software component.

<span id="page-24-1"></span>**[RS\_SWCT\_03055] The SW-Component template shall support optional configu-**

The software component configuration shall support specifying optional configuration information for each implemented RunnableEntitiy to describe

• which other RunnableEntities are invoked from within an ExclusiveArea or

configuration time. The goal is to prevent deadlocks by providing warnings to the implementer in case of possible conflicts when resources are shared

The Software Component Template shall support the exchange of supporting information to configure the implicit communication behavior of the RTE according the requirements of the Software Components. The information can be defined first time at the design of a Atomic Software Component but can be added as well if compositions are created. For example, stable data are typically expected for Runnable Entitys of several Atomic Software

• which ExclusiveAreas are used in a nested way by the entity and

The additional configuration information can be checked by a tool at

<span id="page-24-2"></span>**[RS\_SWCT\_03065] The Software Component Template shall support the defini-**

This can conceptually be condensed to two basic use cases:

25 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

• stable data during the execution of a group of Runnable Entities

• coherent data consumption and propagation for a group of Data Prototypes

*Rationale:* Ensure correct environmental behavior for Software Components.

**ration of ExclusiveArea usage within RunnableEntities** d

nested ExclusiveArea.

between different RunnableEntities.

<span id="page-24-0"></span>**2.3.6 Runnable Entities**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

*Use Case:* – *Dependencies:* –

–

**tion of implicit communication behavior** d

Components.

–

<span id="page-25-0"></span>**2.3.7 Needed and usable sensors and actuators**

**needed and usable sensors and actuators** d

–

–

provided

*Description:*

*Supporting Material:*

<span id="page-25-1"></span>**2.3.8 Variants**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-25-2"></span>**2.3.9 Modes**

*Description:*

c

d

c

*Rationale:* – *Use Case:* – *Dependencies:* –

**[RS\_SWCT\_03090] The SW-Component template shall support the definition of**

• enumerating the sensors / actuators that can be used

<span id="page-25-3"></span>**[RS\_SWCT\_03100] The SW-Component template shall support variant handling**

*Description:* The SW-Component template must allow specifying the different variants of a

SW-Component e.g. SW Configuration.

**[RS\_SWCT\_03110] The SW-Component template shall support modes** d

5

26 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The SW-Component template must provide some simple means to define modes. The name of the mode is the most important attribute that has to be

• referencing external descriptions of sensors / actuators for a SW-Component

The SW-Component Template must allow: • listing the required sensors / actuators

4

<span id="page-26-0"></span>**[RS\_SWCT\_03115] The SW-Component template shall support mapping of mode**

**[RS\_SWCT\_03120] The SW-Component template shall support dependency on**

27 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

A receiving Software Component has to be connected to a Mode Manager providing a ModeDeclarationGroup with different ModeDeclarations than the

SW-Component must provide a matrix where the runnable entities and ports are enabled or disabled depending on the modes coming from the State

A SW-Component can change its active interface due to the different modes provided by the State Managers. There could be a different communication behavior in the diagnostic mode than in the normal operational mode.

*Description:* The Software Component Template shall support the mapping of Mode

SW-Component.

Declarations.

user.

Managers.

–

–

–

*Rationale:* s. Use Case

The assumption from the SW-Component point of view is that State Managers are using a Standardized AUTOSAR Interface to influence the SW-Component and also provide an interface to get requests and confirmations from the

*Rationale:*

*Supporting Material:*

**declarations** d

*Use Case:*

*Supporting Material:*

**modes** d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

*Dependencies:* –

c

*Use Case:* – *Dependencies:* –

<span id="page-27-2"></span>**[RS\_SWCT\_03202] The SW-Component template shall support enabling SWCs**

*Use Case:* Use cases which require a control of the basic software and runnable execution

<span id="page-27-3"></span>**[RS\_SWCT\_03203] The SW-Component template shall support propagation of**

*Description:* A mode can affect SWCs located on several ECUs. Therefore by configuration the mode information must be propagated to several ECUs.

*Use Case:* All use cases which require controlling the basic software and runnable control.

<span id="page-27-1"></span>**[RS\_SWCT\_03130] The SW-Component template shall support connections be-**

5

28 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The Software Component Template shall support means to define connections

between compatible PortInterfaces irrespective from the names of the

Support work-share in large inter-company development groups. (Short) Names are not necessarily coordinated defined in distributed development. But Short Names are relevant for SWC implementation and shouldn't be change

*Rationale:* See "Vehicle and Application Mode Management Concept".

*Rationale:* See "Vehicle and Application Mode Management Concept".

depending on mode information.

If configured, on each ECU one or several ECUs SWCs can request a mode. The mode request is propagated to a specific functionality, which is responsible

to control the affected BSW according to the mode requests received.

**to request dedicated modes** d

*Dependencies:* [\[RS\\_SWCT\\_03200\]](#page-38-2)

*Dependencies:* [\[RS\\_SWCT\\_03200\]](#page-38-2)

–

<span id="page-27-0"></span>**2.3.10 Connections between PortInterfaces**

PortInterface Elements.

just for the need of defining a connection.

–

*Description:*

*Supporting Material:*

*Supporting Material:*

c

**mode information** d

**tween PortInterfaces** d

*Dependencies:* [\[RS\\_SWCT\\_00200\]](#page-16-2)

*Description:*

*Rationale:*

*Use Case:*

c

4

<span id="page-28-0"></span>**[RS\_SWCT\_03135] The SW-Component template shall support record type sub-**

subset of the elements contained in the provide port.

<span id="page-28-1"></span>**[RS\_SWCT\_03136] The SW-Component template shall support record type sub-**

29 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The Software Component Template shall support that ports are connected which are typed by different interfaces and where elements of the provide port are typed by composite data types, while elements of the require port are typed

subset of the provided data.

specific receiver.

by primitive types.

*Rationale:* see [\[RS\\_SWCT\\_03135\]](#page-28-0) *Use Case:* see [\[RS\\_SWCT\\_03135\]](#page-28-0)

–

–

**setting with primitive types** d

The Software Component Template shall support that ports are connected which are typed by different interfaces and where elements of the provide port are typed by composite data types, which composite elements are mapped to elements of the require port. Hereby the require port might contain only a

Since the handling of data in a consistent manner requires using a record type, it shall be allowed at the receiver of a RecordType to only receive a subset of the sent record data elements. Since different receivers do require a different

4 wheel speed signals and the movement direction signal are provided in one record. If a receiver is only interested in the movement direction information all of the other information from this record does not have to be considered at this

*Supporting Material:*

**setting** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:* –

c

–

<span id="page-29-0"></span>**2.3.11 Conditional existence of Prototypes due to variant handling**

*Rationale:* Conditional data flow depended from system configuration.

**tence of PortPrototypes** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

interfaces.

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

**existence of ComponentPrototypes** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

configurations.

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

c

**types in an interface** d

c

PortPrototypes.

<span id="page-29-1"></span>**[RS\_SWCT\_03140] The SW-Component template shall support conditional exis-**

*Description:* The AUTOSAR Meta Model shall support the description of conditional existent

<span id="page-29-2"></span>**[RS\_SWCT\_03141] The SW-Component template shall support the conditional existence of data element prototypes, operation prototypes, parameter proto-**

*Rationale:* Conditional data, services and calibration characteristics differ between system

<span id="page-29-3"></span>**[RS\_SWCT\_03142] The SW-Component template shall support the conditional**

*Rationale:* Conditional use of ComponentPrototypes depended from system configuration.

30 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Description:* The SWCT shall support the description of conditional existence

ComponentPrototypes.

The SWCT shall support the description of conditional existence of data element prototypes, operation prototype and parameter prototypes in

<span id="page-30-2"></span>**[RS\_SWCT\_03143] The SW-Component template shall support the conditional**

<span id="page-30-3"></span>**[RS\_SWCT\_03144] The SW-Component template shall support a configurable**

*Rationale:* Smart adaptation of interfaces to the number of existing system parts.

*Use Case:* Adjustment of interfaces to configurable number of cylinders or number of

<span id="page-30-1"></span>**2.3.13 Attributes swMinAxisPoints and swMaxAxisPoints shall be adjustable by**

<span id="page-30-4"></span>**[RS\_SWCT\_03148] Attributes swMinAxisPoints and swMaxAxisPoints shall be**

*Description:* The Attributes swMinAxisPoints and swMaxAxisPoints shall be adjustable by a

*Rationale:* Adjustment of calibration axis to configurable number of cylinders or number of

5

31 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Description:* The SWCT shall support the description of conditional existence

*Rationale:* Conditional data flow depended from system configuration.

*Description:* The SWCT shall support configurable Size of Arrays. (maxNumberOfElements).

cylinder banks.

**an System Constant Definition**

**adjustable by an System Constant Definition** d

cylinder banks.

System Constant Definition.

**existence of ConnectorPrototypes** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

<span id="page-30-0"></span>**2.3.12 Configurable size of Arrays**

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

*Use Case:*

*Supporting Material:*

**size of arrays** d

*Supporting Material:*

*Use Case:*

c

c

ConnectorPrototypes.

4

<span id="page-31-2"></span>**[RS\_SWCT\_03149] The SW-Component template shall support the conditional**

<span id="page-31-3"></span>**[RS\_SWCT\_03150] The SW-Component template shall support the conditional**

*Description:* The SWCT shall support the description of conditional existence of RTEEvent.

32 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Rationale:* Adaptation of algorithms depended from System Configuration.

*Description:* The SWCT shall support the description of conditional existence

*Rationale:* Adaptation of algorithms depended from System Configuration

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

**existence of RunnableEntitys** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

**existence of RTEEvents** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

–

–

<span id="page-31-0"></span>**2.3.14 Conditional existence of RunnableEntitys**

RunnableEntitys.

<span id="page-31-1"></span>**2.3.15 Conditional existence of RTEEvents**

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

c

c

<span id="page-32-0"></span>**2.3.16 Conditional existence of InterRunnableVariables**

InterRunnableVariables.

<span id="page-32-1"></span>**2.3.17 Conditional accessibility for measurement**

measurement tools.

resource optimization.

<span id="page-32-2"></span>**2.3.18 Conditional existence of parameter prototypes**

*Description:* The SWCT shall support the description of conditional existent

*Rationale:* Adaptation of algorithms depended from System Configuration.

**existence of InterRunnableVariables** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

**accessibility for measurement** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

**existence of parameter prototypes** d

prototypes.

–

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

c

<span id="page-32-3"></span>**[RS\_SWCT\_03151] The SW-Component template shall support the conditional**

<span id="page-32-4"></span>**[RS\_SWCT\_03152] The SW-Component template shall support the conditional**

*Description:* The SWCT shall support the description of conditional accessibility for external

<span id="page-32-5"></span>**[RS\_SWCT\_03153] The SW-Component template shall support the conditional**

5

33 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Description:* The SWCT shall support the description of conditional existent parameter

*Rationale:* Adaptation of algorithms depended from System Configuration.

*Rationale:* Switch off ability of measurability of elements in later development steps for

4

<span id="page-33-1"></span>**[RS\_SWCT\_03154] The SW-Component template shall support conditional ports**

If a particular SWC is available, then the interface must be implemented, i.e. is a core interface; the presence of such elements depend only on the vehicle

• A Port associated to a SW-Component is said as being a Provider "Conditional" Port if a certain condition is fulfilled that justifies that the corresponding information needs to be sent by this SW - Component. Such conditions can be the presence of a certain SW –Component on board the vehicle, the presence of a certain function within a SW – Component that is present, a particular safety concept, etc ... In that case, the condition has to

• A Port associated to a SW-Component is said as being a Receiver "Conditional" Port if a certain condition is fulfilled that justifies that the corresponding information needs to be received by this SW-Component. Such conditions can be the presence of a certain function within this SW-Component, etc ... In that case, the condition has to be indicated

*Use Case:* [VH30] Support of connection of ports with different names, [VH31] Support of

34 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

**for software components** d

–

<span id="page-33-0"></span>**2.3.19 Support of conditional ports for SW-C**

configuration

precisely.

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

–

core ports for SW-C.

be indicated precisely.

<span id="page-34-0"></span>**2.3.20 Support of Interfaces with different resolutions**

**different resolutions** d

*Dependencies:* [\[RS\\_SWCT\\_03100\]](#page-25-3)

<span id="page-34-1"></span>**2.3.21 Fixed data exchange**

–

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**change** d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* –

c

<span id="page-34-2"></span>**[RS\_SWCT\_03155] The SW-Component template shall support interfaces with**

it can be very sizing for the communication network bus.

<span id="page-34-3"></span>**[RS\_SWCT\_03170] The SW-Component template shall support fixed data ex-**

tuning engineer are implemented as const calibration.

([RS\_BRF\_00157])

parameter

–

Fixed data (macros) and calibration are handled by a unique parameter interfaces. Compatibility rules allow to interconnect data, fixed data, constant, calibration and NV data. Current situation: Fixed data that do not change frequently are implemented as macros. Fixed data that can be changed by

• UC1: the integrator wants to fix the value of an input data of a SWC

• UC2: a SWC produces a fixed data that is set in the SWC template • UC3: the integrator wants to definitively set the value of a calibration

35 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

For some signals in the MasterTable the resolution seems too high, especially in case these signals would eventually be exchanged by 2 ECU's, because then

• some Torque signals sent by a 10.2 SW-C to a 10.3 SW-C are 22 bits. It is too much for 10.3, but at the same type, this signal is probably used

• some 10.3 internal signals (only exchanged by 2 SW-C's within chassis domain) have a high resolution for premium cars, whereas for more

internally between 2 SW-C's in 10.2, which justifies their definition of 22 bits.

"standard" cars, a lower resolution (for instance, 8 bytes instead of 16) would be "enough". As this high resolution would induce some additional costs, we cannot be satisfied with using this high resolution for these "standard" cars.

<span id="page-35-0"></span>**2.3.22 M2 support for definition of calibration datasets**

values for the calibration process.

result of the calibration process.

for a particular calibration parameter

values shall be related to SWCT names.

<span id="page-35-2"></span>**[RS\_SWCT\_03180] The SW-Component template shall support SAE J1939 Pro-**

*Description:* Subset of selected SAE J1939 protocol features to allow proper communication

5

36 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

with multiple networks, including SAE J1939.

The requested subset of SAE J1939 functionality will allow integration and communication with J1939 CAs. Many Truck OEMs needs to maintain systems

from previous projects.

within a project.

<span id="page-35-1"></span>**2.3.23 Support of SAE J1939 Protocol Features**

with SAE J1939 components.

**calibration datasets** d

*Rationale:* –

*Dependencies:* –

**tocol Features** d

*Rationale:*

–

*Supporting Material:*

c

*Description:*

*Use Case:*

<span id="page-35-3"></span>**[RS\_SWCT\_03175] The SW-Component template shall support the definition of**

Need to augment the common approach to specify initial values. The

also possible to consider initial values of DataElementPrototypes.

specification of initial values might not be limited to Calibration Parameters.It is

• UC1: Provide initial values for calibration parameter types. Predefine start

• UC2: Provide initial values for calibration parameter instances. Utilizes the

• UC3: Provide multiple sets of initial values. The initial values are often taken

• UC4: Provide initial values in multiple domains (physical and coded). Allow to transfer values between different projects. Maintain highest accuracy

• UC5: Support "'Variant coding"'. "'Variant coding"' provides multiple values

• UC6: Provide initial values related to SWCT names. It appears that there are various name domains. To support a comprehensive methodology, initial

4

Therefore support of J1939 is mandatory for Truck OEMs.

<span id="page-36-0"></span>**2.3.24 Need data type and access support for arrays of variable number of ele-**

<span id="page-36-2"></span>**[RS\_SWCT\_03181] The SW-Component template shall support arrays of variable**

<span id="page-36-1"></span>**2.3.25 Need data type and access support for byte arrays of variable number of**

<span id="page-36-3"></span>**[RS\_SWCT\_03182] The SW-Component template shall support byte arrays of**

5

37 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

without the zero termination semantics.

*Rationale:* See Support of SAE J1939 Protocol Features

*Use Case:* Signal modeling in e.g. ECUID.

Add support for a primitive type byte arrays of variable size with no termination or a configurable termination. The handling shall be comparable to strings but

Add support for array of complex type, with variable number of elements (0 .. maxNumberOfElements). Arrays containing a variable number of data sets to access COM signal groups where only the first few signals are really available.

• Use Case A: Existing SAE J1939 off-the-shelf components can be integrated

• Use Case B: SAE J1939 protocol is an industry standard in many markets.

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c

c

*Dependencies:* –

or reused.

**ments within the maximum size**

**number of elements within the maximum size** d

*Use Case:* Use case: Signal modeling in DM1.

*Dependencies:* [\[RS\\_SWCT\\_03180\]](#page-35-2)

**elements**

**variable number of elements** d

–

*Rationale:* See Support of SAE J1939 Protocol Features

–

4

<span id="page-37-0"></span>**2.3.26 Ability to publish/specify the diagnostic capabilities and its resources of**

<span id="page-37-1"></span>**[RS\_SWCT\_03190] The SW-Component template shall support the ability to pub-**

in AUTOSAR) Read only access for diagnostics testers

• DiagnosticMonitor (represents the detection of a DTC/event)

*Use Case:* SWC designer should be able to publish/specify diagnostic capabilities and its resources (e.g. ports, data elements, service needs, etc.)

38 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The SWC designer need to be able to publish and specify the relationship of diagnostic capabilities and its resources (e.g. ports, data elements, service needs, etc.) These diagnostic capabilities cover the following aspects:

• Current value of a signal (which is represented as a VariableDataPrototype

• IOcontrol of a IO-signal (which is ... e.g. in a Sensor/Actuator SWC) Read

• Parameter (which is represented as a ParameterDataPrototype e.g. for CalibrationParameter) Read and Write access for diagnostic testers • DiagnosticRoutine (which is represented ...) RoutineControl access for

**lish/specify the diagnostic capabilities and its resources of an SWC** d

and control access for diagnostic testers

diagnostic tester

*Dependencies:* [\[RS\\_SWCT\\_03180\]](#page-35-2)

**an SWC**

–

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

–

*Supporting Material:*

c

c

<span id="page-38-0"></span>**2.3.27 Add support for Vehicle and Application Mode Management Concept**

**plication mode management** d

*Description:*

*Dependencies:* –

–

<span id="page-38-1"></span>**2.3.28 Add support for Portgroups**

PortGroups

*Dependencies:* [\[RS\\_SWCT\\_03200\]](#page-38-2)

–

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

<span id="page-38-2"></span>**[RS\_SWCT\_03200] The SW-Component template shall support vehicle and ap-**

The SWC Template is affected by the following features:

required by the same functionality.

• Propagation of Mode Information

• Enable SWCs to request dedicated Modes

One sub-requirement per feature is created. *Rationale:* See "Vehicle and Application Mode Management Concept". *Use Case:* See "Vehicle and Application Mode Management Concept".

<span id="page-38-3"></span>**[RS\_SWCT\_03201] The SW-Component template shall support Portgroups** d

39 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Rationale:* See "Vehicle and Application Mode Management Concept".

PortGroups shall represent the concept of users of the communication

management in the VFB (internal behavior) and shall be used to group ports of a SWC that are required by the same functionality. These ports will logically be one COMM-user. A PortGroup shall communicate with the COMM as one user.

It is common use cases that a software component has some ports that have to be highly available and some ports that are required only for some special functionality. This could be realized by grouping these ports into two

• PortGroups shall represent the concept of users of the communication

management in the VFB and shall be used to group ports of a SWC that are

<span id="page-39-3"></span>**[RS\_SWCT\_03210] The SW-Component template shall support integrity and scal-**

*Description:* Specify means to connect ports with incompatible interfaces and to use lower

<span id="page-39-1"></span>**2.3.30 Need to add application data type on top of implementation data type**

<span id="page-39-2"></span>**[RS\_SWCT\_03215] The SW-Component template shall define the need to add**

*Description:* Define two different breeds of AUTOSAR data types; ApplicationDataType and

• ApplicationDataType should be used whenever something "physical" is at stake. ApplicationDataType is not limited to physical attributes, no bit-size,

• ImplementationDataType formalize implementation aspects of data types e.g. pointer. This is needed for e.g. debugging concepts. Can also be used

Need to redefine the data type concept in AUTOSAR to support the usage of types on a "physical/application level" apart from the usage of types on an

Software-Components may use a mixture of ApplicationDataTypes and

40 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**application data type on top of implementation data type** d

for specifying data mapping.

ImplementationDataTypes where applicable.

ImplementationDataType.

endianess, etc.

"implementation level". *Dependencies:* [\[RS\\_SWCT\\_00070\]](#page-12-2), [\[RS\\_SWCT\\_00080\]](#page-12-4)

–

*Rationale:* Be able to ensure that the port interface conversions between SWC are

resolution data types for low bandwidth inter-ECU communication.

The engineer shall be able to connect ports with incompatible interfaces without any need for explicitly specifying a conversion formula. The re-scaling of the data shall be done automatically. The engineer shall be able to select an alternative data type if data is communicated inter-ECU instead of intra-ECU. The conversion between the internal data type and the data type sent over the network shall be done automatically. Maintain integrity of re-scaled/converted

<span id="page-39-0"></span>**2.3.29 Integrity and Scaling at Ports**

consistent.

data.

–

**ing at ports** d

*Use Case:*

*Supporting Material:*

*Use Case:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* –

<span id="page-40-2"></span>**[RS\_SWCT\_03216] The SW-Component template shall support application data**

• Application types are used to check interface compatibility.

<span id="page-40-3"></span>**[RS\_SWCT\_03217] The SW-Component template shall support implementation**

41 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

• Implementation types represent the data types communicated between

• It shall be possible to model all Service Interfaces with implementation types

• It shall be possible to model AR debug variables with implementation types. • It shall be possible to use implementation types in port interfaces without

• It shall be possible to model all BSW Interfaces with implementation types. • An implementation type can be specified independently of any application

with application types.

See [\[RS\\_SWCT\\_03215\]](#page-39-2)

SWCs and RTE.

needing application types.

See [\[RS\\_SWCT\\_03215\]](#page-39-2)

only.

types.

*Rationale:* See [\[RS\\_SWCT\\_03215\]](#page-39-2) *Use Case:* See [\[RS\\_SWCT\\_03215\]](#page-39-2) *Dependencies:* [\[RS\\_SWCT\\_03215\]](#page-39-2)

• It shall be possible to model a VFB system (without Services) completely

• Application types are used to describe semantics (unit, compuMethod, name) as well as data structure from the application perspective.

<span id="page-40-0"></span>**2.3.31 Application data type**

*Rationale:* See [\[RS\\_SWCT\\_03215\]](#page-39-2) *Use Case:* See [\[RS\\_SWCT\\_03215\]](#page-39-2) *Dependencies:* [\[RS\\_SWCT\\_03215\]](#page-39-2)

<span id="page-40-1"></span>**2.3.32 Implementation data type**

**type** d

*Description:*

*Supporting Material:*

**data type** d

*Description:*

*Supporting Material:*

c

c

<span id="page-41-0"></span>**2.3.33 Data Types for Primitive Data Mapping**

UINT8 array.

<span id="page-41-1"></span>**2.3.34 Allow Communication Attributes on Compositions**

belonging to a CompositionType.

provided by the OEM).

**primitive data mapping** d

*Use Case:* s. Rationale

**tributes on compositions** d

–

*Dependencies:* –

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:*

c

<span id="page-41-3"></span>**[RS\_SWCT\_03218] The SW-Component template shall support data types for**

<span id="page-41-2"></span>**[RS\_SWCT\_03220] The SW-Component template shall allow communication at-**

*Description:* Specify means to connect ports with incompatible interfaces and to use lower

*Rationale:* Allow the exchange of Software Component descriptions which contain empty compositions and still describe the communication attributes.

resolution data types for low bandwidth inter-ECU communication.

Today (AR rel. 3.1) it is forbidden to attach ComSpecs to a PortPrototype

This is a strong restriction in use-cases where not the complete information of a system shall be exchanged (e.g. the OEM provides a description of parts of the Software (especially the communication related parts) and the Supplier does introduce his AtomicSoftwareComponents in the predefined containers

It should be possible to transport the requirements on the ComSpec even when

5

no AtomicSoftwareComponentType is available yet. When the actual AtomicSoftwareComponentType is added the ComSpec shall be attached (manually or tool supported) to the AtomicSoftwareComponentType's

5

42 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The Software Component Template shall provide means to define the criteria for Data Types, which can be used for the Primitive Data Mapping. The criteria shall be defined for ApplicationDataTypes and ImplementationDataTypes.

The System Template allows for a Primitive Data Mapping of arrays if they fulfill the UINT8 array criteria. Unfortunately there are no definitions what the criteria are which make an Application- or Implementation Data Type compatible to a

4

The RTE Generation should only consider the ComSpec at the

AtomicSoftwareComponentType's PortPrototypes.

<span id="page-42-0"></span>**2.3.35 Allow Port Specific Configuration of Data Transformation Properties**

<span id="page-42-2"></span>**[RS\_SWCT\_03221] The SW-Component template shall allow port specific config-**

*Rationale:* Some properties of transformers used for inter-ECU communication are not

<span id="page-42-3"></span>**[RS\_SWCT\_03222] The SW-Component template shall support error notification**

*Description:* The Software Component Template shall provide means to configure the error

*Use Case:* Safety related SWCs react on errors during safety-checks in the transformation. 5

43 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

The SW-Component template shall allow port specific configuration of data transformation properties which will specify properties of the transformers used

The same safety related signal is received by two SW-components inside an ECU. The two SW-Components have different safety requirements with different acceptance criteria. The signal might be unsafe for one SW-C but still

PortPrototypes.

*Dependencies:* [\[RS\\_SWCT\\_00160\]](#page-14-2)

–

**uration of data transformation properties** d

for inter-ECU communication.

signal but port specific.

safe for the other SW-C.

<span id="page-42-1"></span>**2.3.36 Error notification of data transformation**

notification of data transformation. *Rationale:* SWCs might want to react on transformation errors.

**for transformed data communication** d

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

4

4

<span id="page-43-2"></span>**[RS\_SWCT\_03225] The SW-Component template shall support an enhanced non-**

Ensure data consistency by defining an NvBlockComponent with

<span id="page-43-3"></span>**[RS\_SWCT\_03230] The SW-Component template shall support documentation**

• structuring (e.g. paragraph, list, cross-references)

5

44 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

• validation and identification of document parts

Specify means to be able to provide documentation of M1 artifacts that

sender-receiver interfaces that will be provided to the SW-Components. By using one common NvBlockComponent the amount of RAM needed for keeping RAM copies of the NvData in each SW Component decreases.

One use case is to provide a really efficient (both memory and calculation) for Nv memory accesses from only one SW Component in the ECU. The other use case concerns providing a NvBlockComponent that can be used as Nv memory interface from many SW Components. This common Nv memory interface can ensure consistency and configuration means for all SW components in the

*Description:* Specify means to define and configure one NvBlockComponent that all SW Components in one ECU can use to access NvData.

*Dependencies:* –

–

**volatile (NV) memory interface** d

ECU.

<span id="page-43-1"></span>**2.3.38 Documentation of M1 artifacts**

supports:

• content focus

–

*Dependencies:* [\[RS\\_SWCT\\_00030\]](#page-12-3), [\[RS\\_SWCT\\_00070\]](#page-12-2)

<span id="page-43-0"></span>**2.3.37 Enhancing the Non-Volatile (NV) memory interface**

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**of M1 artifacts** d

*Description:*

c

c

4

• more precise and clear documentation of M1 artifacts

*Use Case:* The OEM or supplier need to be able to provide a more efficient, precise and

<span id="page-44-1"></span>**[RS\_SWCT\_03240] The SW-Component template shall support end-to-end com-**

45 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

*Rationale:* Adding these properties will allow protected end-to-end communication

*Use Case:* The OEM or supplier need to be able to specify protected end-to-end communication between SW components.

It shall be possible to assign a unique data ID to a specific communication path (in the context of an ECU) and also the selection of a E2E Profile ID shall be

The details of the end-to-end protection in AUTOSAR are described in [\[6\]](#page-8-5)

clearer documentation of M1 artifacts.

• more efficient documentation information exchange among stakeholders

• easier and faster integration of new team member working on artifacts

• more efficient maintenance of the M1 artifacts' documentation

Adding this will allow:

*Dependencies:* [\[RS\\_SWCT\\_02110\]](#page-21-3), [\[RS\\_SWCT\\_02060\]](#page-19-4)

<span id="page-44-0"></span>**2.3.39 Support end-to-end communication protection**

between SW components.

supported.

*Dependencies:* [\[RS\\_SWCT\\_00010\]](#page-11-3)

–

**munication protection** d

*Description:*

*Supporting Material:*

c

*Rationale:*

*Supporting Material:*

c

<span id="page-45-2"></span>**[RS\_SWCT\_03241] The SW-Component template shall support partial network-**

*Description:* Software Component Template shall support the definition of Virtual Function

*Rationale:* Partial networking is supported by means of a Virtual Function Cluster (VFC)

<span id="page-45-3"></span>**[RS\_SWCT\_03250] The SW-Component template shall support bidirectional**

• can access the same data element for reading and writing,

Software algorithms requiring produced data as well as an input.

• can trigger own runnables incase of mode switch and

*Use Case:* A software component produces a data which is as well input for the own

46 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

support that the own software component

• can invoke own server runnables,

• can trigger own runnables.

algorithm for the next iteration.

semantic.

data.

–

The Software Component Template shall support ports which are expressing the combined semantic of require and provide ports. This kind of port shall

Further on a bidirectional data flow shall be possible if such require and provide port is connected to other ports with provide, require or provide and require

NvBlockComponents do typically provide read and write access to the same

react on the current status of the VFC.

A VFC defines all ports, which participate in the communication of a partial network. Some ports control the VFC-behavior and other ports read out and

<span id="page-45-0"></span>**2.3.40 Partial Networking**

Clusters (VFC).

on VFB Level.

–

<span id="page-45-1"></span>**2.3.41 Bidirectional communication**

**ing** d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

**communication** d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-46-2"></span>**[RS\_SWCT\_03260] The SW-Component template shall support rule-based initial-**

*Description:* The Software Component Template shall provide means to define rule-based

*Rationale:* DataPrototypes may require a high volume of initialization data (in terms of

<span id="page-46-3"></span>**[RS\_SWCT\_03270] The SW-Component template shall support overriding the**

The Software Component Template shall support the ability to override the applicable period of a time periodic runnable entity activation for particular

Reuse of components in different time rasters. As an example there might be a component providing a closed loop controller. This component can be applied to slow and fast control paths. As the time base of the controller is derived from

the scheduling it should be possible to specify this on an instance level.

47 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

terms of initialization values.

instances of a software component. *Rationale:* Support closed loop controllers with different time base.

initialization of DataPrototypes, whose data type is of an array-nature.

AUTOSAR XML). This can be improved by a rule-based initialization of arrays.

For example, an ApplicationArrayDataType that has 100 elements would need to be initialized such that for each element a dedicated initial value is provided. In the most prominent cases the majority of these elements are initialized with an identical value (e.g. 0) and only the first few elements differ in

<span id="page-46-0"></span>**2.3.42 Initialization of Data**

**ization of arrays** d

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:* –

–

<span id="page-46-1"></span>**2.3.43 Instance specific timing**

**activation period time on instance level** d

–

<span id="page-47-1"></span>**[RS\_SWCT\_03280] The SW-Component template shall support the description**

<span id="page-47-2"></span>**[RS\_SWCT\_03281] The SW-Component template shall support post-build hook-**

*Rationale:* To support the use of post-build hooking the SWC must include use of the rapid

48 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

the bypass data flow between the bypass points.

and with different bypass tools.

implement the bypass scenario.

The Software Component Template shall support the description of bypass points and bypass scenarios at software component level. A bypass consists in reading/modifying/writing a data for testing or rapid prototyping purposes. A bypass point is a place in the logical data flow where the bypass can be

implemented. A bypass scenario is composed of bypass points and represents

To support the exchange of bypass requirements between the OEM and the ECU supplier. To support re-use of bypass configuration over different projects

An OEM provides to an ECU supplier the description of the bypass points that the ECU shall support. The ECU supplier configures the ECU to support the bypass points and delivers the ECU and a bypass tool to the OEM. The OEM provides to the bypass tool the description of a bypass scenario based on the bypass points available in the ECU. The bypass tool interacts with the ECU to

The Software Component Template shall the support post-build hooking tools for rapid prototyping through the specification of the required rapid prototyping memory interface. The rapid prototyping memory interface mandates a code generation strategy that includes a write-read cycle which provides an unambiguous point at which rapid prototyping tools can modify the value

<span id="page-47-0"></span>**2.3.44 Rapid Prototyping support**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* . *Dependencies:* –

c

*Dependencies:* –

–

**ing tools for rapid prototyping** d

–

subsequently used.

prototyping memory interface.

**of bypass points and bypass scenarios** d

<span id="page-48-2"></span>**[RS\_SWCT\_03282] The SW-Component template shall support the description**

represents the data flow between the service points.

*Rationale:* To support the use of service-based bypass the SWC must include manually

<span id="page-48-1"></span>**[RS\_SWCT\_03290] The SW-Component template shall support the initialization**

*Rationale:* This requirement has been realized by tool vendors without being standardized

49 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

of complexity for this simple circumstance.

The Software Component Template shall provide means to define a

mechanism for initialization of runnables without using the AUTOSAR Mode

A function developer delivers a set of runnables, where some of them are created for initialization purposes. This shall be described without using the AUTOSAR Mode Management feature, since this would introduce a new level

assigned service points which must be documented in the SWCT.

The Software Component Template shall support the description of service points and associated rapid prototyping scenarios at RTE Event level within a software component. A service point is a location where one or more rapid prototyping service functions provided by an rapid prototyping service

component are invoked. An rapid prototyping service function is an invocation of a function provided by a rapid prototyping service component where data is sampled and/or stimulated. An rapid prototyping service component is an AUTOSAR or vendor specific BSW module providing an rapid prototyping service. An rapid prototyping scenario is composed of service points and

An OEM provides to an ECU supplier the description of the service points that the ECU shall support for a SWC. The ECU supplier configures the ECU to support the service points and delivers the ECU and a service component to

**of service points and rapid prototyping scenarios** d

the OEM.

–

<span id="page-48-0"></span>**2.3.45 Initialization of Runnables**

–

**of runnables without usage of mode management** d

Management feature.

by AUTOSAR.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:* –

<span id="page-49-3"></span>**[RS\_SWCT\_03310] The SW-Component template shall support Diagnostics over**

<span id="page-49-2"></span>**[RS\_SWCT\_03320] The SW-Component template shall support the definition of**

*Description:* The Software Component Template shall provide means to define optional

elements in data structures used for communication on the VFB

50 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

different from the receiver simply taking an initial value if the received information does not contain a respective sub-element of a composite data structure. The receiver is supposed to actively acknowledge the fact that certain information is missing and still be able to deal with this fact in a meaningful way.

The existence of optional elements in composite data structures is semantically

A composite data structure is defined and used for communication on the VFB. The design of the data structure already foresees the possibility that, at any given time, the data structure may only be partially filled with meaningful

*Description:* The Software Component Template shall provide means to define service

needs for diagnostics over IP.

<span id="page-49-0"></span>**2.3.46 Diagnostics over IP**

–

**optional elements for communication** *Upstream requirements:* [RS\\_Main\\_00280](#page-10-10)

information.

–

<span id="page-49-1"></span>**2.3.47 Optional Elements**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

**IP** d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-50-0"></span>**3 Change history of AUTOSAR traceable items**

ECU and inter-ECU communication

**AUTOSAR Release R4.0.1**

high reliability

software modules

ent functional domains

communication technologies

mentations

ating systems

Components

[\[RS\\_SWCT\\_02000\]](#page-18-4) Top-down hierarchical design

[\[RS\\_SWCT\\_02100\]](#page-20-5) Definition of physical units [\[RS\\_SWCT\\_02110\]](#page-21-3) Definition of comments

services purposes

[\[RS\\_SWCT\\_02010\]](#page-18-3) Interfaces of atomic software-components [\[RS\\_SWCT\\_02020\]](#page-19-3) Bottom-up design of CompositionTypes [\[RS\\_SWCT\\_02030\]](#page-19-5) Specification of Communications

[\[RS\\_SWCT\\_02060\]](#page-19-4) Consider interaction with basic software [\[RS\\_SWCT\\_02080\]](#page-20-3) Designing a Sensor Actuator Component

[\[RS\\_SWCT\\_03130\]](#page-27-1) Connections between PortInterfaces [\[RS\\_SWCT\\_03140\]](#page-29-1) Conditional existence of PortPrototypes

ware

<span id="page-50-2"></span>**3.1.1 Added Specification Items**

**Number Heading**

<span id="page-50-1"></span>**3.1 Traceable item history of this document according to**

[\[RS\\_SWCT\\_00010\]](#page-11-3) AUTOSAR shall support inter- and intra-ECU-communication mechanisms with

[\[RS\\_SWCT\\_00020\]](#page-11-4) AUTOSAR shall provide open and standardized software interfaces for intra-

[\[RS\\_SWCT\\_00030\]](#page-12-3) AUTOSAR shall provide complete interfaces to application software and basic

[RS\_SWCT\_00040] AUTOSAR shall ease the re-usability of software and its concepts and imple-

[RS\_SWCT\_00050] AUTOSAR shall provide a software architecture that is applicable across differ-

[\[RS\\_SWCT\\_00070\]](#page-12-2) AUTOSAR shall provide an abstraction of the application software from hard-

[\[RS\\_SWCT\\_00080\]](#page-12-4) AUTOSAR shall provide an independency of application software from in-vehicle

[\[RS\\_SWCT\\_00090\]](#page-13-3) AUTOSAR should provide an independency of application software from oper-

[\[RS\\_SWCT\\_00120\]](#page-13-2) AUTOSAR shall provide protection/unlock mechanisms for software through ap-

[\[RS\\_SWCT\\_00150\]](#page-14-3) AUTOSAR shall provide means to protect SW-Components from malicious SW-

[\[RS\\_SWCT\\_00170\]](#page-15-2) AUTOSAR shall provide diagnostics means during runtime, for production and

[\[RS\\_SWCT\\_00200\]](#page-16-2) Definitions of relations between SW components are exhaustive and formal

[RS\_SWCT\_02050] Specification of timing resources for software-component description

[\[RS\\_SWCT\\_03141\]](#page-29-2) Conditional existence of data element prototypes, operation prototypes, param-

51 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[\[RS\\_SWCT\\_02090\]](#page-20-4) Data-consistency for communication among RunnableEntities

eter prototypes in an interface [\[RS\\_SWCT\\_03142\]](#page-29-3) Conditional existence of ComponentPrototypes

[\[RS\\_SWCT\\_00110\]](#page-13-4) AUTOSAR shall provide a functional interface view of the entire system

propriate services in the infrastructure [RS\_SWCT\_00130] AUTOSAR shall provide interoperability with legacy software

[\[RS\\_SWCT\\_00160\]](#page-14-2) AUTOSAR shall provide means to achieve compositionality

[\[RS\\_SWCT\\_00220\]](#page-17-2) Management of vehicle diversity is supported by AUTOSAR

[\[RS\\_SWCT\\_00190\]](#page-15-3) AUTOSAR shall support hierarchical design methods

[\[RS\\_SWCT\\_00210\]](#page-16-3) SW components are protected from illegal access

[\[RS\\_SWCT\\_03143\]](#page-30-2) Conditional existence of ConnectorPrototypes

tem Constant Definition [\[RS\\_SWCT\\_03149\]](#page-31-2) Conditional existence of RunnableEntitys [\[RS\\_SWCT\\_03150\]](#page-31-3) Conditional existence of RTEEvents

[\[RS\\_SWCT\\_03151\]](#page-32-3) Conditional existence of InterRunnableVariables [\[RS\\_SWCT\\_03152\]](#page-32-4) Conditional accessibility for measurement [\[RS\\_SWCT\\_03153\]](#page-32-5) Conditional existence of parameter prototypes

[\[RS\\_SWCT\\_03155\]](#page-34-2) Support of Interfaces with different resolutions

[\[RS\\_SWCT\\_03175\]](#page-35-3) M2 support for definition of calibration datasets [\[RS\\_SWCT\\_03180\]](#page-35-2) Support of SAE J1939 Protocol Features

within the maximum size

[\[RS\\_SWCT\\_03202\]](#page-27-2) Enable SWCs to request dedicated Modes

[\[RS\\_SWCT\\_03220\]](#page-41-2) Allow Communication Attributes on Compositions [\[RS\\_SWCT\\_03225\]](#page-43-2) Enhancing the Non-Volatile (NV) memory interface

[\[RS\\_SWCT\\_03240\]](#page-44-1) Support end-to-end communication protection

[\[RS\\_SWCT\\_03154\]](#page-33-1) Support of conditional ports for SW-C

Component Type

[RS\_SWCT\_03145] Describe supported combinations of System Constant Value of an Software

[RS\_SWCT\_03146] Describe supported combinations of System Constant Value of an InternalBe-

[RS\_SWCT\_03147] Describe supported combinations of System Constant Value of an Implementa-

[\[RS\\_SWCT\\_03148\]](#page-30-4) Attributes swMinAxisPoints and swMaxAxisPoints shall be adjustable by an Sys-

[\[RS\\_SWCT\\_03181\]](#page-36-2) Need data type and access support for arrays of variable number of elements

[\[RS\\_SWCT\\_03182\]](#page-36-3) Need data type and access support for byte arrays of variable number of ele-

[\[RS\\_SWCT\\_03190\]](#page-37-1) Ability to publish/specify the diagnostic capabilities and its resources of an SWC

**Table 3.1: Added Specification Items in 4.0.1**

52 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[\[RS\\_SWCT\\_03200\]](#page-38-2) Add support for Vehicle and Application Mode Management Concept

[\[RS\\_SWCT\\_03215\]](#page-39-2) Need to add application data type on top of implementation data type

[\[RS\\_SWCT\\_03144\]](#page-30-3) Configurable size of Arrays

havior

tion

[\[RS\\_SWCT\\_03170\]](#page-34-3) Fixed data exchange

ments

[\[RS\\_SWCT\\_03201\]](#page-38-3) Add support for Portgroups

[\[RS\\_SWCT\\_03216\]](#page-40-2) Application data type [\[RS\\_SWCT\\_03217\]](#page-40-3) Implementation data type

<span id="page-51-0"></span>**3.1.2 Changed Specification Items**

<span id="page-51-1"></span>**3.1.3 Deleted Specification Items**

N/A

N/A

[\[RS\\_SWCT\\_03203\]](#page-27-3) Propagation of Mode Information [\[RS\\_SWCT\\_03210\]](#page-39-3) Integrity and Scaling at Ports

[\[RS\\_SWCT\\_03230\]](#page-43-3) Documentation of M1 artifacts

<span id="page-52-0"></span>**3.2 Traceable item history of this document according to**

<span id="page-52-4"></span>**3.3 Traceable item history of this document according to**

**Table 3.2: Added Specification Items in 4.0.3**

<span id="page-52-8"></span>**3.4 Traceable item history of this document according to**

53 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**AUTOSAR Release R4.0.2**

<span id="page-52-1"></span>**3.2.1 Added Specification Items**

<span id="page-52-2"></span>**3.2.2 Changed Specification Items**

<span id="page-52-3"></span>**3.2.3 Deleted Specification Items**

<span id="page-52-5"></span>**3.3.1 Added Specification Items**

[\[RS\\_SWCT\\_03135\]](#page-28-0) Record Type Subsetting

<span id="page-52-6"></span>**3.3.2 Changed Specification Items**

<span id="page-52-7"></span>**3.3.3 Deleted Specification Items**

<span id="page-52-9"></span>**3.4.1 Added Specification Items**

**AUTOSAR Release R4.1.1**

[\[RS\\_SWCT\\_03241\]](#page-45-2) Support for partial networking

[\[RS\\_SWCT\\_03136\]](#page-28-1) Record Type Subsetting with Primitive Types

**Number Heading**

**AUTOSAR Release R4.0.3**

N/A

N/A

N/A

N/A

N/A

[\[RS\\_SWCT\\_03045\]](#page-22-3) The SW-Component template shall allow enabling of RTE-Feature to get the

[\[RS\\_SWCT\\_03065\]](#page-24-2) The SW-Component template shall support the definition of implicit communica-

[\[RS\\_SWCT\\_03280\]](#page-47-1) The SW-Component template shall support the description of bypass points and

[\[RS\\_SWCT\\_03290\]](#page-48-1) The SW-Component template shall support the initialization of runnables without

**Table 3.3: Added Specification Items in 4.1.1**

[RS\_SWCT\_00040] AUTOSAR shall ease the re-usability of software and its concepts and imple-

[RS\_SWCT\_00050] AUTOSAR shall provide a software architecture that is applicable across differ-

[RS\_SWCT\_03145] Describe supported combinations of System Constant Value of an Software

[RS\_SWCT\_03146] Describe supported combinations of System Constant Value of an InternalBe-

[RS\_SWCT\_03147] Describe supported combinations of System Constant Value of an Implementa-

**Table 3.4: Deleted Specification Items in 4.1.1**

54 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

[\[RS\\_SWCT\\_03046\]](#page-23-1) The SW-Component template shall support instance specific RTE-Events [\[RS\\_SWCT\\_03055\]](#page-24-1) The SW-Component template shall support optional configuration of Exclu-

[\[RS\\_SWCT\\_03115\]](#page-26-0) The SW-Component template shall support mapping of mode declarations [\[RS\\_SWCT\\_03218\]](#page-41-3) The SW-Component template shall support data types for primitive data map-

[\[RS\\_SWCT\\_03250\]](#page-45-3) The SW-Component template shall support bidirectional communication [\[RS\\_SWCT\\_03260\]](#page-46-2) The SW-Component template shall support rule-based initialization of arrays [\[RS\\_SWCT\\_03270\]](#page-46-3) The SW-Component template shall support overriding the activation period time

activating RTE-Event of Runnable Entity

siveArea usage within RunnableEntities

tion behavior

on instance level

bypass scenarios

usage of mode management

[\[RS\\_SWCT\\_03310\]](#page-49-3) The SW-Component template shall support Diagnostics over IP

ping

<span id="page-53-0"></span>**3.4.2 Changed Specification Items**

<span id="page-53-1"></span>**3.4.3 Deleted Specification Items**

mentations

[RS\_SWCT\_03030] Integration on object code level

havior

tion

ent functional domains

[RS\_SWCT\_03060] Sequence of execution of runnable entities [RS\_SWCT\_03070] Needed resources for SW Components [RS\_SWCT\_03080] Timing-requirements of SW-Components

Component Type

[RS\_SWCT\_00130] AUTOSAR shall provide interoperability with legacy software

[RS\_SWCT\_02050] Specification of timing resources for software-component description

**Number Heading**

[RS\_SWCT\_03020] Libraries

N/A

**Number Heading**

<span id="page-54-0"></span>**3.5 Traceable item history of this document according to**

<span id="page-54-4"></span>**3.6 Traceable item history of this document according to**

[\[RS\\_SWCT\\_00230\]](#page-17-3) The Software Component Template shall provide the ability to define naming

[\[RS\\_SWCT\\_03221\]](#page-42-2) The SW-Component template shall allow port specific configuration of data

[\[RS\\_SWCT\\_03222\]](#page-42-3) The SW-Component template shall support error notification for transformed

**Table 3.5: Added Specification Items in 4.2.1**

55 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

conventions for public symbols

transformation properties

data commmunication

**AUTOSAR Release R4.1.2**

<span id="page-54-1"></span>**3.5.1 Added Specification Items**

<span id="page-54-2"></span>**3.5.2 Changed Specification Items**

<span id="page-54-3"></span>**3.5.3 Deleted Specification Items**

<span id="page-54-5"></span>**3.6.1 Added Specification Items**

<span id="page-54-6"></span>**3.6.2 Changed Specification Items**

<span id="page-54-7"></span>**3.6.3 Deleted Specification Items**

**Number Heading**

**AUTOSAR Release R4.2.1**

N/A

N/A

N/A

N/A

N/A

<span id="page-55-0"></span>**3.7 Traceable item history of this document according to**

<span id="page-55-1"></span>**3.8 Traceable item history of this document according to**

[\[RS\\_SWCT\\_03281\]](#page-47-2) The SW-Component template shall support post-build hooking tools for rapid

[\[RS\\_SWCT\\_03282\]](#page-48-2) The SW-Component template shall support the description of service points and

**Table 3.6: Added Specification Items in 4.3.0**

<span id="page-55-5"></span>**3.9 Traceable item history of this document according to**

56 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**AUTOSAR Release R4.2.2**

**AUTOSAR Release R4.3.0**

prototyping

rapid prototyping scenarios

<span id="page-55-2"></span>**3.8.1 Added Specification Items**

<span id="page-55-3"></span>**3.8.2 Changed Specification Items**

<span id="page-55-4"></span>**3.8.3 Deleted Specification Items**

<span id="page-55-6"></span>**3.9.1 Added Specification Items**

<span id="page-55-7"></span>**3.9.2 Changed Specification Items**

<span id="page-55-8"></span>**3.9.3 Deleted Specification Items**

**AUTOSAR Release R4.3.1**

**Number Heading**

N/A

N/A

N/A

N/A

N/A

N/A

<span id="page-56-0"></span>**3.10 Traceable item history of this document according to**

[\[RS\\_SWCT\\_03320\]](#page-49-2) The SW-Component template shall support the definition of optional elements

**Table 3.7: Added Specification Items in 4.4.0**

<span id="page-56-4"></span>**3.11 Traceable item history of this document according to**

[\[RS\\_SWCT\\_03320\]](#page-49-2) The SW-Component template shall support the definition of optional elements

**Table 3.8: Changed Specification Items in 19-11**

57 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**AUTOSAR Release R4.4.0**

for communication

<span id="page-56-1"></span>**3.10.1 Added Specification Items**

<span id="page-56-2"></span>**3.10.2 Changed Specification Items**

<span id="page-56-3"></span>**3.10.3 Deleted Specification Items**

<span id="page-56-5"></span>**3.11.1 Added Specification Items**

<span id="page-56-6"></span>**3.11.2 Changed Specification Items**

<span id="page-56-7"></span>**3.11.3 Deleted Specification Items**

**Number Heading**

**AUTOSAR Release R19-11**

for communication

**Number Heading**

N/A

N/A

N/A

N/A

<span id="page-57-0"></span>**3.12 Traceable item history of this document according to**

<span id="page-57-4"></span>**3.13 Traceable item history of this document according to**

AUTOSAR shall support inter- and intra-ECU-communication mechanisms

The SW-Component template shall support the definition of implicit

**Table 3.9: Changed Requirements in R21-11**

58 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

**AUTOSAR Release R20-11**

<span id="page-57-1"></span>**3.12.1 Added Requirements in R20-11**

<span id="page-57-2"></span>**3.12.2 Changed Requirements in R20-11**

<span id="page-57-3"></span>**3.12.3 Deleted Requirements in R20-11**

**AUTOSAR Release R21-11**

<span id="page-57-5"></span>**3.13.1 Added Requirements in R21-11**

<span id="page-57-6"></span>**3.13.2 Changed Requirements in R21-11**

<span id="page-57-7"></span>**3.13.3 Deleted Requirements in R21-11**

with high reliability

communication behavior

**Number Heading**

[\[RS\\_SWCT\\_00010\]](#page-11-3)

[\[RS\\_SWCT\\_03065\]](#page-24-2)

none

none

none

none

none

<span id="page-58-0"></span>**3.14 Traceable item history of this document according to**

The Software Component Template shall support inter- and intra-ECU-communication mechanisms with high reliability

application software and basic software modules

application software from operating systems

SW-Components from malicious SW-Components

runtime, for production and services purposes

**Table 3.10: Changed Requirements in R22-11**

59 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

application software from hardware

of the entire system

compositionality

methods

diversity

design

communication behavior

software interfaces for intra-ECU and inter-ECU communication

The Software Component Template shall provide open and standardized

The Software Component Template shall provide complete interfaces to

The Software Component Template shall provide an abstraction of the

The Software Component Template shall provide an independence of application software from in-vehicle communication technologies

The Software Component Template should provide an independence of

The Software Component Template shall provide protection/unlock

The Software Component Template shall provide means to protect

The Software Component Template shall provide means to achieve

The Software Component Template shall support hierarchical design

The Software Component Template shall support management of vehicle

The Software Component Template shall support a top-down hierarchical

The Software Component Template shall support the definition of implicit

The Software Component Template shall provide a functional interface view

mechanisms for software through appropriate services in the infrastructure

The Software Component Template shall provide diagnostics means during

**AUTOSAR Release R22-11**

<span id="page-58-1"></span>**3.14.1 Added Requirements in R22-11**

<span id="page-58-2"></span>**3.14.2 Changed Requirements in R22-11**

**Number Heading**

[\[RS\\_SWCT\\_00010\]](#page-11-3)

[\[RS\\_SWCT\\_00020\]](#page-11-4)

[\[RS\\_SWCT\\_00030\]](#page-12-3)

[\[RS\\_SWCT\\_00070\]](#page-12-2)

[\[RS\\_SWCT\\_00080\]](#page-12-4)

[\[RS\\_SWCT\\_00090\]](#page-13-3)

[\[RS\\_SWCT\\_00110\]](#page-13-4)

[\[RS\\_SWCT\\_00120\]](#page-13-2)

[\[RS\\_SWCT\\_00150\]](#page-14-3)

[\[RS\\_SWCT\\_00160\]](#page-14-2)

[\[RS\\_SWCT\\_00170\]](#page-15-2)

[\[RS\\_SWCT\\_00190\]](#page-15-3)

[\[RS\\_SWCT\\_00220\]](#page-17-2)

[\[RS\\_SWCT\\_02000\]](#page-18-4)

[\[RS\\_SWCT\\_03065\]](#page-24-2)

none

<span id="page-59-1"></span>**3.15 Traceable item history of this document according to**

<span id="page-59-5"></span>**3.16 Traceable item history of this document according to**

60 of 60 Document ID 212: AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-59-0"></span>**3.14.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-59-2"></span>**3.15.1 Added Requirements in R23-11**

<span id="page-59-3"></span>**3.15.2 Changed Requirements in R23-11**

<span id="page-59-4"></span>**3.15.3 Deleted Requirements in R23-11**

**AUTOSAR Release R24-11**

<span id="page-59-6"></span>**3.16.1 Added Requirements in R24-11**

<span id="page-59-7"></span>**3.16.2 Changed Requirements in R24-11**

<span id="page-59-8"></span>**3.16.3 Deleted Requirements in R24-11**

none

none

none

none

none

none

none