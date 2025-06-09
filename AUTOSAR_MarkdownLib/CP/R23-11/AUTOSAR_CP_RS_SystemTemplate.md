• Added IEEE1722Tp Stream support

• Added Ethernet Switch Filtering and

requirement

Policing requirement

ChangeDocumentation

• No content changes

Translation

published

5

1 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

• editorial changes;

• Added Software Cluster

the ChangeDocumentation

requirements;For details please refer to

• Added requirement for Signal-To-Service

• Changed Document Status from Final to

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

For details please refer to the

• Updated [\[RS\\_SYST\\_00042\]](#page-26-0)

**Document Title** Requirements on System

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 213

Template

**Document Change History**

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

[\[RS\\_SYST\\_00056\]](#page-32-0)

[\[RS\\_SYST\\_00048\]](#page-29-2)

SYSCT35, SYSCT36

[\[RS\\_SYST\\_00037\]](#page-24-0) and [\[RS\\_SYST\\_00040\]](#page-25-2)

• Legal disclaimer revised

• Legal disclaimer revised

Administration • Added requirement [\[RS\\_SYST\\_00042\]](#page-26-0)

• Layout update.

• Added requirements [\[RS\\_SYST\\_00049\]](#page-29-0), [\[RS\\_SYST\\_00050\]](#page-29-1), [\[RS\\_SYST\\_00051\]](#page-30-0), [\[RS\\_SYST\\_00052\]](#page-25-0), [\[RS\\_SYST\\_00053\]](#page-31-0), [\[RS\\_SYST\\_00054\]](#page-31-1), [\[RS\\_SYST\\_00055\]](#page-31-2),

• Added requirements [\[RS\\_SYST\\_00043\]](#page-27-0), [\[RS\\_SYST\\_00044\]](#page-27-1), [\[RS\\_SYST\\_00045\]](#page-27-2), [\[RS\\_SYST\\_00046\]](#page-28-0), [\[RS\\_SYST\\_00047\]](#page-28-1),

• Added requirements [\[RS\\_SYST\\_00027\]](#page-20-0), [\[RS\\_SYST\\_00028\]](#page-20-1), [\[RS\\_SYST\\_00029\]](#page-21-0), [\[RS\\_SYST\\_00030\]](#page-21-1), [\[RS\\_SYST\\_00031\]](#page-21-2), [\[RS\\_SYST\\_00037\]](#page-24-0), [\[RS\\_SYST\\_00038\]](#page-24-1), [\[RS\\_SYST\\_00039\]](#page-25-1), [\[RS\\_SYST\\_00041\]](#page-26-1)

• Refined requirement SYSCT0004 with SYSCT32, SYSCT33, SYSCT34,

• Refined requirement SYSCT0005 with

• Refined requirement [\[RS\\_SYST\\_00007\]](#page-13-0), [\[RS\\_SYST\\_00001\]](#page-12-0), [\[RS\\_SYST\\_00035\]](#page-23-0)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

• Added requirements [\[RS\\_SYST\\_00025\]](#page-19-0)

• Set requirement [\[RS\\_SYST\\_00023\]](#page-18-0) to

• Document meta information extended

Release as a separate Document. The Specification of System Template V1.0.0 has been split into independent documents

• Small layout adaptations made

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

of System Template V1.0.0

• Initial release as part of the Specification

• Release Notes added

and [\[RS\\_SYST\\_00026\]](#page-20-2)

"postponed"

for Release 2.1

4

Administration

Administration

Administration

3 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-8-0) 9

[2 Requirements](#page-12-1) 13

[1.1 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Requirements Tracing](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Category: Main Requirements](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Compatibility between the AUTOSAR Templates](#page-12-3) . . . . . . . . 13 [2.2 Category: System Template Requirements](#page-12-4) . . . . . . . . . . . . . . . . . 13 [2.2.1 Legacy systems](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.2 Basic Software and RTE Resources](#page-13-1) . . . . . . . . . . . . . . . 14 [2.2.3 Iterative Development](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.4 Mapping of Software Components to ECUs](#page-13-3) . . . . . . . . . . . 14 [2.2.5 Mapping of Software Components to ECUs: Clustering](#page-14-0) . . . . 15 [2.2.6 Mapping of Software Components to ECUs: Separation](#page-14-1) . . . . 15 [2.2.7 Topology Description](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.8 Data Segmentation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.9 Bus bandwidth](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.10 Dedicated physical connections](#page-16-0) . . . . . . . . . . . . . . . . . 17 [2.2.11 Mapping of signals to the same physical line](#page-16-1) . . . . . . . . . . 17 [2.2.12 Mapping of signals to different physical lines](#page-17-0) . . . . . . . . . . 18 [2.2.13 Mapping of signals to a specific physical line](#page-17-1) . . . . . . . . . . 18 [2.2.14 Exclusion of signals from a specific physical line](#page-17-2) . . . . . . . . 18 [2.2.15 ECU Communication via CAN](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [2.2.16 ECU Communication via LIN](#page-18-2) . . . . . . . . . . . . . . . . . . . 19 [2.2.17 ECU Communication via MOST](#page-18-3) . . . . . . . . . . . . . . . . . 19 [2.2.18 ECU Communication via FlexRay](#page-19-1) . . . . . . . . . . . . . . . . 20

[2.2.19 Derivation of COM Stack Configuration Parameters from the](#page-19-2)

5 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[2.2.20 ASAM FIBEX compatibility](#page-20-3) . . . . . . . . . . . . . . . . . . . . 21 [2.2.21 ECU Extract generation rules](#page-20-4) . . . . . . . . . . . . . . . . . . . 21 [2.2.22 IPdu End-to-End Communication Protection support](#page-20-5) . . . . . . 21 [2.2.23 Dynamic length signals](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.24 Dynamic length IPdus](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.25 Distribution of Application and Vehicle Mode Requests](#page-21-5) . . . . 22 [2.2.26 Topology variants](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.27 Software-to-ECU mapping variants](#page-22-1) . . . . . . . . . . . . . . . 23 [2.2.28 Timing Variants](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.29 Data mapping variants](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.30 Communication variants](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.31 Timing properties](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2.32 Support of SAE J1939 Protocol Features](#page-24-3) . . . . . . . . . . . . 25 [2.2.33 ECU Communication via Ethernet](#page-25-3) . . . . . . . . . . . . . . . . 26 [2.2.34 Timing constraints](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [2.2.35 Variants in ECU Extract](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27

[System Template](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[2.2.36 Support for Partial Networking](#page-26-3) . . . . . . . . . . . . . . . . . . 27 [2.2.37 Communication via Complex Drivers](#page-27-3) . . . . . . . . . . . . . . . 28 [2.2.38 Description of custom bus systems](#page-27-4) . . . . . . . . . . . . . . . 28 [2.2.39 Co-existing System artifacts in the same model](#page-27-5) . . . . . . . . . 28 [2.2.40 Different views on the system's SWC-structure](#page-28-2) . . . . . . . . . 29 [2.2.41 Network and physical representation on signal level](#page-28-3) . . . . . . 29 [2.2.42 CAN with Flexible Data-Rate](#page-29-3) . . . . . . . . . . . . . . . . . . . 30 [2.2.43 Support of Efficient COM for large data configuration](#page-29-4) . . . . . 30 [2.2.44 Data transformation of inter-ECU communication](#page-29-5) . . . . . . . . 30 [2.2.45 Support of COM Based Data Transformation](#page-30-1) . . . . . . . . . . 31

[2.2.46 Translation between signal-based and service-oriented com-](#page-30-2)

[2.2.51 Assigning communication graphs to particular RTE Imple-](#page-32-2)

[3 Change History](#page-36-0) 37

6 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[3.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-36-1) . . . . . . . . . . . . . 37 [3.1.1 Removed SRS Items](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . 37 [3.1.2 Changed SRS Items](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.1.3 Added SRS Items](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-37-0) . . . . . . . . . . . . . 38 [3.2.1 Removed SRS Items](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [3.2.2 Changed SRS Items](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.2.3 Added SRS Items](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-37-4) . . . . . . . . . . . . . 38 [3.3.1 Removed SRS Items](#page-37-5) . . . . . . . . . . . . . . . . . . . . . . . 38 [3.3.2 Changed SRS Items](#page-37-6) . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.3.3 Added SRS Items](#page-37-7) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-37-8) . . . . . . . . . . . . . 38 [3.4.1 Removed SRS Items](#page-37-9) . . . . . . . . . . . . . . . . . . . . . . . 38 [3.4.2 Changed SRS Items](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.3 Added SRS Items](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.5 Change History for AUTOSAR 4.1.1 against 4.1.2](#page-38-2) . . . . . . . . . . . . . 39 [3.5.1 Removed SRS Items](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.5.2 Changed SRS Items](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.5.3 Added SRS Items](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . . . 39

[2.2.47 Naming conventions](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.2.48 Support of Secured Pdus](#page-31-4) . . . . . . . . . . . . . . . . . . . . . 32 [2.2.49 Support of Container Pdus](#page-31-5) . . . . . . . . . . . . . . . . . . . . 32 [2.2.50 E2E-protected communication](#page-32-1) . . . . . . . . . . . . . . . . . . 33

[2.2.52 Optional Elements](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.2.53 Software Cluster](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.2.54 Interaction of a Software Cluster with the environment](#page-34-0) . . . . . 35 [2.2.55 Software Cluster Resource](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [2.2.56 Ethernet IEEE1722Tp Stream support](#page-34-2) . . . . . . . . . . . . . . 35 [2.2.57 Ethernet Switch Filtering and Policing](#page-35-0) . . . . . . . . . . . . . . 36

[munication](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[mentation Plug-Ins](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[3.6 Change History for AUTOSAR 4.1.2 against 4.2.1](#page-38-6) . . . . . . . . . . . . . 39 [3.6.1 Removed SRS Items](#page-38-7) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.6.2 Changed SRS Items](#page-38-8) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.6.3 Added SRS Items](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.7 Change History for AUTOSAR 4.2.1 against 4.2.2](#page-39-1) . . . . . . . . . . . . . 40 [3.7.1 Removed SRS Items](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.7.2 Changed SRS Items](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.7.3 Added SRS Items](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.8 Change History for AUTOSAR 4.2.2 against 4.3.0](#page-39-5) . . . . . . . . . . . . . 40 [3.8.1 Added Requirements in 4.3.0](#page-39-6) . . . . . . . . . . . . . . . . . . . 40 [3.8.2 Changed Requirements in 4.3.0](#page-39-7) . . . . . . . . . . . . . . . . . 40 [3.8.3 Deleted Requirements in 4.3.0](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [3.9 Change History for AUTOSAR 4.3.0 against 4.3.1](#page-40-1) . . . . . . . . . . . . . 41 [3.9.1 Added Requirements in 4.3.1](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [3.9.2 Changed Requirements in 4.3.1](#page-40-3) . . . . . . . . . . . . . . . . . 41 [3.9.3 Deleted Requirements in 4.3.1](#page-40-4) . . . . . . . . . . . . . . . . . . 41 [3.10 Change History for AUTOSAR 4.3.1 against 4.4.0](#page-40-5) . . . . . . . . . . . . . 41 [3.10.1 Added Requirements in 4.4.0](#page-40-6) . . . . . . . . . . . . . . . . . . . 41 [3.10.2 Changed Requirements in 4.4.0](#page-40-7) . . . . . . . . . . . . . . . . . 41 [3.10.3 Deleted Requirements in 4.4.0](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.11 Change History for AUTOSAR 4.4.0 against 19-11](#page-41-1) . . . . . . . . . . . . 42 [3.11.1 Added Requirements in 19-11](#page-41-2) . . . . . . . . . . . . . . . . . . 42 [3.11.2 Changed Requirements in 19-11](#page-41-3) . . . . . . . . . . . . . . . . . 42 [3.11.3 Deleted Requirements in 19-11](#page-41-4) . . . . . . . . . . . . . . . . . . 42 [3.12 Change History for AUTOSAR R19-11 against R20-11](#page-41-5) . . . . . . . . . . 42 [3.12.1 Added Requirements in R20-11](#page-41-6) . . . . . . . . . . . . . . . . . 42 [3.12.2 Changed Requirements in R20-11](#page-41-7) . . . . . . . . . . . . . . . . 42 [3.12.3 Deleted Requirements in R20-11](#page-42-0) . . . . . . . . . . . . . . . . . 43 [3.13 Change History for AUTOSAR R20-11 against R21-11](#page-42-1) . . . . . . . . . . 43 [3.13.1 Added Requirements in R21-11](#page-42-2) . . . . . . . . . . . . . . . . . 43 [3.13.2 Changed Requirements in R21-11](#page-42-3) . . . . . . . . . . . . . . . . 43 [3.13.3 Deleted Requirements in R21-11](#page-42-4) . . . . . . . . . . . . . . . . . 43 [3.14 Change History for AUTOSAR R21-11 against R22-11](#page-42-5) . . . . . . . . . . 43 [3.14.1 Added Requirements in R22-11](#page-42-6) . . . . . . . . . . . . . . . . . 43 [3.14.2 Changed Requirements in R22-11](#page-42-7) . . . . . . . . . . . . . . . . 43 [3.14.3 Deleted Requirements in R22-11](#page-42-8) . . . . . . . . . . . . . . . . . 43 [3.15 Change History for AUTOSAR R22-11 against R23-11](#page-43-0) . . . . . . . . . . 44 [3.15.1 Added Requirements in R23-11](#page-43-1) . . . . . . . . . . . . . . . . . 44 [3.15.2 Changed Requirements in R23-11](#page-43-2) . . . . . . . . . . . . . . . . 44 [3.15.3 Deleted Requirements in R23-11](#page-43-3) . . . . . . . . . . . . . . . . . 44

7 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**References**

<span id="page-7-0"></span>[1] System Template

<span id="page-7-2"></span>[3] Main Requirements

<span id="page-7-1"></span>[2] Standardization Template

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

Sensitive Applications in Bridged Local Area Networks

<span id="page-7-3"></span>[4] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

8 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-8-0"></span>**1 Scope of this document**

or channel.

The System Template covers the following areas:

the exchange of frames with certain properties.

ware components onto signals and frames.

This document collects the requirements on the System Template (SYS-T). The main goal of the System Template is the definition of a relationship between the pure Software View on the System and a Physical System Architecture with networked ECUs.

• System topology: In the system topology the logical layout of the system is described. This means it is documented which ECU is connected to which cluster

• Communication properties: The central purpose of a communication system is

• Mapping: The mapping covers the distribution of software components to ECUs as well as the mapping of data elements that are to be exchanged between soft-

The requirements collected in this document will be satisfied by the System Template specification [\[1\]](#page-7-0). This document implements most of the requirements stated here.

9 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-9-0"></span>**1.1 Document Conventions**

([\[2\]](#page-7-1)).

Traceability ([\[2\]](#page-7-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

10 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-10-0"></span>**1.2 Requirements Tracing**

<span id="page-10-17"></span>**[RS\_Main\_00026]** AUTOSAR shall support high speed

<span id="page-10-12"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-10-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-10-18"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-10-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-10-14"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

<span id="page-10-16"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software architecture

<span id="page-10-9"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-10-8"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-10-15"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-10-6"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

between executed SW

Communication Interface

deployment and reallocation of AUTOSAR Application Software

Communication Protocols

exchange formats to support work-share in large inter and intra company development groups

specify system development

continuous timing requirement

software standards and consolidate de-facto standards for basic software

automotive communication standards

to organize mode management on Application, ECU and System level

<span id="page-10-10"></span><span id="page-10-2"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_SYST\\_00027\]](#page-20-0) **[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_SYST\\_00001\]](#page-12-0)

<span id="page-10-4"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

**Requirement Description Satisfied by**

and high bandwidth communication

<span id="page-10-11"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SYST\\_00028\]](#page-20-1) [\[RS\\_SYST\\_00056\]](#page-32-0)

<span id="page-10-5"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SYST\\_00003\]](#page-13-4) [\[RS\\_SYST\\_00008\]](#page-14-2)

<span id="page-10-7"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_SYST\\_00013\]](#page-15-3) [\[RS\\_SYST\\_00014\]](#page-15-4)

<span id="page-10-13"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_SYST\\_00032\]](#page-22-2) [\[RS\\_SYST\\_00033\]](#page-22-3)

ment of these.

The following table references the requirements specified in [\[3\]](#page-7-2) and links to the fulfill-

[\[RS\\_SYST\\_00048\]](#page-29-2) [\[RS\\_SYST\\_00049\]](#page-29-0) [\[RS\\_SYST\\_00050\]](#page-29-1) [\[RS\\_SYST\\_00055\]](#page-31-2)

[\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-16-3) [\[RS\\_SYST\\_00018\]](#page-17-3) [\[RS\\_SYST\\_00019\]](#page-17-4) [\[RS\\_SYST\\_00020\]](#page-17-5)

[\[RS\\_SYST\\_00031\]](#page-21-2) [\[RS\\_SYST\\_00057\]](#page-32-3)

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00025\]](#page-19-0)

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00008\]](#page-14-2) [\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-16-3) [\[RS\\_SYST\\_00018\]](#page-17-3) [\[RS\\_SYST\\_00019\]](#page-17-4)

[\[RS\\_SYST\\_00044\]](#page-27-1) [\[RS\\_SYST\\_00052\]](#page-25-0)

[\[RS\\_SYST\\_00006\]](#page-12-6) [\[RS\\_SYST\\_00027\]](#page-20-0)

[\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00013\]](#page-15-3) [\[RS\\_SYST\\_00045\]](#page-27-2) [\[RS\\_SYST\\_00047\]](#page-28-1)

[\[RS\\_SYST\\_00037\]](#page-24-0) [\[RS\\_SYST\\_00040\]](#page-25-2)

[\[RS\\_SYST\\_00034\]](#page-23-4) [\[RS\\_SYST\\_00035\]](#page-23-0) [\[RS\\_SYST\\_00036\]](#page-23-5) [\[RS\\_SYST\\_00041\]](#page-26-1)

[\[RS\\_SYST\\_00015\]](#page-15-5) [\[RS\\_SYST\\_00021\]](#page-18-4) [\[RS\\_SYST\\_00022\]](#page-18-5) [\[RS\\_SYST\\_00023\]](#page-18-0) [\[RS\\_SYST\\_00024\]](#page-19-3) [\[RS\\_SYST\\_00025\]](#page-19-0) [\[RS\\_SYST\\_00029\]](#page-21-0) [\[RS\\_SYST\\_00030\]](#page-21-1) [\[RS\\_SYST\\_00038\]](#page-24-1) [\[RS\\_SYST\\_00039\]](#page-25-1)

[\[RS\\_SYST\\_00020\]](#page-17-5)

[\[RS\\_SYST\\_00058\]](#page-33-2)

[\[RS\\_SYST\\_00043\]](#page-27-0)

[\[RS\\_SYST\\_00026\]](#page-20-2)

[\[RS\\_SYST\\_00052\]](#page-25-0)

[\[RS\\_SYST\\_00042\]](#page-26-0)

5

11 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

4

**Table 1.1: RequirementsTracing**

12 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

[\[RS\\_SYST\\_00053\]](#page-31-0)

[\[RS\\_SYST\\_00059\]](#page-30-3)

[\[RS\\_SYST\\_00051\]](#page-30-0) [\[RS\\_SYST\\_00059\]](#page-30-3)

**Requirement Description Satisfied by**

service-oriented communication

data-oriented communication

<span id="page-11-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_SYST\\_00054\]](#page-31-1)

<span id="page-11-2"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-11-1"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-11-0"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-12-1"></span>**2 Requirements**

*Dependencies:* None identified.

chain.

–

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00190\)](#page-10-2)*

c*[\(RS\\_Main\\_00300\)](#page-10-1)*

<span id="page-12-5"></span>**2.2.1 Legacy systems**

*Dependencies:* None identified.

–

<span id="page-12-2"></span>**2.1 Category: Main Requirements**

<span id="page-12-3"></span>**2.1.1 Compatibility between the AUTOSAR Templates**

<span id="page-12-4"></span>**2.2 Category: System Template Requirements**

treated by System Template.

must be ensured.

components.

<span id="page-12-0"></span>**[RS\_SYST\_00001] Mixed Systems (AUTOSAR/NON-AUTOSAR)** d

*Description:* System constraints, which arise through usage of mixed systems, must be

together on the same system ("mixed" systems).

The transition between non-AUTOSAR systems to full-AUTOSAR systems can only be achieved gradually. Furthermore, interoperability with legacy solutions

Thus, it must be possible to have AUTOSAR and non-AUTOSAR ECUs

Gradual AUTOSAR introduction into an existing architecture e.g. it shall be

possible to handle signals not originating from AUTOSAR software

13 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-12-6"></span>**[RS\_SYST\_00006] Compatibility between the AUTOSAR Templates** d

references to elements of another AUTOSAR template. *Rationale:* Ensuring coherence and interoperability between AUTOSAR templates.

The compatibility between the AUTOSAR Templates must be guaranteed. In this context, compatibility means that each AUTOSAR template can have

Development of an in-vehicle electronic architecture (software modelling, hardware modelling and mapping constraint modelling) using the same tool

<span id="page-13-1"></span>**2.2.2 Basic Software and RTE Resources**

RTE.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00100\)](#page-10-4)*

<span id="page-13-4"></span>**[RS\_SYST\_00003] Iterative Development** d

<span id="page-13-2"></span>**2.2.3 Iterative Development**

*Dependencies:* None identified.

–

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* None identified.

c*[\(RS\\_Main\\_00030\)](#page-10-5)*

<span id="page-13-5"></span>**[RS\_SYST\_00002] Basic Software Resources and RTE Resources** d

and features on a small ECU.

next system generation steps.

<span id="page-13-3"></span>**2.2.4 Mapping of Software Components to ECUs**

<span id="page-13-0"></span>**[RS\_SYST\_00007] Mapping of Software Components to ECUs** d

units residing in one ECU shall also be possible.

5

14 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Description:* The System Template has to cover resource requests of the basic SW and the

time, etc.). Such limitations act as constraints during the mapping process.

During the development of an AUTOSAR system, solutions found in former steps of the system design process are themselves system constraints for the

If new functionalities are added to a vehicle project in a late development phase, the current mapping become itself a constraint for the mapping of the

The System Template has to describe the mapping of software components to ECUs. An optional mapping of software components to individual processing

new SW components associated with such new functionalities.

*Rationale:* Resources of an ECU are, by their own definition, limited (RAM, ROM, CPU

*Use Case:* Taking into account memory limitations when allocating AUTOSAR services

*Description:* The System Template has to support an iterative system development.

4

constraint for the real mapping process.

<span id="page-14-0"></span>**2.2.5 Mapping of Software Components to ECUs: Clustering**

together onto the same ECU.

or very strict timing requirements.

<span id="page-14-1"></span>**2.2.6 Mapping of Software Components to ECUs: Separation**

cannot be on the same ECU. *Rationale:* To enhance the independence of redundant SWC.

For safety reasons (or simply due to the experience) some specific Software Components can run only on some specific ECUs. Such "pre-mapping" is a

The System Constraint Description has to cover the clustering of SW Components. SW Component Clustering means that two SW Components

The System Constraint Description has to cover the separation of SW Components. SW Component Separation means that two SW Components

(of course, redundancy does not always imply SWC separation).

15 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Two redundant Software Components, implementing safety critical functions, will not be mapped together on the same ECU because of safety requirements

Due to performance requirements, to safe communication requirements or simply to experience, some communication paths must be prevented to be mapped onto an external bus. Involved SW Components shall then be mapped

cannot be divided and must be mapped to the same ECU.

*Use Case:* Safe communication, which may not be carried out over a communication bus,

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00320,](#page-10-6) [RS\\_Main\\_00150\)](#page-10-3)*

<span id="page-14-2"></span>**[RS\_SYST\_00008] SWC Cluster** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00030,](#page-10-5) [RS\\_Main\\_00150\)](#page-10-3)*

<span id="page-14-3"></span>**[RS\_SYST\_00009] SWC Separation** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00030,](#page-10-5) [RS\\_Main\\_00150\)](#page-10-3)*

<span id="page-15-0"></span>**2.2.7 Topology Description**

<span id="page-15-3"></span>**[RS\_SYST\_00013] Topology** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00320,](#page-10-6) [RS\\_Main\\_00230\)](#page-10-7)*

<span id="page-15-4"></span>**[RS\_SYST\_00014] Data Segmentation** d

size.

–

<span id="page-15-5"></span>**[RS\_SYST\_00015] Bus bandwidth** d

*Dependencies:* None identified.

<span id="page-15-1"></span>**2.2.8 Data Segmentation**

*Dependencies:* None identified.

*Supporting Material:*

*Supporting Material:*

*Use Case:*

c*[\(RS\\_Main\\_00230\)](#page-10-7)*

<span id="page-15-2"></span>**2.2.9 Bus bandwidth**

*Description:* The System Template has to describe the topology of an EE System.

Components to some ECUs.

*Rationale:* The available communication paths limit the possible distributions of SW

*Use Case:* Mapping of SW Components being tightly linked from a functional point of view:

*Description:* The System Template must provide information, which can be used for the segmenting of (application) data to more than 1 frame.

*Use Case:* Transmission of diagnostic data, often longer than bus specific maximum frame

*Description:* The System Template shall support bandwidth calculation as a constraint for

*Rationale:* Bandwidth is a limited resource, acting as a constraint during the definition of

5

16 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

When defining the Communication Matrix for mixed systems (AUTOSAR and non-AUTOSAR ECUs), only one part of the Communication Matrix is freely configurable using the AUTOSAR process. That means that the available bandwidth for the AUTOSAR system generator is limited by the non-AUTOSAR

the definition of the Communication Matrix.

the Communication Matrix.

part of the Communication Matrix.

*Rationale:* Data length limitations of the underlying bus technology.

the topology must then be known in order to avoid too long data paths.

4

The System Constraint Description shall be able to describe that a signal has to be sent over a dedicated wire, which is only used by two SW-Components

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Use Case:* –

*Supporting Material:*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00030\)](#page-10-5)*

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

–

<span id="page-16-0"></span>**2.2.10 Dedicated physical connections**

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00030\)](#page-10-5)*

<span id="page-16-2"></span>**[RS\_SYST\_00016] Dedicated physical connections** d

(sender and receiver).

*Use Case:* Communication with the airbag module.

<span id="page-16-1"></span>**2.2.11 Mapping of signals to the same physical line**

*Rationale:* This technique is commonly used in current safety concepts.

<span id="page-16-3"></span>**[RS\_SYST\_00017] Mapping of signals to the same physical line** d

*Description:* The System Constraint Description shall be able to describe that a group of signals has to be sent via the same physical line.

17 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-17-0"></span>**2.2.12 Mapping of signals to different physical lines**

detection and fault handling).

<span id="page-17-1"></span>**2.2.13 Mapping of signals to a specific physical line**

<span id="page-17-4"></span>**[RS\_SYST\_00019] Mapping of signals to a specific physical line** d

to be mapped to a specific physical line.

performance and/or safety needs.

<span id="page-17-2"></span>**2.2.14 Exclusion of signals from a specific physical line**

their timing requirements.

<span id="page-17-5"></span>**[RS\_SYST\_00020] Exclusion of signals from a specific physical line** d

not to be mapped to a specific physical line.

*Description:* The System Constraint Description shall be able to describe that signals have

*Use Case:* Most of power train signals cannot be mapped to a low speed CAN bus, due to

5

18 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of some specific signals.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00030\)](#page-10-5)*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00030\)](#page-10-5)*

*Dependencies:* None identified.

requirements.

*Supporting Material:*

*Supporting Material:*

<span id="page-17-3"></span>**[RS\_SYST\_00018] Mapping of signals to different physical lines** d

*Description:* The System Constraint Description shall be able to describe, if needed, that signals between ECUs are sent via different physical lines. *Rationale:* To support hardware and information redundancy (as a mean to support fault

*Use Case:* A mean to guarantee the transmission of very safety critical data, is to force the sending of redundant copies onto different physical lines.

*Description:* The System Constraint Description shall be able to describe that signals have

*Rationale:* Some signals have to be mapped to specific physical lines due to e.g. special

*Use Case:* Powertrain signals have to be mapped to a high-speed bus, due to their timing

4

*Description:* The System Template has to cover the system communication via CAN Bus.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via LIN.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via MOST.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture. 5

19 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Rationale:* MOST is going to become a standard communication protocol in the

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

–

c*[\(RS\\_Main\\_00150,](#page-10-3) [RS\\_Main\\_00030\)](#page-10-5)*

<span id="page-18-1"></span>**2.2.15 ECU Communication via CAN**

*Dependencies:* None identified.

–

<span id="page-18-2"></span>**2.2.16 ECU Communication via LIN**

*Dependencies:* None identified.

*Dependencies:* None identified.

–

<span id="page-18-3"></span>**2.2.17 ECU Communication via MOST**

<span id="page-18-5"></span>**[RS\_SYST\_00022] ECU Communication via LIN** d

*Rationale:* LIN is widely used in the automotive systems.

<span id="page-18-0"></span>**[RS\_SYST\_00023] ECU Communication via MOST** d

automotive industry.

<span id="page-18-4"></span>**[RS\_SYST\_00021] ECU Communication via CAN** d

*Rationale:* CAN is widely used in the automotive systems.

4

*Description:* The System Template has to cover the system communication via FlexRay.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

<span id="page-19-2"></span>**2.2.19 Derivation of COM Stack Configuration Parameters from the System**

<span id="page-19-0"></span>**[RS\_SYST\_00025] Derivation of COM Stack Configuration Parameters from the**

*Rationale:* All ECUs connected in one communication cluster needs to be configured

20 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The System Template shall enable the configuration of the Com Stack of the ECU. It handles those parameters that are necessary to describe the inter-ECU communication. Configuration parameters local to an ECU are not in the scope

*Rationale:* FlexRay is going to become a standard communication protocol in the

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

**System Template** d

*Description:*

*Supporting Material:*

**Template**

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

–

*Dependencies:* None identified.

–

<span id="page-19-1"></span>**2.2.18 ECU Communication via FlexRay**

<span id="page-19-3"></span>**[RS\_SYST\_00024] ECU Communication via FlexRay** d

automotive industry.

of the System Template.

*Use Case:* Generate Base ECU Configuration from ECU Extract

consistently.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00430,](#page-10-8) [RS\\_Main\\_00100\)](#page-10-4)*

Whenever there is a considerable overlap between the System Template and the ASAM FIBEX Standard, the System Template shall adopt the structures of

The ECU Extract is derived from a System Description. The specification for generating the ECU Extract shall be detailed enough to enable semantically

<span id="page-20-3"></span>**2.2.20 ASAM FIBEX compatibility**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-10-11)*

c*[\(RS\\_Main\\_00420\)](#page-10-9)*

<span id="page-20-2"></span>**[RS\_SYST\_00026] Fibex compatibility** d

standard.

ASAM FIBEX

<span id="page-20-0"></span>**[RS\_SYST\_00027] ECU Extract generation rules** d

unambiguous generation of this artifact.

*Use Case:* Generate Base ECU Configuration from ECU Extract

<span id="page-20-5"></span>**2.2.22 IPdu End-to-End Communication Protection support**

*Rationale:* Protect communication between COM modules.

*Rationale:* Tool interoperability requires unambiguous description of the ECU Extract.

<span id="page-20-1"></span>**[RS\_SYST\_00028] IPdu End-to-End Communication Protection support** d

*Description:* The System Template shall enable to select E2E protection settings for IPdus.

*Use Case:* Transmission of safety-related data on a single channel without redundancy.

21 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-20-4"></span>**2.2.21 ECU Extract generation rules**

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00180,](#page-10-10) [RS\\_Main\\_00300\)](#page-10-1)*

*Dependencies:* None identified.

–

*Dependencies:* None identified.

the ASAM FIBEX Standard.

with the FIBEX Standard.

*Rationale:* The System Template will benefit from FIBEX as an established proven

*Use Case:* Facilitate the adoption of the System Template into existing tools which deal

The System Template shall support a definition of dynamic length signals.

A Signal shall have either a static length or its length should vary up to some statically defined maximum. Signals with a maximum length are called dynamic

<span id="page-21-3"></span>**2.2.23 Dynamic length signals**

*Dependencies:* None identified.

<span id="page-21-4"></span>**2.2.24 Dynamic length IPdus**

*Dependencies:* [\[RS\\_SYST\\_00029\]](#page-21-0)

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* None identified.

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

*Use Case:* –

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

<span id="page-21-0"></span>**[RS\_SYST\_00029] Dynamic length signals** d

length signals.

OSEK COM

<span id="page-21-1"></span>**[RS\_SYST\_00030] Dynamic length IPdus** d

length signals.

Interaction Layer.

OSEK COM

*Rationale:* Dynamic length signals can change size during run time.

*Rationale:* Dynamic length IPdus can change size during run time.

<span id="page-21-5"></span>**2.2.25 Distribution of Application and Vehicle Mode Requests**

mode requests to all affected ECUs.

decides upon a resulting mode.

<span id="page-21-2"></span>**[RS\_SYST\_00031] Distribution of Application and Vehicle Mode Requests** d

*Description:* The System Template shall support the distribution of application and vehicle

5

22 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Description:* The System Template shall support a definition of IPdus that contain dynamic

The Network Layer and the Data Link Layer are capable of transmitting and receiving both fixed and dynamic-length I-Pdus as determined by the

A Mode Requester is an entity that requests modes from a Mode Manager by sending some data via a port with a Mode Request interface. The Mode Manager receives the incoming information, arbitrates the requests and

4

*Description:* The System Template shall provide the means to describe topology variants with optional/alternative ECUs and communication clusters.

common core topology with only a few varying topology nodes.

In a product line two different product variants HIGH and LOW use the same common core topology with the difference, that the product variant HIGH

In order to reach different specific characteristics of the overall system for products within a product line a different mapping of software components is

In a product line two different product variants HIGH and LOW use the same common software architecture but define a different mapping to the network

*Rationale:* In a product line approach different product variants can be realized by a

*Description:* The System Template shall provide the means to describe alternative mappings of software components to ECUs.

*Dependencies:* [\[RS\\_SYST\\_00007\]](#page-13-0),[\[RS\\_SYST\\_00008\]](#page-14-2),[\[RS\\_SYST\\_00009\]](#page-14-3),[\[RS\\_SYST\\_00013\]](#page-15-3)

23 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

requires an additional ECU.

<span id="page-22-3"></span>**[RS\_SYST\_00033] Software-to-ECU mapping variants** d

BSW Mode of a communication network.

Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

c*[\(RS\\_Main\\_00060\)](#page-10-12)*

<span id="page-22-0"></span>**2.2.26 Topology variants**

*Dependencies:* None identified.

–

<span id="page-22-1"></span>**2.2.27 Software-to-ECU mapping variants**

used.

topology.

–

–

<span id="page-22-2"></span>**[RS\_SYST\_00032] Topology variants** d

The System Template shall provide the means to describe alternative timing properties (e.g. trigger type, period, priority) and timing constraints (e.g.

LOW with a period of 10ms for the variant HIGH and 20ms for the variant LOW.

*Rationale:* Due to a different software-to-ECU mapping the timing properties and constraints for the transmission of signals can vary.

*Use Case:* A PDU is transmitted cyclically for two different product variants HIGH and

*Description:* The System Template shall provide the means to describe data mapping

*Use Case:* A DataElement exists only in one product variant HIGH.

*Rationale:* Variants in the Software Component Description have an impact on the data mapping which is described in the System Template.

The System Template shall provide the means to describe communication

communication paths, and alternative signal and PDU properties (e.g. data

To optimize the communication matrix for different product variants which use the same network topology the description of communication variants in the

variants, such as alternative signal-to-PDU mappings, alternative

5

24 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

System Template is an essential prerequisite.

<span id="page-23-1"></span>**2.2.28 Timing Variants**

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

<span id="page-23-4"></span>**[RS\_SYST\_00034] Timing Variants** d

*Dependencies:* None identified.

<span id="page-23-2"></span>**2.2.29 Data mapping variants**

*Dependencies:* None identified.

–

<span id="page-23-3"></span>**2.2.30 Communication variants**

<span id="page-23-5"></span>**[RS\_SYST\_00036] Communication variants** d

type, data length).

*Dependencies:* [\[RS\\_SYST\\_00032\]](#page-22-2),[\[RS\\_SYST\\_00035\]](#page-23-0)

<span id="page-23-0"></span>**[RS\_SYST\_00035] Data mapping variants** d

Variants.

–

latency, age).

4

for the variant LOW.

prediction early in the process.

<span id="page-24-3"></span>**2.2.32 Support of SAE J1939 Protocol Features**

<span id="page-24-1"></span>**[RS\_SYST\_00038] Support of SAE J1939 Protocol Features** d

–

<span id="page-24-0"></span>**[RS\_SYST\_00037] Timing properties** d

A signal is transmitted for two different product variants HIGH and LOW with the byte order LittleEndian for the variant HIGH and the byte order BidEndian

The System Template shall provide the means to describe the timing properties

of a system's dynamics, which are determined by the consumption of

The description of timing properties in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

impacts, support for hardware dimensioning, system configuration optimization

computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

*Description:* The System Template has to cover the system communication via SAE J1939. *Rationale:* SAE J1939 protocol is an industry standard that is used in automotive systems.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

25 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

c*[\(RS\\_Main\\_00340\)](#page-10-14)*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

<span id="page-24-2"></span>**2.2.31 Timing properties**

*Dependencies:* None identified.

*Dependencies:* None identified.

–

–

<span id="page-25-3"></span>**2.2.33 ECU Communication via Ethernet**

*Dependencies:* None identified.

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_Main\\_00430\)](#page-10-8)*

<span id="page-25-1"></span>**[RS\_SYST\_00039] ECU Communication via Ethernet** d

automotive industry.

<span id="page-25-0"></span>**[RS\_SYST\_00052] Ethernet Switch Configuration** d

the system description.

switches and their behavior.

prediction early in the process.

described.

–

c*[\(RS\\_Main\\_00430,](#page-10-8) [RS\\_Main\\_00230\)](#page-10-7)*

<span id="page-25-2"></span>**[RS\_SYST\_00040] Timing constraints** d

<span id="page-25-4"></span>**2.2.34 Timing constraints**

*Dependencies:* None identified.

*Description:* The System Template has to cover the system communication via Ethernet.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

Ethernet Switch Configuration shall provide standardized artifacts to describe the structure of egress ports, port scheduling mechanisms as well as the forwarding process within the switch. Common parameters which can be written to a switch, e.g. during the initialization phase, need to be integrated in

The timing behavior of messages within the switch depends on the configuration of switches. Therefore, the switch behavior needs to be

The System Template shall provide the means to describe the timing

of computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

5

26 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

constraints of a system's dynamics, which are determined by the consumption

impacts, support for hardware dimensioning, system configuration optimization

The description of timing constraints in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

*Use Case:* Provide the description of an Ethernet topology including the model for

*Rationale:* Ethernet is going to become a standard communication protocol in the

4

*Description:* The ECU Extract shall support variability of elements taken over or derived during the transformation from the System Description.

*Use Case:* Pdu Layout is postbuild configurable during the ECU Configuration, variability

Data mapping and communication variants (see [\[RS\\_SYST\\_00035\]](#page-23-0),

[\[RS\\_SYST\\_00036\]](#page-23-5)) may have to be preserved in artifacts, which are generated out of a System Description (e.g. ECU-Extract), if the binding time is at a later

System Template shall support the definition of partial network clusters, the mapping of virtual function clusters to partial network clusters and the wakeup

The System Template shall define constraints regarding the design of Partial Network topologies. Supported and unsupported Partial Network topologies

Describe the size and location of the system wide partial network cluster vector.

Model the existence of multiple top-level PNC coordinators. Model the

shall be clearly defined to ensure a proper PNC handling. *Rationale:* System Template shall contain all system relevant parameters required for the

27 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00460\)](#page-10-15)*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

c*[\(RS\\_Main\\_00340\)](#page-10-14)*

–

<span id="page-26-2"></span>**2.2.35 Variants in ECU Extract**

*Dependencies:* None identified.

–

<span id="page-26-3"></span>**2.2.36 Support for Partial Networking**

*Dependencies:* None identified.

–

<span id="page-26-1"></span>**[RS\_SYST\_00041] Variants in ECU Extract** d

point in the process.

<span id="page-26-0"></span>**[RS\_SYST\_00042] Support for Partial Networking** d

information of individual ECUs.

configuration of a partial network.

coordination of PNCs on selected channels.

needs to be visible at build time.

<span id="page-27-3"></span>**2.2.37 Communication via Complex Drivers**

over the network.

<span id="page-27-4"></span>**2.2.38 Description of custom bus systems**

topology level.

a System Description.

<span id="page-27-1"></span>**[RS\_SYST\_00044] Description of custom bus systems** d

integrated as Complex Drivers

<span id="page-27-5"></span>**2.2.39 Co-existing System artifacts in the same model**

other in the same model.

<span id="page-27-2"></span>**[RS\_SYST\_00045] Co-existing System artifacts in the same model** d

The System Template shall provide means to describe different System Extracts, which can co exist with the complete system description and each

5

28 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Drivers.

*Dependencies:* None identified.

*Dependencies:* None identified.

–

–

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* None identified.

c*[\(RS\\_Main\\_00230\)](#page-10-7)*

c*[\(RS\\_Main\\_00400\)](#page-10-16)*

<span id="page-27-0"></span>**[RS\_SYST\_00043] Communication via Complex Drivers** d

*Description:* System Template shall support the Pdu-based communication via Complex

*Rationale:* It shall be possible to describe the Complex Driver Pdus that are transmitted

*Description:* System Template shall support the integration of custom bus systems on the

*Rationale:* It shall be possible to describe the complete network topology of a vehicle with

*Use Case:* Alternative communication technologies (e.g. I2C, USB, serial line) are

*Use Case:* A new BSW module is used above the PduR, e.g a Diagnostic Service.

4

update of the OEM.

[RS\_METH\_00077]

<span id="page-28-2"></span>**2.2.40 Different views on the system's SWC-structure**

<span id="page-28-0"></span>**[RS\_SYST\_00046] Different views on the system's SWC-structure** d

of ECUs) and ECU-topological view

<span id="page-28-3"></span>**2.2.41 Network and physical representation on signal level**

<span id="page-28-1"></span>**[RS\_SYST\_00047] Network and physical representation on signal level** d

representation and the network representation of signals.

29 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Description:* The System Template shall provide means to describe the physical

[RS\_METH\_00078], [RS\_METH\_00079]

*Description:* The System Template shall provide means to describe the different views on the SWC-structure and the mapping between their elements.

*Use Case:* Different views on the SWC-structure at an OEM: Functional view (independent

The OEM hands a system extract over to the supplier, as a formal

"requirement" specification. The supplier extends and refactors this system extract. In the next development cycle the OEM hands over an updated system extract to the supplier. The supplier updates his system extract according to the

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00320\)](#page-10-6)*

*Rationale:* –

*Rationale:* –

*Use Case:* –

c*[\(RS\\_Main\\_00320\)](#page-10-6)*

*Supporting Material:*

*Dependencies:* None identified.

–

*Supporting Material:*

c*()*

*Dependencies:* None identified.

<span id="page-29-3"></span>**2.2.42 CAN with Flexible Data-Rate**

*Dependencies:* None identified.

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_Main\\_00026\)](#page-10-17)*

c*[\(RS\\_Main\\_00026\)](#page-10-17)*

<span id="page-29-2"></span>**[RS\_SYST\_00048] CAN with Flexible Data-Rate** d

than 8 byte.

*Description:* The System Template shall support the CAN FD protocol.

<span id="page-29-4"></span>**2.2.43 Support of Efficient COM for large data configuration**

Efficient COM for large data.

<span id="page-29-5"></span>**2.2.44 Data transformation of inter-ECU communication**

for inter-ECU communication.

the data transformation.

<span id="page-29-1"></span>**[RS\_SYST\_00050] Data transformation of inter-ECU communication** d

*Description:* The System Template shall provide the means to describe data transformation

5

30 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

If data of an inter-ECU communication shall be transformed, this has to be configured within the System to enable sending and receiving ECUs to execute

prerequisites.

–

*Dependencies:* None identified.

<span id="page-29-0"></span>**[RS\_SYST\_00049] Support of Efficient COM for large data configuration** d

*Description:* The System Template shall support the configuration of communication over

*Use Case:* IPdus which only contain one signal and have no special transmission mode defined can be processed by Efficient COM for large data.

Efficient COM for large data provides a lean mechanism how the interaction of RTE with the Communication Stack is handled. There are however some prerequisites which need to be fulfilled if this interaction shall be done via Efficient COM for large data. The System Template shall define these

*Rationale:* CAN FD increases the bandwidth of a CAN network and allows payload larger

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture

4

avoid the mapping of each atomic element of the composite data.

The System Template shall provide the means to define the usage of the uint8-array API to pass the serialized representation of a composite data to

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

Usage of transformer with COM based serialization and Com Interaction to enable the communication with ECUs running AUTOSAR R4.1 versions and

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on a Classic

therefore a translation of these two approaches has to be performed.

<span id="page-30-2"></span>**2.2.46 Translation between signal-based and service-oriented communication**

<span id="page-30-3"></span>**[RS\_SYST\_00059] The System Template shall support the translation between**

*Description:* The System Template shall support the translation between signal-based and

*Dependencies:* As an alternative the translation may be implemented on the Adaptive platform.

31 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Use Case:* Large composite data shall be mapped in one go to bus communication to

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_01003\)](#page-11-0)*

c*[\(RS\\_Main\\_00026\)](#page-10-17)*

–

<span id="page-30-1"></span>**2.2.45 Support of COM Based Data Transformation**

COM module.

earlier.

–

one entity to COM.

**signal-based and service-oriented communication.** d

platform gateway Ecu.

–

c*[\(RS\\_Main\\_01002,](#page-11-1) [RS\\_Main\\_01003\)](#page-11-0)*

service-oriented communication.

<span id="page-30-0"></span>**[RS\_SYST\_00051] Support of COM Based Data Transformation** d

<span id="page-31-0"></span>**[RS\_SYST\_00053] The System Template shall provide the ability to define nam-**

Allow automatic processing of specification elements

Please note that the System Template does not define specific naming conventions.

*Description:* The System Template shall support the definition of Secured Pdus.

*Rationale:* It shall be possible to define a Pdu that is supplemented with additional

*Use Case:* Protection of Pdus against unauthorized manipulation and replay attacks.

*Description:* The System Template shall support the definition of Container Pdus.

(e.g. CAN onto CanFD or Ethernet).

*Rationale:* It shall be possible to define that one Container Pdu shall transport several

*Use Case:* Routing of Pdus from a network onto a network with higher payload possibility

5

32 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The System Template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations,

meta data and configuration symbols used in the document of a release

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

<span id="page-31-3"></span>**2.2.47 Naming conventions**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00500\)](#page-11-2)*

*Dependencies:* –

c*[\(RS\\_Main\\_00510\)](#page-11-3)*

*Dependencies:* –

*Supporting Material:*

**ing conventions for public symbols** d

–

<span id="page-31-4"></span>**2.2.48 Support of Secured Pdus**

–

<span id="page-31-5"></span>**2.2.49 Support of Container Pdus**

<span id="page-31-2"></span>**[RS\_SYST\_00055] Support of Container Pdus** d

contained Pdus.

<span id="page-31-1"></span>**[RS\_SYST\_00054] Support of Secured Pdus** d

Authentication Information.

4

*Description:* The System Template has to cover the protection of communication via E2E. *Rationale:* Enables safety-related communication over non-safety-related communication

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

<span id="page-32-2"></span>**2.2.51 Assigning communication graphs to particular RTE Implementation**

<span id="page-32-3"></span>**[RS\_SYST\_00057] Assigning communication graphs to particular RTE Imple-**

33 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

software components to particular RTE Implementation Plug-Ins.

The RTE of an ECU is build modularized with RTE Implementation Plug-Ins. Each communication graph is handled by a specific RTE Implementation

*Description:* The System Template shall support to assign communication graphs of

*Supporting Material:*

c*[\(RS\\_Main\\_00026\)](#page-10-17)*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-11)*

**Plug-Ins**

**mentation Plug-Ins** d

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-10-12)*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

–

<span id="page-32-1"></span>**2.2.50 E2E-protected communication**

buses.

Plug-In.

–

–

<span id="page-32-0"></span>**[RS\_SYST\_00056] E2E-protected communication** d

<span id="page-33-2"></span>**[RS\_SYST\_00058] The System Template shall support the usage of the TLV en-**

*Description:* The System Template shall provide means to configure a SOME/IP transformer to consider TLV encoding according to the system model

<span id="page-33-3"></span>**[RS\_SYST\_00060] The System Template shall support the modeling of Software**

34 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

composing of AUTOSAR software components and Basic Software Modules

Complex ECUs can be structurally decomposed into Software Clusters. Each Software Cluster is developed, integrated and build independent of the

Different development partners are responsible for specific software clusters. Each development partner is able to deploy its Software Cluster onto the ECU independently and to keep the rest of the software on the respective ECU

*Description:* The System Template shall provide means to define software clusters

surrounding host system of the enclosing ECU.

The existence of optional elements in composite data structures is semantically

A composite data structure that qualifies for TLV encoding is defined and used for communication on the VFB. The SOME/IP transformer configured for this composite data structure needs to take the specification of the tLV encoding

different from the receiver simply taking an initial value if the received information does not contain a respective sub-element of a composite data structure. The receiver is supposed to actively acknowledge the fact that certain information is missing and still be able to deal with this fact in a meaningful way.

<span id="page-33-0"></span>**2.2.52 Optional Elements**

*Rationale:*

*Use Case:*

*Supporting Material:*

**Clusters** d

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-10-18)*

<span id="page-33-1"></span>**2.2.53 Software Cluster**

**coding in SOME/IP messages** d

into account

unchanged.

–

–

<span id="page-34-0"></span>**2.2.54 Interaction of a Software Cluster with the environment**

Software Clusters binary object

*Use Case:* Establishment of connections between Software Clusters

**interface of the Software Clusters binary object** d

*Dependencies:* –

**Cluster Resources** d

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Use Case:*

c*()*

–

<span id="page-34-1"></span>**2.2.55 Software Cluster Resource**

–

Resources

<span id="page-34-2"></span>**2.2.56 Ethernet IEEE1722Tp Stream support**

Std 1722-2016 [\[4\]](#page-7-3)

are supported.

consuming the streams.

<span id="page-34-5"></span>**[RS\_SYST\_00063] Ethernet IEEE1722Tp Stream support** d

*Supporting Material:*

c*()*

<span id="page-34-3"></span>**[RS\_SYST\_00061] The System Template shall provide means to describe the**

*Description:* The System Template shall provide means to describe the interface of the

*Rationale:* The necessary information to access a resource defined inside of a Software Cluster shall be defined in the interface description

<span id="page-34-4"></span>**[RS\_SYST\_00062] The System Template shall support the modeling of Software**

*Rationale:* A Software Cluster is able to provide resources that can be accessed by other software clusters and to use resources of other Software Clusters

*Description:* The System Template shall support the modeling of streams according to IEEE

5

35 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Define the existence of IEEE1722Tp streams and who is producing and

Provide information about each stream content such that bandwith calculations

*Rationale:* Configuration of streams, the stream providers, and stream consumers.

*Description:* The System Template shall support the modeling of Software Cluster

4

*Description:* The System Template shall support Ethernet Switch Filtering and Policing.

*Rationale:* These mechanisms can be used to avoid bursts, restrict babbling idiots and to

36 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

–

<span id="page-35-0"></span>**2.2.57 Ethernet Switch Filtering and Policing**

*Use Case:* Ensure bandwith for critical applications.

<span id="page-35-1"></span>**[RS\_SYST\_00064] Ethernet Switch Filtering and Policing** d

prevent denial of service attacks.

IEEE Std 802.1Q-2018, section Qci 8.6

*Supporting Material:*

c*()*

<span id="page-36-0"></span>**3 Change History**

<span id="page-36-2"></span>**3.1.1 Removed SRS Items**

**Number Heading**

<span id="page-36-3"></span>**3.1.2 Changed SRS Items**

**Number Heading**

<span id="page-36-4"></span>**3.1.3 Added SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00027\]](#page-20-0) ECU Extract generation rules

[\[RS\\_SYST\\_00033\]](#page-22-3) Software-to-ECU mapping variants

[\[RS\\_SYST\\_00038\]](#page-24-1) Support of SAE J1939 Protocol Features [\[RS\\_SYST\\_00039\]](#page-25-1) ECU Communication via Ethernet

[\[RS\\_SYST\\_00029\]](#page-21-0) Dynamic length signals [\[RS\\_SYST\\_00030\]](#page-21-1) Dynamic length IPdus

[\[RS\\_SYST\\_00035\]](#page-23-0) Data mapping variants [\[RS\\_SYST\\_00036\]](#page-23-5) Communication variants [\[RS\\_SYST\\_00037\]](#page-24-0) Timing properties

[\[RS\\_SYST\\_00032\]](#page-22-2) Topology variants

[\[RS\\_SYST\\_00040\]](#page-25-2) Timing constraints [\[RS\\_SYST\\_00041\]](#page-26-1) Variants in ECU Extract

[\[RS\\_SYST\\_00034\]](#page-23-4) Timing variants

[RS\_SYST\_00004] Variant Handling [RS\_SYST\_00005] Timing Requirements

<span id="page-36-1"></span>**3.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

[\[RS\\_SYST\\_00001\]](#page-12-0) Mixed Systems (AUTOSAR/NON-AUTOSAR) [\[RS\\_SYST\\_00007\]](#page-13-0) Mapping of Software Components to ECUs

[\[RS\\_SYST\\_00028\]](#page-20-1) IPdu End-to-End Communication Protection support

[\[RS\\_SYST\\_00031\]](#page-21-2) Distribution of Application and Vehicle Mode Requests

**Table 3.1: Removed Specification Items in 4.0.1**

**Table 3.2: Changed Specification Items in 4.0.1**

**Table 3.3: Added Specification Items in 4.0.1**

37 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-37-0"></span>**3.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-37-4"></span>**3.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

**Table 3.4: Added Specification Items in 4.0.3**

38 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-37-8"></span>**3.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-37-1"></span>**3.2.1 Removed SRS Items**

<span id="page-37-2"></span>**3.2.2 Changed SRS Items**

<span id="page-37-3"></span>**3.2.3 Added SRS Items**

<span id="page-37-5"></span>**3.3.1 Removed SRS Items**

<span id="page-37-6"></span>**3.3.2 Changed SRS Items**

<span id="page-37-7"></span>**3.3.3 Added SRS Items**

**Number Heading**

<span id="page-37-9"></span>**3.4.1 Removed SRS Items**

[\[RS\\_SYST\\_00042\]](#page-26-0) Support for Partial Networking

N/A

N/A

N/A

N/A

N/A

N/A

<span id="page-38-0"></span>**3.4.2 Changed SRS Items**

<span id="page-38-1"></span>**3.4.3 Added SRS Items**

**Number Heading**

<span id="page-38-3"></span>**3.5.1 Removed SRS Items**

<span id="page-38-4"></span>**3.5.2 Changed SRS Items**

<span id="page-38-5"></span>**3.5.3 Added SRS Items**

<span id="page-38-7"></span>**3.6.1 Removed SRS Items**

<span id="page-38-8"></span>**3.6.2 Changed SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00014\]](#page-15-4) Data Segmentation

[\[RS\\_SYST\\_00043\]](#page-27-0) Communication via Complex Device Drivers

[\[RS\\_SYST\\_00045\]](#page-27-2) Co-existing System artifacts in the same model [\[RS\\_SYST\\_00046\]](#page-28-0) Different views on the system's SWC-structure [\[RS\\_SYST\\_00047\]](#page-28-1) Network and physical representation on signal level

<span id="page-38-2"></span>**3.5 Change History for AUTOSAR 4.1.1 against 4.1.2**

<span id="page-38-6"></span>**3.6 Change History for AUTOSAR 4.1.2 against 4.2.1**

39 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

**Table 3.5: Added Specification Items in 4.1.1**

[\[RS\\_SYST\\_00044\]](#page-27-1) Description of custom bus systems

[\[RS\\_SYST\\_00048\]](#page-29-2) CAN with Flexible Data-Rate

N/A

N/A

N/A

N/A

N/A

**Table 3.6: Changed Specification Items in 4.2.1**

**Table 3.7: Added Specification Items in 4.2.1**

[\[RS\\_SYST\\_00049\]](#page-29-0) Support of Efficient COM for large data configuration [\[RS\\_SYST\\_00050\]](#page-29-1) Data transformation of inter-ECU communication [\[RS\\_SYST\\_00051\]](#page-30-0) Support of COM Based Data Transformation

<span id="page-39-1"></span>**3.7 Change History for AUTOSAR 4.2.1 against 4.2.2**

<span id="page-39-5"></span>**3.8 Change History for AUTOSAR 4.2.2 against 4.3.0**

40 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-39-0"></span>**3.6.3 Added SRS Items**

**Number Heading**

<span id="page-39-2"></span>**3.7.1 Removed SRS Items**

<span id="page-39-3"></span>**3.7.2 Changed SRS Items**

<span id="page-39-4"></span>**3.7.3 Added SRS Items**

<span id="page-39-6"></span>**3.8.1 Added Requirements in 4.3.0**

<span id="page-39-7"></span>**3.8.2 Changed Requirements in 4.3.0**

N/A

N/A

N/A

none

none

[\[RS\\_SYST\\_00052\]](#page-25-0) Ethernet Switch Configuration

[\[RS\\_SYST\\_00053\]](#page-31-0) Naming conventions [\[RS\\_SYST\\_00054\]](#page-31-1) Support of Secured Pdus [\[RS\\_SYST\\_00055\]](#page-31-2) Support of Container Pdus [\[RS\\_SYST\\_00056\]](#page-32-0) E2E-protected communication

<span id="page-40-0"></span>**3.8.3 Deleted Requirements in 4.3.0**

<span id="page-40-2"></span>**3.9.1 Added Requirements in 4.3.1**

<span id="page-40-3"></span>**3.9.2 Changed Requirements in 4.3.1**

<span id="page-40-4"></span>**3.9.3 Deleted Requirements in 4.3.1**

<span id="page-40-6"></span>**3.10.1 Added Requirements in 4.4.0**

<span id="page-40-7"></span>**3.10.2 Changed Requirements in 4.4.0**

**Number Heading**

[\[RS\\_SYST\\_00058\]](#page-33-2)

none

none

none

none

[RS\_SYST\_00010] Exclusive Mapping of SWCs [RS\_SYST\_00011] Dedicated Mapping of SWCs

**Table 3.8: Deleted Traceables in 4.3.0**

<span id="page-40-1"></span>**3.9 Change History for AUTOSAR 4.3.0 against 4.3.1**

<span id="page-40-5"></span>**3.10 Change History for AUTOSAR 4.3.1 against 4.4.0**

SOME/IP messages

[\[RS\\_SYST\\_00057\]](#page-32-3) Assigning communication graphs to particular RTE Implementation Plug-Ins

**Table 3.9: Added Requirements in 4.4.0**

41 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

The System Template shall support the usage of the TLV encoding in

**Id Heading**

<span id="page-41-0"></span>**3.10.3 Deleted Requirements in 4.4.0**

<span id="page-41-2"></span>**3.11.1 Added Requirements in 19-11**

<span id="page-41-3"></span>**3.11.2 Changed Requirements in 19-11**

<span id="page-41-4"></span>**3.11.3 Deleted Requirements in 19-11**

<span id="page-41-6"></span>**3.12.1 Added Requirements in R20-11**

sources

<span id="page-41-7"></span>**3.12.2 Changed Requirements in R20-11**

**Number Heading**

[\[RS\\_SYST\\_00061\]](#page-34-3)

[\[RS\\_SYST\\_00062\]](#page-34-4)

none

**Number Heading**

[\[RS\\_SYST\\_00059\]](#page-30-3)

<span id="page-41-1"></span>**3.11 Change History for AUTOSAR 4.4.0 against 19-11**

service-oriented communication.

<span id="page-41-5"></span>**3.12 Change History for AUTOSAR R19-11 against R20-11**

[\[RS\\_SYST\\_00060\]](#page-33-3) The System Template shall support the modeling of Software Clusters

**Table 3.11: Added Requirements in R20-11**

42 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

Software Clusters binary object

**Table 3.10: Added Requirements in 19-11**

The System Template shall support the translation between signal-based and

The System Template shall provide means to describe the interface of the

The System Template shall support the modeling of Software Cluster Re-

none

none

none

<span id="page-42-0"></span>**3.12.3 Deleted Requirements in R20-11**

<span id="page-42-2"></span>**3.13.1 Added Requirements in R21-11**

<span id="page-42-3"></span>**3.13.2 Changed Requirements in R21-11**

<span id="page-42-4"></span>**3.13.3 Deleted Requirements in R21-11**

<span id="page-42-6"></span>**3.14.1 Added Requirements in R22-11**

<span id="page-42-7"></span>**3.14.2 Changed Requirements in R22-11**

<span id="page-42-8"></span>**3.14.3 Deleted Requirements in R22-11**

[\[RS\\_SYST\\_00042\]](#page-26-0) Support for Partial Networking

**Number Heading**

<span id="page-42-1"></span>**3.13 Change History for AUTOSAR R20-11 against R21-11**

<span id="page-42-5"></span>**3.14 Change History for AUTOSAR R21-11 against R22-11**

**Table 3.12: Changed Requirements in R22-11**

43 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

none

none

none

none

none

none

<span id="page-43-0"></span>**3.15 Change History for AUTOSAR R22-11 against R23-11**

**Table 3.13: Added Requirements in R23-11**

44 of 44 Document ID 213: AUTOSAR\_CP\_RS\_SystemTemplate

<span id="page-43-1"></span>**3.15.1 Added Requirements in R23-11**

<span id="page-43-2"></span>**3.15.2 Changed Requirements in R23-11**

<span id="page-43-3"></span>**3.15.3 Deleted Requirements in R23-11**

[\[RS\\_SYST\\_00063\]](#page-34-5) Ethernet IEEE1722Tp Stream support [\[RS\\_SYST\\_00064\]](#page-35-1) Ethernet Switch Filtering and Policing

**Number Heading**

none

none