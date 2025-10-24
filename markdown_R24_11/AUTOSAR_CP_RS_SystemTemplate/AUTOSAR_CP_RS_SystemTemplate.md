**Document Title** Requirements on System

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 213

Template

**Document Change History**

• Added Firewall requirement

• Replaced several requirements by a general variant handling requirement.

• Added IEEE1722Tp Stream support

• Added Ethernet Switch Filtering and

For details please refer to the ChangeDocumentation.

requirement

Policing requirement

ChangeDocumentation

• No content changes

Translation

published

5

1 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

• Added Software Cluster

the ChangeDocumentation

requirements;For details please refer to

• Added requirement for Signal-To-Service

• Changed Document Status from Final to

For details please refer to the

• Updated [\[RS\\_SYST\\_00042\]](#page-25-0)

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added requirements [\[RS\\_SYST\\_00049\]](#page-28-0), [\[RS\\_SYST\\_00050\]](#page-28-1), [\[RS\\_SYST\\_00051\]](#page-29-0), [\[RS\\_SYST\\_00052\]](#page-24-0), [\[RS\\_SYST\\_00053\]](#page-30-0), [\[RS\\_SYST\\_00054\]](#page-30-1), [\[RS\\_SYST\\_00055\]](#page-31-0),

• Added requirements [\[RS\\_SYST\\_00043\]](#page-25-1), [\[RS\\_SYST\\_00044\]](#page-26-0), [\[RS\\_SYST\\_00045\]](#page-26-1), [RS\_SYST\_00046], [\[RS\\_SYST\\_00047\]](#page-27-0),

• Added requirements [\[RS\\_SYST\\_00027\]](#page-20-0), [\[RS\\_SYST\\_00028\]](#page-21-0), [\[RS\\_SYST\\_00029\]](#page-21-1), [\[RS\\_SYST\\_00030\]](#page-22-0), [\[RS\\_SYST\\_00031\]](#page-22-1), [\[RS\\_SYST\\_00037\]](#page-23-0), [\[RS\\_SYST\\_00038\]](#page-23-1), [\[RS\\_SYST\\_00039\]](#page-24-1), [RS\_SYST\_00041]

• Refined requirement SYSCT0004 with SYSCT32, SYSCT33, SYSCT34,

• Refined requirement SYSCT0005 with

• Refined requirement [\[RS\\_SYST\\_00007\]](#page-13-0), [\[RS\\_SYST\\_00001\]](#page-11-0), [RS\_SYST\_00035]

• editorial changes;

[\[RS\\_SYST\\_00056\]](#page-31-1)

[\[RS\\_SYST\\_00048\]](#page-27-1)

SYSCT35, SYSCT36

[\[RS\\_SYST\\_00037\]](#page-23-0) and [RS\_SYST\_00040]

• Legal disclaimer revised

Administration • Added requirement [\[RS\\_SYST\\_00042\]](#page-25-0)

• Layout update.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

2 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

• Added requirements [\[RS\\_SYST\\_00025\]](#page-20-1)

• Set requirement [RS\_SYST\_00023] to

• Document meta information extended

Release as a separate Document. The Specification of System Template V1.0.0 has been split into independent documents

• Small layout adaptations made

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

of System Template V1.0.0

• Initial release as part of the Specification

• Release Notes added

• Legal disclaimer revised

and [RS\_SYST\_00026]

"postponed"

for Release 2.1

4

Administration

Administration

Administration

Administration

3 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-8-0) 9

[2 Requirements](#page-11-1) 12

[1.1 Document Conventions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Requirements Tracing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Category: Main Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1 Compatibility between the AUTOSAR Templates](#page-11-3) . . . . . . . . 12 [2.2 Category: System Template Requirements](#page-11-4) . . . . . . . . . . . . . . . . . 12 [2.2.1 Legacy systems](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.2 Basic Software and RTE Resources](#page-12-0) . . . . . . . . . . . . . . . 13 [2.2.3 Iterative Development](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.4 Mapping of Software Components to ECUs](#page-13-1) . . . . . . . . . . . 14 [2.2.5 Mapping of Software Components to ECUs: Clustering](#page-13-2) . . . . 14 [2.2.6 Mapping of Software Components to ECUs: Separation](#page-14-0) . . . . 15 [2.2.7 Topology Description](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.8 Data Segmentation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.9 Dedicated physical connections](#page-16-0) . . . . . . . . . . . . . . . . . 17 [2.2.10 Mapping of signals to the same physical line](#page-16-1) . . . . . . . . . . 17 [2.2.11 Mapping of signals to different physical lines](#page-17-0) . . . . . . . . . . 18 [2.2.12 Mapping of signals to a specific physical line](#page-17-1) . . . . . . . . . . 18 [2.2.13 Exclusion of signals from a specific physical line](#page-18-0) . . . . . . . . 19 [2.2.14 ECU Communication via CAN](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [2.2.15 ECU Communication via LIN](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [2.2.16 ECU Communication via FlexRay](#page-19-1) . . . . . . . . . . . . . . . . 20

[2.2.17 Derivation of COM Stack Configuration Parameters from the](#page-20-2)

5 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[2.2.18 ECU Extract generation rules](#page-20-3) . . . . . . . . . . . . . . . . . . . 21 [2.2.19 IPdu End-to-End Communication Protection support](#page-21-2) . . . . . . 22 [2.2.20 Dynamic length signals](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.21 Dynamic length IPdus](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.22 Distribution of Application and Vehicle Mode Requests](#page-22-3) . . . . 23 [2.2.23 Timing properties](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.24 Support of SAE J1939 Protocol Features](#page-23-3) . . . . . . . . . . . . 24 [2.2.25 ECU Communication via Ethernet](#page-24-2) . . . . . . . . . . . . . . . . 25 [2.2.26 Support for Partial Networking](#page-25-2) . . . . . . . . . . . . . . . . . . 26 [2.2.27 Communication via Complex Drivers](#page-25-3) . . . . . . . . . . . . . . . 26 [2.2.28 Description of custom bus systems](#page-26-2) . . . . . . . . . . . . . . . 27 [2.2.29 Co-existing System artifacts in the same model](#page-26-3) . . . . . . . . . 27 [2.2.30 Network and physical representation on signal level](#page-27-2) . . . . . . 28 [2.2.31 CAN with Flexible Data-Rate](#page-27-3) . . . . . . . . . . . . . . . . . . . 28 [2.2.32 Support of Efficient COM for large data configuration](#page-28-2) . . . . . 29 [2.2.33 Data transformation of inter-ECU communication](#page-28-3) . . . . . . . . 29 [2.2.34 Support of COM Based Data Transformation](#page-29-1) . . . . . . . . . . 30

[System Template](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . 21

**Contents**

[2.2.35 Translation between signal-based and service-oriented com-](#page-29-2)

[2.2.40 Assigning communication graphs to particular RTE Imple-](#page-32-0)

[3 Change History](#page-37-0) 38

6 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[3.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-37-1) . . . . . . . . . . . . . 38 [3.1.1 Removed SRS Items](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [3.1.2 Changed SRS Items](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.1.3 Added SRS Items](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-38-0) . . . . . . . . . . . . . 39 [3.2.1 Removed SRS Items](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.2.2 Changed SRS Items](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.2.3 Added SRS Items](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-38-4) . . . . . . . . . . . . . 39 [3.3.1 Removed SRS Items](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.2 Changed SRS Items](#page-38-6) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.3 Added SRS Items](#page-38-7) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-38-8) . . . . . . . . . . . . . 39 [3.4.1 Removed SRS Items](#page-38-9) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.2 Changed SRS Items](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.3 Added SRS Items](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5 Change History for AUTOSAR 4.1.1 against 4.1.2](#page-39-2) . . . . . . . . . . . . . 40 [3.5.1 Removed SRS Items](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5.2 Changed SRS Items](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5.3 Added SRS Items](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.6 Change History for AUTOSAR 4.1.2 against 4.2.1](#page-39-6) . . . . . . . . . . . . . 40 [3.6.1 Removed SRS Items](#page-39-7) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.6.2 Changed SRS Items](#page-39-8) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.6.3 Added SRS Items](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.7 Change History for AUTOSAR 4.2.1 against 4.2.2](#page-40-1) . . . . . . . . . . . . . 41 [3.7.1 Removed SRS Items](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . 41 [3.7.2 Changed SRS Items](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.7.3 Added SRS Items](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . . 41

[2.2.36 Naming conventions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.2.37 Support of Secured Pdus](#page-30-3) . . . . . . . . . . . . . . . . . . . . . 31 [2.2.38 Support of Container Pdus](#page-31-2) . . . . . . . . . . . . . . . . . . . . 32 [2.2.39 E2E-protected communication](#page-31-3) . . . . . . . . . . . . . . . . . . 32

[2.2.41 Optional Elements](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.2.42 Software Cluster](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.2.43 Interaction of a Software Cluster with the environment](#page-33-1) . . . . . 34 [2.2.44 Software Cluster Resource](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [2.2.45 Ethernet IEEE1722Tp Stream support](#page-34-1) . . . . . . . . . . . . . . 35 [2.2.46 Ethernet Switch Filtering and Policing](#page-35-0) . . . . . . . . . . . . . . 36 [2.2.47 Firewall configuration](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [2.2.48 Support of Variant Handling](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

[munication](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[mentation Plug-Ins](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[3.8 Change History for AUTOSAR 4.2.2 against 4.3.0](#page-40-5) . . . . . . . . . . . . . 41 [3.8.1 Added Requirements in 4.3.0](#page-40-6) . . . . . . . . . . . . . . . . . . . 41 [3.8.2 Changed Requirements in 4.3.0](#page-40-7) . . . . . . . . . . . . . . . . . 41 [3.8.3 Deleted Requirements in 4.3.0](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.9 Change History for AUTOSAR 4.3.0 against 4.3.1](#page-41-1) . . . . . . . . . . . . . 42 [3.9.1 Added Requirements in 4.3.1](#page-41-2) . . . . . . . . . . . . . . . . . . . 42 [3.9.2 Changed Requirements in 4.3.1](#page-41-3) . . . . . . . . . . . . . . . . . 42 [3.9.3 Deleted Requirements in 4.3.1](#page-41-4) . . . . . . . . . . . . . . . . . . 42 [3.10 Change History for AUTOSAR 4.3.1 against 4.4.0](#page-41-5) . . . . . . . . . . . . . 42 [3.10.1 Added Requirements in 4.4.0](#page-41-6) . . . . . . . . . . . . . . . . . . . 42 [3.10.2 Changed Requirements in 4.4.0](#page-41-7) . . . . . . . . . . . . . . . . . 42 [3.10.3 Deleted Requirements in 4.4.0](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [3.11 Change History for AUTOSAR 4.4.0 against 19-11](#page-42-1) . . . . . . . . . . . . 43 [3.11.1 Added Requirements in 19-11](#page-42-2) . . . . . . . . . . . . . . . . . . 43 [3.11.2 Changed Requirements in 19-11](#page-42-3) . . . . . . . . . . . . . . . . . 43 [3.11.3 Deleted Requirements in 19-11](#page-42-4) . . . . . . . . . . . . . . . . . . 43 [3.12 Change History for AUTOSAR R19-11 against R20-11](#page-42-5) . . . . . . . . . . 43 [3.12.1 Added Requirements in R20-11](#page-42-6) . . . . . . . . . . . . . . . . . 43 [3.12.2 Changed Requirements in R20-11](#page-42-7) . . . . . . . . . . . . . . . . 43 [3.12.3 Deleted Requirements in R20-11](#page-43-0) . . . . . . . . . . . . . . . . . 44 [3.13 Change History for AUTOSAR R20-11 against R21-11](#page-43-1) . . . . . . . . . . 44 [3.13.1 Added Requirements in R21-11](#page-43-2) . . . . . . . . . . . . . . . . . 44 [3.13.2 Changed Requirements in R21-11](#page-43-3) . . . . . . . . . . . . . . . . 44 [3.13.3 Deleted Requirements in R21-11](#page-43-4) . . . . . . . . . . . . . . . . . 44 [3.14 Change History for AUTOSAR R21-11 against R22-11](#page-43-5) . . . . . . . . . . 44 [3.14.1 Added Requirements in R22-11](#page-43-6) . . . . . . . . . . . . . . . . . 44 [3.14.2 Changed Requirements in R22-11](#page-43-7) . . . . . . . . . . . . . . . . 44 [3.14.3 Deleted Requirements in R22-11](#page-43-8) . . . . . . . . . . . . . . . . . 44 [3.15 Change History for AUTOSAR R22-11 against R23-11](#page-44-0) . . . . . . . . . . 45 [3.15.1 Added Requirements in R23-11](#page-44-1) . . . . . . . . . . . . . . . . . 45 [3.15.2 Changed Requirements in R23-11](#page-44-2) . . . . . . . . . . . . . . . . 45 [3.15.3 Deleted Requirements in R23-11](#page-44-3) . . . . . . . . . . . . . . . . . 45 [3.16 Change History for AUTOSAR R23-11 against R24-11](#page-44-4) . . . . . . . . . . 45 [3.16.1 Added Requirements in R24-11](#page-44-5) . . . . . . . . . . . . . . . . . 45 [3.16.2 Changed Requirements in R24-11](#page-44-6) . . . . . . . . . . . . . . . . 45 [3.16.3 Deleted Requirements in R24-11](#page-45-0) . . . . . . . . . . . . . . . . . 46

7 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**References**

<span id="page-7-0"></span>[1] System Template

<span id="page-7-2"></span>[3] Main Requirements

<span id="page-7-1"></span>[2] Standardization Template

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

Sensitive Applications in Bridged Local Area Networks

<span id="page-7-3"></span>[4] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

8 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-8-0"></span>**1 Scope of this document**

or channel.

([\[2\]](#page-7-1)).

Traceability ([\[2\]](#page-7-1)).

The System Template covers the following areas:

the exchange of frames with certain properties.

ware components onto signals and frames.

<span id="page-8-1"></span>**1.1 Document Conventions**

This document collects the requirements on the System Template (SYS-T). The main goal of the System Template is the definition of a relationship between the pure Software View on the System and a Physical System Architecture with networked ECUs.

• System topology: In the system topology the logical layout of the system is described. This means it is documented which ECU is connected to which cluster

• Communication properties: The central purpose of a communication system is

• Mapping: The mapping covers the distribution of software components to ECUs as well as the mapping of data elements that are to be exchanged between soft-

The requirements collected in this document will be satisfied by the System Template specification [\[1\]](#page-7-0). This document implements most of the requirements stated here.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

9 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-9-0"></span>**1.2 Requirements Tracing**

<span id="page-9-15"></span>**[RS\_Main\_00026]** AUTOSAR shall support high speed

<span id="page-9-11"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-9-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-9-20"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-9-19"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-9-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-9-12"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

<span id="page-9-14"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software architecture

<span id="page-9-8"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-9-13"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-9-17"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-9-16"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-9-6"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

between executed SW

Communication Interface

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

Communication Protocols

exchange formats to support work-share in large inter and intra company development groups

specify system development

continuous timing requirement

<span id="page-9-21"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_SYST\\_00066\]](#page-36-1)

automotive communication standards

to organize mode management on Application, ECU and System level

<span id="page-9-18"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_SYST\\_00054\]](#page-30-1)

service-oriented communication

<span id="page-9-9"></span><span id="page-9-2"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_SYST\\_00027\]](#page-20-0) **[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_SYST\\_00001\]](#page-11-0)

<span id="page-9-4"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

**Requirement Description Satisfied by**

and high bandwidth communication

<span id="page-9-10"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SYST\\_00028\]](#page-21-0) [\[RS\\_SYST\\_00056\]](#page-31-1)

<span id="page-9-5"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SYST\\_00003\]](#page-12-2) [\[RS\\_SYST\\_00008\]](#page-13-3)

<span id="page-9-7"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_SYST\\_00013\]](#page-15-2) [\[RS\\_SYST\\_00014\]](#page-15-3)

ment of these.

The following table references the requirements specified in [\[3\]](#page-7-2) and links to the fulfill-

[\[RS\\_SYST\\_00048\]](#page-27-1) [\[RS\\_SYST\\_00049\]](#page-28-0) [\[RS\\_SYST\\_00050\]](#page-28-1) [\[RS\\_SYST\\_00055\]](#page-31-0)

[\[RS\\_SYST\\_00009\]](#page-14-1) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-16-3) [\[RS\\_SYST\\_00018\]](#page-17-2) [\[RS\\_SYST\\_00019\]](#page-17-3) [\[RS\\_SYST\\_00020\]](#page-18-2)

[\[RS\\_SYST\\_00031\]](#page-22-1) [\[RS\\_SYST\\_00057\]](#page-32-2)

[\[RS\\_SYST\\_00002\]](#page-12-3) [\[RS\\_SYST\\_00025\]](#page-20-1)

[\[RS\\_SYST\\_00002\]](#page-12-3) [\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00008\]](#page-13-3) [\[RS\\_SYST\\_00009\]](#page-14-1) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-16-3) [\[RS\\_SYST\\_00018\]](#page-17-2) [\[RS\\_SYST\\_00019\]](#page-17-3)

[\[RS\\_SYST\\_00044\]](#page-26-0) [\[RS\\_SYST\\_00052\]](#page-24-0)

[\[RS\\_SYST\\_00006\]](#page-11-6) [\[RS\\_SYST\\_00027\]](#page-20-0)

[\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00013\]](#page-15-2) [\[RS\\_SYST\\_00045\]](#page-26-1) [\[RS\\_SYST\\_00047\]](#page-27-0)

[\[RS\\_SYST\\_00021\]](#page-18-3) [\[RS\\_SYST\\_00022\]](#page-19-2) [\[RS\\_SYST\\_00024\]](#page-19-3) [\[RS\\_SYST\\_00025\]](#page-20-1) [\[RS\\_SYST\\_00029\]](#page-21-1) [\[RS\\_SYST\\_00030\]](#page-22-0) [\[RS\\_SYST\\_00038\]](#page-23-1) [\[RS\\_SYST\\_00039\]](#page-24-1)

[\[RS\\_SYST\\_00020\]](#page-18-2)

[\[RS\\_SYST\\_00065\]](#page-35-2)

[\[RS\\_SYST\\_00058\]](#page-32-3)

[\[RS\\_SYST\\_00037\]](#page-23-0)

[\[RS\\_SYST\\_00043\]](#page-25-1)

[\[RS\\_SYST\\_00052\]](#page-24-0)

[\[RS\\_SYST\\_00042\]](#page-25-0)

[\[RS\\_SYST\\_00053\]](#page-30-0)

[\[RS\\_SYST\\_00059\]](#page-29-3)

5

10 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[\[RS\\_SYST\\_00051\]](#page-29-0) [\[RS\\_SYST\\_00059\]](#page-29-3)

[\[RS\\_SYST\\_00065\]](#page-35-2)

4

**Table 1.1: Requirements Tracing**

11 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**Requirement Description Satisfied by**

data-oriented communication

communication with off-board entities

<span id="page-10-0"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-10-1"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

<span id="page-11-1"></span>**2 Requirements**

d

c

d

*Rationale:*

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-11-2"></span>**2.1 Category: Main Requirements**

*Upstream requirements:* [RS\\_Main\\_00300](#page-9-1)

*Dependencies:* None identified.

<span id="page-11-5"></span>**2.2.1 Legacy systems**

chain.

–

*Upstream requirements:* [RS\\_Main\\_00190](#page-9-2)

*Dependencies:* None identified.

<span id="page-11-3"></span>**2.1.1 Compatibility between the AUTOSAR Templates**

<span id="page-11-4"></span>**2.2 Category: System Template Requirements**

treated by System Template.

must be ensured.

<span id="page-11-0"></span>**[RS\_SYST\_00001] Mixed Systems (AUTOSAR/NON-AUTOSAR)**

*Description:* System constraints, which arise through usage of mixed systems, must be

together on the same system ("mixed" systems).

5

12 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The transition between non-AUTOSAR systems to full-AUTOSAR systems can only be achieved gradually. Furthermore, interoperability with legacy solutions

Thus, it must be possible to have AUTOSAR and non-AUTOSAR ECUs

<span id="page-11-6"></span>**[RS\_SYST\_00006] Compatibility between the AUTOSAR Templates**

references to elements of another AUTOSAR template. *Rationale:* Ensuring coherence and interoperability between AUTOSAR templates.

The compatibility between the AUTOSAR Templates must be guaranteed. In this context, compatibility means that each AUTOSAR template can have

Development of an in-vehicle electronic architecture (software modelling, hardware modelling and mapping constraint modelling) using the same tool

4

Gradual AUTOSAR introduction into an existing architecture e.g. it shall be

possible to handle signals not originating from AUTOSAR software

*Use Case:*

*Supporting Material:*

c

d

c

d

*Rationale:*

*Supporting Material:*

components.

<span id="page-12-0"></span>**2.2.2 Basic Software and RTE Resources**

RTE.

*Dependencies:* None identified.

<span id="page-12-1"></span>**2.2.3 Iterative Development**

*Dependencies:* None identified.

<span id="page-12-2"></span>**[RS\_SYST\_00003] Iterative Development**

*Upstream requirements:* [RS\\_Main\\_00030](#page-9-5)

–

*Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00100](#page-9-4)

and features on a small ECU.

next system generation steps.

<span id="page-12-3"></span>**[RS\_SYST\_00002] Basic Software Resources and RTE Resources**

*Description:* The System Template has to cover resource requests of the basic SW and the

time, etc.). Such limitations act as constraints during the mapping process.

During the development of an AUTOSAR system, solutions found in former steps of the system design process are themselves system constraints for the

*Rationale:* Resources of an ECU are, by their own definition, limited (RAM, ROM, CPU

*Use Case:* Taking into account memory limitations when allocating AUTOSAR services

*Description:* The System Template has to support an iterative system development.

5

13 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

–

4

new SW components associated with such new functionalities.

If new functionalities are added to a vehicle project in a late development phase, the current mapping become itself a constraint for the mapping of the

The System Template has to describe the mapping of software components to ECUs. An optional mapping of software components to individual processing

For safety reasons (or simply due to the experience) some specific Software Components can run only on some specific ECUs. Such "pre-mapping" is a

The System Constraint Description has to cover the clustering of SW Components. SW Component Clustering means that two SW Components

cannot be divided and must be mapped to the same ECU. 5

14 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Use Case:*

*Supporting Material:*

c

d

c

d

*Description:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* None identified.

–

<span id="page-13-3"></span>**[RS\_SYST\_00008] SWC Cluster**

–

<span id="page-13-1"></span>**2.2.4 Mapping of Software Components to ECUs**

*Upstream requirements:* [RS\\_Main\\_00320,](#page-9-6) [RS\\_Main\\_00150](#page-9-3)

<span id="page-13-0"></span>**[RS\_SYST\_00007] Mapping of Software Components to ECUs**

units residing in one ECU shall also be possible.

constraint for the real mapping process.

<span id="page-13-2"></span>**2.2.5 Mapping of Software Components to ECUs: Clustering**

*Upstream requirements:* [RS\\_Main\\_00030,](#page-9-5) [RS\\_Main\\_00150](#page-9-3)

4

*Use Case:* Safe communication, which may not be carried out over a communication bus,

together onto the same ECU.

or very strict timing requirements.

<span id="page-14-0"></span>**2.2.6 Mapping of Software Components to ECUs: Separation**

*Upstream requirements:* [RS\\_Main\\_00030,](#page-9-5) [RS\\_Main\\_00150](#page-9-3)

cannot be on the same ECU. *Rationale:* To enhance the independence of redundant SWC.

Due to performance requirements, to safe communication requirements or simply to experience, some communication paths must be prevented to be mapped onto an external bus. Involved SW Components shall then be mapped

The System Constraint Description has to cover the separation of SW Components. SW Component Separation means that two SW Components

(of course, redundancy does not always imply SWC separation).

15 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Two redundant Software Components, implementing safety critical functions, will not be mapped together on the same ECU because of safety requirements

*Rationale:*

*Supporting Material:*

c

d

c

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* None identified.

–

<span id="page-14-1"></span>**[RS\_SYST\_00009] SWC Separation**

*Dependencies:* None identified.

–

<span id="page-15-0"></span>**2.2.7 Topology Description**

<span id="page-15-2"></span>**[RS\_SYST\_00013] Topology**

*Dependencies:* None identified.

<span id="page-15-1"></span>**2.2.8 Data Segmentation**

*Dependencies:* None identified.

size.

–

–

<span id="page-15-3"></span>**[RS\_SYST\_00014] Data Segmentation** *Upstream requirements:* [RS\\_Main\\_00230](#page-9-7)

d

c

d

c

*Supporting Material:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00320,](#page-9-6) [RS\\_Main\\_00230](#page-9-7)

Components to some ECUs.

*Description:* The System Template has to describe the topology of an EE System.

*Rationale:* The available communication paths limit the possible distributions of SW

*Use Case:* Mapping of SW Components being tightly linked from a functional point of view:

*Description:* The System Template must provide information, which can be used for the segmenting of (application) data to more than 1 frame.

*Use Case:* Transmission of diagnostic data, often longer than bus specific maximum frame

16 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* Data length limitations of the underlying bus technology.

the topology must then be known in order to avoid too long data paths.

The System Constraint Description shall be able to describe that a signal has to be sent over a dedicated wire, which is only used by two SW-Components

<span id="page-16-0"></span>**2.2.9 Dedicated physical connections**

*Dependencies:* None identified.

–

d

c

d

c

*Rationale:* –

*Use Case:* –

*Supporting Material:*

*Dependencies:* None identified.

–

*Description:*

*Supporting Material:*

<span id="page-16-2"></span>**[RS\_SYST\_00016] Dedicated physical connections** *Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00030](#page-9-5)

(sender and receiver).

*Use Case:* Communication with the airbag module.

<span id="page-16-1"></span>**2.2.10 Mapping of signals to the same physical line**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00030](#page-9-5)

<span id="page-16-3"></span>**[RS\_SYST\_00017] Mapping of signals to the same physical line**

*Description:* The System Constraint Description shall be able to describe that a group of signals has to be sent via the same physical line.

17 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* This technique is commonly used in current safety concepts.

<span id="page-17-0"></span>**2.2.11 Mapping of signals to different physical lines**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00030](#page-9-5)

detection and fault handling).

<span id="page-17-1"></span>**2.2.12 Mapping of signals to a specific physical line**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00030](#page-9-5)

requirements.

<span id="page-17-3"></span>**[RS\_SYST\_00019] Mapping of signals to a specific physical line**

to be mapped to a specific physical line.

performance and/or safety needs.

*Dependencies:* None identified.

*Dependencies:* None identified.

–

–

d

c

d

c

*Supporting Material:*

*Supporting Material:*

<span id="page-17-2"></span>**[RS\_SYST\_00018] Mapping of signals to different physical lines**

*Description:* The System Constraint Description shall be able to describe, if needed, that signals between ECUs are sent via different physical lines. *Rationale:* To support hardware and information redundancy (as a mean to support fault

*Use Case:* A mean to guarantee the transmission of very safety critical data, is to force the sending of redundant copies onto different physical lines.

*Description:* The System Constraint Description shall be able to describe that signals have

*Rationale:* Some signals have to be mapped to specific physical lines due to e.g. special

*Use Case:* Powertrain signals have to be mapped to a high-speed bus, due to their timing

18 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-18-0"></span>**2.2.13 Exclusion of signals from a specific physical line**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00030](#page-9-5)

their timing requirements.

*Dependencies:* None identified.

–

<span id="page-18-1"></span>**2.2.14 ECU Communication via CAN**

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* None identified.

–

<span id="page-18-3"></span>**[RS\_SYST\_00021] ECU Communication via CAN**

*Rationale:* CAN is widely used in the automotive systems.

d

c

d

c

*Supporting Material:*

*Supporting Material:*

<span id="page-18-2"></span>**[RS\_SYST\_00020] Exclusion of signals from a specific physical line**

not to be mapped to a specific physical line.

*Description:* The System Constraint Description shall be able to describe that signals have

*Use Case:* Most of power train signals cannot be mapped to a low speed CAN bus, due to

*Description:* The System Template has to cover the system communication via CAN Bus.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

19 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of some specific signals.

<span id="page-19-0"></span>**2.2.15 ECU Communication via LIN**

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* None identified.

–

<span id="page-19-1"></span>**2.2.16 ECU Communication via FlexRay**

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* None identified.

–

<span id="page-19-3"></span>**[RS\_SYST\_00024] ECU Communication via FlexRay**

automotive industry.

d

c

d

c

*Supporting Material:*

*Supporting Material:*

<span id="page-19-2"></span>**[RS\_SYST\_00022] ECU Communication via LIN**

*Rationale:* LIN is widely used in the automotive systems.

*Description:* The System Template has to cover the system communication via LIN.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via FlexRay.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

20 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* FlexRay is going to become a standard communication protocol in the

<span id="page-20-2"></span>**2.2.17 Derivation of COM Stack Configuration Parameters from the System**

<span id="page-20-1"></span>**[RS\_SYST\_00025] Derivation of COM Stack Configuration Parameters from the**

*Rationale:* All ECUs connected in one communication cluster needs to be configured

The System Template shall enable the configuration of the Com Stack of the ECU. It handles those parameters that are necessary to describe the inter-ECU communication. Configuration parameters local to an ECU are not in the scope

The ECU Extract is derived from a System Description. The specification for generating the ECU Extract shall be detailed enough to enable semantically

**Template**

*Upstream requirements:* [RS\\_Main\\_00430,](#page-9-8) [RS\\_Main\\_00100](#page-9-4)

of the System Template.

*Use Case:* Generate Base ECU Configuration from ECU Extract

unambiguous generation of this artifact.

*Use Case:* Generate Base ECU Configuration from ECU Extract

*Rationale:* Tool interoperability requires unambiguous description of the ECU Extract.

21 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

consistently.

*Dependencies:* None identified.

–

<span id="page-20-3"></span>**2.2.18 ECU Extract generation rules**

*Dependencies:* None identified.

–

<span id="page-20-0"></span>**[RS\_SYST\_00027] ECU Extract generation rules** *Upstream requirements:* [RS\\_Main\\_00180,](#page-9-9) [RS\\_Main\\_00300](#page-9-1)

**System Template**

*Description:*

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

<span id="page-21-2"></span>**2.2.19 IPdu End-to-End Communication Protection support**

*Rationale:* Protect communication between COM modules.

*Upstream requirements:* [RS\\_Main\\_00010](#page-9-10)

*Dependencies:* None identified.

–

<span id="page-21-3"></span>**2.2.20 Dynamic length signals**

*Dependencies:* None identified.

<span id="page-21-1"></span>**[RS\_SYST\_00029] Dynamic length signals**

length signals.

OSEK COM

*Rationale:* Dynamic length signals can change size during run time.

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* –

*Supporting Material:*

<span id="page-21-0"></span>**[RS\_SYST\_00028] IPdu End-to-End Communication Protection support**

*Description:* The System Template shall enable to select E2E protection settings for IPdus.

*Use Case:* Transmission of safety-related data on a single channel without redundancy.

The System Template shall support a definition of dynamic length signals.

22 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

A Signal shall have either a static length or its length should vary up to some statically defined maximum. Signals with a maximum length are called dynamic

<span id="page-22-2"></span>**2.2.21 Dynamic length IPdus**

d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Use Case:*

*Supporting Material:*

<span id="page-22-0"></span>**[RS\_SYST\_00030] Dynamic length IPdus**

length signals.

Interaction Layer.

OSEK COM

*Upstream requirements:* [RS\\_Main\\_00060](#page-9-11)

*Dependencies:* None identified.

–

*Rationale:* Dynamic length IPdus can change size during run time.

<span id="page-22-3"></span>**2.2.22 Distribution of Application and Vehicle Mode Requests**

mode requests to all affected ECUs.

BSW Mode of a communication network.

decides upon a resulting mode.

<span id="page-22-1"></span>**[RS\_SYST\_00031] Distribution of Application and Vehicle Mode Requests**

*Description:* The System Template shall support the distribution of application and vehicle

23 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

A Mode Requester is an entity that requests modes from a Mode Manager by sending some data via a port with a Mode Request interface. The Mode Manager receives the incoming information, arbitrates the requests and

Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the

*Description:* The System Template shall support a definition of IPdus that contain dynamic

The Network Layer and the Data Link Layer are capable of transmitting and receiving both fixed and dynamic-length I-Pdus as determined by the

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* [\[RS\\_SYST\\_00029\]](#page-21-1)

The System Template shall provide the means to describe the timing properties

of a system's dynamics, which are determined by the consumption of

The description of timing properties in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

impacts, support for hardware dimensioning, system configuration optimization

computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

*Description:* The System Template has to cover the system communication via SAE J1939. *Rationale:* SAE J1939 protocol is an industry standard that is used in automotive systems.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

24 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

prediction early in the process.

<span id="page-23-3"></span>**2.2.24 Support of SAE J1939 Protocol Features**

<span id="page-23-1"></span>**[RS\_SYST\_00038] Support of SAE J1939 Protocol Features**

<span id="page-23-2"></span>**2.2.23 Timing properties**

d

c

d

c

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-23-0"></span>**[RS\_SYST\_00037] Timing properties** *Upstream requirements:* [RS\\_Main\\_00340](#page-9-12)

*Dependencies:* None identified.

–

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* None identified.

–

<span id="page-24-2"></span>**2.2.25 ECU Communication via Ethernet**

*Upstream requirements:* [RS\\_Main\\_00430](#page-9-8)

*Dependencies:* None identified.

–

d

c

d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-24-1"></span>**[RS\_SYST\_00039] ECU Communication via Ethernet**

automotive industry.

<span id="page-24-0"></span>**[RS\_SYST\_00052] Ethernet Switch Configuration** *Upstream requirements:* [RS\\_Main\\_00430,](#page-9-8) [RS\\_Main\\_00230](#page-9-7)

the system description.

switches and their behavior.

described.

–

*Description:* The System Template has to cover the system communication via Ethernet.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

Ethernet Switch Configuration shall provide standardized artifacts to describe the structure of egress ports, port scheduling mechanisms as well as the forwarding process within the switch. Common parameters which can be written to a switch, e.g. during the initialization phase, need to be integrated in

The timing behavior of messages within the switch depends on the configuration of switches. Therefore, the switch behavior needs to be

*Use Case:* Provide the description of an Ethernet topology including the model for

25 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* Ethernet is going to become a standard communication protocol in the

System Template shall support the definition of partial network clusters, the mapping of virtual function clusters to partial network clusters and the wakeup

The System Template shall define constraints regarding the design of Partial Network topologies. Supported and unsupported Partial Network topologies

Describe the size and location of the system wide partial network cluster vector.

Model the existence of multiple top-level PNC coordinators. Model the

shall be clearly defined to ensure a proper PNC handling. *Rationale:* System Template shall contain all system relevant parameters required for the

*Description:* System Template shall support the Pdu-based communication via Complex

*Rationale:* It shall be possible to describe the Complex Driver Pdus that are transmitted

26 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Use Case:* A new BSW module is used above the PduR, e.g a Diagnostic Service.

<span id="page-25-2"></span>**2.2.26 Support for Partial Networking**

*Upstream requirements:* [RS\\_Main\\_00460](#page-9-13)

*Dependencies:* None identified.

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-9-14)

Drivers.

*Dependencies:* None identified.

–

over the network.

<span id="page-25-3"></span>**2.2.27 Communication via Complex Drivers**

<span id="page-25-1"></span>**[RS\_SYST\_00043] Communication via Complex Drivers**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Supporting Material:*

<span id="page-25-0"></span>**[RS\_SYST\_00042] Support for Partial Networking**

information of individual ECUs.

configuration of a partial network.

coordination of PNCs on selected channels.

<span id="page-26-2"></span>**2.2.28 Description of custom bus systems**

topology level.

a System Description.

integrated as Complex Drivers

<span id="page-26-3"></span>**2.2.29 Co-existing System artifacts in the same model**

other in the same model.

update of the OEM.

[RS\_METH\_00077]

<span id="page-26-1"></span>**[RS\_SYST\_00045] Co-existing System artifacts in the same model**

The System Template shall provide means to describe different System Extracts, which can co exist with the complete system description and each

The OEM hands a system extract over to the supplier, as a formal

27 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

"requirement" specification. The supplier extends and refactors this system extract. In the next development cycle the OEM hands over an updated system extract to the supplier. The supplier updates his system extract according to the

*Upstream requirements:* [RS\\_Main\\_00230](#page-9-7)

*Dependencies:* None identified.

–

*Upstream requirements:* [RS\\_Main\\_00320](#page-9-6)

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* None identified.

*Supporting Material:*

<span id="page-26-0"></span>**[RS\_SYST\_00044] Description of custom bus systems**

*Description:* System Template shall support the integration of custom bus systems on the

*Rationale:* It shall be possible to describe the complete network topology of a vehicle with

*Use Case:* Alternative communication technologies (e.g. I2C, USB, serial line) are

<span id="page-27-2"></span>**2.2.30 Network and physical representation on signal level**

*Upstream requirements:* [RS\\_Main\\_00320](#page-9-6)

d

c

d

c

*Supporting Material:*

*Rationale:* –

*Use Case:* –

*Supporting Material:*

*Dependencies:* None identified.

–

<span id="page-27-3"></span>**2.2.31 CAN with Flexible Data-Rate**

*Upstream requirements:* [RS\\_Main\\_00026](#page-9-15)

*Dependencies:* None identified.

–

<span id="page-27-1"></span>**[RS\_SYST\_00048] CAN with Flexible Data-Rate**

than 8 byte.

*Description:* The System Template shall support the CAN FD protocol.

*Rationale:* CAN FD increases the bandwidth of a CAN network and allows payload larger

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture

28 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-27-0"></span>**[RS\_SYST\_00047] Network and physical representation on signal level**

*Description:* The System Template shall provide means to describe the physical

representation and the network representation of signals.

<span id="page-28-2"></span>**2.2.32 Support of Efficient COM for large data configuration**

Efficient COM for large data.

<span id="page-28-3"></span>**2.2.33 Data transformation of inter-ECU communication**

for inter-ECU communication.

the data transformation.

<span id="page-28-1"></span>**[RS\_SYST\_00050] Data transformation of inter-ECU communication**

*Description:* The System Template shall provide the means to describe data transformation

*Use Case:* Large composite data shall be mapped in one go to bus communication to

avoid the mapping of each atomic element of the composite data.

29 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

If data of an inter-ECU communication shall be transformed, this has to be configured within the System to enable sending and receiving ECUs to execute

prerequisites.

–

*Upstream requirements:* [RS\\_Main\\_00026](#page-9-15)

*Dependencies:* None identified.

–

*Upstream requirements:* [RS\\_Main\\_00026](#page-9-15)

d

*Rationale:*

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-28-0"></span>**[RS\_SYST\_00049] Support of Efficient COM for large data configuration**

*Description:* The System Template shall support the configuration of communication over

*Use Case:* IPdus which only contain one signal and have no special transmission mode defined can be processed by Efficient COM for large data.

Efficient COM for large data provides a lean mechanism how the interaction of RTE with the Communication Stack is handled. There are however some prerequisites which need to be fulfilled if this interaction shall be done via Efficient COM for large data. The System Template shall define these

<span id="page-29-1"></span>**2.2.34 Support of COM Based Data Transformation**

*Upstream requirements:* [RS\\_Main\\_01003](#page-10-0)

COM module.

earlier.

–

one entity to COM.

**signal-based and service-oriented communication.** *Upstream requirements:* [RS\\_Main\\_01002,](#page-9-16) [RS\\_Main\\_01003](#page-10-0)

platform gateway Ecu.

–

service-oriented communication.

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-29-0"></span>**[RS\_SYST\_00051] Support of COM Based Data Transformation**

The System Template shall provide the means to define the usage of the uint8-array API to pass the serialized representation of a composite data to

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

Usage of transformer with COM based serialization and Com Interaction to enable the communication with ECUs running AUTOSAR R4.1 versions and

<span id="page-29-2"></span>**2.2.35 Translation between signal-based and service-oriented communication**

<span id="page-29-3"></span>**[RS\_SYST\_00059] The System Template shall support the translation between**

*Description:* The System Template shall support the translation between signal-based and

*Dependencies:* As an alternative the translation may be implemented on the Adaptive platform.

30 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on a Classic

therefore a translation of these two approaches has to be performed.

<span id="page-30-0"></span>**[RS\_SYST\_00053] The System Template shall provide the ability to define nam-**

Allow automatic processing of specification elements

Please note that the System Template does not define specific naming conventions.

*Description:* The System Template shall support the definition of Secured Pdus.

*Rationale:* It shall be possible to define a Pdu that is supplemented with additional

*Use Case:* Protection of Pdus against unauthorized manipulation and replay attacks.

31 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The System Template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations,

meta data and configuration symbols used in the document of a release

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

<span id="page-30-2"></span>**2.2.36 Naming conventions**

d

c

d

c

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**ing conventions for public symbols** *Upstream requirements:* [RS\\_Main\\_00500](#page-9-17)

–

<span id="page-30-3"></span>**2.2.37 Support of Secured Pdus**

*Upstream requirements:* [RS\\_Main\\_00510](#page-9-18)

–

<span id="page-30-1"></span>**[RS\_SYST\_00054] Support of Secured Pdus**

Authentication Information.

<span id="page-31-2"></span>**2.2.38 Support of Container Pdus**

*Upstream requirements:* [RS\\_Main\\_00026](#page-9-15)

–

<span id="page-31-3"></span>**2.2.39 E2E-protected communication**

*Upstream requirements:* [RS\\_Main\\_00010](#page-9-10)

buses.

–

<span id="page-31-1"></span>**[RS\_SYST\_00056] E2E-protected communication**

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-31-0"></span>**[RS\_SYST\_00055] Support of Container Pdus**

contained Pdus.

*Description:* The System Template shall support the definition of Container Pdus.

(e.g. CAN onto CanFD or Ethernet).

*Rationale:* It shall be possible to define that one Container Pdu shall transport several

*Use Case:* Routing of Pdus from a network onto a network with higher payload possibility

*Description:* The System Template has to cover the protection of communication via E2E. *Rationale:* Enables safety-related communication over non-safety-related communication

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

32 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-32-0"></span>**2.2.40 Assigning communication graphs to particular RTE Implementation**

<span id="page-32-2"></span>**[RS\_SYST\_00057] Assigning communication graphs to particular RTE Imple-**

software components to particular RTE Implementation Plug-Ins.

<span id="page-32-3"></span>**[RS\_SYST\_00058] The System Template shall support the usage of the TLV en-**

*Description:* The System Template shall provide means to configure a SOME/IP transformer to consider TLV encoding according to the system model

33 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The existence of optional elements in composite data structures is semantically

A composite data structure that qualifies for TLV encoding is defined and used for communication on the VFB. The SOME/IP transformer configured for this composite data structure needs to take the specification of the tLV encoding

different from the receiver simply taking an initial value if the received information does not contain a respective sub-element of a composite data structure. The receiver is supposed to actively acknowledge the fact that certain information is missing and still be able to deal with this fact in a meaningful way.

The RTE of an ECU is build modularized with RTE Implementation Plug-Ins. Each communication graph is handled by a specific RTE Implementation

*Description:* The System Template shall support to assign communication graphs of

**Plug-Ins**

*Upstream requirements:* [RS\\_Main\\_00060](#page-9-11)

Plug-In.

–

<span id="page-32-1"></span>**2.2.41 Optional Elements**

**coding in SOME/IP messages**

*Upstream requirements:* [RS\\_Main\\_00280](#page-9-19)

into account

–

**mentation Plug-Ins**

*Dependencies:* – *Use Case:* –

d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Rationale:*

*Supporting Material:*

<span id="page-33-2"></span>**[RS\_SYST\_00060] The System Template shall support the modeling of Software**

composing of AUTOSAR software components and Basic Software Modules

Complex ECUs can be structurally decomposed into Software Clusters. Each Software Cluster is developed, integrated and build independent of the

Different development partners are responsible for specific software clusters. Each development partner is able to deploy its Software Cluster onto the ECU independently and to keep the rest of the software on the respective ECU

*Description:* The System Template shall provide means to define software clusters

surrounding host system of the enclosing ECU.

<span id="page-33-1"></span>**2.2.43 Interaction of a Software Cluster with the environment**

Software Clusters binary object

*Use Case:* Establishment of connections between Software Clusters

**interface of the Software Clusters binary object** d

<span id="page-33-3"></span>**[RS\_SYST\_00061] The System Template shall provide means to describe the**

*Description:* The System Template shall provide means to describe the interface of the

*Rationale:* The necessary information to access a resource defined inside of a Software Cluster shall be defined in the interface description

34 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

unchanged.

–

<span id="page-33-0"></span>**2.2.42 Software Cluster**

**Clusters** d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

–

*Supporting Material:*

c

<span id="page-34-0"></span>**2.2.44 Software Cluster Resource**

–

Resources

<span id="page-34-1"></span>**2.2.45 Ethernet IEEE1722Tp Stream support**

Std 1722-2016 [\[4\]](#page-7-3)

are supported.

–

consuming the streams.

<span id="page-34-3"></span>**[RS\_SYST\_00063] Ethernet IEEE1722Tp Stream support** d

**Cluster Resources** d

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

<span id="page-34-2"></span>**[RS\_SYST\_00062] The System Template shall support the modeling of Software**

*Rationale:* A Software Cluster is able to provide resources that can be accessed by other software clusters and to use resources of other Software Clusters

*Description:* The System Template shall support the modeling of streams according to IEEE

35 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Define the existence of IEEE1722Tp streams and who is producing and

Provide information about each stream content such that bandwith calculations

*Rationale:* Configuration of streams, the stream providers, and stream consumers.

*Description:* The System Template shall support the modeling of Software Cluster

<span id="page-35-0"></span>**2.2.46 Ethernet Switch Filtering and Policing**

<span id="page-35-3"></span>**[RS\_SYST\_00064] Ethernet Switch Filtering and Policing** d

prevent denial of service attacks.

IEEE Std 802.1Q-2018, section Qci 8.6

*Use Case:* Ensure bandwith for critical applications.

*Dependencies:* –

<span id="page-35-1"></span>**2.2.47 Firewall configuration**

<span id="page-35-2"></span>**[RS\_SYST\_00065] Firewall configuration**

*Upstream requirements:* [RS\\_Main\\_01008,](#page-10-1) [RS\\_Main\\_00170](#page-9-20)

network traffic.

–

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Description:* The System Template shall support Ethernet Switch Filtering and Policing.

*Rationale:* These mechanisms can be used to avoid bursts, restrict babbling idiots and to

The System Template shall provide the means to describe network packet patterns that are checked by a Firewall and the respective actions that are carried out by the Firewall in case that the pattern matches with the actual

36 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-36-0"></span>**2.2.48 Support of Variant Handling**

*Upstream requirements:* [RS\\_Main\\_00360](#page-9-21)

–

in an AUTOSAR model.

d

c

*Rationale:* – *Dependencies:* –

*Supporting Material:*

<span id="page-36-1"></span>**[RS\_SYST\_00066] The System Template shall support variant handling**

*Description:* The System Template shall provide the means to specify variants in a System

*Use Case:* Express basic product lines (e.g Compact Class, Middle Class, Luxury Class)

37 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Description, e.g. Topology, Software Mapping or Communication variants.

<span id="page-37-0"></span>**3 Change History**

<span id="page-37-2"></span>**3.1.1 Removed SRS Items**

**Number Heading**

<span id="page-37-3"></span>**3.1.2 Changed SRS Items**

**Number Heading**

<span id="page-37-4"></span>**3.1.3 Added SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00027\]](#page-20-0) ECU Extract generation rules

[RS\_SYST\_00033] Software-to-ECU mapping variants

[\[RS\\_SYST\\_00038\]](#page-23-1) Support of SAE J1939 Protocol Features [\[RS\\_SYST\\_00039\]](#page-24-1) ECU Communication via Ethernet

[\[RS\\_SYST\\_00029\]](#page-21-1) Dynamic length signals [\[RS\\_SYST\\_00030\]](#page-22-0) Dynamic length IPdus

[RS\_SYST\_00035] Data mapping variants [RS\_SYST\_00036] Communication variants [\[RS\\_SYST\\_00037\]](#page-23-0) Timing properties

[RS\_SYST\_00032] Topology variants

[RS\_SYST\_00040] Timing constraints [RS\_SYST\_00041] Variants in ECU Extract

[RS\_SYST\_00034] Timing variants

[RS\_SYST\_00004] Variant Handling [RS\_SYST\_00005] Timing Requirements

<span id="page-37-1"></span>**3.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

[\[RS\\_SYST\\_00001\]](#page-11-0) Mixed Systems (AUTOSAR/NON-AUTOSAR) [\[RS\\_SYST\\_00007\]](#page-13-0) Mapping of Software Components to ECUs

[\[RS\\_SYST\\_00028\]](#page-21-0) IPdu End-to-End Communication Protection support

[\[RS\\_SYST\\_00031\]](#page-22-1) Distribution of Application and Vehicle Mode Requests

**Table 3.1: Removed Specification Items in 4.0.1**

**Table 3.2: Changed Specification Items in 4.0.1**

**Table 3.3: Added Specification Items in 4.0.1**

38 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-38-0"></span>**3.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-38-4"></span>**3.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

**Table 3.4: Added Specification Items in 4.0.3**

39 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-38-8"></span>**3.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-38-1"></span>**3.2.1 Removed SRS Items**

<span id="page-38-2"></span>**3.2.2 Changed SRS Items**

<span id="page-38-3"></span>**3.2.3 Added SRS Items**

<span id="page-38-5"></span>**3.3.1 Removed SRS Items**

<span id="page-38-6"></span>**3.3.2 Changed SRS Items**

<span id="page-38-7"></span>**3.3.3 Added SRS Items**

**Number Heading**

<span id="page-38-9"></span>**3.4.1 Removed SRS Items**

[\[RS\\_SYST\\_00042\]](#page-25-0) Support for Partial Networking

N/A

N/A

N/A

N/A

N/A

N/A

<span id="page-39-0"></span>**3.4.2 Changed SRS Items**

<span id="page-39-1"></span>**3.4.3 Added SRS Items**

**Number Heading**

<span id="page-39-3"></span>**3.5.1 Removed SRS Items**

<span id="page-39-4"></span>**3.5.2 Changed SRS Items**

<span id="page-39-5"></span>**3.5.3 Added SRS Items**

<span id="page-39-7"></span>**3.6.1 Removed SRS Items**

<span id="page-39-8"></span>**3.6.2 Changed SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00014\]](#page-15-3) Data Segmentation

[\[RS\\_SYST\\_00043\]](#page-25-1) Communication via Complex Device Drivers

[\[RS\\_SYST\\_00045\]](#page-26-1) Co-existing System artifacts in the same model [RS\_SYST\_00046] Different views on the system's SWC-structure [\[RS\\_SYST\\_00047\]](#page-27-0) Network and physical representation on signal level

<span id="page-39-2"></span>**3.5 Change History for AUTOSAR 4.1.1 against 4.1.2**

<span id="page-39-6"></span>**3.6 Change History for AUTOSAR 4.1.2 against 4.2.1**

40 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**Table 3.5: Added Specification Items in 4.1.1**

[\[RS\\_SYST\\_00044\]](#page-26-0) Description of custom bus systems

[\[RS\\_SYST\\_00048\]](#page-27-1) CAN with Flexible Data-Rate

N/A

N/A

N/A

N/A

N/A

**Table 3.6: Changed Specification Items in 4.2.1**

**Table 3.7: Added Specification Items in 4.2.1**

[\[RS\\_SYST\\_00049\]](#page-28-0) Support of Efficient COM for large data configuration [\[RS\\_SYST\\_00050\]](#page-28-1) Data transformation of inter-ECU communication [\[RS\\_SYST\\_00051\]](#page-29-0) Support of COM Based Data Transformation

<span id="page-40-1"></span>**3.7 Change History for AUTOSAR 4.2.1 against 4.2.2**

<span id="page-40-5"></span>**3.8 Change History for AUTOSAR 4.2.2 against 4.3.0**

41 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-40-0"></span>**3.6.3 Added SRS Items**

**Number Heading**

<span id="page-40-2"></span>**3.7.1 Removed SRS Items**

<span id="page-40-3"></span>**3.7.2 Changed SRS Items**

<span id="page-40-4"></span>**3.7.3 Added SRS Items**

<span id="page-40-6"></span>**3.8.1 Added Requirements in 4.3.0**

<span id="page-40-7"></span>**3.8.2 Changed Requirements in 4.3.0**

N/A

N/A

N/A

none

none

[\[RS\\_SYST\\_00052\]](#page-24-0) Ethernet Switch Configuration

[\[RS\\_SYST\\_00053\]](#page-30-0) Naming conventions [\[RS\\_SYST\\_00054\]](#page-30-1) Support of Secured Pdus [\[RS\\_SYST\\_00055\]](#page-31-0) Support of Container Pdus [\[RS\\_SYST\\_00056\]](#page-31-1) E2E-protected communication

<span id="page-41-0"></span>**3.8.3 Deleted Requirements in 4.3.0**

<span id="page-41-2"></span>**3.9.1 Added Requirements in 4.3.1**

<span id="page-41-3"></span>**3.9.2 Changed Requirements in 4.3.1**

<span id="page-41-4"></span>**3.9.3 Deleted Requirements in 4.3.1**

<span id="page-41-6"></span>**3.10.1 Added Requirements in 4.4.0**

<span id="page-41-7"></span>**3.10.2 Changed Requirements in 4.4.0**

**Number Heading**

[\[RS\\_SYST\\_00058\]](#page-32-3)

none

none

none

none

[RS\_SYST\_00010] Exclusive Mapping of SWCs [RS\_SYST\_00011] Dedicated Mapping of SWCs

**Table 3.8: Deleted Traceables in 4.3.0**

<span id="page-41-1"></span>**3.9 Change History for AUTOSAR 4.3.0 against 4.3.1**

<span id="page-41-5"></span>**3.10 Change History for AUTOSAR 4.3.1 against 4.4.0**

SOME/IP messages

[\[RS\\_SYST\\_00057\]](#page-32-2) Assigning communication graphs to particular RTE Implementation Plug-Ins

**Table 3.9: Added Requirements in 4.4.0**

42 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The System Template shall support the usage of the TLV encoding in

**Id Heading**

<span id="page-42-0"></span>**3.10.3 Deleted Requirements in 4.4.0**

<span id="page-42-2"></span>**3.11.1 Added Requirements in 19-11**

<span id="page-42-3"></span>**3.11.2 Changed Requirements in 19-11**

<span id="page-42-4"></span>**3.11.3 Deleted Requirements in 19-11**

<span id="page-42-6"></span>**3.12.1 Added Requirements in R20-11**

sources

<span id="page-42-7"></span>**3.12.2 Changed Requirements in R20-11**

**Number Heading**

[\[RS\\_SYST\\_00061\]](#page-33-3)

[\[RS\\_SYST\\_00062\]](#page-34-2)

none

**Number Heading**

[\[RS\\_SYST\\_00059\]](#page-29-3)

<span id="page-42-1"></span>**3.11 Change History for AUTOSAR 4.4.0 against 19-11**

service-oriented communication.

<span id="page-42-5"></span>**3.12 Change History for AUTOSAR R19-11 against R20-11**

[\[RS\\_SYST\\_00060\]](#page-33-2) The System Template shall support the modeling of Software Clusters

**Table 3.11: Added Requirements in R20-11**

43 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Software Clusters binary object

**Table 3.10: Added Requirements in 19-11**

The System Template shall support the translation between signal-based and

The System Template shall provide means to describe the interface of the

The System Template shall support the modeling of Software Cluster Re-

none

none

none

<span id="page-43-0"></span>**3.12.3 Deleted Requirements in R20-11**

<span id="page-43-2"></span>**3.13.1 Added Requirements in R21-11**

<span id="page-43-3"></span>**3.13.2 Changed Requirements in R21-11**

<span id="page-43-4"></span>**3.13.3 Deleted Requirements in R21-11**

<span id="page-43-6"></span>**3.14.1 Added Requirements in R22-11**

<span id="page-43-7"></span>**3.14.2 Changed Requirements in R22-11**

<span id="page-43-8"></span>**3.14.3 Deleted Requirements in R22-11**

[\[RS\\_SYST\\_00042\]](#page-25-0) Support for Partial Networking

**Number Heading**

<span id="page-43-1"></span>**3.13 Change History for AUTOSAR R20-11 against R21-11**

<span id="page-43-5"></span>**3.14 Change History for AUTOSAR R21-11 against R22-11**

**Table 3.12: Changed Requirements in R22-11**

44 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

none

none

none

none

none

none

<span id="page-44-0"></span>**3.15 Change History for AUTOSAR R22-11 against R23-11**

<span id="page-44-4"></span>**3.16 Change History for AUTOSAR R23-11 against R24-11**

**Table 3.14: Added Requirements in R24-11**

45 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[\[RS\\_SYST\\_00066\]](#page-36-1) The System Template shall support variant handling

**Table 3.13: Added Requirements in R23-11**

<span id="page-44-1"></span>**3.15.1 Added Requirements in R23-11**

<span id="page-44-2"></span>**3.15.2 Changed Requirements in R23-11**

<span id="page-44-3"></span>**3.15.3 Deleted Requirements in R23-11**

<span id="page-44-5"></span>**3.16.1 Added Requirements in R24-11**

[\[RS\\_SYST\\_00065\]](#page-35-2) Firewall configuration

<span id="page-44-6"></span>**3.16.2 Changed Requirements in R24-11**

**Number Heading**

[\[RS\\_SYST\\_00063\]](#page-34-3) Ethernet IEEE1722Tp Stream support [\[RS\\_SYST\\_00064\]](#page-35-3) Ethernet Switch Filtering and Policing

**Number Heading**

none

none

none

<span id="page-45-0"></span>**3.16.3 Deleted Requirements in R24-11**

[RS\_SYST\_00023] ECU Communication via MOST

[RS\_SYST\_00033] Software-to-ECU mapping variants

[RS\_SYST\_00046] Different views on the system's SWC-structure

**Table 3.15: Deleted Requirements in R24-11**

46 of 46 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**Number Heading**

[RS\_SYST\_00015] Bus bandwidth

[RS\_SYST\_00026] Fibex compatibility [RS\_SYST\_00032] Topology variants

[RS\_SYST\_00034] Timing Variants

[RS\_SYST\_00040] Timing constraints

[RS\_SYST\_00035] Data mapping variants [RS\_SYST\_00036] Communication variants

[RS\_SYST\_00041] Variants in ECU Extract