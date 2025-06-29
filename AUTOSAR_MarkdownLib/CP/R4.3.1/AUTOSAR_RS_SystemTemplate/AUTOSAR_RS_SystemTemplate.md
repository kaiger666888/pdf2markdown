**Document Title** Requirements on System

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 213

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 36

Template

**Document Change History**

editorial changes;

• Added requirements [\[RS\\_SYST\\_00049\]](#page-28-0), [\[RS\\_SYST\\_00050\]](#page-28-1), [\[RS\\_SYST\\_00051\]](#page-29-0), [\[RS\\_SYST\\_00052\]](#page-24-0), [\[RS\\_SYST\\_00053\]](#page-29-1), [\[RS\\_SYST\\_00054\]](#page-30-0), [\[RS\\_SYST\\_00055\]](#page-30-1), [\[RS\\_SYST\\_00056\]](#page-30-2)

Layout update.

— AUTOSAR CONFIDENTIAL —

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Document ID 213: AUTOSAR\_RS\_SystemTemplate

• Added requirements [\[RS\\_SYST\\_00043\]](#page-26-0), [\[RS\\_SYST\\_00044\]](#page-26-1), [\[RS\\_SYST\\_00045\]](#page-27-0), [\[RS\\_SYST\\_00046\]](#page-27-1), [\[RS\\_SYST\\_00047\]](#page-27-2), [\[RS\\_SYST\\_00048\]](#page-28-2)

• Added requirement [\[RS\\_SYST\\_00042\]](#page-26-2)

• Added requirements [\[RS\\_SYST\\_00027\]](#page-20-0), [\[RS\\_SYST\\_00028\]](#page-20-1), [\[RS\\_SYST\\_00029\]](#page-20-2), [\[RS\\_SYST\\_00030\]](#page-21-0), [\[RS\\_SYST\\_00031\]](#page-21-1), [\[RS\\_SYST\\_00037\]](#page-23-0), [\[RS\\_SYST\\_00038\]](#page-24-1), [\[RS\\_SYST\\_00039\]](#page-24-2), [\[RS\\_SYST\\_00041\]](#page-25-0)

• Refined requirement SYSCT0004 with SYSCT32, SYSCT33,

SYSCT34, SYSCT35, SYSCT36 • Refined requirement SYSCT0005 with [\[RS\\_SYST\\_00037\]](#page-23-0) and

[\[RS\\_SYST\\_00040\]](#page-25-1) • Refined requirement [\[RS\\_SYST\\_00007\]](#page-13-0), [\[RS\\_SYST\\_00001\]](#page-12-0), [\[RS\\_SYST\\_00035\]](#page-23-1) • Legal disclaimer revised

• Added requirements

to "postponed"

extended

— AUTOSAR CONFIDENTIAL —

[\[RS\\_SYST\\_00025\]](#page-19-0) and [\[RS\\_SYST\\_00026\]](#page-19-1)

• Document meta information

• Small layout adaptations made

• Set requirement [\[RS\\_SYST\\_00023\]](#page-18-0)

Document ID 213: AUTOSAR\_RS\_SystemTemplate

Administration Legal disclaimer revised

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 36

Administration

Administration

Administration

Administration

Release as a separate Document. The

Specification of System Template V1.0.0 has been split into independent

documents for Release 2.1 • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

Initial release as part of the

V1.0.0

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

Specification of System Template

2006-11-28 2.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 36

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 36

writing from the publisher.

[1 Scope of this document](#page-8-0) 9

[2 Requirements](#page-12-1) 13

[1.1 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Requirements Tracing](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Category: Main Requirements](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Compatibility between the AUTOSAR Templates](#page-12-3) . . . . . . . 13 [2.2 Category: System Template Requirements](#page-12-4) . . . . . . . . . . . . . . . . 13 [2.2.1 Legacy systems](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.2 Basic Software and RTE Resources](#page-13-1) . . . . . . . . . . . . . . 14 [2.2.3 Iterative Development](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.4 Mapping of Software Components to ECUs](#page-13-3) . . . . . . . . . . 14 [2.2.5 Mapping of Software Components to ECUs: Clustering](#page-14-0) . . . 15 [2.2.6 Mapping of Software Components to ECUs: Separation](#page-14-1) . . . 15 [2.2.7 Topology Description](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.8 Data Segmentation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.9 Bus bandwidth](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.10 Dedicated physical connections](#page-16-0) . . . . . . . . . . . . . . . . 17 [2.2.11 Mapping of signals to the same physical line](#page-16-1) . . . . . . . . . 17 [2.2.12 Mapping of signals to different physical lines](#page-16-2) . . . . . . . . . 17 [2.2.13 Mapping of signals to a specific physical line](#page-17-0) . . . . . . . . . 18 [2.2.14 Exclusion of signals from a specific physical line](#page-17-1) . . . . . . . 18 [2.2.15 ECU Communication via CAN](#page-17-2) . . . . . . . . . . . . . . . . . 18 [2.2.16 ECU Communication via LIN](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [2.2.17 ECU Communication via MOST](#page-18-2) . . . . . . . . . . . . . . . . 19 [2.2.18 ECU Communication via FlexRay](#page-18-3) . . . . . . . . . . . . . . . 19

[2.2.19 Derivation of COM Stack Configuration Parameters from the](#page-19-2)

— AUTOSAR CONFIDENTIAL —

[2.2.20 ASAM FIBEX compatibility](#page-19-3) . . . . . . . . . . . . . . . . . . . 20 [2.2.21 ECU Extract generation rules](#page-20-3) . . . . . . . . . . . . . . . . . . 21 [2.2.22 IPdu End-to-End Communication Protection support](#page-20-4) . . . . . 21 [2.2.23 Dynamic length signals](#page-20-5) . . . . . . . . . . . . . . . . . . . . . 21 [2.2.24 Dynamic length IPdus](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.25 Distribution of Application and Vehicle Mode Requests](#page-21-3) . . . 22 [2.2.26 Topology variants](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.27 Software-to-ECU mapping variants](#page-22-0) . . . . . . . . . . . . . . 23 [2.2.28 Timing Variants](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.29 Data mapping variants](#page-23-2) . . . . . . . . . . . . . . . . . . . . . 24 [2.2.30 Communication variants](#page-23-3) . . . . . . . . . . . . . . . . . . . . . 24 [2.2.31 Timing properties](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.32 Support of SAE J1939 Protocol Features](#page-24-3) . . . . . . . . . . . 25 [2.2.33 ECU Communication via Ethernet](#page-24-4) . . . . . . . . . . . . . . . 25 [2.2.34 Timing constraints](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [2.2.35 Variants in ECU Extract](#page-25-3) . . . . . . . . . . . . . . . . . . . . . 26

[System Template](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20

Document ID 213: AUTOSAR\_RS\_SystemTemplate

**Table of Contents**

5 of 36

[2.2.36 Support for Partial Networking](#page-26-3) . . . . . . . . . . . . . . . . . 27 [2.2.37 Communication via Complex Drivers](#page-26-4) . . . . . . . . . . . . . . 27 [2.2.38 Description of custom bus systems](#page-26-5) . . . . . . . . . . . . . . 27 [2.2.39 Co-existing System artifacts in the same model](#page-27-3) . . . . . . . . 28 [2.2.40 Different views on the system's SWC-structure](#page-27-4) . . . . . . . . 28 [2.2.41 Network and physical representation on signal level](#page-27-5) . . . . . 28 [2.2.42 CAN with Flexible Data-Rate](#page-28-3) . . . . . . . . . . . . . . . . . . 29 [2.2.43 Support of Efficient COM for large data configuration](#page-28-4) . . . . 29 [2.2.44 Data transformation of inter-ECU communication](#page-28-5) . . . . . . . 29 [2.2.45 Support of COM Based Data Transformation](#page-29-2) . . . . . . . . . 30 [2.2.46 Naming conventions](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.47 Support of Secured Pdus](#page-30-3) . . . . . . . . . . . . . . . . . . . . 31 [2.2.48 Support of Container Pdus](#page-30-4) . . . . . . . . . . . . . . . . . . . 31 [2.2.49 E2E-protected communication](#page-30-5) . . . . . . . . . . . . . . . . . 31

[3 Change History](#page-31-0) 32

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

6 of 36

[3.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-31-1) . . . . . . . . . . . . 32 [3.1.1 Removed SRS Items](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.2 Changed SRS Items](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.3 Added SRS Items](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-32-0) . . . . . . . . . . . . 33 [3.2.1 Removed SRS Items](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [3.2.2 Changed SRS Items](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [3.2.3 Added SRS Items](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-32-4) . . . . . . . . . . . . 33 [3.3.1 Removed SRS Items](#page-32-5) . . . . . . . . . . . . . . . . . . . . . . 33 [3.3.2 Changed SRS Items](#page-32-6) . . . . . . . . . . . . . . . . . . . . . . . 33 [3.3.3 Added SRS Items](#page-32-7) . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-32-8) . . . . . . . . . . . . 33 [3.4.1 Removed SRS Items](#page-32-9) . . . . . . . . . . . . . . . . . . . . . . 33 [3.4.2 Changed SRS Items](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [3.4.3 Added SRS Items](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.4.4 Added SRS Items](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.5 Change History for AUTOSAR 4.1.1 against 4.1.2](#page-33-3) . . . . . . . . . . . . 34 [3.5.1 Removed SRS Items](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . 34 [3.5.2 Changed SRS Items](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . 34 [3.5.3 Added SRS Items](#page-33-6) . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.6 Change History for AUTOSAR 4.1.2 against 4.2.1](#page-33-7) . . . . . . . . . . . . 34 [3.6.1 Removed SRS Items](#page-33-8) . . . . . . . . . . . . . . . . . . . . . . 34 [3.6.2 Changed SRS Items](#page-33-9) . . . . . . . . . . . . . . . . . . . . . . . 34 [3.6.3 Added SRS Items](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.7 Change History for AUTOSAR 4.2.1 against 4.2.2](#page-34-1) . . . . . . . . . . . . 35 [3.7.1 Removed SRS Items](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . 35 [3.7.2 Changed SRS Items](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . 35 [3.7.3 Added SRS Items](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.8 Change History for AUTOSAR 4.2.2 against 4.3.0](#page-34-5) . . . . . . . . . . . . 35

[3.8.1 Added Traceables in 4.3.0](#page-34-6) . . . . . . . . . . . . . . . . . . . . 35 [3.8.2 Changed Traceables in 4.3.0](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [3.8.3 Deleted Traceables in 4.3.0](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [3.9 Change History for AUTOSAR 4.3.0 against 4.3.1](#page-35-2) . . . . . . . . . . . . 36 [3.9.1 Added Traceables in 4.3.1](#page-35-3) . . . . . . . . . . . . . . . . . . . . 36 [3.9.2 Changed Traceables in 4.3.1](#page-35-4) . . . . . . . . . . . . . . . . . . 36 [3.9.3 Deleted Traceables in 4.3.1](#page-35-5) . . . . . . . . . . . . . . . . . . . 36

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

7 of 36

**Bibliography**

<span id="page-7-0"></span>[1] System Template

<span id="page-7-2"></span>[3] Main Requirements

8 of 36

<span id="page-7-1"></span>[2] Standardization Template

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_Features

AUTOSAR\_TPS\_SystemTemplate

<span id="page-7-3"></span>[4] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-8-0"></span>**1 Scope of this document**

or channel.

9 of 36

The System Template covers the following areas:

the exchange of frames with certain properties.

ware components onto signals and frames.

This document collects the requirements on the System Template (SYS-T). The main goal of the System Template is the definition of a relationship between the pure Software View on the System and a Physical System Architecture with networked ECUs.

• System topology: In the system topology the logical layout of the system is described. This means it is documented which ECU is connected to which cluster

• Communication properties: The central purpose of a communication system is

• Mapping: The mapping covers the distribution of software components to ECUs as well as the mapping of data elements that are to be exchanged between soft-

The requirements collected in this document will be satisfied by the System Template specification [\[1\]](#page-7-0). This document implements most of the requirements stated here.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-9-0"></span>**1.1 Document Conventions**

([\[2\]](#page-7-1)).

10 of 36

Traceability ([\[2\]](#page-7-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-10-0"></span>**1.2 Requirements Tracing**

fulfillments of these.

The following table references the requirements specified in [\[3\]](#page-7-2) and [\[4\]](#page-7-3) and links to the

**Requirement Description Satisfied by**

transparent to the Software Components

protect safety-related data communication against

transmission and reception of communication data

independent functionality from bus dependent

of signals into transferrable protocol data units

on user request, time based, and requested via

aggregate multiple PDUs to one PDU dynamically

<span id="page-10-6"></span>**[RS\_BRF\_01776]** AUTOSAR communication shall support Ethernet [\[RS\\_SYST\\_00052\]](#page-24-0)

interface for communication between Applications

— AUTOSAR CONFIDENTIAL —

communication mechanisms for applications

<span id="page-10-19"></span>**[RS\_BRF\_00110]** AUTOSAR shall offer safety mechanisms to

communication errors

<span id="page-10-7"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall define

functionality

symbols

<span id="page-10-13"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public

<span id="page-10-14"></span>**[RS\_BRF\_01028]** AUTOSAR shall provide naming conventions for symbols in its documentation

<span id="page-10-10"></span>**[RS\_BRF\_01316]** AUTOSAR RTE shall support data transformation

<span id="page-10-8"></span>**[RS\_BRF\_01552]** AUTOSAR communication shall separate bus

<span id="page-10-11"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

<span id="page-10-12"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer data transfer

<span id="page-10-16"></span>**[RS\_BRF\_02036]** AUTOSAR shall support Message Data Freshness

<span id="page-10-4"></span>**[RS\_MAIN\_00010]** AUTOSAR shall support the development of safety

<span id="page-10-2"></span>**[RS\_MAIN\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-10-5"></span>**[RS\_MAIN\_00060]** AUTOSAR shall provide a standardized software

<span id="page-10-1"></span>**[RS\_MAIN\_00100]** AUTOSAR shall provide standardized Basic

<span id="page-10-3"></span>**[RS\_MAIN\_00140]** AUTOSAR shall provide network independent

Software

11 of 36

<span id="page-10-17"></span>**[RS\_BRF\_02037]** AUTOSAR shall support Message Data Integrity

<span id="page-10-20"></span>**[RS\_BRF\_02104]** AUTOSAR shall provide end-to-end protection algorithms as a library

fixed size and dynamic size signals

<span id="page-10-9"></span>**[RS\_BRF\_01568]** AUTOSAR communication stack shall support

the underlying bus

<span id="page-10-15"></span>**[RS\_BRF\_02035]** AUTOSAR shall support Message Data Authentication

Verification

Verification

related systems.

<span id="page-10-18"></span>**[RS\_BRF\_01716]** AUTOSAR communication shall support to

AUTOSAR CP Release 4.3.1

[\[RS\\_SYST\\_00056\]](#page-30-2)

[\[RS\\_SYST\\_00053\]](#page-29-1)

[\[RS\\_SYST\\_00053\]](#page-29-1)

[\[RS\\_SYST\\_00050\]](#page-28-1) [\[RS\\_SYST\\_00051\]](#page-29-0)

[\[RS\\_SYST\\_00049\]](#page-28-0) [\[RS\\_SYST\\_00051\]](#page-29-0)

[\[RS\\_SYST\\_00049\]](#page-28-0)

[\[RS\\_SYST\\_00051\]](#page-29-0)

[\[RS\\_SYST\\_00049\]](#page-28-0)

[\[RS\\_SYST\\_00051\]](#page-29-0)

[\[RS\\_SYST\\_00055\]](#page-30-1)

[\[RS\\_SYST\\_00054\]](#page-30-0)

[\[RS\\_SYST\\_00054\]](#page-30-0)

[\[RS\\_SYST\\_00054\]](#page-30-0)

[\[RS\\_SYST\\_00056\]](#page-30-2)

[\[RS\\_SYST\\_00028\]](#page-20-1)

[\[RS\\_SYST\\_00003\]](#page-13-4) [\[RS\\_SYST\\_00008\]](#page-14-2) [\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-3) [\[RS\\_SYST\\_00017\]](#page-16-4) [\[RS\\_SYST\\_00018\]](#page-16-5) [\[RS\\_SYST\\_00019\]](#page-17-3) [\[RS\\_SYST\\_00020\]](#page-17-4)

[\[RS\\_SYST\\_00031\]](#page-21-1)

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00025\]](#page-19-0)

[\[RS\\_SYST\\_00014\]](#page-15-3)

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-11-3"></span>**[RS\_MAIN\_00150]** AUTOSAR shall support the deployment and

<span id="page-11-1"></span>**[RS\_MAIN\_00190]** AUTOSAR shall support interoperability with

<span id="page-11-5"></span>**[RS\_MAIN\_00230]** AUTOSAR shall support network topologies including gateways

development

12 of 36

<span id="page-11-0"></span>**[RS\_MAIN\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-11-4"></span>**[RS\_MAIN\_00320]** AUTOSAR shall provide formats to specify system

<span id="page-11-8"></span>**[RS\_MAIN\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-11-6"></span>**[RS\_MAIN\_00430]** AUTOSAR shall support established automotive communication standards

reallocation of AUTOSAR Application Software

non-AUTOSAR software on the same ECU

support work-share in large inter and intra

<span id="page-11-2"></span>**[RS\_MAIN\_00210]** No description [\[RS\\_SYST\\_00001\]](#page-12-0)

<span id="page-11-7"></span>**[RS\_MAIN\_00360]** AUTOSAR shall support variant management [\[RS\\_SYST\\_00032\]](#page-21-5)

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

[\[RS\\_SYST\\_00002\]](#page-13-5) [\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00008\]](#page-14-2) [\[RS\\_SYST\\_00009\]](#page-14-3) [\[RS\\_SYST\\_00016\]](#page-16-3) [\[RS\\_SYST\\_00017\]](#page-16-4) [\[RS\\_SYST\\_00018\]](#page-16-5) [\[RS\\_SYST\\_00019\]](#page-17-3) [\[RS\\_SYST\\_00020\]](#page-17-4)

[\[RS\\_SYST\\_00001\]](#page-12-0)

[\[RS\\_SYST\\_00015\]](#page-15-4) [\[RS\\_SYST\\_00043\]](#page-26-0)

[\[RS\\_SYST\\_00013\]](#page-15-5) [\[RS\\_SYST\\_00044\]](#page-26-1)

[\[RS\\_SYST\\_00006\]](#page-12-6)

[\[RS\\_SYST\\_00007\]](#page-13-0) [\[RS\\_SYST\\_00013\]](#page-15-5)

[\[RS\\_SYST\\_00037\]](#page-23-0) [\[RS\\_SYST\\_00040\]](#page-25-1)

[\[RS\\_SYST\\_00033\]](#page-22-2) [\[RS\\_SYST\\_00034\]](#page-22-3) [\[RS\\_SYST\\_00035\]](#page-23-1) [\[RS\\_SYST\\_00036\]](#page-23-5) [\[RS\\_SYST\\_00041\]](#page-25-0)

[\[RS\\_SYST\\_00015\]](#page-15-4) [\[RS\\_SYST\\_00021\]](#page-17-5) [\[RS\\_SYST\\_00022\]](#page-18-4) [\[RS\\_SYST\\_00023\]](#page-18-0) [\[RS\\_SYST\\_00024\]](#page-18-5) [\[RS\\_SYST\\_00025\]](#page-19-0) [\[RS\\_SYST\\_00029\]](#page-20-2) [\[RS\\_SYST\\_00030\]](#page-21-0) [\[RS\\_SYST\\_00038\]](#page-24-1) [\[RS\\_SYST\\_00039\]](#page-24-2) [\[RS\\_SYST\\_00052\]](#page-24-0)

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-12-1"></span>**2 Requirements**

*Type:* valid

*Dependencies:* None identified.

chain.

*Description:*

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00300\)](#page-11-0)*

<span id="page-12-5"></span>**2.2.1 Legacy systems**

*Type:* valid

*Dependencies:* None identified.

*Rationale:*

*Use Case:*

*Supporting*

13 of 36

*Material:* –

<span id="page-12-2"></span>**2.1 Category: Main Requirements**

<span id="page-12-3"></span>**2.1.1 Compatibility between the AUTOSAR Templates**

<span id="page-12-4"></span>**2.2 Category: System Template Requirements**

treated by System Template.

must be ensured.

components.

c*[\(RS\\_MAIN\\_00190,](#page-11-1) [RS\\_MAIN\\_00210\)](#page-11-2)*

<span id="page-12-0"></span>**[RS\_SYST\_00001] Mixed Systems (AUTOSAR/NON-AUTOSAR)** d

*Description:* System constraints, which arise through usage of mixed systems, must be

together on the same system ("mixed" systems).

The transition between non-AUTOSAR systems to full-AUTOSAR systems can only be achieved gradually. Furthermore, interoperability with legacy solutions

Thus, it must be possible to have AUTOSAR and non-AUTOSAR ECUs

Gradual AUTOSAR introduction into an existing architecture e.g. it shall be

Document ID 213: AUTOSAR\_RS\_SystemTemplate

possible to handle signals not originating from AUTOSAR software

— AUTOSAR CONFIDENTIAL —

<span id="page-12-6"></span>**[RS\_SYST\_00006] Compatibility between the AUTOSAR Templates** d

references to elements of another AUTOSAR template. *Rationale:* Ensuring coherence and interoperability between AUTOSAR templates.

The compatibility between the AUTOSAR Templates must be guaranteed. In this context, compatibility means that each AUTOSAR template can have

Development of an in-vehicle electronic architecture (software modelling, hardware modelling and mapping constraint modelling) using the same tool

<span id="page-13-1"></span>**2.2.2 Basic Software and RTE Resources**

RTE.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00100\)](#page-10-1)*

<span id="page-13-4"></span>**[RS\_SYST\_00003] Iterative Development** d

*Dependencies:* None identified.

<span id="page-13-2"></span>**2.2.3 Iterative Development**

*Dependencies:* None identified.

*Type:* valid

*Type:* valid

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00030\)](#page-10-2)*

*Type:* valid

*Rationale:* –

*Dependencies:* None identified.

*Description:*

*Use Case:*

14 of 36

*Material:* –

<span id="page-13-5"></span>**[RS\_SYST\_00002] Basic Software Resources and RTE Resources** d

and features on a small ECU.

next system generation steps.

<span id="page-13-3"></span>**2.2.4 Mapping of Software Components to ECUs**

<span id="page-13-0"></span>**[RS\_SYST\_00007] Mapping of Software Components to ECUs** d

constraint for the real mapping process.

units residing in one ECU shall also be possible.

— AUTOSAR CONFIDENTIAL —

*Description:* The System Template has to cover resource requests of the basic SW and the

time, etc.). Such limitations act as constraints during the mapping process.

During the development of an AUTOSAR system, solutions found in former steps of the system design process are themselves system constraints for the

If new functionalities are added to a vehicle project in a late development phase, the current mapping become itself a constraint for the mapping of the

The System Template has to describe the mapping of software components to ECUs. An optional mapping of software components to individual processing

For safety reasons (or simply due to the experience) some specific Software Components can run only on some specific ECUs. Such "pre-mapping" is a

Document ID 213: AUTOSAR\_RS\_SystemTemplate

new SW components associated with such new functionalities.

*Rationale:* Resources of an ECU are, by their own definition, limited (RAM, ROM, CPU

*Use Case:* Taking into account memory limitations when allocating AUTOSAR services

*Description:* The System Template has to support an iterative system development.

*Supporting*

*Material:* –

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

*Material:* –

*Type:* valid

*Description:*

*Use Case:*

*Supporting*

15 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00320,](#page-11-4) [RS\\_MAIN\\_00150\)](#page-11-3)*

<span id="page-14-2"></span>**[RS\_SYST\_00008] SWC Cluster** d

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00030,](#page-10-2) [RS\\_MAIN\\_00150\)](#page-11-3)*

<span id="page-14-3"></span>**[RS\_SYST\_00009] SWC Separation** d

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00030,](#page-10-2) [RS\\_MAIN\\_00150\)](#page-11-3)*

<span id="page-14-0"></span>**2.2.5 Mapping of Software Components to ECUs: Clustering**

together onto the same ECU.

or very strict timing requirements.

<span id="page-14-1"></span>**2.2.6 Mapping of Software Components to ECUs: Separation**

cannot be on the same ECU. *Rationale:* To enhance the independence of redundant SWC.

The System Constraint Description has to cover the clustering of SW Components. SW Component Clustering means that two SW Components

The System Constraint Description has to cover the separation of SW Components. SW Component Separation means that two SW Components

(of course, redundancy does not always imply SWC separation).

— AUTOSAR CONFIDENTIAL —

Two redundant Software Components, implementing safety critical functions, will not be mapped together on the same ECU because of safety requirements

Document ID 213: AUTOSAR\_RS\_SystemTemplate

Due to performance requirements, to safe communication requirements or simply to experience, some communication paths must be prevented to be mapped onto an external bus. Involved SW Components shall then be mapped

cannot be divided and must be mapped to the same ECU.

*Use Case:* Safe communication, which may not be carried out over a communication bus,

<span id="page-15-0"></span>**2.2.7 Topology Description**

<span id="page-15-5"></span>**[RS\_SYST\_00013] Topology** d

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00320,](#page-11-4) [RS\\_MAIN\\_00230\)](#page-11-5)*

<span id="page-15-3"></span>**[RS\_SYST\_00014] Data Segmentation** d

size.

<span id="page-15-4"></span>**[RS\_SYST\_00015] Bus bandwidth** d

*Dependencies:* None identified.

*Description:* The System Template has to describe the topology of an EE System. *Rationale:* The available communication paths limit the possible distributions of SW

*Use Case:* Mapping of SW Components being tightly linked from a functional point of view:

*Description:* The System Template must provide information, which can be used for the segmenting of (application) data to more than 1 frame.

*Use Case:* Transmission of diagnostic data, often longer than bus specific maximum frame

*Description:* The System Template shall support bandwidth calculation as a constraint for

*Rationale:* Bandwidth is a limited resource, acting as a constraint during the definition of

— AUTOSAR CONFIDENTIAL —

When defining the Communication Matrix for mixed systems (AUTOSAR and non-AUTOSAR ECUs), only one part of the Communication Matrix is freely configurable using the AUTOSAR process. That means that the available bandwidth for the AUTOSAR system generator is limited by the non-AUTOSAR

Document ID 213: AUTOSAR\_RS\_SystemTemplate

the definition of the Communication Matrix.

the Communication Matrix.

part of the Communication Matrix.

*Rationale:* Data length limitations of the underlying bus technology.

the topology must then be known in order to avoid too long data paths.

Components to some ECUs.

*Type:* valid

*Supporting*

*Supporting*

*Use Case:*

*Supporting*

16 of 36

*Material:* –

*Material:* –

c*[\(RS\\_MAIN\\_00140\)](#page-10-3)*

<span id="page-15-2"></span>**2.2.9 Bus bandwidth**

*Type:* valid

*Material:* –

<span id="page-15-1"></span>**2.2.8 Data Segmentation**

*Dependencies:* None identified.

*Type:* valid

The System Constraint Description shall be able to describe that a signal has to be sent over a dedicated wire, which is only used by two SW-Components

c*[\(RS\\_MAIN\\_00210,](#page-11-2) [RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00030\)](#page-10-2)*

*Description:*

*Supporting*

*Material:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Material:* –

*Type:* valid

*Dependencies:* None identified.

*Supporting*

17 of 36

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00030\)](#page-10-2)*

<span id="page-16-0"></span>**2.2.10 Dedicated physical connections**

<span id="page-16-3"></span>**[RS\_SYST\_00016] Dedicated physical connections** d

(sender and receiver).

*Use Case:* Communication with the airbag module.

<span id="page-16-1"></span>**2.2.11 Mapping of signals to the same physical line**

<span id="page-16-2"></span>**2.2.12 Mapping of signals to different physical lines**

detection and fault handling).

<span id="page-16-5"></span>**[RS\_SYST\_00018] Mapping of signals to different physical lines** d

*Description:* The System Constraint Description shall be able to describe, if needed, that signals between ECUs are sent via different physical lines. *Rationale:* To support hardware and information redundancy (as a mean to support fault

*Use Case:* A mean to guarantee the transmission of very safety critical data, is to force the sending of redundant copies onto different physical lines.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* This technique is commonly used in current safety concepts.

<span id="page-16-4"></span>**[RS\_SYST\_00017] Mapping of signals to the same physical line** d

*Description:* The System Constraint Description shall be able to describe that a group of signals has to be sent via the same physical line.

*Supporting*

*Supporting*

*Supporting*

18 of 36

*Material:* –

*Type:* valid

*Material:* –

*Type:* valid

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00030\)](#page-10-2)*

<span id="page-17-2"></span>**2.2.15 ECU Communication via CAN**

*Material:* –

*Type:* valid

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00030\)](#page-10-2)*

requirements.

c*[\(RS\\_MAIN\\_00150,](#page-11-3) [RS\\_MAIN\\_00030\)](#page-10-2)*

<span id="page-17-0"></span>**2.2.13 Mapping of signals to a specific physical line**

<span id="page-17-3"></span>**[RS\_SYST\_00019] Mapping of signals to a specific physical line** d

to be mapped to a specific physical line.

performance and/or safety needs.

<span id="page-17-1"></span>**2.2.14 Exclusion of signals from a specific physical line**

their timing requirements.

<span id="page-17-5"></span>**[RS\_SYST\_00021] ECU Communication via CAN** d

*Rationale:* CAN is widely used in the automotive systems.

<span id="page-17-4"></span>**[RS\_SYST\_00020] Exclusion of signals from a specific physical line** d

not to be mapped to a specific physical line.

*Description:* The System Constraint Description shall be able to describe that signals have

*Use Case:* Most of power train signals cannot be mapped to a low speed CAN bus, due to

*Description:* The System Template has to cover the system communication via CAN Bus.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of some specific signals.

*Description:* The System Constraint Description shall be able to describe that signals have

*Rationale:* Some signals have to be mapped to specific physical lines due to e.g. special

*Use Case:* Powertrain signals have to be mapped to a high-speed bus, due to their timing

*Dependencies:* None identified.

<span id="page-18-1"></span>**2.2.16 ECU Communication via LIN**

<span id="page-18-4"></span>**[RS\_SYST\_00022] ECU Communication via LIN** d

*Rationale:* LIN is widely used in the automotive systems.

<span id="page-18-0"></span>**[RS\_SYST\_00023] ECU Communication via MOST** d

automotive industry.

*Supporting*

*Supporting*

*Supporting*

19 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Dependencies:* None identified.

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Dependencies:* None identified.

*Dependencies:* None identified.

<span id="page-18-2"></span>**2.2.17 ECU Communication via MOST**

<span id="page-18-3"></span>**2.2.18 ECU Communication via FlexRay**

<span id="page-18-5"></span>**[RS\_SYST\_00024] ECU Communication via FlexRay** d

automotive industry.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via LIN.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via MOST. *Rationale:* MOST is going to become a standard communication protocol in the

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via FlexRay. *Rationale:* FlexRay is going to become a standard communication protocol in the

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-19-2"></span>**2.2.19 Derivation of COM Stack Configuration Parameters from the System**

<span id="page-19-0"></span>**[RS\_SYST\_00025] Derivation of COM Stack Configuration Parameters from the**

*Rationale:* All ECUs connected in one communication cluster needs to be configured

of the System Template.

*Use Case:* Generate Base ECU Configuration from ECU Extract

the ASAM FIBEX Standard.

with the FIBEX Standard.

*Rationale:* The System Template will benefit from FIBEX as an established proven

*Use Case:* Facilitate the adoption of the System Template into existing tools which deal

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

consistently.

*Dependencies:* None identified.

c*[\(RS\\_MAIN\\_00430,](#page-11-6) [RS\\_MAIN\\_00100\)](#page-10-1)*

<span id="page-19-3"></span>**2.2.20 ASAM FIBEX compatibility**

<span id="page-19-1"></span>**[RS\_SYST\_00026] Fibex compatibility** d

standard.

*Dependencies:* None identified.

*Material:* ASAM FIBEX

The System Template shall enable the configuration of the Com Stack of the ECU. It handles those parameters that are necessary to describe the inter-ECU communication. Configuration parameters local to an ECU are not in the scope

Whenever there is a considerable overlap between the System Template and the ASAM FIBEX Standard, the System Template shall adopt the structures of

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

**System Template** d

*Description:*

*Supporting*

*Material:* –

*Type:* valid

*Description:*

*Supporting*

c*()*

20 of 36

*Type:* valid

**Template**

The ECU Extract is derived from a System Description. The specification for generating the ECU Extract shall be detailed enough to enable semantically

<span id="page-20-3"></span>**2.2.21 ECU Extract generation rules**

*Type:* valid

*Dependencies:* None identified.

*Description:*

*Supporting*

*Supporting*

c*()*

*Material:* –

*Type:* valid

*Material:* –

c*[\(RS\\_MAIN\\_00010\)](#page-10-4)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Description:*

*Supporting*

21 of 36

*Dependencies:* None identified.

<span id="page-20-5"></span>**2.2.23 Dynamic length signals**

*Dependencies:* None identified.

*Material:* OSEK COM

<span id="page-20-2"></span>**[RS\_SYST\_00029] Dynamic length signals** d

length signals.

*Rationale:* Dynamic length signals can change size during run time.

<span id="page-20-0"></span>**[RS\_SYST\_00027] ECU Extract generation rules** d

unambiguous generation of this artifact.

*Use Case:* Generate Base ECU Configuration from ECU Extract

<span id="page-20-4"></span>**2.2.22 IPdu End-to-End Communication Protection support**

*Rationale:* Protect communication between COM modules.

*Rationale:* Tool interoperability requires unambiguous description of the ECU Extract.

<span id="page-20-1"></span>**[RS\_SYST\_00028] IPdu End-to-End Communication Protection support** d

*Description:* The System Template shall enable to select E2E protection settings for IPdus.

*Use Case:* Transmission of safety-related data on a single channel without redundancy.

The System Template shall support a definition of dynamic length signals.

— AUTOSAR CONFIDENTIAL —

A Signal shall have either a static length or its length should vary up to some statically defined maximum. Signals with a maximum length are called dynamic

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-21-2"></span>**2.2.24 Dynamic length IPdus**

*Dependencies:* [\[RS\\_SYST\\_00029\]](#page-20-2)

*Material:* OSEK COM

*Type:* valid

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

22 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00060\)](#page-10-5)*

<span id="page-21-4"></span>**2.2.26 Topology variants**

*Dependencies:* None identified.

*Type:* valid

<span id="page-21-5"></span>**[RS\_SYST\_00032] Topology variants** d

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Dependencies:* None identified.

<span id="page-21-0"></span>**[RS\_SYST\_00030] Dynamic length IPdus** d

length signals.

Interaction Layer.

*Rationale:* Dynamic length IPdus can change size during run time.

<span id="page-21-3"></span>**2.2.25 Distribution of Application and Vehicle Mode Requests**

mode requests to all affected ECUs.

BSW Mode of a communication network.

decides upon a resulting mode.

<span id="page-21-1"></span>**[RS\_SYST\_00031] Distribution of Application and Vehicle Mode Requests** d

*Description:* The System Template shall support the distribution of application and vehicle

*Description:* The System Template shall provide the means to describe topology variants with optional/alternative ECUs and communication clusters.

common core topology with only a few varying topology nodes.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Rationale:* In a product line approach different product variants can be realized by a

*Description:* The System Template shall support a definition of IPdus that contain dynamic

The Network Layer and the Data Link Layer are capable of transmitting and receiving both fixed and dynamic-length I-Pdus as determined by the

A Mode Requester is an entity that requests modes from a Mode Manager by sending some data via a port with a Mode Request interface. The Mode Manager receives the incoming information, arbitrates the requests and

Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the

In a product line two different product variants HIGH and LOW use the same common core topology with the difference, that the product variant HIGH

In order to reach different specific characteristics of the overall system for products within a product line a different mapping of software components is

In a product line two different product variants HIGH and LOW use the same common software architecture but define a different mapping to the network

The System Template shall provide the means to describe alternative timing properties (e.g. trigger type, period, priority) and timing constraints (e.g.

LOW with a period of 10ms for the variant HIGH and 20ms for the variant LOW.

Document ID 213: AUTOSAR\_RS\_SystemTemplate

requires an additional ECU.

<span id="page-22-2"></span>**[RS\_SYST\_00033] Software-to-ECU mapping variants** d

*Description:* The System Template shall provide the means to describe alternative mappings of software components to ECUs.

*Rationale:* Due to a different software-to-ECU mapping the timing properties and constraints for the transmission of signals can vary.

*Use Case:* A PDU is transmitted cyclically for two different product variants HIGH and

— AUTOSAR CONFIDENTIAL —

*Dependencies:* [\[RS\\_SYST\\_00007\]](#page-13-0),[\[RS\\_SYST\\_00008\]](#page-14-2),[\[RS\\_SYST\\_00009\]](#page-14-3),[\[RS\\_SYST\\_00013\]](#page-15-5)

<span id="page-22-0"></span>**2.2.27 Software-to-ECU mapping variants**

used.

topology.

<span id="page-22-3"></span>**[RS\_SYST\_00034] Timing Variants** d

*Dependencies:* None identified.

latency, age).

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

<span id="page-22-1"></span>**2.2.28 Timing Variants**

*Type:* valid

*Description:*

*Supporting*

23 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

*Type:* valid

<span id="page-23-2"></span>**2.2.29 Data mapping variants**

*Dependencies:* None identified.

<span id="page-23-3"></span>**2.2.30 Communication variants**

<span id="page-23-5"></span>**[RS\_SYST\_00036] Communication variants** d

type, data length).

*Dependencies:* [\[RS\\_SYST\\_00032\]](#page-21-5),[\[RS\\_SYST\\_00035\]](#page-23-1)

for the variant LOW.

prediction early in the process.

*Type:* valid

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

<span id="page-23-4"></span>**2.2.31 Timing properties**

*Dependencies:* None identified.

*Type:* valid

*Description:*

*Rationale:*

24 of 36

<span id="page-23-0"></span>**[RS\_SYST\_00037] Timing properties** d

<span id="page-23-1"></span>**[RS\_SYST\_00035] Data mapping variants** d

Variants.

*Description:* The System Template shall provide the means to describe data mapping

*Use Case:* A DataElement exists only in one product variant HIGH.

*Rationale:* Variants in the Software Component Description have an impact on the data mapping which is described in the System Template.

The System Template shall provide the means to describe communication

communication paths, and alternative signal and PDU properties (e.g. data

To optimize the communication matrix for different product variants which use the same network topology the description of communication variants in the

A signal is transmitted for two different product variants HIGH and LOW with the byte order LittleEndian for the variant HIGH and the byte order BidEndian

The System Template shall provide the means to describe the timing properties

Document ID 213: AUTOSAR\_RS\_SystemTemplate

of a system's dynamics, which are determined by the consumption of

The description of timing properties in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

computation, communication, and other hardware resources.

— AUTOSAR CONFIDENTIAL —

variants, such as alternative signal-to-PDU mappings, alternative

System Template is an essential prerequisite.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

*Description:* The System Template has to cover the system communication via SAE J1939. *Rationale:* SAE J1939 protocol is an industry standard that is used in automotive systems.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

*Description:* The System Template has to cover the system communication via Ethernet.

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

Ethernet Switch Configuration shall provide standardized artifacts to describe the structure of egress ports, port scheduling mechanisms as well as the forwarding process within the switch. Common parameters which can be written to a switch, e.g. during the initialization phase, need to be integrated in

Document ID 213: AUTOSAR\_RS\_SystemTemplate

The timing behavior of messages within the switch depends on the configuration of switches. Therefore, the switch behavior needs to be

— AUTOSAR CONFIDENTIAL —

*Rationale:* Ethernet is going to become a standard communication protocol in the

*Supporting*

*Supporting*

*Supporting*

*Description:*

*Rationale:*

25 of 36

*Dependencies:* –

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Material:* –

c*[\(RS\\_MAIN\\_00340\)](#page-11-8)*

*Type:* valid

*Material:* –

c*[\(RS\\_MAIN\\_00430\)](#page-11-6)*

*Type:* valid

*Dependencies:* None identified.

*Dependencies:* None identified.

<span id="page-24-4"></span>**2.2.33 ECU Communication via Ethernet**

<span id="page-24-2"></span>**[RS\_SYST\_00039] ECU Communication via Ethernet** d

automotive industry.

<span id="page-24-0"></span>**[RS\_SYST\_00052] Ethernet Switch Configuration** d

the system description.

described.

<span id="page-24-3"></span>**2.2.32 Support of SAE J1939 Protocol Features**

<span id="page-24-1"></span>**[RS\_SYST\_00038] Support of SAE J1939 Protocol Features** d

impacts, support for hardware dimensioning, system configuration optimization

*Use Case:* Provide the description of an Ethernet topology including the model for

The System Template shall provide the means to describe the timing

of computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

*Description:* The ECU Extract shall support variability of elements taken over or derived during the transformation from the System Description.

*Use Case:* Pdu Layout is postbuild configurable during the ECU Configuration, variability

— AUTOSAR CONFIDENTIAL —

Data mapping and communication variants (see [\[RS\\_SYST\\_00035\]](#page-23-1),

[\[RS\\_SYST\\_00036\]](#page-23-5)) may have to be preserved in artifacts, which are generated out of a System Description (e.g. ECU-Extract), if the binding time is at a later

Document ID 213: AUTOSAR\_RS\_SystemTemplate

constraints of a system's dynamics, which are determined by the consumption

impacts, support for hardware dimensioning, system configuration optimization

The description of timing constraints in the System Template is an essential prerequisite for the analysis and validation of a system's timing behavior or its

switches and their behavior.

prediction early in the process.

*Supporting*

*Material:* –

c*[\(RS\\_MAIN\\_00430,](#page-11-6) [RS\\_BRF\\_01776\)](#page-10-6)*

<span id="page-25-1"></span>**[RS\_SYST\_00040] Timing constraints** d

<span id="page-25-2"></span>**2.2.34 Timing constraints**

*Dependencies:* None identified.

<span id="page-25-3"></span>**2.2.35 Variants in ECU Extract**

*Dependencies:* None identified.

<span id="page-25-0"></span>**[RS\_SYST\_00041] Variants in ECU Extract** d

point in the process.

needs to be visible at build time.

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

26 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00360\)](#page-11-7)*

*Material:* –

c*[\(RS\\_MAIN\\_00340\)](#page-11-8)*

*Type:* valid

System Template shall support the definition of partial network clusters, the mapping of virtual function clusters to partial network clusters and the wakeup

*Rationale:* System Template shall contain all system relevant parameters required for the

*Use Case:* Describe the size and location of the system wide partial network cluster vector.

*Description:* System Template shall support the Pdu-based communication via Complex

*Rationale:* It shall be possible to describe the Complex Driver Pdus that are transmitted

*Description:* System Template shall support the integration of custom bus systems on the

*Rationale:* It shall be possible to describe the complete network topology of a vehicle with

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Use Case:* Alternative communication technologies (e.g. I2C, USB, serial line) are

*Use Case:* A new BSW module is used above the PduR, e.g a Diagnostic Service.

<span id="page-26-3"></span>**2.2.36 Support for Partial Networking**

*Type:* valid

*Dependencies:* None identified.

*Description:*

*Supporting*

*Supporting*

*Supporting*

27 of 36

*Material:* –

c*[\(RS\\_MAIN\\_00230\)](#page-11-5)*

*Material:* –

c*[\(RS\\_MAIN\\_00210\)](#page-11-2)*

*Type:* valid

*Dependencies:* None identified.

c*()*

*Material:* –

*Type:* valid

<span id="page-26-2"></span>**[RS\_SYST\_00042] Support for Partial Networking** d

<span id="page-26-4"></span>**2.2.37 Communication via Complex Drivers**

Drivers.

*Dependencies:* None identified.

over the network.

<span id="page-26-5"></span>**2.2.38 Description of custom bus systems**

topology level.

a System Description.

integrated as Complex Drivers

<span id="page-26-1"></span>**[RS\_SYST\_00044] Description of custom bus systems** d

information of individual ECUs.

<span id="page-26-0"></span>**[RS\_SYST\_00043] Communication via Complex Drivers** d

configuration of a partial network.

<span id="page-27-3"></span>**2.2.39 Co-existing System artifacts in the same model**

other in the same model.

update of the OEM.

<span id="page-27-4"></span>**2.2.40 Different views on the system's SWC-structure**

<span id="page-27-1"></span>**[RS\_SYST\_00046] Different views on the system's SWC-structure** d

of ECUs) and ECU-topological view

<span id="page-27-5"></span>**2.2.41 Network and physical representation on signal level**

<span id="page-27-2"></span>**[RS\_SYST\_00047] Network and physical representation on signal level** d

*Description:* The System Template shall provide means to describe the physical

representation and the network representation of signals.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

*Material:* [RS\_METH\_00078], [RS\_METH\_00079]

*Description:* The System Template shall provide means to describe the different views on the SWC-structure and the mapping between their elements.

*Use Case:* Different views on the SWC-structure at an OEM: Functional view (independent

*Type:* valid

*Rationale:* –

*Type:* valid

*Rationale:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Material:* –

*Supporting*

28 of 36

*Dependencies:* None identified.

*Supporting*

c*()*

*Dependencies:* None identified.

*Dependencies:* None identified.

*Material:* [RS\_METH\_00077]

*Description:*

*Use Case:*

*Supporting*

c*()*

<span id="page-27-0"></span>**[RS\_SYST\_00045] Co-existing System artifacts in the same model** d

The System Template shall provide means to describe different System Extracts, which can co exist with the complete system description and each

The OEM hands a system extract over to the supplier, as a formal

"requirement" specification. The supplier extends and refactors this system extract. In the next development cycle the OEM hands over an updated system extract to the supplier. The supplier updates his system extract according to the

c*()*

<span id="page-28-3"></span>**2.2.42 CAN with Flexible Data-Rate**

*Type:* valid

*Supporting*

*Rationale:*

*Dependencies:*

*Supporting*

29 of 36

*Material:* –

c*()*

*Material:* –

*Type:* valid

*Dependencies:* None identified.

<span id="page-28-2"></span>**[RS\_SYST\_00048] CAN with Flexible Data-Rate** d

than 8 byte.

*Description:* The System Template shall support the CAN FD protocol.

<span id="page-28-4"></span>**2.2.43 Support of Efficient COM for large data configuration**

Efficient COM for large data.

[RS\_BRF\_01616], [RS\_BRF\_01624]

prerequisites.

c*[\(RS\\_BRF\\_01544,](#page-10-7) [RS\\_BRF\\_01552,](#page-10-8) [RS\\_BRF\\_01568\)](#page-10-9)*

<span id="page-28-5"></span>**2.2.44 Data transformation of inter-ECU communication**

for inter-ECU communication.

<span id="page-28-1"></span>**[RS\_SYST\_00050] Data transformation of inter-ECU communication** d

*Description:* The System Template shall provide the means to describe data transformation

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-28-0"></span>**[RS\_SYST\_00049] Support of Efficient COM for large data configuration** d

*Description:* The System Template shall support the configuration of communication over

Efficient COM for large data provides a lean mechanism how the interaction of RTE with the Communication Stack is handled. There are however some prerequisites which need to be fulfilled if this interaction shall be done via Efficient COM for large data. The System Template shall define these

The following features are explicitly not supported by Efficient COM for large

data: [RS\_BRF\_01576], [RS\_BRF\_01600], [RS\_BRF\_01608],

*Use Case:* IPdus which only contain one signal and have no special transmission mode defined can be processed by Efficient COM for large data.

*Rationale:* CAN FD increases the bandwidth of a CAN network and allows payload larger

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture

If data of an inter-ECU communication shall be transformed, this has to be configured within the System to enable sending and receiving ECUs to execute

*Use Case:* Large composite data shall be mapped in one go to bus communication to

avoid the mapping of each atomic element of the composite data.

The System Template shall provide the means to define the usage of the uint8-array API to pass the serialized representation of a composite data to

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

Usage of transformer with COM based serialization and Com Interaction to enable the communication with ECUs running AUTOSAR R4.1 versions and

The System Template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations,

Document ID 213: AUTOSAR\_RS\_SystemTemplate

meta data and configuration symbols used in the document of a release

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

the data transformation.

<span id="page-29-2"></span>**2.2.45 Support of COM Based Data Transformation**

COM module.

earlier.

one entity to COM.

<span id="page-29-0"></span>**[RS\_SYST\_00051] Support of COM Based Data Transformation** d

c*[\(RS\\_BRF\\_01316,](#page-10-10) [RS\\_BRF\\_01544,](#page-10-7) [RS\\_BRF\\_01560,](#page-10-11) [RS\\_BRF\\_01592\)](#page-10-12)*

<span id="page-29-1"></span>**[RS\_SYST\_00053] The System Template shall provide the ability to define nam-**

Allow automatic processing of specification elements

— AUTOSAR CONFIDENTIAL —

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Dependencies:* –

*Material:* –

<span id="page-29-3"></span>**2.2.46 Naming conventions**

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

30 of 36

*Dependencies:* –

*Material:* –

**ing conventions for public symbols** d

c*[\(RS\\_BRF\\_01024,](#page-10-13) [RS\\_BRF\\_01028\)](#page-10-14)*

*Material:* –

c*[\(RS\\_BRF\\_01316\)](#page-10-10)*

*Dependencies:* None identified.

Please note that the System Template does not define specific naming conventions.

*Description:* The System Template shall support the definition of Secured Pdus. *Rationale:* It shall be possible to define a Pdu that is supplemented with additional

*Use Case:* Protection of Pdus against unauthorized manipulation and replay attacks.

*Description:* The System Template shall support the definition of Container Pdus.

(e.g. CAN onto CanFD or Ethernet).

*Rationale:* It shall be possible to define that one Container Pdu shall transport several

*Use Case:* Routing of Pdus from a network onto a network with higher payload possibility

*Description:* The System Template has to cover the protection of communication via E2E. *Rationale:* Enables safety-related communication over non-safety-related communication

*Use Case:* Development of a complete, multi-networked, in-vehicle electronic architecture.

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-30-3"></span>**2.2.47 Support of Secured Pdus**

<span id="page-30-4"></span>**2.2.48 Support of Container Pdus**

*Dependencies:* –

*Material:* –

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01716\)](#page-10-18)*

*Dependencies:* –

*Material:* –

*Supporting*

31 of 36

*Supporting*

*Supporting*

<span id="page-30-0"></span>**[RS\_SYST\_00054] Support of Secured Pdus** d

Authentication Information.

c*[\(RS\\_BRF\\_02035,](#page-10-15) [RS\\_BRF\\_02036,](#page-10-16) [RS\\_BRF\\_02037\)](#page-10-17)*

<span id="page-30-1"></span>**[RS\_SYST\_00055] Support of Container Pdus** d

contained Pdus.

<span id="page-30-5"></span>**2.2.49 E2E-protected communication**

buses.

c*[\(RS\\_BRF\\_00110,](#page-10-19) [RS\\_BRF\\_02104\)](#page-10-20)*

<span id="page-30-2"></span>**[RS\_SYST\_00056] E2E-protected communication** d

<span id="page-31-0"></span>**3 Change History**

<span id="page-31-2"></span>**3.1.1 Removed SRS Items**

**Number Heading**

<span id="page-31-3"></span>**3.1.2 Changed SRS Items**

**Number Heading**

<span id="page-31-4"></span>**3.1.3 Added SRS Items**

**Number Heading**

[\[RS\\_SYST\\_00027\]](#page-20-0) ECU Extract generation rules

[\[RS\\_SYST\\_00033\]](#page-22-2) Software-to-ECU mapping variants

[\[RS\\_SYST\\_00038\]](#page-24-1) Support of SAE J1939 Protocol Features [\[RS\\_SYST\\_00039\]](#page-24-2) ECU Communication via Ethernet

[\[RS\\_SYST\\_00029\]](#page-20-2) Dynamic length signals [\[RS\\_SYST\\_00030\]](#page-21-0) Dynamic length IPdus

[\[RS\\_SYST\\_00035\]](#page-23-1) Data mapping variants [\[RS\\_SYST\\_00036\]](#page-23-5) Communication variants [\[RS\\_SYST\\_00037\]](#page-23-0) Timing properties

[\[RS\\_SYST\\_00032\]](#page-21-5) Topology variants

[\[RS\\_SYST\\_00040\]](#page-25-1) Timing constraints [\[RS\\_SYST\\_00041\]](#page-25-0) Variants in ECU Extract

32 of 36

[\[RS\\_SYST\\_00034\]](#page-22-3) Timing variants

[RS\_SYST\_00004] Variant Handling [RS\_SYST\_00005] Timing Requirements

<span id="page-31-1"></span>**3.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

[\[RS\\_SYST\\_00001\]](#page-12-0) Mixed Systems (AUTOSAR/NON-AUTOSAR) [\[RS\\_SYST\\_00007\]](#page-13-0) Mapping of Software Components to ECUs

[\[RS\\_SYST\\_00028\]](#page-20-1) IPdu End-to-End Communication Protection support

[\[RS\\_SYST\\_00031\]](#page-21-1) Distribution of Application and Vehicle Mode Requests

**Table 3.1: Removed Specification Items in 4.0.1**

**Table 3.2: Changed Specification Items in 4.0.1**

**Table 3.3: Added Specification Items in 4.0.1**

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-32-0"></span>**3.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-32-4"></span>**3.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

**Table 3.4: Added Specification Items in 4.0.3**

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-32-8"></span>**3.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-32-1"></span>**3.2.1 Removed SRS Items**

<span id="page-32-2"></span>**3.2.2 Changed SRS Items**

<span id="page-32-3"></span>**3.2.3 Added SRS Items**

<span id="page-32-5"></span>**3.3.1 Removed SRS Items**

<span id="page-32-6"></span>**3.3.2 Changed SRS Items**

<span id="page-32-7"></span>**3.3.3 Added SRS Items**

**Number Heading**

<span id="page-32-9"></span>**3.4.1 Removed SRS Items**

[\[RS\\_SYST\\_00042\]](#page-26-2) Support for Partial Networking

N/A

N/A

N/A

N/A

N/A

N/A

33 of 36

<span id="page-33-0"></span>**3.4.2 Changed SRS Items**

<span id="page-33-1"></span>**3.4.3 Added SRS Items**

<span id="page-33-2"></span>**3.4.4 Added SRS Items**

**Number Heading**

<span id="page-33-4"></span>**3.5.1 Removed SRS Items**

<span id="page-33-5"></span>**3.5.2 Changed SRS Items**

<span id="page-33-6"></span>**3.5.3 Added SRS Items**

<span id="page-33-8"></span>**3.6.1 Removed SRS Items**

<span id="page-33-9"></span>**3.6.2 Changed SRS Items**

[\[RS\\_SYST\\_00043\]](#page-26-0) Communication via Complex Device Drivers

[\[RS\\_SYST\\_00045\]](#page-27-0) Co-existing System artifacts in the same model [\[RS\\_SYST\\_00046\]](#page-27-1) Different views on the system's SWC-structure [\[RS\\_SYST\\_00047\]](#page-27-2) Network and physical representation on signal level

<span id="page-33-3"></span>**3.5 Change History for AUTOSAR 4.1.1 against 4.1.2**

<span id="page-33-7"></span>**3.6 Change History for AUTOSAR 4.1.2 against 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

**Table 3.5: Added Specification Items in 4.1.1**

[\[RS\\_SYST\\_00044\]](#page-26-1) Description of custom bus systems

[\[RS\\_SYST\\_00048\]](#page-28-2) CAN with Flexible Data-Rate

N/A

N/A

N/A

N/A

N/A

34 of 36

**Number Heading**

<span id="page-34-0"></span>**3.6.3 Added SRS Items**

**Number Heading**

<span id="page-34-2"></span>**3.7.1 Removed SRS Items**

<span id="page-34-3"></span>**3.7.2 Changed SRS Items**

<span id="page-34-4"></span>**3.7.3 Added SRS Items**

<span id="page-34-6"></span>**3.8.1 Added Traceables in 4.3.0**

N/A

N/A

N/A

none

35 of 36

[\[RS\\_SYST\\_00014\]](#page-15-3) Data Segmentation

[\[RS\\_SYST\\_00052\]](#page-24-0) Ethernet Switch Configuration

[\[RS\\_SYST\\_00053\]](#page-29-1) Naming conventions [\[RS\\_SYST\\_00054\]](#page-30-0) Support of Secured Pdus [\[RS\\_SYST\\_00055\]](#page-30-1) Support of Container Pdus [\[RS\\_SYST\\_00056\]](#page-30-2) E2E-protected communication

**Table 3.6: Changed Specification Items in 4.2.1**

**Table 3.7: Added Specification Items in 4.2.1**

[\[RS\\_SYST\\_00049\]](#page-28-0) Support of Efficient COM for large data configuration [\[RS\\_SYST\\_00050\]](#page-28-1) Data transformation of inter-ECU communication [\[RS\\_SYST\\_00051\]](#page-29-0) Support of COM Based Data Transformation

<span id="page-34-1"></span>**3.7 Change History for AUTOSAR 4.2.1 against 4.2.2**

<span id="page-34-5"></span>**3.8 Change History for AUTOSAR 4.2.2 against 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-35-0"></span>**3.8.2 Changed Traceables in 4.3.0**

<span id="page-35-1"></span>**3.8.3 Deleted Traceables in 4.3.0**

<span id="page-35-3"></span>**3.9.1 Added Traceables in 4.3.1**

<span id="page-35-4"></span>**3.9.2 Changed Traceables in 4.3.1**

<span id="page-35-5"></span>**3.9.3 Deleted Traceables in 4.3.1**

[RS\_SYST\_00010] Exclusive Mapping of SWCs [RS\_SYST\_00011] Dedicated Mapping of SWCs

**Table 3.8: Deleted Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 213: AUTOSAR\_RS\_SystemTemplate

<span id="page-35-2"></span>**3.9 Change History for AUTOSAR 4.3.0 against 4.3.1**

**Id Heading**

none

none

none

none

36 of 36