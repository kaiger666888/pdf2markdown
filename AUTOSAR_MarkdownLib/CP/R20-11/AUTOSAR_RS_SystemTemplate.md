Added Software Cluster requirements;

For details please refer to the

Signal-To-Service Translation • Changed Document Status from

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

ChangeDocumentation

• Added requirement for

Final to published

editorial changes;

**Document Title** Requirements on System

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

**Document Identification No** 213

Template

**Document Change History**

• Added requirements [\[RS\\_SYST\\_00049\]](#page-30-0), [\[RS\\_SYST\\_00050\]](#page-31-0), [\[RS\\_SYST\\_00051\]](#page-31-1), [\[RS\\_SYST\\_00052\]](#page-26-0), [\[RS\\_SYST\\_00053\]](#page-32-0), [\[RS\\_SYST\\_00054\]](#page-33-0), [\[RS\\_SYST\\_00055\]](#page-33-1), [\[RS\\_SYST\\_00056\]](#page-34-0)

Layout update.

• Added requirements [\[RS\\_SYST\\_00043\]](#page-28-0), [\[RS\\_SYST\\_00044\]](#page-28-1), [\[RS\\_SYST\\_00045\]](#page-29-0), [\[RS\\_SYST\\_00046\]](#page-29-1), [\[RS\\_SYST\\_00047\]](#page-30-1), [\[RS\\_SYST\\_00048\]](#page-30-2)

• Added requirement [\[RS\\_SYST\\_00042\]](#page-27-0)

• Added requirements [\[RS\\_SYST\\_00027\]](#page-21-0), [\[RS\\_SYST\\_00028\]](#page-21-1), [\[RS\\_SYST\\_00029\]](#page-21-2), [\[RS\\_SYST\\_00030\]](#page-22-0), [\[RS\\_SYST\\_00031\]](#page-22-1), [\[RS\\_SYST\\_00037\]](#page-25-0), [\[RS\\_SYST\\_00038\]](#page-25-1), [\[RS\\_SYST\\_00039\]](#page-26-1), [\[RS\\_SYST\\_00041\]](#page-27-1)

• Refined requirement SYSCT0004 with SYSCT32, SYSCT33,

SYSCT34, SYSCT35, SYSCT36 • Refined requirement SYSCT0005 with [\[RS\\_SYST\\_00037\]](#page-25-0) and

[\[RS\\_SYST\\_00040\]](#page-27-2) • Refined requirement [\[RS\\_SYST\\_00007\]](#page-13-0), [\[RS\\_SYST\\_00001\]](#page-12-0), [\[RS\\_SYST\\_00035\]](#page-24-0) • Legal disclaimer revised

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

2 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

Administration Legal disclaimer revised

• Added requirements

to "postponed"

extended

V1.0.0

3 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

[\[RS\\_SYST\\_00025\]](#page-20-0) and [\[RS\\_SYST\\_00026\]](#page-20-1)

• Document meta information

• Small layout adaptations made

Specification of System Template V1.0.0 has been split into independent

documents for Release 2.1 • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

Initial release as part of the

Specification of System Template

• Set requirement [\[RS\\_SYST\\_00023\]](#page-19-0)

Release as a separate Document. The

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-8-0) 9

[2 Requirements](#page-12-1) 13

[1.1 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Requirements Tracing](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Category: Main Requirements](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Compatibility between the AUTOSAR Templates](#page-12-3) . . . . . . . 13 [2.2 Category: System Template Requirements](#page-12-4) . . . . . . . . . . . . . . . . 13 [2.2.1 Legacy systems](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.2 Basic Software and RTE Resources](#page-13-1) . . . . . . . . . . . . . . 14 [2.2.3 Iterative Development](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.4 Mapping of Software Components to ECUs](#page-13-3) . . . . . . . . . . 14 [2.2.5 Mapping of Software Components to ECUs: Clustering](#page-14-0) . . . 15 [2.2.6 Mapping of Software Components to ECUs: Separation](#page-14-1) . . . 15 [2.2.7 Topology Description](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.8 Data Segmentation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.9 Bus bandwidth](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.10 Dedicated physical connections](#page-16-1) . . . . . . . . . . . . . . . . 17 [2.2.11 Mapping of signals to the same physical line](#page-17-0) . . . . . . . . . 18 [2.2.12 Mapping of signals to different physical lines](#page-17-1) . . . . . . . . . 18 [2.2.13 Mapping of signals to a specific physical line](#page-17-2) . . . . . . . . . 18 [2.2.14 Exclusion of signals from a specific physical line](#page-18-0) . . . . . . . 19 [2.2.15 ECU Communication via CAN](#page-18-1) . . . . . . . . . . . . . . . . . 19 [2.2.16 ECU Communication via LIN](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [2.2.17 ECU Communication via MOST](#page-19-2) . . . . . . . . . . . . . . . . 20 [2.2.18 ECU Communication via FlexRay](#page-19-3) . . . . . . . . . . . . . . . 20

[2.2.19 Derivation of COM Stack Configuration Parameters from the](#page-20-2)

5 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

[2.2.20 ASAM FIBEX compatibility](#page-20-3) . . . . . . . . . . . . . . . . . . . 21 [2.2.21 ECU Extract generation rules](#page-21-3) . . . . . . . . . . . . . . . . . . 22 [2.2.22 IPdu End-to-End Communication Protection support](#page-21-4) . . . . . 22 [2.2.23 Dynamic length signals](#page-21-5) . . . . . . . . . . . . . . . . . . . . . 22 [2.2.24 Dynamic length IPdus](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.25 Distribution of Application and Vehicle Mode Requests](#page-22-3) . . . 23 [2.2.26 Topology variants](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.27 Software-to-ECU mapping variants](#page-23-1) . . . . . . . . . . . . . . 24 [2.2.28 Timing Variants](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2.29 Data mapping variants](#page-24-2) . . . . . . . . . . . . . . . . . . . . . 25 [2.2.30 Communication variants](#page-24-3) . . . . . . . . . . . . . . . . . . . . . 25 [2.2.31 Timing properties](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [2.2.32 Support of SAE J1939 Protocol Features](#page-25-3) . . . . . . . . . . . 26 [2.2.33 ECU Communication via Ethernet](#page-26-2) . . . . . . . . . . . . . . . 27 [2.2.34 Timing constraints](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.2.35 Variants in ECU Extract](#page-27-4) . . . . . . . . . . . . . . . . . . . . . 28

[System Template](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21

**Table of Contents**

[2.2.36 Support for Partial Networking](#page-27-5) . . . . . . . . . . . . . . . . . 28 [2.2.37 Communication via Complex Drivers](#page-28-2) . . . . . . . . . . . . . . 29 [2.2.38 Description of custom bus systems](#page-28-3) . . . . . . . . . . . . . . 29 [2.2.39 Co-existing System artifacts in the same model](#page-29-2) . . . . . . . . 30 [2.2.40 Different views on the system's SWC-structure](#page-29-3) . . . . . . . . 30 [2.2.41 Network and physical representation on signal level](#page-30-3) . . . . . 31 [2.2.42 CAN with Flexible Data-Rate](#page-30-4) . . . . . . . . . . . . . . . . . . 31 [2.2.43 Support of Efficient COM for large data configuration](#page-30-5) . . . . 31 [2.2.44 Data transformation of inter-ECU communication](#page-31-2) . . . . . . . 32 [2.2.45 Support of COM Based Data Transformation](#page-31-3) . . . . . . . . . 32

[2.2.46 Translation between signal-based and service-oriented com-](#page-32-1)

[2.2.51 Assigning communication graphs to particular RTE Imple-](#page-34-2)

[3 Change History](#page-37-0) 38

6 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

[3.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-37-1) . . . . . . . . . . . . 38 [3.1.1 Removed SRS Items](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38 [3.1.2 Changed SRS Items](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . 38 [3.1.3 Added SRS Items](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-38-0) . . . . . . . . . . . . 39 [3.2.1 Removed SRS Items](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [3.2.2 Changed SRS Items](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.2.3 Added SRS Items](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-38-4) . . . . . . . . . . . . 39 [3.3.1 Removed SRS Items](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.2 Changed SRS Items](#page-38-6) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.3 Added SRS Items](#page-38-7) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-38-8) . . . . . . . . . . . . 39 [3.4.1 Removed SRS Items](#page-38-9) . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.2 Changed SRS Items](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.3 Added SRS Items](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.4 Added SRS Items](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5 Change History for AUTOSAR 4.1.1 against 4.1.2](#page-39-3) . . . . . . . . . . . . 40 [3.5.1 Removed SRS Items](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . 40 [3.5.2 Changed SRS Items](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5.3 Added SRS Items](#page-39-6) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.6 Change History for AUTOSAR 4.1.2 against 4.2.1](#page-39-7) . . . . . . . . . . . . 40

[2.2.47 Naming conventions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [2.2.48 Support of Secured Pdus](#page-33-2) . . . . . . . . . . . . . . . . . . . . 34 [2.2.49 Support of Container Pdus](#page-33-3) . . . . . . . . . . . . . . . . . . . 34 [2.2.50 E2E-protected communication](#page-34-1) . . . . . . . . . . . . . . . . . 35

[2.2.52 Optional Elements](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [2.2.53 Software Cluster](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [2.2.54 Interaction of a Software Cluster with the environment](#page-36-0) . . . . 37 [2.2.55 Software Cluster Resource](#page-36-1) . . . . . . . . . . . . . . . . . . . 37

[munication](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[mentation Plug-Ins](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . 35

[3.6.1 Removed SRS Items](#page-39-8) . . . . . . . . . . . . . . . . . . . . . . 40 [3.6.2 Changed SRS Items](#page-39-9) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.6.3 Added SRS Items](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.7 Change History for AUTOSAR 4.2.1 against 4.2.2](#page-40-1) . . . . . . . . . . . . 41 [3.7.1 Removed SRS Items](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . 41 [3.7.2 Changed SRS Items](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . 41 [3.7.3 Added SRS Items](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.8 Change History for AUTOSAR 4.2.2 against 4.3.0](#page-40-5) . . . . . . . . . . . . 41 [3.8.1 Added Traceables in 4.3.0](#page-40-6) . . . . . . . . . . . . . . . . . . . . 41 [3.8.2 Changed Traceables in 4.3.0](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.8.3 Deleted Traceables in 4.3.0](#page-41-1) . . . . . . . . . . . . . . . . . . . 42 [3.9 Change History for AUTOSAR 4.3.0 against 4.3.1](#page-41-2) . . . . . . . . . . . . 42 [3.9.1 Added Traceables in 4.3.1](#page-41-3) . . . . . . . . . . . . . . . . . . . . 42 [3.9.2 Changed Traceables in 4.3.1](#page-41-4) . . . . . . . . . . . . . . . . . . 42 [3.9.3 Deleted Traceables in 4.3.1](#page-41-5) . . . . . . . . . . . . . . . . . . . 42 [3.10 Change History for AUTOSAR 4.3.1 against 4.4.0](#page-41-6) . . . . . . . . . . . . 42 [3.10.1 Added Traceables in 4.4.0](#page-41-7) . . . . . . . . . . . . . . . . . . . . 42 [3.10.2 Changed Traceables in 4.4.0](#page-41-8) . . . . . . . . . . . . . . . . . . 42 [3.10.3 Deleted Traceables in 4.4.0](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [3.11 Change History for AUTOSAR 4.4.0 against 19-11](#page-42-1) . . . . . . . . . . . 43 [3.11.1 Added Traceables in 19-11](#page-42-2) . . . . . . . . . . . . . . . . . . . 43 [3.11.2 Changed Traceables in 19-11](#page-42-3) . . . . . . . . . . . . . . . . . . 43 [3.11.3 Deleted Traceables in 19-11](#page-42-4) . . . . . . . . . . . . . . . . . . 43 [3.12 Change History for AUTOSAR R19-11 against R20-11](#page-42-5) . . . . . . . . . 43 [3.12.1 Added Traceables in R20-11](#page-42-6) . . . . . . . . . . . . . . . . . . 43 [3.12.2 Changed Traceables in R20-11](#page-42-7) . . . . . . . . . . . . . . . . . 43 [3.12.3 Deleted Traceables in R20-11](#page-42-8) . . . . . . . . . . . . . . . . . 43

7 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

**References**

<span id="page-7-0"></span>[1] System Template

<span id="page-7-2"></span>[3] Main Requirements

<span id="page-7-1"></span>[2] Standardization Template

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_StandardizationTemplate

8 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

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

9 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-9-0"></span>**1.1 Document Conventions**

([\[2\]](#page-7-1)).

Traceability ([\[2\]](#page-7-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

10 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-10-0"></span>**1.2 Requirements Tracing**

<span id="page-10-11"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-10-12"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

systems

<span id="page-10-16"></span>**[RS\_Main\_00026]** AUTOSAR shall support high speed

<span id="page-10-6"></span>**[RS\_Main\_00030]** AUTOSAR shall support development

<span id="page-10-5"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

<span id="page-10-15"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way

<span id="page-10-10"></span>**[RS\_Main\_00180]** AUTOSAR shall provide mechanisms

<span id="page-10-2"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

platforms

software

<span id="page-10-8"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-10-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-10-14"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

<span id="page-10-13"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

<span id="page-10-17"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized

<span id="page-10-7"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-10-9"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-10-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

between executed SW

**Requirement Description Satisfied by**

development of safety related

and high bandwidth communication

processes for safety related systems

standardized software interface for communication between Applications

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

to describe software systems deployed to Adaptive and / or Classic

to protect intellectual property in a shared development process

interoperability with non-AUTOSAR

automotive communication protocols

topologies including gateways

exchange formats to support work-share in large inter and intra company development groups

specify system development

continuous timing requirement

<span id="page-10-3"></span>**[RS\_Main\_00210]** No description [\[RS\\_SYST\\_00001\]](#page-12-0) [\[RS\\_SYST\\_00015\]](#page-16-3)

5

11 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

ment of these.

The following table references the requirements specified in [\[3\]](#page-7-2) and links to the fulfill-

[\[RS\\_SYST\\_00028\]](#page-21-1) [\[RS\\_SYST\\_00056\]](#page-34-0)

[\[RS\\_SYST\\_00048\]](#page-30-2) [\[RS\\_SYST\\_00049\]](#page-30-0) [\[RS\\_SYST\\_00050\]](#page-31-0) [\[RS\\_SYST\\_00055\]](#page-33-1)

[\[RS\\_SYST\\_00003\]](#page-13-4) [\[RS\\_SYST\\_00008\]](#page-14-2) [\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-17-3) [\[RS\\_SYST\\_00018\]](#page-17-4) [\[RS\\_SYST\\_00019\]](#page-17-5) [\[RS\\_SYST\\_00020\]](#page-18-2)

[\[RS\\_SYST\\_00031\]](#page-22-1) [\[RS\\_SYST\\_00057\]](#page-34-3)

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00025\]](#page-20-0)

[\[RS\\_SYST\\_00014\]](#page-15-2) [\[RS\\_SYST\\_00049\]](#page-30-0) [\[RS\\_SYST\\_00050\]](#page-31-0) [\[RS\\_SYST\\_00051\]](#page-31-1)

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00008\]](#page-14-2) [\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-2) [\[RS\\_SYST\\_00017\]](#page-17-3) [\[RS\\_SYST\\_00018\]](#page-17-4) [\[RS\\_SYST\\_00019\]](#page-17-5)

[\[RS\\_SYST\\_00045\]](#page-29-0) [\[RS\\_SYST\\_00046\]](#page-29-1)

[\[RS\\_SYST\\_00013\]](#page-15-3) [\[RS\\_SYST\\_00044\]](#page-28-1)

[\[RS\\_SYST\\_00006\]](#page-12-6) [\[RS\\_SYST\\_00027\]](#page-21-0)

[\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00013\]](#page-15-3) [\[RS\\_SYST\\_00045\]](#page-29-0) [\[RS\\_SYST\\_00047\]](#page-30-1)

[\[RS\\_SYST\\_00037\]](#page-25-0) [\[RS\\_SYST\\_00040\]](#page-27-2)

[\[RS\\_SYST\\_00032\]](#page-23-2) [\[RS\\_SYST\\_00033\]](#page-23-3) [\[RS\\_SYST\\_00034\]](#page-24-4) [\[RS\\_SYST\\_00035\]](#page-24-0) [\[RS\\_SYST\\_00036\]](#page-24-5) [\[RS\\_SYST\\_00041\]](#page-27-1)

[\[RS\\_SYST\\_00020\]](#page-18-2)

[\[RS\\_SYST\\_00027\]](#page-21-0)

[\[RS\\_SYST\\_00001\]](#page-12-0)

[\[RS\\_SYST\\_00052\]](#page-26-0)

[\[RS\\_SYST\\_00058\]](#page-35-2)

4

[\[RS\\_SYST\\_00043\]](#page-28-0)

[\[RS\\_SYST\\_00026\]](#page-20-1)

[\[RS\\_SYST\\_00052\]](#page-26-0)

[\[RS\\_SYST\\_00042\]](#page-27-0)

[\[RS\\_SYST\\_00053\]](#page-32-0)

[\[RS\\_SYST\\_00054\]](#page-33-0)

[\[RS\\_SYST\\_00059\]](#page-32-3)

[\[RS\\_SYST\\_00051\]](#page-31-1)

**Table 1.1: RequirementsTracing**

12 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

[\[RS\\_SYST\\_00015\]](#page-16-3) [\[RS\\_SYST\\_00021\]](#page-18-3) [\[RS\\_SYST\\_00022\]](#page-19-4) [\[RS\\_SYST\\_00023\]](#page-19-0) [\[RS\\_SYST\\_00024\]](#page-19-5) [\[RS\\_SYST\\_00025\]](#page-20-0) [\[RS\\_SYST\\_00029\]](#page-21-2) [\[RS\\_SYST\\_00030\]](#page-22-0) [\[RS\\_SYST\\_00038\]](#page-25-1) [\[RS\\_SYST\\_00039\]](#page-26-1)

**Requirement Description Satisfied by**

software standards and consolidate de-facto standards for basic software

automotive communication standards

to organize mode management on Application, ECU and System level

translation between signal-based and service-oriented communication

<span id="page-11-3"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software architecture

<span id="page-11-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-11-0"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-11-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-11-6"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-11-7"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-11-5"></span>**[RS\_Main\_00652]** AUTOSAR shall support the

<span id="page-11-4"></span>**[RS\_Main\_01003]** AUTOSAR shall support

onboard communication

data-oriented communication

<span id="page-12-1"></span>**2 Requirements**

*Type:* valid

*Dependencies:* None identified.

chain.

–

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00300\)](#page-10-1)*

<span id="page-12-5"></span>**2.2.1 Legacy systems**

*Type:* valid

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00190,](#page-10-2) [RS\\_Main\\_00210\)](#page-10-3)*

*Rationale:*

*Use Case:*

*Supporting Material:*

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

13 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-12-6"></span>**[RS\_SYST\_00006] Compatibility between the AUTOSAR Templates** d

references to elements of another AUTOSAR template. *Rationale:* Ensuring coherence and interoperability between AUTOSAR templates.

The compatibility between the AUTOSAR Templates must be guaranteed. In this context, compatibility means that each AUTOSAR template can have

Development of an in-vehicle electronic architecture (software modelling, hardware modelling and mapping constraint modelling) using the same tool

<span id="page-13-1"></span>**2.2.2 Basic Software and RTE Resources**

RTE.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00100\)](#page-10-5)*

<span id="page-13-4"></span>**[RS\_SYST\_00003] Iterative Development** d

<span id="page-13-2"></span>**2.2.3 Iterative Development**

*Dependencies:* None identified.

–

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00030\)](#page-10-6)*

*Type:* valid

*Supporting Material:*

<span id="page-13-5"></span>**[RS\_SYST\_00002] Basic Software Resources and RTE Resources** d

and features on a small ECU.

next system generation steps.

<span id="page-13-3"></span>**2.2.4 Mapping of Software Components to ECUs**

<span id="page-13-0"></span>**[RS\_SYST\_00007] Mapping of Software Components to ECUs** d

*Description:* The System Template has to cover resource requests of the basic SW and the

time, etc.). Such limitations act as constraints during the mapping process.

During the development of an AUTOSAR system, solutions found in former steps of the system design process are themselves system constraints for the

If new functionalities are added to a vehicle project in a late development phase, the current mapping become itself a constraint for the mapping of the

new SW components associated with such new functionalities.

14 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* Resources of an ECU are, by their own definition, limited (RAM, ROM, CPU

*Use Case:* Taking into account memory limitations when allocating AUTOSAR services

*Description:* The System Template has to support an iterative system development.

The System Template has to describe the mapping of software components to ECUs. An optional mapping of software components to individual processing

For safety reasons (or simply due to the experience) some specific Software Components can run only on some specific ECUs. Such "pre-mapping" is a

The System Constraint Description has to cover the clustering of SW Components. SW Component Clustering means that two SW Components

Due to performance requirements, to safe communication requirements or simply to experience, some communication paths must be prevented to be mapped onto an external bus. Involved SW Components shall then be mapped

cannot be divided and must be mapped to the same ECU.

*Use Case:* Safe communication, which may not be carried out over a communication bus,

15 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

units residing in one ECU shall also be possible.

constraint for the real mapping process.

<span id="page-14-0"></span>**2.2.5 Mapping of Software Components to ECUs: Clustering**

together onto the same ECU.

or very strict timing requirements.

<span id="page-14-1"></span>**2.2.6 Mapping of Software Components to ECUs: Separation**

*Type:* valid

*Rationale:* –

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00320,](#page-10-7) [RS\\_Main\\_00150\)](#page-10-4)*

<span id="page-14-2"></span>**[RS\_SYST\_00008] SWC Cluster** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00030,](#page-10-6) [RS\\_Main\\_00150\)](#page-10-4)*

<span id="page-14-3"></span>**[RS\_SYST\_00009] SWC Separation** d

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

The System Constraint Description has to cover the separation of SW Components. SW Component Separation means that two SW Components

(of course, redundancy does not always imply SWC separation).

*Description:* The System Template has to describe the topology of an EE System.

Components to some ECUs.

*Rationale:* The available communication paths limit the possible distributions of SW

*Use Case:* Mapping of SW Components being tightly linked from a functional point of view:

*Description:* The System Template must provide information, which can be used for the segmenting of (application) data to more than 1 frame.

5

16 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* Data length limitations of the underlying bus technology.

the topology must then be known in order to avoid too long data paths.

Two redundant Software Components, implementing safety critical functions, will not be mapped together on the same ECU because of safety requirements

cannot be on the same ECU. *Rationale:* To enhance the independence of redundant SWC.

*Type:* valid

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00030,](#page-10-6) [RS\\_Main\\_00150\)](#page-10-4)*

<span id="page-15-0"></span>**2.2.7 Topology Description**

<span id="page-15-3"></span>**[RS\_SYST\_00013] Topology** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00320,](#page-10-7) [RS\\_Main\\_00230\)](#page-10-8)*

<span id="page-15-2"></span>**[RS\_SYST\_00014] Data Segmentation** d

<span id="page-15-1"></span>**2.2.8 Data Segmentation**

*Dependencies:* None identified.

*Type:* valid

*Type:* valid

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

4 *Use Case:* Transmission of diagnostic data, often longer than bus specific maximum frame

*Description:* The System Template shall support bandwidth calculation as a constraint for

*Rationale:* Bandwidth is a limited resource, acting as a constraint during the definition of

When defining the Communication Matrix for mixed systems (AUTOSAR and non-AUTOSAR ECUs), only one part of the Communication Matrix is freely configurable using the AUTOSAR process. That means that the available bandwidth for the AUTOSAR system generator is limited by the non-AUTOSAR

The System Constraint Description shall be able to describe that a signal has to be sent over a dedicated wire, which is only used by two SW-Components

the definition of the Communication Matrix.

the Communication Matrix.

part of the Communication Matrix.

size.

–

<span id="page-16-3"></span>**[RS\_SYST\_00015] Bus bandwidth** d

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00210,](#page-10-3) [RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00030\)](#page-10-6)*

*Description:*

*Supporting Material:*

<span id="page-16-1"></span>**2.2.10 Dedicated physical connections**

<span id="page-16-2"></span>**[RS\_SYST\_00016] Dedicated physical connections** d

(sender and receiver).

*Use Case:* Communication with the airbag module.

*Rationale:* This technique is commonly used in current safety concepts.

17 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Supporting Material:*

c*[\(RS\\_Main\\_00140\)](#page-10-9)*

<span id="page-16-0"></span>**2.2.9 Bus bandwidth**

*Type:* valid

*Use Case:*

*Supporting Material:*

<span id="page-17-0"></span>**2.2.11 Mapping of signals to the same physical line**

<span id="page-17-1"></span>**2.2.12 Mapping of signals to different physical lines**

detection and fault handling).

<span id="page-17-2"></span>**2.2.13 Mapping of signals to a specific physical line**

<span id="page-17-5"></span>**[RS\_SYST\_00019] Mapping of signals to a specific physical line** d

to be mapped to a specific physical line.

performance and/or safety needs.

<span id="page-17-4"></span>**[RS\_SYST\_00018] Mapping of signals to different physical lines** d

*Description:* The System Constraint Description shall be able to describe, if needed, that signals between ECUs are sent via different physical lines. *Rationale:* To support hardware and information redundancy (as a mean to support fault

*Use Case:* A mean to guarantee the transmission of very safety critical data, is to force the sending of redundant copies onto different physical lines.

*Description:* The System Constraint Description shall be able to describe that signals have

*Rationale:* Some signals have to be mapped to specific physical lines due to e.g. special

5

18 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Type:* valid

*Rationale:* –

*Use Case:* –

*Type:* valid

*Type:* valid

*Supporting Material:*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00030\)](#page-10-6)*

*Supporting Material:*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00030\)](#page-10-6)*

<span id="page-17-3"></span>**[RS\_SYST\_00017] Mapping of signals to the same physical line** d

*Description:* The System Constraint Description shall be able to describe that a group of signals has to be sent via the same physical line.

4

*Use Case:* Powertrain signals have to be mapped to a high-speed bus, due to their timing

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00030\)](#page-10-6)*

*Type:* valid

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Dependencies:* None identified.

–

*Supporting Material:*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00150,](#page-10-4) [RS\\_Main\\_00030\)](#page-10-6)*

<span id="page-18-1"></span>**2.2.15 ECU Communication via CAN**

*Supporting Material:*

requirements.

<span id="page-18-0"></span>**2.2.14 Exclusion of signals from a specific physical line**

their timing requirements.

<span id="page-18-3"></span>**[RS\_SYST\_00021] ECU Communication via CAN** d

*Rationale:* CAN is widely used in the automotive systems.

<span id="page-18-2"></span>**[RS\_SYST\_00020] Exclusion of signals from a specific physical line** d

not to be mapped to a specific physical line.

*Description:* The System Constraint Description shall be able to describe that signals have

*Use Case:* Most of power train signals cannot be mapped to a low speed CAN bus, due to

*Description:* The System Template has to cover the system communication via CAN Bus.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

19 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of some specific signals.

<span id="page-19-1"></span>**2.2.16 ECU Communication via LIN**

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Dependencies:* None identified.

*Dependencies:* None identified.

–

<span id="page-19-3"></span>**2.2.18 ECU Communication via FlexRay**

<span id="page-19-5"></span>**[RS\_SYST\_00024] ECU Communication via FlexRay** d

automotive industry.

*Dependencies:* None identified.

–

<span id="page-19-2"></span>**2.2.17 ECU Communication via MOST**

<span id="page-19-4"></span>**[RS\_SYST\_00022] ECU Communication via LIN** d

*Rationale:* LIN is widely used in the automotive systems.

<span id="page-19-0"></span>**[RS\_SYST\_00023] ECU Communication via MOST** d

automotive industry.

*Description:* The System Template has to cover the system communication via LIN.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via MOST.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via FlexRay.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture. 5

20 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* FlexRay is going to become a standard communication protocol in the

*Rationale:* MOST is going to become a standard communication protocol in the

4

<span id="page-20-2"></span>**2.2.19 Derivation of COM Stack Configuration Parameters from the System**

<span id="page-20-0"></span>**[RS\_SYST\_00025] Derivation of COM Stack Configuration Parameters from the**

*Rationale:* All ECUs connected in one communication cluster needs to be configured

of the System Template.

*Use Case:* Generate Base ECU Configuration from ECU Extract

the ASAM FIBEX Standard.

with the FIBEX Standard.

*Rationale:* The System Template will benefit from FIBEX as an established proven

*Use Case:* Facilitate the adoption of the System Template into existing tools which deal

21 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

consistently.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00430,](#page-11-0) [RS\\_Main\\_00100\)](#page-10-5)*

<span id="page-20-3"></span>**2.2.20 ASAM FIBEX compatibility**

*Type:* valid

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-11-1)*

<span id="page-20-1"></span>**[RS\_SYST\_00026] Fibex compatibility** d

standard.

ASAM FIBEX

*Dependencies:* None identified.

The System Template shall enable the configuration of the Com Stack of the ECU. It handles those parameters that are necessary to describe the inter-ECU communication. Configuration parameters local to an ECU are not in the scope

Whenever there is a considerable overlap between the System Template and the ASAM FIBEX Standard, the System Template shall adopt the structures of

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

**System Template** d

*Description:*

*Supporting Material:*

*Type:* valid

**Template**

–

The ECU Extract is derived from a System Description. The specification for generating the ECU Extract shall be detailed enough to enable semantically

<span id="page-21-3"></span>**2.2.21 ECU Extract generation rules**

*Type:* valid

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-10-11)*

*Type:* valid

*Description:*

*Dependencies:* None identified.

–

<span id="page-21-5"></span>**2.2.23 Dynamic length signals**

<span id="page-21-2"></span>**[RS\_SYST\_00029] Dynamic length signals** d

length signals.

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00180,](#page-10-10) [RS\\_Main\\_00300\)](#page-10-1)*

*Description:*

*Supporting Material:*

<span id="page-21-0"></span>**[RS\_SYST\_00027] ECU Extract generation rules** d

unambiguous generation of this artifact.

*Use Case:* Generate Base ECU Configuration from ECU Extract

<span id="page-21-4"></span>**2.2.22 IPdu End-to-End Communication Protection support**

*Rationale:* Protect communication between COM modules.

<span id="page-21-1"></span>**[RS\_SYST\_00028] IPdu End-to-End Communication Protection support** d

*Description:* The System Template shall enable to select E2E protection settings for IPdus.

*Use Case:* Transmission of safety-related data on a single channel without redundancy.

The System Template shall support a definition of dynamic length signals.

5

22 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

A Signal shall have either a static length or its length should vary up to some statically defined maximum. Signals with a maximum length are called dynamic

*Rationale:* Tool interoperability requires unambiguous description of the ECU Extract.

4

*Description:* The System Template shall support a definition of IPdus that contain dynamic

The Network Layer and the Data Link Layer are capable of transmitting and receiving both fixed and dynamic-length I-Pdus as determined by the

*Rationale:* Dynamic length signals can change size during run time.

*Dependencies:* None identified.

<span id="page-22-2"></span>**2.2.24 Dynamic length IPdus**

*Dependencies:* [\[RS\\_SYST\\_00029\]](#page-21-2)

OSEK COM

<span id="page-22-0"></span>**[RS\_SYST\_00030] Dynamic length IPdus** d

length signals.

Interaction Layer.

OSEK COM

*Rationale:* Dynamic length IPdus can change size during run time.

<span id="page-22-3"></span>**2.2.25 Distribution of Application and Vehicle Mode Requests**

mode requests to all affected ECUs.

BSW Mode of a communication network.

decides upon a resulting mode.

<span id="page-22-1"></span>**[RS\_SYST\_00031] Distribution of Application and Vehicle Mode Requests** d

*Description:* The System Template shall support the distribution of application and vehicle

5

23 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

A Mode Requester is an entity that requests modes from a Mode Manager by sending some data via a port with a Mode Request interface. The Mode Manager receives the incoming information, arbitrates the requests and

Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the

*Use Case:* –

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Dependencies:* None identified.

*Rationale:*

*Use Case:*

*Supporting Material:*

4

*Description:* The System Template shall provide the means to describe topology variants with optional/alternative ECUs and communication clusters.

common core topology with only a few varying topology nodes.

In a product line two different product variants HIGH and LOW use the same common core topology with the difference, that the product variant HIGH

In order to reach different specific characteristics of the overall system for products within a product line a different mapping of software components is

In a product line two different product variants HIGH and LOW use the same common software architecture but define a different mapping to the network

*Rationale:* In a product line approach different product variants can be realized by a

requires an additional ECU.

<span id="page-23-3"></span>**[RS\_SYST\_00033] Software-to-ECU mapping variants** d

*Description:* The System Template shall provide the means to describe alternative mappings of software components to ECUs.

*Dependencies:* [\[RS\\_SYST\\_00007\]](#page-13-0),[\[RS\\_SYST\\_00008\]](#page-14-2),[\[RS\\_SYST\\_00009\]](#page-14-3),[\[RS\\_SYST\\_00013\]](#page-15-3)

24 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Supporting Material:*

c*[\(RS\\_Main\\_00060\)](#page-10-12)*

<span id="page-23-0"></span>**2.2.26 Topology variants**

*Dependencies:* None identified.

–

<span id="page-23-1"></span>**2.2.27 Software-to-ECU mapping variants**

used.

topology.

–

*Type:* valid

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

–

<span id="page-23-2"></span>**[RS\_SYST\_00032] Topology variants** d

The System Template shall provide the means to describe alternative timing properties (e.g. trigger type, period, priority) and timing constraints (e.g.

LOW with a period of 10ms for the variant HIGH and 20ms for the variant LOW.

*Rationale:* Due to a different software-to-ECU mapping the timing properties and constraints for the transmission of signals can vary.

*Use Case:* A PDU is transmitted cyclically for two different product variants HIGH and

*Description:* The System Template shall provide the means to describe data mapping

*Use Case:* A DataElement exists only in one product variant HIGH.

*Rationale:* Variants in the Software Component Description have an impact on the data mapping which is described in the System Template.

25 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-24-1"></span>**2.2.28 Timing Variants**

*Type:* valid

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

<span id="page-24-4"></span>**[RS\_SYST\_00034] Timing Variants** d

*Dependencies:* None identified.

<span id="page-24-2"></span>**2.2.29 Data mapping variants**

*Dependencies:* None identified.

–

<span id="page-24-3"></span>**2.2.30 Communication variants**

<span id="page-24-5"></span>**[RS\_SYST\_00036] Communication variants** d

<span id="page-24-0"></span>**[RS\_SYST\_00035] Data mapping variants** d

Variants.

–

latency, age).

The System Template shall provide the means to describe communication

communication paths, and alternative signal and PDU properties (e.g. data

To optimize the communication matrix for different product variants which use the same network topology the description of communication variants in the

A signal is transmitted for two different product variants HIGH and LOW with the byte order LittleEndian for the variant HIGH and the byte order BidEndian

The System Template shall provide the means to describe the timing properties

of a system's dynamics, which are determined by the consumption of

The description of timing properties in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

impacts, support for hardware dimensioning, system configuration optimization

computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

26 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

variants, such as alternative signal-to-PDU mappings, alternative

System Template is an essential prerequisite.

*Type:* valid

type, data length).

*Dependencies:* [\[RS\\_SYST\\_00032\]](#page-23-2),[\[RS\\_SYST\\_00035\]](#page-24-0)

for the variant LOW.

prediction early in the process.

<span id="page-25-3"></span>**2.2.32 Support of SAE J1939 Protocol Features**

<span id="page-25-1"></span>**[RS\_SYST\_00038] Support of SAE J1939 Protocol Features** d

–

<span id="page-25-0"></span>**[RS\_SYST\_00037] Timing properties** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

<span id="page-25-2"></span>**2.2.31 Timing properties**

*Dependencies:* None identified.

–

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00340\)](#page-10-14)*

*Description:* The System Template has to cover the system communication via SAE J1939. *Rationale:* SAE J1939 protocol is an industry standard that is used in automotive systems.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via Ethernet.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

Ethernet Switch Configuration shall provide standardized artifacts to describe the structure of egress ports, port scheduling mechanisms as well as the forwarding process within the switch. Common parameters which can be written to a switch, e.g. during the initialization phase, need to be integrated in

The timing behavior of messages within the switch depends on the configuration of switches. Therefore, the switch behavior needs to be

*Use Case:* Provide the description of an Ethernet topology including the model for

27 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* Ethernet is going to become a standard communication protocol in the

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00430\)](#page-11-0)*

*Type:* valid

*Dependencies:* None identified.

–

*Dependencies:* None identified.

–

<span id="page-26-2"></span>**2.2.33 ECU Communication via Ethernet**

<span id="page-26-1"></span>**[RS\_SYST\_00039] ECU Communication via Ethernet** d

automotive industry.

<span id="page-26-0"></span>**[RS\_SYST\_00052] Ethernet Switch Configuration** d

the system description.

switches and their behavior.

described.

–

c*[\(RS\\_Main\\_00430,](#page-11-0) [RS\\_Main\\_00230\)](#page-10-8)*

The System Template shall provide the means to describe the timing

of computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

*Description:* The ECU Extract shall support variability of elements taken over or derived during the transformation from the System Description.

*Use Case:* Pdu Layout is postbuild configurable during the ECU Configuration, variability

28 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

Data mapping and communication variants (see [\[RS\\_SYST\\_00035\]](#page-24-0),

[\[RS\\_SYST\\_00036\]](#page-24-5)) may have to be preserved in artifacts, which are generated out of a System Description (e.g. ECU-Extract), if the binding time is at a later

constraints of a system's dynamics, which are determined by the consumption

impacts, support for hardware dimensioning, system configuration optimization

The description of timing constraints in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

<span id="page-27-3"></span>**2.2.34 Timing constraints**

*Dependencies:* None identified.

–

<span id="page-27-4"></span>**2.2.35 Variants in ECU Extract**

*Dependencies:* None identified.

–

<span id="page-27-5"></span>**2.2.36 Support for Partial Networking**

<span id="page-27-1"></span>**[RS\_SYST\_00041] Variants in ECU Extract** d

point in the process.

<span id="page-27-0"></span>**[RS\_SYST\_00042] Support for Partial Networking** d

needs to be visible at build time.

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00340\)](#page-10-14)*

*Type:* valid

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00360\)](#page-10-13)*

<span id="page-27-2"></span>**[RS\_SYST\_00040] Timing constraints** d

prediction early in the process.

System Template shall support the definition of partial network clusters, the mapping of virtual function clusters to partial network clusters and the wakeup

*Rationale:* System Template shall contain all system relevant parameters required for the

*Use Case:* Describe the size and location of the system wide partial network cluster vector.

*Description:* System Template shall support the Pdu-based communication via Complex

*Rationale:* It shall be possible to describe the Complex Driver Pdus that are transmitted

*Description:* System Template shall support the integration of custom bus systems on the

*Rationale:* It shall be possible to describe the complete network topology of a vehicle with

5

29 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Use Case:* A new BSW module is used above the PduR, e.g a Diagnostic Service.

information of individual ECUs.

configuration of a partial network.

*Type:* valid

*Dependencies:* None identified.

–

<span id="page-28-2"></span>**2.2.37 Communication via Complex Drivers**

Drivers.

*Dependencies:* None identified.

–

over the network.

<span id="page-28-3"></span>**2.2.38 Description of custom bus systems**

topology level.

a System Description.

<span id="page-28-1"></span>**[RS\_SYST\_00044] Description of custom bus systems** d

<span id="page-28-0"></span>**[RS\_SYST\_00043] Communication via Complex Drivers** d

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00460\)](#page-11-2)*

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00400\)](#page-11-3)*

*Type:* valid

*Dependencies:* None identified.

4

The System Template shall provide means to describe different System Extracts, which can co exist with the complete system description and each

The OEM hands a system extract over to the supplier, as a formal

"requirement" specification. The supplier extends and refactors this system extract. In the next development cycle the OEM hands over an updated system extract to the supplier. The supplier updates his system extract according to the

*Use Case:* Alternative communication technologies (e.g. I2C, USB, serial line) are

integrated as Complex Drivers

<span id="page-29-2"></span>**2.2.39 Co-existing System artifacts in the same model**

other in the same model.

update of the OEM.

[RS\_METH\_00077]

<span id="page-29-3"></span>**2.2.40 Different views on the system's SWC-structure**

<span id="page-29-1"></span>**[RS\_SYST\_00046] Different views on the system's SWC-structure** d

of ECUs) and ECU-topological view

[RS\_METH\_00078], [RS\_METH\_00079]

*Description:* The System Template shall provide means to describe the different views on the SWC-structure and the mapping between their elements.

*Use Case:* Different views on the SWC-structure at an OEM: Functional view (independent

30 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-29-0"></span>**[RS\_SYST\_00045] Co-existing System artifacts in the same model** d

*Supporting Material:*

c*[\(RS\\_Main\\_00230\)](#page-10-8)*

*Type:* valid

*Rationale:* –

*Type:* valid

*Rationale:* –

c*[\(RS\\_Main\\_00161\)](#page-10-15)*

*Supporting Material:*

*Dependencies:* None identified.

*Dependencies:* None identified.

c*[\(RS\\_Main\\_00320,](#page-10-7) [RS\\_Main\\_00161\)](#page-10-15)*

*Description:*

*Use Case:*

*Supporting Material:*

–

<span id="page-30-3"></span>**2.2.41 Network and physical representation on signal level**

*Type:* valid

*Rationale:* –

*Use Case:* –

c*[\(RS\\_Main\\_00320\)](#page-10-7)*

*Type:* valid

*Supporting Material:*

c*[\(RS\\_Main\\_00026\)](#page-10-16)*

*Type:* valid

*Dependencies:* None identified.

–

*Supporting Material:*

*Dependencies:* None identified.

–

<span id="page-30-4"></span>**2.2.42 CAN with Flexible Data-Rate**

<span id="page-30-2"></span>**[RS\_SYST\_00048] CAN with Flexible Data-Rate** d

than 8 byte.

*Description:* The System Template shall support the CAN FD protocol.

<span id="page-30-5"></span>**2.2.43 Support of Efficient COM for large data configuration**

Efficient COM for large data.

<span id="page-30-0"></span>**[RS\_SYST\_00049] Support of Efficient COM for large data configuration** d

*Description:* The System Template shall support the configuration of communication over

5

31 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* CAN FD increases the bandwidth of a CAN network and allows payload larger

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture

<span id="page-30-1"></span>**[RS\_SYST\_00047] Network and physical representation on signal level** d

*Description:* The System Template shall provide means to describe the physical

representation and the network representation of signals.

4

*Use Case:* IPdus which only contain one signal and have no special transmission mode defined can be processed by Efficient COM for large data.

Efficient COM for large data provides a lean mechanism how the interaction of RTE with the Communication Stack is handled. There are however some prerequisites which need to be fulfilled if this interaction shall be done via Efficient COM for large data. The System Template shall define these

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Type:* valid

*Type:* valid

*Description:*

*Dependencies:* None identified.

–

c*[\(RS\\_Main\\_00026,](#page-10-16) [RS\\_Main\\_00140\)](#page-10-9)*

*Rationale:*

*Supporting Material:*

prerequisites.

<span id="page-31-2"></span>**2.2.44 Data transformation of inter-ECU communication**

for inter-ECU communication.

the data transformation.

<span id="page-31-3"></span>**2.2.45 Support of COM Based Data Transformation**

COM module.

<span id="page-31-1"></span>**[RS\_SYST\_00051] Support of COM Based Data Transformation** d

<span id="page-31-0"></span>**[RS\_SYST\_00050] Data transformation of inter-ECU communication** d

*Description:* The System Template shall provide the means to describe data transformation

*Use Case:* Large composite data shall be mapped in one go to bus communication to

avoid the mapping of each atomic element of the composite data.

The System Template shall provide the means to define the usage of the uint8-array API to pass the serialized representation of a composite data to

5

32 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

If data of an inter-ECU communication shall be transformed, this has to be configured within the System to enable sending and receiving ECUs to execute

–

c*[\(RS\\_Main\\_00140,](#page-10-9) [RS\\_Main\\_00026\)](#page-10-16)*

4

<span id="page-32-1"></span>**2.2.46 Translation between signal-based and service-oriented communication**

<span id="page-32-3"></span>**[RS\_SYST\_00059] The System Template shall support the translation between**

*Description:* The System Template shall support the translation between signal-based and

*Dependencies:* As an alternative the translation may be implemented on the Adaptive platform.

<span id="page-32-0"></span>**[RS\_SYST\_00053] The System Template shall provide the ability to define nam-**

5

33 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The translation may be implemented on a Classic

therefore a translation of these two approaches has to be performed.

one entity to COM.

**signal-based and service-oriented communication.** d

platform gateway Ecu.

service-oriented communication.

earlier.

–

c*[\(RS\\_Main\\_01003,](#page-11-4) [RS\\_Main\\_00140\)](#page-10-9)*

–

<span id="page-32-2"></span>**2.2.47 Naming conventions**

**ing conventions for public symbols** d

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

Usage of transformer with COM based serialization and Com Interaction to enable the communication with ECUs running AUTOSAR R4.1 versions and

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00652\)](#page-11-5)*

*Type:* valid

4

Allow automatic processing of specification elements

Please note that the System Template does not define specific naming conventions.

*Description:* The System Template shall support the definition of Secured Pdus.

*Rationale:* It shall be possible to define a Pdu that is supplemented with additional

*Use Case:* Protection of Pdus against unauthorized manipulation and replay attacks.

*Description:* The System Template shall support the definition of Container Pdus.

*Rationale:* It shall be possible to define that one Container Pdu shall transport several

5

34 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

The System Template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations,

meta data and configuration symbols used in the document of a release

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00500\)](#page-11-6)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00510\)](#page-11-7)*

*Type:* valid

*Dependencies:* –

*Supporting Material:*

–

<span id="page-33-2"></span>**2.2.48 Support of Secured Pdus**

–

<span id="page-33-3"></span>**2.2.49 Support of Container Pdus**

<span id="page-33-1"></span>**[RS\_SYST\_00055] Support of Container Pdus** d

contained Pdus.

<span id="page-33-0"></span>**[RS\_SYST\_00054] Support of Secured Pdus** d

Authentication Information.

4

*Use Case:* Routing of Pdus from a network onto a network with higher payload possibility

*Description:* The System Template has to cover the protection of communication via E2E. *Rationale:* Enables safety-related communication over non-safety-related communication

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

<span id="page-34-2"></span>**2.2.51 Assigning communication graphs to particular RTE Implementation**

<span id="page-34-3"></span>**[RS\_SYST\_00057] Assigning communication graphs to particular RTE Imple-**

software components to particular RTE Implementation Plug-Ins.

35 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

The RTE of an ECU is build modularized with RTE Implementation Plug-Ins. Each communication graph is handled by a specific RTE Implementation

*Description:* The System Template shall support to assign communication graphs of

(e.g. CAN onto CanFD or Ethernet).

*Supporting Material:*

c*[\(RS\\_Main\\_00026\)](#page-10-16)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-11)*

**Plug-Ins**

**mentation Plug-Ins** d

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-10-12)*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

–

<span id="page-34-1"></span>**2.2.50 E2E-protected communication**

buses.

Plug-In.

–

–

<span id="page-34-0"></span>**[RS\_SYST\_00056] E2E-protected communication** d

<span id="page-35-2"></span>**[RS\_SYST\_00058] The System Template shall support the usage of the TLV en-**

*Description:* The System Template shall provide means to configure a SOME/IP transformer to consider TLV encoding according to the system model

<span id="page-35-3"></span>**[RS\_SYST\_00060] The System Template shall support the modeling of Software**

36 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

composing of AUTOSAR software components and Basic Software Modules

Complex ECUs can be structurally decomposed into Software Clusters. Each Software Cluster is developed, integrated and build independent of the

Different development partners are responsible for specific software clusters. Each development partner is able to deploy its Software Cluster onto the ECU independently and to keep the rest of the software on the respective ECU

*Description:* The System Template shall provide means to define software clusters

surrounding host system of the enclosing ECU.

The existence of optional elements in composite data structures is semantically

A composite data structure that qualifies for TLV encoding is defined and used for communication on the VFB. The SOME/IP transformer configured for this composite data structure needs to take the specification of the tLV encoding

different from the receiver simply taking an initial value if the received information does not contain a respective sub-element of a composite data structure. The receiver is supposed to actively acknowledge the fact that certain information is missing and still be able to deal with this fact in a meaningful way.

<span id="page-35-0"></span>**2.2.52 Optional Elements**

*Type:* valid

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

c*[\(RS\\_Main\\_00280\)](#page-10-17)*

<span id="page-35-1"></span>**2.2.53 Software Cluster**

*Type:* draft

**coding in SOME/IP messages** d

into account

unchanged.

–

–

<span id="page-36-0"></span>**2.2.54 Interaction of a Software Cluster with the environment**

Software Clusters binary object

*Use Case:* Establishment of connections between Software Clusters

**terface of the Software Clusters binary object** d

*Type:* draft

*Dependencies:* –

**Cluster Resources** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*()*

–

<span id="page-36-1"></span>**2.2.55 Software Cluster Resource**

–

Resources

*Supporting Material:*

c*()*

<span id="page-36-2"></span>**[RS\_SYST\_00061] The System Template shall provide means to describe the in-**

*Description:* The System Template shall provide means to describe the interface of the

*Rationale:* The necessary information to access a resource defined inside of a Software Cluster shall be defined in the interface description

<span id="page-36-3"></span>**[RS\_SYST\_00062] The System Template shall support the modeling of Software**

*Rationale:* A Software Cluster is able to provide resources that can be accessed by other software clusters and to use resources of other Software Clusters

37 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Description:* The System Template shall support the modeling of Software Cluster

<span id="page-37-0"></span>**3 Change History**

<span id="page-37-2"></span>**3.1.1 Removed SRS Items**

**Number Heading**

<span id="page-37-3"></span>**3.1.2 Changed SRS Items**

**Number Heading**

<span id="page-37-4"></span>**3.1.3 Added SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00027\]](#page-21-0) ECU Extract generation rules

[\[RS\\_SYST\\_00033\]](#page-23-3) Software-to-ECU mapping variants

[\[RS\\_SYST\\_00038\]](#page-25-1) Support of SAE J1939 Protocol Features [\[RS\\_SYST\\_00039\]](#page-26-1) ECU Communication via Ethernet

[\[RS\\_SYST\\_00029\]](#page-21-2) Dynamic length signals [\[RS\\_SYST\\_00030\]](#page-22-0) Dynamic length IPdus

[\[RS\\_SYST\\_00035\]](#page-24-0) Data mapping variants [\[RS\\_SYST\\_00036\]](#page-24-5) Communication variants [\[RS\\_SYST\\_00037\]](#page-25-0) Timing properties

[\[RS\\_SYST\\_00032\]](#page-23-2) Topology variants

[\[RS\\_SYST\\_00040\]](#page-27-2) Timing constraints [\[RS\\_SYST\\_00041\]](#page-27-1) Variants in ECU Extract

[\[RS\\_SYST\\_00034\]](#page-24-4) Timing variants

[RS\_SYST\_00004] Variant Handling [RS\_SYST\_00005] Timing Requirements

<span id="page-37-1"></span>**3.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

[\[RS\\_SYST\\_00001\]](#page-12-0) Mixed Systems (AUTOSAR/NON-AUTOSAR) [\[RS\\_SYST\\_00007\]](#page-13-0) Mapping of Software Components to ECUs

[\[RS\\_SYST\\_00028\]](#page-21-1) IPdu End-to-End Communication Protection support

[\[RS\\_SYST\\_00031\]](#page-22-1) Distribution of Application and Vehicle Mode Requests

**Table 3.1: Removed Specification Items in 4.0.1**

**Table 3.2: Changed Specification Items in 4.0.1**

**Table 3.3: Added Specification Items in 4.0.1**

38 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-38-0"></span>**3.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-38-4"></span>**3.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

**Table 3.4: Added Specification Items in 4.0.3**

39 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-38-8"></span>**3.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-38-1"></span>**3.2.1 Removed SRS Items**

<span id="page-38-2"></span>**3.2.2 Changed SRS Items**

<span id="page-38-3"></span>**3.2.3 Added SRS Items**

<span id="page-38-5"></span>**3.3.1 Removed SRS Items**

<span id="page-38-6"></span>**3.3.2 Changed SRS Items**

<span id="page-38-7"></span>**3.3.3 Added SRS Items**

**Number Heading**

<span id="page-38-9"></span>**3.4.1 Removed SRS Items**

[\[RS\\_SYST\\_00042\]](#page-27-0) Support for Partial Networking

N/A

N/A

N/A

N/A

N/A

N/A

<span id="page-39-0"></span>**3.4.2 Changed SRS Items**

<span id="page-39-1"></span>**3.4.3 Added SRS Items**

<span id="page-39-2"></span>**3.4.4 Added SRS Items**

**Number Heading**

<span id="page-39-4"></span>**3.5.1 Removed SRS Items**

<span id="page-39-5"></span>**3.5.2 Changed SRS Items**

<span id="page-39-6"></span>**3.5.3 Added SRS Items**

<span id="page-39-8"></span>**3.6.1 Removed SRS Items**

<span id="page-39-9"></span>**3.6.2 Changed SRS Items**

[\[RS\\_SYST\\_00043\]](#page-28-0) Communication via Complex Device Drivers

[\[RS\\_SYST\\_00045\]](#page-29-0) Co-existing System artifacts in the same model [\[RS\\_SYST\\_00046\]](#page-29-1) Different views on the system's SWC-structure [\[RS\\_SYST\\_00047\]](#page-30-1) Network and physical representation on signal level

<span id="page-39-3"></span>**3.5 Change History for AUTOSAR 4.1.1 against 4.1.2**

<span id="page-39-7"></span>**3.6 Change History for AUTOSAR 4.1.2 against 4.2.1**

40 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

**Table 3.5: Added Specification Items in 4.1.1**

[\[RS\\_SYST\\_00044\]](#page-28-1) Description of custom bus systems

[\[RS\\_SYST\\_00048\]](#page-30-2) CAN with Flexible Data-Rate

N/A

N/A

N/A

N/A

N/A

**Number Heading**

<span id="page-40-0"></span>**3.6.3 Added SRS Items**

**Number Heading**

<span id="page-40-2"></span>**3.7.1 Removed SRS Items**

<span id="page-40-3"></span>**3.7.2 Changed SRS Items**

<span id="page-40-4"></span>**3.7.3 Added SRS Items**

<span id="page-40-6"></span>**3.8.1 Added Traceables in 4.3.0**

N/A

N/A

N/A

none

[\[RS\\_SYST\\_00014\]](#page-15-2) Data Segmentation

[\[RS\\_SYST\\_00052\]](#page-26-0) Ethernet Switch Configuration

[\[RS\\_SYST\\_00053\]](#page-32-0) Naming conventions [\[RS\\_SYST\\_00054\]](#page-33-0) Support of Secured Pdus [\[RS\\_SYST\\_00055\]](#page-33-1) Support of Container Pdus [\[RS\\_SYST\\_00056\]](#page-34-0) E2E-protected communication

**Table 3.6: Changed Specification Items in 4.2.1**

**Table 3.7: Added Specification Items in 4.2.1**

[\[RS\\_SYST\\_00049\]](#page-30-0) Support of Efficient COM for large data configuration [\[RS\\_SYST\\_00050\]](#page-31-0) Data transformation of inter-ECU communication [\[RS\\_SYST\\_00051\]](#page-31-1) Support of COM Based Data Transformation

<span id="page-40-1"></span>**3.7 Change History for AUTOSAR 4.2.1 against 4.2.2**

<span id="page-40-5"></span>**3.8 Change History for AUTOSAR 4.2.2 against 4.3.0**

41 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-41-0"></span>**3.8.2 Changed Traceables in 4.3.0**

<span id="page-41-1"></span>**3.8.3 Deleted Traceables in 4.3.0**

<span id="page-41-3"></span>**3.9.1 Added Traceables in 4.3.1**

<span id="page-41-4"></span>**3.9.2 Changed Traceables in 4.3.1**

<span id="page-41-5"></span>**3.9.3 Deleted Traceables in 4.3.1**

<span id="page-41-7"></span>**3.10.1 Added Traceables in 4.4.0**

<span id="page-41-8"></span>**3.10.2 Changed Traceables in 4.4.0**

**Number Heading**

[\[RS\\_SYST\\_00058\]](#page-35-2)

[RS\_SYST\_00010] Exclusive Mapping of SWCs [RS\_SYST\_00011] Dedicated Mapping of SWCs

**Table 3.8: Deleted Traceables in 4.3.0**

<span id="page-41-2"></span>**3.9 Change History for AUTOSAR 4.3.0 against 4.3.1**

<span id="page-41-6"></span>**3.10 Change History for AUTOSAR 4.3.1 against 4.4.0**

SOME/IP messages

[\[RS\\_SYST\\_00057\]](#page-34-3) Assigning communication graphs to particular RTE Implementation Plug-Ins

**Table 3.9: Added Traceables in 4.4.0**

42 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

The System Template shall support the usage of the TLV encoding in

**Id Heading**

none

none

none

none

none

<span id="page-42-0"></span>**3.10.3 Deleted Traceables in 4.4.0**

<span id="page-42-2"></span>**3.11.1 Added Traceables in 19-11**

<span id="page-42-3"></span>**3.11.2 Changed Traceables in 19-11**

<span id="page-42-4"></span>**3.11.3 Deleted Traceables in 19-11**

<span id="page-42-6"></span>**3.12.1 Added Traceables in R20-11**

<span id="page-42-7"></span>**3.12.2 Changed Traceables in R20-11**

<span id="page-42-8"></span>**3.12.3 Deleted Traceables in R20-11**

sources

**Number Heading**

[\[RS\\_SYST\\_00061\]](#page-36-2)

[\[RS\\_SYST\\_00062\]](#page-36-3)

**Number Heading**

[\[RS\\_SYST\\_00059\]](#page-32-3)

<span id="page-42-1"></span>**3.11 Change History for AUTOSAR 4.4.0 against 19-11**

service-oriented communication.

<span id="page-42-5"></span>**3.12 Change History for AUTOSAR R19-11 against R20-11**

Software Clusters binary object

[\[RS\\_SYST\\_00060\]](#page-35-3) The System Template shall support the modeling of Software Clusters

**Table 3.11: Added Traceables in R20-11**

43 of 43 Document ID 213: AUTOSAR\_RS\_SystemTemplate

**Table 3.10: Added Traceables in 19-11**

The System Template shall support the translation between signal-based and

The System Template shall provide means to describe the interface of the

The System Template shall support the modeling of Software Cluster Re-

none

none

none

none

none