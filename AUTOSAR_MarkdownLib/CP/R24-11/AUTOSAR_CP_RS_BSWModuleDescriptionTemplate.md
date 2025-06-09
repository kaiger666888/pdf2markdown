Module Description Template

• No content changes

• No content changes

[\[RS\\_BSWMD\\_00016\]](#page-31-0)

• No content changes

• No content changes

86

5

1 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

published

• Editorial changes

• Editorial changes

• Updated "supporting material" for

• Changed Document Identification No to

• Changed Document Status from Final to

**Document Title** Requirements on Basic Software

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

**Document Identification No** 86

• Removed Debugging support

requirement [RS\_BSWMD\_00061].

with [\[RS\\_BSWMD\\_00070\]](#page-22-0) and

• Set Debugging support to obsolete

[\[RS\\_BSWMD\\_00071\]](#page-22-1).

[RS\_BSWMD\_00061].

• Provide activating Event API

• Specification of resource locking

• Make requirements applicable for Application Software Components as

• Provide Rapid Prototyping Support

• Support configuration of production errors and extended production errors

• AUTOSAR Scheduler harmonization

• Added detailed change history

Added support for concepts:

• A2L Generation Support

• Legal disclaimer revised

• Legal disclaimer revised

• BSW Service Availability on Partitions

• Layout update.

• Tracing update.

• Layout update.

behavior

(chapter [5\)](#page-35-0)

• Triggered Event

• Debugging

well

• Added further rapid prototyping support

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration • Initial Release

2 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-6-0) 7

[2 Related Documentationn](#page-8-0) 9

[3 Requirements Tracing](#page-9-0) 10

[4 Requirements on BSW Module Description Template](#page-11-0) 12

[5 Change History](#page-35-0) 36

4 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

[5.1 Change History for AUTOSAR R4.0.1 against R3.1.5](#page-35-1) . . . . . . . . . . . 36 [5.1.1 Added Requirements in R4.0.1](#page-35-2) . . . . . . . . . . . . . . . . . . 36 [5.1.2 Changed Requirements in R4.0.1](#page-35-3) . . . . . . . . . . . . . . . . 36 [5.1.3 Deleted Requirements in 4.0.1](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [5.2 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-36-1) . . . . . . . . . . . 37 [5.2.1 Changed Requirements in R4.1.1](#page-36-2) . . . . . . . . . . . . . . . . 37 [5.2.2 Added Requirements in R4.1.1](#page-36-3) . . . . . . . . . . . . . . . . . . 37 [5.2.3 Deleted Requirements in 4.1.1](#page-36-4) . . . . . . . . . . . . . . . . . . 37 [5.3 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-36-5) . . . . . . . . . . . 37 [5.3.1 Added Requirements in 4.2.1](#page-36-6) . . . . . . . . . . . . . . . . . . . 37 [5.3.2 Changed Requirements in 4.2.1](#page-36-7) . . . . . . . . . . . . . . . . . 37 [5.3.3 Deleted Requirements in 4.2.1](#page-37-0) . . . . . . . . . . . . . . . . . . 38 [5.4 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-37-1) . . . . . . . . . . . 38 [5.4.1 Added Requirements in 4.2.2](#page-37-2) . . . . . . . . . . . . . . . . . . . 38 [5.4.2 Changed Requirements in 4.2.2](#page-37-3) . . . . . . . . . . . . . . . . . 38 [5.4.3 Deleted Requirements in 4.2.2](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [5.5 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-38-1) . . . . . . . . . . . 39 [5.5.1 Added Requirements in 4.3.0](#page-38-2) . . . . . . . . . . . . . . . . . . . 39 [5.5.2 Changed Requirements in 4.3.0](#page-38-3) . . . . . . . . . . . . . . . . . 39 [5.5.3 Deleted Requirements in 4.3.0](#page-38-4) . . . . . . . . . . . . . . . . . . 39 [5.6 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-38-5) . . . . . . . . . . . 39 [5.6.1 Added Requirements in 4.3.1](#page-38-6) . . . . . . . . . . . . . . . . . . . 39 [5.6.2 Changed Requirements in 4.3.1](#page-38-7) . . . . . . . . . . . . . . . . . 39 [5.6.3 Deleted Requirements in 4.3.1](#page-38-8) . . . . . . . . . . . . . . . . . . 39 [5.7 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-39-0) . . . . . . . . . . . 40 [5.7.1 Added Requirements in 4.4.0](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [5.7.2 Changed Requirements in 4.4.0](#page-39-2) . . . . . . . . . . . . . . . . . 40

[4.1 Published Information](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 BSW Scheduling](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.3 Resources](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.4 Requirements on the Template](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34

[1.1 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Input Documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Specification Documents](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.3 Abbreviations](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[5.7.3 Deleted Requirements in 4.4.0](#page-39-3) . . . . . . . . . . . . . . . . . . 40 [5.8 Change History for AUTOSAR R19-11 against R4.4.0](#page-39-4) . . . . . . . . . . 40 [5.8.1 Added Requirements in 19-11](#page-39-5) . . . . . . . . . . . . . . . . . . 40 [5.8.2 Changed Requirements in 19-11](#page-39-6) . . . . . . . . . . . . . . . . . 40 [5.8.3 Deleted Requirements in 19-11](#page-39-7) . . . . . . . . . . . . . . . . . . 40 [5.9 Change History for AUTOSAR R20-11 against R19-11](#page-39-8) . . . . . . . . . . 40 [5.9.1 Added Requirements in R20-11](#page-39-9) . . . . . . . . . . . . . . . . . 40 [5.9.2 Changed Requirements in R20-11](#page-39-10) . . . . . . . . . . . . . . . . 40 [5.9.3 Deleted Requirements in R20-11](#page-40-0) . . . . . . . . . . . . . . . . . 41 [5.10 Change History for AUTOSAR R21-11 against R20-11](#page-40-1) . . . . . . . . . . 41 [5.10.1 Added Requirements in R21-11](#page-40-2) . . . . . . . . . . . . . . . . . 41 [5.10.2 Changed Requirements in R21-11](#page-40-3) . . . . . . . . . . . . . . . . 41 [5.10.3 Deleted Requirements in R21-11](#page-40-4) . . . . . . . . . . . . . . . . . 41 [5.11 Change History for AUTOSAR R22-11 against R21-11](#page-40-5) . . . . . . . . . . 41 [5.11.1 Added Requirements in R22-11](#page-40-6) . . . . . . . . . . . . . . . . . 41 [5.11.2 Changed Requirements in R22-11](#page-40-7) . . . . . . . . . . . . . . . . 41 [5.11.3 Deleted Requirements in R22-11](#page-40-8) . . . . . . . . . . . . . . . . . 41 [5.12 Change History for AUTOSAR R23-11 against R22-11](#page-41-0) . . . . . . . . . . 42 [5.12.1 Added Requirements in R23-11](#page-41-1) . . . . . . . . . . . . . . . . . 42 [5.12.2 Changed Requirements in R23-11](#page-41-2) . . . . . . . . . . . . . . . . 42 [5.12.3 Deleted Requirements in R23-11](#page-41-3) . . . . . . . . . . . . . . . . . 42 [5.13 Change History for AUTOSAR R24-11 against R23-11](#page-41-4) . . . . . . . . . . 42 [5.13.1 Added Requirements in R24-11](#page-41-5) . . . . . . . . . . . . . . . . . 42 [5.13.2 Changed Requirements in R24-11](#page-41-6) . . . . . . . . . . . . . . . . 42 [5.13.3 Deleted Requirements in R24-11](#page-41-7) . . . . . . . . . . . . . . . . . 42

5 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

**References**

<span id="page-5-0"></span>[1] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-5-2"></span>[3] Meta Model-generated XML Schema AUTOSAR\_FO\_MMOD\_XMLSchema

<span id="page-5-3"></span>[4] Generic Structure Template

<span id="page-5-5"></span>[6] Standardization Template

<span id="page-5-1"></span>[2] Basic Software Module Description Template

<span id="page-5-4"></span>[5] AUTOSAR XML Schema Production Rules

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-5-7"></span>[8] Requirements on ECU Configuration

AUTOSAR\_CP\_RS\_RTE

AUTOSAR\_FO\_TR\_Glossary

<span id="page-5-10"></span>[11] Specification of ECU Configuration

<span id="page-5-12"></span>[13] Specification of Memory Mapping

<span id="page-5-14"></span>[15] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-5-13"></span>[14] Requirements on Timing Extensions

<span id="page-5-9"></span>[10] Glossary

AUTOSAR\_CP\_RS\_ECUConfiguration

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_FO\_RS\_StandardizationTemplate

6 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

<span id="page-5-11"></span>[12] Requirements on Standardization Template

AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-5-8"></span>[9] Requirements on Runtime Environment

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-5-6"></span>[7] General Requirements on Basic Software Modules

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-6-0"></span>**1 Scope of this document**

described in the specification.

open for the integrator to choose.

ule specification.

according BSWMD.

template (BSWMD-T).

BSW modules.

This document collects the requirements on the Basic Software Module Description

The main goal of the BSWMD-T is to provide the scheme for the BSWMD. The BSWMD holds information about an implementation of a BSW module or cluster to support the integration on an ECU. Another use-case is to support of the conformance tests of

Three stages of a BSW module can be distinguished in the methodology:

tings (applicable to hardware dependent modules only).

In figure [1.1](#page-7-1) the inputs to the activity "Configure ECU" are shown:

matrix and the data to signal mapping.

The output is the "ECU Configuration Description".

configured BSW module can be actually integrated on an ECU.

scriptions of Software Components mapped to this specific ECU

• "BSW module specification" is provided as the standard by AUTOSAR.

The API may be a specified for all use-cases. The configuration parameter may have a wide range of configuration possibilities. Certain crucial configuration parameters may be missing because of hardware dependencies which can not be

• "BSW module implementation" is one possible implementation of the BSW mod-

Only a subset of the specified API may be implemented. Several configuration decisions may have been taken however other configuration parameters are still

Vendor-specific configuration parameters may be added in order to allow the configuration of the module's behavior (applicable for all BSW modules), and/or to support the configuration of specific hardware elements, like special register set-

• "Configured BSW module" takes the still open configuration parameters from a concrete BSW module implementation and assigns values to them. The fully

Each BSW module implementation does come with an own BSW Module Description. It is important to always use the right pair of BSW module implementation and the

• "Collection of Available Software Components" contains references to all the de-

• "ECU Extract of System Description" contains the subset of the System Configuration which is relevant for this specific ECU. This includes the communication

• "BSW Module Description" (requirements are collected in this document).

Due to the high configurability of some BSW Modules the BSWMD is not capable of capturing all dependencies of the BSW Module's configuration. Therefore it is also pos-

7 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Generate BSW Code

sible to update the BSWMD after the BSW Module has been configured and generated

One example of a highly configurable BSW Module is the RTE which is almost completely generated and the initial BSWMD - delivered with the unconfigured RTE - can

But after the RTE is configured its BSWMD can be updated to contain descriptions of the actual to be generated RTE. This updated BSWMD can then be used to aid in the

> ECU Configuration Description

to provide more specific information about the configured BSW Module.

not describe all possible configurations of the RTE in a formal way.

configuration of other BSW Modules like Os, Debugger, Dlt.

Configure

ECU

<span id="page-7-1"></span>Update BSW-Module Description

provided as a document [\[2\]](#page-5-1) and a XML schema [\[3\]](#page-5-2) (see also [\[4\]](#page-5-3) and [\[5\]](#page-5-4)).

**Figure 1.1: Overview AUTOSAR Methodology [\[1\]](#page-5-0)**

The BSWMD-template specifies which content the actual Basic Software Module Description (BSWMD) is able to provide. From a technical point of view the template is

The actual Basic Software Module Descriptions are XML files which conform to the

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

8 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Collection Of Available Software Components

ECU Extract Of System Description

BSW-Module Description

XML schema.

Traceability ([\[6\]](#page-5-5)).

([\[6\]](#page-5-5)).

<span id="page-7-0"></span>**1.1 Document Conventions**

Description Template AUTOSAR CP R24-11

> .c and .h files

<span id="page-8-0"></span>**2 Related Documentationn**

• Requirements on ECU Configuration [\[8\]](#page-5-7)

• AUTOSAR Generic Structure Template [\[4\]](#page-5-3)

• AUTOSAR XML Schema Production Rules [\[5\]](#page-5-4)

• AUTOSAR Methodology [\[1\]](#page-5-0)

<span id="page-8-2"></span>**2.2 Specification Documents**

• ECU Configuration Specification [\[11\]](#page-5-10)

<span id="page-8-3"></span>**2.3 Abbreviations**

ized and Vendor-Specific Module Definitions.

*Abbreviation Meaning* BSW Basic Software

• AUTOSAR Glossary [\[10\]](#page-5-9)

The following input documents have been used in the development of these require-

• General Requirements on Basic Software Modules [\[7\]](#page-5-6)

• AUTOSAR RTE Software Requirement Specification [\[9\]](#page-5-8)

The requirements collected in this document will be satisfied by:

• Specification of the BSW Module Description Template [\[2\]](#page-5-1)

This document implements most of the requirements stated here.

BSWMD Basic Software Module Description

ECUC ECU Configuration Values [\[11\]](#page-5-10)

ECUC-T ECU Configuration Template [\[11\]](#page-5-10)

BSWMD-T Basic Software Module Description Template

ECUC Parameter Definition ECU Configuration Parameter Definition [\[11\]](#page-5-10)

ICS Implementation Conformance Statement StMD Standardized Module Definition [\[11\]](#page-5-10) SWC Software Component Description SWC-T Software Component Template

VSMD Vendor-Specific Module Definition [\[11\]](#page-5-10)

**Table 2.1: Abbrevisations**

9 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

This document provides specification and guidelines for the creation of Standard-

<span id="page-8-1"></span>**2.1 Input Documents**

ments:

<span id="page-9-0"></span>**3 Requirements Tracing**

<span id="page-9-17"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a memory

<span id="page-9-13"></span>**[RS\_BRF\_00206]** AUTOSAR shall support multi-core MCUs

<span id="page-9-2"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-9-1"></span>**[RS\_BRF\_01032]** AUTOSAR modules shall provide

<span id="page-9-3"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-9-4"></span>**[RS\_BRF\_01120]** AUTOSAR shall support re-flashing

<span id="page-9-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-9-16"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW

<span id="page-9-14"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall support

<span id="page-9-15"></span>**[RS\_BRF\_01312]** AUTOSAR RTE shall support

<span id="page-9-11"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support

<span id="page-9-6"></span>**[RS\_BRF\_01368]** AUTOSAR RTE shall support

<span id="page-9-7"></span>**[RS\_BRF\_01392]** AUTOSAR RTE shall support a

<span id="page-9-18"></span>**[RS\_BRF\_01416]** AUTOSAR services shall support

<span id="page-9-9"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-9-8"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC

and BSW modules

defined events

concurrent access

bypass implementation

calibration data

memory data

<span id="page-9-12"></span>**[RS\_BRF\_01360]** AUTOSAR RTE shall support explicit

system start-up

**Requirement Description Satisfied by**

design inside software layers

support modules to cooperate in a multitasking environment

configured BSW data resolved after

distribution on multi-core MCUs

procedure-call communication

scheduling of executable entities on

standardized handling of non-volatile

<span id="page-9-10"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[RS\\_BSWMD\\_00054\]](#page-24-0) [\[RS\\_BSWMD\\_00055\]](#page-24-1)

5

10 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

mode and state management

protection mechanisms against

mapping mechanism

meta data information

of configured BSW data

communication between OSApplications

ments of these.

The following table references the requirements specified in [\[12\]](#page-5-11) and links to the fulfill-

[\[RS\\_BSWMD\\_00031\]](#page-30-1)

[\[RS\\_BSWMD\\_00043\]](#page-11-2)

[\[RS\\_BSWMD\\_00013\]](#page-16-0)

[\[RS\\_BSWMD\\_00013\]](#page-16-0)

[\[RS\\_BSWMD\\_00068\]](#page-29-0)

[\[RS\\_BSWMD\\_00068\]](#page-29-0)

[\[RS\\_BSWMD\\_00066\]](#page-28-0)

[\[RS\\_BSWMD\\_00059\]](#page-26-0)

[\[RS\\_BSWMD\\_00062\]](#page-21-0)

[\[RS\\_BSWMD\\_00065\]](#page-22-2)

[\[RS\\_BSWMD\\_00045\]](#page-32-0)

[\[RS\\_BSWMD\\_00056\]](#page-25-0)

[\[RS\\_BSWMD\\_00056\]](#page-25-0)

[\[RS\\_BSWMD\\_00066\]](#page-28-0) [\[RS\\_BSWMD\\_00067\]](#page-28-1)

[\[RS\\_BSWMD\\_00039\]](#page-12-0) [\[RS\\_BSWMD\\_00040\]](#page-12-1)

[\[RS\\_BSWMD\\_00010\]](#page-14-0) [\[RS\\_BSWMD\\_00025\]](#page-15-0)

[\[RS\\_BSWMD\\_00005\]](#page-30-2) [\[RS\\_BSWMD\\_00011\]](#page-13-0) [\[RS\\_BSWMD\\_00038\]](#page-14-1) [\[RS\\_BSWMD\\_00053\]](#page-23-1) [\[RS\\_BSWMD\\_00054\]](#page-24-0) [\[RS\\_BSWMD\\_00055\]](#page-24-1) [\[RS\\_BSWMD\\_00056\]](#page-25-0) [\[RS\\_BSWMD\\_00057\]](#page-25-1) [\[RS\\_BSWMD\\_00058\]](#page-25-2) [\[RS\\_BSWMD\\_00059\]](#page-26-0) [\[RS\\_BSWMD\\_00060\]](#page-26-1) [\[RS\\_BSWMD\\_00063\]](#page-27-0) [\[RS\\_BSWMD\\_00064\]](#page-27-1) [\[RS\\_BSWMD\\_00066\]](#page-28-0) [\[RS\\_BSWMD\\_00067\]](#page-28-1) [\[RS\\_BSWMD\\_00068\]](#page-29-0)

[\[RS\\_BSWMD\\_00066\]](#page-28-0) [\[RS\\_BSWMD\\_00067\]](#page-28-1)

[\[RS\\_BSWMD\\_00053\]](#page-23-1) [\[RS\\_BSWMD\\_00054\]](#page-24-0) [\[RS\\_BSWMD\\_00055\]](#page-24-1) [\[RS\\_BSWMD\\_00056\]](#page-25-0) [\[RS\\_BSWMD\\_00057\]](#page-25-1) [\[RS\\_BSWMD\\_00058\]](#page-25-2) [\[RS\\_BSWMD\\_00059\]](#page-26-0) [\[RS\\_BSWMD\\_00060\]](#page-26-1)

[\[RS\\_BSWMD\\_00057\]](#page-25-1) [\[RS\\_BSWMD\\_00058\]](#page-25-2)

[\[RS\\_BSWMD\\_00060\]](#page-26-1) [\[RS\\_BSWMD\\_00064\]](#page-27-1)

[\[RS\\_BSWMD\\_00054\]](#page-24-0) [\[RS\\_BSWMD\\_00055\]](#page-24-1)

[\[RS\\_BSWMD\\_00054\]](#page-24-0) [\[RS\\_BSWMD\\_00055\]](#page-24-1)

[\[RS\\_BSWMD\\_00037\]](#page-14-2) [\[RS\\_BSWMD\\_00051\]](#page-20-0)

[\[RS\\_BSWMD\\_00056\]](#page-25-0)

[\[RS\\_BSWMD\\_00054\]](#page-24-0)

[\[RS\\_BSWMD\\_00060\]](#page-26-1)

[\[RS\\_BSWMD\\_00062\]](#page-21-0)

[\[RS\\_BSWMD\\_00008\]](#page-34-0)

4

**Table 3.1: Requirements Tracing**

11 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

**Requirement Description Satisfied by**

ensure data consistency

external access to internal configuration and calibration data

component local modes, ECU global modes, and system wide modes

adapt the runnable management on a

functionality which is in wide use in the automotive domain as libraries

Software shall support a tool based

<span id="page-10-2"></span>**[RS\_BRF\_01480]** AUTOSAR shall support software

<span id="page-10-3"></span>**[RS\_BRF\_01520]** AUTOSAR RTE shall automatically

<span id="page-10-4"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE shall

<span id="page-10-0"></span>**[RS\_BRF\_02072]** AUTOSAR shall provide generic

<span id="page-10-1"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall provide

<span id="page-10-5"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

configuration

mode switch

<span id="page-11-0"></span>**4 Requirements on BSW Module Description**

<span id="page-11-2"></span>**[RS\_BSWMD\_00043] Support description of common published information**

*Use Case:* Providing common published information like: Module VERSION, REVISION

<span id="page-11-3"></span>**[RS\_BSWMD\_00024] Support description of module specific published informa-**

Make the values of hardware dependent information like: EEPROM-ERASE-TIME or the width of API parameters like

12 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

number or AUTOSAR specification number.

The BSWMD template SHALL provide means to describe the common published information provided by BSW module implementations according to

Configuration tools SHALL be able to read the common published information of a BSW implementation, as ECU Configuration Values may depend on

The BSWMD template SHALL provide means to describe the module specific published information provided by BSW module implementations according to

Configuration tools SHALL be able to read the published information of a BSW implementation as ECU Configuration Values may depend on published

Make the value of MEMIF\_BROADCAST\_ID available to other modules (e.g. to

EEP-IF-ADDRESSTYPE (uint8, 16, 32) available to other modules (e.g. to

**Template**

d

c

**tion** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

<span id="page-11-1"></span>**4.1 Published Information**

*Upstream requirements:* [RS\\_BRF\\_01032](#page-9-1)

*Dependencies:* [\[RS\\_BSWMD\\_00024\]](#page-11-3)

–

the respective BSW SWS.

the respective BSW SWS.

*Dependencies:* [\[RS\\_BSWMD\\_00007\]](#page-18-0), [\[RS\\_BSWMD\\_00043\]](#page-11-2)

information.

NvM).

MemIf).

–

common published information.

<span id="page-12-0"></span>**[RS\_BSWMD\_00039] Identification of implemented API and functions**

*Description:* Describes which API and functions are actually implemented by the BSW

*Use Case:* Conformance of a module (cluster) can only be attested for the functionality

*Description:* Describes which API and functions of other modules this implementation

*Dependencies:* [\[RS\\_BSWMD\\_00039\]](#page-12-0), [\[RS\\_BSWMD\\_00041\]](#page-12-2), [\[RS\\_BSWMD\\_00047\]](#page-19-0)

*Rationale:* Support the integration by listing the actually needed APIs which are used by

*Use Case:* Check whether the provided API, functions and operation signatures of other

<span id="page-12-2"></span>**[RS\_BSWMD\_00041] Declaration of the provided API argument data types** d

been left open in the specification documents.

implemented data types need to be described.

used in the actual implementation.

modules match the requirements of the BSW module implementation.

Description of the actual data types used by the implementation for API function arguments and ECU Configuration Parameter Definitions which have

to be used for the implementation. To allow the integration the actually

5

13 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

The specifications of the BSW modules in some cases do not fix the data type

If the BSW SWS does specify an API argument to be either UInt8 or UInt16 the BSWMD template SHALL provide means to describe which type has been

that a module/cluster actually provides.

<span id="page-12-1"></span>**[RS\_BSWMD\_00040] Identification of required API and functions**

The specifications of the BSW modules allow implementing only a subset of the specified APIs and functions. Which subset is actually implemented SHALL be

*Upstream requirements:* [RS\\_BRF\\_01016](#page-9-2)

module/cluster.

*Dependencies:* [\[RS\\_BSWMD\\_00040\]](#page-12-1), [\[RS\\_BSWMD\\_00041\]](#page-12-2)

described.

–

*Upstream requirements:* [RS\\_BRF\\_01016](#page-9-2)

–

requires.

this implementation.

d

c

d

c

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Dependencies:* –

4

<span id="page-13-1"></span>**[RS\_BSWMD\_00042] Description of the required API argument data types** d

*Description:* Description of the actual data types required by the implementation for API

implemented data types need to be described.

the actual implementation.

<span id="page-13-0"></span>**[RS\_BSWMD\_00011] Guaranteed execution context of API calls**

time and available instructions.

*Dependencies:* [\[RS\\_BSWMD\\_00038\]](#page-14-1), [\[RS\\_BSWMD\\_00040\]](#page-12-1)

*Description:* For API calls to other modules it SHALL be possible to describe whether the call will be executed in interrupt context by the caller.

detect invalid call chains during ECU configuration activity.

function arguments which have been left open in the specification documents.

The specifications of the BSW modules in some cases do not fix the data type to be used for the implementation. To allow the integration these actually

If the BSW SWS does specify an API argument to be either UInt8 or UInt16 the BSWMD template SHALL provide means to describe which type is expected in

If both, the caller and the callee specify the context of the call it is possible to

If a call is happening in interrupt context it has some restrictions on execution

The RTE Generator needs to know the context of calls from the BSW services to be able to decouple interrupt context from the application SW-Components.

The Com module expects the notifications from PduR happening in task context, but the PduR just handles the interrupt context which is coming from

the CanIf. This is an invalid configuration and shall be detected.

14 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* –

c

–

–

*Upstream requirements:* [RS\\_BRF\\_01048](#page-9-3)

–

<span id="page-14-1"></span>**[RS\_BSWMD\_00038] Required execution context of API calls**

*Dependencies:* [\[RS\\_BSWMD\\_00011\]](#page-13-0), [\[RS\\_BSWMD\\_00039\]](#page-12-0)

<span id="page-14-0"></span>**[RS\_BSWMD\_00010] Compiler version and settings**

used for source code delivery.

object code has been compiled.

order to detect such inconsistencies.

compilers and versions.

*Description:* A BSWMD template SHALL provide means to define the context for each provided API function in which it shall be invoked.

*Rationale:* If both, the caller and the callee specify the context of the call it is possible to detect invalid call chains during ECU configuration activity.

> The Com module expects the notifications from PduR happening in task context, but the PduR just handles the interrupt context which is coming from

It SHALL be possible to describe the actual compiler (vendor, version), and its settings, which has been used for object code delivery or which needs to be

When BSW is delivered as object code the integrator needs to know how the

Object code compiled with different compilers may have issues in the stack structure. Therefore the used compiler and its settings have to be described in

It SHALL be possible to describe which libraries (vendor and version) have been used for object code deliveries or which need to be included for source

5

15 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

If it is delivered as source code, the code is often provided for specific

the CanIf. This is an invalid configuration and shall be detected.

*Upstream requirements:* [RS\\_BRF\\_01048](#page-9-3)

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-9-1)

–

<span id="page-14-2"></span>**[RS\_BSWMD\_00037] Needed libraries** *Upstream requirements:* [RS\\_BRF\\_02072](#page-10-0)

code deliveries.

d

c

d

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

4

*Description:* The BSWMD template SHALL support the description which files (source,

*Rationale:* Describe which artifacts are shipped in the delivery of the BSW module.

*Description:* Support the description of BSW module clusters which implement several BSW

functionality) are actually supported by the object under test.

16 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Delivery of the whole AUTOSAR BSW in a single implementation.

*Use Case:* Delivery of complete COM stack in a single implementation.

AUTOSAR allows integrating several BSW modules (or even the whole BSW including the AUTOSAR Services) in a single cluster, treating this BSW cluster

It must be known how the cluster interacts with other modules / clusters in order

Tests for clusters must know what parts (operation signatures and configurable

*Use Case:* Check for completeness of the delivered artifacts before integration.

object, documentation) are included in the delivery of the BSW module.

how the object code has to be integrated.

expected libraries only.

<span id="page-15-0"></span>**[RS\_BSWMD\_00025] Support for shipment information**

<span id="page-15-1"></span>**[RS\_BSWMD\_00014] Support of BSW Module clusters** d

ECU once.

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-9-1)

*Dependencies:* [\[RS\\_BSWMD\\_00044\]](#page-20-1)

–

modules.

as one entity.

to integrate it.

–

When a BSW module is delivered as object code the integrator needs to know

If several BSW modules use the same library it only needs to be present on the

Describe the used libraries and version in order to be able to detect whether the libraries used by several BSW module implementations are not compatible.

If it is delivered as source code, the code may need a specific version of

*Rationale:*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-16-2"></span>**[RS\_BSWMD\_00034] ECU Configuration Editor and Generation supported tool**

*Description:* It SHALL be possible to describe the supported ECU Configuration editor and

*Rationale:* When a BSW module is delivered the integrator needs to know which editing and generation tools can be used to configure the BSW.

<span id="page-16-0"></span>**[RS\_BSWMD\_00013] Describe configuration class of ECU Configuration Param-**

*Rationale:* An ECU Configuration Parameter needs to be handled differently depending on

*Use Case:* The ECU Configuration editor SHALL be able to only allow changes on the post-build time ECU Configuration Parameters.

*Description:* The BSWMD template SHALL allow specifying a set of ECU Configuration

Values which have been set to fixed values by the implementation.

altered by the BSW module integrator, since they are fixed by the

5

17 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Pre-configured ECU Configuration Values contain values which cannot be

These pre-configured ECU Configuration Values shall be copied into the ECU Configuration Values of the actual BSW module as part of the base module configuration once the module implementation has been chosen [\[11\]](#page-5-10).

to describe which alternative has been chosen.

<span id="page-16-1"></span>**[RS\_BSWMD\_00033] Pre-configured ECU Configuration Values** d

Since the BSW module implementation may need some vendor-specific ECU

This requirement does not exclude tools not explicitly listed from working with

When the actual implementation of a BSW module has the freedom to choose the configuration class (pre-compile, link-time, post-build) it SHALL be possible

Configuration Parameter handling it SHALL be possible to state which

generator tool (vendor, version) and its settings.

generator can cope with these extensions.

the specific XML file.

*Upstream requirements:* [RS\\_BRF\\_01120,](#page-9-4) [RS\\_BRF\\_01136](#page-9-5)

its configuration class.

implementation.

**version information** d

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

–

c

d

c

**eters**

4

*Use Case:* A value may be fixed for different reasons. E.g. all pre-compile parameters are

*Description:* The BSWMD template SHALL allow specifying a set of ECU Configuration Values which are recommended by the implementation.

Configuration Parameter values in each container [\[11\]](#page-5-10).

These Recommended ECU Configuration Values may hold the ECU

Configuration Values recommended by the implementer and may be copied into the ECU Configuration Values of the BSW module as base, once the BSW

The Recommended ECU Configuration Values are more flexible than default values, since they allow defining several container instances with different ECU

Allow BSW vendors to deliver a partial or complete ECU Configuration Values file of the BSW module together with the implementation. This eases the work of the integrator who only needs to fill in the missing ECU Configuration Values.

The Standardized Module Definition is the base for the configuration of the BSW module. Out of the Standardized Module Definition the Vendor-Specific

fixed in object code deliveries.

<span id="page-17-1"></span>**[RS\_BSWMD\_00032] Recommended ECU Configuration Values** d

module implementation has been chosen.

<span id="page-17-0"></span>**[RS\_BSWMD\_00035] Provide Standardized Module Definition** d

certain BSW module implementation.

Standardized Module Definition.

Module Definition is derived.

*Description:* The BSWMD template SHALL allow the specification of the module's

*Use Case:* Provide information which Standardized Module Definition is used with a

18 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* –

c

–

–

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-19-1)

–

<span id="page-18-2"></span>**[RS\_BSWMD\_00050] Allow vendor-specific modification of Standardized Module**

*Description:* The BSWMD template SHALL allow modification to the Standardized Module

Module Definition.

has to be adapted to be 255.

<span id="page-18-1"></span>**[RS\_BSWMD\_00027] Provide Vendor-Specific Module Definition** d

Vendor-Specific Module Definition.

additional configuration definition.

the BSW module.

information.

chain.

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-19-1)

*Description:* The BSWMD template SHALL allow the definition of the module's

*Dependencies:* [\[RS\\_BSWMD\\_00035\]](#page-17-0)

–

Definition in order to support implementation specific adaptations.

The BlockId of the NvRam manager may either be 8 or 16 bit. The

The Standardized Module Definition does specify the superset of possible values per configuration parameter. A certain implementation may restrict the actual applicable characteristics of individual elements in the Standardized

standardized parameter has a min value of 1 and a max value of 65535. An implementation may choose to support only the 8 bit values, so the max value

Additional configuration parameters are necessary because the Standardized Module Definition does not contain all relevant configuration parameters for certain module implementations. Due to the fact that the configuration

parameters are hardware dependent the specific implementation does require

parameters and ranges are actually supported by a concrete implementation of

Vendor-specific configuration parameters may be added in order to allow the configuration of the module's behavior (applicable for all BSW modules), and/or to support the configuration of specific hardware elements, like special register

For the definition of Vendor-specific parameters the ECU Configuration

The Vendor-Specific Module Definition specifies which configuration

settings (applicable to hardware dependent modules only).

Parameter Definition template SHALL be used [\[11\]](#page-5-10).

<span id="page-18-0"></span>**[RS\_BSWMD\_00007] Provide vendor-specific published information** d

*Description:* BSWMD template SHALL support the definition of vendor-specific published

*Rationale:* Vendors may want to publish proprietary information for usage in their tool

5

19 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

**Definition** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

4

*Description:* It SHALL be possible to distinguish between Standardized and Vendor-Specific

<span id="page-19-0"></span>**[RS\_BSWMD\_00047] Modeling of call-chain dependencies between BSW Mod-**

*Description:* It SHALL be possible to describe which other API functions are invoked by a

*Rationale:* Needed when the OS is configured since OS resources must be mapped to the

*Use Case:* Derive which OS resources are used when a main function is invoked and this main function is invoking another API function, and so on.

20 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Since it is possible for vendors to add vendor specific ECU Configuration Parameters to the Standardized Module Definition those additions need to be

In order to check the Vendor-Specific Module Definition for conformance it needs to be described which ECU Configuration Parameters are standardized

distinguished from the standardized ECU Configuration Parameters.

<span id="page-19-1"></span>**[RS\_BSWMD\_00048] Tagging of Vendor-Specific Module Definition** d

*Dependencies:* [\[RS\\_BSWMD\\_00035\]](#page-17-0), [\[RS\\_BSWMD\\_00027\]](#page-18-1), [\[RS\\_BSWMD\\_00007\]](#page-18-0)

Describe vendor-specific published information on the actual implementation of the module based on the implemented target. Avoid proprietary means to provide such extensions by specifying a standardized way of description.

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-19-1), [\[RS\\_BSWMD\\_00024\]](#page-11-3)

[RS\_ECUC\_00002] [\[8\]](#page-5-7)

Module Definitions.

–

function.

*Dependencies:* [\[RS\\_BSWMD\\_00046\]](#page-32-1)

–

tasks that utilize them.

and which are vendor-specific.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

**ules** d

*Supporting Material:*

c

c

<span id="page-20-2"></span>**[RS\_BSWMD\_00049] Describe optional and required elements** d

other BSW descriptions.

<span id="page-20-1"></span>**[RS\_BSWMD\_00044] Description of generated artifacts** d

and the generated artifacts.

build process.

<span id="page-20-0"></span>**[RS\_BSWMD\_00051] Description of libraries**

integration of libraries.

*Dependencies:* [\[RS\\_BSWMD\\_00025\]](#page-15-0)

–

*Upstream requirements:* [RS\\_BRF\\_02072](#page-10-0)

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Dependencies:* –

c

d

c

*Dependencies:* –

elements of a BSW module implementation.

*Description:* The BSWMD template SHALL provide means to describe optional and required

supported elements of one BSW module implementation.

elements, which shall be selected later by the integrator.

*Description:* Support the description of which artifacts a generation tool will create.

*Use Case:* Generate the make-file based on the information from [\[RS\\_BSWMD\\_00025\]](#page-15-0)

*Description:* It SHALL be possible to describe libraries and their implementations.

5

21 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

Describe the provided APIs of libraries Describe the required APIs of libraries Describe the resource needs of libraries.

Due to the high configurability of the BSW modules - originating from the AUTOSAR specifications - there SHALL be means to describe the actually

Statement which optional elements a BSW module implementation supports. Shipment of a BSW module description for production use containing optional

Using a BSW module description which describes the standard including mandatory and optional elements as a reference for conformance checks of

The knowledge on which artifacts (header- and c-files, documentation) are generated by the BSW module's generation tool does support integration and

Libraries are used to share code between several users in the BSW and in Application SW-Components. There SHALL be support for the selection and

4

*Rationale:* The RTE generator is capable of taking many decisions which are affecting the

Describe the used memory sections of the generated RTE.

The BSWMDT shall contain a support format for the description of

• For the code generated by the RTE, the contained calibration and measurements data are described in several "upstream" artifacts. An external tool shall be able to do the further processing out of a more simple

• An external tool must be able to determine memory addresses of measurement & calibration data. For this, the actual linker symbols of variables and parameters must be made available in the support format. • Information from the ECU configuration (e.g. calibration method by the RTE)

as part of its own BSWMD, e.g. for data elements in ports.

22 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

• The RTE generates support data for the measurement and calibration data

• The RTE (or another tool) generates support data for measurement and calibration data which are declared locally in a module. The BSWMD is

measurement and calibration data, which can be used (together with linker generated information) by external tools to generate the data descriptions

*Supporting Material:*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

d

c

–

–

<span id="page-21-1"></span>**[RS\_BSWMD\_00052] Description of the generated RTE** d

integration of the RTE on an ECU.

*Description:* It shall be possible to describe the attributes of the generated RTE.

Describe the generated VFB tracing functions. Describe the resource needs of the actual RTE.

<span id="page-21-0"></span>**[RS\_BSWMD\_00062] Provide Measurement and Calibration Support**

required by calibration and measurement tools.

updated with the generated support data.

must be made available too.

artifact which contains only the relevant information.

*Upstream requirements:* [RS\\_BRF\\_01368,](#page-9-6) [RS\\_BRF\\_02200](#page-10-1)

<span id="page-22-2"></span>**[RS\_BSWMD\_00065] Provide Rapid Prototyping Support**

by rapid prototyping tools.

interact with the RTE.

BSWMD.

the hook.

–

known.

the rapid prototyping tooling.

–

The BSWMDT shall contain a support format for the description of rapid prototyping data, which can be used to generate the data descriptions required

For the code generated by the RTE, the contained rapid prototyping mechanism shall be described in order to allow rapid prototyping tooling to

*Use Case:* The RTE generates support data for rapid prototyping as part of its own

<span id="page-22-0"></span>**[RS\_BSWMD\_00070] Support post-build hooking tools for rapid prototyping** d

*Rationale:* Post-build hooking tools needs to identify the correct memory location to insert

<span id="page-22-1"></span>**[RS\_BSWMD\_00071] Support service based by-passing for rapid prototyping** d

5

23 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

The BSW module description template shall the support post-build hooking tools for rapid prototyping through the description of the implemented RP memory interface. The RP memory interface consists of unambiguous memory

The BSW module description template shall support the description of rapid prototyping service points and associated instances of events, executables and their access to data. In addition implemented enabling flags implementing conditional execution of executables prepared for rapid prototyping needs to be

To support the use of service-based bypass the service points inserted by RTE and the relationship to enabling flags and accessed data needs to be known by

locations at which RP tools can modify the value subsequently used.

*Upstream requirements:* [RS\\_BRF\\_01392](#page-9-7)

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* – *Use Case:* –

c

*Dependencies:* – *Use Case:* –

*Dependencies:* –

4

<span id="page-23-2"></span>**[RS\_BSWMD\_00069] Configuration for production errors and extended produc-**

configuration of limits of these debounce counters etc.,

specify how and when errors may be reset.

<span id="page-23-1"></span>**[RS\_BSWMD\_00053] Cyclic time based scheduling of BSW Main Functions**

*Description:* The BSWMD template SHALL provide means to describe the cyclic time based

cyclic time based call based on the stated requirements.

24 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

*Use Case:* Call of the function "Com\_MainFunctionTx()" from the generated RTE to

achieve periodic sending of IPdus.

The RTE Generator creates the scheduling for the whole ECU. Many BSW Modules rely on the cyclic time based call of their main functions in order to fulfill their functionality. The RTE Generator shall be able to implement the

scheduling requirements of BSW Main Functions.

and extended production errors.

*Rationale:* Automatic configuration of Dem.

[SWS\_BSW\_00001]

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01320](#page-9-8)

The BSW module description template shall provide the capability to specify the demands on the configuration of Dem for all implemented production errors

• service needs for configuration of debounce counters (counting up/down),

• specify whether the Diagnostic modules may request to delete errors. If so,

*Supporting Material:*

**tion errors** d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

–

*Dependencies:* –

<span id="page-23-0"></span>**4.2 BSW Scheduling**

c

–

<span id="page-24-0"></span>**[RS\_BSWMD\_00054] Mode Switches for BSW modules shall be supported**

[RS\\_BRF\\_01480,](#page-10-2) [RS\\_BRF\\_01520](#page-10-3)

*Use Case:* Initialization and finalization phases (Mode provided by the EcuM)

operating modes of the ECU. BSW Main Functions are scheduled dependent on modes activated by entering or exiting a mode activated at particular mode transitions

<span id="page-24-1"></span>**[RS\_BSWMD\_00055] Simultaneous Mode transitions**

Software Components.

*Use Case:* ECU global Initialization and finalization phase

[RS\\_BRF\\_01480](#page-10-2)

d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

–

–

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01320,](#page-9-8) [RS\\_BRF\\_01448,](#page-9-9) [RS\\_BRF\\_01472,](#page-9-10)

*Description:* The BSWMD template SHALL provide means to describe Mode Switches for BSW modules and the requirements on the scheduling.

Conditional scheduling of BSW Main Functions dependent on different

Different communication modes (Mode provided by the ComM)

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01320,](#page-9-8) [RS\\_BRF\\_01448,](#page-9-9) [RS\\_BRF\\_01472,](#page-9-10)

*Rationale:* Synchronized behavior during a mode transition controlling AUTOSAR BSW Modules and Application Software Components

25 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

The BSWMD template SHALL provide means to specify the required simultaneous switching of a Mode controlling BSW Modules and Application

<span id="page-25-0"></span>**[RS\_BSWMD\_00056] API for Mode switch notification of BSW modules**

[RS\\_BRF\\_01480](#page-10-2)

Scheduler.

–

d

c

d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01320,](#page-9-8) [RS\\_BRF\\_01448,](#page-9-9) [RS\\_BRF\\_01472,](#page-9-10)

*Description:* The BSWMD template SHALL provide means to describe that a particular

*Rationale:* The code generator for the BSW Scheduler shall generate the Mode Switch API used by the BSW module service as Mode Manager.

*Use Case:* EcuM communicates the ECU's operating state to all BSW modules via BSW

<span id="page-25-1"></span>**[RS\_BSWMD\_00057] Triggering of BSW Main Functions by Triggered Events**

BSW Main Functions by the occurrence of Triggered Events.

Restriction: This is only applicable for intra-ECU usage. *Rationale:* Sporadic and non timing based periodic activation of BSW Main Functions in

The BSWMD template SHALL provide means to describe the triggering of

Particular BSW Main Functions in BSW dependent from Triggered Events shall

The occurrence of the Triggered Event is either reported via API to the BSW

Scheduler or by means of the OS (e.g. expiration of an OS Alarm).

The BSWMD template SHALL provide means to specify the required synchronized triggering of Runnable Entities and BSW Main Functions by

5

26 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

BswModuleEntity communicates modes.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01328,](#page-9-11) [RS\\_BRF\\_01320](#page-9-8)

be executed after occurrence of the event.

*Use Case:* Angle periodic triggering of the ignition for a combustion engine.

<span id="page-25-2"></span>**[RS\_BSWMD\_00058] Simultaneous Triggering by Triggered Events** *Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01328,](#page-9-11) [RS\\_BRF\\_01320](#page-9-8)

different BSW Modules.

shared Triggered Events.

4

*Use Case:* Angle periodic triggering of the routines in Application Software Components and Complex Device Drivers for a combustion engine.

<span id="page-26-0"></span>**[RS\_BSWMD\_00059] API for Triggering BSW modules by Triggered Events**

*Description:* The BSWMD template SHALL provide means to describe that a particular

*Rationale:* The code generator for the BSW Scheduler shall generate the Trigger API used by the BSW module capturing the source of the Triggered Events.

*Use Case:* Angle periodic triggering of the routines in Application Software Components and Complex Device Drivers for a combustion engine.

<span id="page-26-1"></span>**[RS\_BSWMD\_00060] Support exclusive areas in BSW Modules and Application**

The BSWMD template SHALL provide means to define exclusive areas used by particular BswModuleEntitys to allow priority determination for preventing

The exclusive areas shall be defined with a name and the accessing

Decouple the module implementation from applying data consistency

The code generator for BSW Scheduler shall provide APIs to enter or exit

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01320,](#page-9-8) [RS\\_BRF\\_01360,](#page-9-12) [RS\\_BRF\\_02040](#page-10-4)

Exclusive areas shall only protect module internal data.

5

27 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

simultaneous access to shared resources.

exclusive areas for BSW Modules.

*Use Case:* Provide data consistency for a data buffer shared between a BswSchedulableEntity and a BswInterruptEntity.

BswModuleEntitys.

mechanisms.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01328,](#page-9-11) [RS\\_BRF\\_01320](#page-9-8)

BswModuleEntity raises Triggered Events.

*Rationale:* Synchronized activation of routines in AUTOSAR BSW modules and

Application Software Components.

*Dependencies:* –

*Dependencies:* –

**Software Components**

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

–

–

*Supporting Material:*

c

d

c

d

4

<span id="page-27-0"></span>**[RS\_BSWMD\_00063] Allow enabling of providing Activating Bsw Event API**

The BSWMD template shall provide means to request, that the Basic Software Scheduler activates the feature to pass the activating BSW-Event to the called Schedulable Entity. The request shall be available per Schedulable Entity.

In case the activating BSW-Event is not required by the Schedulable Entity code it shall not be available and the generated Basic Software Scheduler shall

A Schedulable Entity is defined to be activated by a "BswTimingEvent" as well as by a "BswDataReceivedEvent". During the execution of the Schedulable Entity the code needs to distinguish which activation source actually triggered

The BSW module configuration shall support specifying optional configuration

• Which other software entities are invoked from within an ExclusiveArea or

configuration time. The goal is to prevent deadlocks by providing warnings to the implementer in case of possible conflicts when resources are shared

information for each implemented BSWModuleEntitiy to describe: • Which ExclusiveAreas are used in a nested way by the entity.

The additional configuration information can be checked by a tool at

5

28 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

not keep track of the activating BSW-Events for this Schedulable Entity.

<span id="page-27-1"></span>**[RS\_BSWMD\_00064] Support optional configuration of ExclusiveArea usage**

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c

d

*Dependencies:* –

c

d

–

*Upstream requirements:* [RS\\_BRF\\_01048](#page-9-3)

the execution.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01360](#page-9-12)

nested ExclusiveArea.

between different software entities.

–

**within BSWModuleEntities**

4

<span id="page-28-0"></span>**[RS\_BSWMD\_00066] BSW inter-partition client-server communication**

*Use Case:* Parallel execution of applications on a multi-core system.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_00206,](#page-9-13) [RS\\_BRF\\_01240](#page-9-14)

<span id="page-28-1"></span>**[RS\_BSWMD\_00067] BSW inter-partition sender-receiver communication**

the corresponding BSW Scheduler API to be generated. 5

29 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_00206,](#page-9-13) [RS\\_BRF\\_01240,](#page-9-14) [RS\\_BRF\\_01312](#page-9-15)

validation methods.

• Release of safety critical systems: Deadlocks and some other problems may only occur in unusual situations and cannot all be found by testing. Safe operation of safety critical ASIL systems may require that freedom of deadlocks is proven by static analysis, in addition to other verification and

• Optimization of resource consumption for locking shared resources: Depending on the distribution of software to tasks and cores, different implementations of ExclusiveAreas are required. By analyzing the dependencies, the most efficient alternative can be chosen.

• Integration of 3rd party software: For 3rd party software the source code is typically not available to analyze the way ExclusiveAreas are used. This has to be specified and provided in detail in the configuration description.

The BSWMDT shall provide means to specify required and provided procedure calls for inter-partition and/or inter-core communication within BSW. These shall support both synchronous and asynchronous client-server pattern and

shall allow the corresponding BSW Scheduler API to be generated.

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

The BSWMDT shall provide means to specify required and provided data for inter-partition and/or inter-core communication within BSW. These shall allow

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c

d

c

d

–

distribution.

–

4

<span id="page-29-0"></span>**[RS\_BSWMD\_00068] BSW Service Execution on Local or Remote Partition**

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

If a BSW service is available on a specific partition, the BSWMDT shall allow to create a BSWMD for a given code that supports configurations where the service function is invoked and executed in the same partition as well as configurations where it is invoked in one partition and routed to a different one

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

30 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

distribution.

by the RTE.

distribution.

–

–

*Use Case:* Parallel execution of applications on a multi-core system.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-9-3) [RS\\_BRF\\_01160,](#page-9-16) [RS\\_BRF\\_01240](#page-9-14)

*Use Case:* Parallel execution of applications on a multi-core system.

<span id="page-30-2"></span>**[RS\_BSWMD\_00005] Description of the memory needs of the software imple-**

analysis) of these values SHALL be supported.

*Rationale:* Resource estimations/measurements are needed to design & configure the

described individually.

and can be stated in the BSWMD.

<span id="page-30-1"></span>**[RS\_BSWMD\_00031] Description of used memory section names**

developing/compiling the software module.

the ECU Configuration activity.

The BSWMD template SHALL support the description of the memory needs of an implementation of a software module (Basic Software and Application Software). Also specification of the quality (e.g. estimate, measurement,

The ROM utilization of BSW modules delivered as object code is typically fixed

With the usage of memory section names it is possible to partition the software into several sections which will be placed into memory sections on the ECU in

The ECU State Manager implementation uses the memory section NOINIT to indicate which declared variables SHALL not be initialized during ECU startup. It is up to the ECU Configuration activity to actually map this section in an appropriate memory section on the ECU which satisfies this requirement.

The memory requirements of the defined memory sections SHALL be

In most cases the memory needs are dependent on the actual ECU

Configuration Parameter Values and can only be estimated.

*Description:* Support the description of memory section names which have been used while

Specification of Memory Mapping [\[13\]](#page-5-12), [RS\_ECUC\_00068] [\[8\]](#page-5-7)

31 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

<span id="page-30-0"></span>**4.3 Resources**

*Upstream requirements:* [RS\\_BRF\\_01048](#page-9-3)

ECU. *Dependencies:* [\[RS\\_BSWMD\\_00031\]](#page-30-1)

–

*Upstream requirements:* [RS\\_BRF\\_00057](#page-9-17)

*Dependencies:* [\[RS\\_BSWMD\\_00005\]](#page-30-2)

**mentation**

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

d

**[RS\_BSWMD\_00009] Description of peripheral register usage** d

conflicts and alert the user.

register.

–

<span id="page-31-0"></span>**[RS\_BSWMD\_00016] Timing guarantees** d

callbacks & ISR).

might be possible.

<span id="page-31-1"></span>**[RS\_BSWMD\_00015] Timing requirements** d

[\[RS\\_BSWMD\\_00016\]](#page-31-0).

restricted in time.

–

The BSWMD template SHALL support ECU Configuration tools in determining conflicts between different BSW modules accessing the same peripheral

In some cases these needs are dependent on the actual ECU Configuration

The BSWMD template SHALL allow specifying the guaranteed or estimated reaction time of the BSW module functions (main functions and API calls incl.

With the knowledge of the guaranteed execution time the design of exclusive area access can be optimized, depending on the duration an interrupt block

To be able to do timing analysis of Application SW-Components, the BSW needs to define timing requirements additional to the Timing guarantees

BSW module implementations from different vendors may use conflicting configuration of peripheral registers. When these BSW modules are integrated in the same ECU then the ECU Configuration tool SHOULD detect these

Parameter Values (no formula SHOULD be provided in that case!).

*Use Case:* Two BSW module implementations both writing to the same microcontroller

*Rationale:* To be able to do timing analysis of Application SW-Components, the BSW

[RS\_TIMEX\_00013] Requirements on Timing Extensions [\[14\]](#page-5-13)

*Description:* The BSWMD template SHALL allow specifying the timing requirements on functions called in other modules such as callback functions.

*Use Case:* In order to fulfill a given timing guarantee the calls to other functions need to be

32 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

needs to define timing guarantees.

register but using a different setting. Conflict must be identified.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:* –

c

*Dependencies:* –

<span id="page-32-2"></span>**[RS\_BSWMD\_00030] Publish resource needs for the BSW Scheduler** d

Scheduler [\[15\]](#page-5-14).

BSW Scheduler.

or an OS resource).

<span id="page-32-1"></span>**[RS\_BSWMD\_00046] Publish OS resource usage** d

*Dependencies:* [\[RS\\_BSWMD\\_00030\]](#page-32-2), [\[RS\\_BSWMD\\_00047\]](#page-19-0)

resources used within the function.

*Use Case:* Configure the OS with the right OS resource accesses.

in which any OS resource may be used.

*Dependencies:* [\[RS\\_BSWMD\\_00046\]](#page-32-1)

–

–

*Upstream requirements:* [RS\\_BRF\\_01416](#page-9-18)

be described.

Scheduler specification [\[15\]](#page-5-14).

BSWMD template SHALL provide means to describe the resources used by the

The BSW Scheduler is used to abstract the usage of concrete OS mechanism from the abstract concepts. The abstract concepts are describe in the BSW

The BSWMD template SHALL provide means to describe the needs on the BSW Scheduler from the BSW module implementation. But which actual mechanism is used to fulfill these needs is up to the implementation of the

A BSW module is using an exclusive area access in its implementation and need to describe this usage, but it is up to the BSW Scheduler how this exclusive area access is actually implemented (using global interrupt blocking

To configure the OS correctly the access to OS resources has to be specified for every function. The BSW Scheduler must be able to resolve the task context

*Description:* For every function (main, API, ISR) it SHALL be possible to describe the OS

<span id="page-32-0"></span>**[RS\_BSWMD\_00045] Publish resources needed from AUTOSAR Services**

*Description:* If a BSW module needs resources from AUTOSAR Services, the needs have to

*Rationale:* To allow the ECU Configuration activity of the AUTOSAR Services, the needs

5

33 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

from BSW and Application SW Components have to be captured.

implementation which need to be provided and integrated by the BSW

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

4

*Description:* For BSW modules that are hardware dependent (like the drivers) the supported

*Use Case:* When the supported hardware is specified a selection of drivers for a certain

**[RS\_BSWMD\_00001] Main source of information on BSW Module ECU Configu-**

*Use Case:* To be able to exchange BSW modules from different vendors only the specified

34 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

information can be used during the integration.

The BSWMD template SHALL provide means to describe - or reference to - the information needed for ECU Configuration activity and integration of a BSW module or cluster of BSW modules. This description formats SHALL be used for the ECU Configuration activity and integration along with the relevant BSW

By selecting the BSWMD of a BSW module's implementation, the necessary information for the ECU Configuration activity and integration of that module SHALL be available. When delivering several BSW modules in a cluster the BSWMD template SHALL support the integration of this cluster. However this description format might not formalize all aspects needed for taking integration

*Rationale:* Certain software modules can only be integrated on specific hardware. *Dependencies:* The characterization SHOULD be done by referencing the ECU Resource

*Use Case:* When a BSW module requires some NVRAM space it has to provide a description of the attributes this NVRAM has to have.

**[RS\_BSWMD\_00026] Description of supported hardware** d

hardware SHALL be described.

hardware can be provided.

Description.

<span id="page-33-0"></span>**4.4 Requirements on the Template**

SWS documents.

decisions (e.g. scheduling).

–

**ration activity and integration** d

*Dependencies:* [\[RS\\_BSWMD\\_00014\]](#page-15-1)

–

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

c

c

–

<span id="page-34-0"></span>**[RS\_BSWMD\_00008] BSW Module Description SHALL be tool processable**

*Description:* Work products based on the BSWMD template SHALL be readable and

The ICS SHALL be extractable from the BSWMD.

*Rationale:* The ECU Configuration activity of an ECU SHALL be supported by tools with

<span id="page-34-1"></span>**[RS\_BSWMD\_00028] Development according to the AUTOSAR Generic Structure**

*Description:* The UML representation of the BSWMD template SHALL be developed according to the AUTOSAR Generic Structure Template. *Rationale:* The experience and tools already available for the AUTOSAR Metamodeling

*Use Case:* The template for the BSWMD is similar to other templates already done with

<span id="page-34-2"></span>**[RS\_BSWMD\_00029] Transformation of BSWMD template modeling according to**

*Rationale:* The experience and tools already available for the AUTOSAR Modeling SHALL

*Use Case:* The template for the BSWMD is similar to other templates already done with

35 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

the AUTOSAR Metamodeling Guide.

AUTOSAR XML Schema Production Rules [\[5\]](#page-5-4)

The XML representation for the BSWMD template SHALL be derived from its UML representation according to the AUTOSAR XML Schema Production

the AUTOSAR Generic Structure Template.

AUTOSAR Generic Structure Template [\[4\]](#page-5-3)

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-10-5)

–

processable by tools.

SHALL be reused.

**the AUTOSAR XML Schema Production Rules** d

Rules.

be reused.

the BSWMD as one input.

*Use Case:* ECU Configuration activity will have to have tool support.

d

c

*Dependencies:* –

**Template document** d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

*Supporting Material:*

<span id="page-35-0"></span>**5 Change History**

**Id Heading**

<span id="page-35-2"></span>**5.1.1 Added Requirements in R4.0.1**

[\[RS\\_BSWMD\\_00015\]](#page-31-1) Timing requirements

[\[RS\\_BSWMD\\_00051\]](#page-20-0) Description of libraries

[\[RS\\_BSWMD\\_00044\]](#page-20-1) Description of generated artifacts

[\[RS\\_BSWMD\\_00052\]](#page-21-1) Description of the generated RTE

[\[RS\\_BSWMD\\_00055\]](#page-24-1) Simultaneous Mode transitions

nents [RS\_BSWMD\_00061] Support for Debugging of variables

<span id="page-35-3"></span>**5.1.2 Changed Requirements in R4.0.1**

[\[RS\\_BSWMD\\_00010\]](#page-14-0) Compiler version and settings [\[RS\\_BSWMD\\_00014\]](#page-15-1) Support of BSW Module clusters [\[RS\\_BSWMD\\_00025\]](#page-15-0) Support for shipment information

ment

[\[RS\\_BSWMD\\_00027\]](#page-18-1) Provide Vendor-Specific Module Definition

[\[RS\\_BSWMD\\_00035\]](#page-17-0) Provide Standardized Module Definition [\[RS\\_BSWMD\\_00040\]](#page-12-1) Identification of required API and functions

[\[RS\\_BSWMD\\_00048\]](#page-19-1) Tagging of Vendor-Specific Module Definition

sistence Rules for XML [\[RS\\_BSWMD\\_00032\]](#page-17-1) Recommended ECU Configuration Values [\[RS\\_BSWMD\\_00033\]](#page-16-1) Pre-configured ECU Configuration Values

[\[RS\\_BSWMD\\_00041\]](#page-12-2) Declaration of the provided API argument data types [\[RS\\_BSWMD\\_00042\]](#page-13-1) Description of the required API argument data types [\[RS\\_BSWMD\\_00043\]](#page-11-2) Support description of common published information [\[RS\\_BSWMD\\_00047\]](#page-19-0) Modeling of call-chain dependencies between BSW Modules

**Id Heading**

[\[RS\\_BSWMD\\_00049\]](#page-20-2) Describe optional and required elements

[\[RS\\_BSWMD\\_00053\]](#page-23-1) Cyclic time based scheduling of BSW Main Functions [\[RS\\_BSWMD\\_00054\]](#page-24-0) Mode Switches for BSW modules shall be supported

[\[RS\\_BSWMD\\_00059\]](#page-26-0) API for Triggering BSW modules by Triggered Events

[\[RS\\_BSWMD\\_00060\]](#page-26-1) Support exclusive areas in BSW Modules and Application Software Compo-

**Table 5.1: Added SRS Items in R4.0.1**

[\[RS\\_BSWMD\\_00028\]](#page-34-1) Development according to the AUTOSAR Generic Structure Template docu-

[\[RS\\_BSWMD\\_00029\]](#page-34-2) Transformation of BSWMD modeling according to the AUTOSAR Model Per-

[\[RS\\_BSWMD\\_00034\]](#page-16-2) ECU Configuration Editor and Generation supported tool version information

[\[RS\\_BSWMD\\_00050\]](#page-18-2) Allow vendor-specific modification of Standardized Module Definition

**Table 5.2: Changed SRS Items in R4.0.1**

36 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

[\[RS\\_BSWMD\\_00056\]](#page-25-0) API for Mode switch notification of BSW modules [\[RS\\_BSWMD\\_00057\]](#page-25-1) Triggering of BSW Main Functions by Triggered Events

[\[RS\\_BSWMD\\_00058\]](#page-25-2) Synchronized Triggering by Triggered Events

[\[RS\\_BSWMD\\_00062\]](#page-21-0) Provide Measurement and Calibration Support

<span id="page-35-1"></span>**5.1 Change History for AUTOSAR R4.0.1 against R3.1.5**

<span id="page-36-0"></span>**5.1.3 Deleted Requirements in 4.0.1**

<span id="page-36-2"></span>**5.2.1 Changed Requirements in R4.1.1**

<span id="page-36-3"></span>**5.2.2 Added Requirements in R4.1.1**

<span id="page-36-4"></span>**5.2.3 Deleted Requirements in 4.1.1**

<span id="page-36-6"></span>**5.3.1 Added Requirements in 4.2.1**

<span id="page-36-7"></span>**5.3.2 Changed Requirements in 4.2.1**

[\[RS\\_BSWMD\\_00010\]](#page-14-0) Compiler version and settings

[\[RS\\_BSWMD\\_00011\]](#page-13-0) Guaranteed execution context of API calls

**Id Heading**

tities [\[RS\\_BSWMD\\_00065\]](#page-22-2) Provide Rapid Prototyping Support

**Id Heading**

**Id Heading**

<span id="page-36-1"></span>**5.2 Change History for AUTOSAR R4.1.1 against R4.0.3**

[\[RS\\_BSWMD\\_00063\]](#page-27-0) Allow enabling of providing Activating Bsw Event API

[\[RS\\_BSWMD\\_00066\]](#page-28-0) BSW inter-partition client-server communication [\[RS\\_BSWMD\\_00067\]](#page-28-1) BSW inter-partition sender-receiver communication [\[RS\\_BSWMD\\_00068\]](#page-29-0) BSW Service Execution on Local or Remote Partition

[\[RS\\_BSWMD\\_00005\]](#page-30-2) Make requirements applicable for Application Software Components as well. [\[RS\\_BSWMD\\_00031\]](#page-30-1) Make requirements applicable for Application Software Components as well.

**Table 5.3: Added SRS Items in R4.1.1**

[\[RS\\_BSWMD\\_00064\]](#page-27-1) Support optional configuration of ExclusiveArea usage within BSWModuleEn-

**Table 5.4: Added SRS Items in R4.0.4**

[\[RS\\_BSWMD\\_00069\]](#page-23-2) Configuration for production errors and extended production errors

<span id="page-36-5"></span>**5.3 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[RS\\_BSWMD\\_00005\]](#page-30-2) Description of the memory needs of the software implementation

37 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

none

none

none

[\[RS\\_BSWMD\\_00013\]](#page-16-0) Describe configuration class of ECU Configuration Parameters

[\[RS\\_BSWMD\\_00025\]](#page-15-0) Support for shipment information

[\[RS\\_BSWMD\\_00037\]](#page-14-2) Needed libraries

[\[RS\\_BSWMD\\_00051\]](#page-20-0) Description of libraries

[\[RS\\_BSWMD\\_00055\]](#page-24-1) Simultaneous Mode transitions

nents [RS\_BSWMD\_00061] Support for Debugging of variables

tities [\[RS\\_BSWMD\\_00065\]](#page-22-2) Provide Rapid Prototyping Support

<span id="page-37-0"></span>**5.3.3 Deleted Requirements in 4.2.1**

<span id="page-37-2"></span>**5.4.1 Added Requirements in 4.2.2**

<span id="page-37-3"></span>**5.4.2 Changed Requirements in 4.2.2**

[RS\_BSWMD\_00061] Support for Debugging of variables

**Id Heading**

none

none

[\[RS\\_BSWMD\\_00031\]](#page-30-1) Description of used memory section names

[\[RS\\_BSWMD\\_00039\]](#page-12-0) Identification of implemented API and functions [\[RS\\_BSWMD\\_00040\]](#page-12-1) Identification of required API and functions

[\[RS\\_BSWMD\\_00043\]](#page-11-2) Support description of common published information [\[RS\\_BSWMD\\_00045\]](#page-32-0) Publish resources needed from AUTOSAR Services

[\[RS\\_BSWMD\\_00053\]](#page-23-1) Cyclic time based scheduling of BSW Main Functions [\[RS\\_BSWMD\\_00054\]](#page-24-0) Mode Switches for BSW modules shall be supported

[\[RS\\_BSWMD\\_00059\]](#page-26-0) API for Triggering BSW modules by Triggered Events

[\[RS\\_BSWMD\\_00060\]](#page-26-1) Support exclusive areas in BSW Modules and Application Software Compo-

[\[RS\\_BSWMD\\_00064\]](#page-27-1) Support optional configuration of ExclusiveArea usage within BSWModuleEn-

**Table 5.5: Changed Traceables in 4.2.1**

**Table 5.6: Changed Traceables in 4.2.2**

38 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

[\[RS\\_BSWMD\\_00056\]](#page-25-0) API for Mode switch notification of BSW modules [\[RS\\_BSWMD\\_00057\]](#page-25-1) Triggering of BSW Main Functions by Triggered Events

[\[RS\\_BSWMD\\_00058\]](#page-25-2) Simultaneous Triggering by Triggered Events

[\[RS\\_BSWMD\\_00062\]](#page-21-0) Provide Measurement and Calibration Support [\[RS\\_BSWMD\\_00063\]](#page-27-0) Allow enabling of providing Activating Bsw Event API

[\[RS\\_BSWMD\\_00066\]](#page-28-0) BSW inter-partition client-server communication [\[RS\\_BSWMD\\_00067\]](#page-28-1) BSW inter-partition sender-receiver communication [\[RS\\_BSWMD\\_00068\]](#page-29-0) BSW Service Execution on Local or Remote Partition

<span id="page-37-1"></span>**5.4 Change History for AUTOSAR R4.2.2 against R4.2.1**

[\[RS\\_BSWMD\\_00038\]](#page-14-1) Required execution context of API calls

<span id="page-38-0"></span>**5.4.3 Deleted Requirements in 4.2.2**

<span id="page-38-2"></span>**5.5.1 Added Requirements in 4.3.0**

<span id="page-38-3"></span>**5.5.2 Changed Requirements in 4.3.0**

<span id="page-38-4"></span>**5.5.3 Deleted Requirements in 4.3.0**

<span id="page-38-6"></span>**5.6.1 Added Requirements in 4.3.1**

<span id="page-38-7"></span>**5.6.2 Changed Requirements in 4.3.1**

<span id="page-38-8"></span>**5.6.3 Deleted Requirements in 4.3.1**

none

none

none

[\[RS\\_BSWMD\\_00065\]](#page-22-2) Provide Rapid Prototyping Support

[RS\_BSWMD\_00061] Support for Debugging of variables

**Id Heading**

**Id Heading**

**Id Heading**

<span id="page-38-1"></span>**5.5 Change History for AUTOSAR R4.3.0 against R4.2.2**

[\[RS\\_BSWMD\\_00070\]](#page-22-0) Support post-build hooking tools for rapid prototyping [\[RS\\_BSWMD\\_00071\]](#page-22-1) Support service based by-passing for rapid prototyping

XML Schema Production Rules

<span id="page-38-5"></span>**5.6 Change History for AUTOSAR R4.3.1 against R4.3.0**

**Table 5.7: Added Traceables in 4.3.0**

[\[RS\\_BSWMD\\_00029\]](#page-34-2) Transformation of BSWMD template modeling according to the AUTOSAR

**Table 5.8: Changed Traceables in 4.3.0**

**Table 5.9: Deleted Traceables in 4.3.0**

39 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

none

<span id="page-39-0"></span>**5.7 Change History for AUTOSAR R4.4.0 against R4.3.1**

<span id="page-39-4"></span>**5.8 Change History for AUTOSAR R19-11 against R4.4.0**

<span id="page-39-8"></span>**5.9 Change History for AUTOSAR R20-11 against R19-11**

40 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

<span id="page-39-1"></span>**5.7.1 Added Requirements in 4.4.0**

<span id="page-39-2"></span>**5.7.2 Changed Requirements in 4.4.0**

<span id="page-39-3"></span>**5.7.3 Deleted Requirements in 4.4.0**

<span id="page-39-5"></span>**5.8.1 Added Requirements in 19-11**

<span id="page-39-6"></span>**5.8.2 Changed Requirements in 19-11**

<span id="page-39-7"></span>**5.8.3 Deleted Requirements in 19-11**

<span id="page-39-9"></span>**5.9.1 Added Requirements in R20-11**

<span id="page-39-10"></span>**5.9.2 Changed Requirements in R20-11**

none

none

none

none

none

none

none

none

<span id="page-40-0"></span>**5.9.3 Deleted Requirements in R20-11**

<span id="page-40-2"></span>**5.10.1 Added Requirements in R21-11**

<span id="page-40-3"></span>**5.10.2 Changed Requirements in R21-11**

<span id="page-40-4"></span>**5.10.3 Deleted Requirements in R21-11**

<span id="page-40-6"></span>**5.11.1 Added Requirements in R22-11**

<span id="page-40-7"></span>**5.11.2 Changed Requirements in R22-11**

[\[RS\\_BSWMD\\_00016\]](#page-31-0) Timing guarantees

<span id="page-40-8"></span>**5.11.3 Deleted Requirements in R22-11**

**Number Heading**

<span id="page-40-1"></span>**5.10 Change History for AUTOSAR R21-11 against R20-11**

<span id="page-40-5"></span>**5.11 Change History for AUTOSAR R22-11 against R21-11**

**Table 5.10: Changed Requirements in R22-11**

41 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

none

none

none

none

none

none

<span id="page-41-0"></span>**5.12 Change History for AUTOSAR R23-11 against R22-11**

<span id="page-41-4"></span>**5.13 Change History for AUTOSAR R24-11 against R23-11**

42 of 42 Document ID 86: AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

<span id="page-41-1"></span>**5.12.1 Added Requirements in R23-11**

<span id="page-41-2"></span>**5.12.2 Changed Requirements in R23-11**

<span id="page-41-3"></span>**5.12.3 Deleted Requirements in R23-11**

<span id="page-41-5"></span>**5.13.1 Added Requirements in R24-11**

<span id="page-41-6"></span>**5.13.2 Changed Requirements in R24-11**

<span id="page-41-7"></span>**5.13.3 Deleted Requirements in R24-11**

none

none

none

none

none

none