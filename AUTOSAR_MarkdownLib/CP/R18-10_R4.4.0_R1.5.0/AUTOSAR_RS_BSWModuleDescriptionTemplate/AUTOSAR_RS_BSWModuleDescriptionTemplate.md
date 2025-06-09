Module Description Template

• Editorial changes

• Editorial changes

• Removed Debugging support

• Added further rapid prototyping

and [\[RS\\_BSWMD\\_00071\]](#page-28-0).

[RS\_BSWMD\_00061].

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

• Layout update. • Tracing update.

• Layout update.

— AUTOSAR CONFIDENTIAL —

requirement [RS\_BSWMD\_00061].

support with [\[RS\\_BSWMD\\_00070\]](#page-27-0)

• Set Debugging support to obsolete

**Document Title** Requirements on Basic Software

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 086

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 48

Description Template

• Provide activating Event API • Specification of resource locking

• Make requirements applicable for

• Provide Rapid Prototyping Support

• Support configuration of production errors and extended production

• AUTOSAR Scheduler harmonization

• Added detailed change history

Added support for concepts:

• A2L Generation Support • Legal disclaimer revised

• BSW Service Availability on

Application Software Components as

behavior

Partitions

(chapter [5\)](#page-43-0)

• Triggered Event • Debugging

errors

Administration • Legal disclaimer revised

Administration • Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

well

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 48

Administration

Administration

Administration

Description Template

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 48

writing from the publisher.

Description Template

[1 Scope of this document](#page-7-0) 8

[2 Related Documentationn](#page-10-0) 11

[3 Requirements Tracing](#page-11-0) 12

[4 Requirements on BSW Module Description Template](#page-14-0) 15

[4.1 Published Information](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [\[RS\\_BSWMD\\_00043\] Support description of common published infor-](#page-14-2)

[\[RS\\_BSWMD\\_00024\] Support description of module specific published](#page-14-3)

[\[RS\\_BSWMD\\_00041\] Declaration of the provided API argument data](#page-15-2)

[\[RS\\_BSWMD\\_00034\] ECU Configuration Editor and Generation sup-](#page-19-1)

[\[RS\\_BSWMD\\_00013\] Describe configuration class of ECU Configura-](#page-19-2)

[\[RS\\_BSWMD\\_00050\] Allow vendor-specific modification of Standard-](#page-22-1)

[\[RS\\_BSWMD\\_00047\] Modeling of call-chain dependencies between](#page-25-0)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_BSWMD\\_00033\] Pre-configured ECU Configuration Values](#page-20-0) . . . . 21 [\[RS\\_BSWMD\\_00032\] Recommended ECU Configuration Values](#page-20-1) . . . . 21 [\[RS\\_BSWMD\\_00035\] Provide Standardized Module Definition](#page-22-0) . . . . . 23

[\[RS\\_BSWMD\\_00027\] Provide Vendor-Specific Module Definition](#page-22-2) . . . . 23 [\[RS\\_BSWMD\\_00007\] Provide vendor-specific published information](#page-23-0) . . 24 [\[RS\\_BSWMD\\_00048\] Tagging of Vendor-Specific Module Definition](#page-23-1) . . 24

[\[RS\\_BSWMD\\_00049\] Describe optional and required elements](#page-25-1) . . . . . 26 [\[RS\\_BSWMD\\_00044\] Description of generated artifacts](#page-25-2) . . . . . . . . . 26 [\[RS\\_BSWMD\\_00051\] Description of libraries](#page-26-0) . . . . . . . . . . . . . . . 27

[\[RS\\_BSWMD\\_00039\] Identification of implemented API and functions](#page-15-0) . 16 [\[RS\\_BSWMD\\_00040\] Identification of required API and functions](#page-15-1) . . . . 16

[\[RS\\_BSWMD\\_00042\] Description of the required API argument data types](#page-17-0) 18 [\[RS\\_BSWMD\\_00011\] Guaranteed execution context of API calls](#page-17-1) . . . . 18 [\[RS\\_BSWMD\\_00038\] Required execution context of API calls](#page-17-2) . . . . . . 18 [\[RS\\_BSWMD\\_00010\] Compiler version and settings](#page-18-0) . . . . . . . . . . . 19 [\[RS\\_BSWMD\\_00037\] Needed libraries](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [\[RS\\_BSWMD\\_00025\] Support for shipment information](#page-18-2) . . . . . . . . . 19 [\[RS\\_BSWMD\\_00014\] Support of BSW Module clusters](#page-19-0) . . . . . . . . . 20

[mation](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[information](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[types](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[ported tool version information](#page-19-1) . . . . . . . . . . . . . . . . . 20

[tion Parameters](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[ized Module Definition](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23

[BSW Modules](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[1.1 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Input Documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Specification Documents](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Abbreviations](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

4 of 48

Description Template

[\[RS\\_BSWMD\\_00052\] Description of the generated RTE](#page-26-1) . . . . . . . . . 27 [\[RS\\_BSWMD\\_00062\] Provide Measurement and Calibration Support](#page-26-2) . 27 [\[RS\\_BSWMD\\_00065\] Provide Rapid Prototyping Support](#page-27-1) . . . . . . . . 28

[typing](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[totyping](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[production errors](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29

[tions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[ported](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[Events](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[Events](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[plication Software Components](#page-32-1) . . . . . . . . . . . . . . . . . 33

[API](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[usage within BSWModuleEntities](#page-33-1) . . . . . . . . . . . . . . . 34

[tition](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[implementation](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[Configuration activity and integration](#page-40-2) . . . . . . . . . . . . . . 41

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[\[RS\\_BSWMD\\_00070\] Support post-build hooking tools for rapid proto-](#page-27-0)

[\[RS\\_BSWMD\\_00071\] Support service based by-passing for rapid pro-](#page-28-0)

[\[RS\\_BSWMD\\_00069\] Configuration for production errors and extended](#page-28-1)

[4.2 BSW Scheduling](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [\[RS\\_BSWMD\\_00053\] Cyclic time based scheduling of BSW Main Func-](#page-30-1)

[\[RS\\_BSWMD\\_00054\] Mode Switches for BSW modules shall be sup-](#page-30-2)

[\[RS\\_BSWMD\\_00057\] Triggering of BSW Main Functions by Triggered](#page-31-1)

[\[RS\\_BSWMD\\_00059\] API for Triggering BSW modules by Triggered](#page-32-0)

[\[RS\\_BSWMD\\_00060\] Support exclusive areas in BSW Modules and Ap-](#page-32-1)

[\[RS\\_BSWMD\\_00063\] Allow enabling of providing Activating Bsw Event](#page-33-0)

[\[RS\\_BSWMD\\_00064\] Support optional configuration of ExclusiveArea](#page-33-1)

[\[RS\\_BSWMD\\_00068\] BSW Service Execution on Local or Remote Par-](#page-35-0)

[4.3 Resources](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [\[RS\\_BSWMD\\_00005\] Description of the memory needs of the software](#page-36-1)

— AUTOSAR CONFIDENTIAL —

5 of 48

[\[RS\\_BSWMD\\_00066\] BSW inter-partition client-server communication](#page-34-0) . 35 [\[RS\\_BSWMD\\_00067\] BSW inter-partition sender-receiver communication](#page-34-1) 35

[\[RS\\_BSWMD\\_00031\] Description of used memory section names](#page-36-2) . . . 37 [\[RS\\_BSWMD\\_00009\] Description of peripheral register usage](#page-36-3) . . . . . 37 [\[RS\\_BSWMD\\_00016\] Timing guarantees](#page-37-0) . . . . . . . . . . . . . . . . . 38 [\[RS\\_BSWMD\\_00015\] Timing requirements](#page-37-1) . . . . . . . . . . . . . . . . 38 [\[RS\\_BSWMD\\_00030\] Publish resource needs for the BSW Scheduler](#page-39-0) . 40 [\[RS\\_BSWMD\\_00046\] Publish OS resource usage](#page-39-1) . . . . . . . . . . . . 40 [\[RS\\_BSWMD\\_00045\] Publish resources needed from AUTOSAR Services](#page-39-2) 40 [\[RS\\_BSWMD\\_00026\] Description of supported hardware](#page-40-0) . . . . . . . . 41 [4.4 Requirements on the Template](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [\[RS\\_BSWMD\\_00001\] Main source of information on BSW Module ECU](#page-40-2)

[\[RS\\_BSWMD\\_00055\] Simultaneous Mode transitions](#page-30-3) . . . . . . . . . . 31 [\[RS\\_BSWMD\\_00056\] API for Mode switch notification of BSW modules](#page-31-0) 32

[\[RS\\_BSWMD\\_00058\] Simultaneous Triggering by Triggered Events](#page-31-2) . . 32

Description Template

[\[RS\\_BSWMD\\_00008\] BSW Module Description SHALL be tool process-](#page-41-0)

[\[RS\\_BSWMD\\_00028\] Development according to the AUTOSAR](#page-41-1)

[\[RS\\_BSWMD\\_00029\] Transformation of BSWMD template modeling ac-](#page-41-2)

[5.1 Change History for AUTOSAR R4.0.1 against R3.1.5](#page-43-1) . . . . . . . . . . 44 [5.1.1 Added Traceables in R4.0.1](#page-43-2) . . . . . . . . . . . . . . . . . . . 44 [5.1.2 Changed Traceables in R4.0.1](#page-43-3) . . . . . . . . . . . . . . . . . 44 [5.1.3 Deleted Traceables in 4.0.1](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [5.2 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-44-1) . . . . . . . . . . 45 [5.2.1 Changed Traceables in R4.1.1](#page-44-2) . . . . . . . . . . . . . . . . . 45 [5.2.2 Added Traceables in R4.1.1](#page-44-3) . . . . . . . . . . . . . . . . . . . 45 [5.2.3 Deleted Traceables in 4.1.1](#page-44-4) . . . . . . . . . . . . . . . . . . . 45 [5.3 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-44-5) . . . . . . . . . . 45 [5.3.1 Added Traceables in 4.2.1](#page-44-6) . . . . . . . . . . . . . . . . . . . . 45 [5.3.2 Changed Traceables in 4.2.1](#page-44-7) . . . . . . . . . . . . . . . . . . 45 [5.3.3 Deleted Traceables in 4.2.1](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [5.4 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-45-1) . . . . . . . . . . 46 [5.4.1 Added Traceables in 4.2.2](#page-45-2) . . . . . . . . . . . . . . . . . . . . 46 [5.4.2 Changed Traceables in 4.2.2](#page-45-3) . . . . . . . . . . . . . . . . . . 46 [5.4.3 Deleted Traceables in 4.2.2](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [5.5 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-46-1) . . . . . . . . . . 47 [5.5.1 Added Traceables in 4.3.0](#page-46-2) . . . . . . . . . . . . . . . . . . . . 47 [5.5.2 Changed Traceables in 4.3.0](#page-46-3) . . . . . . . . . . . . . . . . . . 47 [5.5.3 Deleted Traceables in 4.3.0](#page-46-4) . . . . . . . . . . . . . . . . . . . 47 [5.6 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-46-5) . . . . . . . . . . 47 [5.6.1 Added Traceables in 4.3.1](#page-46-6) . . . . . . . . . . . . . . . . . . . . 47 [5.6.2 Changed Traceables in 4.3.1](#page-46-7) . . . . . . . . . . . . . . . . . . 47 [5.6.3 Deleted Traceables in 4.3.1](#page-46-8) . . . . . . . . . . . . . . . . . . . 47 [5.7 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-47-0) . . . . . . . . . . 48 [5.7.1 Added Traceables in 4.4.0](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [5.7.2 Changed Traceables in 4.4.0](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [5.7.3 Deleted Traceables in 4.4.0](#page-47-3) . . . . . . . . . . . . . . . . . . . 48

[5 Change History](#page-43-0) 44

**References**

<span id="page-5-0"></span>[1] Methodology

6 of 48

AUTOSAR\_TR\_Methodology

<span id="page-5-1"></span>[2] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[able](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[Generic Structure Template document](#page-41-1) . . . . . . . . . . . . . 42

[cording to the AUTOSAR XML Schema Production Rules](#page-41-2) . . 42

Description Template

<span id="page-6-0"></span>[3] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-6-4"></span>[7] General Requirements on Basic Software Modules

<span id="page-6-1"></span>[4] Generic Structure Template

<span id="page-6-3"></span>[6] Standardization Template

AUTOSAR\_SRS\_RTE

AUTOSAR\_TR\_Glossary

<span id="page-6-8"></span>[11] Specification of ECU Configuration

<span id="page-6-10"></span>[13] Specification of Memory Mapping

<span id="page-6-12"></span>[15] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-6-7"></span>[10] Glossary

7 of 48

<span id="page-6-2"></span>[5] XML Schema Production Rules

AUTOSAR\_SRS\_BSWGeneral

<span id="page-6-5"></span>[8] Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

<span id="page-6-6"></span>[9] Requirements on Runtime Environment

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_SWS\_MemoryMapping

<span id="page-6-11"></span>[14] Requirements on Software Component Template AUTOSAR\_RS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-6-9"></span>[12] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

Description Template

<span id="page-7-0"></span>**1 Scope of this document**

described in the specification.

open for the integrator to choose.

ule specification.

according BSWMD.

8 of 48

template (BSWMD-T).

BSW modules.

This document collects the requirements on the Basic Software Module Description

The main goal of the BSWMD-T is to provide the scheme for the BSWMD. The BSWMD holds information about an implementation of a BSW module or cluster to support the integration on an ECU. Another use-case is to support of the conformance tests of

Three stages of a BSW module can be distinguished in the methodology:

tings (applicable to hardware dependent modules only).

In figure [1.1](#page-8-0) the inputs to the activity "Configure ECU" are shown:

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

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Description Template

Generate BSW Code

sible to update the BSWMD after the BSW Module has been configured and generated

One example of a highly configurable BSW Module is the RTE which is almost completely generated and the initial BSWMD - delivered with the unconfigured RTE - can

completely generated and the initial BSWMD - delivered with the unconfigured RTE –

But after the RTE is configured its BSWMD can be updated to contain descriptions of the actual to be generated RTE. This updated BSWMD can then be used to aid in the

> ECU Configuration Description

<span id="page-8-0"></span>**Figure 1-1: Overview ECU Configuration** 

The BSWMD-template specifies which content the actual Basic Software Module Description (BSWMD) is able to provide. From a technical point of view the template

The BSWMD-template specifies which content the actual Basic Software Module Description (BSWMD) is able to provide. From a technical point of view the template is

**Figure 1.1: Overview AUTOSAR Methodology [\[1\]](#page-5-0)**

The actual Basic Software Module Descriptions are XML files which conform to the

The actual Basic Software Module Descriptions are XML files which conform to the

6 of 30 Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate - AUTOSAR confidential -

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

is provided as a document [13] and a XML schema [14] (see also [4] and [5]).

Update BSW-Module Description

provided as a document [\[2\]](#page-5-1) and a XML schema [\[3\]](#page-6-0) (see also [\[4\]](#page-6-1) and [\[5\]](#page-6-2)).

One example of a highly configurable BSW Module is the RTE which is almost

can not describe all possible configurations of the RTE in a formal way.

But after the RTE is configured its BSWMD can be updated to contain descriptions of the actual to be generated RTE. This updated BSWMD can then be used to aid in the

to provide more specific information about the configured BSW Module.

not describe all possible configurations of the RTE in a formal way.

configuration of other BSW Modules like Os, Debugger, Dlt.

configuration of other BSW Modules like Os, Debugger, Dlt.

Configure

ECU

Collection Of Available Software Components

ECU Extract Of System Description

BSW-Module Description

XML schema.

XML schema.

9 of 48

Description Template

.c and .h files

V1.1.1 R4.0 Rev 3

AUTOSAR CP Release 4.4.0

 Requirements on Basic Software Module Description Template

<span id="page-9-0"></span>**1.1 Document Conventions**

([\[6\]](#page-6-3)).

10 of 48

Traceability ([\[6\]](#page-6-3)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Description Template

<span id="page-10-0"></span>**2 Related Documentationn**

• Requirements on ECU Configuration [\[8\]](#page-6-5)

• AUTOSAR Generic Structure Template [\[4\]](#page-6-1)

• AUTOSAR XML Schema Production Rules [\[5\]](#page-6-2)

• AUTOSAR Methodology [\[1\]](#page-5-0)

<span id="page-10-2"></span>**2.2 Specification Documents**

• ECU Configuration Specification [\[11\]](#page-6-8)

<span id="page-10-3"></span>**2.3 Abbreviations**

11 of 48

ized and Vendor-Specific Module Definitions.

*Abbreviation Meaning* BSW Basic Software

• AUTOSAR Glossary [\[10\]](#page-6-7)

The following input documents have been used in the development of these require-

• General Requirements on Basic Software Modules [\[7\]](#page-6-4)

• AUTOSAR RTE Software Requirement Specification [\[9\]](#page-6-6)

The requirements collected in this document will be satisfied by:

• Specification of the BSW Module Description Template [\[2\]](#page-5-1)

This document implements most of the requirements stated here.

BSWMD Basic Software Module Description

ECUC ECU Configuration Values [\[11\]](#page-6-8)

ECUC-T ECU Configuration Template [\[11\]](#page-6-8)

BSWMD-T Basic Software Module Description Template

ECUC Parameter Definition ECU Configuration Parameter Definition [\[11\]](#page-6-8)

ICS Implementation Conformance Statement StMD Standardized Module Definition [\[11\]](#page-6-8) SWC Software Component Description SWC-T Software Component Template

VSMD Vendor-Specific Module Definition [\[11\]](#page-6-8)

**Table 2.1: Abbrevisations**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

This document provides specification and guidelines for the creation of Standard-

<span id="page-10-1"></span>**2.1 Input Documents**

ments:

Description Template

[\[RS\\_BSWMD\\_00031\]](#page-36-2)

[\[RS\\_BSWMD\\_00066\]](#page-34-0) [\[RS\\_BSWMD\\_00067\]](#page-34-1)

[\[RS\\_BSWMD\\_00039\]](#page-15-0) [\[RS\\_BSWMD\\_00040\]](#page-15-1)

[\[RS\\_BSWMD\\_00010\]](#page-18-0) [\[RS\\_BSWMD\\_00025\]](#page-18-2) [\[RS\\_BSWMD\\_00043\]](#page-14-2)

[\[RS\\_BSWMD\\_00005\]](#page-36-1) [\[RS\\_BSWMD\\_00011\]](#page-17-1) [\[RS\\_BSWMD\\_00038\]](#page-17-2) [\[RS\\_BSWMD\\_00053\]](#page-30-1) [\[RS\\_BSWMD\\_00054\]](#page-30-2) [\[RS\\_BSWMD\\_00055\]](#page-30-3) [\[RS\\_BSWMD\\_00056\]](#page-31-0) [\[RS\\_BSWMD\\_00057\]](#page-31-1) [\[RS\\_BSWMD\\_00058\]](#page-31-2) [\[RS\\_BSWMD\\_00059\]](#page-32-0) [\[RS\\_BSWMD\\_00060\]](#page-32-1) [\[RS\\_BSWMD\\_00063\]](#page-33-0) [\[RS\\_BSWMD\\_00064\]](#page-33-1) [\[RS\\_BSWMD\\_00066\]](#page-34-0) [\[RS\\_BSWMD\\_00067\]](#page-34-1) [\[RS\\_BSWMD\\_00068\]](#page-35-0)

[\[RS\\_BSWMD\\_00013\]](#page-19-2)

[\[RS\\_BSWMD\\_00013\]](#page-19-2)

[\[RS\\_BSWMD\\_00068\]](#page-35-0)

[\[RS\\_BSWMD\\_00066\]](#page-34-0) [\[RS\\_BSWMD\\_00067\]](#page-34-1) [\[RS\\_BSWMD\\_00068\]](#page-35-0)

[\[RS\\_BSWMD\\_00066\]](#page-34-0)

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-11-0"></span>**3 Requirements Tracing**

<span id="page-11-10"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a

<span id="page-11-6"></span>**[RS\_BRF\_00206]** AUTOSAR shall support

<span id="page-11-2"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a

<span id="page-11-1"></span>**[RS\_BRF\_01032]** AUTOSAR modules shall

<span id="page-11-3"></span>**[RS\_BRF\_01048]** AUTOSAR module design

<span id="page-11-4"></span>**[RS\_BRF\_01120]** AUTOSAR shall support

<span id="page-11-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support

<span id="page-11-9"></span>**[RS\_BRF\_01160]** AUTOSAR shall support

<span id="page-11-7"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall

<span id="page-11-8"></span>**[RS\_BRF\_01312]** AUTOSAR RTE shall

12 of 48

BSW data

start-up

**Requirement Description Satisfied by**

memory mapping mechanism

multi-core MCUs

provide meta data information

environment

modular design inside software layers

shall support modules to cooperate in a multitasking

re-flashing of configured

variants of configured BSW data resolved after system

BSW distribution on multi-core MCUs

support communication between OSApplications

support procedure-call

— AUTOSAR CONFIDENTIAL —

communication

ments of these.

The following table references the requirements specified in [\[12\]](#page-6-9) and links to the fulfill-

Description Template

[\[RS\\_BSWMD\\_00053\]](#page-30-1) [\[RS\\_BSWMD\\_00054\]](#page-30-2) [\[RS\\_BSWMD\\_00055\]](#page-30-3) [\[RS\\_BSWMD\\_00056\]](#page-31-0) [\[RS\\_BSWMD\\_00057\]](#page-31-1) [\[RS\\_BSWMD\\_00058\]](#page-31-2) [\[RS\\_BSWMD\\_00059\]](#page-32-0) [\[RS\\_BSWMD\\_00060\]](#page-32-1)

[\[RS\\_BSWMD\\_00057\]](#page-31-1) [\[RS\\_BSWMD\\_00058\]](#page-31-2) [\[RS\\_BSWMD\\_00059\]](#page-32-0)

[\[RS\\_BSWMD\\_00060\]](#page-32-1) [\[RS\\_BSWMD\\_00064\]](#page-33-1)

[\[RS\\_BSWMD\\_00062\]](#page-26-2)

[\[RS\\_BSWMD\\_00065\]](#page-27-1)

[\[RS\\_BSWMD\\_00045\]](#page-39-2)

[\[RS\\_BSWMD\\_00054\]](#page-30-2) [\[RS\\_BSWMD\\_00055\]](#page-30-3) [\[RS\\_BSWMD\\_00056\]](#page-31-0)

[\[RS\\_BSWMD\\_00054\]](#page-30-2) [\[RS\\_BSWMD\\_00055\]](#page-30-3) [\[RS\\_BSWMD\\_00056\]](#page-31-0)

[\[RS\\_BSWMD\\_00054\]](#page-30-2) [\[RS\\_BSWMD\\_00055\]](#page-30-3) [\[RS\\_BSWMD\\_00056\]](#page-31-0)

[\[RS\\_BSWMD\\_00054\]](#page-30-2)

[\[RS\\_BSWMD\\_00060\]](#page-32-1)

[\[RS\\_BSWMD\\_00037\]](#page-18-1) [\[RS\\_BSWMD\\_00051\]](#page-26-0)

[\[RS\\_BSWMD\\_00062\]](#page-26-2)

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-12-4"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall

<span id="page-12-9"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall

<span id="page-12-10"></span>**[RS\_BRF\_01360]** AUTOSAR RTE shall

<span id="page-12-1"></span>**[RS\_BRF\_01368]** AUTOSAR RTE shall

<span id="page-12-3"></span>**[RS\_BRF\_01392]** AUTOSAR RTE shall

<span id="page-12-12"></span>**[RS\_BRF\_01416]** AUTOSAR services shall

<span id="page-12-5"></span>**[RS\_BRF\_01448]** AUTOSAR services shall

<span id="page-12-6"></span>**[RS\_BRF\_01472]** AUTOSAR shall support

<span id="page-12-7"></span>**[RS\_BRF\_01480]** AUTOSAR shall support

<span id="page-12-8"></span>**[RS\_BRF\_01520]** AUTOSAR RTE shall

<span id="page-12-11"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE

<span id="page-12-0"></span>**[RS\_BRF\_02072]** AUTOSAR shall provide

modules

schedule SWC and BSW

support scheduling of executable entities on defined events

support explicit protection mechanisms against concurrent access

support calibration data

support a bypass implementation

memory data

management

mode switch

libraries

calibration data

<span id="page-12-2"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall

13 of 48

shall ensure data consistency

modes

support standardized handling of non-volatile

support mode and state

software component local modes, ECU global modes, and system wide modes

automatically adapt the runnable management on a

generic functionality which is in wide use in the automotive domain as

provide external access to internal configuration and

— AUTOSAR CONFIDENTIAL —

Description Template

[\[RS\\_BSWMD\\_00008\]](#page-41-0)

<span id="page-13-0"></span>**[SRS\_BSW\_00159]** All modules of the

14 of 48

AUTOSAR Basic Software shall support a tool based

**Table 3.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

configuration

Description Template

<span id="page-14-0"></span>**4 Requirements on BSW Module Description**

the respective BSW SWS.

the respective BSW SWS.

*Dependencies:* [\[RS\\_BSWMD\\_00007\]](#page-23-0), [\[RS\\_BSWMD\\_00043\]](#page-14-2)

information.

NvM).

MemIf).

–

common published information.

<span id="page-14-2"></span>**[RS\_BSWMD\_00043] Support description of common published information** d

*Use Case:* Providing common published information like: Module VERSION, REVISION

**[RS\_BSWMD\_00024] Support description of module specific published informa-**

Make the values of hardware dependent information like: EEPROM-ERASE-TIME or the width of API parameters like

— AUTOSAR CONFIDENTIAL —

number or AUTOSAR specification number.

The BSWMD template SHALL provide means to describe the common published information provided by BSW module implementations according to

Configuration tools SHALL be able to read the common published information of a BSW implementation, as ECU Configuration Values may depend on

The BSWMD template SHALL provide means to describe the module specific published information provided by BSW module implementations according to

Configuration tools SHALL be able to read the published information of a BSW implementation as ECU Configuration Values may depend on published

Make the value of MEMIF\_BROADCAST\_ID available to other modules (e.g. to

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

EEP-IF-ADDRESSTYPE (uint8, 16, 32) available to other modules (e.g. to

**Template**

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

15 of 48

**tion** d

<span id="page-14-3"></span>c*[\(RS\\_BRF\\_01032\)](#page-11-1)*

*Type:* valid

<span id="page-14-1"></span>**4.1 Published Information**

*Dependencies:* [\[RS\\_BSWMD\\_00024\]](#page-14-3)

–

Description Template

<span id="page-15-0"></span>**[RS\_BSWMD\_00039] Identification of implemented API and functions** d

*Description:* Describes which API and functions are actually implemented by the BSW

*Use Case:* Conformance of a module (cluster) can only be attested for the functionality

that a module/cluster actually provides.

**[RS\_BSWMD\_00040] Identification of required API and functions** d

*Description:* Describes which API and functions of other modules this implementation

*Dependencies:* [\[RS\\_BSWMD\\_00039\]](#page-15-0), [\[RS\\_BSWMD\\_00041\]](#page-15-2), [\[RS\\_BSWMD\\_00047\]](#page-25-0)

*Rationale:* Support the integration by listing the actually needed APIs which are used by

*Use Case:* Check whether the provided API, functions and operation signatures of other

**[RS\_BSWMD\_00041] Declaration of the provided API argument data types** d

been left open in the specification documents.

implemented data types need to be described.

used in the actual implementation.

modules match the requirements of the BSW module implementation.

Description of the actual data types used by the implementation for API function arguments and ECU Configuration Parameter Definitions which have

to be used for the implementation. To allow the integration the actually

5

— AUTOSAR CONFIDENTIAL —

The specifications of the BSW modules in some cases do not fix the data type

If the BSW SWS does specify an API argument to be either UInt8 or UInt16 the BSWMD template SHALL provide means to describe which type has been

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

The specifications of the BSW modules allow implementing only a subset of the specified APIs and functions. Which subset is actually implemented SHALL be

*Type:* valid

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

16 of 48

<span id="page-15-2"></span>c*[\(RS\\_BRF\\_01016\)](#page-11-2)*

*Type:* valid

*Dependencies:* –

<span id="page-15-1"></span>c*[\(RS\\_BRF\\_01016\)](#page-11-2)*

*Type:* valid

module/cluster.

*Dependencies:* [\[RS\\_BSWMD\\_00040\]](#page-15-1), [\[RS\\_BSWMD\\_00041\]](#page-15-2)

described.

requires.

–

this implementation.

–

Description Template

4

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Supporting Material:*

c*()*

17 of 48

–

Description Template

<span id="page-17-0"></span>**[RS\_BSWMD\_00042] Description of the required API argument data types** d

*Description:* Description of the actual data types required by the implementation for API

implemented data types need to be described.

**[RS\_BSWMD\_00011] Guaranteed execution context of API calls** d

time and available instructions.

<span id="page-17-2"></span>**[RS\_BSWMD\_00038] Required execution context of API calls** d

*Description:* A BSWMD template SHALL provide means to define the context for each provided API function in which it shall be invoked.

*Rationale:* If both, the caller and the callee specify the context of the call it is possible to detect invalid call chains during ECU configuration activity.

5

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Dependencies:* [\[RS\\_BSWMD\\_00038\]](#page-17-2), [\[RS\\_BSWMD\\_00040\]](#page-15-1)

*Dependencies:* [\[RS\\_BSWMD\\_00011\]](#page-17-1), [\[RS\\_BSWMD\\_00039\]](#page-15-0)

*Description:* For API calls to other modules it SHALL be possible to describe whether the call will be executed in interrupt context by the caller.

detect invalid call chains during ECU configuration activity.

the actual implementation.

function arguments which have been left open in the specification documents.

The specifications of the BSW modules in some cases do not fix the data type to be used for the implementation. To allow the integration these actually

If the BSW SWS does specify an API argument to be either UInt8 or UInt16 the BSWMD template SHALL provide means to describe which type is expected in

If both, the caller and the callee specify the context of the call it is possible to

If a call is happening in interrupt context it has some restrictions on execution

The RTE Generator needs to know the context of calls from the BSW services to be able to decouple interrupt context from the application SW-Components.

The Com module expects the notifications from PduR happening in task context, but the PduR just handles the interrupt context which is coming from

the CanIf. This is an invalid configuration and shall be detected.

*Type:* valid

*Dependencies:* –

*Type:* valid

–

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

18 of 48

c*[\(RS\\_BRF\\_01048\)](#page-11-3)*

*Type:* valid

<span id="page-17-1"></span>c*()*

Description Template

4

the CanIf. This is an invalid configuration and shall be detected.

The Com module expects the notifications from PduR happening in task context, but the PduR just handles the interrupt context which is coming from

It SHALL be possible to describe the actual compiler (vendor, version), and its settings, which has been used for object code delivery or which needs to be

When BSW is delivered as object code the integrator needs to know how the

Object code compiled with different compilers may have issues in the stack structure. Therefore the used compiler and its settings have to be described in

It SHALL be possible to describe which libraries (vendor and version) have been used for object code deliveries or which need to be included for source

If it is delivered as source code, the code may need a specific version of

When a BSW module is delivered as object code the integrator needs to know

If several BSW modules use the same library it only needs to be present on the

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Describe the used libraries and version in order to be able to detect whether the libraries used by several BSW module implementations are not compatible.

— AUTOSAR CONFIDENTIAL —

If it is delivered as source code, the code is often provided for specific

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

19 of 48

c*[\(RS\\_BRF\\_02072\)](#page-12-0)*

c*[\(RS\\_BRF\\_01048\)](#page-11-3)*

*Type:* valid

*Dependencies:* –

<span id="page-18-1"></span>c*[\(RS\\_BRF\\_01032\)](#page-11-1)*

*Type:* valid

*Dependencies:* –

–

–

**[RS\_BSWMD\_00037] Needed libraries** d

code deliveries.

ECU once.

–

expected libraries only.

<span id="page-18-2"></span>**[RS\_BSWMD\_00025] Support for shipment information** d

<span id="page-18-0"></span>**[RS\_BSWMD\_00010] Compiler version and settings** d

used for source code delivery.

object code has been compiled.

order to detect such inconsistencies.

how the object code has to be integrated.

compilers and versions.

Description Template

*Description:* The BSWMD template SHALL support the description which files (source,

*Rationale:* Describe which artifacts are shipped in the delivery of the BSW module.

*Description:* Support the description of BSW module clusters which implement several BSW

functionality) are actually supported by the object under test.

**[RS\_BSWMD\_00034] ECU Configuration Editor and Generation supported tool**

*Description:* It SHALL be possible to describe the supported ECU Configuration editor and

*Rationale:* When a BSW module is delivered the integrator needs to know which editing and generation tools can be used to configure the BSW.

— AUTOSAR CONFIDENTIAL —

Since the BSW module implementation may need some vendor-specific ECU

This requirement does not exclude tools not explicitly listed from working with

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Configuration Parameter handling it SHALL be possible to state which

generator tool (vendor, version) and its settings.

generator can cope with these extensions.

the specific XML file.

Delivery of the whole AUTOSAR BSW in a single implementation.

*Use Case:* Delivery of complete COM stack in a single implementation.

AUTOSAR allows integrating several BSW modules (or even the whole BSW including the AUTOSAR Services) in a single cluster, treating this BSW cluster

It must be known how the cluster interacts with other modules / clusters in order

Tests for clusters must know what parts (operation signatures and configurable

*Use Case:* Check for completeness of the delivered artifacts before integration.

<span id="page-19-0"></span>**[RS\_BSWMD\_00014] Support of BSW Module clusters** d

object, documentation) are included in the delivery of the BSW module.

*Type:* valid

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-19-1"></span>c*()*

c*[\(RS\\_BRF\\_01032\)](#page-11-1)*

*Type:* valid

*Dependencies:* –

**version information** d

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-19-2"></span>c*()*

20 of 48

*Dependencies:* [\[RS\\_BSWMD\\_00044\]](#page-25-2)

–

modules.

as one entity.

to integrate it.

–

Description Template

**[RS\_BSWMD\_00013] Describe configuration class of ECU Configuration Param-**

*Rationale:* An ECU Configuration Parameter needs to be handled differently depending on

*Use Case:* The ECU Configuration editor SHALL be able to only allow changes on the post-build time ECU Configuration Parameters.

*Description:* The BSWMD template SHALL allow specifying a set of ECU Configuration

Values which have been set to fixed values by the implementation.

altered by the BSW module integrator, since they are fixed by the

*Use Case:* A value may be fixed for different reasons. E.g. all pre-compile parameters are

*Description:* The BSWMD template SHALL allow specifying a set of ECU Configuration Values which are recommended by the implementation. 5

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Pre-configured ECU Configuration Values contain values which cannot be

These pre-configured ECU Configuration Values shall be copied into the ECU Configuration Values of the actual BSW module as part of the base module configuration once the module implementation has been chosen [\[11\]](#page-6-8).

to describe which alternative has been chosen.

<span id="page-20-0"></span>**[RS\_BSWMD\_00033] Pre-configured ECU Configuration Values** d

its configuration class.

When the actual implementation of a BSW module has the freedom to choose the configuration class (pre-compile, link-time, post-build) it SHALL be possible

**eters** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

21 of 48

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

–

c*[\(RS\\_BRF\\_01120,](#page-11-4) [RS\\_BRF\\_01136\)](#page-11-5)*

–

implementation.

fixed in object code deliveries.

<span id="page-20-1"></span>**[RS\_BSWMD\_00032] Recommended ECU Configuration Values** d

Description Template

4

Configuration Parameter values in each container [\[11\]](#page-6-8).

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

module implementation has been chosen.

These Recommended ECU Configuration Values may hold the ECU

Configuration Values recommended by the implementer and may be copied into the ECU Configuration Values of the BSW module as base, once the BSW

The Recommended ECU Configuration Values are more flexible than default values, since they allow defining several container instances with different ECU

Allow BSW vendors to deliver a partial or complete ECU Configuration Values file of the BSW module together with the implementation. This eases the work of the integrator who only needs to fill in the missing ECU Configuration Values.

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

22 of 48

*Dependencies:* –

–

Description Template

<span id="page-22-0"></span>**[RS\_BSWMD\_00035] Provide Standardized Module Definition** d

Standardized Module Definition.

certain BSW module implementation.

Module Definition is derived.

Module Definition.

has to be adapted to be 255.

<span id="page-22-2"></span>**[RS\_BSWMD\_00027] Provide Vendor-Specific Module Definition** d

Vendor-Specific Module Definition.

*Description:* The BSWMD template SHALL allow the definition of the module's

*Dependencies:* [\[RS\\_BSWMD\\_00035\]](#page-22-0)

–

*Description:* The BSWMD template SHALL allow the specification of the module's

*Use Case:* Provide information which Standardized Module Definition is used with a

**[RS\_BSWMD\_00050] Allow vendor-specific modification of Standardized Module**

*Description:* The BSWMD template SHALL allow modification to the Standardized Module

Definition in order to support implementation specific adaptations.

The BlockId of the NvRam manager may either be 8 or 16 bit. The

The Standardized Module Definition does specify the superset of possible values per configuration parameter. A certain implementation may restrict the actual applicable characteristics of individual elements in the Standardized

standardized parameter has a min value of 1 and a max value of 65535. An implementation may choose to support only the 8 bit values, so the max value

Additional configuration parameters are necessary because the Standardized Module Definition does not contain all relevant configuration parameters for certain module implementations. Due to the fact that the configuration

parameters are hardware dependent the specific implementation does require 5

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

5

— AUTOSAR CONFIDENTIAL —

The Standardized Module Definition is the base for the configuration of the BSW module. Out of the Standardized Module Definition the Vendor-Specific

*Type:* valid

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-23-1)

–

*Rationale:*

*Supporting Material:*

**Definition** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

23 of 48

*Type:* valid

c*()*

*Type:* valid

<span id="page-22-1"></span>c*()*

Description Template

4

settings (applicable to hardware dependent modules only).

Parameter Definition template SHALL be used [\[11\]](#page-6-8).

*Description:* BSWMD template SHALL support the definition of vendor-specific published

*Rationale:* Vendors may want to publish proprietary information for usage in their tool

<span id="page-23-0"></span>**[RS\_BSWMD\_00007] Provide vendor-specific published information** d

<span id="page-23-1"></span>**[RS\_BSWMD\_00048] Tagging of Vendor-Specific Module Definition** d

*Dependencies:* [\[RS\\_BSWMD\\_00035\]](#page-22-0), [\[RS\\_BSWMD\\_00027\]](#page-22-2), [\[RS\\_BSWMD\\_00007\]](#page-23-0)

*Description:* It SHALL be possible to distinguish between Standardized and Vendor-Specific

5

— AUTOSAR CONFIDENTIAL —

Since it is possible for vendors to add vendor specific ECU Configuration Parameters to the Standardized Module Definition those additions need to be

In order to check the Vendor-Specific Module Definition for conformance it needs to be described which ECU Configuration Parameters are standardized

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

distinguished from the standardized ECU Configuration Parameters.

The Vendor-Specific Module Definition specifies which configuration

additional configuration definition.

the BSW module.

information.

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-23-1), [\[RS\\_BSWMD\\_00024\]](#page-14-3)

[RS\_ECUC\_00002] [\[8\]](#page-6-5)

Module Definitions.

and which are vendor-specific.

chain.

*Dependencies:* [\[RS\\_BSWMD\\_00048\]](#page-23-1)

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

24 of 48

c*()*

*Type:* valid

*Type:* valid

c*()*

4

parameters and ranges are actually supported by a concrete implementation of

Vendor-specific configuration parameters may be added in order to allow the configuration of the module's behavior (applicable for all BSW modules), and/or to support the configuration of specific hardware elements, like special register

Describe vendor-specific published information on the actual implementation of the module based on the implemented target. Avoid proprietary means to provide such extensions by specifying a standardized way of description.

For the definition of Vendor-specific parameters the ECU Configuration

Description Template

4

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Supporting Material:*

c*()*

25 of 48

–

Description Template

<span id="page-25-0"></span>**[RS\_BSWMD\_00047] Modeling of call-chain dependencies between BSW Mod-**

*Description:* It SHALL be possible to describe which other API functions are invoked by a

*Rationale:* Needed when the OS is configured since OS resources must be mapped to the

*Use Case:* Derive which OS resources are used when a main function is invoked and this main function is invoking another API function, and so on.

*Description:* The BSWMD template SHALL provide means to describe optional and required

supported elements of one BSW module implementation.

elements, which shall be selected later by the integrator.

*Description:* Support the description of which artifacts a generation tool will create.

5

— AUTOSAR CONFIDENTIAL —

Due to the high configurability of the BSW modules - originating from the AUTOSAR specifications - there SHALL be means to describe the actually

Statement which optional elements a BSW module implementation supports. Shipment of a BSW module description for production use containing optional

Using a BSW module description which describes the standard including mandatory and optional elements as a reference for conformance checks of

The knowledge on which artifacts (header- and c-files, documentation) are generated by the BSW module's generation tool does support integration and

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

**ules** d

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

26 of 48

c*()*

c*()*

*Type:* valid

*Type:* valid

*Dependencies:* –

*Type:* valid

function.

*Dependencies:* [\[RS\\_BSWMD\\_00046\]](#page-39-1)

–

tasks that utilize them.

other BSW descriptions.

<span id="page-25-2"></span>**[RS\_BSWMD\_00044] Description of generated artifacts** d

build process.

*Dependencies:* [\[RS\\_BSWMD\\_00025\]](#page-18-2)

–

<span id="page-25-1"></span>**[RS\_BSWMD\_00049] Describe optional and required elements** d

elements of a BSW module implementation.

Description Template

4

*Use Case:* Generate the make-file based on the information from [\[RS\\_BSWMD\\_00025\]](#page-18-2)

*Description:* It SHALL be possible to describe libraries and their implementations.

Describe the provided APIs of libraries Describe the required APIs of libraries Describe the resource needs of libraries.

*Description:* It shall be possible to describe the attributes of the generated RTE.

Describe the generated VFB tracing functions. Describe the resource needs of the actual RTE.

<span id="page-26-2"></span>**[RS\_BSWMD\_00062] Provide Measurement and Calibration Support** d

*Rationale:* The RTE generator is capable of taking many decisions which are affecting the

Describe the used memory sections of the generated RTE.

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

Libraries are used to share code between several users in the BSW and in Application SW-Components. There SHALL be support for the selection and

and the generated artifacts.

<span id="page-26-0"></span>**[RS\_BSWMD\_00051] Description of libraries** d

integration of libraries.

<span id="page-26-1"></span>**[RS\_BSWMD\_00052] Description of the generated RTE** d

integration of the RTE on an ECU.

–

–

–

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_02072\)](#page-12-0)*

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*()*

27 of 48

c*()*

Description Template

The BSWMDT shall contain a support format for the description of

required by calibration and measurement tools.

RTE) must be made available too.

updated with the generated support data.

<span id="page-27-1"></span>**[RS\_BSWMD\_00065] Provide Rapid Prototyping Support** d

by rapid prototyping tools.

interact with the RTE.

BSWMD.

–

measurement and calibration data, which can be used (together with linker generated information) by external tools to generate the data descriptions

• For the code generated by the RTE, the contained calibration and measurements data are described in several "upstream" artifacts. An external tool shall be able to do the further processing out of a more

• The RTE generates support data for the measurement and calibration data as part of its own BSWMD, e.g. for data elements in ports.

• The RTE (or another tool) generates support data for measurement and calibration data which are declared locally in a module. The BSWMD is

The BSWMDT shall contain a support format for the description of rapid prototyping data, which can be used to generate the data descriptions required

For the code generated by the RTE, the contained rapid prototyping mechanism shall be described in order to allow rapid prototyping tooling to

*Use Case:* The RTE generates support data for rapid prototyping as part of its own

**[RS\_BSWMD\_00070] Support post-build hooking tools for rapid prototyping** d

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

simple artifact which contains only the relevant information. • An external tool must be able to determine memory addresses of measurement & calibration data. For this, the actual linker symbols of variables and parameters must be made available in the support format. • Information from the ECU configuration (e.g. calibration method by the

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

28 of 48

*Dependencies:* –

*Type:* valid

*Dependencies:* –

<span id="page-27-0"></span>c*[\(RS\\_BRF\\_01392\)](#page-12-3)*

–

c*[\(RS\\_BRF\\_01368,](#page-12-1) [RS\\_BRF\\_02200\)](#page-12-2)*

Description Template

The BSW module description template shall the support post-build hooking tools for rapid prototyping through the description of the implemented RP memory interface. The RP memory interface consists of unambiguous memory

The BSW module description template shall support the description of rapid prototyping service points and associated instances of events, executables and their access to data. In addition implemented enabling flags implementing conditional execution of executables prepared for rapid prototyping needs to be

To support the use of service-based bypass the service points inserted by RTE and the relationship to enabling flags and accessed data needs to be known by

The BSW module description template shall provide the capability to specify the demands on the configuration of Dem for all implemented production errors

• service needs for configuration of debounce counters (counting up/down), configuration of limits of these debounce counters etc., • specify whether the Diagnostic modules may request to delete errors. If

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

locations at which RP tools can modify the value subsequently used.

*Rationale:* Post-build hooking tools needs to identify the correct memory location to insert

**[RS\_BSWMD\_00071] Support service based by-passing for rapid prototyping** d

**[RS\_BSWMD\_00069] Configuration for production errors and extended produc-**

so, specify how and when errors may be reset. 5

— AUTOSAR CONFIDENTIAL —

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

the hook.

known.

–

the rapid prototyping tooling.

and extended production errors.

*Rationale:* Automatic configuration of Dem.

–

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**tion errors** d

*Description:*

*Use Case:*

29 of 48

*Type:* valid

*Dependencies:* –

<span id="page-28-1"></span>c*()*

*Dependencies:* – *Use Case:* –

<span id="page-28-0"></span>c*()*

Description Template

4

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[SWS\_BSW\_00001]

*Supporting Material:*

c*()*

30 of 48

Description Template

<span id="page-30-1"></span>**[RS\_BSWMD\_00053] Cyclic time based scheduling of BSW Main Functions** d

scheduling requirements of BSW Main Functions.

*Description:* The BSWMD template SHALL provide means to describe the cyclic time based

cyclic time based call based on the stated requirements.

*Use Case:* Call of the function "Com\_MainFunctionTx()" from the generated RTE to

**[RS\_BSWMD\_00054] Mode Switches for BSW modules shall be supported** d

*Description:* The BSWMD template SHALL provide means to describe Mode Switches for BSW modules and the requirements on the scheduling.

*Use Case:* Initialization and finalization phases (Mode provided by the EcuM)

Conditional scheduling of BSW Main Functions dependent on different

Different communication modes (Mode provided by the ComM)

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01320,](#page-12-4) [RS\\_BRF\\_01448,](#page-12-5) [RS\\_BRF\\_01472,](#page-12-6)*

5

— AUTOSAR CONFIDENTIAL —

The BSWMD template SHALL provide means to specify the required simultaneous switching of a Mode controlling BSW Modules and Application

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

achieve periodic sending of IPdus.

operating modes of the ECU. BSW Main Functions are scheduled dependent on modes activated by entering or exiting a mode activated at particular mode transitions

**[RS\_BSWMD\_00055] Simultaneous Mode transitions** d

Software Components.

The RTE Generator creates the scheduling for the whole ECU. Many BSW Modules rely on the cyclic time based call of their main functions in order to fulfill their functionality. The RTE Generator shall be able to implement the

<span id="page-30-0"></span>**4.2 BSW Scheduling**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

–

<span id="page-30-2"></span>c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01320\)](#page-12-4)*

–

<span id="page-30-3"></span>*[RS\\_BRF\\_01480,](#page-12-7) [RS\\_BRF\\_01520\)](#page-12-8)*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

31 of 48

Description Template

4

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01320,](#page-12-4) [RS\\_BRF\\_01448,](#page-12-5) [RS\\_BRF\\_01472,](#page-12-6)*

**[RS\_BSWMD\_00056] API for Mode switch notification of BSW modules** d

BswModuleEntity communicates modes.

*Description:* The BSWMD template SHALL provide means to describe that a particular

*Rationale:* The code generator for the BSW Scheduler shall generate the Mode Switch API used by the BSW module service as Mode Manager.

*Use Case:* EcuM communicates the ECU's operating state to all BSW modules via BSW

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01320,](#page-12-4) [RS\\_BRF\\_01448,](#page-12-5) [RS\\_BRF\\_01472,](#page-12-6)*

**[RS\_BSWMD\_00057] Triggering of BSW Main Functions by Triggered Events** d

BSW Main Functions by the occurrence of Triggered Events.

Restriction: This is only applicable for intra-ECU usage. *Rationale:* Sporadic and non timing based periodic activation of BSW Main Functions in

be executed after occurrence of the event.

*Use Case:* Angle periodic triggering of the ignition for a combustion engine.

<span id="page-31-2"></span>**[RS\_BSWMD\_00058] Simultaneous Triggering by Triggered Events** d

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

different BSW Modules.

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01328,](#page-12-9) [RS\\_BRF\\_01320\)](#page-12-4)*

The BSWMD template SHALL provide means to describe the triggering of

Particular BSW Main Functions in BSW dependent from Triggered Events shall

The occurrence of the Triggered Event is either reported via API to the BSW

Scheduler or by means of the OS (e.g. expiration of an OS Alarm).

*Rationale:* Synchronized behavior during a mode transition controlling AUTOSAR BSW Modules and Application Software Components

*Use Case:* ECU global Initialization and finalization phase

*Dependencies:* –

–

Scheduler.

–

*Supporting Material:*

<span id="page-31-0"></span>*[RS\\_BRF\\_01480\)](#page-12-7)*

*Type:* valid

*Dependencies:* –

*Supporting Material:*

<span id="page-31-1"></span>*[RS\\_BRF\\_01480\)](#page-12-7)*

*Description:*

*Supporting Material:*

32 of 48

*Type:* valid

*Dependencies:* –

–

Description Template

The BSWMD template SHALL provide means to specify the required synchronized triggering of Runnable Entities and BSW Main Functions by

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

**Software Components** d

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

33 of 48

*Dependencies:* –

–

–

shared Triggered Events.

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01328,](#page-12-9) [RS\\_BRF\\_01320\)](#page-12-4)*

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01328,](#page-12-9) [RS\\_BRF\\_01320\)](#page-12-4)*

BswModuleEntitys.

mechanisms.

Application Software Components.

*Rationale:* Synchronized activation of routines in AUTOSAR BSW modules and

*Use Case:* Angle periodic triggering of the routines in Application Software Components and Complex Device Drivers for a combustion engine.

<span id="page-32-0"></span>**[RS\_BSWMD\_00059] API for Triggering BSW modules by Triggered Events** d

*Description:* The BSWMD template SHALL provide means to describe that a particular

*Rationale:* The code generator for the BSW Scheduler shall generate the Trigger API used by the BSW module capturing the source of the Triggered Events.

*Use Case:* Angle periodic triggering of the routines in Application Software Components and Complex Device Drivers for a combustion engine.

<span id="page-32-1"></span>**[RS\_BSWMD\_00060] Support exclusive areas in BSW Modules and Application**

Exclusive areas shall only protect module internal data.

5

— AUTOSAR CONFIDENTIAL —

The BSWMD template SHALL provide means to define exclusive areas used by particular BswModuleEntitys to allow priority determination for preventing

The exclusive areas shall be defined with a name and the accessing

Decouple the module implementation from applying data consistency

The code generator for BSW Scheduler shall provide APIs to enter or exit

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

BswModuleEntity raises Triggered Events.

simultaneous access to shared resources.

exclusive areas for BSW Modules.

*Description:*

*Supporting Material:*

Description Template

4

*Use Case:* Provide data consistency for a data buffer shared between a BswSchedulableEntity and a BswInterruptEntity.

<span id="page-33-0"></span>c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01320,](#page-12-4) [RS\\_BRF\\_01360,](#page-12-10) [RS\\_BRF\\_02040\)](#page-12-11)*

**[RS\_BSWMD\_00063] Allow enabling of providing Activating Bsw Event API** d

The BSWMD template shall provide means to request, that the Basic Software Scheduler activates the feature to pass the activating BSW-Event to the called Schedulable Entity. The request shall be available per Schedulable Entity.

In case the activating BSW-Event is not required by the Schedulable Entity code it shall not be available and the generated Basic Software Scheduler shall

A Schedulable Entity is defined to be activated by a "BswTimingEvent" as well as by a "BswDataReceivedEvent". During the execution of the Schedulable Entity the code needs to distinguish which activation source actually triggered

The BSW module configuration shall support specifying optional configuration

• Which other software entities are invoked from within an ExclusiveArea

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

configuration time. The goal is to prevent deadlocks by providing warnings to the implementer in case of possible conflicts when resources are shared

not keep track of the activating BSW-Events for this Schedulable Entity.

**[RS\_BSWMD\_00064] Support optional configuration of ExclusiveArea usage**

or nested ExclusiveArea.

between different software entities.

information for each implemented BSWModuleEntitiy to describe:

• Which ExclusiveAreas are used in a nested way by the entity.

The additional configuration information can be checked by a tool at

5

— AUTOSAR CONFIDENTIAL —

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

34 of 48

*Dependencies:* –

<span id="page-33-1"></span>c*[\(RS\\_BRF\\_01048\)](#page-11-3)*

**within BSWModuleEntities** d

*Type:* valid

*Type:* valid

*Dependencies:* –

–

the execution.

–

Description Template

4

and validation methods.

<span id="page-34-0"></span>**[RS\_BSWMD\_00066] BSW inter-partition client-server communication** d

*Use Case:* Parallel execution of applications on a multi-core system.

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_00206,](#page-11-6) [RS\\_BRF\\_01240,](#page-11-7) [RS\\_BRF\\_01312\)](#page-11-8)*

<span id="page-34-1"></span>**[RS\_BSWMD\_00067] BSW inter-partition sender-receiver communication** d

the corresponding BSW Scheduler API to be generated.

5

— AUTOSAR CONFIDENTIAL —

description.

–

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01360\)](#page-12-10)*

distribution.

distribution.

–

*Type:* valid

*Dependencies:* –

*Type:* valid

• Release of safety critical systems: Deadlocks and some other problems may only occur in unusual situations and cannot all be found by testing. Safe operation of safety critical ASIL systems may require that freedom of deadlocks is proven by static analysis, in addition to other verification

• Optimization of resource consumption for locking shared resources: Depending on the distribution of software to tasks and cores, different implementations of ExclusiveAreas are required. By analyzing the dependencies, the most efficient alternative can be chosen.

• Integration of 3rd party software: For 3rd party software the source code is typically not available to analyze the way ExclusiveAreas are used. This has to be specified and provided in detail in the configuration

The BSWMDT shall provide means to specify required and provided procedure calls for inter-partition and/or inter-core communication within BSW. These shall support both synchronous and asynchronous client-server pattern and

shall allow the corresponding BSW Scheduler API to be generated.

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

The BSWMDT shall provide means to specify required and provided data for inter-partition and/or inter-core communication within BSW. These shall allow

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

35 of 48

Description Template

4

<span id="page-35-0"></span>**[RS\_BSWMD\_00068] BSW Service Execution on Local or Remote Partition** d

If a BSW service is available on a specific partition, the BSWMDT shall allow to create a BSWMD for a given code that supports configurations where the service function is invoked and executed in the same partition as well as configurations where it is invoked in one partition and routed to a different one

Optimize load balancing between the cores w.r.t. BSW services. Increase efficiency of BSW service execution. Enable optimization of multi core SW

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Use Case:* Parallel execution of applications on a multi-core system.

*Use Case:* Parallel execution of applications on a multi-core system.

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_00206,](#page-11-6) [RS\\_BRF\\_01240\)](#page-11-7)*

by the RTE.

distribution.

c*[\(RS\\_BRF\\_01048,](#page-11-3) [RS\\_BRF\\_01160,](#page-11-9) [RS\\_BRF\\_01240\)](#page-11-7)*

–

*Dependencies:* –

*Type:* valid

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

36 of 48

*Dependencies:* –

Description Template

<span id="page-36-1"></span>**[RS\_BSWMD\_00005] Description of the memory needs of the software imple-**

analysis) of these values SHALL be supported.

*Rationale:* Resource estimations/measurements are needed to design & configure the

described individually.

and can be stated in the BSWMD.

<span id="page-36-2"></span>**[RS\_BSWMD\_00031] Description of used memory section names** d

developing/compiling the software module.

the ECU Configuration activity.

<span id="page-36-3"></span>**[RS\_BSWMD\_00009] Description of peripheral register usage** d

ECU. *Dependencies:* [\[RS\\_BSWMD\\_00031\]](#page-36-2)

–

*Dependencies:* [\[RS\\_BSWMD\\_00005\]](#page-36-1)

The BSWMD template SHALL support the description of the memory needs of an implementation of a software module (Basic Software and Application Software). Also specification of the quality (e.g. estimate, measurement,

The ROM utilization of BSW modules delivered as object code is typically fixed

With the usage of memory section names it is possible to partition the software into several sections which will be placed into memory sections on the ECU in

The ECU State Manager implementation uses the memory section NOINIT to indicate which declared variables SHALL not be initialized during ECU startup. It is up to the ECU Configuration activity to actually map this section in an appropriate memory section on the ECU which satisfies this requirement.

The memory requirements of the defined memory sections SHALL be

In most cases the memory needs are dependent on the actual ECU

Configuration Parameter Values and can only be estimated.

*Description:* Support the description of memory section names which have been used while

Specification of Memory Mapping [\[13\]](#page-6-10), [RS\_ECUC\_00068] [\[8\]](#page-6-5)

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-36-0"></span>**4.3 Resources**

*Type:* valid

**mentation** d

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

37 of 48

c*[\(RS\\_BRF\\_00057\)](#page-11-10)*

c*[\(RS\\_BRF\\_01048\)](#page-11-3)*

*Type:* valid

Description Template

The BSWMD template SHALL support ECU Configuration tools in determining conflicts between different BSW modules accessing the same peripheral

In some cases these needs are dependent on the actual ECU Configuration

The BSWMD template SHALL allow specifying the guaranteed or estimated reaction time of the BSW module functions (main functions and API calls incl.

With the knowledge of the guaranteed execution time the design of exclusive area access can be optimized, depending on the duration an interrupt block

[RS\_SWCT\_02050] Requirements on Software Component Template [\[14\]](#page-6-11)

To be able to do timing analysis of Application SW-Components, the BSW needs to define timing requirements additional to the Timing guarantees

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

BSW module implementations from different vendors may use conflicting configuration of peripheral registers. When these BSW modules are integrated in the same ECU then the ECU Configuration tool SHOULD detect these

Parameter Values (no formula SHOULD be provided in that case!).

*Use Case:* Two BSW module implementations both writing to the same microcontroller

*Rationale:* To be able to do timing analysis of Application SW-Components, the BSW

*Description:* The BSWMD template SHALL allow specifying the timing requirements on functions called in other modules such as callback functions.

*Use Case:* In order to fulfill a given timing guarantee the calls to other functions need to be

5

— AUTOSAR CONFIDENTIAL —

needs to define timing guarantees.

register but using a different setting. Conflict must be identified.

*Type:* valid

register.

–

**[RS\_BSWMD\_00016] Timing guarantees** d

callbacks & ISR).

might be possible.

**[RS\_BSWMD\_00015] Timing requirements** d

[\[RS\\_BSWMD\\_00016\]](#page-37-0).

restricted in time.

conflicts and alert the user.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

38 of 48

<span id="page-37-1"></span>c*()*

<span id="page-37-0"></span>c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

Description Template

4

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Supporting Material:*

c*()*

39 of 48

–

Description Template

<span id="page-39-0"></span>**[RS\_BSWMD\_00030] Publish resource needs for the BSW Scheduler** d

BSWMD template SHALL provide means to describe the resources used by the

The BSW Scheduler is used to abstract the usage of concrete OS mechanism from the abstract concepts. The abstract concepts are describe in the BSW

The BSWMD template SHALL provide means to describe the needs on the BSW Scheduler from the BSW module implementation. But which actual mechanism is used to fulfill these needs is up to the implementation of the

A BSW module is using an exclusive area access in its implementation and need to describe this usage, but it is up to the BSW Scheduler how this exclusive area access is actually implemented (using global interrupt blocking

To configure the OS correctly the access to OS resources has to be specified for every function. The BSW Scheduler must be able to resolve the task context

*Description:* For every function (main, API, ISR) it SHALL be possible to describe the OS

<span id="page-39-2"></span>**[RS\_BSWMD\_00045] Publish resources needed from AUTOSAR Services** d

*Description:* If a BSW module needs resources from AUTOSAR Services, the needs have to

*Rationale:* To allow the ECU Configuration activity of the AUTOSAR Services, the needs

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

from BSW and Application SW Components have to be captured. 5

implementation which need to be provided and integrated by the BSW

*Type:* valid

Scheduler [\[15\]](#page-6-12).

BSW Scheduler.

or an OS resource).

<span id="page-39-1"></span>**[RS\_BSWMD\_00046] Publish OS resource usage** d

*Dependencies:* [\[RS\\_BSWMD\\_00030\]](#page-39-0), [\[RS\\_BSWMD\\_00047\]](#page-25-0)

resources used within the function.

*Use Case:* Configure the OS with the right OS resource accesses.

in which any OS resource may be used.

*Dependencies:* [\[RS\\_BSWMD\\_00046\]](#page-39-1)

–

–

be described.

Scheduler specification [\[15\]](#page-6-12).

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

40 of 48

*Type:* valid

*Type:* valid

c*()*

Description Template

4

*Description:* For BSW modules that are hardware dependent (like the drivers) the supported

*Use Case:* When the supported hardware is specified a selection of drivers for a certain

<span id="page-40-2"></span>**[RS\_BSWMD\_00001] Main source of information on BSW Module ECU Configu-**

*Use Case:* To be able to exchange BSW modules from different vendors only the specified

5

— AUTOSAR CONFIDENTIAL —

information can be used during the integration.

The BSWMD template SHALL provide means to describe - or reference to - the information needed for ECU Configuration activity and integration of a BSW module or cluster of BSW modules. This description formats SHALL be used for the ECU Configuration activity and integration along with the relevant BSW

By selecting the BSWMD of a BSW module's implementation, the necessary information for the ECU Configuration activity and integration of that module SHALL be available. When delivering several BSW modules in a cluster the BSWMD template SHALL support the integration of this cluster. However this description format might not formalize all aspects needed for taking integration

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

*Rationale:* Certain software modules can only be integrated on specific hardware. *Dependencies:* The characterization SHOULD be done by referencing the ECU Resource

*Use Case:* When a BSW module requires some NVRAM space it has to provide a description of the attributes this NVRAM has to have.

<span id="page-40-0"></span>**[RS\_BSWMD\_00026] Description of supported hardware** d

hardware SHALL be described.

hardware can be provided.

Description.

<span id="page-40-1"></span>**4.4 Requirements on the Template**

SWS documents.

decisions (e.g. scheduling).

–

**ration activity and integration** d

*Dependencies:* [\[RS\\_BSWMD\\_00014\]](#page-19-0)

*Type:* valid

*Description:*

*Rationale:*

41 of 48

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-12-12)*

*Type:* valid

–

*Supporting Material:*

*Supporting Material:*

c*()*

Description Template

4

<span id="page-41-0"></span>**[RS\_BSWMD\_00008] BSW Module Description SHALL be tool processable** d

*Description:* Work products based on the BSWMD template SHALL be readable and

The ICS SHALL be extractable from the BSWMD.

*Rationale:* The ECU Configuration activity of an ECU SHALL be supported by tools with

<span id="page-41-1"></span>**[RS\_BSWMD\_00028] Development according to the AUTOSAR Generic Structure**

*Description:* The UML representation of the BSWMD template SHALL be developed according to the AUTOSAR Generic Structure Template. *Rationale:* The experience and tools already available for the AUTOSAR Metamodeling

*Use Case:* The template for the BSWMD is similar to other templates already done with

**[RS\_BSWMD\_00029] Transformation of BSWMD template modeling according to**

5

— AUTOSAR CONFIDENTIAL —

The XML representation for the BSWMD template SHALL be derived from its UML representation according to the AUTOSAR XML Schema Production

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

the AUTOSAR Generic Structure Template.

AUTOSAR Generic Structure Template [\[4\]](#page-6-1)

processable by tools.

SHALL be reused.

**the AUTOSAR XML Schema Production Rules** d

Rules.

the BSWMD as one input.

*Use Case:* ECU Configuration activity will have to have tool support.

*Supporting Material:*

*Type:* valid

*Dependencies:* –

c*[\(SRS\\_BSW\\_00159\)](#page-13-0)*

**Template document** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Description:*

42 of 48

<span id="page-41-2"></span>c*()*

*Supporting Material:*

c*()*

–

–

Description Template

4 *Rationale:* The experience and tools already available for the AUTOSAR Modeling SHALL

*Use Case:* The template for the BSWMD is similar to other templates already done with

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

the AUTOSAR Metamodeling Guide.

AUTOSAR XML Schema Production Rules [\[5\]](#page-6-2)

be reused.

*Dependencies:* –

*Supporting Material:*

c*()*

43 of 48

Description Template

<span id="page-43-0"></span>**5 Change History**

<span id="page-43-2"></span>**5.1.1 Added Traceables in R4.0.1**

[\[RS\\_BSWMD\\_00015\]](#page-37-1) Timing requirements

[\[RS\\_BSWMD\\_00051\]](#page-26-0) Description of libraries

[\[RS\\_BSWMD\\_00044\]](#page-25-2) Description of generated artifacts

[\[RS\\_BSWMD\\_00052\]](#page-26-1) Description of the generated RTE

[\[RS\\_BSWMD\\_00055\]](#page-30-3) Simultaneous Mode transitions

nents [RS\_BSWMD\_00061] Support for Debugging of variables

[\[RS\\_BSWMD\\_00010\]](#page-18-0) Compiler version and settings [\[RS\\_BSWMD\\_00014\]](#page-19-0) Support of BSW Module clusters [\[RS\\_BSWMD\\_00025\]](#page-18-2) Support for shipment information

ment

[\[RS\\_BSWMD\\_00027\]](#page-22-2) Provide Vendor-Specific Module Definition

[\[RS\\_BSWMD\\_00035\]](#page-22-0) Provide Standardized Module Definition [\[RS\\_BSWMD\\_00040\]](#page-15-1) Identification of required API and functions

[\[RS\\_BSWMD\\_00048\]](#page-23-1) Tagging of Vendor-Specific Module Definition

sistence Rules for XML [\[RS\\_BSWMD\\_00032\]](#page-20-1) Recommended ECU Configuration Values [\[RS\\_BSWMD\\_00033\]](#page-20-0) Pre-configured ECU Configuration Values

[\[RS\\_BSWMD\\_00041\]](#page-15-2) Declaration of the provided API argument data types [\[RS\\_BSWMD\\_00042\]](#page-17-0) Description of the required API argument data types [\[RS\\_BSWMD\\_00043\]](#page-14-2) Support description of common published information [\[RS\\_BSWMD\\_00047\]](#page-25-0) Modeling of call-chain dependencies between BSW Modules

<span id="page-43-3"></span>**5.1.2 Changed Traceables in R4.0.1**

**Id Heading**

44 of 48

[\[RS\\_BSWMD\\_00049\]](#page-25-1) Describe optional and required elements

[\[RS\\_BSWMD\\_00053\]](#page-30-1) Cyclic time based scheduling of BSW Main Functions [\[RS\\_BSWMD\\_00054\]](#page-30-2) Mode Switches for BSW modules shall be supported

[\[RS\\_BSWMD\\_00059\]](#page-32-0) API for Triggering BSW modules by Triggered Events

[\[RS\\_BSWMD\\_00060\]](#page-32-1) Support exclusive areas in BSW Modules and Application Software Compo-

**Table 5.1: Added SRS Items in R4.0.1**

[\[RS\\_BSWMD\\_00028\]](#page-41-1) Development according to the AUTOSAR Generic Structure Template docu-

[\[RS\\_BSWMD\\_00029\]](#page-41-2) Transformation of BSWMD modeling according to the AUTOSAR Model Per-

[\[RS\\_BSWMD\\_00034\]](#page-19-1) ECU Configuration Editor and Generation supported tool version information

[\[RS\\_BSWMD\\_00050\]](#page-22-1) Allow vendor-specific modification of Standardized Module Definition

**Table 5.2: Changed SRS Items in R4.0.1**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[\[RS\\_BSWMD\\_00056\]](#page-31-0) API for Mode switch notification of BSW modules [\[RS\\_BSWMD\\_00057\]](#page-31-1) Triggering of BSW Main Functions by Triggered Events

[\[RS\\_BSWMD\\_00058\]](#page-31-2) Synchronized Triggering by Triggered Events

[\[RS\\_BSWMD\\_00062\]](#page-26-2) Provide Measurement and Calibration Support

**Id Heading**

<span id="page-43-1"></span>**5.1 Change History for AUTOSAR R4.0.1 against R3.1.5**

Description Template

<span id="page-44-0"></span>**5.1.3 Deleted Traceables in 4.0.1**

<span id="page-44-2"></span>**5.2.1 Changed Traceables in R4.1.1**

<span id="page-44-3"></span>**5.2.2 Added Traceables in R4.1.1**

<span id="page-44-4"></span>**5.2.3 Deleted Traceables in 4.1.1**

<span id="page-44-6"></span>**5.3.1 Added Traceables in 4.2.1**

<span id="page-44-7"></span>**5.3.2 Changed Traceables in 4.2.1**

[\[RS\\_BSWMD\\_00010\]](#page-18-0) Compiler version and settings

[\[RS\\_BSWMD\\_00011\]](#page-17-1) Guaranteed execution context of API calls

**Id Heading**

tities [\[RS\\_BSWMD\\_00065\]](#page-27-1) Provide Rapid Prototyping Support

**Id Heading**

**Id Heading**

<span id="page-44-1"></span>**5.2 Change History for AUTOSAR R4.1.1 against R4.0.3**

[\[RS\\_BSWMD\\_00063\]](#page-33-0) Allow enabling of providing Activating Bsw Event API

[\[RS\\_BSWMD\\_00066\]](#page-34-0) BSW inter-partition client-server communication [\[RS\\_BSWMD\\_00067\]](#page-34-1) BSW inter-partition sender-receiver communication [\[RS\\_BSWMD\\_00068\]](#page-35-0) BSW Service Execution on Local or Remote Partition

[\[RS\\_BSWMD\\_00005\]](#page-36-1) Make requirements applicable for Application Software Components as well. [\[RS\\_BSWMD\\_00031\]](#page-36-2) Make requirements applicable for Application Software Components as well.

**Table 5.3: Added SRS Items in R4.1.1**

[\[RS\\_BSWMD\\_00064\]](#page-33-1) Support optional configuration of ExclusiveArea usage within BSWModuleEn-

**Table 5.4: Added SRS Items in R4.0.4**

[\[RS\\_BSWMD\\_00069\]](#page-28-1) Configuration for production errors and extended production errors

<span id="page-44-5"></span>**5.3 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[RS\\_BSWMD\\_00005\]](#page-36-1) Description of the memory needs of the software implementation

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

none

none

none

45 of 48

Description Template

[\[RS\\_BSWMD\\_00013\]](#page-19-2) Describe configuration class of ECU Configuration Parameters

[\[RS\\_BSWMD\\_00025\]](#page-18-2) Support for shipment information

[\[RS\\_BSWMD\\_00037\]](#page-18-1) Needed libraries

[\[RS\\_BSWMD\\_00051\]](#page-26-0) Description of libraries

[\[RS\\_BSWMD\\_00055\]](#page-30-3) Simultaneous Mode transitions

nents [RS\_BSWMD\_00061] Support for Debugging of variables

tities [\[RS\\_BSWMD\\_00065\]](#page-27-1) Provide Rapid Prototyping Support

<span id="page-45-0"></span>**5.3.3 Deleted Traceables in 4.2.1**

<span id="page-45-2"></span>**5.4.1 Added Traceables in 4.2.2**

<span id="page-45-3"></span>**5.4.2 Changed Traceables in 4.2.2**

[RS\_BSWMD\_00061] Support for Debugging of variables

**Id Heading**

none

none

46 of 48

[\[RS\\_BSWMD\\_00031\]](#page-36-2) Description of used memory section names

[\[RS\\_BSWMD\\_00039\]](#page-15-0) Identification of implemented API and functions [\[RS\\_BSWMD\\_00040\]](#page-15-1) Identification of required API and functions

[\[RS\\_BSWMD\\_00043\]](#page-14-2) Support description of common published information [\[RS\\_BSWMD\\_00045\]](#page-39-2) Publish resources needed from AUTOSAR Services

[\[RS\\_BSWMD\\_00053\]](#page-30-1) Cyclic time based scheduling of BSW Main Functions [\[RS\\_BSWMD\\_00054\]](#page-30-2) Mode Switches for BSW modules shall be supported

[\[RS\\_BSWMD\\_00059\]](#page-32-0) API for Triggering BSW modules by Triggered Events

[\[RS\\_BSWMD\\_00060\]](#page-32-1) Support exclusive areas in BSW Modules and Application Software Compo-

[\[RS\\_BSWMD\\_00064\]](#page-33-1) Support optional configuration of ExclusiveArea usage within BSWModuleEn-

**Table 5.5: Changed Traceables in 4.2.1**

**Table 5.6: Changed Traceables in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

[\[RS\\_BSWMD\\_00056\]](#page-31-0) API for Mode switch notification of BSW modules [\[RS\\_BSWMD\\_00057\]](#page-31-1) Triggering of BSW Main Functions by Triggered Events

[\[RS\\_BSWMD\\_00058\]](#page-31-2) Simultaneous Triggering by Triggered Events

[\[RS\\_BSWMD\\_00062\]](#page-26-2) Provide Measurement and Calibration Support [\[RS\\_BSWMD\\_00063\]](#page-33-0) Allow enabling of providing Activating Bsw Event API

[\[RS\\_BSWMD\\_00066\]](#page-34-0) BSW inter-partition client-server communication [\[RS\\_BSWMD\\_00067\]](#page-34-1) BSW inter-partition sender-receiver communication [\[RS\\_BSWMD\\_00068\]](#page-35-0) BSW Service Execution on Local or Remote Partition

<span id="page-45-1"></span>**5.4 Change History for AUTOSAR R4.2.2 against R4.2.1**

[\[RS\\_BSWMD\\_00038\]](#page-17-2) Required execution context of API calls

Description Template

<span id="page-46-0"></span>**5.4.3 Deleted Traceables in 4.2.2**

<span id="page-46-2"></span>**5.5.1 Added Traceables in 4.3.0**

<span id="page-46-3"></span>**5.5.2 Changed Traceables in 4.3.0**

<span id="page-46-4"></span>**5.5.3 Deleted Traceables in 4.3.0**

<span id="page-46-6"></span>**5.6.1 Added Traceables in 4.3.1**

<span id="page-46-7"></span>**5.6.2 Changed Traceables in 4.3.1**

<span id="page-46-8"></span>**5.6.3 Deleted Traceables in 4.3.1**

none

none

none

47 of 48

**Id Heading**

**Id Heading**

**Id Heading**

<span id="page-46-1"></span>**5.5 Change History for AUTOSAR R4.3.0 against R4.2.2**

[\[RS\\_BSWMD\\_00070\]](#page-27-0) Support post-build hooking tools for rapid prototyping [\[RS\\_BSWMD\\_00071\]](#page-28-0) Support service based by-passing for rapid prototyping

XML Schema Production Rules

<span id="page-46-5"></span>**5.6 Change History for AUTOSAR R4.3.1 against R4.3.0**

[\[RS\\_BSWMD\\_00065\]](#page-27-1) Provide Rapid Prototyping Support

[RS\_BSWMD\_00061] Support for Debugging of variables

**Table 5.7: Added Traceables in 4.3.0**

[\[RS\\_BSWMD\\_00029\]](#page-41-2) Transformation of BSWMD template modeling according to the AUTOSAR

**Table 5.8: Changed Traceables in 4.3.0**

**Table 5.9: Deleted Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

none

Description Template

<span id="page-47-0"></span>**5.7 Change History for AUTOSAR R4.4.0 against R4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 086: AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-47-1"></span>**5.7.1 Added Traceables in 4.4.0**

<span id="page-47-2"></span>**5.7.2 Changed Traceables in 4.4.0**

<span id="page-47-3"></span>**5.7.3 Deleted Traceables in 4.4.0**

none

none

none

48 of 48

Description Template