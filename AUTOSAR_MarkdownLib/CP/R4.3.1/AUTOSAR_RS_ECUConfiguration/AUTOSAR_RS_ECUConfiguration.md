**Document Title** Requirements on ECU

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

**Document Identification No** 085

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 31

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Configuration

**Document Change History**

• Editorial changes

• Layout Update.

• Tracing update.

• Layout Update.

chapter [5.](#page-27-0)

Administration • Legal disclaimer revised

— AUTOSAR CONFIDENTIAL —

Administration • Layout Update.

• Updated title of [\[RS\\_ECUC\\_00066\]](#page-15-0).

• Updated [\[RS\\_ECUC\\_00008\]](#page-19-0). • Added [\[RS\\_ECUC\\_00085\]](#page-20-0). • Added [\[RS\\_ECUC\\_00086\]](#page-18-0).

• Updated [\[RS\\_ECUC\\_00083\]](#page-18-1). • Added detailed change history in

• Introduction of Variant Handling

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

• Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Release Notes" added

• Added requirements [\[RS\\_ECUC\\_00076\]](#page-22-0) • Legal disclaimer revised

• Small layout adaptations made

• "Revision Information" added

extended

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 31

Administration

Administration

Administration

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 31

writing from the publisher.

[1 Scope of this document](#page-7-0) 8

[2 Related Documentationn](#page-9-0) 10

[3 Requirements Tracing](#page-10-0) 11

[4 Requirements on ECU Configuration](#page-11-0) 12

[4.1 Requirements on the Template](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [\[RS\\_ECUC\\_00032\] ECU Configuration Description shall be the root for](#page-11-2)

[\[RS\\_ECUC\\_00055\] Support standardization of mandatory and optional](#page-12-0)

[\[RS\\_ECUC\\_00002\] Support of vendor-specific ECU Configuration Pa-](#page-13-1)

[\[RS\\_ECUC\\_00012\] One description mechanism for different configura-](#page-14-1)

[\[RS\\_ECUC\\_00049\] ECU Configuration description shall be tool](#page-15-1)

[\[RS\\_ECUC\\_00065\] Development according to the AUTOSAR Generic](#page-15-2)

[\[RS\\_ECUC\\_00066\] Transformation of ECUC model according to the](#page-15-0)

[\[RS\\_ECUC\\_00082\] Variable lower and upper multiplicity in ECU Config-](#page-17-3)

[\[RS\\_ECUC\\_00083\] Variable default value in ECU Configuration Param-](#page-18-1)

[\[RS\\_ECUC\\_00084\] Variable min and max ranges in ECU Configuration](#page-18-2)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_ECUC\\_00018\] Extension handling](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [\[RS\\_ECUC\\_00074\] Support Sequential ECU Configuration](#page-16-1) . . . . . . . 17 [\[RS\\_ECUC\\_00025\] Compatible with iterative design](#page-16-2) . . . . . . . . . . . 17 [\[RS\\_ECUC\\_00078\] Variable existence of container on value side](#page-17-0) . . . . 18 [\[RS\\_ECUC\\_00079\] Variable existence of value](#page-17-1) . . . . . . . . . . . . . . 18 [\[RS\\_ECUC\\_00080\] Variable value](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18

[\[RS\\_ECUC\\_00072\] Support for referencing from dependent containers](#page-11-3) 12 [\[RS\\_ECUC\\_00050\] Specify ECU Configuration Parameter Definition](#page-11-4) . . 13

[\[RS\\_ECUC\\_00070\] Support mandatory and optional containers](#page-12-1) . . . . 13 [\[RS\\_ECUC\\_00043\] Duplication free description](#page-13-0) . . . . . . . . . . . . . . 14

[\[RS\\_ECUC\\_00046\] Support definition of configuration class](#page-14-0) . . . . . . . 15

[the whole configuration information of an ECU](#page-11-2) . . . . . . . . 12

[configuration parameters](#page-12-0) . . . . . . . . . . . . . . . . . . . . 13

[rameters](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[tion classes](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[process-able](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[Structure Template document](#page-15-2) . . . . . . . . . . . . . . . . . . 16

[AUTOSAR XML Schema Production Rules](#page-15-0) . . . . . . . . . . 16

[uration Parameter definition](#page-17-3) . . . . . . . . . . . . . . . . . . . 18

[eter definition](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[Parameter definition](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

[1.1 Document Conventions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[2.1 Input Documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Specification Documents](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.3 Abbreviations](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

4 of 31

[\[RS\\_ECUC\\_00086\] The TPS\\_ECUConfiguration shall provide naming](#page-18-0)

[4.2 Requirements from the clients of the ECUC](#page-19-1) . . . . . . . . . . . . . . . 20 [\[RS\\_ECUC\\_00047\] Pre-compile time configuration of BSW](#page-19-2) . . . . . . . 20 [\[RS\\_ECUC\\_00048\] Link time configuration of BSW](#page-19-3) . . . . . . . . . . . . 20 [\[RS\\_ECUC\\_00008\] Post-build time configuration of BSW](#page-19-0) . . . . . . . . 20

[\[RS\\_ECUC\\_00085\] Handling different configuration variants at post-](#page-20-0)

[\[RS\\_ECUC\\_00021\] Select AUTOSAR SW Component and BSW Mod-](#page-21-0)

[\[RS\\_ECUC\\_00076\] Support the configuration of which AUTOSAR Ser-](#page-22-0)

[4.3 Requirements from Software Components](#page-22-1) . . . . . . . . . . . . . . . . 23 [\[RS\\_ECUC\\_00041\] Support AUTOSAR SW-Component integration](#page-22-2) . . 23

[\[RS\\_ECUC\\_00073\] Support Service Configuration of AUTOSAR SW](#page-22-3)

[\[RS\\_ECUC\\_00016\] Execution order of runnable entities within one OS](#page-23-0)

[4.4 Requirements on the Configuration Parameter Definition](#page-23-1) . . . . . . . . 24 [\[RS\\_ECUC\\_00071\] Support for Generic Configuration Editor](#page-23-2) . . . . . . 24 [4.5 Process requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [\[RS\\_ECUC\\_00029\] Identify mechanisms not criteria](#page-24-1) . . . . . . . . . . . 25 [\[RS\\_ECUC\\_00030\] Clarify configuration terminology](#page-24-2) . . . . . . . . . . . 25 [4.6 External Requirements](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [\[RS\\_ECUC\\_00057\] Memory needs of BSW modules](#page-24-4) . . . . . . . . . . . 25 [\[RS\\_ECUC\\_00036\] Identify un-initialized resources.](#page-25-0) . . . . . . . . . . . 26 [\[RS\\_ECUC\\_00056\] Identify conflicting usage of micro controller registers](#page-25-1) 26 [\[RS\\_ECUC\\_00062\] Configuration option to initialize unused memory](#page-26-0) . . 27

[5 Change History](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

5 of 31

[5.1 Change History for AUTOSAR R4.0.1 against R3.1.5](#page-27-1) . . . . . . . . . . 28 [5.1.1 Added Traceables in R4.0.1](#page-27-2) . . . . . . . . . . . . . . . . . . . 28 [5.1.2 Changed Traceables in R4.0.1](#page-27-3) . . . . . . . . . . . . . . . . . 28 [5.1.3 Deleted Traceables in R4.0.1](#page-27-4) . . . . . . . . . . . . . . . . . . 28 [5.2 Change History for AUTOSAR R4.0.3 against R4.0.1](#page-28-0) . . . . . . . . . . 29 [5.2.1 Added Traceables in 4.2.1](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [5.2.2 Changed Traceables in R4.0.3](#page-28-2) . . . . . . . . . . . . . . . . . 29 [5.2.3 Deleted Traceables in 4.2.1](#page-28-3) . . . . . . . . . . . . . . . . . . . 29 [5.3 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-28-4) . . . . . . . . . . 29 [5.4 Change History for AUTOSAR R4.1.2 against R4.1.1](#page-28-5) . . . . . . . . . . 29 [5.5 Change History for AUTOSAR R4.1.3 against R4.1.2](#page-28-6) . . . . . . . . . . 29 [5.6 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-29-0) . . . . . . . . . . 30

[\[RS\\_ECUC\\_00039\] Support configuration of BSW](#page-20-1) . . . . . . . . . . . . 21 [\[RS\\_ECUC\\_00015\] Configuration of multiple instances of BSW modules](#page-20-2) 21

[\[RS\\_ECUC\\_00068\] Mapping of software sections to memory](#page-21-1) . . . . . . 22 [\[RS\\_ECUC\\_00040\] Support configuration of RTE](#page-21-2) . . . . . . . . . . . . . 22

[conventions for public symbols.](#page-18-0) . . . . . . . . . . . . . . . . . 19

[build time](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[ule implementation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22

[vices are available on a specific ECU](#page-22-0) . . . . . . . . . . . . . 23

[Components](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[task](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[5.6.1 Added Traceables in 4.2.1](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [5.6.2 Changed Traceables in 4.2.1](#page-29-2) . . . . . . . . . . . . . . . . . . 30 [5.6.3 Deleted Traceables in 4.2.1](#page-29-3) . . . . . . . . . . . . . . . . . . . 30 [5.7 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-29-4) . . . . . . . . . . 30 [5.8 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-29-5) . . . . . . . . . . 30 [5.8.1 Added Traceables in 4.3.0](#page-29-6) . . . . . . . . . . . . . . . . . . . . 30 [5.8.2 Changed Traceables in 4.3.0](#page-29-7) . . . . . . . . . . . . . . . . . . 30 [5.8.3 Deleted Traceables in 4.3.0](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [5.9 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-30-1) . . . . . . . . . . 31 [5.9.1 Added Traceables in 4.3.1](#page-30-2) . . . . . . . . . . . . . . . . . . . . 31 [5.9.2 Changed Traceables in 4.3.1](#page-30-3) . . . . . . . . . . . . . . . . . . 31 [5.9.3 Deleted Traceables in 4.3.1](#page-30-4) . . . . . . . . . . . . . . . . . . . 31

**Bibliography**

<span id="page-5-0"></span>[1] Methodology

<span id="page-5-4"></span>[5] Glossary

6 of 31

AUTOSAR\_TR\_Methodology

AUTOSAR\_SRS\_BSWGeneral

<span id="page-5-3"></span>[4] Requirements on Runtime Environment

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-5-2"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-5-8"></span>[9] Specification of ECU Configuration Parameters (XML) AUTOSAR\_MOD\_ECUConfigurationParameters

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-5-1"></span>[2] Standardization Template

AUTOSAR\_SRS\_RTE

AUTOSAR\_TR\_Glossary

<span id="page-5-5"></span>[6] Generic Structure Template

<span id="page-5-6"></span>[7] XML Schema Production Rules

<span id="page-5-10"></span>[11] Layered Software Architecture

<span id="page-5-7"></span>[8] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

<span id="page-5-9"></span>[10] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-5-11"></span>[12] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-6-0"></span>[13] Software Component Template

<span id="page-6-1"></span>[14] Specification of Memory Mapping

7 of 31

AUTOSAR\_SWS\_MemoryMapping

Requirements on ECU Configuration

**Generate Executable**

<span id="page-7-0"></span>**1 Scope of this document**

the multitude of Basic Software Modules.

**Extract ECU-Specific Information**

**1 Scope of Document** 

used to actually generate and build the ECU Executable.

used to actually generate and build the ECU Executable.

**.XML ECU Extract of System Configuration : System**

of Basic Software Modules.

ECU.

ECU.

**.XML System Configuration Description : System**

Description.

8 of 31

Description.

ECU Configuration is one activity performed during the development of an AUTOSAR

ECU Configuration is one activity performed during the development of an AUTOSAR

The input to the ECU Configuration is one portion of the System Configuration Description which is called ECU Extract of System Configuration. The activity of ECU Configuration is to provide configuration information for all the software within one ECU. This spans from AUTOSAR SW-Components over the RTE Configuration to

The input to the ECU Configuration is one portion of the System Configuration Description which is called ECU Extract of System Configuration. The activity of ECU Configuration is to provide configuration information for all the software within one ECU. This spans from AUTOSAR SW-Components over the RTE Configuration to the multitude

The Output of the ECU Configuration is the ECU Configuration Description which is

**Configure ECU**

**Figure 1-1: Overview AUTOSAR Methodology [9]** 

The main focus of this requirements document is the format of the ECU Configuration

**Figure 1.1: Overview AUTOSAR Methodology [\[1\]](#page-5-0)**

The main focus of this requirements document is the format of the ECU Configuration

**.XML ECU Configuration Description**

The Output of the ECU Configuration is the ECU Configuration Description which is

5 of 27 Document ID 085: AUTOSAR\_RS\_ECUConfiguration - AUTOSAR confidential -

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

AUTOSAR CP Release 4.3.1

V2.1.0 R4.0 Rev 3

> **.exe ECU Executable**

<span id="page-8-0"></span>**1.1 Document Conventions**

([\[2\]](#page-5-1)).

9 of 31

Traceability ([\[2\]](#page-5-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-9-0"></span>**2 Related Documentationn**

The following input documents have been used in the development of these require-

The requirements collected in this document will be satisfied by two specification doc-

• ECU Configuration Specification [\[8\]](#page-5-7) This document provides the outline of the configuration methodology and the development guidelines for the ECU Configu-

• ECU Configuration Parameters XML [\[9\]](#page-5-8) This document contains the specification of the AUTOSAR standardized configuration parameters of BSW, RTE, SW-

• AUTOSAR General Requirements on Basic Software Modules [\[3\]](#page-5-2)

• AUTOSAR Requirements on Runtime Environment [\[4\]](#page-5-3)

• AUTOSAR Generic Structure Template [\[6\]](#page-5-5)

• AUTOSAR XML Schema Production Rules [\[7\]](#page-5-6)

<span id="page-9-1"></span>**2.1 Input Documents**

• AUTOSAR Methodology [\[1\]](#page-5-0)

<span id="page-9-2"></span>**2.2 Specification Documents**

Components and ECU integration.

*Abbreviation Meaning* BSW Basic Software

ECUC ECU Configuration SW-C Software Component

BSWMD Basic Software Module Description

**Table 2.1: Abbrevisations**

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

ration Parameters.

<span id="page-9-3"></span>**2.3 Abbreviations**

• AUTOSAR Glossary [\[5\]](#page-5-4)

ments:

uments:

10 of 31

[\[RS\\_ECUC\\_00008\]](#page-19-0) [\[RS\\_ECUC\\_00085\]](#page-20-0)

[\[RS\\_ECUC\\_00078\]](#page-17-0) [\[RS\\_ECUC\\_00079\]](#page-17-1) [\[RS\\_ECUC\\_00080\]](#page-17-2) [\[RS\\_ECUC\\_00082\]](#page-17-3) [\[RS\\_ECUC\\_00083\]](#page-18-1) [\[RS\\_ECUC\\_00084\]](#page-18-2)

[\[RS\\_ECUC\\_00086\]](#page-18-0)

[\[RS\\_ECUC\\_00086\]](#page-18-0)

[\[RS\\_ECUC\\_00049\]](#page-15-1)

[\[RS\\_ECUC\\_00050\]](#page-11-4)

[\[RS\\_ECUC\\_00048\]](#page-19-3)

[\[RS\\_ECUC\\_00047\]](#page-19-2)

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-10-0"></span>**3 Requirements Tracing**

ments of these.

11 of 31

The following table references the requirements specified in [\[10\]](#page-5-9) and links to the fulfill-

**Requirement Description Satisfied by**

conventions for symbols in its

re-flashing of configured BSW

of configured BSW data resolved

Basic Software shall support a tool based configuration

constraints to enable plausibility

**Table 3.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

rules for public symbols

<span id="page-10-4"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming

<span id="page-10-5"></span>**[RS\_BRF\_01028]** AUTOSAR shall provide naming

<span id="page-10-8"></span>**[RS\_BRF\_01120]** AUTOSAR shall support

data

<span id="page-10-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-10-1"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-10-7"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-10-6"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-10-3"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants

documentation

after system start-up

Modules shall provide configuration rules and

link-time configuration

pre-compile configuration

<span id="page-11-0"></span>**4 Requirements on ECU Configuration**

The requirements in this section all concern how the ECU Configuration Template shall

**[RS\_ECUC\_00032] ECU Configuration Description shall be the root for the whole**

performed properly if all relevant information is accessible.

described using the SW component part of the meta model.

be aggregated or referenced in this template.

to avoid redundant elements in the model.

which is not specified by any other template.

Component Template, ECU Resource Template).

<span id="page-11-3"></span>**[RS\_ECUC\_00072] Support for referencing from dependent containers** d

Examples for such dependencies are:

*Rationale:* If there is a reference between two containers then it is assumed that there is a

• PortPin references the driver that uses this Pin

— AUTOSAR CONFIDENTIAL —

SignalPosition in the SystemTemplate

The ECU Configuration Template shall become the backbone for the integration of software on a particular ECU. Any necessary configuration information shall

Integration of software means basically the resolution of interdependencies among particular parts of the software. The resolution process can only be

Note that this requirement does not imply that all relevant information is copied into the template. References to elements in other templates may be included

The ECU Configuration Template will include references to SW Components

It will also allow to specify the sequencing of runnables within task, something

Consequence: ECU Configuration tools (editors and generators) need to be able to read parts of other templates as well (like System Template, SW

It shall be possible to define references from parameter container to other parameter definitions in the ECUC Parameter definition and to elements in other AUTOSAR templates for standardized AUTOSAR Configuration

dependency from the referencing container to the referenced container.

• The BitPosition of a COM Signal in an IPdu is defined by the

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-11-1"></span>**4.1 Requirements on the Template**

**configuration information of an ECU** d

<span id="page-11-2"></span>be defined.

*Description:*

*Rationale:*

*Use Case:*

*Dependencies:*

*Material:* –

*Type:* valid

parameters.

*Supporting*

*Description:*

*Use Case:*

*Supporting*

<span id="page-11-4"></span>c*()*

12 of 31

*Dependencies:* –

*Material:* –

c*()*

*Type:* valid

**[RS\_ECUC\_00050] Specify ECU Configuration Parameter Definition** d

ranges and predefined values.

• 0 <= Data\_Length <= 8

omitted by an implementation.

Configuration Description [\[8\]](#page-5-7).

<span id="page-12-1"></span>**[RS\_ECUC\_00070] Support mandatory and optional containers** d

parameter.

*Use Case:* • Clock frequency needs to be > 0;

*Description:* Definition of ECU Configuration Parameters and their constraints such as

**[RS\_ECUC\_00055] Support standardization of mandatory and optional configu-**

In the standardization of ECU Configuration Parameter Definitions it shall be possible to define if a parameter is mandatory or optional. The definition of optional and mandatory shall be as follows: A mandatory parameter must be implemented by all implementations of that module. It must always be present in a completed ECU configuration description. An optional parameter may be

Parameters which are not applicable for every implementation can anyhow be standardized if it is clarified that not every implementation needs to support that

Note that for a concrete implementation a parameter is either supported and must then be present in the ECU configuration or not supported and must then not be present. Thus for a concrete implementation no optionality exists anymore, only in the standardized version of the parameter definition.

Note that an implementation may still choose to fix the value for a mandatory parameter (e.g. an object code delivery fixes the values of pre-compile parameters). Anyhow, the value selected must then be stated in the ECU

The parameter ACTIVATE\_PULLUP in the PORT Module is only needed if the hardware supports it. Thus an implementation of the PORT module may omit

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

the parameter if the target HW does not support pull ups.

— AUTOSAR CONFIDENTIAL —

configuration class, value range, multiplicities have to be captured.

Constraints on configuration parameters are important to be identified and verified. This also includes validity of the actual parameters themselves, like

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-12-0"></span>c*[\(SRS\\_BSW\\_00167\)](#page-10-1)*

**ration parameters** d

*Type:* valid

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

c*()*

13 of 31

*Dependencies:* –

*Material:* –

*Type:* valid

It shall be possible to group configuration parameters into a hierarchy of containers. It shall be possible to define if a container is mandatory or optional. The definition of optional and mandatory shall be as follows: A mandatory container defined in a module must be implemented by all implementations of that module. It must always be present in a completed ECU Configuration description. All parameters and sub-containers of that container must also be

An optional container may be omitted by an implementation. If an optional container is omitted, all parameters and sub-containers defined within that container are omitted as well, independent of whether they are defined optional

Containers which are not applicable for every implementation can anyhow be standardized if it is clarified that not every implementation needs to support that

An ADC module may define a set of parameters for each ADC channel for the

microcontroller, none of these parameters is useful. If a channel is defined, then all mandatory parameters for that channel should be filled in. So it is better to define an optional container that includes mandatory parameters than defining several optional parameters (which may then be omitted independently

microprocessor. If there is no ADC channel present on a specific

*Description:* ECU Configuration description shall contain each configuration information only once, even if it is required to configure several modules.

<span id="page-13-1"></span>**[RS\_ECUC\_00002] Support of vendor-specific ECU Configuration Parameters** d

— AUTOSAR CONFIDENTIAL —

is still possible to include C in the template.

This helps to avoid inconsistency in the description and keeps the description

Definition of tasks used in the ECU may be relevant for OS configuration and RTE configuration. But it should only be defined once in the ECU configuration

ECU Configuration shall provide means for vendor specific information in addition to the standard configuration parameters, which are defined in the

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

Note that it is still allowed to include derived information: If configuration parameter C may be in principle calculated from configuration items A and B, it

present unless they are optional.

or mandatory.

of each other).

<span id="page-13-0"></span>**[RS\_ECUC\_00043] Duplication free description** d

compact.

template.

SWS of the BSW module.

container.

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

14 of 31

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

It has to be assured that really all ECU information can be stored in ECU Configuration description. So specific items can be passed to the generation

A special attribute and some tool settings for NVRAM Manager have to be defined in the ECU Configuration Parameter Definition and the actual values

The standardization of configuration parameters does not necessarily fix the configuration class of parameters. Instead it may define different configuration

There shall be only one configuration description mechanism for all different kinds of configuration classes. So regardless if "pre-compile-time" or "link-time" or "post-build-time" configuration is described the description format shall be

The description of the configuration shall be independent from the BSW

changes in the implementation, e.g. memory location for post-build-time

implementations. Additional information might be needed if the parameter class

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

class implementation variants of a module. An actual BSW module implementation does fix the configuration class for each parameter. This information has to be stored in the ECU Configuration Parameter definition.

If the parameter XXX\_DEV\_ERROR\_DETECT is specified to be only pre-compile configurable then the parameter value has to be identical in all

stored in the ECU Configuration Description.

<span id="page-14-0"></span>**[RS\_ECUC\_00046] Support definition of configuration class** d

*Dependencies:* [\[RS\\_ECUC\\_00018\]](#page-16-0) is requiring extension mechanism to support the evolution

*Description:* The ECU Configuration parameter definition shall support the definition of the

configuration class of configuration parameters.

configuration sets of this BSW module instance.

<span id="page-14-1"></span>**[RS\_ECUC\_00012] One description mechanism for different configuration**

— AUTOSAR CONFIDENTIAL —

The BSW SWS allows several configuration classes:

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

**classes** d

*Description:*

*Rationale:*

15 of 31

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

c*()*

*Material:* –

*Type:* valid

tools.

of the standard.

pre-compile time

post-build time.

link time

the same.

parameters.

If one BSW module is configured to be "pre-compile-time" configuration - and this module is exchanged against a "link-time" configuration one - the ECU

Configuration description shall not change due to this exchange.

<span id="page-15-1"></span>**[RS\_ECUC\_00049] ECU Configuration description shall be tool process-able** d

<span id="page-15-2"></span>**[RS\_ECUC\_00065] Development according to the AUTOSAR Generic Structure**

*Rationale:* The experience and tools already available for the AUTOSAR Modeling shall be

**[RS\_ECUC\_00066] Transformation of ECUC model according to the AUTOSAR**

*Description:* The ECU Configuration Template schema shall be derived using the model

*Rationale:* The experience and tools already available for the AUTOSAR Modeling from

*Use Case:* The template for the ECU Configuration is similar to other templates already

— AUTOSAR CONFIDENTIAL —

transformation described in the AUTOSAR XML Schema Production Rules.

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

*Use Case:* The template for the ECU Configuration is similar to other templates already

*Description:* The ECU Configuration Description shall be developed according to the

AUTOSAR Generic Structure Template.

*Description:* The ECU Configuration Descriptions shall be read- and writable by ECU

Configuration tools and generators. *Rationale:* The configuration of an ECU shall be supported by tools.

*Use Case:* ECU Configuration will have to have tool support.

*Use Case:*

*Supporting*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(SRS\\_BSW\\_00159\)](#page-10-2)*

**Template document** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting*

16 of 31

*Supporting*

<span id="page-15-0"></span>c*()*

reused.

**XML Schema Production Rules** d

done within AUTOSAR.

*Material:* AUTOSAR Generic Structure Template [\[6\]](#page-5-5)

other templates shall be reused.

done within AUTOSAR.

*Material:* AUTOSAR XML Schema Production Rules [\[7\]](#page-5-6).

*Supporting*

c*()*

<span id="page-16-0"></span>**[RS\_ECUC\_00018] Extension handling** d

of the standard.

standards next version.

part of the standard.

Description separately.

**[RS\_ECUC\_00025] Compatible with iterative design** d

configuration.

Description.

[\[RS\\_ECUC\\_00074\]](#page-16-1)

<span id="page-16-1"></span>**[RS\_ECUC\_00074] Support Sequential ECU Configuration** d

*Description:* The ECU Configuration must allow for later extensions to support the evolution

*Dependencies:* [\[RS\\_ECUC\\_00002\]](#page-13-1) is specifying vendor-specific extensions that will never be

*Description:* It shall be possible to edit the different parts of the ECU Configuration

*Use Case:* The RTE configuration editor can allocate an OS Task but still the OS

*Description:* Support iterative design as mandated by AUTOSAR methodology.

ECU configuration to be developed.

*Use Case:* Product design change after configuration of an ECU which requires a new

— AUTOSAR CONFIDENTIAL —

*Dependencies:* [\[RS\\_ECUC\\_00025\]](#page-16-2) implies that the tools can be used iteratively as well.

to be resolved sequentially and iteratively.

It may be possible, that extensions/additional aspects must be handled in the ECU Configuration and ECU resources which are currently not part of the standard. But at some point in time these extensions shall become part of the

If e.g. new type of ECU resources become available, it must be possible to easily incorporate this into the AUTOSAR architecture without changing the standard at once, since changes to the standard may take some time.

The ECU Configuration Description contains the configuration of several

configuration editor is able to change the properties of this OS Task.

It is rare that development of any product is finished without any design changes. A design change invariably requires iteration of some portion of the design stages. AUTOSAR tools will be used iteratively and this includes ECU

This is closely related with the usage of the System Constraint/Configuration

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

modules whose configurations influence each other. So the dependencies have

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Dependencies:*

*Material:* –

*Supporting*

17 of 31

<span id="page-16-2"></span>c*()*

*Material:* –

*Type:* valid

c*()*

*Material:* –

*Type:* valid

c*()*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-17-1"></span>c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

**Parameter definition** d

*Type:* valid

*Supporting*

*Rationale:*

18 of 31

*Supporting*

*Supporting*

<span id="page-17-0"></span>**[RS\_ECUC\_00078] Variable existence of container on value side** d

Configuration Parameter Description.

*Use Case:* Variable existence of an OSTask.

**[RS\_ECUC\_00079] Variable existence of value** d

variable.

<span id="page-17-2"></span>**[RS\_ECUC\_00080] Variable value** d

*Description:* The existence of a container and its substructure shall be variable in the ECU

enabling variability on container many use-cases can be supported.

*Rationale:* Containers hold most of the structure of the configuration description. By

*Description:* The existence of a parameter or reference shall be variable in the ECU

*Rationale:* In case a parameter or reference is optional the existence of the value can be

Configuration Parameter Description.

*Use Case:* Specifying the choice between several alternative parameters.

*Description:* The value of a parameter or reference shall be variable in the ECU

<span id="page-17-3"></span>**[RS\_ECUC\_00082] Variable lower and upper multiplicity in ECU Configuration**

Through the lower and upper multiplicity the existence of elements in the ECU Configuration Parameter description is controlled. Making the bounds variable

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

*Description:* The definition of the lower and upper multiplicity in the ECU Configuration

*Use Case:* Make the decision whether parameters are mandatory or optional variant.

— AUTOSAR CONFIDENTIAL —

Parameter definition shall be variable.

allows for freedom in the definition.

Configuration Parameter Description. *Rationale:* Calculating the value of a parameter based on variant selectors. *Use Case:* Configuring multiple baud rates of a bus based on variation.

<span id="page-18-1"></span>**[RS\_ECUC\_00083] Variable default value in ECU Configuration Parameter defini-**

variable. This variation is not supported for "enumeration parameter definition"

meaningful default values these shall be variant in order to adjust them.

*Description:* The default value in the ECU Configuration Parameter definition shall be

*Rationale:* The default value is a first value which is entered for parameters. To allow

<span id="page-18-2"></span>**[RS\_ECUC\_00084] Variable min and max ranges in ECU Configuration Parameter**

*Description:* The min and max ranges of ECU Configuration Parameters shall be variable in

*Rationale:* Relationships between variation and the min/max values are quite often in the definition of the ECU Configuration Parameter definition. *Use Case:* The max value for the NvRamBlockId can be either 255 or 65535, depending whether a 8- or 16-bit selection has been chosen.

**[RS\_ECUC\_00086] The TPS\_ECUConfiguration shall provide naming conven-**

Allow automatic processing of specification elements.

— AUTOSAR CONFIDENTIAL —

The TPS\_ECUConfiguration shall provide naming conventions for public symbols. This especially includes requirement ids, module abbreviations, meta

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

data and configuration symbols used in the document of a release.

the ECU Configuration Parameter definition.

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

<span id="page-18-0"></span>c*[\(RS\\_BRF\\_01136\)](#page-10-3)*

**tions for public symbols.** d

*Type:* valid

*Use Case:* – *Dependencies:* –

*Material:* –

*Supporting*

*Description:*

*Rationale:*

*Supporting*

19 of 31

*Supporting*

**definition** d

*Use Case:* Make the value of the default variant.

*Supporting*

**tion** d

c*[\(RS\\_BRF\\_01024,](#page-10-4) [RS\\_BRF\\_01028\)](#page-10-5)*

configurable.

*Material:* AUTOSAR Glossary [\[5\]](#page-5-4)

*Material:* AUTOSAR Glossary [\[5\]](#page-5-4)

*Type:* valid

*Dependencies:* –

c*[\(SRS\\_BSW\\_00345\)](#page-10-6)*

*Type:* valid

*Dependencies:* –

<span id="page-19-0"></span>c*[\(SRS\\_BSW\\_00344\)](#page-10-7)*

*Type:* valid

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

20 of 31

*Dependencies:* –

*Description:*

*Rationale:*

*Supporting*

<span id="page-19-1"></span>**4.2 Requirements from the clients of the ECUC**

<span id="page-19-2"></span>**[RS\_ECUC\_00047] Pre-compile time configuration of BSW** d

needs to support those parameters. *Use Case:* Support of pre-compile time configuration parameters.

<span id="page-19-3"></span>**[RS\_ECUC\_00048] Link time configuration of BSW** d

link time or post-build time. *Use Case:* Support of link time configuration parameters.

**[RS\_ECUC\_00008] Post-build time configuration of BSW** d

time configurable.

frame timing.

*Material:* AUTOSAR Glossary [\[5\]](#page-5-4)

are defined to be post-build configurable.

The configuration of parameters of BSW at pre-compile time shall be possible

Some AUTOSAR BSW module's configuration parameters are defined to be pre-compile time configurable for efficiency reasons. The ECU Configuration

for configuration parameters that are defined to be pre-compile time

*Description:* The configuration of parameters of BSW during link time shall be possible for

*Rationale:* When a BSW module is delivered as object code it can only be configured at

*Description:* It shall be possible to reconfigure configuration parameters post-build time that

— AUTOSAR CONFIDENTIAL —

This will allow post-build time configuration of the BSW Components in an ECU to adapt to changes in the surrounding system. The effect on the overall system must be taken into account when defining a parameter as post-build

The FMC development and after sales methodology heavily depends on the possibility to reconfigure the CAN and LIN communication post-build time. The main configuration items are mapping of signals into frames, frame priority and

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

configuration parameters that are defined to be link time configurable.

<span id="page-20-0"></span>**[RS\_ECUC\_00085] Handling different configuration variants at post-build time** d

*Description:* It shall be possible to have variation points in the ECU configuration which are

*Rationale:* This will allow the existence of several ECU configuration variants in one ECU.

The same ECU software can be used for multiple ECUs which share the same application (e.g. left and right door modules) and the correct configuration for

ECU Configuration SHALL support all configuration parameters defined in the BSW SWS documents. The list of all supported modules can be found in the

• BSW SWS define a list of configuration parameters. These parameters

• The OS SWS will identify configuration parameters from existing formats (such as OIL) and place them in the SWS. In that case only the content

Some BSW module types can be present multiple times within one ECU, using

For some BSW modules it is not possible to have multiple instances like the

on an ECU, there is a need for two different BSW drivers to cope with these.

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

different implementations, e.g. FLASH, EEP and watchdog drivers.

need to be reflected in the ECU Configuration template.

of OIL is used in the ECUC, not the actual format itself.

bound at post-build time.

**[RS\_ECUC\_00039] Support configuration of BSW** d

each one of them is chosen at runtime.

Layered Software Architecture document [\[11\]](#page-5-10). *Rationale:* The BSW has to be configured out of the ECU Configuration description.

*Material:* Related released specifications of BSW modules [\[11\]](#page-5-10).

OS, NVRAM-Manager, etc.

<span id="page-20-2"></span>**[RS\_ECUC\_00015] Configuration of multiple instances of BSW modules** d

BSW module type on one ECU - if applicable.

*Description:* It shall be possible to describe the configuration of multiple instances of one

*Use Case:* When two different external EEPROM chips from different vendors are present

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_BRF\\_01120\)](#page-10-8)*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

21 of 31

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

<span id="page-20-1"></span>c*[\(RS\\_BRF\\_01120\)](#page-10-8)*

*Type:* valid

*Material:* AUTOSAR Glossary [\[5\]](#page-5-4)

**[RS\_ECUC\_00021] Select AUTOSAR SW Component and BSW Module imple-**

*Description:* Allow selection of a specific SW Module implementation if more than one is

• Multiple CAN drivers from different vendors. • Multiple driver versions from a single vendor.

*Description:* Parts of software (code, data) shall be map-able to specific memory areas.

to be able to change the data later on.

*Description:* The generation and configuration of the RTE shall be supported.

*Use Case:* Analyze all configuration requirements of RTE SWS document.

*Rationale:* The RTE has to be generated and configured on the basis of the ECUC's

— AUTOSAR CONFIDENTIAL —

will not be initialized during ECU start-up.

Each software consists of several sections which are defined when developing/compiling the software. Those sections need to be placed in

• If data shall be post-build configurable it needs to be placed in

Software needs to publish the memory sections that have been used while developing/compiling the software. This needs to be part of the BSWMD [\[12\]](#page-5-11)

non-volatile memory. The location the data is placed is needed for tools

• Certain SW variables have to be placed in a NOINIT memory area which

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-21-1"></span>**[RS\_ECUC\_00068] Mapping of software sections to memory** d

different memory areas on the ECU.

and the SWC-T [\[13\]](#page-6-0).

**[RS\_ECUC\_00040] Support configuration of RTE** d

information.

*Material:* Specification of Memory Mapping [\[14\]](#page-6-1)

• Different implementations of an AUTOSAR SW Component.

*Rationale:* Multiple implementations (code) of modules may be available for incorporation into a system configuration. A specific selection may be required.

<span id="page-21-0"></span>c*()*

**mentation** d

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Dependencies:*

*Type:* valid

*Dependencies:* –

*Supporting*

<span id="page-21-2"></span>c*()*

22 of 31

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Type:* valid

available.

<span id="page-22-0"></span>**[RS\_ECUC\_00076] Support the configuration of which AUTOSAR Services are**

*Rationale:* There may be ECUs which do not need all AUTOSAR Services, so a subset

*Use Case:* If the ECU does not use any NvRam there is no need for a NvRam Manager on

AUTOSAR defines several services which may be integrated into an ECU. It shall be possible to define which AUTOSAR Services are present on a specific

AUTOSAR SW Components shall be instantiated on an ECU. The relevant information has to be provided to enable their integration and execution on that

The SW Component requires NVRAM Blocks with symbolic IDs. The NVRAM Manager configuration is assigning specific ID values and needs to configure

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Supporting*

*Use Case:*

23 of 31

c*()*

d

c*()*

c*()*

*Material:* –

**available on a specific ECU** d

ECU.

this ECU.

ECU.

*Use Case:* Usage of AUTOSAR SW Components.

may be defined.

<span id="page-22-1"></span>**4.3 Requirements from Software Components**

<span id="page-22-2"></span>**[RS\_ECUC\_00041] Support AUTOSAR SW-Component integration** d

*Description:* The integration of AUTOSAR SW Components shall be supported.

<span id="page-22-3"></span>**[RS\_ECUC\_00073] Support Service Configuration of AUTOSAR SW Components**

*Description:* ECU Configuration shall support configuration of the interface between the AUTOSAR SW Components and the AUTOSAR Services.

— AUTOSAR CONFIDENTIAL —

*Rationale:* During the configuration of an ECU, specific values for AUTOSAR SW Components service access need to be configured.

those values in the SW Component.

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

<span id="page-23-0"></span>**[RS\_ECUC\_00016] Execution order of runnable entities within one OS task** d

tasks across SW-Component borders.

when the OS task is activated.

<span id="page-23-2"></span>**[RS\_ECUC\_00071] Support for Generic Configuration Editor** d

configuration editors.

defined parameters.

*Description:* It shall be possible to describe the execution order of runnable entities with OS

is passed from one SW-C to the next in a defined order.

<span id="page-23-1"></span>**4.4 Requirements on the Configuration Parameter Definition**

configuration editors for simple BSW modules.

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

The SW-C template can only describe constraints on the execution order of runnable entities within one SW-Component. But it has to be possible to describe execution order between SW Component's runnable entities mapped to a specific OS task to establish control flow algorithms where the control flow

Three periodically executed runnable entities are mapped to one OS task. It has to be defined in which order those runnable entities are to be executed

ECU Parameter definition shall be defined in a tool processable format. The parameter definitions shall contain enough information to support generic

Reduce the number of configuration editors required to configure an ECU. Simple BSW modules should be configurable with generic configuration editors. This also reduces the effort of BSW vendors who do not need to write specific

A Generic Configuration Editor may read in parameter definitions for standardized and HW-vendor specific parameters. It may then display all defined parameters and allows to fill a ECU Configuration Description with all

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

c*()*

24 of 31

*Dependencies:* –

*Material:* –

c*()*

*Material:* –

*Type:* valid

<span id="page-24-0"></span>**4.5 Process requirements**

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

c*()*

25 of 31

c*()*

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

<span id="page-24-3"></span>**4.6 External Requirements**

<span id="page-24-1"></span>taken and will be removed at a later stage.

engineers.

**[RS\_ECUC\_00029] Identify mechanisms not criteria** d

<span id="page-24-2"></span>**[RS\_ECUC\_00030] Clarify configuration terminology** d

These requirements provide information what the goal for the document is going to be. They are only informative in the sense that they are used to communicate the actions

utilizing the mechanism for an application build.

provide algorithms for finding the best setting.

*Description:* Ensure that all configuration terminology introduced into AUTOSAR is

*Use Case:* Powertrain Applications Calibration Engineers interpret the meaning of

These are requirements that the ECU Configuration Description is not able to satisfy

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-24-4"></span>by its own. These requirements are placed on other AUTOSAR work products.

**[RS\_ECUC\_00057] Memory needs of BSW modules** d

adequately explained, by glossary entries or other documentation.

Terms such as "pre-compile configuration", "link time configuration" and "post-build time configuration" mean different things depending on the point in development that they are applied. The work package must ensure that any terminology used is adequately clarified for each context in which it may appear.

"post-build time configuration" differently to Powertrain Software Engineers.

*Use Case:* The configuration parameter definition will only define valid ranges, but not

*Dependencies:* This should be part of the WP scope definition chapter of some deliverable.

The WP products will only identify the methods and mechanisms that may be used to configure ECUs but will not identify any engineering trade-offs (e.g. between performance and size) that must be considered by configuration

The mechanisms are application independent so all potential impacts cannot be assessed. Application specific trade-offs must be considered by engineers

BSW modules shall provide information on the memory needs for the module.

This is also true when the memory need is dependent on the actual

Post build data for COM stack varies in size, depending on the number of frames sent and received, code size (ROM) may vary for generated code. Data

Resources not used by any BSW module (standard AUTOSAR or Complex Device Driver) are not initialized by ECU software. This may affect the robustness of an ECU and cause unexpected interrupts or result in spurious

When unused (thus un-initialized) resources are identified a user may add appropriate drivers to the ECU which at least initialize these resources (e.g.

ECU Configuration tool shall identify micro controller registers which are configured and/or accessed by more than one BSW module in an inconsistent

(Note: This is a requirement on the tool - not on the ECUC template)

— AUTOSAR CONFIDENTIAL —

BSW modules (AUTOSAR drivers, complex drivers etc) may directly access micro controller registers. When BSW modules, possibly even from different vendors, are integrated into a single ECU then these modules may try to configure the same micro controller registers differently. Such conflicts must be

4 LSB of a register are used by the GPT Driver, the 4 MSB of the same register are used by the ICU. If both modules write the entire register (8 bit) then they overwrite each other's configuration setting. Once a conflict is identified, different BSW module implementations or different BSW configuration may be

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

*Rationale:* The amount of memory required typically depends on the configuration of the module and is finally determined at latest after configuration.

*Dependencies:* This is a requirement on the BSW Module Description, even though the actual

structures in RAM and EEPROM may vary as well.

*Description:* ECU Configuration shall identify unused resources present in an ECU.

explicitly disable unused interrupts or I/O ports).

<span id="page-25-1"></span>**[RS\_ECUC\_00056] Identify conflicting usage of micro controller registers** d

*Material:* This would have to be checked by the tool-chain and/or process.

(Note: This is a requirement on the tool - not on the template)

value might depend on the configuration.

<span id="page-25-0"></span>**[RS\_ECUC\_00036] Identify un-initialized resources.** d

EMC issues.

*Description:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

26 of 31

*Dependencies:* –

c*()*

*Dependencies:* –

*Type:* valid

way.

identified.

*Material:* [RS\_BSWMD\_00009] [\[12\]](#page-5-11)

used to resolve the problem.

c*()*

*Material:* –

*Type:* valid

configuration.

<span id="page-26-0"></span>**[RS\_ECUC\_00062] Configuration option to initialize unused memory** d

initialize unused memory to a default value.

case of improper pointer operations.

*Description:* The AUTOSAR build environment shall provide a configuration option to

execution. Initialization of unused memory improves reliability.

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

Faulty ECU software may access memory locations which are normally not used. Faulty ECU software may even attempt to execute code in memory locations which are not used. Unused RAM contains random data which can cause non-deterministic behavior in case of an erroneous read-access or

(Note: This is a requirement on the build tool/environment - not on the template)

Fill unused memory (especially ROM/FLASH) with HALT instructions to increase robustness against unwanted code execution. Fill RAM with default value (0 or HALT instruction) to reduce threat of non-deterministic behavior in

c*()*

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting*

c*()*

27 of 31

*Dependencies:* –

*Material:* –

<span id="page-27-0"></span>**5 Change History**

<span id="page-27-2"></span>**5.1.1 Added Traceables in R4.0.1**

[\[RS\\_ECUC\\_00080\]](#page-17-2) Variable value

<span id="page-27-3"></span>**5.1.2 Changed Traceables in R4.0.1**

<span id="page-27-4"></span>**5.1.3 Deleted Traceables in R4.0.1**

**Id Heading**

28 of 31

**Id Heading**

[\[RS\\_ECUC\\_00078\]](#page-17-0) Variable existence of container [\[RS\\_ECUC\\_00079\]](#page-17-1) Variable existence of value

tion

[\[RS\\_ECUC\\_00046\]](#page-14-0) Support definition of configuration class

tence Rules for XML [\[RS\\_ECUC\\_00072\]](#page-11-3) Support for referencing from dependent containers

ment

**Id Heading**

<span id="page-27-1"></span>**5.1 Change History for AUTOSAR R4.0.1 against R3.1.5**

[\[RS\\_ECUC\\_00082\]](#page-17-3) Variable lower and upper multiplicity in ECU Configuration Parameter defini-

**Table 5.1: Added SRS Items in R4.0.1**

[\[RS\\_ECUC\\_00065\]](#page-15-2) Development according to the AUTOSAR Generic Structure Template docu-

[\[RS\\_ECUC\\_00066\]](#page-15-0) Transformation of ECUC model according to the AUTOSAR Model Persis-

**Table 5.2: Changed SRS Items in R4.0.1**

**Table 5.3: Removed SRS Items in R4.0.1**

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

[ECUC\_0075] Support exactly one to be configured micro-controller per ECU

[\[RS\\_ECUC\\_00084\]](#page-18-2) Variable min and max ranges in ECU Configuration Parameter definition

[\[RS\\_ECUC\\_00083\]](#page-18-1) Variable default value in ECU Configuration Parameter definition

<span id="page-28-0"></span>**5.2 Change History for AUTOSAR R4.0.3 against R4.0.1**

<span id="page-28-4"></span>**5.3 Change History for AUTOSAR R4.1.1 against R4.0.3**

<span id="page-28-5"></span>**5.4 Change History for AUTOSAR R4.1.2 against R4.1.1**

<span id="page-28-6"></span>**5.5 Change History for AUTOSAR R4.1.3 against R4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

**Table 5.4: Changed SRS Items in R4.0.3**

[\[RS\\_ECUC\\_00083\]](#page-18-1) Excluded "enumeration parameter definition"

<span id="page-28-1"></span>**5.2.1 Added Traceables in 4.2.1**

<span id="page-28-2"></span>**5.2.2 Changed Traceables in R4.0.3**

**Id Heading**

<span id="page-28-3"></span>**5.2.3 Deleted Traceables in 4.2.1**

none

none

No changes.

No changes.

No changes.

29 of 31

<span id="page-29-0"></span>**5.6 Change History for AUTOSAR R4.2.1 against R4.1.3**

[\[RS\\_ECUC\\_00085\]](#page-20-0) Handling different configuration variants at post-build time

[\[RS\\_ECUC\\_00086\]](#page-18-0) The TPS\_ECUConfiguration shall provide naming conventions for public sym-

**Table 5.5: Added Traceables in 4.2.1**

[\[RS\\_ECUC\\_00082\]](#page-17-3) Variable lower and upper multiplicity in ECU Configuration Parameter defini-

**Table 5.6: Changed Traceables in 4.2.1**

[\[RS\\_ECUC\\_00066\]](#page-15-0) Transformation of ECUC model according to the AUTOSAR XML Schema

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

[\[RS\\_ECUC\\_00084\]](#page-18-2) Variable min and max ranges in ECU Configuration Parameter definition

[\[RS\\_ECUC\\_00083\]](#page-18-1) Variable default value in ECU Configuration Parameter definition

<span id="page-29-4"></span>**5.7 Change History for AUTOSAR R4.2.2 against R4.2.1**

<span id="page-29-5"></span>**5.8 Change History for AUTOSAR R4.3.0 against R4.2.2**

<span id="page-29-1"></span>**5.6.1 Added Traceables in 4.2.1**

<span id="page-29-2"></span>**5.6.2 Changed Traceables in 4.2.1**

**Id Heading**

[\[RS\\_ECUC\\_00080\]](#page-17-2) Variable value

<span id="page-29-3"></span>**5.6.3 Deleted Traceables in 4.2.1**

<span id="page-29-6"></span>**5.8.1 Added Traceables in 4.3.0**

<span id="page-29-7"></span>**5.8.2 Changed Traceables in 4.3.0**

Production Rules

**Id Heading**

none

none

30 of 31

No changes.

bols.

[\[RS\\_ECUC\\_00008\]](#page-19-0) Post-build time configuration of BSW

[\[RS\\_ECUC\\_00079\]](#page-17-1) Variable existence of value

tion

[\[RS\\_ECUC\\_00078\]](#page-17-0) Variable existence of container on value side

**Id Heading**

**Table 5.7: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 085: AUTOSAR\_RS\_ECUConfiguration

<span id="page-30-1"></span>**5.9 Change History for AUTOSAR R4.3.1 against R4.3.0**

<span id="page-30-0"></span>**5.8.3 Deleted Traceables in 4.3.0**

<span id="page-30-2"></span>**5.9.1 Added Traceables in 4.3.1**

<span id="page-30-3"></span>**5.9.2 Changed Traceables in 4.3.1**

<span id="page-30-4"></span>**5.9.3 Deleted Traceables in 4.3.1**

none

none

none

none

31 of 31