• Updated specification to avoid usage

• Specification of the format of the

of term MUST.

destinationType of an EcucForeignReferenceDef • Added support for Bsw Multicore Distribution in Ecuc module • Changed Document Status from

Final to published

postBuild variants

• Removed EcucSymbolic-NameReferenceDef

• Introduced postBuildVariantsUsed flag to improve the configuration of

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Document Title** Specification of ECU

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 295

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 87

Configuration

**Document Change History**

• Improved description of Post-build

• Improved Post-build loadable

• Introduction of Uri References • Minor corrections / clarifications /

refer to the BWCStatement

• Various fixes and clarifications

• Support unidirectional CDD

• Adapted range of parameter

• Added "origin" attribute to the

communication

MetaDataLength

EcucContainerDef

interface type (IF/TP)

parameter

atpUriDef

— AUTOSAR CONFIDENTIAL —

editorial changes; For details please

• Harmonization with TR\_Methodology

• Adapted CDD configuration to allow the configuration of the CDD

• Adapted the upper limit of PduLength

• Stereotyped EcucChoiceReferenceDef.destination and EcucSymbolicNameReferenceDef.destination with

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

variants

approach

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2 of 295

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Description of the variant handling approach to cope with PreCompile, Link and Post-Build Configuration parameters as alternative to the usage of multiple configuration

• Made the CDD configuration postBuildConfigurable • Updated sorting criteria for EcucContainerValues

• Clarified the production error

EcucReferenceDef and EcucChoiceReferenceDef is changed to EcucContainerDef • Extended the Ecu Query Language to describe configuration validity

• Extended CDD configuration with

• Added apiServicePrefix attribute to

EcucPartitionBswModuleExecution and EcucPartitionBswModuleDistin-

conversion of time parameters of

• Added EcucCoreDefinition to Ecuc

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

containers

SoAd interaction

EcucModuleDef

guishedPartition

• Updated section about the

main functions to ticks

configuration • The destination of

rules

• Added

module

— AUTOSAR CONFIDENTIAL —

2013-03-15 4.1.1 AUTOSAR

3 of 295

Administration

• ecuc\_sws\_5001 removed.

and destinationContext. • Clarified scope of parameters. • Clarified postBuildChangeable and multipleConfigurationContainer.

• Added annotation to

support to deprecated • Support for ordering of EcucParameters and EcucReferences

communication

references

— AUTOSAR CONFIDENTIAL —

VSMD"

• Clarified modeling of destinationType

EcucAbstractReferenceValue. • Updated semantics of definitionRef and introduced the term "pure

• Clarification of PostBuildSelectable, PostBuildLoadable in VSMD • Set configuration class affection

• Reworked CDD configuration to reflect the direction of the

• Clarified usage of symbolic name

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

2011-12-22 4.0.3 AUTOSAR

4 of 295

Administration

• Updated "refvalue" function

• Added requirement sws6045

parameter from bits to bytes • Added attribute "origin" to EcucEnumerationParamDef • Added "Template Glossary" to

• Changed specification of PduLength

• Added "Rules for navigating in Ecu Configuration Artifacts" chapter

hex-representation of integers

refinedModuleDef within class

• Changed calculation language key

• Changed structure of EcucQuery and EcucQueryExpression • Added section on Communication

EcucMemoryMappingCollection

• Implemented Calculation Formula

• Removed "annotation" from "EcucContainerValue"

• Reworked Parameter Value

Methodology chapter

Definition elements

• Reworked Service Component

• Updated rules for deriving VSMD

• Implemented Documentation support

• Implemented support for existence dependence of ECUC Parameter

• Added "Clock Tree Configuration"

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

• Added "CDD module" chapter

• Implemented Variant Handling

• Removed restriction on

• Updated description of

words to lower case

• Removed section on

requirements

Appendix

ModuleDef

Channel ID

concept

concept

representation

from StMD

concept

chapter

— AUTOSAR CONFIDENTIAL —

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

5 of 295

Administration

Administration

• Fixed foreign reference to PduToFrameMapping

ContainerDef.

Description

(VSMD)

Specification

information

extended

Services)

sets added

— AUTOSAR CONFIDENTIAL —

calculationFormula

• Added reference from Container to

• Removed reference from Container

Configuration Parameter Definition"

into the "Specification of ECU Configuration" (COM-Stack Configuration Patterns) • Updated interaction of ECU

Configuration with BSW Module

• Added specification items which

• Correction of "InstanceParamRef" definition in ECU Configuration

• Refined the available character set of

• Added clarification about the usage of ADMIN-DATA to track version

• Document meta information

• "Advice for users" revised • Legal disclaimer revised

• Added EcucElement,

• Legal disclaimer revised

• Small layout adaptations made

• Methodology chapter revised (incl. introduction of support for AUTOSAR

EcuSwComposition, configuration class affection, LinkerSymbolDef and LinkerSymbolValue to the metamodel

• Support for multiple configuration

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

define what is allowed when creating a Vendor Specific Module Definition

to ParamConfContainerDef.

• Changed representation of a ChoiceContainerDef in an ECU

Configuration Description • Moved sections from "ECU

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

6 of 295

Administration

Administration

Administration

Administration

Administration

2006-05-16 2.0 AUTOSAR

7 of 295

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

8 of 295

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

9 of 295

writing from the publisher.

[1 Introduction](#page-15-0) 16

[2 Configuration Metamodel](#page-24-0) 25

[2.1 Introduction](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2 ECU Configuration Template Structure](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [2.3 ECU Configuration Parameter Definition Metamodel](#page-28-0) . . . . . . . . . . 29 [2.3.1 ECU Configuration Parameter Definition top-level structure](#page-28-1) . 29 [2.3.1.1 Usage of the Admin Data](#page-29-0) . . . . . . . . . . . . . . . 30 [2.3.1.2 Life Cycle definition](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [2.3.1.3 Documentation Support](#page-33-0) . . . . . . . . . . . . . . . . 34 [2.3.2 ECU Configuration Module Definition](#page-35-0) . . . . . . . . . . . . . 36 [2.3.3 Container Definition](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [2.3.3.1 Choice Container Definition](#page-44-0) . . . . . . . . . . . . . . 45 [2.3.4 Common Configuration Elements](#page-47-0) . . . . . . . . . . . . . . . 48 [2.3.4.1 Variant Handling](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [2.3.4.2 Configuration Multiplicity](#page-47-2) . . . . . . . . . . . . . . . . 48 [2.3.4.3 Common Configuration Attributes](#page-50-0) . . . . . . . . . . . 51 [2.3.5 Parameter Definition](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [2.3.5.1 Boolean Type](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [2.3.5.2 Integer Type](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [2.3.5.3 Float Type](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [2.3.5.4 String Parameter](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [2.3.5.5 Linker Symbol Parameter](#page-67-0) . . . . . . . . . . . . . . . 68 [2.3.5.6 Function Name Parameter](#page-68-0) . . . . . . . . . . . . . . . 69 [2.3.5.7 Enumeration Parameter](#page-69-0) . . . . . . . . . . . . . . . . 70 [2.3.5.8 Enumeration Literal Definition](#page-69-1) . . . . . . . . . . . . . 70 [2.3.5.9 AddInfo](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [2.3.6 References in Parameter Definition](#page-72-1) . . . . . . . . . . . . . . 73 [2.3.6.1 Reference](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [2.3.6.2 Choice Reference](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [2.3.6.3 Foreign Reference](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [2.3.6.4 Instance Reference](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [2.3.6.5 Symbolic Name Reference](#page-81-0) . . . . . . . . . . . . . . 82 [2.3.6.6 Uri Reference](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [2.3.7 Derived Parameter Specification](#page-89-0) . . . . . . . . . . . . . . . . 90 [2.3.7.1 Derived Parameter Calculation Formula](#page-90-0) . . . . . . . 91

[2.3.7.2 Restrictions on Configuration Class of Derived Pa-](#page-101-0)

[2.3.8 Existence dependence of ECUC Parameter Definition elements1](#page-101-1)02 [2.3.9 Validation conditions](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . 106 [2.4 ECU Configuration Value Metamodel](#page-107-0) . . . . . . . . . . . . . . . . . . . 108

— AUTOSAR CONFIDENTIAL —

[rameters](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . 102

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[1.1 Abbreviations](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [1.2 Document Conventions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [1.3 Requirements Tracing](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Table of Contents**

10 of 295

[2.4.1 ECU Configuration Value Top-Level Structure](#page-107-1) . . . . . . . . . 108 [2.4.2 Module Configurations](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [2.4.2.1 Splitable ModuleConfiguration](#page-114-0) . . . . . . . . . . . . 115 [2.4.3 Parameter Container Description](#page-118-0) . . . . . . . . . . . . . . . . 119 [2.4.3.1 Choice Containers](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [2.4.4 Parameter Values](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . 125 [2.4.4.1 Textual Parameter Value](#page-127-0) . . . . . . . . . . . . . . . . 128 [2.4.4.2 Numerical Parameter Value](#page-128-0) . . . . . . . . . . . . . . 129 [2.4.4.3 AddInfo Parameter Value](#page-129-0) . . . . . . . . . . . . . . . 130 [2.4.5 References in the ECU Configuration Metamodel](#page-130-0) . . . . . . 131 [2.4.5.1 Instance Reference Values](#page-134-0) . . . . . . . . . . . . . . 135 [2.4.5.2 Representation of Symbolic Names](#page-136-0) . . . . . . . . . . 137 [2.4.6 Derived Parameters in an ECU Configuration Description](#page-142-0) . . 143

2.4.7 Using Variant Handling [to Cope with Several Binding](#page-143-0)

[3 ECU Configuration Parameter Definition SWS implications](#page-152-0) 153

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

11 of 295

[3.1 Formalization aspects](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [3.1.1 ECU Configuration Parameter Definition table](#page-153-0) . . . . . . . . 154 [3.2 AUTOSAR Stack Overview](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [3.3 Virtual Module EcuC](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [3.3.1 Hardware description](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . 163 [3.3.2 Definition of Partitions](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . 164 [3.3.3 PostBuild Variants](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . 169 [3.3.4 Variation Resolver Description](#page-169-0) . . . . . . . . . . . . . . . . . 170 [3.3.5 UnitGroup Assignment](#page-171-0) . . . . . . . . . . . . . . . . . . . . . 172 [3.3.6 Definition of Pdus](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . 173 [3.3.7 Pdu Meta-Data](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [3.4 COM-Stack configuration](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [3.4.1 Handle IDs](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [3.4.1.1 Handle ID concept](#page-183-2) . . . . . . . . . . . . . . . . . . . 184 [3.4.1.2 Definition of Handle IDs](#page-184-0) . . . . . . . . . . . . . . . . 185 [3.4.1.3 Agreement on Handle IDs](#page-186-0) . . . . . . . . . . . . . . . 187 [3.4.1.4 Handle IDs with symbolic names](#page-187-0) . . . . . . . . . . . 188 [3.4.2 Configuration examples for the Pdu Router](#page-189-0) . . . . . . . . . . 190 [3.4.2.1 Tx from Com to CanIf](#page-189-1) . . . . . . . . . . . . . . . . . 190 [3.4.2.2 Rx from CanIf to Com](#page-191-0) . . . . . . . . . . . . . . . . . 192 [3.4.2.3 Gateway from CanIf to FrIf](#page-192-0) . . . . . . . . . . . . . . . 193 [3.4.3 Communication Channel IDs](#page-192-1) . . . . . . . . . . . . . . . . . . 193 [3.5 CDD module](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [3.5.1 Pdu Router](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [3.5.2 COM Interface modules](#page-204-0) . . . . . . . . . . . . . . . . . . . . . 205 [3.5.3 Communication Manager](#page-206-0) . . . . . . . . . . . . . . . . . . . . 207 [3.5.4 Generic Network Management](#page-207-0) . . . . . . . . . . . . . . . . . 208

[2.4.7.1 Example of ECU configuration using](#page-144-0) Variant

Times in the [ECU Configuration Value Description](#page-143-0) 144

[Handling](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . 145

[3.5.5 Socket Adaptor](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 209 [3.5.6 J1939Rm](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [3.5.7 Global Time Synchronization](#page-213-0) . . . . . . . . . . . . . . . . . . 214 [3.6 EcuM configuration to initialize post-build capable BSW Modules](#page-217-0) . . . 218 [3.7 Optional reporting of Production Errors and Extended Production Errors](#page-217-1) 218 [3.8 Converting time parameters of main functions to ticks](#page-217-2) . . . . . . . . . . 218 [3.9 Clock Tree Configuration](#page-218-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 219

[definitions](#page-221-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222

[4 Rules to follow in different configuration activities](#page-221-0) 222

[4.2 Rules for building the Base ECU configuration](#page-234-0) . . . . . . . . . . . . . . 235 [4.3 Rules for Configuration Editors](#page-236-0) . . . . . . . . . . . . . . . . . . . . . . 237 [4.4 Rules for navigating in Ecu Configuration Artifacts](#page-238-0) . . . . . . . . . . . . 239 [4.5 Post-build Time Consistency](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . . . 240

[A Possible Implementations for the Configuration Steps](#page-240-0) 241

[B AUTOSAR Service Components](#page-245-0) 246

[C Glossary](#page-247-0) 248

[D Change History](#page-251-0) 252

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

12 of 295

[D.1 Change History between AUTOSAR R4.0.1 against R3.1.5](#page-251-1) . . . . . . . 252 [D.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0](#page-251-2) 252 [D.1.2 Deleted SWS Items](#page-251-3) . . . . . . . . . . . . . . . . . . . . . . . 252 [D.1.3 Changed SWS Items](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . 253 [D.1.4 Added SWS Items](#page-252-1) . . . . . . . . . . . . . . . . . . . . . . . . 253 [D.2 Change History between AUTOSAR R4.0.2 against R4.0.1](#page-254-0) . . . . . . . 255 [D.2.1 Changed SWS Items](#page-254-1) . . . . . . . . . . . . . . . . . . . . . . 255 [D.2.2 Added SWS Items](#page-254-2) . . . . . . . . . . . . . . . . . . . . . . . . 255 [D.3 Change History between AUTOSAR R4.0.3 against R4.0.2](#page-254-3) . . . . . . . 255 [D.3.1 Deleted SWS Items](#page-254-4) . . . . . . . . . . . . . . . . . . . . . . . 255 [D.3.2 Changed SWS Items](#page-255-0) . . . . . . . . . . . . . . . . . . . . . . 256 [D.3.3 Added SWS Items](#page-255-1) . . . . . . . . . . . . . . . . . . . . . . . . 256 [D.3.4 Added Constraints](#page-256-0) . . . . . . . . . . . . . . . . . . . . . . . . 257 [D.4 Change History between AUTOSAR R4.1.1 against R4.0.3](#page-256-1) . . . . . . . 257 [D.4.1 Deleted SWS Items](#page-256-2) . . . . . . . . . . . . . . . . . . . . . . . 257 [D.4.2 Changed SWS Items](#page-256-3) . . . . . . . . . . . . . . . . . . . . . . 257 [D.4.3 Added SWS Items](#page-256-4) . . . . . . . . . . . . . . . . . . . . . . . . 257 [D.4.4 Added Constraints](#page-257-0) . . . . . . . . . . . . . . . . . . . . . . . . 258

[A.1 Alternative Approaches](#page-240-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 241 [A.1.1 Alternative Configuration Editor Approaches](#page-240-2) . . . . . . . . . 241 [A.1.1.1 Custom Editors \(Informative\)](#page-241-0) . . . . . . . . . . . . . 242 [A.1.1.2 Generic Tools \(Informative\)](#page-242-0) . . . . . . . . . . . . . . 243 [A.1.1.3 Tools Framework \(Informative\)](#page-243-0) . . . . . . . . . . . . 244 [A.1.2 Alternative Generation Approaches](#page-243-1) . . . . . . . . . . . . . . 244

[4.1 Deriving vendor specific module definitions from standardized module](#page-221-1)

[D.5 Change History between AUTOSAR R4.1.2 against R4.1.1](#page-258-0) . . . . . . . 259 [D.5.1 Deleted SWS Items](#page-258-1) . . . . . . . . . . . . . . . . . . . . . . . 259 [D.5.2 Changed SWS Items](#page-258-2) . . . . . . . . . . . . . . . . . . . . . . 259 [D.5.3 Added SWS Items](#page-258-3) . . . . . . . . . . . . . . . . . . . . . . . . 259 [D.6 Change History between AUTOSAR R4.1.3 against R4.1.2](#page-259-0) . . . . . . . 260 [D.6.1 Deleted SWS Items](#page-259-1) . . . . . . . . . . . . . . . . . . . . . . . 260 [D.6.2 Changed SWS Items](#page-259-2) . . . . . . . . . . . . . . . . . . . . . . 260 [D.6.3 Added SWS Items](#page-259-3) . . . . . . . . . . . . . . . . . . . . . . . . 260 [D.6.4 Added Constraints](#page-259-4) . . . . . . . . . . . . . . . . . . . . . . . . 260 [D.7 Change History between AUTOSAR R4.2.1 against R4.1.3](#page-259-5) . . . . . . . 260 [D.7.1 Added Traceables in 4.2.1](#page-259-6) . . . . . . . . . . . . . . . . . . . . 260 [D.7.2 Changed Traceables in 4.2.1](#page-261-0) . . . . . . . . . . . . . . . . . . 262 [D.7.3 Deleted Traceables in 4.2.1](#page-262-0) . . . . . . . . . . . . . . . . . . . 263 [D.7.4 Added Constraints in 4.2.1](#page-263-0) . . . . . . . . . . . . . . . . . . . 264 [D.7.5 Changed Constraints in 4.2.1](#page-263-1) . . . . . . . . . . . . . . . . . . 264 [D.7.6 Deleted Constraints in 4.2.1](#page-263-2) . . . . . . . . . . . . . . . . . . 264 [D.8 Change History between AUTOSAR R4.2.2 against R4.2.1](#page-264-0) . . . . . . . 265 [D.8.1 Added Traceables in 4.2.2](#page-264-1) . . . . . . . . . . . . . . . . . . . . 265 [D.8.2 Changed Traceables in 4.2.2](#page-264-2) . . . . . . . . . . . . . . . . . . 265 [D.8.3 Deleted Traceables in 4.2.2](#page-264-3) . . . . . . . . . . . . . . . . . . . 265 [D.8.4 Added Constraints in 4.2.2](#page-264-4) . . . . . . . . . . . . . . . . . . . 265 [D.8.5 Changed Constraints in 4.2.2](#page-265-0) . . . . . . . . . . . . . . . . . . 266 [D.8.6 Deleted Constraints in 4.2.2](#page-265-1) . . . . . . . . . . . . . . . . . . 266 [D.9 Change History between AUTOSAR R4.3.0 against R4.2.2](#page-265-2) . . . . . . . 266 [D.9.1 Added Traceables in 4.3.0](#page-265-3) . . . . . . . . . . . . . . . . . . . . 266 [D.9.2 Changed Traceables in 4.3.0](#page-265-4) . . . . . . . . . . . . . . . . . . 266 [D.9.3 Deleted Traceables in 4.3.0](#page-265-5) . . . . . . . . . . . . . . . . . . . 266 [D.9.4 Added Constraints in 4.3.0](#page-266-0) . . . . . . . . . . . . . . . . . . . 267 [D.9.5 Changed Constraints in 4.3.0](#page-266-1) . . . . . . . . . . . . . . . . . . 267 [D.9.6 Deleted Constraints in 4.3.0](#page-266-2) . . . . . . . . . . . . . . . . . . 267 [D.10 Change History between AUTOSAR R4.3.0 against R4.3.1](#page-266-3) . . . . . . . 267 [D.10.1 Added Traceables in 4.3.1](#page-266-4) . . . . . . . . . . . . . . . . . . . . 267 [D.10.2 Changed Traceables in 4.3.1](#page-267-0) . . . . . . . . . . . . . . . . . . 268 [D.10.3 Deleted Traceables in 4.3.1](#page-267-1) . . . . . . . . . . . . . . . . . . . 268 [D.10.4 Added Constraints in 4.3.1](#page-267-2) . . . . . . . . . . . . . . . . . . . 268 [D.10.5 Changed Constraints in 4.3.1](#page-267-3) . . . . . . . . . . . . . . . . . . 268 [D.10.6 Deleted Constraints in 4.3.1](#page-267-4) . . . . . . . . . . . . . . . . . . 268 [D.11 Change History between AUTOSAR R4.3.1 against R4.4.0](#page-267-5) . . . . . . . 268 [D.11.1 Added Traceables in 4.4.0](#page-267-6) . . . . . . . . . . . . . . . . . . . . 268 [D.11.2 Changed Traceables in 4.4.0](#page-268-0) . . . . . . . . . . . . . . . . . . 269 [D.11.3 Deleted Traceables in 4.4.0](#page-268-1) . . . . . . . . . . . . . . . . . . . 269 [D.11.4 Added Constraints in 4.4.0](#page-268-2) . . . . . . . . . . . . . . . . . . . 269 [D.11.5 Changed Constraints in 4.4.0](#page-268-3) . . . . . . . . . . . . . . . . . . 269 [D.11.6 Deleted Constraints in 4.4.0](#page-269-0) . . . . . . . . . . . . . . . . . . 270 [D.12 Change History between AUTOSAR R4.4.0 against R19-11](#page-269-1) . . . . . . 270 [D.12.1 Added Traceables in 19-11](#page-269-2) . . . . . . . . . . . . . . . . . . . 270

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

13 of 295

[D.12.2 Changed Traceables in 19-11](#page-269-3) . . . . . . . . . . . . . . . . . . 270 [D.12.3 Deleted Traceables in 19-11](#page-269-4) . . . . . . . . . . . . . . . . . . 270 [D.12.4 Added Constraints in 19-11](#page-270-0) . . . . . . . . . . . . . . . . . . . 271 [D.12.5 Changed Constraints in 19-11](#page-270-1) . . . . . . . . . . . . . . . . . 271 [D.12.6 Deleted Constraints in 19-11](#page-270-2) . . . . . . . . . . . . . . . . . . 271

[E Mentioned Class Tables](#page-271-0) 272

[F Splitable Elements in the Scope of this Document](#page-293-0) 294

[G Variation Points in the Scope of this Document](#page-294-0) 295

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

14 of 295

**References**

<span id="page-14-0"></span>[1] Methodology

<span id="page-14-2"></span>[3] Glossary

<span id="page-14-9"></span>[10] Meta Model

15 of 295

<span id="page-14-1"></span>[2] System Template

AUTOSAR\_TR\_Methodology

AUTOSAR\_TR\_Glossary

<span id="page-14-3"></span>[4] Standardization Template

<span id="page-14-5"></span>[6] Generic Structure Template

<span id="page-14-6"></span>[7] XML Schema Production Rules

(ANSI/IEEE Std 854-1987)

<span id="page-14-11"></span>[12] Software Component Template

<span id="page-14-12"></span>[13] List of Basic Software Modules

<span id="page-14-13"></span>[14] Layered Software Architecture

AUTOSAR\_MMOD\_MetaModel

<span id="page-14-10"></span>[11] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

AUTOSAR\_TR\_BSWModuleList

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TPS\_SystemTemplate

<span id="page-14-4"></span>[5] Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-14-14"></span>[15] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-14-7"></span>[8] Specification of ECU Configuration Parameters (XML) AUTOSAR\_MOD\_ECUConfigurationParameters

<span id="page-14-8"></span>[9] IEEE standard for radix-independent floating-point arithmetic

-

1

«output» 1

«input»

VFB AUTOSAR Standard Package

1..\*

«input»

Overall VFB System

0..1

1..\*

0..\* «input»

Abstract System Description

> --

Develop Application Software

 

Delivered Atomic Software Components

1..\*

«output»

1..\*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Develop a VFB System Description

According to the AUTOSAR Methodology (see figure [1.1\)](#page-15-1) the configuration process is a major part of the ECU software integration that is represented by the activity Inter-

-

«input»

1..\*

0..\*

«input»

«output»

Develop an Abstract System Description

«output»

Integrate Software for ECU

«input»

ECU Extract

Develop Sub-System

System Extract

«input»

«input»

0..\*

1

<span id="page-15-1"></span>ECU Software Delivered

**Figure 1.1: AUTOSAR Methodology Overview (from [\[1\]](#page-14-0))**

— AUTOSAR CONFIDENTIAL —

1

«output»

<span id="page-15-0"></span>**1 Introduction**

grate Software for ECU.

BSW Standard Package

-

1

«input»

System Constraint Description

Develop System

«output»

1..\*

«output» 1..\*

> 1 «input»

«input»

0..1 «input»

0..1

Transformer Design Bundle

«output»

0..\*

Develop Basic Software

«input»

0..\*

1..\*

1..\*

«input»

BSW Module Delivered Bundle

«output»

16 of 295

AUTOSAR CP R19-11

The configuration process of an ECU starts with the splitting of the System Description into several descriptions, whereas each contains all information about one single ECU. In figure [1.1](#page-15-1) the artifact System Description is hidden in the activity Develop System. The creation of an Ecu Extract is described in detail in the System Tem-

The Ecu Extract and the BSW Module Delivered Bundle are the inputs for the ECU configuration step. This is also visible in figure [1.2](#page-16-0) where the ECU configuration is described by the activities Prepare ECU Configuration and Configure BSW

A detailed description about this activities is given in the AUTOSAR Methodology [\[1\]](#page-14-0),

ECU Configuration Values

1

<span id="page-16-0"></span>Configure BSW and RTE

**Figure 1.2: Ecu Configuration Overview (from [\[1\]](#page-14-0))**

Within the ECU Configuration process each single module of the AUTOSAR Architecture can be configured for the special needs of this ECU. Because of a quite complex AUTOSAR Architecture, modules and interdependencies between the modules, toolsupport is required: AUTOSAR ECU Configuration Editor(s). Some basic rules for such

The tool strategy and tooling details for the ECU Configuration are out of scope of this specification. Nevertheless tools need the knowledge about ECU Configuration Parameters and their constraints such as configuration class, value range, multiplicities etc. This description is the input for the tools. The description of configuration parameters is called ECU Configuration Parameter Definition and described in detail in this

To make sure, that all tools are using the same output-format within the configured values of the parameters, the ECU Configuration Value description is also part of this specification and described in detail later on (chapter [2.4\)](#page-107-0). The ECU Configuration Value description may be on one hand the input format for other configuration tools (within a tool-chain of several configuration editors) and on the other hand it is the basis

— AUTOSAR CONFIDENTIAL —

«inoutput» 1

1

Generate BSW and RTE

«output»

«output»

«output»

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

plate specification [\[2\]](#page-14-1).

ECU Extract Prepare ECU

«input» 1

«input»

Configuration

«output»

Ecu Configuration Editor(s) are described in chapter [4.3.](#page-236-0)

«input» 1..\*

and RTE.

chapter 2.7.

BSW Module Delivered Bundle

specification (chapter [2.3\)](#page-28-0).

17 of 295

AUTOSAR CP R19-11

BSW Module Configuration Data Source Code

BSW Module Configuration Header File

1

1

1

RTE Source Code

of generators. The configured parameters are generated into ECU executables. This is the last step of the configuration process and again out of scope of this specification.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

18 of 295

This section describes abbreviations that are specific to the ECU Configuration Speci-

Following abbreviations are mentioned that are specifically used in this specification:

**Table 1.1: Abbreviations used in the scope of this Document**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ECU Configuration Value Description

fication and that are not part of the official AUTOSAR Glossary [\[3\]](#page-14-2).

ECUC ParamDef ECU Configuration Parameter Definition

<span id="page-18-0"></span>**1.1 Abbreviations**

*Abbreviation meaning*

ECUC Value descrip-

tion

19 of 295

ECUC ECU Configuration

ECUC Value ECU Configuration Value StMD Standardized Module Definition VSMD Vendor Specific Module Definition

<span id="page-19-0"></span>**1.2 Document Conventions**

AUTOSAR XML Schema.

*Class* **AUTOSAR**

*Base ARObject*

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

tool.

fileInfo

20 of 295

Technical terms are typeset in mono spaced font, e.g. PortPrototype. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. PortPrototypes. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData [AdminData](#page-272-0) 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

**Tags:**

notes.

arPackage [ARPackage](#page-271-1) \* aggr This is the top level package in an AUTOSAR model.

Comment FileInfoComment 0..1 aggr This represents a possibility to provide a structured

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.2: AUTOSAR**

— AUTOSAR CONFIDENTIAL —

**Tags:**xml.sequenceOffset=10

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

intended for example to rpresent disclaimers and legal

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding conventions of the standard. The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

Template, chapter Support for Traceability ([\[4\]](#page-14-3)).

field.

([\[4\]](#page-14-3)).

21 of 295

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

[\[TPS\\_ECUC\\_01001\]](#page-224-0) [\[TPS\\_ECUC\\_01011\]](#page-231-0) [\[TPS\\_ECUC\\_01013\]](#page-231-1) [\[TPS\\_ECUC\\_01014\]](#page-231-2) [\[TPS\\_ECUC\\_01015\]](#page-231-3) [\[TPS\\_ECUC\\_05002\]](#page-231-4)

[\[TPS\\_ECUC\\_05003\]](#page-231-5) [\[TPS\\_ECUC\\_06007\]](#page-227-0)

[\[TPS\\_ECUC\\_02008\]](#page-47-3) [\[TPS\\_ECUC\\_02059\]](#page-35-1)

[\[TPS\\_ECUC\\_02065\]](#page-28-3) [\[TPS\\_ECUC\\_06087\]](#page-64-1)

[\[TPS\\_ECUC\\_02008\]](#page-47-3) [\[TPS\\_ECUC\\_02009\]](#page-48-0) [\[TPS\\_ECUC\\_03010\]](#page-125-0) [\[TPS\\_ECUC\\_03011\]](#page-119-0) [\[TPS\\_ECUC\\_03030\]](#page-131-0) [\[TPS\\_ECUC\\_06007\]](#page-227-0)

[\[TPS\\_ECUC\\_02008\]](#page-47-3) [\[TPS\\_ECUC\\_02009\]](#page-48-0) [\[TPS\\_ECUC\\_06007\]](#page-227-0)

[\[TPS\\_ECUC\\_02039\]](#page-74-1) [\[TPS\\_ECUC\\_03027\]](#page-132-0) [\[TPS\\_ECUC\\_03033\]](#page-134-1)

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02019\]](#page-53-0)

[\[TPS\\_ECUC\\_02016\]](#page-52-0)

[\[TPS\\_ECUC\\_02003\]](#page-28-2)

[\[TPS\\_ECUC\\_02016\]](#page-52-0)

[\[TPS\\_ECUC\\_02017\]](#page-53-1)

[\[TPS\\_ECUC\\_02001\]](#page-25-0)

[\[TPS\\_ECUC\\_02000\]](#page-25-1)

[\[TPS\\_ECUC\\_02001\]](#page-25-0)

[\[TPS\\_ECUC\\_02124\]](#page-240-3)

[\[TPS\\_ECUC\\_02087\]](#page-246-0)

[\[TPS\\_ECUC\\_02124\]](#page-240-3)

[\[TPS\\_ECUC\\_06014\]](#page-246-1)

5

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_ECUC\\_02119\]](#page-108-1) [\[TPS\\_ECUC\\_02120\]](#page-120-0)

<span id="page-21-0"></span>**1.3 Requirements Tracing**

<span id="page-21-16"></span>**[RS\_ECUC\_00002]** Support of vendor-specific ECU

<span id="page-21-13"></span>**[RS\_ECUC\_00008]** Post-build time configuration of BSW

<span id="page-21-9"></span>**[RS\_ECUC\_00012]** One description mechanism for

<span id="page-21-4"></span>**[RS\_ECUC\_00032]** ECU Configuration Description

ECU

<span id="page-21-10"></span>**[RS\_ECUC\_00046]** Support definition of configuration class

<span id="page-21-11"></span>**[RS\_ECUC\_00047]** Pre-compile time configuration of BSW

<span id="page-21-2"></span>**[RS\_ECUC\_00049]** ECU Configuration description

<span id="page-21-5"></span>**[RS\_ECUC\_00050]** Specify ECU Configuration

<span id="page-21-7"></span>**[RS\_ECUC\_00055]** Support standardization of

<span id="page-21-1"></span>**[RS\_ECUC\_00065]** Development according to the

<span id="page-21-3"></span>**[RS\_ECUC\_00066]** Transformation of ECUC model

<span id="page-21-8"></span>**[RS\_ECUC\_00070]** Support mandatory and optional containers

<span id="page-21-18"></span>**[RS\_ECUC\_00071]** Support for Generic Configuration Editor

<span id="page-21-20"></span>**[RS\_ECUC\_00073]** Support Service Configuration of

Configuration

on a specific ECU

<span id="page-21-21"></span>**[RS\_ECUC\_00076]** Support the configuration of which

<span id="page-21-15"></span>**[RS\_ECUC\_00078]** Variable existence of container on value side

dependent containers

AUTOSAR SW Components

AUTOSAR Services are available

<span id="page-21-14"></span>**[RS\_ECUC\_00072]** Support for referencing from

<span id="page-21-19"></span>**[RS\_ECUC\_00074]** Support Sequential ECU

22 of 295

<span id="page-21-6"></span>**[RS\_ECUC\_00015]** Configuration of multiple instances of BSW modules

**Requirement Description Satisfied by**

Configuration Parameters

different configuration classes

shall be the root for the whole configuration information of an

<span id="page-21-17"></span>**[RS\_ECUC\_00043]** Duplication free description [\[TPS\\_ECUC\\_02124\]](#page-240-3)

<span id="page-21-12"></span>**[RS\_ECUC\_00048]** Link time configuration of BSW [\[TPS\\_ECUC\\_02018\]](#page-53-2)

shall be tool process-able

Parameter Definition

mandatory and optional configuration parameters

AUTOSAR Generic Structure Template document

according to the AUTOSAR XML Schema Production Rules

ment of these.

The following table references the requirements specified in [\[5\]](#page-14-4) and links to the fulfill-

[\[TPS\\_ECUC\\_02110\]](#page-48-1) [\[TPS\\_ECUC\\_06009\]](#page-232-0) [\[TPS\\_ECUC\\_06010\]](#page-232-1)

[\[TPS\\_ECUC\\_02111\]](#page-61-1) [\[TPS\\_ECUC\\_02112\]](#page-66-1) [\[TPS\\_ECUC\\_02114\]](#page-62-1)

[\[TPS\\_ECUC\\_06013\]](#page-232-2) [\[TPS\\_ECUC\\_06016\]](#page-47-4)

[\[TPS\\_ECUC\\_02116\]](#page-62-2) [\[TPS\\_ECUC\\_02117\]](#page-64-3)

[\[TPS\\_ECUC\\_06001\]](#page-224-1) [\[TPS\\_ECUC\\_08011\]](#page-143-1)

[\[TPS\\_ECUC\\_02009\]](#page-48-0) [\[TPS\\_ECUC\\_06007\]](#page-227-0)

[\[TPS\\_ECUC\\_02115\]](#page-64-2)

[\[TPS\\_ECUC\\_06038\]](#page-224-2)

[\[TPS\\_ECUC\\_02006\]](#page-39-1)

[\[TPS\\_ECUC\\_02039\]](#page-74-1)

[\[TPS\\_ECUC\\_02016\]](#page-52-0)

[\[TPS\\_ECUC\\_02017\]](#page-53-1)

[\[TPS\\_ECUC\\_02018\]](#page-53-2)

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

5

— AUTOSAR CONFIDENTIAL —

No description [\[TPS\\_ECUC\\_02014\]](#page-58-1) [\[TPS\\_ECUC\\_02043\]](#page-40-0)

Parameters shall have a range [\[TPS\\_ECUC\\_02027\]](#page-62-3) [\[TPS\\_ECUC\\_02028\]](#page-64-4)

4

<span id="page-22-14"></span>**[RS\_ECUC\_00079]** Variable existence of value [\[TPS\\_ECUC\\_02121\]](#page-120-1) [\[TPS\\_ECUC\\_02122\]](#page-120-2) [\[TPS\\_ECUC\\_02141\]](#page-108-2)

**Requirement Description Satisfied by**

<span id="page-22-3"></span>**[RS\_ECUC\_00082]** Variable lower and upper

<span id="page-22-10"></span>**[RS\_ECUC\_00083]** Variable default value in ECU

<span id="page-22-12"></span>**[RS\_ECUC\_00084]** Variable min and max ranges in

definition

<span id="page-22-16"></span>**[RS\_ECUC\_00086]** The TPS\_ECUConfiguration shall

<span id="page-22-17"></span>**[SRS\_BSW\_- 00167]**

<span id="page-22-4"></span>**[SRS\_BSW\_- 00171]**

<span id="page-22-6"></span>**[SRS\_BSW\_- 00387]**

<span id="page-22-0"></span>**[SRS\_BSW\_- 00388]**

<span id="page-22-1"></span>**[SRS\_BSW\_- 00389]**

<span id="page-22-2"></span>**[SRS\_BSW\_- 00391]**

<span id="page-22-9"></span>**[SRS\_BSW\_- 00392]**

<span id="page-22-11"></span>**[SRS\_BSW\_- 00393]**

<span id="page-22-13"></span>**[SRS\_BSW\_- 00395]**

<span id="page-22-5"></span>**[SRS\_BSW\_- 00396]**

<span id="page-22-7"></span>**[SRS\_BSW\_- 00397]**

<span id="page-22-8"></span>**[SRS\_BSW\_- 00398]**

23 of 295

public symbols.

plausibility checks

Optional functionality of a Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

Containers shall be used to group configuration parameters that are defined for the same object

The Basic Software Module specifications shall list all configuration parameter dependencies

The Basic Software Module specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

The configuration parameters in pre-compile time are fixed before

The link-time configuration is achieved on object code basis in the stage after compiling and

compilation starts

before linking

No description [\[TPS\\_ECUC\\_02016\]](#page-52-0)

Containers shall have names [\[TPS\\_ECUC\\_02043\]](#page-40-0)

Parameters shall have a type [\[TPS\\_ECUC\\_02014\]](#page-58-1)

<span id="page-22-15"></span>**[RS\_ECUC\_00080]** Variable value [\[TPS\\_ECUC\\_02142\]](#page-128-1)

multiplicity in ECU Configuration

Configuration Parameter definition

ECU Configuration Parameter

provide naming conventions for

All AUTOSAR Basic Software Modules shall provide configuration rules and constraints to enable

Parameter definition

4

**Table 1.3: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_04005\]](#page-236-1)

**Requirement Description Satisfied by**

loaded after the code

Parameter-sets shall be located in a separate segment and shall be

<span id="page-23-0"></span>**[SRS\_BSW\_- 00399]**

24 of 295

<span id="page-24-0"></span>**2 Configuration Metamodel**

ECU Configuration Parameters at a later point in time.

• ECU Configuration Parameter Definition

<span id="page-24-2"></span>**2.2 ECU Configuration Template Structure**

relationship between the two file types is shown in figure [2.1.](#page-25-2)

• ECU Configuration Values

following sections.

the actual description.

25 of 295

AUTOSAR exchange formats are specified using a metamodel based approach. The metamodel for the configuration of ECU artifacts uses an universal description language so that it is possible to specify different kinds of configuration aspects. This is important as it is possible to describe AUTOSAR-standardized and vendor-specific ECU Configuration Parameters with the same set of language elements. This eases the development of tools and introduces the possibility to standardize vendor-specific

In general the configuration language uses containers and actual parameters. Containers are used to group corresponding parameters. Parameters hold the relevant values that configure the specific parts of an ECU. Due to the flexibility that has to be achieved by the configuration language the configuration description is divided into two parts:

A detailed description of these two parts and their relationships is presented in the

In this section the relationships between the different AUTOSAR templates involved in the ECU Configuration are introduced. A template is defining the structure and possible content of an actual description. The concept is open to be implemented in several possible ways, in AUTOSAR XML files have been chosen to be used for the exchange formats. If XML files are used there is no conceptual limit in the number of files making up the description. All the contributing files are virtually merged to build

The goal of the ECU Configuration Value Template is to specify an exchange format for the ECU Configuration Values of one ECU. The actual output of ECU Configuration editors is stored in the ECU Configuration Value description, which might be one or several XML files. But the ECU Configuration editors need to know how the content of an ECU Configuration Values should be structured (which parameters are available in which container) and what kind of restrictions are to be respected (e.g. the ECU Configuration Parameter is an integer value in the range between 0 and 255). This is specified in the ECU Configuration Parameter Definition which is also an XML file. The

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-24-1"></span>**2.1 Introduction**

<span id="page-25-2"></span>**Figure 2.1: Parameter Definition and ECU Configuration Value files**

For the ECU Configuration editors there are basically two possible approaches how to implement these definitions. Either the ECU Configuration Parameter Definition is read and interpreted directly from the XML file or the defined structures are hard-coded into

For the development of the ECU Configuration Parameter Definition and the ECU Configuration Value description a model-based approach has been chosen which already

The main approach is to use a subset of UML to graphically model the desired entities and their relationships. Then, in a generation step, the actual XML formats are

**[TPS\_ECUC\_02000] Modeling of ECU Configuration Value and ECU Configuration Parameter Definition metamodels** d The modeling of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels is done according to

Please note that the Generic Structure Template [\[6\]](#page-14-5) contains some fundamental infras-

<span id="page-25-0"></span>**[TPS\_ECUC\_02001] Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions** d The transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions is done according to the XML Schema Pro-

Because of these transformation rules there is a given discrepancy between the UML model and the generated XML-Schema names. This also affects this document. The major descriptions will be based on the UML model notations (figures and tables), although the corresponding XML notation might be given for reference purposes.

<span id="page-25-3"></span><sup>1</sup>The advantage of using the interpreter is that changes on the ECU Configuration Parameter Definition are directly available in the tool. But the hard-coded approach allows for more custom user support

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

tructure meta-classes and common patterns and provides details about:

has been used during the development of other AUTOSAR template formats.

the tool[1](#page-25-3)

.

<span id="page-25-1"></span>automatically generated out of the model.

• Autosar Top level structure,

• Variant Handling

• Documentation

in the tool

26 of 295

the Generic Structure Template [\[6\]](#page-14-5).c*[\(RS\\_ECUC\\_00065\)](#page-21-1)*

• Commonly used metaclasses and primitives

duction Rules [\[7\]](#page-14-6).c*[\(RS\\_ECUC\\_00049,](#page-21-2) [RS\\_ECUC\\_00066\)](#page-21-3)*

In this section the application of the modeling approach for the ECU Configuration is

AUTOSAR uses the UML metamodel (M2-level) to describe the classes and objects that may be used in an AUTOSAR-compliant system. These metamodel elements may be used in an application model (M1-level) to describe the content of a real vehicle. ECU Configuration is a part of the AUTOSAR standard so the elements of ECU Configuration Description shall be described in the UML metamodel at M2-level. The (M2) metamodel has therefore been populated with UML descriptions from which ECU

With M2 definitions in place, it is possible to create AUTOSAR-conforming models of real application ECU Configuration Parameters (an ECU Configuration Parameter Definition Model) at M1-level. Certain aspects of real application configurations are already defined: BSW Modules have standard interfaces and configuration requirements. These 'real' configuration parameters have therefore already been modeled at M1-level for each defined BSW Module. These are described in detail in the SWS

XML has been chosen as the technology that will be used by AUTOSAR-compliant tools in order to define and share information during an AUTOSAR-compliant system development. It shall therefore be possible to transform the UML Configuration Parameter Definition Model (M1-level) into an XML Configuration Parameter Definition so that it may be used by ECU Configuration tools. This is the way that the tool gets a definition of exactly which ECU Configuration Parameters are available and how they may be configured. The XML Schema Production Rules [\[7\]](#page-14-6) describes how the UML metamodel (M2-level) may be transformed into a schema that describes the format of

This same formalization is also true for the ECU Configuration Parameter Definition Metamodel elements on M2-level: the XML Schema Production Rules dictate how ECU Configuration Parameter Definition elements will generate a schema to hold ECU Configuration Parameter Model (M1-level) elements in an XML ECU Configuration Pa-

ECU Configuration editors allow a system designer to set ECU Configuration Parameter Values for their particular application. The actual values are then stored in an ECU Configuration Value description that conforms to the template described in the UML.

An ECU Configuration Value description is an XML file that conforms to an AUTOSAR schema called an ECU Configuration Value Template. The template in turn is an AUTOSAR standard defined by placing ECU Configuration Value Template elements into the UML Meta-Model (M2-level) such that the schema (the ECU Configuration

There are three different parts involved in the development of the ECU Configuration: UML models, Schema and XML content files. The overview is shown in figure [2.2.](#page-27-0)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

rameter Definition, that can then be interpreted by ECU Configuration tools.

Value Template) can be generated (using the Formalization Guide rules).

described.

documents.

27 of 295

XML to contain model elements.

Configuration Parameter models may be built.

<span id="page-27-0"></span>**Figure 2.2: Relationship between UML models and XML files**

The following section describes one way to define ECU Configuration Parameter definitions. Other ways of defining and maintaining of ECU Configuration Parameter defi-

The ECU Configuration Parameter Definition Model is used to specify the ECU Configuration Parameter Definition. This is done using object diagrams (this is the M1 level of metamodeling) with special semantics defined in section [2.3.](#page-28-0) What kind of UML elements are allowed in the ECU Configuration Parameter Definition Model is defined in the ECU Configuration Parameter Definition Metamodel which is conforming to the Generic Structure Template [\[6\]](#page-14-5). The definition is done using UML class diagrams

and the generated ECU Configuration Parameter Definition XML file has to conform to this schema. Vendor-specific ECU Configuration Parameter Definitions need to con-

The ECU Configuration Value XML file needs to conform to the ECU Configuration Value Template schema which itself is generated out of the ECU Configuration Value

In the next section the ECU Configuration Parameter Definition Metamodel and its application toward the ECU Configuration Parameter Definition Model is described.

In the following figures and tables the names from the UML model are shown. In the generated XML-Schema the names may differ based on the XML Schema Production Rules [\[7\]](#page-14-6). For instance, the attribute shortName will become SHORT-NAME in the

<span id="page-27-1"></span><sup>2</sup>Whether a DTD or an XML-Schema is used is not relevant for this explanation and is left to the

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Out of the ECU Configuration Parameter Definition Metamodel a schema [2](#page-27-1)

nitions are also possible.

form to this schema as well.

formalization strategy defined in [\[7\]](#page-14-6).

XML-Schema.

28 of 295

(which is done on M2 level of metamodeling).

Metamodel specified in UML class diagrams as well.

AUTOSAR CP R19-11

is generated

<span id="page-28-0"></span>**2.3 ECU Configuration Parameter Definition Metamodel**

<span id="page-28-1"></span>**2.3.1 ECU Configuration Parameter Definition top-level structure**

EcucModuleDef

<span id="page-28-5"></span>+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

**Figure 2.3: ECU Configuration Parameter Definition top-level structure**

<span id="page-28-6"></span>**[TPS\_ECUC\_02002] Generic structure of all AUTOSAR templates** d The generic structure of all AUTOSAR templates is described in detail in the AUTOSAR Generic

<span id="page-28-7"></span>**[TPS\_ECUC\_02130] Standardized Module Definition package structure** d The Standardized Module Definition (StMD) as delivered by AUTOSAR [\[8\]](#page-14-7) shall be pro-

**[TPS\_ECUC\_06070] Sorting of Ecu Configuration Parameter Definitions** d Ecu

<span id="page-28-2"></span>**[TPS\_ECUC\_02003] [EcucDefinitionCollection](#page-29-1) class** d First ECU Configuration specific class is the [EcucDefinitionCollection](#page-29-1) which inherits from [AREle](#page-271-2)[ment](#page-271-2). Through this inheritance the [EcucDefinitionCollection](#page-29-1) can be part of an AUTOSAR [ARPackage](#page-271-1) and thus part of an AUTOSAR description.c*[\(RS\\_ECUC\\_-](#page-21-4)*

<span id="page-28-4"></span><sup>3</sup>A Software Module might be Basic Software, RTE, Application Software Component or Complex Driver; see AUTOSAR Glossary [\[3\]](#page-14-2). The approach of Ecu configuration may be applied to nonstandardized AUTOSAR Software modules (Application Software Component or Complex Driver) using

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

<span id="page-28-8"></span>vided inside the package structure */AUTOSAR/EcucDefs/*.c*()*

Configuration Parameter Definitions shall be sorted alphabetically.c*()*

structure please refer to chapter [2.4.1.](#page-107-1)

+module 1..\*

PackageableElement ARElement

«atpUriDef» +refinedModuleDef 0..1

AtpBlueprint AtpBlueprintable EcucDefinitionCollection

Structure Template [\[6\]](#page-14-5).c*()*

the Vendor Specific Module Definition.

<span id="page-28-3"></span>*[00032\)](#page-21-4)*

29 of 295

The two major building blocks for the specification of ECU Configuration Parameter Definitions are containers and parameters/references. With the ability to establish relationships between containers and parameters and the means to specify references, the definition of parameters has enough power for the needs of the ECU Configuration.

The definition of each Software Module's[3](#page-28-4) configuration has at the top level the structure shown in figure [2.3.](#page-28-5) For an overview of the complete ECU Configuration top level

> AtpBlueprint AtpBlueprintable EcucDefinitionElement

+container 1..\* «atpSplitable»

AUTOSAR CP R19-11

EcucDefinitionElement

EcucContainerDef + postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

**[TPS\_ECUC\_02065] [EcucModuleDef](#page-36-0) class** d The ECU Configuration Parameter Definition of one module is called [EcucModuleDef](#page-36-0) and inherits from [ARElement](#page-271-2).c

[ARElement](#page-271-2) itself inherits from [PackageableElement](#page-285-0), [Identifiable](#page-280-0) and [Re](#page-288-0)[ferrable](#page-288-0) which has two consequences: First, each [Referrable](#page-288-0) has to have a machine readable [shortName](#page-288-1). Second, the [Identifiable](#page-280-0) introduces the concept of a namespace for the contained [Identifiable](#page-280-0) objects, so those objects need to have unique [shortName](#page-288-1)s in the scope of that namespace. For additional information about the consequences of being a [Referrable](#page-288-0) and [Identifiable](#page-280-0) and the additional

**[TPS\_ECUC\_02004] [EcucDefinitionCollection](#page-29-1) collects all references to individual module configuration definitions** d The use-case of the [EcucDefini](#page-29-1)[tionCollection](#page-29-1) class is to collect all references to individual module configuration definitions of the AUTOSAR ECU Configuration. Therefore the [EcucDefinition-](#page-29-1)[Collection](#page-29-1) specifies a reference relationship to the definition of several Software

Please note that it is allowed to have several [EcucDefinitionCollection](#page-29-1)s to collect the [EcucModuleDef](#page-36-0)s based on various criteria e.g. modules from different ven-

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within the AUTOSAR

*Base [ARElement](#page-271-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

**Table 2.1: EcucDefinitionCollection**

[AdminData](#page-272-0) is an attribute of [Identifiable](#page-280-0) [\[6\]](#page-14-5) and can be used to set administrative information for an element (e.g. version information). Such administrative information can be set for the whole ECU Configuration Parameter Definition XML file and for each

**[TPS\_ECUC\_06004] [AdminData](#page-272-0) field in ECU Configuration Parameter Definition XML file** d An [AdminData](#page-272-0) field is required at the beginning of every ECU Configuration Parameter Definition XML file (regardless whether it is the StMD or the VSMD file) to

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

software modules.

<span id="page-29-2"></span>module [EcucModuleDef](#page-36-0) 1..\* ref References to the module definitions of individual

**Tags:**atp.recommendedPackage=EcucDefinitionCollections

attributes please refer to the AUTOSAR Generic Structure Template [\[6\]](#page-14-5).

*[\(RS\\_ECUC\\_00050\)](#page-21-5)*

dors.

Modules in the [module](#page-29-2) attribute.c*()*

*Class* **EcucDefinitionCollection**

<span id="page-29-0"></span>**2.3.1.1 Usage of the Admin Data**

<span id="page-29-3"></span>module definition.

30 of 295

<span id="page-29-1"></span>templates structure.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*[Referrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0)*

allow the setting of [AdminData](#page-272-0) for the whole XML File.c*()*

Example [2.1](#page-30-0) shows how [AdminData](#page-272-0) can be used for the whole ECU Configuration Parameter Definition file. For the files provided by AUTOSAR the [AdminData](#page-272-0) shall be filled out with the AUTOSAR release information (Release and Revision number). For the files provided by Vendor the [AdminData](#page-272-0) shall be filled out with the Vendor release

**<REVISION-LABEL>**optional\_file\_revision**</REVISION-LABEL>**

**[TPS\_ECUC\_06005] Usage of [AdminData](#page-272-0) on [EcucModuleDef](#page-36-0) is mandatory** dFor each module definition, the revision of the StMD shall be provided. For the VSMD the AUTOSAR release version and the vendor's own version information shall be provided.

<span id="page-30-2"></span>**[TPS\_ECUC\_08053] AUTOSAR release version in VSMD** dIn the VSMD the

• [DocRevision](#page-277-0).[revisionLabel](#page-277-1) shall be set to the AUTOSAR release number.

Example [2.2](#page-30-1) shows that there are possibilities to specify several elements for the [AdminData](#page-272-0). The initial one would be provided by AUTOSAR, the additional one is the

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

**<ISSUED-BY>**AUTOSAR\_or\_VendorShortName**</ISSUED-BY>**

The usage of [AdminData](#page-272-0) on [EcucModuleDef](#page-36-0) is mandatory.c*()*

AUTOSAR release version shall be provided in following format:

• [DocRevision](#page-277-0).[issuedBy](#page-277-2) shall be set to AUTOSAR.

<span id="page-30-1"></span>vendor's information which is based on the AUTOSAR one.

**<REVISION-LABEL>**4.2.1**</REVISION-LABEL>**

**<REVISION-LABEL>**15.3.0**</REVISION-LABEL>**

**<REVISION-LABEL-P-1>**2.1.1**</REVISION-LABEL-P-1>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<ISSUED-BY>**AUTOSAR**</ISSUED-BY>**

**<DATE>**2014-10-31**</DATE>**

**<!--predecessor -->**

**<DATE>**optional\_file\_date**</DATE>**

<span id="page-30-0"></span>information.

**Example 2.1 <ADMIN-DATA>**

**</ADMIN-DATA>**

c*()*

**Example 2.2**

**<DESC>**

**</DESC> <ADMIN-DATA>**

31 of 295

**<ECUC-MODULE-DEF>**

**<DOC-REVISIONS> <DOC-REVISION>**

> **</DOC-REVISION> <DOC-REVISION>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<DOC-REVISIONS> <DOC-REVISION>**

**</DOC-REVISION> </DOC-REVISIONS>**

**<ISSUED-BY>**VendorX**</ISSUED-BY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</DOC-REVISION> </DOC-REVISIONS>**

<span id="page-31-0"></span>**2.3.1.2 Life Cycle definition**

**</ADMIN-DATA>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

Template [\[4\]](#page-14-3).

<span id="page-31-1"></span>**Example 2.3**

• atp.Status

**<LIFE-CYCLE-INFO-SET>**

**LC-STATE-REF> <DEFAULT-PERIOD-BEGIN>**

**</DEFAULT-PERIOD-BEGIN> <LIFE-CYCLE-INFOS> <LIFE-CYCLE-INFO>**

**OBJECT-REF>**

**-STATE-REF> <PERIOD-BEGIN>**

**</PERIOD-BEGIN>**

**<REMARK> <P>**

32 of 295

• atp.StatusComment

• atp.StatusRevisionBegin

**<DATE>**2007-06-21T09:30:00+01:00**</DATE>**

the following tagged value pairs can be used (see example [2.3\)](#page-31-1):

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<L-1 L=**"EN"**>**obsolete since R4.1.1**</L-1>**

AUTOSAR provides support for life cycle handling, defined in the Generic Structure Template [\[6\]](#page-14-5). A standardized usage of this approach is defined in the Standardization

For the definition of ECU Configuration Parameters there is support in the MetaModel to annotate the life cycle state of each [EcucDefinitionElement](#page-48-2). For the annotation

**<DEFAULT-LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GeneralDefinitions /LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/valid**</DEFAULT-**

**<LC-OBJECT-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/EcuC/ EcucConfigSet/EcucPduCollection/Pdu/SysTPduToFrameMappingRef**</LC-**

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/obsolete**</LC**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GeneralDefinitions/

— AUTOSAR CONFIDENTIAL —

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates**</USED-LIFE-CYCLE**

If a [EcucParamConfContainerDef](#page-42-0) in the StMD has the atp.Status set to a value then the included aggregation of [parameter](#page-42-1)s, [reference](#page-42-2)s and [subContainer](#page-43-0)s

There "1" means allowed and "0" means not allowed combination. Please note that the

draft 1 0 1 1 1 0 valid 1 1 1 1 1 1 obsolete 0 0 1 0 1 0 preliminary 1 0 1 1 1 0 removed 0 0 0 0 1 0 shallBecomeMandatory 1 0 1 1 1 1 **Table 2.2: Matrix of allowed status value combinations of EcucParamConfContainerDef and aggregations of EcucParameterDef/EcucAbstractReferenceDef/EcucContainerDef**

If a [EcucAbstractReferenceDef](#page-74-2) in the StMD has the atp.Status set to a value then the target of this reference is allowed to have the atp.Status set according to [Table](#page-32-1) [2.3.](#page-32-1)

> draft 1 1 0 1 0 1 valid 0 1 0 0 0 0 5

> > — AUTOSAR CONFIDENTIAL —

Status of included aggregation

Status of reference target

draft valid obsolete preliminary removed shallBecome-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

draft valid obsolete preliminary removed shallBecome-

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToFrameTriggeringRef**</USE-INSTEAD-REF>**

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToPduTriggeringRef**</USE-INSTEAD-REF>**

DEFINITION-GROUP"**>**/AUTOSAR/GeneralDefinitions/

are allowed to have the atp.Status set according to [Table](#page-32-0) [2.2.](#page-32-0)

<span id="page-32-0"></span>[Table](#page-32-0) [2.2](#page-32-0) is only valid for the StMD and not for the VSMD.

**<USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF DEST=**"LIFE-CYCLE-STATE-

**</P> </REMARK>**

**<USE-INSTEAD-REFS>**

**</USE-INSTEAD-REFS> </LIFE-CYCLE-INFO> </LIFE-CYCLE-INFOS>**

**</LIFE-CYCLE-INFO-SET>**

Status of EcucParamConf-ContainerDef

**in the StMD**

33 of 295

<span id="page-32-1"></span>Status of EcucAbstractReferenceDef

**-STATE-DEFINITION-GROUP-REF>**

AUTOSAR CP R19-11

Mandatory

Mandatory

4 obsolete 1 1 1 1 0 1 preliminary 1 1 0 1 0 1 removed 1 1 1 1 1 1 shallBecomeMandatory 0 1 0 0 0 1 **Table 2.3: Matrix of allowed status value combinations of referenced targets of a [Ecu-](#page-74-2)**

Please note that in the current StMD only the atp.Status values "valid", "obsolete" and

AUTOSAR provides support for integrated and well-structured documentation. More details about the AUTOSAR Documentation Support concept can be found in the

• a single paragraph can be inserted in any [Identifiable](#page-280-0) element using the

• a documentation block is available in any [Identifiable](#page-280-0) element as [intro](#page-281-1)[duction](#page-281-1). This type of documentation is typically used to capture a short intro-

• a standalone documentation structured into multiple chapters is also offered in AUTOSAR. It is provided as [Documentation](#page-278-0) which is an [ARElement](#page-271-2) of its own

With the introduction of this concept the container and parameter notes in the ECU Configuration Parameter Definition XML file are split into a [desc](#page-281-0) and an [introduc](#page-281-1)[tion](#page-281-1) field. The [desc](#page-281-0) field contains a brief description about the element and the [introduction](#page-281-1) field contains the documentation about how the element is built and

In the ECU Configuration Parameter Definition XML file of the current AUTOSAR Release the proper usage of the [desc](#page-281-0) and the [introduction](#page-281-1) fields is not guaranteed. Therefore the content of the [desc](#page-281-0) and [introduction](#page-281-1) shall be read as one cohesive

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

duction about the role of an element or respectively how it is built.

**[cAbstractReferenceDef](#page-74-2)**

[desc](#page-281-0) element.

used.

note.

**Example 2.4**

34 of 295

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-33-0"></span>**2.3.1.3 Documentation Support**

AUTOSAR Generic Structure Template [\[6\]](#page-14-5).

The documentation can be specified within in the following levels:

rights allowing for a reference to the documents context.

<span id="page-33-1"></span>Example [2.4](#page-33-1) shows the split of the [desc](#page-281-0) and [introduction](#page-281-1).

"draft" are used.

**<SHORT-NAME>**AdcHwUnit**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

<span id="page-34-0"></span>refer to the AUTOSAR Generic Structure Template [\[6\]](#page-14-5).

**<SHORT-NAME>**AUTOSAR\_Adc**</SHORT-NAME>**

**<SHORT-NAME>**Introduction**</SHORT-NAME>**

**<L-2 L=**"EN"**>**This container contains the Driver configuration ( parameters) depending on grouping of channels**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

Example [2.5](#page-34-0) shows the usage of the [Documentation](#page-278-0) element to describe elements like chapters, lists, tables and figures. For details on this description means please

**<IDENTIFIABLE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Adc**</**

**<P><L-1 L=**"EN"**>**The ADC module initializes and controls the internal Analogue Digital Converter Unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source for a conversion.**</L-1></P>**

**<P><L-1 L=**"EN"**>**The consistency of the group channel results can be

**<P><L-1 L=**"EN"**>**Using group notification mechanism**</L-1></P>**

— AUTOSAR CONFIDENTIAL —

obtained with the following methods on the application side:**</L-1>**

**<P><L-1 L=**"EN"**>**Polling via API function Adc\_GetGroupStatus**</L-1><**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<L-1 L=**"EN"**>**This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They shall be added in the Vendor Specific Module Definition.**<**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**Example 2.5**

**<DOCUMENTATION>**

**<CONTEXTS>**

**</CONTEXTS>**

**<CHAPTER>**

**<INTRODUCTION>**

**/L-1>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**Adc\_AddInfo**</SHORT-NAME>**

**<DOCUMENTATION-CONTEXT>**

**<DOCUMENTATION-CONTENT>**

**</P> <LIST> <ITEM>**

> **</ITEM> <ITEM>**

**</ITEM> </LIST> <TABLE>**

35 of 295

**/P>**

**IDENTIFIABLE-REF> </DOCUMENTATION-CONTEXT>**

**</INTRODUCTION>**

**<TGROUP COLS=**"2"**>**

**<ENTRY>**

**</ENTRY> <ENTRY>**

**</ENTRY>**

**<ENTRY>**

**</ENTRY> <ENTRY>**

**</ENTRY>**

**<ENTRY>**

**</ENTRY> <ENTRY>**

**</ENTRY>**

<span id="page-35-0"></span>**2.3.2 ECU Configuration Module Definition**

Software Components and generic ECU Configuration.

the ECU Configuration Parameters of one Software Module[4](#page-35-2)

**</ROW> <ROW>**

**</ROW> </TBODY> </TGROUP> </TABLE> </CHAPTER>**

**</DOCUMENTATION-CONTENT>**

its enclosing [ARPackage](#page-271-1).c*()*

details).c*[\(RS\\_ECUC\\_00015\)](#page-21-6)*

36 of 295

**</DOCUMENTATION>**

**</ROW> </THEAD> <TBODY> <ROW>**

**<P><L-1 L=**"EN"**>**column1**</L-1></P>**

**<P><L-1 L=**"EN"**>**column2**</L-1></P>**

**<P><L-1 L=**"EN"**>**element11**</L-1></P>**

**<P><L-1 L=**"EN"**>**element12**</L-1></P>**

**<P><L-1 L=**"EN"**>**element21**</L-1></P>**

**<P><L-1 L=**"EN"**>**element22**</L-1></P>**

**[TPS\_ECUC\_02005] [EcucModuleDef](#page-36-0) class** d The class [EcucModuleDef](#page-36-0) is defining

[ARElement](#page-271-2), so each individual [EcucModuleDef](#page-36-0) needs to have a unique name within

<span id="page-35-1"></span>**[TPS\_ECUC\_02059] Number of instances of a BSW module in the ECU Configuration Value description** d The [EcucModuleDef](#page-36-0) is using the [EcucDefini](#page-48-2)[tionElement](#page-48-2) attributes to specify how many instances of that specific module are allowed in the ECU Configuration Value description (see [\[TPS\\_ECUC\\_02008\]](#page-47-3) for more

<span id="page-35-2"></span><sup>4</sup>A Software Module is not restricted to the BSW Modules but also includes the RTE, Application

— AUTOSAR CONFIDENTIAL —

**<THEAD> <ROW>** AUTOSAR CP R19-11

. It is inheriting form

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

. true

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

*Class* **EcucModuleDef**

<span id="page-36-2"></span>postBuildVariant

refinedModule

supported ConfigVariant

37 of 295

<span id="page-36-4"></span>Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.recommendedPackage=EcucModuleDefs

<span id="page-36-0"></span>as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

<span id="page-36-5"></span>[EcucConfiguration](#page-55-0) [VariantEnum](#page-55-0)

<span id="page-36-7"></span>tions and reference definitions.c*()*

means yes, false means no.c*()*

<span id="page-36-9"></span>[Multiplicity](#page-40-1) attribute set to false.c*()*

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

<span id="page-36-6"></span>*[DefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0)*

Prefix.

**Tags:**

[EcucModuleDef](#page-36-0) 0..1 ref Optional reference from the Vendor Specific Module

specific module definition. **Stereotypes:** atpSplitable

atp.Splitkey=shortName xml.sequenceOffset=11

**Stereotypes:** atpUriDef

*Base [ARElement](#page-271-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *[Ecuc](#page-48-2)*

apiServicePrefix [CIdentifier](#page-275-0) 0..1 attr For CDD modules this attribute holds the apiService

<span id="page-36-1"></span>container [EcucContainerDef](#page-39-2) 1..\* aggr Aggregates the top-level container definitions of this

Support Boolean 0..1 attr Indicates if a module supports different post-build variants

**Table 2.4: EcucModuleDef**

**[TPS\_ECUC\_02094] [EcucModuleDef](#page-36-0) is able to aggregate container definitions** d The [EcucModuleDef](#page-36-0) aggregates container definitions ([EcucModuleDef](#page-36-0)) with the role name [container](#page-36-1) which may hold other container definitions, parameter defini-

**[TPS\_ECUC\_08012] Module support for post-build variants** dThe [postBuild-](#page-36-2)[VariantSupport](#page-36-2) attribute of the [EcucModuleDef](#page-36-0) specifies if this [EcucModuleDef](#page-36-0)

<span id="page-36-8"></span>**[constr\_5507] Value of [EcucContainerDef](#page-39-2).[postBuildVariantMultiplicity](#page-40-1) if [postBuildVariantSupport](#page-36-2) is set to false** dIf [postBuildVariantSupport](#page-36-2) is set to false, every [EcucContainerDef](#page-39-2) in this [EcucModuleDef](#page-36-0) with [upperMul](#page-49-0)[tiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1) shall have its [postBuildVariant-](#page-40-1)

<span id="page-36-3"></span><sup>5</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

supports different variation points bound at post-build time (post-build variants)[5](#page-36-3)

**[constr\_5509] Value of [postBuildVariantMultiplicity](#page-51-0) if [postBuildVari](#page-36-2)[antSupport](#page-36-2) is set to false** dIf [postBuildVariantSupport](#page-36-2) is set to false, every [EcucCommonAttributes](#page-51-1) in this [EcucModuleDef](#page-36-0) with [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1) shall have its [postBuildVariantMultiplic-](#page-51-0)

<span id="page-37-6"></span>**[constr\_5510] Value of [postBuildVariantValue](#page-51-2) if [postBuildVariantSup](#page-36-2)[port](#page-36-2) is set to false** dIf [postBuildVariantSupport](#page-36-2) is set to false, every [Ecuc-](#page-51-1)[CommonAttributes](#page-51-1) in this [EcucModuleDef](#page-36-0) shall have its [postBuildVariant-](#page-51-2)

<span id="page-37-0"></span>**[TPS\_ECUC\_02095] VSMD refines the StMD** d The reference [re](#page-36-4)[finedModuleDef](#page-36-4) from an [EcucModuleDef](#page-36-0) with the [category](#page-281-2) *VEN-DOR\_SPECIFIC\_MODULE\_DEFINITION* to an [EcucModuleDef](#page-36-0) with the [category](#page-281-2) *STANDARDIZED\_MODULE\_DEFINITION* specifies that the source [EcucModuleDef](#page-36-0) is the *Vendor Specific Module Definition* which refines the referenced Standardized

<span id="page-37-4"></span>**[TPS\_ECUC\_06076] Use cases where the reference [refinedModuleDef](#page-36-4) is mandatory** dThe [refinedModuleDef](#page-36-4) reference is mandatory if the [Ecuc-](#page-36-0)[ModuleDef](#page-36-0) with the [category](#page-281-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* actually refines the [EcucModuleDef](#page-36-0) with the [category](#page-281-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of Com

<span id="page-37-5"></span>**[TPS\_ECUC\_06077] Use cases where the reference [refinedModuleDef](#page-36-4) is optional** dThe [refinedModuleDef](#page-36-4) reference is not necessary if the [Ecuc-](#page-36-0)[ModuleDef](#page-36-0) with the [category](#page-281-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* does not actually refines any [EcucModuleDef](#page-36-0)s with the [category](#page-281-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of CDD which

<span id="page-37-2"></span>**[TPS\_ECUC\_06044] [refinedModuleDef](#page-36-4) reference in the StMD** d The reference [refinedModuleDef](#page-36-4) from an [EcucModuleDef](#page-36-0) with the category *STANDARD-*

<span id="page-37-1"></span>**[TPS\_ECUC\_06043] [EcucModuleDef](#page-36-0) categories** d The [category](#page-281-2) attribute shall be used to clearly distinguish between the different roles of the [EcucModuleDef](#page-36-0) class.c

**Table 2.5: [EcucModuleDef](#page-36-0) class categories**

<span id="page-37-3"></span>**[constr\_3022] [EcucModuleDef](#page-36-0) category restriction** dThe category definition shall

— AUTOSAR CONFIDENTIAL —

The [EcucModuleDef](#page-36-0) class is used to describe the Standardized Module

The [EcucModuleDef](#page-36-0) class is used to describe Vendor Specific Module

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

BSW module refines Standardized Module Definition of Com BSW module).c*()*

does not contribute to the ComStack configuration).c*()*

*IZED\_MODULE\_DEFINITION* shall not be used.c*()*

Definition (StMD)

Definition

be restricted to exactly the two defined ones:

*category Meaning*

STANDARDIZED\_ MODULE\_DEFINITION

VENDOR\_SPECIFIC\_ MODULE\_DEFINITION

[ity](#page-51-0) attribute set to false.c*()*

[Value](#page-51-2) attribute set to false.c*()*

[EcucModuleDef](#page-36-0).c*()*

*()*

38 of 295

RteGeneration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

• VENDOR\_SPECIFIC\_MODULE\_DEFINITION

figuration variant that is supported one entry shall be provided.c*()*

**[TPS\_ECUC\_02096] Supported configuration variants in a BSW module** d The [EcucModuleDef](#page-36-0) specifies which configuration variants are supported by this software modules configuration using the element [supportedConfigVariant](#page-36-5). For each con-

For a detailed description how the configuration variants are related to the configuration

In figure [2.4](#page-38-0) an example of the top-level structure is provided and in the example [2.6](#page-38-1) the corresponding ECU Configuration Parameter Definition XML file extract is shown. In the example XML also the overall XML structure of AUTOSAR descriptions is shown. The corresponding ECU Configuration Value description XML file extract is shown in

> Rte: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 2.4: ECU Configuration Definition example**

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

**<!-- Further references to module definitions -->**

**<MODULE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</**

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG**

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

— AUTOSAR CONFIDENTIAL —

<span id="page-38-0"></span>+module +container

• STANDARDIZED\_MODULE\_DEFINITION

classes please refer to section [2.3.4.3.2.](#page-52-1)

AUTOSARParameterDefinition: EcucDefinitionCollection

**<SHORT-NAME>**EcucDefs**</SHORT-NAME>**

**<ECUC-DEFINITION-COLLECTION>**

**MODULE-REF>**

**</ECUC-DEFINITION-COLLECTION>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

**</SUPPORTED-CONFIG-VARIANTS>**

**-VARIANT>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<MODULE-REFS>**

**</MODULE-REFS>**

**<ECUC-MODULE-DEF>**

**<DESC>**

**</DESC>**

c*()*

example [2.28.](#page-112-0)

<span id="page-38-1"></span>**Example 2.6**

39 of 295

**<AR-PACKAGE>**

**<ELEMENTS>**

In the next sections the structure of containers, individual parameters and references

<span id="page-39-1"></span>**[TPS\_ECUC\_02006] Container definition** d The container definition is used to group other parameter container definitions, parameter definitions and reference definitions.c

There are two specializations of a container definition. The abstract class [EcucCon-](#page-39-2)

AtpDefinition Identifiable

> «atpUriDef» +relatedTraceItem

0..1

+multiplicityConfigClass

EcucParamConfContainerDef

**Figure 2.5: Class diagram for parameter container definition**

*Base ARObject*, *AtpDefinition*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

5

— AUTOSAR CONFIDENTIAL —

+subContainer \*

+choice «atpSplitable»\*

«atpSplitable»

[tainerDef](#page-39-2) is used to gather the common features (see figure [2.5\)](#page-39-3).

EcucContainerDef + postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

*Note* Base class used to gather common attributes of configuration container definitions.

<span id="page-39-3"></span><span id="page-39-2"></span>«atpSplitable» \*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* [EcucChoiceContainerDef,](#page-44-1) [EcucParamConfContainerDef](#page-42-0) *Attribute Type Mult. Kind Note*

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-39-0"></span>**2.3.3 Container Definition**

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

*[\(SRS\\_BSW\\_00388\)](#page-22-0)*

EcucChoiceContainerDef

40 of 295

*Class EcucContainerDef* (abstract)

is introduced.

AUTOSAR CP R19-11

EcucCommonAttributes

EcucCommonAttributes EcucAbstractReferenceDef

EcucParameterDef + symbolicNameValue: Boolean + withAuto: Boolean [0..1]

EcucMultiplicityConfigurationClass

EcucAbstractConfigurationClass + configClass: EcucConfigurationClassEnum + configVariant: EcucConfigurationVariantEnum

MultilanguageReferrable Traceable

+trace 0..\*

+parameter

0..\*

+reference «atpSplitable» \*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ContainerDef. With such destinationUris an Ecuc ContainerDef is applicable for several EcucUriReference

has the Category STANDARDIZED\_MODULE\_ DEFINITION. If the category attribute of the EcucModule

Def is set to VENDOR\_SPECIFIC\_MODULE\_ DEFINITION and if the upperMultiplicity is greater than the lowerMultiplicity then this aggregation is mandatory.

Plural=MULTIPLICITY-CONFIG-CLASSES

definition shall be provided with an index.

means yes, FALSE means no.

instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

container is available for which ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef

4

Defs.

**Stereotypes:** atpUriDef

**Tags:**xml.name

\* aggr Specifies which MultiplicityConfigurationClass this

<span id="page-40-3"></span>destinationUri [EcucDestinationUriDef](#page-84-0) \* ref Several destinationUris can be defined for an Ecuc

<span id="page-40-1"></span>Multiplicity Boolean 0..1 attr Indicates if a container may have different number of

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

[ContainerDef](#page-39-2) is an [Identifiable](#page-280-0).c*[\(SRS\\_BSW\\_00389,](#page-22-1) [SRS\\_BSW\\_00391\)](#page-22-2)*

later on (see [\[TPS\\_ECUC\\_02008\]](#page-47-3) for more details).c*()*

number of instances of this container, e.g. ComIPdu).

**Table 2.6: EcucContainerDef**

<span id="page-40-0"></span>**[TPS\_ECUC\_02043] Each [EcucContainerDef](#page-39-2) is [Identifiable](#page-280-0)** d Each [Ecuc-](#page-39-2)

**[TPS\_ECUC\_02044] Number of instances of a [EcucContainerDef](#page-39-2) in the ECU Configuration Value description** d Each [EcucContainerDef](#page-39-2) also has the features of [EcucDefinitionElement](#page-48-2) which enables to specify for each [EcucContain](#page-39-2)[erDef](#page-39-2) how often it is allowed to occur in the ECU Configuration Value description

<span id="page-40-4"></span>**[TPS\_ECUC\_08000] Different number of [EcucContainerDef](#page-39-2) instances in different configuration times** dThe assignment of [configClass](#page-54-0)es to [configVari](#page-54-1)[ant](#page-54-1)s of the [EcucContainerDef](#page-39-2).[multiplicityConfigClass](#page-40-2) specifies when (i.e. [PreCompile](#page-55-2) time, [Link](#page-55-3) time, [PostBuild](#page-55-4) time) the number of instances of this [EcucContainerDef](#page-39-2) at latest may change for each implementation variant of the [EcucModuleDef](#page-36-0) (i.e. [VariantPreCompile](#page-55-5), [VariantLinkTime](#page-55-6), [VariantPost-](#page-55-7)

For example if a [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) of one container equals [PostBuild](#page-55-4) for [multiplicityConfigClass](#page-40-2).[configVariant](#page-54-1) [Variant-](#page-55-7)[PostBuild](#page-55-7), this means that the number of instances of this container at latest may change at post-build time (i.e. updated post-build configurations may contain different

The assignment of [configClass](#page-54-0)es to [configVariant](#page-54-1)s is described in Section

— AUTOSAR CONFIDENTIAL —

*Class EcucContainerDef* (abstract)

<span id="page-40-2"></span>[EcucMultiplicity](#page-55-1) [ConfigurationClass](#page-55-1)

multiplicity ConfigClass

postBuildVariant

[Build](#page-55-7)).c*()*

<span id="page-40-5"></span>[2.3.4.3.2.](#page-52-1)

41 of 295

. true means yes, false means

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**[constr\_5500] Applicability of the [multiplicityConfigClass](#page-40-2) attribute** dThe [multiplicityConfigClass](#page-40-2) attribute is applicable only to [EcucContainerDef](#page-39-2)s

<span id="page-41-3"></span>**[constr\_5504] Removing an instance of the [EcucContainerDef](#page-39-2) at post-build time** dOnly instances of [EcucContainerDef](#page-39-2)s with [multiplicityConfigClass](#page-40-2)[.](#page-54-0) [configClass](#page-54-0) set to [PostBuild](#page-55-4) in the [multiplicityConfigClass](#page-40-2).[config-](#page-54-1)[Variant](#page-54-1) [VariantPostBuild](#page-55-7) which are not referenced or are exclusively referenced by [EcucAbstractReferenceDef](#page-74-2)s with [valueConfigClass](#page-52-2).[configClass](#page-54-0) set to [PostBuild](#page-55-4) in the [valueConfigClass](#page-52-2).[configVariant](#page-54-1) [VariantPostBuild](#page-55-7) and have been introduced at post-build time (not part of the initial configuration before post-

<span id="page-41-2"></span>**[TPS\_ECUC\_08003] Usage of [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) attribute is independent of its aggregated [subContainer](#page-43-0)s** dAn [EcucContain](#page-39-2)[erDef](#page-39-2) may have the attribute [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) set to [PostBuild](#page-55-4) in the [multiplicityConfigClass](#page-40-2).[configVariant](#page-54-1) [VariantPost-](#page-55-7)[Build](#page-55-7) even if one or more of its aggregated [EcucContainerDef](#page-39-2)s in the role [sub-](#page-43-0)[Container](#page-43-0) have the attribute [multiplicityConfigClass](#page-51-3).[configClass](#page-54-0) set to [PreCompile](#page-55-2) or [Link](#page-55-3) in the [valueConfigClass](#page-52-2).[configVariant](#page-54-1) [VariantPost-](#page-55-7)

If a container "A" has the attribute [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) set to [PostBuild](#page-55-4) and its sub-container "B" set to [Link](#page-55-3), it is not possible to add a new instance "b2" of sub-container "B" to the existing container instance "a1" of "A" in postbuild time. However, it is allowed to add a new instance "a2" of the container "A"

<span id="page-41-4"></span>**[TPS\_ECUC\_08013] Different number of [EcucContainerDef](#page-39-2) instances in different post-build variants** dThe [postBuildVariantMultiplicity](#page-40-1) attribute of the [EcucContainerDef](#page-39-2) specifies if a different number of instances of this [EcucCon-](#page-39-2)

<span id="page-41-1"></span>**[constr\_5506] Applicability of [postBuildVariantMultiplicity](#page-40-1) attribute** dThe [postBuildVariantMultiplicity](#page-40-1) attribute of [EcucContainerDef](#page-39-2) is applicable only to [EcucContainerDef](#page-39-2)s which have [upperMultiplicity](#page-49-0) greater than [low-](#page-49-1)

<span id="page-41-5"></span>**[TPS\_ECUC\_08014] Usage of [postBuildVariantMultiplicity](#page-40-1) attribute is independent of aggregated [subContainer](#page-43-0)s** dAn [EcucContainerDef](#page-39-2) may have the attribute [postBuildVariantMultiplicity](#page-40-1) set to true even if one or more of its aggregated [EcucContainerDef](#page-39-2)s in the role [subContainer](#page-43-0) have the attribute

If container "A" has [postBuildVariantMultiplicity](#page-40-1) attribute set to true and its sub-container "B" set to false, it is not possible to have a different number of instances of "B" in the same instance of "A" in different post-build variants. However it is allowed

<span id="page-41-0"></span><sup>6</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

which have [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1).c*()*

build updates) can be removed at post-build time.c*()*

together with a new instance "b2" of its sub-container "B".

[tainerDef](#page-39-2) may exist in different post-build variants[6](#page-41-0)

[postBuildVariantMultiplicity](#page-40-1) set to false.c*()*

[Build](#page-55-7).c*()*

no.c*()*

42 of 295

[erMultiplicity](#page-49-1).c*()*

to have a different number of instances of container "A" where new instances may have

<span id="page-42-3"></span>**[constr\_3235] [EcucModuleDef](#page-36-0) that relies on [EcucContainerDef](#page-39-2)s with [multi](#page-51-3)[plicityConfigClass](#page-51-3) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0)** dIf one [EcucModuleDef](#page-36-0) relies on the [EcucContainerDef](#page-39-2)s with [multiplicityCon](#page-51-3)[figClass](#page-51-3).[configClass](#page-54-0) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0), the number of instances of these [EcucContainerDef](#page-39-2)s can only be changed at [Link](#page-55-3)[/](#page-55-4) [PostBuild](#page-55-4) time if the corresponding [EcucModuleConfigurationValues](#page-110-0) of the using [EcucModuleDef](#page-36-0) has the [implementationConfigVariant](#page-110-1) set to [Vari-](#page-55-6)

Note: [\[constr\\_3235\]](#page-42-3) shall be checked by the using module, i.e., the module that is not post-build capable shall assure that the number of the post-build container instances

<span id="page-42-4"></span>**[constr\_3238] [EcucModuleDef](#page-36-0) that relies on [EcucContainerDef](#page-39-2) with [post-](#page-40-1)[BuildVariantMultiplicity](#page-40-1) set to true of another [EcucModuleDef](#page-36-0)** dIf one [EcucModuleDef](#page-36-0) relies on the [EcucContainerDef](#page-39-2)s with [postBuildVariantMul](#page-40-1)[tiplicity](#page-40-1) set to true of another [EcucModuleDef](#page-36-0), the number of instances of these [EcucContainerDef](#page-39-2)s can can only differ in different post-build variants if the imple-

Note: [\[constr\\_3238\]](#page-42-4) shall be checked by the using module, i.e., the module that does not support post-build variation shall assure that the number of post-build variable con-

**[TPS\_ECUC\_02007] [EcucParamConfContainerDef](#page-42-0) class** d A [EcucParamConf-](#page-42-0)[ContainerDef](#page-42-0) is the main container class definition and can contain other containers,

*Note* Used to define configuration containers that can hierarchically contain other containers and/or parameter

*Base ARObject*, *AtpDefinition*, *[EcucContainerDef](#page-39-2)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

<span id="page-42-1"></span>parameter [EcucParameterDef](#page-60-0) \* aggr The parameters defined within the EcucParamConf

5

— AUTOSAR CONFIDENTIAL —

ContainerDef.

ContainerDef.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

\* aggr The references defined within the EcucParamConf

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

mentation of the using [EcucModuleDef](#page-36-0) supports post-build variations.c*()*

tainer instances used from other modules is the same in all variants.

arbitrary number of instances of container "B".

[antLinkTime](#page-55-6)/[VariantPostBuild](#page-55-7), respectively.c*()*

used from other modules is not changed.

configuration parameters and references.c*()*

*[Referrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* **EcucParamConfContainerDef**

<span id="page-42-0"></span>definitions.

<span id="page-42-2"></span>reference [EcucAbstractReference](#page-74-2) [Def](#page-74-2)

43 of 295

4

**Table 2.7: EcucParamConfContainerDef**

One example of a [EcucContainerDef](#page-39-2) and its embedding in the ECU Configuration Parameter Definition is shown in figure [2.6.](#page-43-1) One [EcucModuleDef](#page-36-0) Rte is specified being part of the [EcucDefinitionCollection](#page-29-1). Two containers of type [EcucParam-](#page-42-0)

When specifying the containment relationship between the [EcucModuleDef](#page-36-0) and containers the role name [container](#page-36-1) is used. When specifying the containment relationship between two containers an aggregation with the role name [subContainer](#page-43-0) at the

> +container +container

**Figure 2.6: Example of an object diagram for container definition**

In the XML outtake in example [2.7](#page-43-2) only the relevant part from figure [2.6](#page-43-1) is shown, not

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

<span id="page-43-3"></span><sup>7</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper multiplicity is shown as *upperMultiplicity = \** resulting in <*UPPER-MULTIPLICITY-*

— AUTOSAR CONFIDENTIAL —

[ConfContainerDef](#page-42-0) are specified as part of the module definition.

Rte: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-43-2"></span>Value description XML file extract is shown in example [2.32.](#page-120-3)

<span id="page-43-1"></span>+module

including the [EcucDefinitionCollection](#page-29-1)[7](#page-43-3)

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**RteGeneration**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**SwComponentInstance**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

*INFINITE*>*true*<*/UPPER-MULTIPLICITY-INFINITE*>

**<SHORT-NAME>**Rte**</SHORT-NAME>**

ContainerDef.

RteGeneration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1 RteSwComponentInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

<span id="page-43-0"></span>subContainer [EcucContainerDef](#page-39-2) \* aggr The containers defined within the EcucParamConf

*Class* **EcucParamConfContainerDef**

contained container is used.

AUTOSARParameterDefinition: EcucDefinitionCollection

**Example 2.7**

44 of 295

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

AUTOSAR CP R19-11

RteEventToTaskMapping: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

. The corresponding ECU Configuration

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**MULTIPLICITY>**

<span id="page-44-0"></span>**2.3.3.1 Choice Container Definition**

*Class* **EcucChoiceContainerDef**

<span id="page-44-2"></span>choice [EcucParamConf](#page-42-0)

time.c*()*

45 of 295

of those specified containers will actually be present.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Referrable](#page-284-0)*, *[Referrable](#page-288-0)*

[ContainerDef](#page-42-0)

*Attribute Type Mult. Kind Note*

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

**[TPS\_ECUC\_02011] [EcucChoiceContainerDef](#page-44-1) class** d The [EcucChoiceCon](#page-44-1)[tainerDef](#page-44-1) can be used to specify that certain containers might occur exclusively in the ECU Configuration Value description. In the ECU Configuration Parameter Definition the potential containers are specified as part of the [EcucChoiceContainerDef](#page-44-1) and the constraint is that in the actual ECU Configuration Value description only some

*Note* Used to define configuration containers that provide a choice between several EcucParamConfContainer

**Table 2.8: EcucChoiceContainerDef**

<span id="page-44-4"></span>**[TPS\_ECUC\_02067] Multiplicity of the** *to be chosen* **containers** d The multiplicity of the *to be chosen* containers shall always be 0..1, indicating that each time a choice is performed you can only choose exactly one of these *to be chosen* containers at a

<span id="page-44-3"></span>**[TPS\_ECUC\_02012] Allowed choice of available** *to be chosen* **containers in the ECU Configuration Value description** d Each time a choice can be performed, the

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpDefinition*, *[EcucContainerDef](#page-39-2)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

Def. But in the actual ECU Configuration Values only one instance from the choice list will be present.

<span id="page-44-1"></span>\* aggr The choices available in a EcucChoiceContainerDef.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

user is free to choose one of the available *to be chosen* containers. The [upperMul](#page-49-0)[tiplicity](#page-49-0) of the [EcucChoiceContainerDef](#page-44-1) specifies how many instances on the

An example of the usage of a [EcucChoiceContainerDef](#page-44-1) is shown in figure [2.7](#page-45-0) and the XML definition is shown in example [2.8.](#page-45-1) The corresponding ECU Configuration

ComGwMapping: EcucParamConfContainerDef

+subContainer

+choice

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 +choice +choice

**Figure 2.7: Example of an object diagram for two choice container definitions**

The example shows two use-cases of [EcucChoiceContainerDef](#page-44-1) with different mul-

The [EcucChoiceContainerDef](#page-44-1) ComGwSource is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-49-0) of ComGwSource = 1 there can only be one choice taken.

The [EcucChoiceContainerDef](#page-44-1) ComGwDestination is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-49-0) of ComGwDestination = \* several choices can

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+choice

ComGwSource: EcucChoiceContainerDef

+subContainer

<span id="page-45-0"></span>ComGwSourceDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

values side shall be allowed.c*()*

Value description is shown in example [2.33.](#page-122-1)

tiplicities of the [EcucChoiceContainerDef](#page-44-1).

<span id="page-45-1"></span>be taken.

46 of 295

**Example 2.8**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**<CONFIG-CLASS>**LINK**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComGwSource**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**ComGwDestination**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**LINK**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComGwSignal**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComGwSignal**</SHORT-NAME>**

**<SHORT-NAME>**ComGwSourceDescription**</SHORT-NAME>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-CHOICE-CONTAINER-DEF>**

**<!-- ... -->**

**<!-- ... -->**

**</ECUC-CHOICE-CONTAINER-DEF> <ECUC-CHOICE-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**MULTIPLICITY>**

**<!-- ... -->**

**<CHOICES>**

47 of 295

**MULTIPLICITY> <SUB-CONTAINERS>**

**<CHOICES>**

**</CHOICES>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<SHORT-NAME>**ComGwDestinationDescription**</SHORT-NAME>**

The containers from the example, which the choice is from, will of course have to be

Configuration Containers, Parameters and References have some common attributes

Variant Handling has been introduced to AUTOSAR in a generic way. The major specification can be found in the AUTOSAR Generic Structure Template [\[6\]](#page-14-5). Every element

Variant Handling is used in both areas of ECU Configuration, the ECU Configuration Parameter Definition and ECU Configuration Value description. In this specification the semantics of variant handling are specified at the actual location where they occur

<span id="page-47-3"></span>**[TPS\_ECUC\_02008] Number of occurrences of containers, parameters and references in the ECU Configuration Value description** d To be able to specify how often a specific configuration element (container, parameter or reference) may occur in the ECU Configuration Value description the class [EcucDefinitionElement](#page-48-2) is introduced. With the two attributes [lowerMultiplicity](#page-49-1) and [upperMultiplic](#page-49-0)[ity](#page-49-0) the minimum and maximum occurrence of the configuration element is specified.c

**[TPS\_ECUC\_06016] Countably infinite number of containers, parameters and references in the ECU Configuration Value description** dTo express a countable infinite

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

which is subject to variability shall have the stereotype «atpVariation» set.

**<!-- ... -->**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-CHOICE-CONTAINER-DEF>**

specified in more detail in an actual definition file.

<span id="page-47-0"></span>**2.3.4 Common Configuration Elements**

which are described in this section.

<span id="page-47-2"></span>**2.3.4.2 Configuration Multiplicity**

<span id="page-47-4"></span>*[\(RS\\_ECUC\\_00015,](#page-21-6) [RS\\_ECUC\\_00055,](#page-21-7) [RS\\_ECUC\\_00070\)](#page-21-8)*

<span id="page-47-1"></span>**2.3.4.1 Variant Handling**

individually.

48 of 295

**</CHOICES>**

**</SUB-CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

number of occurrences of this element the [upperMultiplicityInfinite](#page-49-2) element

<span id="page-48-4"></span>**[TPS\_ECUC\_06017] Existence of [upperMultiplicityInfinite](#page-49-2) and [upper-](#page-49-0)[Multiplicity](#page-49-0) is mutually exclusive** dThe existence of the elements [upperMul](#page-49-2)[tiplicityInfinite](#page-49-2) and [upperMultiplicity](#page-49-0) shall be mutually exclusive.c*()*

<span id="page-48-1"></span>**[TPS\_ECUC\_02110] Variable lower and upper multiplicity in ECU Configuration Parameter definition** d The attributes [lowerMultiplicity](#page-49-1), [upperMultiplicity](#page-49-0) and [upperMultiplicityInfinite](#page-49-2) are subject to variant handling. The values can

In this specification the literals n and m are used to represent some natural number in order to allow the definition of relations between the [lowerMultiplicity](#page-49-1) and the

**[TPS\_ECUC\_02009] Expression of optionality of containers, parameters and references** d When there is no multiplicity specified the default is exactly '1' meaning the element is mandatory in the ECU Configuration Value description and has to occur exactly once. To express an optional element the [lowerMultiplicity](#page-49-1) has to be set

Configuration Parameter and Reference definitions with an [upperMultiplicity](#page-49-0) > 1 have to be considered with care, since it is not possible to reference to individual parameters. So such multiple occurrences of a parameter in the Value description will just be mere collections, it is neither guaranteed that the order will be preserved nor

**[TPS\_ECUC\_02010] Multiplicity attributes in ECU Configuration Parameter Model diagrams** d In the specification object diagrams (ECU Configuration Parameter Model) the multiplicity attributes may be omitted if both values are equal to the default value of

*Note* Common class used to express the commonalities of configuration parameters, references and

5

<span id="page-48-3"></span><sup>8</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper

— AUTOSAR CONFIDENTIAL —

<span id="page-48-2"></span>containers. If not stated otherwise the default multiplicity is exactly one mandatory occurrence of the

0..1 aggr If it evaluates to true the Ecu Parameter definition shall be processed as specified. Otherwise the parameter

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

definition shall be ignored. **Tags:**xml.sequenceOffset=100

c*[\(RS\\_ECUC\\_00082\)](#page-22-3)*

[8](#page-48-3)

be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00082\)](#page-22-3)*

to '0'.c*[\(RS\\_ECUC\\_00055,](#page-21-7) [RS\\_ECUC\\_00070,](#page-21-8) [SRS\\_BSW\\_00171\)](#page-22-4)*

that individual elements do have a special semantics.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses [EcucCommonAttributes](#page-51-1)*, *[EcucContainerDef](#page-39-2)*, [EcucModuleDef](#page-36-0)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpDefinition*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

'1'. Otherwise both attributes are shown.c*()*

*Class EcucDefinitionElement* (abstract)

specified element.

[Specification](#page-102-0)

multiplicity is shown as *upperMultiplicity = \**

ecucCond [EcucCondition](#page-102-0)

49 of 295

shall exist and shall be set to true.

<span id="page-48-0"></span>[upperMultiplicity](#page-49-0).

\* aggr Collection of validation conditions which all need to

1: at least one occurrence n: at least n occurrences

xml.sequenceOffset=110

**Stereotypes:** atpUriDef **Tags:**xml.sequenceOffset=-10

**Tags:**xml.sequenceOffset=150

1: at most one occurrence m: at most m occurrences

xml.sequenceOffset=120

xml.sequenceOffset=130

not be used.

not be used.

**Tags:**

**Tags:**

0: no occurrence (used for VSMD)

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-22-3) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-22-3) **Stereotypes:** atpVariation

vh.latestBindingTime=codeGenerationTime

element this attribute has to be set to true.

vh.latestBindingTime=codeGenerationTime

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-22-3) **Stereotypes:** atpVariation

vh.latestBindingTime=codeGenerationTime

compatible identifier of the element (EcucId).

If upperMultiplicity is set than upperMultiplicityInfinite shall

If upperMultiplicityInfinite is set than upperMultiplicity shall

condition of the EcucDefinitionElement.

evaluate to true in order to indicate a valid validation

4

0: optional

**Tags:**

lowerMultiplicity PositiveInteger <sup>1</sup> attr The lower multiplicity of the specified element.

<span id="page-49-4"></span>Item Traceable 0..1 ref This contains a sloppy reference to the Autosar

<span id="page-49-5"></span>scope [EcucScopeEnum](#page-49-3) 0..1 attr Specifies the scope of this configuration element.

<span id="page-49-0"></span>upperMultiplicity PositiveInteger 0..1 attr The upper multiplicity of the specified element.

<span id="page-49-2"></span>Infinite Boolean 0..1 attr To express an infinite number of occurrences of this

<span id="page-49-3"></span>**Table 2.9: EcucDefinitionElement**

5

— AUTOSAR CONFIDENTIAL —

*Class EcucDefinitionElement* (abstract)

<span id="page-49-1"></span>[EcucValidation](#page-106-0) [Condition](#page-106-0)

<span id="page-49-6"></span>ecucValidation Cond

relatedTrace

upperMultiplicity

*Enumeration* **EcucScopeEnum**

*Literal Description*

50 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* Possible scope settings for a configuration element.

**Tags:**atp.EnumerationLiteralIndex=0

ECU An element may be shared with other modules.

4

**Table 2.10: EcucScopeEnum**

The reference [EcucDefinitionElement](#page-48-2).[relatedTraceItem](#page-49-4) is used to provide the Specification ID of the respective [EcucDefinitionElement](#page-48-2) in the StMD. Please note that the same Specification ID can occur several times in the StMD because the same [EcucDefinitionElement](#page-48-2) can be part of several [EcucParamConfContain-](#page-42-0)

[EcucDefinitionElement](#page-48-2).[relatedTraceItem](#page-49-4) can be used in the VSMD but the

**[constr\_3200] Restriction on values of [EcucDefinitionElement](#page-48-2).[relatedTra](#page-49-4)[ceItem](#page-49-4) in the VSMD** dThe value of [EcucDefinitionElement](#page-48-2).[relatedTra-](#page-49-4)

The values of [EcucDefinitionElement](#page-48-2).[relatedTraceItem](#page-49-4) starting with

**[constr\_3509] Applicability of [scope](#page-49-5) attribute** dThe usage of the attribute [scope](#page-49-5) is prohibited for [EcucModuleDef](#page-36-0) and for sub-classes of [EcucContainerDef](#page-39-2) (i.e.

Several attributes are available on both, parameters and references. These common

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[EcucChoiceContainerDef](#page-44-1) and [EcucParamConfContainerDef](#page-42-0)).c*()*

<span id="page-50-1"></span>local An element is only be applicable for the module it is defined in. **Tags:**atp.EnumerationLiteralIndex=1

<span id="page-50-3"></span>value shall not conflict with the AUTOSAR defined namespace.

[ceItem](#page-49-4) in the VSMD shall never start with 'ECUC\_'.c*()*

<span id="page-50-2"></span>'ECUC\_' are reserved for AUTOSAR standardization.

For examples please refer to figure [2.6](#page-43-1) and example [2.7](#page-43-2)

<span id="page-50-0"></span>**2.3.4.3 Common Configuration Attributes**

attributes are shown in figure [2.8.](#page-51-4)

*Enumeration* **EcucScopeEnum**

[erDef](#page-42-0)s.

51 of 295

MultilanguageReferrable Traceable

+trace 0..\*

EcucValueConfigurationClass

EcucAbstractConfigurationClass + configClass: EcucConfigurationClassEnum + configVariant: EcucConfigurationVariantEnum

EcucMultiplicityConfigurationClass

<span id="page-51-4"></span><span id="page-51-1"></span>EcucParameterDef + symbolicNameValue: Boolean + withAuto: Boolean [0..1]

**Figure 2.8: Common Attributes for parameters and references**

*Base ARObject*, *AtpDefinition*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-51-5"></span>origin String <sup>1</sup> attr String specifying if this configuration parameter is an

<span id="page-51-0"></span>Multiplicity Boolean 0..1 attr Indicates if a parameter or a reference may have different

<span id="page-51-2"></span>Value Boolean 0..1 attr Indicates if a parameter or a reference may have different

5

— AUTOSAR CONFIDENTIAL —

<span id="page-51-6"></span>requiresIndex Boolean 0..1 attr Used to define whether the value element for this

EcucCommonAttributes

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

AtpDefinition Identifiable

> «atpUriDef» +relatedTraceItem

+multiplicityConfigClass

+valueConfigClass

0..1

0..\*

0..\*

\* aggr Specifies in which MultiplicityConfigurationClass this

aggregation is mandatory.

yes, FALSE means no.

**Tags:**xml.name

parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef has the Category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION, then this

Plural=MULTIPLICITY-CONFIG-CLASSES

parameter is hardware- or vendor-specific.

sets). TRUE means yes, FALSE means no.

definition shall be provided with an index.

AUTOSAR standardized configuration parameter or if the

value in different post-build variants (previously known as post-build selectable configuration sets). TRUE means

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

number of instances in different post-build variants (previously known as post-build selectable configuration

+ postBuildVariantMultiplicity: Boolean [0..1] + postBuildVariantValue: Boolean [0..1] + requiresIndex: Boolean [0..1]

+ origin: String

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

EcucAbstractReferenceDef

*Class EcucCommonAttributes* (abstract)

<span id="page-51-3"></span>[EcucMultiplicity](#page-55-1) [ConfigurationClass](#page-55-1)

multiplicity ConfigClass

postBuildVariant

postBuildVariant

52 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses [EcucAbstractReferenceDef](#page-74-2)*, *[EcucParameterDef](#page-60-0) Attribute Type Mult. Kind Note*

*Note* Attributes used by Configuration Parameters as well as References.

4

**Table 2.11: EcucCommonAttributes**

**[TPS\_ECUC\_02015] Origin information in parameter and reference definitions** d Each parameter type has to provide information on its [origin](#page-51-5), which contains a string describing if the parameter is defined in the AUTOSAR standard ('AUTOSAR\_ECUC') or if the parameter is defined as a vendor specific parameter (e.g.

In example [2.9](#page-52-3) two parameters are defined, one which belongs to the AUTOSAR standard and one which is introduced by the module vendor in a specific version of his own

<span id="page-52-0"></span>**[TPS\_ECUC\_02016] Configuration class of parameter and reference definitions**

• **[TPS\_ECUC\_02070] Configuration class "PubilishedInformation"** d [Pub-](#page-55-8)

<span id="page-52-4"></span>In the XML-Schema the values are represented as PUBLISHED-INFORMATION, PRE-COMPILE,

— AUTOSAR CONFIDENTIAL —

\* aggr Specifies in which ValueConfigurationClass this

aggregation is mandatory.

parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef has the Category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION, then this

**Tags:**xml.namePlural=VALUE-CONFIG-CLASSES

*Class EcucCommonAttributes* (abstract)

[Class](#page-54-2)

**2.3.4.3.1 Parameter Origin**

<span id="page-52-3"></span>'VendorXYZ\_v1.3').c*()*

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF> <ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF>**

ECU Configuration tools.

9

53 of 295

LINK, POST-BUILD.

**<SHORT-NAME>**ClockRate**</SHORT-NAME> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ORIGIN>**VendorXYZ\_v1.3**</ORIGIN>**

[lishedInformation](#page-55-8)c*()*

**<SHORT-NAME>**VendorExtensionEnabled**</SHORT-NAME>**

<span id="page-52-1"></span>**2.3.4.3.2 Value and Multiplicity Configuration Classes**

d Supported configuration classes in the StMD and the VSMD are[9](#page-52-4)

*[00396,](#page-22-5) [RS\\_ECUC\\_00012,](#page-21-9) [RS\\_ECUC\\_00046,](#page-21-10) [SRS\\_BSW\\_00387\)](#page-22-6)*

**Example 2.9**

[EcucValueConfiguration](#page-54-2)

<span id="page-52-2"></span>valueConfig Class

AUTOSAR CP R19-11

:c*[\(SRS\\_BSW\\_-](#page-22-5)*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-53-1"></span>• **[TPS\_ECUC\_02017] Configuration class "PreCompile"** d [PreCompile](#page-55-2)c

<span id="page-53-2"></span>• **[TPS\_ECUC\_02018] Configuration class "Link"** d [Link](#page-55-3)c*[\(RS\\_ECUC\\_00048,](#page-21-12)*

<span id="page-53-0"></span>• **[TPS\_ECUC\_02019] Configuration class "PostBuild"** d [PostBuild](#page-55-4)[10](#page-53-3)c*[\(RS\\_-](#page-21-13)*

The element [PublishedInformation](#page-55-8) is used to specify the fact that certain infor-

**[TPS\_ECUC\_02071] Usage of [PublishedInformation](#page-55-8) configuration class** d If [PublishedInformation](#page-55-8) is selected as configuration class it has to be the same for

<span id="page-53-8"></span>**[TPS\_ECUC\_02097] Supported configuration variants in the StMD and the VSMD**

• **[TPS\_ECUC\_02098] StMD Configuration variant "VariantPreCompile"** d

<span id="page-53-10"></span>• **[TPS\_ECUC\_02099] StMD Configuration variant "VariantLinkTime"** d [Vari-](#page-55-6)

<span id="page-53-11"></span>• **[TPS\_ECUC\_02100] StMD Configuration variant "VariantPostBuild"** d [Vari-](#page-55-7)

<span id="page-53-6"></span>**[TPS\_ECUC\_08034] Different values of [EcucCommonAttributes](#page-51-1)s instances in different configuration times** dThe assignment of [configClass](#page-54-0)es to [configVari](#page-54-1)[ant](#page-54-1)s of the [valueConfigClass](#page-52-2) specifies when (i.e. [PreCompile](#page-55-2) time, [Link](#page-55-3) time, [PostBuild](#page-55-4) time) the value of this [EcucCommonAttributes](#page-51-1) instances at latest may change for each [implementationConfigVariant](#page-110-1) of the [EcucModuleDef](#page-36-0) (i.e.

<span id="page-53-7"></span>**[TPS\_ECUC\_08035] Different number of instances of [EcucCommonAttributes](#page-51-1)s in different configuration times** dThe assignment of [configClass](#page-54-0)es to [config-](#page-54-1)[Variant](#page-54-1)s of the [multiplicityConfigClass](#page-51-3) specifies when (i.e. [PreCompile](#page-55-2) time, [Link](#page-55-3) time, [PostBuild](#page-55-4) time) the number of instances of this [EcucCommonAt](#page-51-1)[tributes](#page-51-1) at latest may change for each [implementationConfigVariant](#page-110-1) of the [EcucModuleDef](#page-36-0) (i.e. [VariantPreCompile](#page-55-5), [VariantLinkTime](#page-55-6), [VariantPost-](#page-55-7)

For example if a [multiplicityConfigClass](#page-51-3).[configClass](#page-54-0) of one parameter equals [PostBuild](#page-55-4) for the [multiplicityConfigClass](#page-51-3).[configVariant](#page-54-1) [Vari](#page-55-7)[antPostBuild](#page-55-7), this means that the number of instances of this parameter at latest

<span id="page-53-3"></span><sup>10</sup>The configuration classes PostBuildLoadable and PostBuildSelectable are no longer

<span id="page-53-4"></span><sup>11</sup>In the XML-Schema the values are represented as VARIANT-PRE-COMPILE, VARIANT-LINK-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-53-9"></span>d The supported configuration variants in the StMD and the VSMD are[11](#page-53-4):c*()*

[VariantPreCompile](#page-55-5), [VariantLinkTime](#page-55-6), [VariantPostBuild](#page-55-7)).c*()*

*[\(RS\\_ECUC\\_00047,](#page-21-11) [SRS\\_BSW\\_00397\)](#page-22-7)*

<span id="page-53-5"></span>mation is fixed even before the pre-compile stage.

*[SRS\\_BSW\\_00398\)](#page-22-8)*

*[ECUC\\_00008\)](#page-21-13)*

all configuration variants.c*()*

[antLinkTime](#page-55-6)c*()*

[antPostBuild](#page-55-7)c*()*

[Build](#page-55-7)).c*()*

used.

54 of 295

TIME, VARIANT-POST-BUILD.

[VariantPreCompile](#page-55-5)c*()*

may change at post-build time (i.e. updated post-build configurations may contain dif-

<span id="page-54-6"></span>**[constr\_5514] Applicability of the [multiplicityConfigClass](#page-51-3) attribute** dThe [multiplicityConfigClass](#page-51-3) attribute is applicable only to [EcucCommonAt](#page-51-1)[tributes](#page-51-1) which have [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1).c

<span id="page-54-3"></span>**[constr\_3091] Multiplicity of [valueConfigClass](#page-52-2)** dThe multiplicity of the attribute

<span id="page-54-4"></span>**[constr\_5015] Multiplicity of [multiplicityConfigClass](#page-51-3)** dThe multiplicity of the attribute [EcucCommonAttributes](#page-51-1).[multiplicityConfigClass](#page-51-3) shall not exceed

[\[constr\\_3091\]](#page-54-3) and [\[constr\\_5015\]](#page-54-4) mean that the implementer of the module does not have complete freedom how the configuration classes are chosen for each individual

The mapping of the [EcucConfigurationVariantEnum](#page-55-0) to the [EcucConfigura](#page-55-9)[tionClassEnum](#page-55-9) is done using the [EcucValueConfigurationClass](#page-54-2) and [Ecuc-](#page-55-1)[MultiplicityConfigurationClass](#page-55-1) inherited from the [EcucAbstractConfig-](#page-54-5)

*Note* Specifies the ValueConfigurationClass of a parameter/reference or the MultiplicityConfigurationClass of a parameter/reference or a container for each ConfigurationVariant of the EcucModuleDef.

**Table 2.12: EcucAbstractConfigurationClass**

*Note* Specifies the ValueConfigurationClass of a parameter/reference for each ConfigurationVariant of the

**Table 2.13: EcucValueConfigurationClass**

— AUTOSAR CONFIDENTIAL —

<span id="page-54-5"></span>1 attr Specifies the ConfigurationClass for the given ConfigurationVariant.

is specified for.

<span id="page-54-2"></span>1 attr Specifies the ConfigurationVariant the ConfigurationClass

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ferent number of instances of this parameter, e.g. ComIPduHandleId).

[EcucCommonAttributes](#page-51-1).[valueConfigClass](#page-52-2) shall not exceed 3.c*()*

configuration parameter but needs to select one of the specified variants.

*()*

3.c*()*

[urationClass](#page-54-5):

*Base ARObject*

55 of 295

<span id="page-54-0"></span>configClass [EcucConfigurationClass](#page-55-9) [Enum](#page-55-9)

<span id="page-54-1"></span>[VariantEnum](#page-55-0)

*Class* **EcucValueConfigurationClass**

EcucModuleDef. *Base ARObject*, *[EcucAbstractConfigurationClass](#page-54-5)*

configVariant [EcucConfiguration](#page-55-0)

*Class EcucAbstractConfigurationClass* (abstract)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [EcucMultiplicityConfigurationClass,](#page-55-1) [EcucValueConfigurationClass](#page-54-2)

*Class* **EcucMultiplicityConfigurationClass**

*Base ARObject*, *[EcucAbstractConfigurationClass](#page-54-5)*

*Enumeration* **EcucConfigurationClassEnum**

*Literal Description*

*Literal Description*

<span id="page-55-8"></span>Published Information

Preconfigured Configuration

Recommended Configuration

56 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-55-7"></span>**Tags:**atp.EnumerationLiteralIndex=2

<span id="page-55-5"></span>**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=6

configuration parameters.

Recommended configuration for a module. **Tags:**atp.EnumerationLiteralIndex=1

pre-compile stage.

*Enumeration* **EcucConfigurationVariantEnum**

<span id="page-55-6"></span>parameters.

*Note* Possible configuration classes for the AUTOSAR configuration parameters.

<span id="page-55-3"></span>Link Link Time: parts of configuration are delivered from another object code file

<span id="page-55-4"></span>PostBuild PostBuildTime: after compilation a configuration parameter can be changed.

*Note* Specifies the possible Configuration Variants used for AUTOSAR BSW Modules.

Preconfigured (i.e. fixed) configuration which cannot be changed.

<span id="page-55-2"></span>PreCompile PreCompile Time: after compilation a configuration parameter can not be changed any more.

<span id="page-55-0"></span>**Table 2.15: EcucConfigurationClassEnum**

VariantLinkTime Specifies that the BSW Module implementation may use PreCompileTime and LinkTime configuration

VariantPostBuild Specifies that the BSW Module implementation may use PreCompileTime, LinkTime and PostBuild

VariantPreCompile Specifies that the BSW Module implementation uses only PreCompileTime configuration parameters.

**Table 2.16: EcucConfigurationVariantEnum**

<span id="page-55-10"></span>**[TPS\_ECUC\_02101] [EcucAbstractConfigurationClass](#page-54-5) usage** d For each [EcucConfigurationVariantEnum](#page-55-0) the [EcucModuleDef](#page-36-0) supports, there shall [b](#page-54-2)e one [EcucAbstractConfigurationClass](#page-54-5) element ([EcucValueConfigura-](#page-54-2)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

PublishedInformation is used to specify the fact that certain information is fixed even before the

<span id="page-55-1"></span>ConfigurationVariant of the EcucModuleDef.

*Note* Specifies the MultiplicityConfigurationClass of a parameter/reference or a container for each

<span id="page-55-9"></span>**Table 2.14: EcucMultiplicityConfigurationClass**

[tionClass](#page-54-2) or [EcucMultiplicityConfigurationClass](#page-55-1) depending on the con-

**[constr\_3092] Usage of [configVariant](#page-54-1) and [configClass](#page-54-0) attributes** d[config-](#page-54-1)[Variant](#page-54-1) and [configClass](#page-54-0) shall always exist as a pair for each existing [EcucAb](#page-54-5)[stractConfigurationClass](#page-54-5) ([EcucValueConfigurationClass](#page-54-2) or [EcucMul-](#page-55-1)

<span id="page-56-2"></span>**[constr\_5523] Allowed [configClass](#page-54-0)es for paired [configVariant](#page-54-1)s** d[Pub](#page-55-8)[lishedInformation](#page-55-8) [configClass](#page-54-0) is supported by all [configVariant](#page-54-1)s where [\[TPS\\_ECUC\\_02071\]](#page-53-5) applies. Additionally, [VariantPreCompile](#page-55-5) [configVariant](#page-54-1) supports [PreCompile](#page-55-2) [configClass](#page-54-0), [VariantLinkTime](#page-55-6) [configVariant](#page-54-1) supports [PreCompile](#page-55-2) and [Link](#page-55-3) [configClass](#page-54-0)es, and [VariantPostBuild](#page-55-7) [config-](#page-54-1)

<span id="page-56-1"></span>**[TPS\_ECUC\_02102] Configuration class selection for parameters and references for supported configuration variants** d Every [EcucAbstractConfigura](#page-54-5)[tionClass](#page-54-5) specifies which [EcucConfigurationClassEnum](#page-55-9) this parameter or reference shall be implemented for the [EcucConfigurationVariantEnum](#page-55-0) the [Ecuc-](#page-36-0)

The example [2.10](#page-57-0) shows how the [EcucValueConfigurationClass](#page-54-2) and the the [EcucMultiplicityConfigurationClass](#page-55-1) is provided in XML for three configuration variants of one module. The integer configuration parameter SignalSize shall be implemented as a PRE-COMPILE parameter for the configuration variants VARIANT-PRE-COMPILE and VARIANT-LINK-TIME. It shall be POST-BUILD for the configura-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[Variant](#page-54-1) supports [PreCompile](#page-55-2), [Link](#page-55-3) and [PostBuild](#page-55-4) [configClass](#page-54-0)es.c*()*

<span id="page-56-0"></span>The supported configuration variants of the module are described in section [2.3.2.](#page-35-0)

[tiplicityConfigurationClass](#page-55-1) depending on the context).c*()*

text).c*()*

[ModuleDef](#page-36-0) supports.c*()*

57 of 295

tion variant VARIANT-POST-BUILD.

<span id="page-57-0"></span>**Example 2.10**

**<ECUC-INTEGER-PARAM-DEF>**

**<SHORT-NAME>**SignalSize**</SHORT-NAME>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-VALUE>**true**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-MULTIPLICITY>**

The configuration tools are now able to derive the configuration class of each configuration parameter and reference from the ECU Configuration Parameter Definition XML

**2.3.4.3.3 Value and Multiplicity Variant Values in Different Post-Build Variants**

<span id="page-57-2"></span>**[TPS\_ECUC\_08016] Different values of [EcucCommonAttributes](#page-51-1)s instances in different post-build variants** dThe [postBuildVariantValue](#page-51-2) attribute of [Ecuc-](#page-51-1)[CommonAttributes](#page-51-1) specifies if a different value of this [EcucCommonAttributes](#page-51-1)

<span id="page-57-1"></span>**[TPS\_ECUC\_08015] Different number of [EcucCommonAttributes](#page-51-1)s instances in different post-build variants** dThe [postBuildVariantMultiplicity](#page-51-0) attribute of [EcucCommonAttributes](#page-51-1) specifies if a different number of instances of this [Ecuc-](#page-51-1)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

may exist in different post-build variants. true means yes, false means no.c*()*

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES> </ECUC-INTEGER-PARAM-DEF>**

file [\[8\]](#page-14-7).

58 of 295

[CommonAttributes](#page-51-1) may exist in different post-build variants[12](#page-58-2)

parameter SignalSize shall be implemented with both values true.

<span id="page-58-6"></span>**[constr\_5508] Applicability of [postBuildVariantMultiplicity](#page-51-0) attribute** dThe [postBuildVariantMultiplicity](#page-51-0) attribute is applicable only to [EcucCommonAt](#page-51-1)[tributes](#page-51-1) which have [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1).c

The example [2.10](#page-57-0) above shows how the [postBuildVariantValue](#page-51-2) and the [post-](#page-51-0)[BuildVariantMultiplicity](#page-51-0) is provided in the XML file. The integer configuration

<span id="page-58-3"></span>**[constr\_3236] [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [postBuildVariantValue](#page-51-2) set to true of another [EcucModuleDef](#page-36-0)** dIf one [Ecuc-](#page-36-0)[ModuleDef](#page-36-0) relies on the [EcucCommonAttributes](#page-51-1) (parameters and references) with [postBuildVariantValue](#page-51-2) set to true of another [EcucModuleDef](#page-36-0), the values of these [EcucCommonAttributes](#page-51-1) can only differ in different post-build variants if the

implementation of the using [EcucModuleDef](#page-36-0) supports post-build variations.c*()*

<span id="page-58-4"></span>**[constr\_3237] [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [postBuildVariantMultiplicity](#page-51-0) set to true of another [EcucModuleDef](#page-36-0)** dIf one [EcucModuleDef](#page-36-0) relies on the [EcucCommonAttributes](#page-51-1) (parameters and references) with [postBuildVariantMultiplicity](#page-51-0) set to true of another [EcucMod](#page-36-0)[uleDef](#page-36-0), the number of instances of these [EcucCommonAttributes](#page-51-1) can only differ in different post-build variants if the implementation of the using [EcucModuleDef](#page-36-0) sup-

Note: [\[constr\\_3236\]](#page-58-3) and [\[constr\\_3237\]](#page-58-4) shall be checked by the using module, e.g., the module that does not support post-build variation shall assure that the value of the post-build variable parameters used from other modules is the same in all variants.

**[TPS\_ECUC\_02013] Definition of parameters within a [EcucParamConfContain](#page-42-0)[erDef](#page-42-0)** d Parameters are defined within a [EcucParamConfContainerDef](#page-42-0) using an

<span id="page-58-1"></span>**[TPS\_ECUC\_02014] Parameter types** d The possible parameter types are specified using one of the specialized classes derived from [EcucParameterDef](#page-60-0). The [Ecuc-](#page-60-0)[ParameterDef](#page-60-0) does inherit from [Identifiable](#page-280-0), [EcucCommonAttributes](#page-51-1) and

<span id="page-58-5"></span>**[constr\_3233] [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [val](#page-52-2)[ueConfigClass](#page-52-2) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0)** dIf one

<span id="page-58-2"></span><sup>12</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

aggregation with the role name [parameter](#page-42-1) at the parameter side.c*()*

[EcucDefinitionElement](#page-48-2).c*[\(SRS\\_BSW\\_00391,](#page-22-2) [SRS\\_BSW\\_00392\)](#page-22-9)*

The available parameter types are shown in figure [2.9.](#page-59-0)

false means no.c*()*

ports post-build variations.c*()*

<span id="page-58-0"></span>**2.3.5 Parameter Definition**

59 of 295

*()*

AUTOSAR CP R19-11

. true means yes,

[EcucModuleDef](#page-36-0) relies on the [EcucCommonAttributes](#page-51-1) (parameters and references) with [valueConfigClass](#page-52-2).[configClass](#page-54-0) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0), the values of these [EcucCommonAttributes](#page-51-1) can only be changed at [Link](#page-55-3)/[PostBuild](#page-55-4) time if the corresponding [EcucModuleConfigurationVal](#page-110-0)[ues](#page-110-0) of the using [EcucModuleDef](#page-36-0) has the [implementationConfigVariant](#page-110-1) set

<span id="page-59-1"></span>**[constr\_3234] [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [mul](#page-51-3)[tiplicityConfigClass](#page-51-3) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0)** dIf one [EcucModuleDef](#page-36-0) relies on the [EcucCommonAttributes](#page-51-1) (parameters and references) with [multiplicityConfigClass](#page-51-3).[configClass](#page-54-0) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0), the number of instances of these [EcucCommonAt](#page-51-1)[tributes](#page-51-1) can only be changed at [Link](#page-55-3)/[PostBuild](#page-55-4) time if the corresponding [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0) of the using [EcucModuleDef](#page-36-0) has the [implemen](#page-110-1)[tationConfigVariant](#page-110-1) set to [VariantLinkTime](#page-55-6)/[VariantPostBuild](#page-55-7), respec-

Note: [\[constr\\_3233\]](#page-58-5) and [\[constr\\_3234\]](#page-59-1) shall be checked by the using module, e.g., the module that is not post-build capable shall assure that the value of the post-build

> + symbolicNameValue: Boolean + withAuto: Boolean [0..1]

EcucAddInfoParamDef

EcucEnumerationParamDef

EcucLinkerSymbolDef

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucCommonAttributes

EcucParameterDef

«atpVariation» EcucAbstractStringParamDef + defaultValue: VerbatimString [0..1] + maxLength: PositiveInteger [0..1] + minLength: PositiveInteger [0..1] + regularExpression: RegularExpression [0..1] Identifiable

+literal 0..\* «atpSplitable»

> «primitive» RegularExpression

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

EcucEnumerationLiteralDef + origin: String

+defaultValue 0..1

<span id="page-59-0"></span>EcucStringParamDef EcucFunctionNameDef

**Figure 2.9: Class diagram for parameter definition**

— AUTOSAR CONFIDENTIAL —

EcucMultilineStringParamDef

to [VariantLinkTime](#page-55-6)/[VariantPostBuild](#page-55-7), respectively.c*()*

parameters used from other modules is not changed.

EcucContainerDef

EcucFloatParamDef «atpVariation» + defaultValue: Float [0..1] + max: Limit [0..1] + min: Limit [0..1]

+parameter \* «atpSplitable»

EcucIntegerParamDef

+ defaultValue: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1]

«primitive» VerbatimString + blueprintValue: String [0..1] + xmlSpace: XmlSpaceEnum [0..1] tags xml.xsd.customType = VERBATIM-STRING

«atpVariation»

xml.xsd.type = string xml.xsd.whiteSpace = preserve

EcucParamConfContainerDef

EcucBooleanParamDef

«atpVariation» + defaultValue: Boolean [0..1]A

60 of 295

tively.c*()*

0..1 aggr A derivation of a Configuration Parameter value can be

specify this parameter value as "AUTO".

computational rules.

specified by an informal Calculation Formula or by a formal language that can be used to specify the

with the aggregating container, to derive a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc specification for more details.

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective parameter to "true".

> EepJobEndNotification: EcucFunctionNameDef defaultValue = Eep\_JobEndNotification

RtePimInitialisationSymbol: EcucLinkerSymbolDef defaultValue = MyPimInitValuesLightMaster

DiagnosticTesterMessage: EcucAddInfoParamDef

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

If withAuto is not present the default is "false".

*Class EcucParameterDef* (abstract)

<span id="page-60-0"></span>subclasses.

[Specification](#page-89-1)

derivation [EcucDerivation](#page-89-1)

RTE\_DEV\_ERROR\_DETECT: EcucBooleanParamDef defaultValue = false

> CompatibilityMode: EcucEnumerationLiteralDef

61 of 295

<span id="page-60-1"></span>symbolicName

*[Referrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

[Def,](#page-69-2) [EcucFloatParamDef,](#page-65-0) [EcucIntegerParamDef](#page-63-0)

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter types defined as

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

Value Boolean <sup>1</sup> attr Specifies that this parameter's value is used, together

<span id="page-60-2"></span>withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

**Table 2.17: EcucParameterDef**

The use-case for the attribute [symbolicNameValue](#page-60-1) is described in section [2.3.6.5.](#page-81-0)

In the next sections the different parameter types will be described in detail. The ex-

**Figure 2.10: Example of parameter definitions using different types**

— AUTOSAR CONFIDENTIAL —

SchedulingPeriod: EcucFloatParamDef defaultValue = 0.01 max = 10 min = 0

The use-case for the attribute [withAuto](#page-60-2) is described in section [3.4.1.](#page-183-1)

amples for the individual parameters are taken from figure [2.10.](#page-60-3)

PositionInTask: EcucIntegerParamDef defaultValue = 0 max = 255 min = 0

<span id="page-60-3"></span>VendorMode: EcucEnumerationLiteralDef

RteGenerationMode: EcucEnumerationParamDef defaultValue = CompatibilityMode

+literal +literal

values.

*Subclasses [EcucAbstractStringParamDef](#page-66-2)*, [EcucAddInfoParamDef,](#page-72-2) [EcucBooleanParamDef,](#page-61-2) [EcucEnumerationParam](#page-69-2)

**[TPS\_ECUC\_02026] [EcucBooleanParamDef](#page-61-2) properties** d With the [EcucBoolean-](#page-61-2)[ParamDef](#page-61-2) parameter a 'true' or 'false' parameter can be specified. The only additional attribute is the [defaultValue](#page-62-4) which may be specified while defining the pa-

<span id="page-61-3"></span>**[TPS\_ECUC\_02127] Possible values for [EcucBooleanParamDef](#page-61-2) parameters** d The alternative representation of 'true' and 'false' are '1' and '0' which allows the usage of a numerical representation of the value in order to be computed in the

This parameter can also be used for other 'boolean'-type configuration parameters with

even if the ECU Configuration Values are restricted as described in

Please note that the representation of an boolean parameter value or an attribute which supports atpVariation as true / false already requires the processing of the

On the ECU Configuration Value description side boolean parameter values are represented as [EcucNumericalParamValue](#page-128-2)s (see chapter [2.4.4.2\)](#page-128-0). The attribute "value" in the [EcucNumericalParamValue](#page-128-2) supports atpVariation and therefore the BooleanLiteral true /false is supported by the formula language as well. Please note

**[TPS\_ECUC\_02111] Variable default value in [EcucBooleanParamDef](#page-61-2)** d The attribute [defaultValue](#page-62-4) of [EcucBooleanParamDef](#page-61-2) is subject to variant handling. The value can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-22-10)*

<span id="page-61-0"></span>**2.3.5.1 Boolean Type**

rameter.c*()*

variant handling.c*()*

• ON / OFF

[\[TPS\\_ECUC\\_02127\]](#page-61-3).

• ENABLE / DISABLE

*Class* **EcucBooleanParamDef**

62 of 295

BooleanLiteral true /false by the formula processor.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-61-2"></span>**Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note*

<span id="page-61-1"></span>that true evaluates to 1 and false to 0 (see [\[6\]](#page-14-5) for more details).

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

5

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

the semantic of:

• 1 / 0

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-22-10) **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

4

**Table 2.18: EcucBooleanParamDef**

Example [2.11](#page-62-5) shows the ECUC Parameter definition XML file. The corresponding

<span id="page-62-3"></span>**[TPS\_ECUC\_02027] [EcucIntegerParamDef](#page-63-0) properties** d With the [EcucInte](#page-63-0)[gerParamDef](#page-63-0) parameter a signed/unsigned whole number can be specified. With the additional attributes [min](#page-63-1) and [max](#page-63-2) the range of this parameters values in the ECU Configuration Value description can be limited[13](#page-62-6). Also the [defaultValue](#page-63-3) can be

<span id="page-62-1"></span>**[TPS\_ECUC\_02114] Variable default value in [EcucIntegerParamDef](#page-63-0)** d The attribute [defaultValue](#page-63-3) of [EcucIntegerParamDef](#page-63-0) is subject to variant handling. The value can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-22-10)*

<span id="page-62-2"></span>**[TPS\_ECUC\_02116] Variable min, max values in [EcucIntegerParamDef](#page-63-0)** d The attributes [min](#page-63-1) and [max](#page-63-2) of [EcucIntegerParamDef](#page-63-0) are subject to variant handling. The values can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_-](#page-22-12)*

The value range of the [EcucIntegerParamDef](#page-63-0) has two use-cases, signed and un-

<span id="page-62-7"></span>**[TPS\_ECUC\_02072] Signed [EcucIntegerParamDef](#page-63-0) value range** dIf a signed value is represented the [min](#page-63-1) value can be down to -9223372036854775808 and the [max](#page-63-2)

<span id="page-62-6"></span><sup>13</sup>The [min](#page-63-1) and [max](#page-63-2) values are defined optional, however in the 'Vendor Specific Module Definition'

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

signed, which both have to fit in a 64-bit number space.

value can be up to 9223372036854775807.c*()*

<span id="page-62-5"></span>ECUC Value description XML file extract is shown in example [2.37.](#page-129-1)

<span id="page-62-4"></span>defaultValue Boolean 0..1 attr Default value of the boolean configuration parameter.

*Class* **EcucBooleanParamDef**

**Example 2.11**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

specified.c*[\(SRS\\_BSW\\_00393\)](#page-22-11)*

these values are mandatory.

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

<span id="page-62-0"></span>**2.3.5.2 Integer Type**

*[00084\)](#page-22-12)*

63 of 295

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

**[TPS\_ECUC\_02073] Unsigned [EcucIntegerParamDef](#page-63-0) value range** d If an unsigned value is represented the [min](#page-63-1) value can be down to 0 and the [max](#page-63-2) value can be

<span id="page-63-6"></span>**[TPS\_ECUC\_06032] Min and max values in [EcucIntegerParamDef](#page-63-0)** d The [max](#page-63-2) value shall be equal or bigger than the [min](#page-63-1) value and the [min](#page-63-1) value shall be equal or

**[TPS\_ECUC\_02074] +/- sign in the [EcucNumericalParamValue](#page-128-2) is optional** dIf the optional +/- sign in the [EcucNumericalParamValue](#page-128-2) is omitted, "+" is assumed.c*()*

<span id="page-63-5"></span>**[TPS\_ECUC\_03040] The value of an [EcucNumericalParamValue](#page-128-2) shall be unambiguously an integer value** dThe value of an [EcucNumericalParamValue](#page-128-2) shall be specified such that it is unambiguously an integer value. In particular the result of the

[NumericalValueVariationPoint](#page-285-1) shall yield an integer, not a float.c*()*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

defaultValue UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

<span id="page-63-2"></span>max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

<span id="page-63-1"></span>min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-63-4"></span>ECUC Value description XML file extract is shown in example [2.38.](#page-129-2)

**Table 2.19: EcucIntegerParamDef**

Example [2.12](#page-63-4) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-22-10) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-22-12) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-22-12) **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

up to 18446744073709551615 (in hex 0xFFFFFFFFFFFFFFFF).c*()*

less than the [max](#page-63-2) value.c*()*

*Class* **EcucIntegerParamDef**

**Example 2.12**

64 of 295

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-63-3"></span><span id="page-63-0"></span>*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Note* Configuration parameter type for Integer. **Tags:**xml.sequenceOffset=0

<span id="page-64-4"></span>**[TPS\_ECUC\_02028] [EcucFloatParamDef](#page-65-0) properties** d To be able to specify parameters with floating number values the [EcucFloatParamDef](#page-65-0) can be used. The

**[TPS\_ECUC\_02115] Variable default value in [EcucFloatParamDef](#page-65-0)** d The attribute [defaultValue](#page-65-3) of [EcucFloatParamDef](#page-65-0) is subject to variant handling. The value

<span id="page-64-3"></span>**[TPS\_ECUC\_02117] Variable min, max values in [EcucFloatParamDef](#page-65-0)** d The attributes [min](#page-65-1) and [max](#page-65-2) of [EcucFloatParamDef](#page-65-0) are subject to variant handling. The values can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00084\)](#page-22-12)*

<span id="page-64-6"></span>**[TPS\_ECUC\_06033] Min and max values in [EcucFloatParamDef](#page-65-0)** d The [max](#page-65-2) value shall be equal or bigger than the [min](#page-65-1) value and the [min](#page-65-1) value shall be equal or less

**[TPS\_ECUC\_06034] Special float values** d The notation of the special float values

<span id="page-64-1"></span>**[TPS\_ECUC\_06087] INF and -INF allowed as defaultValue in EcucFloatParamDef** dThe special float values INF and -INF are allowed to be specified as [defaultValue](#page-65-3)

**[TPS\_ECUC\_02075] Representation of [EcucFloatParamDef](#page-65-0)s** d For the representation the IEEE double-precision 64-bit floating point of the *IEEE 754-*

Float values that exist on a target ECU which does not support 64 bit have to be converted to the nearest approximation of the value in float 32 for the target. In AUTOSAR

<span id="page-64-5"></span><sup>14</sup>The [min](#page-65-1) and [max](#page-65-2) values are defined optional, however in the 'Vendor Specific Module Definition'

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

"Not a Number" and positive/negative "infinity" shall be:

of [EcucFloatParamDef](#page-65-0)c*[\(RS\\_ECUC\\_00050\)](#page-21-5)*

XML the value shall be kept in 64 bit representation.

*1985* standard [\[9\]](#page-14-8) is used.c*()*

these values are mandatory.

65 of 295

additional attributes [min](#page-65-1), [max](#page-65-2) and [defaultValue](#page-65-3) can be specified as well[14](#page-64-5)

can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-22-10)*

<span id="page-64-0"></span>**2.3.5.3 Float Type**

<span id="page-64-7"></span>than the [max](#page-65-2) value.c*()*

• NaN

• INF

• -INF

c*()*

<span id="page-64-2"></span>*[BSW\\_00393\)](#page-22-11)*

AUTOSAR CP R19-11

.c*[\(SRS\\_-](#page-22-11)*

*Class* **EcucFloatParamDef**

[TypeEnum](#page-283-2).[closed](#page-283-3).

[valTypeEnum](#page-283-2).[open](#page-283-4).

implicitly assumed for [EcucFloatParamDef](#page-65-0).[min](#page-65-1).c*()*

implicitly assumed for [EcucFloatParamDef](#page-65-0).[max](#page-65-2).c*()*

**<SHORT-NAME>**SchedulingPeriod**</SHORT-NAME>**

<span id="page-65-4"></span>ECUC Value description XML file extract is shown in example [2.39.](#page-129-3)

c*()*

**Example 2.13**

66 of 295

**<ECUC-FLOAT-PARAM-DEF>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-65-3"></span>*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

defaultValue Float 0..1 attr Default value of the float configuration parameter.

<span id="page-65-2"></span>max [Limit](#page-283-0) 0..1 attr Max value allowed for the parameter defined.

<span id="page-65-1"></span>min [Limit](#page-283-0) 0..1 attr Min value allowed for the parameter defined.

**Table 2.20: EcucFloatParamDef**

<span id="page-65-5"></span>**[TPS\_ECUC\_06082] Definition of interval type for [EcucFloatParamDef](#page-65-0).[min](#page-65-1) and [EcucFloatParamDef](#page-65-0).[max](#page-65-2)** dThe attributes [EcucFloatParamDef](#page-65-0).[min](#page-65-1) and [EcucFloatParamDef](#page-65-0).[max](#page-65-2) are used to define the usable interval of the respective [EcucFloatParamDef](#page-65-0). The interval itself may on both ends be defined as either

• closed: the provided value is included in the interval. This is expressed by setting the attribute [min](#page-65-1).[intervalType](#page-283-1) resp. [max](#page-65-2).[intervalType](#page-283-1) to [Interval-](#page-283-2)

• open: the provided value in not included in the interval. This is expressed by setting the attribute [min](#page-65-1).[intervalType](#page-283-1) resp. [max](#page-65-2).[intervalType](#page-283-1) to [Inter-](#page-283-2)

<span id="page-65-6"></span>**[TPS\_ECUC\_06083] Attribute [EcucFloatParamDef](#page-65-0).[min](#page-65-1).[intervalType](#page-283-1) is not defined** dIf the attribute [min](#page-65-1).[intervalType](#page-283-1) is not defined then a closed interval is

<span id="page-65-7"></span>**[TPS\_ECUC\_06084] Attribute [EcucFloatParamDef](#page-65-0).[max](#page-65-2).[intervalType](#page-283-1) is not defined** dIf the attribute [max](#page-65-2).[intervalType](#page-283-1) is not defined then a closed interval is

Example [2.13](#page-65-4) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-22-10) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-22-12) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-22-12) **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-65-0"></span>**Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note*

*Note* Configuration parameter type for Float.

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN> <DEFAULT-VALUE>**NaN**</DEFAULT-VALUE> <MAX INTERVAL-TYPE=**"CLOSED"**>**80**</MAX> <MIN INTERVAL-TYPE=**"OPEN"**>**0**</MIN>**

handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-22-10)*

cording to the Generic Structure Template [\[6\]](#page-14-5).c*()*

*Class* <<atpVariation>> *EcucAbstractStringParamDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-22-10)

*Attribute Type Mult. Kind Note*

<span id="page-66-2"></span>FunctionNameDef and MultilineStringParamDefs.

**Tags:**vh.latestBindingTime=codeGenerationTime

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

<span id="page-66-4"></span>**[TPS\_ECUC\_02029] Subclasses of [EcucAbstractStringParamDef](#page-66-2)** d The subclasses of the class [EcucAbstractStringParamDef](#page-66-2) provide means to specify strings in the ECUC Value description. Additionally an optional [defaultValue](#page-66-3) can

<span id="page-66-1"></span>**[TPS\_ECUC\_02112] Variable default value in [EcucAbstractStringParamDef](#page-66-2)** d The attribute [defaultValue](#page-66-3) of [EcucAbstractStringParamDef](#page-66-2) and its subclasses is subject to variant handling. The value can be computed using the variant

<span id="page-66-5"></span>**[TPS\_ECUC\_06035] Regular expression** d The regular expression is provided ac-

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef,

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

*Subclasses* [EcucFunctionNameDef,](#page-68-1) [EcucLinkerSymbolDef,](#page-68-2) [EcucMultilineStringParamDef,](#page-67-1) [EcucStringParamDef](#page-67-2)

<span id="page-66-3"></span>defaultValue [VerbatimString](#page-292-0) 0..1 attr Default value of the string configuration parameter.

Expression RegularExpression 0..1 attr This represents the regular expression which shall be

**Table 2.21: EcucAbstractStringParamDef**

— AUTOSAR CONFIDENTIAL —

used to validate the string parameter value.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</ECUC-FLOAT-PARAM-DEF>**

<span id="page-66-0"></span>**2.3.5.4 String Parameter**

be provided.c*()*

regular

67 of 295

*Class* <<atpVariation>> **EcucStringParamDef**

*Note* Configuration parameter type for String.

**Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note* – – – – –

*Class* <<atpVariation>> **EcucMultilineStringParamDef** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

software and are not subject to configuration.c*()*

<span id="page-67-0"></span>**2.3.5.5 Linker Symbol Parameter**

characters:

68 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-66-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

<span id="page-67-2"></span><span id="page-67-1"></span>**Table 2.22: EcucStringParamDef**

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-66-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

**Table 2.23: EcucMultilineStringParamDef**

<span id="page-67-5"></span>**[TPS\_ECUC\_06006] [EcucLinkerSymbolDef](#page-68-2) properties** d When a parameter represents a linker symbol in the configured software the [EcucLinkerSymbolDef](#page-68-2) shall be used. The actual values of the symbol defined will be specified by the implementing

<span id="page-67-3"></span>**[TPS\_ECUC\_02030] Programming language identifier limitations** d The restriction on the [defaultValue](#page-66-3) and the value of a [EcucLinkerSymbolDef](#page-68-2) and its subclass are the common programming language identifier limitations: start with a letter or a special character (sc) followed by upper- and lower-case letters, digits and special

<span id="page-67-4"></span>**[TPS\_ECUC\_02031] Restriction on the length of [EcucLinkerSymbolDef](#page-68-2) values and defaultValue** d The restriction on the length of the default value and the value of

The [EcucLinkerSymbolDef](#page-68-2) in fact represents the C-compiler symbol which later is translated into a linker symbol. With this element the usage of the external declara-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The class [EcucLinkerSymbolDef](#page-68-2) does not introduce any additional attributes.

identifier := (letter | sc) ( letter | digit | sc )\*

where letter is [a-z] or [A-Z], sc is ( \_ | . | \$ | % ) and digit is [0-9].c*()*

a [EcucLinkerSymbolDef](#page-68-2) is set to 255 characters.c*()*

tion of symbols (e.g. variables, constants) is possible.

*[EcucParameterDef](#page-60-0)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Note* Configuration parameter type for multiline Strings (including "carriage return").

*[EcucParameterDef](#page-60-0)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Class* <<atpVariation>> **EcucLinkerSymbolDef**

variables and constants.

**Example 2.14**

**Example 2.15**

69 of 295

**<ECUC-FUNCTION-NAME-DEF>**

**<ECUC-LINKER-SYMBOL-DEF>**

**</ECUC-LINKER-SYMBOL-DEF>**

**<ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

**</ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

*Class* <<atpVariation>> **EcucFunctionNameDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-68-0"></span>**2.3.5.6 Function Name Parameter**

**<ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

**</ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Note* Configuration parameter type for Linker Symbol Names like those used to specify memory locations of

*[EcucParameterDef](#page-60-0)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-68-3"></span>ECUC Value description XML file extract is shown in example [2.34.](#page-127-1)

[FunctionNameDef](#page-68-1) does not introduce any additional attributes.c*()*

<span id="page-68-4"></span>ECUC Value description XML file extract is shown in example [2.35.](#page-128-3)

**<SHORT-NAME>**RtePimInitializationSymbol**</SHORT-NAME>**

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-66-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

<span id="page-68-2"></span>**Table 2.24: EcucLinkerSymbolDef**

Example [2.14](#page-68-3) shows the ECUC Parameter definition XML file. The corresponding

**<DEFAULT-VALUE>**MyPimInitValuesLightMaster**</DEFAULT-VALUE>**

<span id="page-68-5"></span>**[TPS\_ECUC\_02033] [EcucFunctionNameDef](#page-68-1) properties** d When a parameter represents a function name in the configured software the [EcucFunctionNameDef](#page-68-1) shall be used. With this feature functions (like callbacks) can be specified. The class [Ecuc-](#page-68-1)

*Note* Configuration parameter type for Function Names like those used to specify callback functions.

*[EcucParameterDef](#page-60-0)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-66-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

<span id="page-68-1"></span>**Table 2.25: EcucFunctionNameDef**

Example [2.15](#page-68-4) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-69-2"></span>This string needs to be one of the literals specified for this

enumeration parameter. This aggregation is optional if the

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

surrounding EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

**<SHORT-NAME>**EepJobEndNotification**</SHORT-NAME>**

**<DEFAULT-VALUE>**Eep\_JobEndNotification**</DEFAULT-VALUE>**

[a-zA-Z\_][a-zA-Z0-9\_]\* defined in the context of the [CIdentifier](#page-275-0).c*()*

<span id="page-69-5"></span>**[TPS\_ECUC\_06075] [EcucFunctionNameDef](#page-68-1) shall represent a valid C Identifier** dThe defaultValue and the value of a [EcucFunctionNameDef](#page-68-1) shall follow the pattern

**[TPS\_ECUC\_02034] [EcucEnumerationParamDef](#page-69-2) properties** d When the parameter can be one choice of several possibilities the [EcucEnumerationParamDef](#page-69-2) shall be used. It defines the parameter that will hold the actual value and may also define

The specification of variable default value for the enumeration is currently not sup-

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

defaultValue [Identifier](#page-281-3) 0..1 attr Default value of the enumeration configuration parameter.

**Table 2.26: EcucEnumerationParamDef**

**[TPS\_ECUC\_02035] Available choices of [EcucEnumerationParamDef](#page-69-2)s are de[f](#page-69-2)ined by aggregated [literal](#page-69-4)s** d To provide the available choices for the [EcucEnu-](#page-69-2)

— AUTOSAR CONFIDENTIAL —

enumeration.

\* aggr Aggregation on the literals used to define this

aggregation is mandatory. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

**<ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**</ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**<ECUC-FUNCTION-NAME-DEF-VARIANTS>**

**</ECUC-FUNCTION-NAME-DEF-VARIANTS>**

**</ECUC-FUNCTION-NAME-DEF>**

<span id="page-69-0"></span>**2.3.5.7 Enumeration Parameter**

*Class* **EcucEnumerationParamDef**

<span id="page-69-4"></span>literal [EcucEnumerationLiteral](#page-70-0) [Def](#page-70-0)

<span id="page-69-1"></span>**2.3.5.8 Enumeration Literal Definition**

ported.

70 of 295

the [defaultValue](#page-69-3) for the enumeration.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-69-3"></span>*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Note* Configuration parameter type for Enumeration. **Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note*

[merationParamDef](#page-69-2) the [EcucEnumerationLiteralDef](#page-70-0) is used. For each avail-

**[TPS\_ECUC\_02036] The shortName of an [EcucEnumerationLiteralDef](#page-70-0) is used to define the literal** d For the text used to define the [EcucEnumerationLit](#page-70-0)[eralDef](#page-70-0) no additional attribute is needed because the [shortName](#page-288-1) inherited from

**[TPS\_ECUC\_02054] Allowed literal strings** d For the allowed string in [shortName](#page-288-1) the restrictions apply as defined in the Generic Structure Template [\[6\]](#page-14-5), in the primitive

This basically restricts the [shortName](#page-288-1) to only containing the characters [a-zA-Z][a-zA-Z0-9\_] and have a maximum length of 128 characters. If a more human readable text shall be provided the [longName](#page-284-1) can be used which has much more freedom. This requires that configuration tools will show the optional [longName](#page-284-1) to the

The relationship between the [EcucEnumerationParamDef](#page-69-2) and the available [Ecu](#page-70-0)[cEnumerationLiteralDef](#page-70-0) is established using aggregations with the role name

**[TPS\_ECUC\_02131] Origin information in literal definitions** d Each [EcucEnu](#page-70-0)[merationLiteralDef](#page-70-0) has to provide information on its [origin](#page-51-5), which contains a string describing if the parameter is defined in the AUTOSAR standard ('AUTOSAR\_ECUC') or if the parameter is defined as a vendor specific parameter (e.g.

origin String <sup>1</sup> attr String specifying if this literal is an AUTOSAR

<span id="page-70-1"></span>ECUC Value description XML file extract is shown in example [2.36.](#page-128-4)

**Table 2.27: EcucEnumerationLiteralDef**

Example [2.16](#page-70-1) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

<span id="page-70-0"></span>0..1 aggr If it evaluates to true the literal definition shall be

shall be ignored.

processed as specified. Otherwise the literal definition

standardized literal or if the literal is vendor-specific.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

able choice there needs to be one [literal](#page-69-4) defined.c*()*

[Identifiable](#page-280-0) is used to define the [literal](#page-69-4)s.c*()*

users, see also requirement [\[TPS\\_ECUC\\_02088\]](#page-236-2).

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* Configuration parameter type for enumeration literals definition. *Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

**<SHORT-NAME>**RteGenerationMode**</SHORT-NAME>**

**<SHORT-NAME>**CompatibilityMode**</SHORT-NAME>**

**<ECUC-ENUMERATION-LITERAL-DEF>**

<span id="page-70-2"></span>[literal](#page-69-4) at the side of the [EcucEnumerationLiteralDef](#page-70-0).

[Identifier](#page-281-3).c*()*

'VendorXYZ\_v1.3').c*()*

ecucCond [EcucCondition](#page-102-0)

**Example 2.16**

**<LITERALS>**

71 of 295

*Class* **EcucEnumerationLiteralDef**

[Specification](#page-102-0)

**<ECUC-ENUMERATION-PARAM-DEF>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**</ECUC-ENUMERATION-PARAM-DEF>**

**</LITERALS>**

72 of 295

**</ECUC-ENUMERATION-LITERAL-DEF> <ECUC-ENUMERATION-LITERAL-DEF>**

**</ECUC-ENUMERATION-LITERAL-DEF>**

**<SHORT-NAME>**VendorMode**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Generate in Vendor Mode**</L-4>**

**<L-4 L=**"EN"**>**Generate in Compatibility Mode**</L-4>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-72-4"></span>**[TPS\_ECUC\_02118] [EcucAddInfoParamDef](#page-72-2) properties** d The parameter [Ecu](#page-72-2)[cAddInfoParamDef](#page-72-2) is used to specify the need for formated text in the ECU Configuration Value description. The specification of the details on formated text can be

*Note* Configuration Parameter Definition for the specification of formatted text in the ECU Configuration

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[EcucParameterDef](#page-60-0)*,

**Table 2.28: EcucAddInfoParamDef**

Example [2.17](#page-72-3) shows the ECUC Parameter definition XML file. The corresponding

There are five kinds of references available for the definition of configuration parame-

• Reference to other configuration containers within the ECU Configuration Value

• A choice in the referenced configuration container can be specified and the ECU Configuration Value description has the freedom (with restrictions) to choose to

• Entities outside the ECU Configuration Value description can be referenced when they have been specified in a different AUTOSAR Template (see section [2.3.6.3\)](#page-77-0).

• Entities outside the ECU Configuration Value description can be referenced using the instanceRef semantics defined in the Generic Structure Template [\[6\]](#page-14-5) (see

• Reference to a destination that is specified via destinationUri (see section

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

which target type the reference is pointing to (see section [2.3.6.2\)](#page-76-0).

found in the AUTOSAR Generic Structure Template [\[6\]](#page-14-5).c*()*

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-72-3"></span>ECUC Value description XML file extract is shown in example [2.40.](#page-130-1)

**<SHORT-NAME>**DiagnosticTesterMessage**</SHORT-NAME>**

<span id="page-72-1"></span>**2.3.6 References in Parameter Definition**

description (see section [2.3.6.1\)](#page-74-0).

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-72-2"></span>Parameter Description.

<span id="page-72-0"></span>**2.3.5.9 AddInfo**

**Example 2.17**

**<ECUC-ADD-INFO-PARAM-DEF>**

**</ECUC-ADD-INFO-PARAM-DEF>**

ters referring to other entities.

section [2.3.6.4\)](#page-78-0).

[2.3.6.6\)](#page-83-0).

73 of 295

*Class* **EcucAddInfoParamDef**

EcucForeignReferenceDef + destinationType: String

The metamodel of those references is shown in figure [2.11.](#page-73-0)

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue: Boolean [0..1]

EcucChoiceReferenceDef

«atpUriDef» +destination \*

+reference \*

«atpSplitable»

74 of 295

EcucParamConfContainerDef

«atpSplitable»

+subContainer \*

EcucReferenceDef

«atpUriDef»

«atpUriDef» +destinationUri 0..\*

**Figure 2.11: Class diagram for parameter references**

**[TPS\_ECUC\_02037] [EcucAbstractReferenceDef](#page-74-2) properties** d The abstract class [EcucAbstractReferenceDef](#page-74-2) is used to specify the common parts of all reference definitions. [EcucAbstractReferenceDef](#page-74-2) is an [Identifiable](#page-280-0) so it is mandatory to give each reference definition a name. Also [EcucAbstractReferenceDef](#page-74-2) is inheriting from [EcucDefinitionElement](#page-48-2) so for each reference definition it can be specified how many such references might be present in the same configuration con-

— AUTOSAR CONFIDENTIAL —

EcucDefinitionElement

+destination 1

EcucChoiceContainerDef

<span id="page-73-0"></span>+choice \* «atpSplitable»

tainer later in the ECU Configuration Value description.c*()*

EcucContainerDef + postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucInstanceReferenceDef + destinationContext: String + destinationType: String

EcucUriReferenceDef

«atpUriDef»

+destinationUri 1

+destinationUriDef 1..\*

EcucAbstractExternalReferenceDef

Identifiable EcucDestinationUriDef

ARElement AtpBlueprint AtpBlueprintable EcucDestinationUriDefSet

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucAbstractReferenceDef

AUTOSAR CP R19-11

EcucCommonAttributes

<span id="page-74-3"></span>reference is done using a Symbolic Name defined by the referenced container according to TPS\_ECUC\_02108.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Class EcucAbstractReferenceDef* (abstract)

<span id="page-74-2"></span>*[Referrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Class EcucAbstractInternalReferenceDef* (abstract)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0) Subclasses* [EcucChoiceReferenceDef,](#page-76-1) [EcucReferenceDef,](#page-75-0) [EcucUriReferenceDef](#page-83-1)

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Subclasses* [EcucForeignReferenceDef,](#page-77-1) [EcucInstanceReferenceDef](#page-79-0) *Attribute Type Mult. Kind Note* – – – – –

used.c*[\(RS\\_ECUC\\_00072,](#page-21-14) [SRS\\_BSW\\_00395\)](#page-22-13)*

Ecu Configuration Description).

*Attribute Type Mult. Kind Note*

*Class EcucAbstractExternalReferenceDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-74-5"></span>requires SymbolicName Value

<span id="page-74-0"></span>**2.3.6.1 Reference**

75 of 295

*Note* Common class to gather the attributes for the definition of references.

*Subclasses [EcucAbstractExternalReferenceDef](#page-74-3)*, *[EcucAbstractInternalReferenceDef](#page-74-4)*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

<span id="page-74-4"></span>**Table 2.29: EcucAbstractReferenceDef**

*Note* Common abstract class to gather attributes for internal references (where the destination is located in the

*Base ARObject*, *AtpDefinition*, *[EcucAbstractReferenceDef](#page-74-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

**Table 2.30: EcucAbstractInternalReferenceDef**

*Note* Common abstract class to gather attributes for external references (where the destination is not located in the ECU Configuration Description but in an another AUTOSAR Template). *Base ARObject*, *AtpDefinition*, *[EcucAbstractReferenceDef](#page-74-2)*, *[EcucCommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*,

**Table 2.31: EcucAbstractExternalReferenceDef**

<span id="page-74-1"></span>**[TPS\_ECUC\_02039] References between containers are established with the [EcucReferenceDef](#page-75-0)** d The [EcucReferenceDef](#page-75-0) is used to establish references from one [EcucParamConfContainerDef](#page-42-0) to one other specific [EcucParamConf-](#page-42-0)[ContainerDef](#page-42-0) or [EcucChoiceContainerDef](#page-44-1) within the same ECU Configuration Value description. For this purpose an object representing the reference has to be

**[TPS\_ECUC\_02038] Destination of [EcucReferenceDef](#page-75-0) and [EcucChoiceRefer](#page-76-1)[enceDef](#page-76-1)s is the [EcucContainerDef](#page-39-2)** d The [destination](#page-75-1) for the [EcucRefer-](#page-75-0)

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr If this attribute is set to true the implementation of the

[enceDef](#page-75-0) and the [EcucChoiceReferenceDef](#page-76-1) is both the [EcucContainerDef](#page-39-2). So it is not possible to reference to a specific [EcucParameterDef](#page-60-0), [EcucReferenceDef](#page-75-0)

The reason is that there is no use-case where a direct reference to a parameter would

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-74-4)*, *[EcucAbstractReferenceDef](#page-74-2)*, *[EcucCommon](#page-51-1) [Attributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-75-1"></span>destination [EcucContainerDef](#page-39-2) 1 ref Exactly one reference to a parameter container is allowed

<span id="page-75-0"></span>**Table 2.32: EcucReferenceDef**

The role name at the [EcucReferenceDef](#page-75-0) has to be [reference](#page-42-2) and the role name at the referenced container has to be [destination](#page-75-1) (see figure [2.12](#page-75-2) for an example).

> OsAppScheduleTableRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 2.12: Example of an object diagram for a reference**

In the example in figure [2.12](#page-75-2) the 'OsApplication' is defined to contain references to the 'OsScheduleTable'. The references are called 'OsAppScheduleTableRef' and there can be several such references in the actual ECU Configuration Value description document. For the multiplicity of references the multiplicity definition on the [EcucRef](#page-75-0)[erenceDef](#page-75-0) are relevant (in the example the [lowerMultiplicity](#page-49-1) is '0' and the [upperMultiplicity](#page-49-0) is '\*'). The multiplicity of the referenced container is not con-

In the ECU Configuration Parameter Definition XML file the [destination](#page-75-1) has to be identified unambiguously because the names of configuration parameters are not required to be unique throughout the whole ECU Configuration Parameter Definition. So there might be a parameter defined in the CAN-Driver with the same name as one parameter defined in the ADC-Driver. For this reason the containment hierarchy of the referenced configuration parameter has to be denoted in the definition XML file, as shown in example [2.18.](#page-75-3) In this example the referenced parameter will be found in the definition of the Os module directly in the AUTOSARParameterDefinition. The corresponding ECUC Value description XML file extract is shown in example [2.41.](#page-133-0)

**<SHORT-NAME>**OsAppScheduleTableRef**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

<span id="page-75-2"></span>+reference +destination

as destination.

**Stereotypes:** atpUriDef

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Note* Specify references within the ECU Configuration Description between parameter containers.

or [EcucModuleDef](#page-36-0).c*()*

*Class* **EcucReferenceDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

sidered for references.

<span id="page-75-3"></span>**Example 2.18**

76 of 295

**<ECUC-REFERENCE-DEF>**

be needed.

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Os/OsScheduleTable**</DESTINATION-REF>**

<span id="page-76-4"></span>**[TPS\_ECUC\_02040] [EcucChoiceReferenceDef](#page-76-1) properties** d With the [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) it is possible to define one reference where the destination is specified to be one of several possible kinds. To be able to define such a choice an object of the class [EcucChoiceReferenceDef](#page-76-1) has to be aggregated in a container with the role name [reference](#page-42-2) at the [EcucChoiceReferenceDef](#page-76-1) object. The [des](#page-76-2)[tination](#page-76-2)s of a [EcucChoiceReferenceDef](#page-76-1) may be [EcucParamConfContain-](#page-42-0)

*Note* Specify alternative references where in the ECU Configuration description only one of the specified

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-74-4)*, *[EcucAbstractReferenceDef](#page-74-2)*, *[EcucCommon](#page-51-1) [Attributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-76-2"></span>destination [EcucContainerDef](#page-39-2) \* ref All the possible parameter containers for the reference

**Table 2.33: EcucChoiceReferenceDef**

All the available choices are connected via associations with the role name [destina-](#page-76-2)

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PortPinMode: EcucChoiceReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference

AdcChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 2.13: Example of an object diagram for a choice reference**

In this example an actual instance of the 'PortPinMode' container can reference one [o](#page-76-1)f the three defined containers. Once again the multiplicity is defined by the [Ecuc-](#page-76-1)

— AUTOSAR CONFIDENTIAL —

+destination

<span id="page-76-3"></span>+destination +destination

are specified.

**Stereotypes:** atpUriDef

SpiCsDirect: EcucParamConfContainerDef

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</ECUC-REFERENCE-DEF>**

<span id="page-76-0"></span>**2.3.6.2 Choice Reference**

[erDef](#page-42-0) and [EcucChoiceContainerDef](#page-44-1).c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-76-1"></span>references will actually be used.

*Attribute Type Mult. Kind Note*

CanDrvCanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

77 of 295

[tion](#page-76-2) at the referenced object (see example in figure [2.13\)](#page-76-3).

*Class* **EcucChoiceReferenceDef**

[ChoiceReferenceDef](#page-76-1) (here the default '1' for lower and upper) and the multiplicities

Also the destination needs to be defined unambiguously in the ECU Configuration Parameter Definition XML file like shown in example [2.19.](#page-77-2) The corresponding ECUC

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

In the ECU Configuration Value description the actual choice will be taken and there

.

<span id="page-77-4"></span>**[TPS\_ECUC\_02041] [EcucForeignReferenceDef](#page-77-1) properties** d To be able to reference to descriptions of other AUTOSAR templates the parameter definition [EcucFor](#page-77-1)[eignReferenceDef](#page-77-1) is used. With the attribute [destinationType](#page-78-1) the type of the

*Note* Specify a reference to an XML description of an entity described in another AUTOSAR template. *Base ARObject*, *AtpDefinition*, *[EcucAbstractExternalReferenceDef](#page-74-3)*, *[EcucAbstractReferenceDef](#page-74-2)*, *[Ecuc](#page-51-1)*

*[CommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-77-1"></span>5

<span id="page-77-3"></span><sup>15</sup>The [EcucDefinitionElement](#page-48-2) is used to specify the possible occurrences of each reference later in the ECU Configuration Description. The [EcucChoiceReferenceDef](#page-76-1) specifies multiple possible destinations for one reference but later in the ECU Configuration Value description there can only be exactly one destination described. So the freedom of multiple destinations is only available on the definition of references, if several containers need to be referenced the [EcucDefinitionElement](#page-48-2)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

of the referenced containers are not relevant for choice references.

<span id="page-77-2"></span>Value description XML file extract is shown in example [2.42.](#page-134-2)

/Can/CanDrvCanController**</DESTINATION-REF>**

/Adc/AdcChannel**</DESTINATION-REF>**

/Spi/SpiCsDirect**</DESTINATION-REF>**

**Example 2.19**

**<ECUC-CHOICE-REFERENCE-DEF>**

**<DESTINATION-REFS>**

**</DESTINATION-REFS> </ECUC-CHOICE-REFERENCE-DEF>**

<span id="page-77-0"></span>**2.3.6.3 Foreign Reference**

**<SHORT-NAME>**PortPinMode**</SHORT-NAME>**

will be only one reference destination left[15](#page-77-3)

referenced entity has to be specified.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

has to be set to more than 1, even for the [EcucChoiceReferenceDef](#page-76-1).

*Class* **EcucForeignReferenceDef**

78 of 295

this reference is allowed to point to.

System template

CoreCommunication::Frame + frameLength: Integer [0..1]

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

FibexElement

4

<span id="page-78-1"></span>destinationType String <sup>1</sup> attr The type in the AUTOSAR Metamodel to which instance

**Table 2.34: EcucForeignReferenceDef**

**[TPS\_ECUC\_02042] Specification of the [destinationType](#page-78-1) in a [EcucForeign-](#page-77-1)[ReferenceDef](#page-77-1)** d Since the AUTOSAR Generic Structure Template [\[6\]](#page-14-5) requires the class names of all [Identifiable](#page-280-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name

<span id="page-78-5"></span>**[TPS\_ECUC\_06088] Specification of the [destinationType](#page-78-1) format in a [Ecuc-](#page-77-1)[ForeignReferenceDef](#page-77-1)** dThe string entered as [destinationType](#page-78-1) shall have the name of a M2 class defined in the metamodel [\[10\]](#page-14-9) under 'M2:: AUTOSAR Templates' as it is represented in the XML-Schema [\[11\]](#page-14-10) and the referenced class needs to be derived (directly or indirectly) from [Identifiable](#page-280-0). In the generated Parameter Defi-

of the referenced class in the [destinationType](#page-78-1), as shown in example [2.20.](#page-78-2)c*()*

SystemFrame: EcucForeignReferenceDef destinationType = FRAME

**Figure 2.14: Example of an object diagram for a foreign reference**

In the example in figure [2.14](#page-78-3) the reference is defined to be pointing to a description of a [Frame](#page-278-1). The [Frame](#page-278-1) is defined in the System Template metamodel [\[2\]](#page-14-1) and is derived from [Identifiable](#page-280-0). The corresponding ECUC Value description XML file extract is

**[TPS\_ECUC\_02060] [EcucInstanceReferenceDef](#page-79-0) properties** d To be able to reference to descriptions of other AUTOSAR templates with the instanceRef semantics[16](#page-78-4) the parameter definition [EcucInstanceReferenceDef](#page-79-0) is used. With the at-

<span id="page-78-4"></span><sup>16</sup>For a detailed description of the instanceRef concept please refer to the Generic Structure Tem-

— AUTOSAR CONFIDENTIAL —

nition XML file [\[8\]](#page-14-7) the XML-Schema name shall be used.c*()*

<span id="page-78-3"></span>+reference

*Class* **EcucForeignReferenceDef**

FrameMapping: EcucParamConfContainerDef

<span id="page-78-2"></span>shown in example [2.43.](#page-134-3)

**<ECUC-FOREIGN-REFERENCE-DEF>**

**</ECUC-FOREIGN-REFERENCE-DEF>**

<span id="page-78-0"></span>**2.3.6.4 Instance Reference**

**<SHORT-NAME>**SystemFrame**</SHORT-NAME>**

**<DESTINATION-TYPE>**FRAME**</DESTINATION-TYPE>**

**Example 2.20**

plate [\[6\]](#page-14-5)

79 of 295

tribute [destinationType](#page-79-1) the type of the referenced entity has to be specified. With the attribute [destinationContext](#page-79-2) the context expression has to be specified.c*()*

<span id="page-79-3"></span>**[TPS\_ECUC\_02082] Specification of the [destinationType](#page-79-1) in a [EcucIn](#page-79-0)[stanceReferenceDef](#page-79-0)** d The string entered as [destinationType](#page-79-1) shall have the name of a M2 class defined in the metamodel [\[10\]](#page-14-9) under 'M2::AUTOSAR Templates' as it is represented in the XML-Schema [\[11\]](#page-14-10) and the referenced class needs to be derived (directly or indirectly) from [Identifiable](#page-280-0). In the generated Parameter Defi-

<span id="page-79-4"></span>**[TPS\_ECUC\_02083] Specification of the [destinationContext](#page-79-2) in a [EcucIn](#page-79-0)[stanceReferenceDef](#page-79-0)** d The string entered as [destinationContext](#page-79-2) shall be an ordered list of M2 class names defined in the metamodel [\[10\]](#page-14-9) under 'M2::AUTOSAR Templates' as it is represented in the XML schema [\[11\]](#page-14-10) separated by the SPACE character. Additionally the '\*' character can be used to indicate none or multiple occurrence

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

*Note* Specify a reference to an XML description of an entity described in another AUTOSAR template using

<span id="page-79-2"></span>Context String <sup>1</sup> attr The context in the AUTOSAR Metamodel to which' this

destinationType String <sup>1</sup> attr The type in the AUTOSAR Metamodel to which' instance

**Table 2.35: EcucInstanceReferenceDef**

**[TPS\_ECUC\_02061] Specification of the destinationType in a EcucInstanceReferenceDef** d Since the AUTOSAR Generic Structure Template [\[6\]](#page-14-5) requires the class names of all [Identifiable](#page-280-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name of the ref-

— AUTOSAR CONFIDENTIAL —

erenced class in the [destinationType](#page-79-1), as shown in example [2.21.](#page-80-0)c*()*

<span id="page-79-1"></span>*[CommonAttributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

reference is allowed to point to.

this reference is allowed to point to.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Base ARObject*, *AtpDefinition*, *[EcucAbstractExternalReferenceDef](#page-74-3)*, *[EcucAbstractReferenceDef](#page-74-2)*, *[Ecuc](#page-51-1)*

nition XML file [\[8\]](#page-14-7) the XML-Schema name shall be used.c*()*

of the M2 class BEFORE the '\*' character.c*()*

*Class* **EcucInstanceReferenceDef**

DATA-PROTOTYPE\*

destination

80 of 295

Examples of [destinationContext](#page-79-2) expressions are:

SW-COMPONENT-PROTOTYPE R-PORT-PROTOTYPE

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-79-0"></span>the INSTANCE REFERENCE semantics.

RPortPrototype

requiredInterface

«isOfType»

ARElement AtpBlueprint AtpBlueprintable AtpType

1 {redefines atpType}

VariableDataPrototoypeRef: EcucInstanceReferenceDef

VariableDataPrototype

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

destinationContext = SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE

destinationType = VARIABLE-DATA-PROTOTYPE

SenderReceiverInterface AutosarDataPrototype

dataElement 1..\*

**Figure 2.15: Example of an object diagram for an instance reference**

In the example in figure [2.15](#page-80-1) the reference is defined to be pointing to a description of a 'VARIABLE-DATA-PROTOTYPE'. The 'VARIABLE-DATA-PROTOTYPE' is defined in the Software Component Template metamodel [\[12\]](#page-14-11) and is derived from [Identi](#page-280-0)[fiable](#page-280-0). Via the [destinationContext](#page-79-2) it is specified that each 'VARIABLE-DATA-PROTOTYPE' exists in the context of a 'PORT-PROTOTYPE', which itself is in the context of the 'SW-COMPONENT-PROTOTYPE'. The corresponding ECUC Value de-

— AUTOSAR CONFIDENTIAL —

Software Component Template

SwComponentType

port 0..\*

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype PortPrototype

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PRPortPrototype

«isOfType»

1

{redefines atpType}

providedRequiredInterface

PortInterface

AtpPrototype SwComponentPrototype

«isOfType»

type 1 {redefines atpType}

PPortPrototype

1 {redefines atpType}

«isOfType»

providedInterface

isService: Boolean

serviceKind: ServiceProviderEnum [0..1]

DataInterface

reference

<span id="page-80-1"></span>SenderReceiverMapping: EcucParamConfContainerDef

<span id="page-80-0"></span>scription XML file extract is shown in example [2.44.](#page-135-0)

**<SHORT-NAME>**VariableDataPrototypeRef**</SHORT-NAME>**

**Example 2.21**

81 of 295

**<ECUC-INSTANCE-REFERENCE-DEF>**

**<DESTINATION-CONTEXT>**SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE**</DESTINATION-**

Although the ECU Configuration Parameter Definition of the [EcucForeignRefer](#page-77-1)[enceDef](#page-77-1) and [EcucInstanceReferenceDef](#page-79-0) are similar there is a difference how those references are represented in the ECU Configuration Value description (see sec-

<span id="page-81-5"></span>**[TPS\_ECUC\_02146] Symbolic Name Reference properties** dAn [EcucAbstract-](#page-74-4)[InternalReferenceDef](#page-74-4) with the attribute [requiresSymbolicNameValue](#page-74-5) set to true is used to establish the relationship between the user of a symbolic name and the provider of a symbolic name. The object defining the [EcucAbstractInternal-](#page-74-4)[ReferenceDef](#page-74-4) is the user and the destination of the reference is the provider of the

<span id="page-81-6"></span>**[TPS\_ECUC\_02063] Parameters with [symbolicNameValue](#page-60-1) = true** d If the attribute [symbolicNameValue](#page-60-1) of a configuration parameter (see [\[TPS\\_ECUC\\_02014\]](#page-58-1)) is set to true this configuration parameter contributes to the value of the symbolic name. Only one configuration parameter within a container may have the attribute [symbol-](#page-60-1)

If the attribute [symbolicNameValue](#page-60-1) is not present it shall be assumed to be set to

**[constr\_5520] [valueConfigClass](#page-52-2) attribute of [symbolicNameValue](#page-60-1) parameters** dThe values of [EcucParameterDef](#page-60-0)s with [symbolicNameValue](#page-60-1) attribute set to true shall have their [valueConfigClass](#page-52-2).[configClass](#page-54-0) set to [PreCompile](#page-55-2) for all

<span id="page-81-3"></span>**[constr\_5521] [multiplicityConfigClass](#page-51-3) attribute of [symbolicNameValue](#page-60-1) parameters** dThe values of [EcucParameterDef](#page-60-0)s with [symbolicNameValue](#page-60-1) attribute set to true shall have their [multiplicityConfigClass](#page-51-3).[configClass](#page-54-0) set

<span id="page-81-1"></span>**[constr\_5512] [postBuildVariantValue](#page-51-2) attribute of [symbolicNameValue](#page-60-1) parameters** dThe values of [EcucParameterDef](#page-60-0)s with [symbolicNameValue](#page-60-1) attribute

<span id="page-81-4"></span>**[constr\_5522] [postBuildVariantMultiplicity](#page-51-0) attribute of [symbolic-](#page-60-1)[NameValue](#page-60-1) parameters** dThe values of [EcucParameterDef](#page-60-0)s with [symbolic-](#page-60-1)[NameValue](#page-60-1) attribute set to true shall have their [postBuildVariantMultiplic-](#page-51-0)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

to [PreCompile](#page-55-2) for all [multiplicityConfigClass](#page-51-3).[configVariant](#page-54-1)s.c*()*

set to true shall have their [postBuildVariantValue](#page-51-2) set to false.c*()*

**<DESTINATION-TYPE>**VARIABLE-DATA-PROTOTYPE**</DESTINATION-TYPE>**

**CONTEXT>**

tion [2.4.5\)](#page-130-0).

symbolic name.c*()*

[ity](#page-51-0) set to false.c*()*

82 of 295

<span id="page-81-2"></span>false.

[icNameValue](#page-60-1) set to true.c*()*

[valueConfigClass](#page-52-2).[configVariant](#page-54-1)s.c*()*

**</ECUC-INSTANCE-REFERENCE-DEF>**

<span id="page-81-0"></span>**2.3.6.5 Symbolic Name Reference**

CORTST\_E\_CORE\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> DemEventId: EcucIntegerParamDef max = 65535 min = 1

+parameter

symbolicNameValue = true

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

In the example definition shown in figure [2.16](#page-82-0) the CorTst module can contain a CorTstDemEventParameterRefs. Those errors need to be defined in the Dem module. And only the Dem module is able to define actual numbers associated with these errors when all errors have been specified and collected in the Dem module. Those associated values can be stored in the DemEventId parameter which belongs to each

For an example how this is used in the ECU Configuration Value description refer to section [2.4.5.2.](#page-136-0) The corresponding ECUC Value description XML file extract is shown

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

**<REQUIRES-SYMBOLIC-NAME-VALUE>**true**</REQUIRES-SYMBOLIC-NAME-VALUE> <DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Dem/DemEventParameter**</DESTINATION-REF>**

— AUTOSAR CONFIDENTIAL —

+reference

+destination

**Figure 2.16: Example of an object diagram for a Symbolic Name Reference**

CorTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**<SHORT-NAME>**CorTstDemEventParameterRefs**</SHORT-NAME>**

**<SHORT-NAME>**CORTST\_E\_CORE\_FAILURE**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**DemEventParameter**</SHORT-NAME>**

DemEventParameter.

CorTst: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

Dem: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-82-0"></span>DemConfigSet: EcucParamConfContainerDef

**<SHORT-NAME>**CorTst**</SHORT-NAME>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**<SHORT-NAME>**Dem**</SHORT-NAME>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

in example [2.45.](#page-136-1)

<span id="page-82-1"></span>**Example 2.22**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

83 of 295

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**DemEventId**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY> <SYMBOLIC-NAME-VALUE>**true**</SYMBOLIC-NAME-VALUE>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<PARAMETERS>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

<span id="page-83-0"></span>**2.3.6.6 Uri Reference**

*Class* **EcucUriReferenceDef**

84 of 295

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

<span id="page-83-3"></span>**[TPS\_ECUC\_06078] [EcucUriReferenceDef](#page-83-1) properties** dWith the [EcucUriRef](#page-83-1)[erenceDef](#page-83-1) it is possible to define one reference where the destination is specified via a [destinationUri](#page-40-3). Any [EcucContainerDef](#page-39-2) with an identical [destinationUri](#page-40-3) defines a valid reference target. The destination of an [EcucUriReferenceDef](#page-83-1) may

Please note that an [EcucContainerDef](#page-39-2) can define several [destinationUri](#page-40-3)s and therefore be applicable for several [EcucUriReferenceDef](#page-83-1)s. With the [EcucUriRef](#page-83-1)[erenceDef](#page-83-1) it is possible to define a reference to containers in different modules inde-

*Note* Definition of reference with a destination that is specified via a destinationUri. With such a reference it is

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-74-4)*, *[EcucAbstractReferenceDef](#page-74-2)*, *[EcucCommon](#page-51-1) [Attributes](#page-51-1)*, *[EcucDefinitionElement](#page-48-2)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

**Table 2.36: EcucUriReferenceDef**

— AUTOSAR CONFIDENTIAL —

<span id="page-83-2"></span>destinationUri [EcucDestinationUriDef](#page-84-0) 1 ref Any EcucContainerDef with a destinationUri that is

<span id="page-83-1"></span>possible to define a reference to a EcucContainerDef in a different module independent from the

defines a valid target. **Stereotypes:** atpUriDef

identical to the destinationUri that is referenced here

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

be a [EcucParamConfContainerDef](#page-42-0) or a [EcucChoiceContainerDef](#page-44-1).c*()*

pendent from the concrete definition of the target container.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

concrete definition of the target container.

*Class* **EcucDestinationUriDefSet**

*Class* **EcucDestinationUriDef**

[Policy](#page-85-0)

destinationUri

destinationUri Policy

Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* This class represents a list of EcucDestinationUriDefs.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

EcucDestinationUriPolicy + destinationUriNestingContract: EcucDestinationUriNestingContractEnum

+destinationUri 0..\*

[EcucDestinationUri](#page-85-0)

Identifiable

1 +destinationUriPolicy

EcucDestinationUriDef

«enumeration» EcucDestinationUriNestingContractEnum

 targetContainer leafOfTargetContainer vertexOfTargetContainer

85 of 295

*Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

[reference](#page-85-3)s the referenced [EcucContainerDef](#page-39-2) shall own.

*[Referrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0)*

<span id="page-84-1"></span>**Tags:**atp.recommendedPackage=EcucDestinationUriDefSets

*Base [ARElement](#page-271-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[Multilanguage](#page-284-0)*

<span id="page-84-0"></span>**Table 2.37: EcucDestinationUriDefSet**

**Table 2.38: EcucDestinationUriDef**

In order to define the expected content of the referenced [EcucContainerDef](#page-39-2) the [EcucDestinationUriPolicy](#page-85-0) qualifies which [container](#page-85-1)s, [parameter](#page-85-2)s and / or

«atpUriDef»

**Figure 2.17: EcucDestinationUriDef details**

— AUTOSAR CONFIDENTIAL —

*Note* Description of an EcucDestinationUriDef that is used as target of EcucUriReferenceDefs.

[EcucDestinationUriDef](#page-84-0) 1..\* aggr This is one particular EcucDestinationUriDef.

1 aggr Description of the targeted EcucContainerDef.

+reference 0..\*

+container 0..\*

+parameter 0..\* AUTOSAR CP R19-11

EcucDefinitionElement

EcucContainerDef + postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucCommonAttributes EcucParameterDef + symbolicNameValue: Boolean + withAuto: Boolean [0..1] EcucCommonAttributes EcucAbstractReferenceDef

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-85-0"></span>destinationUriNestingPolicy is set to targetContainer. In all other cases the subContainers of the target container

*Class* **EcucDestinationUriPolicy**

*Base ARObject*

destinationUri NestingContract

<span id="page-85-7"></span>leafOfTarget Container

<span id="page-85-8"></span>vertexOfTarget Container

86 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-85-5"></span>[EcucDestinationUri](#page-85-4) [NestingContractEnum](#page-85-4)

*Enumeration* **EcucDestinationUriNestingContractEnum**

DestinationUriPolicy.

[tinationUriPolicy](#page-85-0) can qualify either

[EcucContainerDef](#page-39-2)

• the referenced [EcucContainerDef](#page-39-2)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

directly owned by the target container. **Tags:**atp.EnumerationLiteralIndex=0

<span id="page-85-6"></span>**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

<span id="page-85-3"></span>reference [EcucAbstractReference](#page-74-2) [Def](#page-74-2)

*Literal Description*

*Note* The EcucDestinationUriPolicy describes the EcucContainerDef that will be targeted by EcucUriReference Defs. The type of the description is dependent of the destinationUriNestingContract attribute.

<span id="page-85-2"></span>parameter [EcucParameterDef](#page-60-0) \* aggr Description of parameters that are contained in the target

**Table 2.39: EcucDestinationUriPolicy**

*Note* EcucDestinationUriNestingContractEnum is used to determine what is qualified by the Ecuc

container which can be defined in arbitrary nested subContainer structure.

**Table 2.40: EcucDestinationUriNestingContractEnum**

<span id="page-85-9"></span>**[constr\_3119] Necessary content of [EcucDestinationUriDef](#page-84-0)s that are referenced by an [EcucContainerDef](#page-39-2)** dThe [EcucDestinationUriDef](#page-84-0) that is referenced by the [EcucContainerDef](#page-39-2) in the role [destinationUri](#page-40-3) shall define at least the analogous set of [container](#page-85-1)s, [parameter](#page-85-2)s and [reference](#page-85-3)s defined by the [EcucDestinationUriPolicy](#page-85-0) of the [EcucDestinationUriDef](#page-84-0) that is referenced

Dependent from the attribute [destinationUriNestingContract](#page-85-5) the [EcucDes-](#page-85-0)

• [container](#page-85-1)s, [parameter](#page-85-2)s and [reference](#page-85-3)s being leafs of the referenced

• [container](#page-85-1)s, [parameter](#page-85-2)s and [reference](#page-85-3)s defined in an arbitrary nested sub-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

targetContainer EcucDestinationUriPolicy describes the target container of EcucUriReferenceDef.

by the [EcucUriReferenceDef](#page-83-1) that targets the [EcucContainerDef](#page-39-2).c*()*

Container structure below the referenced [EcucContainerDef](#page-39-2)

are defined here.

container.

<span id="page-85-4"></span>container.

EcucDestinationUriPolicy describes elements (subContainers, Parameters, References) that are

EcucDestinationUriPolicy describes elements (subContainers, Parameters, References) of the target

1 attr This attribute defines how the referenced target Ecuc ContainerDef is described.

\* aggr Description of references that are contained in the target

<span id="page-85-1"></span>container [EcucContainerDef](#page-39-2) \* aggr Description of the targetContainer in case that the

<span id="page-86-0"></span>**[TPS\_ECUC\_06079] [destinationUriNestingContract](#page-85-5) is set to [targetCon](#page-85-6)[tainer](#page-85-6)** dWhen the [destinationUriNestingContract](#page-85-5) is set to [targetCon](#page-85-6)[tainer](#page-85-6) the [EcucContainerDef](#page-39-2) in the role [container](#page-85-1) qualifies as the target container of [EcucUriReferenceDef](#page-83-1). The according [EcucContainerDef](#page-39-2) shall have the identical [shortName](#page-288-1) and at least the defined subContainers, references and pa-

<span id="page-86-3"></span>**[constr\_3120] Applicable attributes when [destinationUriNestingContract](#page-85-5) is set to [targetContainer](#page-85-6)** dIf the [destinationUriNestingContract](#page-85-5) is set to [targetContainer](#page-85-6) the attributes [parameter](#page-85-2) and [reference](#page-85-3) shall not exist.c*()*

<span id="page-86-1"></span>**[TPS\_ECUC\_06080] [destinationUriNestingContract](#page-85-5) is set to [leafOfTar](#page-85-7)[getContainer](#page-85-7)** dWhen the [destinationUriNestingContract](#page-85-5) is set to [leafOf-](#page-85-7)[TargetContainer](#page-85-7) the attributes [container](#page-85-1)s, [parameter](#page-85-2)s and [reference](#page-85-3)s qualify directly owned elements of the target container. In this case the according [Ecuc-](#page-39-2)[ContainerDef](#page-39-2) shall have at least the defined subContainers, references and param-

This is in particular useful to define parameters or references owned by the target container without further specification of the target container (e.g. type of container or

<span id="page-86-2"></span>**[TPS\_ECUC\_06081] [destinationUriNestingContract](#page-85-5) is set to [vertexOf-](#page-85-8)[TargetContainer](#page-85-8)** dWhen the [destinationUriNestingContract](#page-85-5) is set to [ver](#page-85-8)[texOfTargetContainer](#page-85-8) the attributes [container](#page-85-1)s, [parameter](#page-85-2)s and [refer](#page-85-3)[ence](#page-85-3)s qualify elements of the target container which can be defined in arbitrary nested subContainer structure. In this case the according [EcucContainerDef](#page-39-2) or any sub-Container shall have at least the defined subContainers, references and parameters

The following example shows the definition of the destinationUri "/Example/UriSetA/Uri1". The [EcucDestinationUriPolicy](#page-85-0) qualifies the targetContainer with the shortName "UriReferableContainer" and one parameter "InterestingParam1" of type [EcucIntegerParamDef](#page-63-0). The module "UriTarget" defines a fitting container and the

**<SHORT-NAME>**UriReferableContainer**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<DESTINATION-URI-REF DEST=**"ECUC-DESTINATION-URI-DEF"**>**/ Example/UriSetA/Uri1**</DESTINATION-URI-REF>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

rameters with the given attributes (e.g [shortName](#page-288-1), range and multiplicity).c*()*

eters with the given attributes (e.g shortName, range and multiplicity).c*()*

with the given attributes (e.g shortName, range and multiplicity).c*()*

module "UriRef" defines an according [EcucUriReferenceDef](#page-83-1).

**<SHORT-NAME>**EcucModuleDefs**</SHORT-NAME>**

**<DESTINATION-URI-REFS>**

**</DESTINATION-URI-REFS>**

**<PARAMETERS>**

**<SHORT-NAME>**UriTarget**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

shortName)

**Example 2.23**

87 of 295

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MAX>**255**</MAX> <MIN>**1**</MIN>**

**<SHORT-NAME>**UriRef**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-URI-REFERENCE-DEF>**

**</ECUC-URI-REFERENCE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**EcucDestinationUriDefSet**</SHORT-NAME>**

**<SHORT-NAME>**Container1**</SHORT-NAME>**

**<SHORT-NAME>**UriRef\_Uri1**</SHORT-NAME>**

**<DESTINATION-URI-REF DEST=**"ECUC-DESTINATION-URI-DEF"**>** /Example/UriSetA/Uri1**</DESTINATION-URI-REF>**

**<SHORT-NAME>**UriReferableContainer**</SHORT-NAME>**

**<DESTINATION-URI-NESTING-CONTRACT>**TARGET-CONTAINER**</**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<SHORT-NAME>**InterestingParam1**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</PARAMETERS>**

**<REFERENCES>**

**</REFERENCES>**

**<ECUC-DESTINATION-URI-DEF-SET>**

**<DESTINATION-URI-DEFS>**

**<CONTAINERS>**

**<SHORT-NAME>**UriSetA**</SHORT-NAME>**

**<PARAMETERS>**

**</PARAMETERS>**

**</DESTINATION-URI-POLICY> </ECUC-DESTINATION-URI-DEF>**

**</CONTAINERS>**

**</DESTINATION-URI-DEFS>**

**<SHORT-NAME>**Uri1**</SHORT-NAME> <DESTINATION-URI-POLICY>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

— AUTOSAR CONFIDENTIAL —

**DESTINATION-URI-NESTING-CONTRACT>**

**<MAX>**255**</MAX> <MIN>**1**</MIN>**

**<ECUC-DESTINATION-URI-DEF>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

88 of 295

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**InterestingParam1**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</ECUC-DESTINATION-URI-DEF-SET>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

89 of 295

FormulaExpression

EcucDefinitionElement

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+ scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

MlFormula

Paginateable

Identifiable

«atpMixedString» EcucParameterDerivationFormula

EcucQueryExpression AtpDefinition

+informalFormula

+calculationFormula

0..1

0..1

0..1

0..1

• elements (attributes/classes) defined in other AUTOSAR templates such as System template

«atpUriDef» +configElementDefGlobal

<span id="page-89-2"></span><span id="page-89-1"></span>«atpUriDef» +configElementDefLocal

**Figure 2.18: Definition of Derived Parameters**

5

— AUTOSAR CONFIDENTIAL —

+ecucQueryString 0..1 {subsets atpStringReference}

+ecucQuery 0..1 {subsets atpReference}

<span id="page-89-0"></span>**2.3.7 Derived Parameter Specification**

tion parameters are called Derived Configuration Parameters.

EcucParamConfContainerDef

EcucParameterDef

+parameter \* «atpSplitable»

EcucDerivationSpecification

+derivation 0..1

«atpMixedString»

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

• other parameter values

and SW component template

*Note* Allows to define configuration items that are calculated based on the value of

EcucQuery

+ecucQuery 0..\*

+ecucQueryExpression 1

*Class* **EcucDerivationSpecification**

90 of 295

Identifiable

+ symbolicNameValue: Boolean + withAuto: Boolean [0..1]

EcucContainerDef

EcucCommonAttributes

The parameter definitions introduced in the previous sections are meant to define configuration parameter types regardless how the actual values will be captured. But since the ECU Configuration is dependent on lots of other input information many values for the configuration of the BSW and the RTE can be taken over or calculated from other values already available in the description (e.g. the System Extract or the Software-Component description) or other sections of the ECU Configuration. Such configura-

0..1 aggr Definition of the formula used to calculate the value of the

value of the configuration element.

configuration element.

4

informalFormula [MlFormula](#page-283-5) 0..1 aggr Informal description of the derivation used to calculate the

**Table 2.41: EcucDerivationSpecification**

<span id="page-90-3"></span>**[TPS\_ECUC\_02047] Derivation of parameter values** d For each [EcucParameter-](#page-60-0)[Def](#page-60-0) it can be specified how the parameter value will be computed. This is captured in

<span id="page-90-5"></span>**[TPS\_ECUC\_02129] Informal description of the derivation** d For all [EcucParame](#page-60-0)[terDef](#page-60-0) types an informal description of the derivation can be specified in the element

<span id="page-90-4"></span>**[TPS\_ECUC\_02128] Formal description of the derivation** d For the [EcucParame-](#page-60-0)

a formal [calculationFormula](#page-90-2) can be specified in the element [EcucParameter-](#page-91-0)

Note: The application of the formal calculation formula to the above mentioned types

A derivation of a Configuration Parameter value can be specified by an informal Calculation Formula or by a formal language that can be used to specify the computational rules (see figure [2.18\)](#page-89-2). The formal language is defined in the Generic Structure Template [\[6\]](#page-14-5). With this formal language it is possible to express dependencies between parameters and e.g. to calculate a value of one parameter based on other parameter

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

is due to the fact that the result of the calculation formula is numerical.

ecucQuery [EcucQuery](#page-91-1) \* aggr Query to the ECU Configuration Description.

*Class* **EcucDerivationSpecification**

<span id="page-90-1"></span>[EcucParameter](#page-91-0) [DerivationFormula](#page-91-0)

*Attribute Type Mult. Kind Note*

the element [EcucDerivationSpecification](#page-89-1).c*()*

<span id="page-90-0"></span>**2.3.7.1 Derived Parameter Calculation Formula**

*Base ARObject*

[informalFormula](#page-90-1).c*()*

• [EcucBooleanParamDef](#page-61-2)

• [EcucIntegerParamDef](#page-63-0)

• [EcucFloatParamDef](#page-65-0)

[DerivationFormula](#page-91-0).c*()*

[terDef](#page-60-0) types

values.

91 of 295

<span id="page-90-2"></span>calculation Formula

*Class* <<atpMixedString>> **EcucParameterDerivationFormula** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

be defined within an [EcucQueryExpression](#page-91-2).

*Note* Defines a query to the ECUC Description.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **EcucQueryExpression**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-91-3"></span><sup>17</sup>[configElementDefLocal](#page-92-0), [configElementDefGlobal](#page-92-1)

*Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Class* **EcucQuery**

*Base ARObject*

ecucQuery Expression

92 of 295

some programming language syntax and semantics interpreted.

Autosar Templates.

*Base ARObject*, *FormulaExpression*

ecucQuery String

*Note* This formula is intended to specify how an ecu parameter can be derived from other information in the

ecucQuery [EcucQuery](#page-91-1) 0..1 ref This is one particular EcucQuery used in the calculation

**Table 2.42: EcucParameterDerivationFormula**

The informal Calculation Formula ([MlFormula](#page-283-5)) can be used for the same purpose. But here, the rules how the derived values are computed are not defined. Different representations can be used to specify such an informal computational rule. More details can be found in MSRSW. Although the [MlFormula](#page-283-5) is informal there can be

To derive Configuration Parameter values with the formal calculation formula one or several [EcucQuery](#page-91-1)s can be defined. An [EcucQuery](#page-91-1) is [Identifiable](#page-280-0) and aggregates one [EcucQueryExpression](#page-91-2). The [EcucQueryExpression](#page-91-2) defines a query to the ECU Configuration Value description and outputs the result as a numerical value. Four functions are currently supported by the [EcucQueryExpression](#page-91-2): *count*, *value*, *deref* and *refvalue*. Due the atpMixedString nature of the [EcucQueryExpres](#page-91-2)[sion](#page-91-2) several function keywords mixed with several local and global references[17](#page-91-3) can

<span id="page-91-1"></span>[EcucQueryExpression](#page-91-2) 1 aggr This is the EcucQuery used in the calculation formula or

**Table 2.43: EcucQuery**

*Note* Defines a query expression to the ECUC Description and output the result as an numerical value. Due to the "mixedString" nature of the formula there can be several EcuQueryExpressions used.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-91-2"></span>the condition formula.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-91-0"></span>formula.

[EcucQuery](#page-91-1) 0..1 ref This indicates that the referenced query shall return a string.

Element that is used to find an element in the Ecuc Description. In order to find the right element in the Ecuc Description a search is necessary. If the complete Ecuc Description needs to be searched this global reference shall be used. Due to the "mixedString" nature of the EcucQueryExpression several references to Ecuc DefintionElements can be used in one EcucQuery

Element that is used to find an element in the Ecuc Description. In order to find the right element in the Ecuc Description a search is necessary. If the search is executed inside of the same module that contains the EcucQuery this local reference shall be used. Due to the "mixedString" nature of the EcucQueryExpression several references to EcucDefintionElements can be used in one

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

4

[EcucDefinitionElement](#page-48-2) 0..1 ref The EcucQueryExpression points to an EcucDefinition

Expression.

[EcucDefinitionElement](#page-48-2) 0..1 ref The EcucQueryExpression points to an EcucDefinition

**Table 2.44: EcucQueryExpression**

<span id="page-92-6"></span>**[constr\_5505] Configuration class of the elements of the [EcucQueryExpression](#page-91-2)** dThe elements of the [EcucQueryExpression](#page-91-2) involved in one calculation formula shall have lower or equal configuration class (where [PreCompile](#page-55-2) configuration class is considered to be the lowest and [PostBuild](#page-55-4) the highest) with respect to the context element in which the calculation is performed (e.g. a [Link](#page-55-3) configuration parameter

<span id="page-92-2"></span>**[TPS\_ECUC\_06018] Input and Output of the** *refvalue* **function** dThe *refvalue* function is provided with a [EcucDefinitionElement](#page-48-2) and delivers a set of elements from the ECU Configuration Value description which share the definition role of the pro-

<span id="page-92-3"></span>**[TPS\_ECUC\_06019] Output of the refvalue function if the EcucDefinitionElement points to a not existing element in the ECU Configuration Parameter Definition** dThe *refvalue* function shall result in an error if the [EcucDefinitionElement](#page-48-2) points

**[TPS\_ECUC\_06020] Output of the refvalue function if no element in the ECU Configuration Value description is found** dThe *refvalue* function shall return an empty set if the [EcucDefinitionElement](#page-48-2) points to an existing element in the ECU Configuration Parameter Definition but no element in the ECU Configuration Value description

<span id="page-92-5"></span>**[TPS\_ECUC\_06021] Input and Output of the** *deref* **function** dThe *deref* function

1. result of another *deref* function or *refvalue* function, which is an element set

— AUTOSAR CONFIDENTIAL —

can not calculate its value based on a [PostBuild](#page-55-4) parameters value).c*()*

<span id="page-92-4"></span>to a not existing element in the ECU Configuration Parameter Definition.c*()*

**Stereotypes:** atpUriDef

EcucQueryExpression. **Stereotypes:** atpUriDef

*Class* <<atpMixedString>> **EcucQueryExpression** *Attribute Type Mult. Kind Note*

vided [EcucDefinitionElement](#page-48-2).c*()*

2. reference to a member of the first parameter

has been found.c*()*

takes two parameters

93 of 295

<span id="page-92-1"></span>configElement DefGlobal

<span id="page-92-0"></span>configElement DefLocal

and returns the member of the first parameter that is denoted by the second parame-

**[TPS\_ECUC\_06022] Output of the** *deref* **function in case the first input parameter is a reference** dIn case the member of the first parameter is a reference the *deref*

<span id="page-93-3"></span>**[TPS\_ECUC\_06023] Cases where the** *deref* **function reports an error** dThe *deref*

• second parameter points to a not existing element in the ECU Configuration Pa-

<span id="page-93-4"></span>**[TPS\_ECUC\_06024] Input of the** *value* **function** dThe *value* function takes the result

<span id="page-93-5"></span>**[TPS\_ECUC\_06025] Output of the** *value* **function** dThe *value* function returns the

<span id="page-93-6"></span>**[TPS\_ECUC\_06026] Cases where the** *value* **function reports an error** dThe *value*

• the parameter's single element does not have a value (e.g. is a container)

result of a *deref* function or *refvalue* function, which is an element set.c*()*

<span id="page-93-7"></span>**[TPS\_ECUC\_06057] Input of the** *strValue* **function** dThe *strValue* function takes the

<span id="page-93-8"></span>**[TPS\_ECUC\_06058] Output of the** *strValue* **function** dThe *strValue* function returns

<span id="page-93-9"></span>**[TPS\_ECUC\_06059] Cases where the** *strValue* **function reports an error** dThe *str-*

<span id="page-93-0"></span><sup>18</sup>The *deref* function shall only be applied to element sets which are guaranteed to contain only up to

<span id="page-93-1"></span><sup>19</sup>The *value* function shall only be applied to element sets which are guaranteed to contain only up to

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

function returns the referenced element as a set.c*()*

• the first parameter is a set with more than 1 elements[18](#page-93-0)

of a *deref* function or *refvalue* function, which is an element set.c*()*

rameter Definition or to the AUTOSAR Schema.

• the parameter is a set with more than 1 elements[19](#page-93-1)

• the first parameter contains one element which is a value (e.g. 5)

function shall result in an error if

• the first parameter is an empty set

parameter's value as numerical value.c*()*

• the parameter is an empty set

function shall result in an error if

the parameter's value as string.c*()*

*Value* function shall result in an error if

• the parameter is an empty set

<span id="page-93-2"></span>ter.c*()*

c*()*

c*()*

1 element.

1 element.

94 of 295

• the parameter is a set with more than 1 elements[20](#page-94-0)

c*()*

c*()*

c*()*

to 1 element.

95 of 295

position argument.c*()*

criteria defined in section xxxc*()*

<span id="page-94-8"></span>based position argument.c*()*

defined in section x.x.x.c*()*

*ueAt* function function shall result in an error if

• the position is larger than the count-1

*strValueAt* function function shall result in an error if

• the parameter is a set with more than 1 elements

of the *deref* or *refvalue* function as input parameter.c*()*

<span id="page-94-3"></span>number of elements in the input parameter set.c*()*

• the parameter is an empty set

• the position is larger than the count-1

• the parameter is a set with more than 1 elements

• the parameter is an empty set

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-94-4"></span>**[TPS\_ECUC\_06060] Input of the** *valueAt* **function** dThe *valueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a zero-based

<span id="page-94-5"></span>**[TPS\_ECUC\_06061] Output of the** *valueAt* **function** dThe *valueAt* function returns the value of the parameter as numerical value at the position according to the sorting

<span id="page-94-6"></span>**[TPS\_ECUC\_06062] Cases where the** *valueAt* **function reports an error** dThe *val-*

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-94-7"></span>**[TPS\_ECUC\_06063] Input of the** *strValueAt* **function** dThe *strValueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a zero-

**[TPS\_ECUC\_06064] Output of the** *strValueAt* **function** dThe *strValueAt* function returns the value of the parameter as string at the position according to the sorting criteria

<span id="page-94-9"></span>**[TPS\_ECUC\_06065] Cases where the** *strValueAt* **function reports an error** dThe

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-94-1"></span>**[TPS\_ECUC\_06027] Input of the** *count* **function** dThe *count* function gets the result

<span id="page-94-2"></span>**[TPS\_ECUC\_06028] Output of the** *count* **function** dThe *count* function returns the

<span id="page-94-0"></span><sup>20</sup>The *strValue* function shall only be applied to element sets which are guaranteed to contain only up

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**[TPS\_ECUC\_06029] Output of the** *count* **function in case the input parameter set**

In order to find the referenced element in the ECUC Value description the reference to the [EcucDefinitionElement](#page-48-2) needs to be traced. If the complete ECUC Value description needs to be searched a global reference ([configElementDefGlobal](#page-92-1)) shall be used. If the search is executed inside of the same module a local reference [\(](#page-92-0)

ecuQueryExpr : (valueExpr|stringValueExpr|valueAtExpr|stringValueAtExpr|countExpr);

stringValueAtExpr : 'strValueAt('(derefExpr | refValueExpr) ',' index ')'

refString '</CONFIG-ELEMENT-DEF-LOCAL-REF>';

refString '</CONFIG-ELEMENT-DEF-GLOBAL-REF>';

Figure [2.19](#page-96-0) shows a COM Gateway example where the CheckConsistency boolean parameter is calculated. This parameter checks the length of the Source Signal and compares it with the length of the Destination Signal. If the length of both signals is equal this parameter is set to true, otherwise to false. An XML extract from an ECUC

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**is empty** dThe *count* function returns zero if the input parameter set is empty.c*()*

The following section shows the [EcucQueryExpression](#page-91-2) syntax:

stringValueExpr : 'strValue('(derefExpr | refValueExpr) ')'; valueAtExpr : 'valueAt('(derefExpr | refValueExpr) ',' index ')'

derefExpr : 'deref('(derefExpr| refValueExpr) ',' refString ')';

globalRef : '<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST="' NCName\* '">'

localRef : '<CONFIG-ELEMENT-DEF-LOCAL-REF DEST="' NCName\* '">'

valueExpr : 'value('(derefExpr | refValueExpr) ')';

countExpr : 'count('(derefExpr | refValueExpr) ')';

NCName : (Letter) (Letter | ('0'..'9') | '\_')\*;

Parameter Definition file is is shown in example [2.24.](#page-96-1)

[configElementDefLocal](#page-92-0)) is sufficient.

refValueExpr : 'refvalue(' refExpr ')';

refExpr : (localRef | globalRef);

refString : '/'NCName('/'NCName)\*; index: '0' | ('1'..'9')('0'..'9')\*;

96 of 295

ComConfig: EcucParamConfContainerDef

ComGwDestination: EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+choice

ComGwSignalRef: ComSignal: EcucParamConfContainerDef

+destination

**Figure 2.19: Calculation Formula Example**

To determine the parameter value the [EcucDerivationSpecification](#page-89-1) within the

The first [EcucQuery](#page-91-1) "getSourceSignalLength" contains a [EcucQueryExpression](#page-91-2) with a local reference to the ComGwSignalRef element. To get the signal length from the referenced ComGwSignal two *deref* functions are used. The first *deref* function takes the reference to the ComGwSignalRef element as input and returns the ComGwSignal that is searched by the second input parameter. The second *deref* function takes the ComGwSignal as the first input parameter and the reference to the searched ECUC parameter within the ComGwSignal as the second input parameter and returns the ComBitSize parameter. The value of the ComBitSize parameter is provided by

To find the right source signal in the ECUC Value description the biggest common prefix from the local reference and from the CheckConsistency parameter path is used as entry point to the ECUC Value description. In this example the biggest common prefix

The second [EcucQuery](#page-91-1) "getDestinationSignalLength" provides the ComBitSize Pa-

The CalculationFormula compares both values and determines the value for the CheckConsistency parameter. The corresponding ECUC Value description XML file

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

is the following path: /AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/.

rameter Value of the destination Signal accordingly.

<span id="page-96-1"></span>extract is shown in example [2.24.](#page-96-1)

checkConsistency: EcucBooleanParamDef

> ComBitSize: EcucIntegerParamDef

+parameter

ComGwMapping: EcucParamConfContainerDef

ComGwSignal: EcucParamConfContainerDef

<span id="page-96-0"></span>EcucReferenceDef

CheckConsistency parameter aggregates two EcucQueries.

+reference

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

ComGwSource: EcucChoiceContainerDef

+choice

the *value* function.

**Example 2.24**

97 of 295

+subContainer

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

==

value( deref( deref(

ComGwSignalRef),

ComGwSignalRef),

**</PARAMETERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

/ComBitSize)

98 of 295

)

/ComBitSize)

)

value( deref( deref(

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<PARAMETERS>**

**<SUB-CONTAINERS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<DERIVATION>**

**<SHORT-NAME>**ComConfig**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-BOOLEAN-PARAM-DEF>**

**<CALCULATION-FORMULA>**

**</CALCULATION-FORMULA>**

ComGwSignalRef**</CONFIG-ELEMENT-DEF-LOCAL-REF>**),

**</ECUC-QUERY> <ECUC-QUERY>**

ComGwSignalRef**</CONFIG-ELEMENT-DEF-LOCAL-REF>**),

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-QUERYS> <ECUC-QUERY>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME>**

**<SHORT-NAME>**CheckConsistency**</SHORT-NAME>**

(**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**getSourceSignalLength**</ECUC-QUERY-REF>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/ComGwSignal/

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/ComGwSignal/

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

getDestinationSignalLength**</ECUC-QUERY-REF>**)

**<SHORT-NAME>**getSourceSignalLength**</SHORT-NAME>**

**<SHORT-NAME>**getDestinationSignalLength**</SHORT-NAME>**

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**

**<ECUC-QUERY-EXPRESSION>**

EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

**</ECUC-QUERY-EXPRESSION>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

The next example [2.25](#page-98-0) shows the usage of the *count* operation. Within the COM module an Integer Parameter countNoOfCanDrv is introduced which counts the available

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**countNoOfCanDrv**</ECUC-QUERY**

<span id="page-98-0"></span>CanDrv modules. To cover all CanDrv modules a global reference is used.

**<SHORT-NAME>**numberOfCanDrivers**</SHORT-NAME>**

**<SHORT-NAME>**countNoOfCanDrv**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/

A third example [2.20](#page-99-0) shows a reference into the System Description. The referenced ComSignal contains a ForeignReference into the System Template (SystemTemplateSystemSignalRef). The searched startPosition attribute is defined in the Sys-

To get the value of this attribute three *deref* functions are used. The first *deref* function provides the ComSignal. The second *deref* function provides the ISignalToPduMapping element of the System Description and the third *deref* function returns the startPosition attribute of the ISignalToPduMapping element. The attribute

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

tem Template and describes a bitposition of a SystemSignal within a PDU.

value is provided by the *value* function and is used in the calculation formula.

**</CONTAINERS> </ECUC-MODULE-DEF>**

**Example 2.25**

count(

99 of 295

)

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<PARAMETERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<DERIVATION>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**-REF>**

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<ECUC-QUERYS> <ECUC-QUERY>**

**<SHORT-NAME>**ComConfig**</SHORT-NAME>**

**<CALCULATION-FORMULA>**

**</CALCULATION-FORMULA>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

EcucDefs/Can**</CONFIG-ELEMENT-DEF-GLOBAL-REF>**)

System Description Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: Integer [0..1]

+ transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

Identifiable

SystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

ComSignal: EcucParamConfContainerDef

+destination

+reference

EcucReferenceDef

<span id="page-99-0"></span>**Figure 2.20: Calculation Formula Example**

+reference

ComConfig: EcucParamConfContainerDef

ComGwMapping: EcucParamConfContainerDef

ComGwDestination: EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+choice

ComGwSignal: EcucParamConfContainerDef ComGwSignalRef:

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

ComGwSource: EcucChoiceContainerDef

+subContainer

+choice

**Example 2.26**

value( deref( deref( deref(

100 of 295

ComGwSignalRef),

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<PARAMETERS>**

**<SUB-CONTAINERS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<DERIVATION>**

**<SHORT-NAME>**ComConfig**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**<ECUC-QUERYS> <ECUC-QUERY>**

**<CALCULATION-FORMULA>**

**</CALCULATION-FORMULA>**

ComGwSignalRef**</CONFIG-ELEMENT-DEF-LOCAL-REF>**),

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME>**

**<SHORT-NAME>**startPositionBits**</SHORT-NAME>**

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

— AUTOSAR CONFIDENTIAL —

EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

**<ECUC-QUERY-EXPRESSION>**

getSourceSignalStartPosition**</ECUC-QUERY-REF>**\* 8

**<SHORT-NAME>**getSourceSignalStartPosition**</SHORT-NAME>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

/SystemTemplateSystemSignalRef), /SystemTemplateSystemSignalRef),

**</PARAMETERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</ECUC-QUERY-EXPRESSION>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

/startPosition)

**</CONTAINERS> </ECUC-MODULE-DEF>**

101 of 295

)

<span id="page-101-0"></span>**2.3.7.2 Restrictions on Configuration Class of Derived Parameters**

<span id="page-101-7"></span>Configuration Value description then certain rules have to be applied:

of configuration class a derived parameter might be.

*()*

*()*

102 of 295

can be bound at any time.c*()*

at either Link or PostBuild time.c*()*

shall be bound at PostBuild time.c*()*

Derived Parameters have to be defined similar to plain configuration parameters which means that also the configuration class has to be specified in the actual implementation of the configuration. But since derived parameters do depend on other information there are certain restrictions applicable which reduce the degree of freedom what kind

If the derived parameter is derived from other Configuration Parameters in the ECU

• **[TPS\_ECUC\_02058] Derivation of information from PreCompile parameters** d If the derived parameter uses information from parameters defined as PreCompile, then the derived parameter can be of any configuration class.c

<span id="page-101-5"></span>• **[TPS\_ECUC\_02056] Derivation of information from Link parameters** d If the derived parameter uses information from parameters defined as Link, then the derived parameter shall be of either Link or PostBuild configuration class.c*()*

<span id="page-101-6"></span>• **[TPS\_ECUC\_02057] Derivation of information from PostBuild parameters** d If the derived parameter uses information from parameters defined as Post-Build, then the derived parameter shall be of PostBuild configuration class.c

<span id="page-101-2"></span>• **[TPS\_ECUC\_08017] Derivation of information from parameter values bound at PreCompile time** d If the derived parameter uses information from parameter values which are bound at PreCompile time, then the derived parameter value

<span id="page-101-3"></span>• **[TPS\_ECUC\_08018] Derivation of information from parameter values bound at Link time** d If the derived parameter uses information from parameter values which are bound at Link time, then the derived parameter value shall be bound

<span id="page-101-4"></span>• **[TPS\_ECUC\_08019] Derivation of information from parameter values bound at PostBuild time** d If the derived parameter uses information from parameter values which are bound at PostBuild time, then the derived parameter value

ECUC Parameter Values can be calculated from other parameter values that are available in other sections of the ECU Configuration. Such derived configuration parameters are described in detail in chapter [2.3.7.](#page-89-0) But also the existence of a ECUC Container, Parameter and Reference definition elements can depend on the setting of ECUC Parameter Values. Such it is for example possible to define parameters that are only

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-101-1"></span>**2.3.8 Existence dependence of ECUC Parameter Definition elements**

«atpMixedString» EcucQueryExpression

EcucQuery

+ecucQueryString 1

+ecucQuery 1

+ecucQuery 0..\*

«atpUriDef» +configElementDefGlobal

«atpUriDef» +configElementDefLocal

0..1

0..1

{subsets atpReference}

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+ecucQueryExpression 1

considered if a specific switch parameter is set to a certain value. Otherwise these

AtpDefinition Identifiable

FormulaExpression EcucConditionFormula

purpose. But here, the rules how the condition is evaluated are not defined.

[QueryExpression](#page-91-2) syntax is described in chapter [2.3.7.1.](#page-90-0)

*Note* Allows to define existence dependencies based on the value of parameter values.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* **EcucConditionSpecification**

**Figure 2.21: Existence dependence of parameter definitions and literal definitions**

To allow the description of such existence dependencies the [EcucDefinitionEle](#page-48-2)[ment](#page-48-2) and the [EcucEnumerationLiteralDef](#page-70-0) aggregate the [EcucCondition-](#page-102-0)[Specification](#page-102-0). The [EcucConditionSpecification](#page-102-0) aggregates an [Ecuc-](#page-103-0)[ConditionFormula](#page-103-0) or a informal Calculation Formula ([MlFormula](#page-283-5)). If the [Ecuc-](#page-103-0)[ConditionFormula](#page-103-0) evaluates to true the parameter definition/literal definition shall be processed as specified. Otherwise the parameter definition/literal definition shall be ignored. The informal Calculation Formula ([MlFormula](#page-283-5)) can be used for the same

An [EcucQuery](#page-91-1) to the ECU Configuration Value Description serves as an argument for the [EcucConditionFormula](#page-103-0). Due the atpMixedString nature of the [Ecuc-](#page-103-0)[ConditionFormula](#page-103-0) several EcucQueries can be defined within an [EcucCondi-](#page-103-0)

An [EcucQuery](#page-91-1) is [Identifiable](#page-280-0) and aggregates one [EcucQueryExpression](#page-91-2). The [EcucQueryExpression](#page-91-2) outputs the result as a numerical value. The [Ecuc-](#page-91-2)

<span id="page-102-0"></span>5

— AUTOSAR CONFIDENTIAL —

+conditionFormula 0..1

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

parameters are ignored.

+ origin: String

EcucEnumerationLiteralDef

Paginateable

MlFormula

+informalFormula 0..1

[tionFormula](#page-103-0).

*Base ARObject*

103 of 295

Identifiable

EcucConditionSpecification

+ecucCond 0..1 +ecucCond 0..1

AUTOSAR CP R19-11

Identifiable

{subsets atpStringR

4

ecucQuery [EcucQuery](#page-91-1) \* aggr Query to the ECU Configuration Description.

informalFormula [MlFormula](#page-283-5) 0..1 aggr Informal description of the condition used to to define

**Table 2.45: EcucConditionSpecification**

*Note* This formula shall yield a boolean expression depending on ecuc queries. Note that the EcucCondition Formula is a mixed string. Therefore, the properties have the upper multiplicity 1.

ecucQuery [EcucQuery](#page-91-1) 1 ref The EcucQuery serves as a argument for the formula.

**Table 2.46: EcucConditionFormula**

In the following example in figure [2.22](#page-103-1) – taken from the Can Interface module – a

+parameter

<span id="page-103-1"></span>+subContainer

**Figure 2.22: Example for condition formula**

The container CanIfPrivateCfg contains 2 parameters and one sub container. The use case is to make the existance of the container CanIfTTGeneral dependent on the value configured in the parameter CanIfSupportTTCAN. If the value of CanIf-SupportTTCAN is set to true the container CanIfTTGeneral and its content shall be available for configuration. If the value of CanIfSupportTTCAN is set to false

— AUTOSAR CONFIDENTIAL —

<span id="page-103-2"></span>the container CanIfTTGeneral shall not be considered for configuration.

+parameter

[EcucQuery](#page-91-1) 1 ref This indicates that the referenced query shall return a string.

> CanIfSupportTTCAN: EcucBooleanParamDef defaultValue = FALSE

CanIfPrivateDataLengthCheck: EcucBooleanParamDef defaultValue = True

CanIfTTGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[EcucConditionFormula](#page-103-0) 0..1 aggr Definition of the formula used to define existence

dependencies.

<span id="page-103-0"></span>existence dependencies.

*Class* **EcucConditionSpecification**

*Base ARObject*, *FormulaExpression*

*Class* <<atpMixedString>> **EcucConditionFormula**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

possible usage of the condition formula is shown.

CanIfPrivateCfg: EcucParamConfContainerDef

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

condition Formula

ecucQuery String

**Example 2.27**

104 of 295

**<ECUC-MODULE-DEF>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF> <ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<CONDITION-FORMULA>**

**-REF> </CONDITION-FORMULA>**

**<ECUC-QUERYS> <ECUC-QUERY>**

**ELEMENT-DEF-LOCAL-REF>**)

**</ECUC-COND>**

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</SUB-CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

105 of 295

**</ECUC-QUERY> </ECUC-QUERYS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<!-- ... -->**

**<CONTAINERS>**

**<PARAMETERS>**

**</PARAMETERS> <SUB-CONTAINERS>**

value(

)

**<ECUC-COND>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfPrivateCfg**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfPrivateDlcCheck**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfSupportTTCAN**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DEFAULT-VALUE>**false**</DEFAULT-VALUE>**

**<SHORT-NAME>**CanIfTTGeneral**</SHORT-NAME>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**GetTTCanEnabled**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN**</CONFIG-**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**GetTTCanEnabled**</ECUC-QUERY**

The condition formula is part of the CanIfTTGeneral container definition (see example [2.27\)](#page-103-2). The formula itself is pretty simple, it just returns the value of the [EcucQuery](#page-91-1)

The [EcucQuery](#page-91-1) looks for an element in the ECU Configuration Value description

The [EcucQuery](#page-91-1) then takes the value of the element and returns. Since the element is of boolean type the result of the [EcucQuery](#page-91-1) is already a boolean value which can be

In order to describe validity constrains on a configuration element the [ecucValida](#page-49-6)[tionCond](#page-49-6) can define a set of [EcucValidationCondition](#page-106-0)s which can be aggre-

<span id="page-105-1"></span>**[TPS\_ECUC\_02135] Validation of [EcucValidationCondition](#page-106-0)** dAn [EcucVali](#page-106-0)[dationCondition](#page-106-0) of an [EcucDefinitionElement](#page-48-2) is considered *valid* if the [val-](#page-106-1)

<span id="page-105-2"></span>**[TPS\_ECUC\_02136] Validation of multiple [EcucValidationCondition](#page-106-0)s** dA configuration of an [EcucDefinitionElement](#page-48-2) is considered *valid* if all of the defined

> «atpUriDef» +configElementDefGlobal

> > «atpUriDef»

+configElementDefLocal

«atpMixedString» EcucQueryExpression

+ecucQueryExpression 1

Identifiable

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucQuery

Identifiable

+ecucQuery 0..\*

+ecucQueryString 1 {subsets atpStringReference}

1 {subsets atpReference}

**Figure 2.23: Validation condition**

— AUTOSAR CONFIDENTIAL —

+ecucQuery

[idationFormula](#page-106-1) of that [EcucValidationCondition](#page-106-0) evaluates to true.c*()*

[ecucValidationCond](#page-49-6)s of that [EcucDefinitionElement](#page-48-2) are *valid*.c*()*

0..1

0..1

AtpDefinition Identifiable

FormulaExpression EcucConditionFormula

EcucValidationCondition

(/AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN)

with the name GetTTCanEnabled.

processed by the condition formula.

<span id="page-105-0"></span>**2.3.9 Validation conditions**

106 of 295

in the local context using the refvalue function.

gated by any subclass of [EcucDefinitionElement](#page-48-2).

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ecucValidationCond 0..\*

+validationFormula 1

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

which matches the definition

*Class* **EcucValidationCondition**

<span id="page-106-1"></span>validation Formula

107 of 295

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Note* Validation condition to perform a formula calculation based on EcucQueries.

ecucQuery [EcucQuery](#page-91-1) \* aggr Query to the ECU Configuration Description.

[EcucConditionFormula](#page-103-0) 1 aggr Definition of the formula used to define validation condition.

<span id="page-106-0"></span>**Table 2.47: EcucValidationCondition**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-107-0"></span>**2.4 ECU Configuration Value Metamodel**

<span id="page-107-1"></span>**2.4.1 ECU Configuration Value Top-Level Structure**

ARElement AtpBlueprint AtpBlueprintable

> ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

EcucDefinitionCollection

+module 1..\*

EcucModuleDef

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+container 1..\* «atpSplitable»

EcucContainerDef + postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucDefinitionElement

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

description.

each other.

108 of 295

As mentioned in section [2.2](#page-24-2) the ECU Configuration Definition metamodel provides the means to declare the parameters and their permitted occurrences within a configuration file. This section will specify the complement to that ECU Configuration Parameter Definition on the actual Value description side, namely the ECU Configuration Value

The following sections will depict the ECU Configuration Value metamodel. Sections [2.4.1](#page-107-1) and [2.4.2](#page-108-0) will introduce the top-level structure of a configuration Value description and the module configurations, whereas the sections [2.4.3,](#page-118-0) [2.4.4](#page-124-0) and [2.4.5](#page-130-0) will

The top-level entry point to an AUTOSAR ECU Configuration Value description is the [EcucValueCollection](#page-108-3) (see figure [2.24\)](#page-107-2). Because of the inheritance from [AREle](#page-271-2)[ment](#page-271-2) the [EcucValueCollection](#page-108-3) can be part of an AUTOSAR description like its counterpart the [EcucDefinitionCollection](#page-29-1) does. Please note that the [Ecuc-](#page-108-3)[ValueCollection](#page-108-3) and the [EcucDefinitionCollection](#page-29-1) are independent from

ECU Configuration Parameter Definition ECU Configuration Parameter Values

«atpVariation» +ecucValue 1..\*

+definition 1

+definition 1

ARElement EcucValueCollection

> EcucIndexableValue Identifiable

+container 1..\* «atpVariation,atpSplitable»

+ ecucDefEdition: RevisionLabelString

+ecuExtract 1

+ postBuildVariantUsed: Boolean [0..1]

EcucModuleConfigurationValues

+ implementationConfigVariant: EcucConfigurationVariantEnum

+subContainer \* «atpVariation,atpSplitable»

EcucContainerValue

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

<span id="page-107-2"></span>**Figure 2.24: ECU Configuration Value Top-Level Structure**

A valid [EcucValueCollection](#page-108-3) needs to reference the System description (provided as an ecuExtract) [\[2\]](#page-14-1) that specifies the environment in which the configured ECU

— AUTOSAR CONFIDENTIAL —

describe the means to file and structure the actual configuration values.

AUTOSAR CP R19-11

ARElement AtpStructureElement

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

ARElement

Implementation

BswImplementation + arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+moduleDescription 0..1

<span id="page-108-3"></span>1..\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [\[RS\\_ECUC\\_00079\]](#page-22-14) **Stereotypes:** atpVariation

Configuration Description.

**Tags:**vh.latestBindingTime=preCompileTime

relevant for the ECU configured with that ECU

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

operates. Additionally it references all Software Module configurations (see section [2.4.2\)](#page-108-0) that are part of this ECU Configuration. It shall be noted that several [EcucVal-](#page-108-3)

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

ecuExtract System <sup>1</sup> ref Represents the extract of the System Configuration that is

**Table 2.48: EcucValueCollection**

<span id="page-108-2"></span>**[TPS\_ECUC\_02141] Variable reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4)** d The reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4) is subject to variant handling. The existence can be evaluated using the variant handling mechanism.c

**[TPS\_ECUC\_03016] [EcucModuleConfigurationValues](#page-110-0) properties** d The [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0) subsumes all configuration objects that belong to one managed Software Module, namely Application Software Components, BSW mod-

**[TPS\_ECUC\_02089] The content of [EcucModuleConfigurationValues](#page-110-0) is splitable among several XML-Files** d The [EcucModuleConfigurationValues](#page-110-0) aggregates the [EcucContainerValue](#page-120-4) with the role [container](#page-110-2) and the stereotype atpSplitable which allows the content of a [EcucModuleConfigurationVa-](#page-110-0)

<span id="page-108-1"></span>**[TPS\_ECUC\_02119] Variable existence of container on value side** d The aggregated [container](#page-110-2) is subject to variant handling. The existence can be evaluated using

**[TPS\_ECUC\_03017] [EcucModuleConfigurationValues](#page-110-0) reference to [BswIm](#page-274-0)[plementation](#page-274-0)** d If the [EcucModuleConfigurationValues](#page-110-0) holds the configuration values of a BSW module, a reference to the according [BswImplementation](#page-274-0)

— AUTOSAR CONFIDENTIAL —

ules, RTE and generic ECU Configuration artifacts (e.g. memory maps).c*()*

[ueCollection](#page-108-3)s are allowed in the context of one ecuExtract.

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

[ConfigurationValues](#page-110-0)

*Class* **EcucValueCollection**

<span id="page-108-4"></span>ecucValue [EcucModule](#page-110-0)

*[\(RS\\_ECUC\\_00079\)](#page-22-14)*

shall be provided.c*()*

109 of 295

<span id="page-108-0"></span>**2.4.2 Module Configurations**

[lues](#page-110-0) to be split among several XML-Files.c*()*

the variant handling mechanism.c*[\(RS\\_ECUC\\_00078\)](#page-21-15)*

The reference is established to the [BswImplementation](#page-274-0) because this is the most

**[TPS\_ECUC\_03035] Assignment of [EcucModuleConfigurationValues](#page-110-0) to an [EcucModuleDef](#page-36-0)** d The reference [definition](#page-110-3) assigns the [EcucModuleConfigu-](#page-110-0)

<span id="page-109-2"></span>**[TPS\_ECUC\_06066] Order of Container-, Parameter- and Reference-Values** d Container-, Parameter- and Reference-Values shall be ordered according to the [shortName](#page-288-1) of the parameter definition (which is the last chunk of DEFINITION-REF).c

**[TPS\_ECUC\_06067] Sorting criteria for Containers on the Values side** d Containers on the Values side which have the same parameter definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0). Containers without an [index](#page-109-0) are to be sorted after the containers with [index](#page-109-0). Secondary sorting

**[TPS\_ECUC\_06068] Sorting criteria for References on the Values side** d References on the Values side which have the same definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0). Values without an [in](#page-109-0)[dex](#page-109-0) are to be sorted after the values with [index](#page-109-0). Secondary sorting criterion is the

<span id="page-109-5"></span>**[TPS\_ECUC\_06069] Sorting criteria for Parameters on the Values side** d Parameters on the Values side which have the same definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0).c*()* Values without an [in](#page-109-0)[dex](#page-109-0) are to be sorted after the values with [index](#page-109-0). Secondary sorting criterion is the

The [index](#page-109-0) is defined in the [EcucIndexableValue](#page-109-1) class. [EcucParameterValue](#page-125-1)

<span id="page-109-0"></span>index PositiveInteger 0..1 attr Used to support the specification of ordering of parameter

<span id="page-109-1"></span>**Table 2.49: EcucIndexableValue**

<span id="page-109-6"></span>**[TPS\_ECUC\_06072] Container-, Parameter-, and Reference-Values with [re](#page-51-6)[quiresIndex](#page-51-6) set to true** d Container-, Parameter-, and Reference-Values which have

— AUTOSAR CONFIDENTIAL —

the [requiresIndex](#page-51-6) set to true in their definition shall provide an [index](#page-109-0).c*()*

values.

**Tags:**xml.sequenceOffset=-5

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

and [EcucAbstractReferenceValue](#page-131-1) inherit from [EcucIndexableValue](#page-109-1).

[rationValues](#page-110-0) to the according [EcucModuleDef](#page-36-0) it is depending on.c*()*

<span id="page-109-4"></span>criterion is the [shortName](#page-288-1) of the [EcucContainerValue](#page-120-4).c*()*

reference value (Base + reference).c*()*

*Class EcucIndexableValue* (abstract)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Used to support the specification of ordering of parameter values.

*Subclasses [EcucAbstractReferenceValue](#page-131-1)*, [EcucContainerValue,](#page-120-4) *[EcucParameterValue](#page-125-1)*

parameter value.

*Base ARObject*

110 of 295

detailed information available for the configuration.

<span id="page-109-3"></span>*()*

**[TPS\_ECUC\_03031] [EcucModuleDef](#page-36-0) includes standardized and vendor-specific parameter definitions** d The [EcucModuleDef](#page-36-0), to which the [EcucModuleConfig](#page-110-0)[urationValues](#page-110-0) is associated to, is specified by the implementor of the according Software Module. Therefore the [EcucModuleDef](#page-36-0) includes standardized as well as

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

**Tags:**

Label

based on.

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-21-15) **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:**xml.sequenceOffset=-10

1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

atp.Splitkey=definition, shortName, variationPoint.short

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

**Tags:**atp.recommendedPackage=EcucModuleConfigurationValuess

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

<span id="page-110-2"></span>container [EcucContainerValue](#page-120-4) 1..\* aggr Aggregates all containers that belong to this module

<span id="page-110-3"></span>definition [EcucModuleDef](#page-36-0) 1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString <sup>1</sup> attr This is the version info of the ModuleDef ECUC

5

— AUTOSAR CONFIDENTIAL —

vendor-specific parameter definitions.c*()*

*Class* **EcucModuleConfigurationValues**

<span id="page-110-0"></span>Infrastructure.

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

<span id="page-110-1"></span>[EcucConfiguration](#page-55-0) [VariantEnum](#page-55-0)

*Attribute Type Mult. Kind Note*

roles:

implementation ConfigVariant

111 of 295

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

> ARElement AtpStructureElement

EcucModuleConfigurationValues

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+ implementationConfigVariant: EcucConfigurationVariantEnum

ARElement

Implementation

+recommendedConfiguration 0..\*

4

<span id="page-111-1"></span>Used Boolean 0..1 attr Indicates whether a module implementation has or plans

**Table 2.50: EcucModuleConfigurationValues**

Figure [2.25](#page-111-0) depicts the different associations between the [EcucModuleConfigu](#page-110-0)[rationValues](#page-110-0) and the Basic Software Module Description. The [BswIm](#page-274-0)[plementation](#page-274-0) may specify a vendor specific pre-configured configuration Value description ([preconfiguredConfiguration](#page-274-1)) that includes the configuration values already assigned by the implementor of the Software Module and a vendor specific recommended configuration Value description ([recommendedConfiguration](#page-274-2)) that

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 1

+moduleDescription 0..1

**Figure 2.25: Dependencies of ModuleConfigurations**

— AUTOSAR CONFIDENTIAL —

ARElement AtpBlueprint AtpBlueprintable

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

+module 1..\*

<span id="page-111-0"></span>+ arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

EcucDefinitionCollection

[BswImplementation](#page-274-0) 0..1 ref Referencing the BSW module description, which this

information.

semantics shall be assumed.

ARElement

+ ecucDefEdition: RevisionLabelString

+ postBuildVariantUsed: Boolean [0..1]

+preconfiguredConfiguration 0..\*

BswImplementation

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

EcucValueCollection

«atpVariation» +ecucValue 1..\*

+ecuExtract 1

*Class* **EcucModuleConfigurationValues**

can be used to initialize configuration editors.

EcucModuleDef

«atpUriDef»

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

+refinedModuleDef 0..1

112 of 295

module Description

postBuildVariant

**[TPS\_ECUC\_02103] Configuration variant of [EcucModuleConfigurationVal](#page-110-0)[ues](#page-110-0)** d The [implementationConfigVariant](#page-110-1) specifies which configuration variant has been chosen for this [EcucModuleConfigurationValues](#page-110-0). The choice is taken from the [supportedConfigVariant](#page-36-5) elements specified in the [EcucModuleDef](#page-36-0) associated to this [EcucModuleConfigurationValues](#page-110-0). The values [preconfig](#page-274-1)[uredConfiguration](#page-274-1) and [recommendedConfiguration](#page-274-2) are for documentation

The element [supportedConfigVariant](#page-36-5) is described in section [2.3.2](#page-35-0) and section

**[TPS\_ECUC\_02147] Introducing new post build variants at post build configuration time** dIn order to indicate that post build variants are intended to be added at post build configuration time in a specific module implementation, [postBuildVari-](#page-111-1)

<span id="page-112-2"></span>**[constr\_3449] Impact of [postBuildVariantUsed](#page-111-1) value set to FALSE** dIf the value of the [EcucModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) is set to FALSE or if it is not defined, it is not possible to add a post-build variant at post-build

<span id="page-112-3"></span>**[constr\_3450] [postBuildVariantUsed](#page-111-1) value in case of post build [Variation-](#page-291-0)[Point](#page-291-0)s** dIf the configuration values of a BSW module contain at least one post build [VariationPoint](#page-291-0), the value of the [postBuildVariantUsed](#page-111-1) for the [EcucModule-](#page-110-0)

<span id="page-112-4"></span>**[constr\_3451] [EcucModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) value setting restriction in case [postBuildVariantSupport](#page-36-2) is set to TRUE** dIf [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to TRUE, then [EcucModule-](#page-110-0)[ConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) can be either TRUE or FALSE.c

**[constr\_3452] [EcucModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) value setting restriction in case [postBuildVariantSupport](#page-36-2) is set to FALSE** dIf [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to FALSE, then [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) shall be FALSE.c

To illustrate the structure of an ECU Configuration Value description example [2.28](#page-112-0) depicts the top-level structure of an ECU Configuration Value description XML file that conforms to the ECU Configuration Definition XML file that was presented in example [2.6.](#page-38-1) Please note that it is allowed to have an arbitrary number of packages before a

The only [supportedConfigVariant](#page-36-5) of example [2.6](#page-38-1) is taken for the [implementa-](#page-110-1)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

module package definition (e.g. /AUTOSAR/Ecuc\_VendorX/CanIf/...).

[antUsed](#page-111-1) of the [EcucModuleConfigurationValues](#page-110-0) shall be set to TRUE.c*()*

purposes and cannot be used for code generation.c*()*

[ConfigurationValues](#page-110-0) shall be set to TRUE.c*()*

<span id="page-112-1"></span>[2.3.4.3.2.](#page-52-1)

<span id="page-112-5"></span>*()*

*()*

configuration time.c*()*

<span id="page-112-0"></span>[tionConfigVariant](#page-110-1) element.

**<SHORT-NAME>**ECUC1**</SHORT-NAME>**

**Example 2.28 <AR-PACKAGE>**

113 of 295

**<ELEMENTS>**

**<ECUC-VALUE-COLLECTION>**

**<ECUC-VALUES>**

**</ECUC-VALUES>**

**REF> <CONTAINERS>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE>**

114 of 295

**</ECUC-VALUE-COLLECTION>**

**DEFINITION-REF>**

**CONFIG-VARIANT>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**Configuration**</SHORT-NAME>**

**CONFIGURATION-VALUES-REF>**

**<SHORT-NAME>**theRteConfig**</SHORT-NAME>**

theEcuExtractForEcuXY**</ECU-EXTRACT-REF>**

**<SHORT-NAME>**theGeneration**</SHORT-NAME>**

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/some\_package/some\_path/

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/ECUC/theRteConfig**</ECUC-MODULE-**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</IMPLEMENTATION-**

some\_path/theUsed\_Rte\_BSWModuleImplementation**</MODULE-DESCRIPTION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

<span id="page-114-0"></span>**2.4.2.1 Splitable ModuleConfiguration**

with the stereotype atpSplitable.

Generic Structure Template [\[6\]](#page-14-5).

can be used to describe both values.

Value value is given.

one XML file.

115 of 295

In the document *Generic Structure Template* [\[6\]](#page-14-5) it is specified that the elements of an aggregation are allowed to be split over several XML files if the relationship is marked

The stereotype atpSplitable has been introduced to support the delivery of *one* module's [EcucModuleConfigurationValues](#page-110-0) in *several* XML files, see also

Each splitable property (attribute, aggregation, reference) need to be uniquely identifiable. This happens usually by [shortName](#page-288-1). The DEFINITION-REF can also be used. For example, the [EcucParameterValue](#page-125-1)s of an [EcucContainerValue](#page-120-4) are allowed to be split over several XML files. Each [EcucParameterValue](#page-125-1) is uniquely identifiable via the reference to the [EcucParameterDef](#page-60-0). More details can be found in the

In Example [2.29](#page-115-0) a simple definition of a module's configuration parameters is shown. It just consists of one container which has two parameters, one parameter defined to be PRE-COMPILE time configurable and the other parameter is POST-BUILD time configurable with respect to both their value and multiplicity. The values and the multiplicities for these parameters are defined in different process steps and therefore two XML files

In example [2.30](#page-116-0) the value for the PRE-COMPILE time parameter ComSignalLength is specified, while in example [2.31](#page-116-1) the POST-BUILD parameter's ComSignalInit-

The XML structure in both EcucModuleConfigurationValues XML files is equivalent with respect to the packages and containers. In both XML files a container with the name theSignal is defined. It is up to the configuration tool to *merge* the content of these two files into one model. Also is the number of possible XML files not limited, so it would be possible (although probably not reasonable) to put each parameter value into

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Autosar Methodology [\[1\]](#page-14-0) chapter 2.7.8.3 and 2.7.8.4 for use-cases.

<span id="page-115-0"></span>**Example 2.29**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

**</SUPPORTED-CONFIG-VARIANTS>**

**MULTIPLICITY>**

**<PARAMETERS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-INTEGER-PARAM-DEF>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES> </ECUC-INTEGER-PARAM-DEF> <ECUC-INTEGER-PARAM-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES> </ECUC-INTEGER-PARAM-DEF>**

116 of 295

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComSignalInitValue**</SHORT-NAME>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComSignal**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**\***</UPPER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComSignalLength**</SHORT-NAME>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-POST-BUILD**</SUPPORTED-CONFIG-VARIANT>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

<span id="page-116-0"></span>**Example 2.30**

**REF>**

**VARIANT>**

**<CONTAINERS>**

**</CONTAINERS>**

<span id="page-116-1"></span>**Example 2.31**

**REF>**

**VARIANT>**

**<CONTAINERS>**

117 of 295

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**theComConfig**</SHORT-NAME>**

**<SHORT-NAME>**theSignal**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

EcucDefs/Com/ComSignal**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-POST-BUILD**</IMPLEMENTATION-CONFIG-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Com/ComSignal/ComSignalLength**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-POST-BUILD**</IMPLEMENTATION-CONFIG-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Com/ComSignal/ComSignalInitValue**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/ theUsed\_Com\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/ theUsed\_Com\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<VALUE>**2**</VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES>**

**<VALUE>**0**</VALUE>**

**<SHORT-NAME>**theComConfig**</SHORT-NAME>**

**<SHORT-NAME>**theSignal**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

EcucDefs/Com/ComSignal**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

118 of 295

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Identifiable EcucContainerValue

+subContainer \*

«atpVariation,atpSplitable»

EcucParameterValue + isAutoValue: Boolean [0..1]

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

«atpVariation,atpSplitable»

+parameterValue \*

+ index: PositiveInteger [0..1]

<span id="page-118-0"></span>**2.4.3 Parameter Container Description**

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

> +choice \* «atpSplitable»

all variation points bound at post-build time.c*()*

*()*

119 of 295

as well as a [EcucParameterValue](#page-125-1) and a ParameterType.

EcucContainerDef

<span id="page-118-1"></span>EcucCommonAttributes

+definition 1

**Figure 2.26: Parameter container Value description**

**[TPS\_ECUC\_03012] [EcucContainerValue](#page-120-4) defines a namespace for all included containers, parameters and references** d The [EcucContainerValue](#page-120-4) inherits from [Identifiable](#page-280-0) defining a namespace for all [EcucContainerValue](#page-120-4), [EcucParame](#page-125-1)[terValue](#page-125-1) and [EcucReferenceValue](#page-132-1) that belong to that [EcucContainerValue](#page-120-4).c

<span id="page-118-2"></span>**[TPS\_ECUC\_08043] The number of [EcucContainerValue](#page-120-4) instances in postbuild time updated ECU configurations** dECU configuration tools shall check that the number of [EcucContainerValue](#page-120-4) instances of [EcucContainerDef](#page-39-2)s with [Pre-](#page-55-2)[Compile](#page-55-2) or [Link](#page-55-3) [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) in the [Variant-](#page-55-7)[PostBuild](#page-55-7) [multiplicityConfigClass](#page-40-2).[configVariant](#page-54-1) within identical [Ecuc-](#page-120-4)[ContainerValue](#page-120-4)s or [EcucModuleConfigurationValues](#page-110-0)s (the qualified [short-](#page-288-1)[Name](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0)

<span id="page-118-3"></span>**[TPS\_ECUC\_08044] The number of [EcucContainerValue](#page-120-4) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucContainerValue](#page-120-4) instances of [EcucContainerDef](#page-39-2)s with [postBuildVari](#page-40-1)[antMultiplicity](#page-40-1) set to false within identical [EcucContainerValue](#page-120-4)s or [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in

— AUTOSAR CONFIDENTIAL —

is the same) is the same in ECU configurations updated at post-build time.c*()*

EcucParamConfContainerDef

+subContainer \* «atpSplitable»

EcucChoiceContainerDef EcucIndexableValue

EcucDefinitionElement

EcucParameterDef + symbolicNameValue: Boolean + withAuto: Boolean [0..1]

+parameter \* «atpSplitable»

Symmetrically to the parameter container definition (see section [2.3.3\)](#page-39-0) the parameter container description is specified to group other containers, parameter values and references. Figure [2.26](#page-118-1) depicts the general structure of the configuration container Value description and its association to the configuration definition. The dependencies reflect the direct relationship between a [EcucContainerValue](#page-120-4) and a [EcucContainerDef](#page-39-2)

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 1

**[TPS\_ECUC\_03019] [EcucContainerValue](#page-120-4) [definition](#page-120-5) reference** d The reference [definition](#page-120-5) assigns the [EcucContainerValue](#page-120-4) to the according [EcucCon-](#page-39-2)

If the configuration Value description would be provided without an according configuration definition an editor could not reconstruct what kind of [EcucContainerDef](#page-39-2) a

<span id="page-119-0"></span>**[TPS\_ECUC\_03011] [EcucContainerDef](#page-39-2)s with [lowerMultiplicity](#page-49-1)** < **1 and the effect on the corresponding [EcucContainerValue](#page-120-4)s** d If a [EcucContainerDef](#page-39-2) has specified a [lowerMultiplicity](#page-49-1) < 1 the corresponding [EcucContainerValue](#page-120-4) may be omitted in the ECU Configuration Value description because of being treated

[tainerDef](#page-39-2)[21](#page-119-1) it is depending on.c*()*

as optional.c*[\(RS\\_ECUC\\_00055\)](#page-21-7)*

[EcucContainerValue](#page-120-4) is based upon.

<span id="page-119-1"></span><sup>21</sup>including all [EcucContainerDef](#page-39-2)'s decendants

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

120 of 295

*Class* **EcucContainerValue**

<span id="page-120-8"></span>referenceValue [EcucAbstractReference](#page-131-1) [Value](#page-131-1)

mechanism.c*[\(RS\\_ECUC\\_00078\)](#page-21-15)*

handling mechanism.c*[\(RS\\_ECUC\\_00079\)](#page-22-14)*

handling mechanism.c*[\(RS\\_ECUC\\_00079\)](#page-22-14)*

<span id="page-120-3"></span>representations of this [EcucContainerValue](#page-120-4).

**Example 2.32**

121 of 295

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base ARObject*, *[EcucIndexableValue](#page-109-1)*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

<span id="page-120-5"></span>definition [EcucContainerDef](#page-39-2) 1 ref Reference to the definition of this Container in the ECU

<span id="page-120-7"></span>parameterValue [EcucParameterValue](#page-125-1) \* aggr Aggregates all ECU Configuration Values within this

<span id="page-120-6"></span>subContainer [EcucContainerValue](#page-120-4) \* aggr Aggregates all sub-containers within this container.

**Table 2.51: EcucContainerValue**

<span id="page-120-0"></span>**[TPS\_ECUC\_02120] Variable [subContainer](#page-120-6)s** d The aggregated [subContainer](#page-120-6) is subject to variant handling. The existence can be evaluated using the variant handling

<span id="page-120-1"></span>**[TPS\_ECUC\_02121] Variable [parameterValue](#page-120-7)s** d The aggregated [parameter-](#page-120-7)[Value](#page-120-7) is subject to variant handling. The existence can be evaluated using the variant

<span id="page-120-2"></span>**[TPS\_ECUC\_02122] Variable [referenceValue](#page-120-8)s** d The aggregated [reference-](#page-120-8)[Value](#page-120-8) is subject to variant handling. The existence can be evaluated using the variant

In example [2.32](#page-120-3) a snippet of an ECU Configuration Value description XML file is shown that conforms to the ECU Configuration Parameter Definition described in example [2.7.](#page-43-2) The container RteGeneration is specified to have an [upperMultiplicity](#page-49-0) of 1, so there can only be one [EcucContainerValue](#page-120-4) representation. The container SwComponentInstance has an [upperMultiplicity](#page-49-0) of \*, so there can be several

— AUTOSAR CONFIDENTIAL —

Container.

**Tags:**

**Tags:**

**Tags:**

Label

<span id="page-120-4"></span>Configuration Parameter Definition. **Tags:**xml.sequenceOffset=-10

atpVariation: [\[RS\\_ECUC\\_00079\]](#page-22-14) **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-21-15) **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container. atpVariation: [\[RS\\_ECUC\\_00079\]](#page-22-14) **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=definition, variationPoint.shortLabel

atp.Splitkey=definition, variationPoint.shortLabel

atp.Splitkey=definition, shortName, variationPoint.short

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

122 of 295

**REF>**

**<CONTAINERS>**

**-VARIANT>**

**<SHORT-NAME>**theRteConfig**</SHORT-NAME>**

**<SHORT-NAME>**theGeneration**</SHORT-NAME>**

**<SHORT-NAME>**SwcInstance1**</SHORT-NAME>**

**<SHORT-NAME>**SwcInstance2**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</IMPLEMENTATION-CONFIG**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/some\_path /theUsed\_Rte\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Rte/SwComponentInstance**</DEFINITION-REF>**

EcucDefs/Rte/SwComponentInstance**</DEFINITION-REF>**

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

**[TPS\_ECUC\_03020] [EcucChoiceContainerDef](#page-44-1) on the value side** d In the ECU Configuration Parameter Definition the container choices are specified as part of the [EcucChoiceContainerDef](#page-44-1). On the Value side a [EcucChoiceContainerDef](#page-44-1) is treated as a usual container, though it depends on the [upperMultiplicity](#page-49-0) of the [EcucChoiceContainerDef](#page-44-1) how often the choice can be taken. Which choice has been taken is defined by the <DEFINITION-REF> of the <SUB-CONTAINER>.c*()*

Example [2.33](#page-122-1) depicts the notation of a filled out [EcucChoiceContainerDef](#page-44-1) as de-

For the myGwSource001 only one choice is possible, in this case the ComGwSignal

For the second part (ComGwDestination) three choices have been taken, myGwDestination021 has chosen ComGwSignal, then myGwDestination022 has chosen ComGwDestinationDescription and then myGwDestination023 has cho-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**myGwSource001\_1**</SHORT-NAME>**

**<SHORT-NAME>**myGwDestination021**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComGwMapping/ComGwSource**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**myGwDestination021a**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

EcucDefs/Com/ComGwMapping/ComGwDestination**</DEFINITION-REF>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComGwMapping/ComGwSource/ComGwSignal**</**

<span id="page-122-0"></span>**2.4.3.1 Choice Containers**

scribed in example [2.8.](#page-45-1)

<span id="page-122-1"></span>sen another ComGwSignal again.

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**myChoiceExample**</SHORT-NAME>**

**<SHORT-NAME>**ComGwMapping001**</SHORT-NAME>**

EcucDefs/Com/ComGwMapping**</DEFINITION-REF>**

**<SHORT-NAME>**myGwSource001**</SHORT-NAME>**

has been selected.

**Example 2.33**

**REF> <CONTAINERS>**

123 of 295

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComGwMapping/ComGwDestination/ComGwSignal**</**

**DEFINITION-REF>**

**<SHORT-NAME>**myGwDestination022**</SHORT-NAME>**

**<SHORT-NAME>**myGwDestination023**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

/EcucDefs/Com/ComGwMapping/ComGwDestination/ ComGwDestinationDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**myGwDestination023a**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Com/ComGwMapping/ComGwDestination**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComGwMapping/ComGwDestination/ComGwSignal**</**

**<SHORT-NAME>**myGwDestination022a**</SHORT-NAME>**

EcucDefs/Com/ComGwMapping/ComGwDestination**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**</ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

124 of 295

Identifiable EcucContainerValue

EcucAddInfoParamValue «atpMixed»

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+value 1 DocumentationBlock

+subContainer \* «atpVariation,atpSplitable»

In the ECU Configuration Parameter Definition exist individual elements for the different types of parameters (e.g. Boolean, Integer, String, see section [2.3.5\)](#page-58-0). On the ECU Configuration Value description side this distinction is no longer needed, because every parameter value element references the corresponding definition element and

However there is a different distinction for the parameter values based on the variant handling implementation (see section [2.3.4.1\)](#page-47-1) and the documentation support (see

**[TPS\_ECUC\_03006] [EcucParameterValue](#page-125-1) is the base class for all parameter values** dAll metamodel classes specifying parameter values are derived from [Ecuc-](#page-125-1)

> EcucTextualParamValue + value: VerbatimString

**Figure 2.27: Parameter description**

<span id="page-124-2"></span>**[TPS\_ECUC\_03007] Attribute value stores the configuration value in XML-based description** dAll inheriting metamodel classes representing an ECU Configuration Value specify an attribute value that stores the configuration value in XML-based

**[TPS\_ECUC\_03038] Assignment of an [EcucParameterValue](#page-125-1) to the corresponding [EcucParameterDef](#page-60-0)** dThe reference [definition](#page-125-2) assigns the [EcucParame](#page-125-1)[terValue](#page-125-1)[22](#page-124-1) to the according [EcucParameterDef](#page-60-0) it is providing the value for.c*()*

**[TPS\_ECUC\_03009] A defaultValue that is specified in the ECU Configuration Parameter Definition may be used as the initial value in the ECU Configuration Value description** dIf a defaultValue is specified in the ECU Configuration Parameter Definition that given value can be used as the initial value of the according [EcucParameterValue](#page-125-1) for the ECU Configuration Value description as explained by

— AUTOSAR CONFIDENTIAL —

+parameterValue «atpVariation,atpSplitable» \*

ECU Configuration Parameter Definition ECU Configuration Parameter Values

EcucNumericalParamValue «atpVariation» + value: Numerical

EcucParameterValue + isAutoValue: Boolean [0..1]

EcucIndexableValue + index: PositiveInteger [0..1]

<span id="page-124-0"></span>**2.4.4 Parameter Values**

therefore has its type bound.

section [2.3.5.9\)](#page-72-0).

description.c*()*

<span id="page-124-3"></span>[\[TPS\\_ECUC\\_01019\]](#page-234-1).c*()*

<span id="page-124-1"></span><sup>22</sup>and all its sub-classes

125 of 295

[ParameterValue](#page-125-1).c*()*

EcucCommonAttributes EcucParameterDef + symbolicNameValue: Boolean + withAuto: Boolean [0..1]

+definition 1

<span id="page-125-1"></span>ECU Configuration Parameter Values. These are not intended as documentation but are mere design notes.

subclasses in the ECU Configuration Parameter

isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If isAutoValue is not present the default is "false".

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=-10

**Tags:**xml.sequenceOffset=20

Definition.

values.

**[TPS\_ECUC\_08054] Semantic of an optional parameter that is not present in the ECU Configuration Value description** dThe semantic of an optional parameter that is not present in the ECU Configuration Value description is that there is no parameter

<span id="page-125-3"></span>**[TPS\_ECUC\_03034] Each parameter in an ECU Configuration Value description shall have a value** dIn a well-formed and completed ECU Configuration Value description each provided parameter needs to have a value specified even if it is just

For further rules how a value can be provided if no defaultValue is specified in the

**[TPS\_ECUC\_03010] Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description** dIf an ECU Configuration Parameter has specified a [lowerMultiplicity](#page-49-1) < 1 an ECU Configuration Value may be left out in the ECU Configuration Value description

annotation Annotation \* aggr Possibility to provide additional notes while defining the

<span id="page-125-2"></span>definition [EcucParameterDef](#page-60-0) 1 ref Reference to the definition of this EcucParameterValue

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

**Table 2.52: EcucParameterValue**

<span id="page-125-4"></span>**[TPS\_ECUC\_08045] The value of [EcucParameterValue](#page-125-1) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the value of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-60-0)s with [PreCompile](#page-55-2) or [Link](#page-55-3) [valueConfigClass](#page-52-2).[configClass](#page-54-0) in the [VariantPostBuild](#page-55-7) [valueCon](#page-52-2)[figClass](#page-52-2).[configVariant](#page-54-1) within identical [EcucContainerValue](#page-120-4)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigura-](#page-110-0)

— AUTOSAR CONFIDENTIAL —

value available, even if the ECU Parameter Definition provides a default value.c*()*

copied from the defaultValue of the ECU Configuration Definition.c*()*

<span id="page-125-0"></span>ECU Configuration Definition see section [4.2.](#page-234-0)

*Class EcucParameterValue* (abstract)

*Base ARObject*, *[EcucIndexableValue](#page-109-1)*

126 of 295

because of being treated as optional.c*[\(RS\\_ECUC\\_00055\)](#page-21-7)*

*Subclasses* [EcucAddInfoParamValue,](#page-130-2) [EcucNumericalParamValue,](#page-128-2) [EcucTextualParamValue](#page-127-2)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

*Attribute Type Mult. Kind Note*

[tionValues](#page-110-0) is the same) is the same in ECU configurations updated at post-build

<span id="page-126-2"></span>**[TPS\_ECUC\_08046] The value of [EcucParameterValue](#page-125-1) instances in different post-build variants** dECU configuration tools shall check that the value of [Ecuc-](#page-125-1)[ParameterValue](#page-125-1) instances of [EcucParameterDef](#page-60-0)s with [postBuildVariant-](#page-51-2)[Value](#page-51-2) set to false within identical [EcucContainerValue](#page-120-4)s (the qualified [short-](#page-288-1)[Name](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0)

<span id="page-126-3"></span>**[TPS\_ECUC\_08047] The number of [EcucParameterValue](#page-125-1) instances in postbuild time updated ECU configurations** dECU configuration tools shall check that the number of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-60-0)s with [Pre-](#page-55-2)[Compile](#page-55-2) or [Link](#page-55-3) [multiplicityConfigClass](#page-51-3).[configClass](#page-54-0) in the [Variant-](#page-55-7)[PostBuild](#page-55-7) [multiplicityConfigClass](#page-51-3).[configVariant](#page-54-1) within identical [Ecuc-](#page-120-4)[ContainerValue](#page-120-4)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in ECU configu-

<span id="page-126-4"></span>**[TPS\_ECUC\_08048] The number of [EcucParameterValue](#page-125-1) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-60-0)s with [postBuildVari](#page-51-0)[antMultiplicity](#page-51-0) set to false within identical [EcucParameterValue](#page-125-1)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigura](#page-110-0)[tionValues](#page-110-0) is the same) is the same in all variation points bound at post-build time.c

<span id="page-126-0"></span>**[TPS\_ECUC\_08002] Introduction of new [EcucParamConfContainerDef](#page-42-0) instances in updated post-build configuration** dIf a new [EcucParamConfCon](#page-42-0)[tainerDef](#page-42-0) instance is introduced according to the [\[TPS\\_ECUC\\_08000\]](#page-40-4) in an updated post-build configuration, each [EcucParameterValue](#page-125-1) and [EcucReference-](#page-132-1)[Value](#page-132-1) within that [EcucParamConfContainerDef](#page-42-0) instance and its aggregated [EcucParamConfContainerDef](#page-42-0)s instanced in the role [subContainer](#page-43-0) may be assigned a new value and have arbitrary number of instances (if [upperMultiplicity](#page-49-0) is greater than [lowerMultiplicity](#page-49-1)) regardless of its [valueConfigClass](#page-52-2) and [multiplicityConfigClass](#page-51-3) ([PreCompile](#page-55-2), [Link](#page-55-3) or [PostBuild](#page-55-4)), respectively.c*()*

Example: HandleId value of an existing ComIPdu shall not be changed at post-build time as it is link-time configurable. However if a new ComIPdu instance is introduced at post-build time, it shall receive a new HandleId value. This basically means that [val](#page-52-2)[ueConfigClass](#page-52-2) and [multiplicityConfigClass](#page-51-3) are applicable only to parameters and references in container instances which already exist in the initial configuration

**[constr\_5502] Introduction of new [EcucParameterValue](#page-125-1)s of type [EcucFunc](#page-68-1)[tionNameDef](#page-68-1) at post-build time** dIn case a new [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-1) (see [\[TPS\\_ECUC\\_02033\]](#page-68-5)) is introduced at post-build time,

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

is the same) is the same in all variation points bound at post-build time.c*()*

time.c*()*

*()*

rations updated at post-build time.c*()*

<span id="page-126-1"></span>before the post-build updates.

127 of 295

it's value shall be one of the existing function names (e.g. callouts). This means that it

For the storage of values of parameters which do not have a numerical representation

**[TPS\_ECUC\_02126] Values for parameter types stored in the element [EcucTex-](#page-127-2)**

The actual value is stored in the element [value](#page-127-3) as [VerbatimString](#page-292-0) and shall conform to the definition of the ECU Configuration Parameter Definition which is referenced in the [definition](#page-125-2) element. The restrictions on the textual representation specified in section [2.3.5.4,](#page-66-0) section [2.3.5.5,](#page-67-0) section [2.3.5.6](#page-68-0) and section [2.3.5.7](#page-69-0) are applicable to

In case the value of the [EcucTextualParamValue](#page-127-2) shall be affected by the variant handling, the existence of the individual alternative [EcucTextualParamValue](#page-127-2) elements shall be made variant. The value element itself can not be affected by variant

<span id="page-127-3"></span>value [VerbatimString](#page-292-0) 1 attr Value of the parameter, not subject to variant handling. **Table 2.53: EcucTextualParamValue**

Example [2.34](#page-127-1) depicts the configuration description of definition type [EcucLinker-](#page-68-2)

**<DEFINITION-REF DEST=**"ECUC-LINKER-SYMBOL-DEF"**>**/AUTOSAR/EcucDefs/Rte/ Resource/Pim/RtePimInitializationSymbol**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

is not allowed to introduce new functions at post-build time.c*()*

<span id="page-127-4"></span>the element [EcucTextualParamValue](#page-127-2) shall be used.

• [EcucAbstractStringParamDef](#page-66-2) and its sub-classes

shall be stored in the element [EcucTextualParamValue](#page-127-2).c*()*

**[tualParamValue](#page-127-2)** d Values for parameter types

• [EcucEnumerationParamDef](#page-69-2)

the corresponding value specifications.

<span id="page-127-2"></span>*Class* **EcucTextualParamValue**

<span id="page-127-1"></span>[SymbolDef](#page-68-2) for example [2.14.](#page-68-3)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**Example 2.34**

128 of 295

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base ARObject*, *[EcucIndexableValue](#page-109-1)*, *[EcucParameterValue](#page-125-1) Attribute Type Mult. Kind Note*

**2.4.4.1.1 Examples of EcucTextualParamValue**

**<VALUE>**MyPimInitValuesLightMaster**</VALUE>**

handling.

<span id="page-127-0"></span>**2.4.4.1 Textual Parameter Value**

Example [2.35](#page-128-3) depicts the configuration description of definition type [EcucFunction-](#page-68-1)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

Example [2.36](#page-128-4) depicts the configuration description of definition type [EcucEnumera-](#page-69-2)

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

If the value of a configuration parameter shall be provided as subject to variant handling the element [EcucNumericalParamValue](#page-128-2) shall be used. The [value](#page-128-5) element of [EcucNumericalParamValue](#page-128-2) is defined as «atpVariation» (see section [2.3.4.1\)](#page-47-1).

**Table 2.54: EcucNumericalParamValue**

<span id="page-128-1"></span>**[TPS\_ECUC\_02142] Variable value of [EcucNumericalParamValue](#page-128-2).[value](#page-128-5)** d The value of [EcucNumericalParamValue](#page-128-2).[value](#page-128-5) is subject to variant handling.c*[\(RS\\_-](#page-22-15)*

— AUTOSAR CONFIDENTIAL —

<span id="page-128-2"></span>atpVariation: [\[RS\\_ECUC\\_00080\]](#page-22-15) **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-128-5"></span>value Numerical <sup>1</sup> attr Value which is subject to variant handling.

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

RteGeneration/RteGenerationMode**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-128-3"></span>[NameDef](#page-68-1) for example [2.15.](#page-68-4)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-128-4"></span>[tionParamDef](#page-69-2) for example [2.16.](#page-70-1)

**<VALUE>**CompatibilityMode**</VALUE>**

<span id="page-128-0"></span>**2.4.4.2 Numerical Parameter Value**

*Class* **EcucNumericalParamValue**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base ARObject*, *[EcucIndexableValue](#page-109-1)*, *[EcucParameterValue](#page-125-1) Attribute Type Mult. Kind Note*

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**Example 2.35**

**Example 2.36**

*[ECUC\\_00080\)](#page-22-15)*

129 of 295

**2.4.4.2.1 Examples of EcucNumericalParamValue**

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

<span id="page-129-1"></span>[ParamDef](#page-61-2) for example [2.11.](#page-62-5)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

<span id="page-129-2"></span>[gerParamDef](#page-63-0) for example [2.12.](#page-63-4)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-129-3"></span>[ParamDef](#page-65-0) for example [2.13.](#page-65-4)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

<span id="page-129-0"></span>**2.4.4.3 AddInfo Parameter Value**

Type [EcucAddInfoParamDef](#page-72-2) (see section [2.3.5.9\)](#page-72-0).

AUTOSAR Generic Structure Template [\[6\]](#page-14-5) for further information).c*()*

**<VALUE>**74.8**</VALUE>**

**<VALUE>**1**</VALUE>**

**Example 2.37**

**Example 2.38**

**Example 2.39**

130 of 295

Example [2.37](#page-129-1) depicts the configuration description of definition type [EcucBoolean-](#page-61-2)

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Example [2.38](#page-129-2) depicts the configuration description of definition type [EcucInte-](#page-63-0)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

Example [2.39](#page-129-3) depicts the configuration description of definition type [EcucFloat-](#page-65-0)

The only type-specific distinction for the values is the ECU Configuration Parameter

<span id="page-129-4"></span>**[TPS\_ECUC\_02123] The value of the parameter type [EcucAddInfoParamDef](#page-72-2)** d The value of the parameter type [EcucAddInfoParamDef](#page-72-2) shall be provided in the element [EcucAddInfoParamValue](#page-130-2). This allows the usage of formated text (see

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-FLOAT-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/ RunnableEntityMapping/SchedulingPeriod**</DEFINITION-REF>**

RteGeneration/RTE\_DEV\_ERROR\_DETECT**</DEFINITION-REF>**

*Class* **EcucAddInfoParamValue**

<span id="page-130-1"></span>[foParamDef](#page-72-2) for example [2.17.](#page-72-3)

**<ECUC-ADD-INFO-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-ADD-INFO-PARAM-VALUE>**

**Example 2.40**

**<VALUE> <P>**

**</P> </VALUE>**

elements.

131 of 295

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* This parameter corresponds to EcucAddInfoParamDef. *Base ARObject*, *[EcucIndexableValue](#page-109-1)*, *[EcucParameterValue](#page-125-1) Attribute Type Mult. Kind Note*

value DocumentationBlock <sup>1</sup> aggr Holds the content of the formated text.

**<L-1 L=**"EN"**>**Description of the Dtc 0815.**</L-1>**

<span id="page-130-0"></span>**2.4.5 References in the ECU Configuration Metamodel**

<span id="page-130-2"></span>**Table 2.55: EcucAddInfoParamValue**

Example [2.40](#page-130-1) depicts the configuration description of definition type [EcucAddIn-](#page-72-2)

**<DEFINITION-REF DEST=**"ECUC-ADD-INFO-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Dcm/Dtc**<**

Figure [2.28](#page-131-2) depicts the ECU Configuration Metamodel to reference other description

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucReferenceValue

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

> +referenceValue \* «atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+subContainer \*

ECU Configuration Parameter Definition ECU Configuration Parameter Values

<span id="page-131-2"></span>**Figure 2.28: Parameter references**

**[TPS\_ECUC\_03032] Generalization of all reference types** d The metamodel class [EcucAbstractReferenceValue](#page-131-1) acts as the generalization of all reference types in

**[TPS\_ECUC\_03039] [EcucAbstractReferenceValue](#page-131-1) [definition](#page-132-2) reference** d The reference [definition](#page-132-2) assigns the [EcucAbstractReferenceValue](#page-131-1)[23](#page-131-3) to the

<span id="page-131-0"></span>**[TPS\_ECUC\_03030] [EcucAbstractReferenceDef](#page-74-2)s with [lowerMultiplicity](#page-49-1)** < **1 and the effect on the corresponding [EcucAbstractReferenceValue](#page-131-1)s** d If a [EcucAbstractReferenceDef](#page-74-2) has specified a [lowerMultiplicity](#page-49-1) < 1 an according [EcucAbstractReferenceValue](#page-131-1) may be omitted in the ECU Configuration

Value description because of being treated as optional.c*[\(RS\\_ECUC\\_00055\)](#page-21-7)*

*Note* Abstract class to be used as common parent for all reference values in the ECU Configuration

<span id="page-131-1"></span>5

— AUTOSAR CONFIDENTIAL —

EcucIndexableValue EcucContainerValue

EcucCommonAttributes EcucAbstractReferenceDef

EcucChoiceReferenceDef

the ECU Configuration Value description.c*()*

*Class EcucAbstractReferenceValue* (abstract)

Description.

<span id="page-131-3"></span><sup>23</sup>and all its descendants

132 of 295

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue: Boolean [0..1]

EcucUriReferenceDef

EcucReferenceDef

EcucInstanceReferenceDef + destinationContext: String + destinationType: String

according [EcucAbstractReferenceDef](#page-74-2) it is depending on.c*()*

EcucAbstractExternalReferenceDef

+definition 1

EcucForeignReferenceDef + destinationType: String

AUTOSAR CP R19-11

EcucIndexableValue EcucAbstractReferenceValue

AtpFeature

«instanceRef» +value 1

EcucInstanceReferenceValue

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

Value subclasses in the ECU Configuration Parameter

1 ref Reference to the definition of this EcucAbstractReference

are mere design notes.

**Tags:**xml.sequenceOffset=-10

Definition.

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

**Table 2.56: EcucAbstractReferenceValue**

<span id="page-132-0"></span>**[TPS\_ECUC\_03027] [EcucReferenceValue](#page-132-1) provides the mechanism to reference model elements that are [Referrable](#page-288-0)** d The metamodel class [EcucRefer](#page-132-1)[enceValue](#page-132-1) provides the mechanism to reference to any model element of type [Re-](#page-288-0)

<span id="page-132-4"></span>**[TPS\_ECUC\_03028] [EcucReferenceValue](#page-132-1) describes [EcucReferenceDef](#page-75-0)s, [EcucChoiceReferenceDef](#page-76-1)s, and [EcucForeignReferenceDef](#page-77-1)s in the Ecu Configuration Value description** d [EcucReferenceValue](#page-132-1) provides the means to describe all kinds of reference definitions except an [EcucInstanceReferenceDef](#page-79-0),

**[TPS\_ECUC\_03029] [EcucChoiceReferenceDef](#page-76-1) translates to a [EcucRefer](#page-132-1)[enceValue](#page-132-1) in the ECU Configuration Value description** d A [EcucChoiceRef](#page-76-1)[erenceDef](#page-76-1) translates to a [EcucReferenceValue](#page-132-1) in the ECU Configuration Value description because the choice has to be resolved in that description. Therefore no

*Note* Used to represent a configuration value that has a parameter definition of type EcucAbstractReference Def (used for all of its specializations excluding EcucInstanceReferenceDef).

<span id="page-132-1"></span>**Table 2.57: EcucReferenceValue**

<span id="page-132-3"></span>**[TPS\_ECUC\_08049] The value of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractRe](#page-74-2)[ferenceDef](#page-74-2)s with [PreCompile](#page-55-2) or [Link](#page-55-3) [valueConfigClass](#page-52-2).[configClass](#page-54-0) in the [VariantPostBuild](#page-55-7) [valueConfigClass](#page-52-2).[configVariant](#page-54-1) within identical [Ecuc-](#page-120-4)[ContainerValue](#page-120-4)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

value [Referrable](#page-288-0) 1 ref Specifies the destination of the reference.

which is described by [\[TPS\\_ECUC\\_03033\]](#page-134-1) in more detail.c*()*

special configuration Value description type is introduced.c*()*

*Base ARObject*, *[EcucAbstractReferenceValue](#page-131-1)*, *[EcucIndexableValue](#page-109-1)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Class EcucAbstractReferenceValue* (abstract)

*Subclasses* [EcucInstanceReferenceValue,](#page-135-1) [EcucReferenceValue](#page-132-1) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[EcucIndexableValue](#page-109-1)*

<span id="page-132-2"></span>definition [EcucAbstractReference](#page-74-2) [Def](#page-74-2)

[ferrable](#page-288-0).c*[\(RS\\_ECUC\\_00072\)](#page-21-14)*

*Class* **EcucReferenceValue**

133 of 295

the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in ECU configu-

<span id="page-133-1"></span>**[TPS\_ECUC\_08050] The value of [EcucAbstractReferenceValue](#page-131-1) instances in different post-build variants** dECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractReferenceDef](#page-74-2)s with [postBuildVariantValue](#page-51-2) set to false within identical [EcucContainer-](#page-120-4)[Value](#page-120-4)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucMod](#page-110-0)[uleConfigurationValues](#page-110-0) is the same) is the same in all variation points bound at

<span id="page-133-2"></span>**[TPS\_ECUC\_08051] The number of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAb](#page-74-2)[stractReferenceDef](#page-74-2)s with [PreCompile](#page-55-2) or [Link](#page-55-3) [multiplicityConfigClass](#page-51-3)[.](#page-54-0) [configClass](#page-54-0) in the [VariantPostBuild](#page-55-7) [multiplicityConfigClass](#page-51-3).[config-](#page-54-1)[Variant](#page-54-1) within identical [EcucContainerValue](#page-120-4)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0) is the

<span id="page-133-3"></span>**[TPS\_ECUC\_08052] The number of [EcucAbstractReferenceValue](#page-131-1) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractReferenceDef](#page-74-2)s with [postBuildVariantMultiplicity](#page-51-0) set to false within identical [EcucParam](#page-125-1)[eterValue](#page-125-1)s (the qualified [shortName](#page-288-1) path starting from the [shortName](#page-288-1) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in all variation points

**[TPS\_ECUC\_02093] Referenced containers shall be part of the same [EcucVal](#page-108-3)[ueCollection](#page-108-3) as the reference itself** d If a [EcucAbstractReferenceValue](#page-131-1) references a container within some [EcucModuleConfigurationValues](#page-110-0) the referenced container shall be part of a [EcucModuleConfigurationValues](#page-110-0) which is

According to figure [2.24](#page-107-2) a [EcucModuleConfigurationValues](#page-110-0) is part of the [Ecuc-](#page-108-3)

The following examples will picture that [EcucReferenceValue](#page-132-1) can be used to represent most of the specializations of [EcucAbstractReferenceDef](#page-74-2) (namely [EcucReferenceDef](#page-75-0), [EcucChoiceReferenceDef](#page-76-1), and [EcucForeignRefer-](#page-77-1)

Example [2.41](#page-133-0) depicts the configuration description of definition type [EcucRefer-](#page-75-0)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Os/ OsApplication/OsAppScheduleTableRef**</DEFINITION-REF>**

same) is the same in ECU configurations updated at post-build time.c*()*

rations updated at post-build time.c*()*

post-build time.c*()*

bound at post-build time.c*()*

<span id="page-133-0"></span>[enceDef](#page-75-0) for example [2.18.](#page-75-3)

**<ECUC-REFERENCE-VALUE>**

[enceDef](#page-77-1)).

**Example 2.41**

134 of 295

itself part of the [EcucValueCollection](#page-108-3).c*()*

[ValueCollection](#page-108-3) if it is referenced with the [ecucValue](#page-108-4) role.

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/myOs/myOsScheduleTable1**</**

Example [2.42](#page-134-2) depicts the configuration description of definition type [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) for example [2.19.](#page-77-2) To illustrate the usage of a [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) in more detail, this example takes advantage of the fact that a PortPin may be used in several modes at once. Therefore it has multiple references

**<DEFINITION-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Port/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/mySpi/aSpiExternalDevice1**</**

Example [2.43](#page-134-3) depicts the configuration description of definition type [EcucForeign-](#page-77-1)

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Due to the formalization of prototypes in the AUTOSAR Templates (see [\[6\]](#page-14-5)) the reference to the instance of a prototype needs to declare the complete context in which the

**[TPS\_ECUC\_03033] [EcucInstanceReferenceValue](#page-135-1) provides the mechanism to reference an instance of a prototype** d The metamodel class [EcucIn](#page-135-1)[stanceReferenceValue](#page-135-1) provides the mechanism to reference to an actual instance of a prototype. This is achieved by specifying a relation with the stereotype

In figure [2.29](#page-135-2) the detailed modeling of the [EcucInstanceReferenceValue](#page-135-1)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<VALUE-REF DEST=**"FRAME"**>**/SystemDescription/SystemFrameNo42**</VALUE-REF>**

Communication/FrameMapping/SystemFrame**</DEFINITION-REF>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

<span id="page-134-2"></span>of different type.

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

<span id="page-134-1"></span>instance is residing.

135 of 295

<span id="page-134-3"></span>[ReferenceDef](#page-77-1) for example [2.20.](#page-78-2)

<span id="page-134-0"></span>**2.4.5.1 Instance Reference Values**

<<*instanceRef*>>.c*[\(RS\\_ECUC\\_00072\)](#page-21-14)*

<<*instanceRef*>> is specified.

PortPin/PortPinMode**</DEFINITION-REF>**

**Example 2.42**

**Example 2.43**

EcucAbstractReferenceValue

AtpInstanceRef

Configuration.

EcucInstanceReferenceValue

<span id="page-135-2"></span><span id="page-135-1"></span>AnyInstanceRef +value 1

**Figure 2.29: Instance Reference Value details**

value AtpFeature <sup>1</sup> iref InstanceReference representation in the ECU

**Table 2.58: EcucInstanceReferenceValue**

Example [2.44](#page-135-0) depicts the configuration description of definition type [EcucIn](#page-79-0)[stanceReferenceDef](#page-79-0) for example [2.21.](#page-80-0) As one can see in the example the reference value is decomposed of the context path of the instance and the reference to

**<DEFINITION-REF DEST=**"ECUC-INSTANCE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/ DataMappings/DataSRMapping/DataElementPrototypeRef**</DEFINITION-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/DoorFR**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"R-PORT-PROTOTYPE"**>**/DoorAntennaReceiver**</**

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AntennaStatus**</TARGET-REF>**

The usage of [ImplementationDataType](#page-282-0)s within an [AnyInstanceRef](#page-273-0) is described

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Class* **EcucInstanceReferenceValue**

**<ECUC-INSTANCE-REFERENCE-VALUE>**

**CONTEXT-ELEMENT-REF>**

**</ECUC-INSTANCE-REFERENCE-VALUE>**

**ELEMENT-REF>**

<span id="page-135-0"></span>the instance itself.

**<VALUE-IREF>**

**</VALUE-IREF>**

in detail in [\[6\]](#page-14-5).

136 of 295

**Example 2.44**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* InstanceReference representation in the ECU Configuration. *Base ARObject*, *[EcucAbstractReferenceValue](#page-131-1)*, *[EcucIndexableValue](#page-109-1)*

*Attribute Type Mult. Kind Note*

<span id="page-136-0"></span>**2.4.5.2 Representation of Symbolic Names**

shall have a symbolic name value defined.

<span id="page-136-5"></span>[destinationUri](#page-83-2).

<span id="page-136-1"></span>ules are shown here.

**Example 2.45**

137 of 295

**<CONTAINERS>**

the attribute [symbolicNameValue](#page-60-1) exists and is set to true.c*()*

associate the provided symbolic name[24](#page-136-3) to its actual value.c*()*

or module generator assigned the actual value.c*()*

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**myCorTst**</SHORT-NAME>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

<span id="page-136-3"></span><sup>24</sup>The one that is referenced to

**<ECUC-REFERENCE-VALUE>**

<span id="page-136-2"></span>**[constr\_3217] Symbolic name reference shall point only to containers with a symbolic name value defined** dIf an [EcucReferenceValue](#page-132-1) exists that refers in the role [definition](#page-132-2) to an [EcucAbstractInternalReferenceDef](#page-74-4) with the attribute [requiresSymbolicNameValue](#page-74-5) set to true, then the [EcucContainerValue](#page-120-4) that is the target of the reference shall refer to an [EcucParamConfContainerDef](#page-42-0) in the role [definition](#page-132-2) that contains a definition of an [EcucParameterDef](#page-60-0) where the attribute [symbolicNameValue](#page-60-1) exists and is set to true. The [EcucContainerValue](#page-120-4) shall define an [EcucParameterValue](#page-125-1) that refers to an [EcucParameterDef](#page-60-0) where

Note: In other words if a symbolic name reference points to a container this container

Please note that [\[constr\\_3217\]](#page-136-2) also applies to [EcucReferenceValue](#page-132-1)s of [Ecu](#page-83-1)[cUriReferenceDef](#page-83-1)s although the target of the reference is determined by matching

**[TPS\_ECUC\_03037] The [shortName](#page-288-1) of the referenced container provides the symbolic name in the implementation** d The [shortName](#page-288-1) of the referenced [des](#page-75-1)[tination](#page-75-1) is expected to be the provided symbolic name in the implementation later on. Therefore the code generator of the providing module has the responsibility to

<span id="page-136-4"></span>**[TPS\_ECUC\_02107] Values of parameters with the [symbolicNameValue](#page-60-1) set to TRUE that are assigned by the configuration editor or module generator shall be stored in the XML file** d Configuration parameter values which represent symbolic name values shall be stored in the corresponding XML file after the configuration editor

Example [2.45](#page-136-1) depicts the configuration description of definition type [EcucRefer](#page-75-0)[enceDef](#page-75-0) with [requiresSymbolicNameValue](#page-74-5) set to true for example [2.22.](#page-82-1) To give a better impression how the referencing mechanism and code generation may work the [EcucModuleConfigurationValues](#page-110-0) of the using and the providing mod-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/CorTst**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/CorTst/CorTstDemEventParameterRefs**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<SHORT-NAME>**Dem\_PLL\_lock\_error**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ CorTst/CorTstDemEventParameterRefs/CORTST\_E\_CORE\_FAILURE**</**

**<VALUE-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ECUC/myDem/

<span id="page-137-0"></span>**[TPS\_ECUC\_02108] Rule for the creation of #define symbols in the header file for parameters with the [symbolicNameValue](#page-60-1) set to TRUE** dThe values of [EcucParameterDef](#page-60-0)s with effective configuration class [PreCompile](#page-55-2) and [symbol](#page-60-1)[icNameValue](#page-60-1) set to TRUE shall be generated into the header file of the declaring

**–** the module implementation prefix {Mip} of the declaring BSW Module (ac-

• the [shortName](#page-288-1) of the [EcucParamConfContainerDef](#page-42-0) of the declaring module

• the [shortName](#page-288-1) of the [EcucContainerValue](#page-120-4) container which holds the sym-

Taking the specification requirements above the configuration snippet results in the according symbolic name definition in the header file of the providing Dem module:

Especially in case of production error reporting this pattern is used extensively: The integrator has the freedom to call the DemEventParameter container name arbitrarily. In general it is reasonable to name the DemEventParameter like the actual production error (e.g. FLS\_E\_ERASE\_FAILED), however there are use-cases where the same production error shall be reported for several instances / channels individually, thus it is required to distinguish between these different production error occurrences (e.g. FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1 where FRIF\_E\_NIT\_CH\_A is the production error name and \_CLUSTER\_1 encodes one specific FlexRay cluster). This needs to be kept in mind when accessing the production error symbolic name from the reporting module,

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

#define DemConf\_DemEventParameter\_CORTST\_E\_CORE\_FAILURE\_1 17

CORTST\_E\_CORE\_FAILURE\_1**</VALUE-REF>**

**–** or the apiServicePrefix for Complex Driver Modules

bolicNameValue configuration parameter value.

**DEFINITION-REF>**

module as #defines. The symbol shall be composed of

cording to BswModuleList [\[13\]](#page-14-12))

• followed by the literal "Conf\_" followed by

followed by "\_" followed by

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

• either

c*()*

...

...

e.g. FrIf shall call:

138 of 295

ComHandleId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

Dem\_SetEventStatus(DemConf\_DemEventParameter\_FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1, DEM\_EVENT\_STATUS\_PASSED);

In figure [2.30](#page-138-0) another example of a symbolic name value configuration setup is shown.

ComMPncComSignalRef: EcucReferenceDef requiresSymbolicNameValue = true

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

+destination

+destination

DbgComSignalRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 2.30: Example of ComSignal symbolic name definition**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

The example [2.46](#page-138-1) shows a possible value description for this definition.

+reference

<span id="page-138-0"></span>+reference

EcucDefs/Com/ComConfig**</DEFINITION-REF>**

**<SHORT-NAME>**myComConfig**</SHORT-NAME>**

**<SHORT-NAME>**PNC\_02**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<SHORT-NAME>**Debuging\_Sig5**</SHORT-NAME>**

ComConfig: EcucParamConfContainerDef

DbgAddInfoComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES>**

**<VALUE>**245**</VALUE>**

**<VALUE>**231**</VALUE>**

<span id="page-138-1"></span>**Example 2.46**

139 of 295

ComMPncComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**</ECUC-CONTAINER-VALUE>**

#define ComConf\_ComSignal\_PNC\_02 231

#define ComConf\_ComSignal\_Debuging\_Sig5 245

ComM: Com\_SendSignal(ComConf\_ComSignal\_PNC\_02, value)

**2.4.5.2.1 Invalid configuration due to symbolic name values**

Dgb: Com\_SendSignal(ComConf\_ComSignal\_Debuging\_Sig5, value)

[shortName](#page-288-1) according to [\[TPS\\_ECUC\\_02108\]](#page-137-0), the configuration is invalid.c*()*

This leads to the generation of the following definitions in the Com header file:

Such that the other BSW Modules - which include the Com header file - can call the

<span id="page-139-0"></span>**[TPS\_ECUC\_06074] Invalid configuration due to symbolic name values** dDue to the hierarchical structure of the [EcucParameterValue](#page-125-1)s or the existence of post-build variants, it is possible that the same [shortName](#page-288-1) is the base for multiple [symbol](#page-60-1)[icNameValue](#page-60-1) definitions. If the respective value is equal in all occurrences of the [shortName](#page-288-1) according to [\[TPS\\_ECUC\\_02108\]](#page-137-0), the generation of the #define shall only be done once. If the respective value is different in any of the occurrences of the

Example [2.31](#page-140-0) shows a valid and an invalid configuration due to the existence of post-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

Com module using these symbols:

build variations.

140 of 295

IcuConfigSet: EcucContainerValue

MyIcu2: EcucModuleConfigurationValues

> IcuChannel0: EcucContainerValue

> > IcuChannelId: EcucNumericalParamValue value = 1

> > > :VariationPoint

:PostBuildVariantCondition value = 1

:PostBuildVariantCriterion

IcuChannelId: EcucNumericalParamValue value = 0

:VariationPoint

:PostBuildVariantCondition value = 0

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

DEFINITION Valid Icu configuration Invalid Icu configuration

IcuConfigSet: EcucContainerValue

MyIcu1: EcucModuleConfigurationValues

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IcuConfigSet: EcucParamConfContainerDef

+container

+subContainer

IcuChannelId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

configuration.

141 of 295

+parameter

IcuChannel0: EcucContainerValue

:VariationPoint

IcuChannelId: EcucNumericalParamValue value = 0

:PostBuildVariantCondition value = 1

IcuChannelId: EcucNumericalParamValue value = 0

:VariationPoint

:PostBuildVariantCondition value = 0

The *valid* example in figure [2.31](#page-140-0) does lead to the following definition:

**figurations due to the existence of post-build variations**

#define IcuConf\_IcuChannel\_IcuChannel0 0

#define IcuConf\_IcuChannel\_IcuChannel0 0 #define IcuConf\_IcuChannel\_IcuChannel0 1

cal structure of the EcucParameterValues.

:PostBuildVariantCriterion

The *invalid* example in figure [2.31](#page-140-0) would possibly lead to the following definitions:

where a different value would be assigned to the same symbol. This is an invalid

Example [2.32](#page-141-0) and [2.33](#page-141-1) shows a valid and an invalid configuration due to the hierarchi-

— AUTOSAR CONFIDENTIAL —

<span id="page-140-0"></span>**Figure 2.31: SymbolicNameValues and the generation of #defines: valid and invalid con-**

Channel\_02: EcucContainerValue

Foo2: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 3

DEFINITION Valid CanNm Configuration

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 1

**Figure 2.32: SymbolicNameValues and the generation of #defines: valid configuration**

Channel\_01: EcucContainerValue

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 2

DEFINITION Invalid CanNm Configuration

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 1

**Figure 2.33: SymbolicNameValues and the generation of #defines: invalid configuration**

— AUTOSAR CONFIDENTIAL —

Channel\_01: EcucContainerValue

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 2

CanNmChannelConfig: EcucParamConfContainerDef

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId: EcucIntegerParamDef

**due to the hierarchical structure of the EcucParameterValues**

<span id="page-141-0"></span>min = 0 max = 65535 symbolicNameValue = true

CanNmChannelConfig: EcucParamConfContainerDef

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId: EcucIntegerParamDef

**due to the hierarchical structure of the EcucParameterValues**

<span id="page-141-1"></span>min = 0 max = 65535 symbolicNameValue = true

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

142 of 295

+parameter

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

AUTOSAR CP R19-11

Bar2: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 4

Channel\_02: EcucContainerValue

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 4

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 3

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The *valid* example in figure [2.32](#page-141-0) does lead to the following definition:

<span id="page-142-0"></span>**2.4.6 Derived Parameters in an ECU Configuration Description**

[terDef](#page-60-0) has a [EcucDerivationSpecification](#page-89-1).c*()*

formula the value is still available.

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

The *invalid* example in figure [2.33](#page-141-1) would possibly lead to the following definitions:

where different values would be assigned to the same symbol. The value 1 would be redefined to 3 and the value 2 would be redefined to 4. This is an invalid configuration.

<span id="page-142-2"></span>**[TPS\_ECUC\_03021] [EcucParameterDef](#page-60-0)s with [EcucDerivationSpecifica](#page-89-1)[tion](#page-89-1) result in a [EcucNumericalParamValue](#page-128-2) in the ECUC Value description** d Providing the configuration value for an instance of an [EcucParameterDef](#page-60-0) which has as [EcucDerivationSpecification](#page-89-1) results in a [EcucNumericalParam-](#page-128-2)

<span id="page-142-3"></span>**[TPS\_ECUC\_02125] Value of parameters with a defined derivation specification** d The value of a parameter shall be provided even when the defining [EcucParame-](#page-60-0)

In this way it is guaranteed that even when a tool does not support the derivation

With the storage of the value it is also possible to implement consistency checks

Example [2.47](#page-142-1) depicts the configuration description of derived parameters for example

whether the actually provided value matches the result of the derivation formula.

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Com/ ComConfig/ComGwMapping/CheckConsistency**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2

#define CanNmConf\_CanNmRxPdu\_Foo2 3 #define CanNmConf\_CanNmTxPdu\_Bar2 4

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2 #define CanNmConf\_CanNmRxPdu\_Foo 3 #define CanNmConf\_CanNmTxPdu\_Bar 4

[Value](#page-128-2).c*()*

<span id="page-142-1"></span>[2.24.](#page-96-1)

**Example 2.47**

143 of 295

<span id="page-143-0"></span>**2.4.7 Using Variant Handling to Cope with Several Binding Times in the ECU**

The goal of this feature is to provide modeling support to handle several binding times of the ECU Configuration Value Description in one model. The idea is to utilize Variant Handling approach to allow different values and/or different number of instances of certain configuration parameters in different variation points bound at post-build time (referred to as post-build variants). In order to achieve this, at least one [PostBuildVariantCriterion](#page-287-0) shall be declared in order to define a common selecting element for different post-build variants. The variants are specified using different [PostBuildVariantCriterionValue](#page-287-1)s. An example of one criterion with

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

<span id="page-143-1"></span>**[TPS\_ECUC\_08011] Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW modules with different post-build variants** dFor the name mangling of symbols of different post-build variants (configuration sets) of one BSW module, the

where <Mip> is the module implementation prefix according to [SWS\_BSW\_00102], <[PredefinedVariant](#page-288-2).[shortName](#page-288-1)> is the [shortName](#page-288-1) of the [PredefinedVari](#page-288-2)[ant](#page-288-2) referenced by [EcucPostBuildVariantRef](#page-169-1) reference in the [EcucPostBuild-](#page-168-1)

In case of pure post-build configuration without post-build variants, the optional suffix

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Configuration Value Description**

**<SHORT-NAME>**PostBuildConfigSet**</SHORT-NAME>**

**<SHORT-NAME>**PostBuildVariants**</SHORT-NAME> <POST-BUILD-VARIANT-CRITERION-VALUES> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> </POST-BUILD-VARIANT-CRITERION-VALUES> </POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

[Variants](#page-168-1) container of the respective module.

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

<Mip>\_ConfigType <Mip>\_Config[\_<PredefinedVariant.shortName>]

\_<PredefinedVariant.shortName> shall be omitted.c*[\(RS\\_ECUC\\_00086\)](#page-22-16)*

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

<span id="page-143-2"></span>two values is shown in [2.48:](#page-143-2)

**<POST-BUILD-VARIANT-CRITERION>**

**</POST-BUILD-VARIANT-CRITERION>**

**<VALUE>**1**</VALUE>**

**<VALUE>**2**</VALUE>**

following pattern shall be used:

144 of 295

**Example 2.48**

AdcChannelResolution: EcucIntegerParamDef

(from ADC)

AdcChannelId: EcucIntegerParamDef

AdcDevErrorDetect: EcucBooleanParamDef defaultValue = false (from ADC)

(from ADC)

AdcChannelLimitCheck: EcucBooleanParamDef

(from ADC)

upperMultiplicity = 1 lowerMultiplicity = 0 min = 1 max = 63

lowerMultiplicity = 0 upperMultiplicity = 1

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

min = 0 max = 1024

+parameter

+parameter

+parameter

+parameter

<span id="page-144-0"></span>**2.4.7.1 Example of ECU configuration using Variant Handling**

part of the Adc module configuration parameters is taken (see Figure [2.34\)](#page-144-1).

AdcChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AdcGeneral: EcucParamConfContainerDef (from ADC)

(from ADC)

**Figure 2.34: Example of Parameters Configuration Using Variant Handling**

The AdcDevErrorDetect parameter of the AdcGeneral container and the Adc-ChannelLimitCheck parameter of the AdcChannel container shall have the same value in all post-build variants (i.e. [postBuildVariantValue](#page-51-2) is set to false) while the AdcChannelId and the AdcChannelResolution parameters of the AdcChannel container can have different values in different post-build variants (i.e. [post-](#page-51-2)[BuildVariantValue](#page-51-2) is set to true). All parameters shall have the same number of instances in different post-build variants (i.e. [postBuildVariantMultiplicity](#page-51-0) is set to false). The container AdcGeneral cannot change its number of instances between different variants (i.e. [postBuildVariantMultiplicity](#page-40-1) attribute set to false) while the container AdcChannel can (i.e. [postBuildVariantMultiplic-](#page-40-1)

<span id="page-144-1"></span>+subContainer

<span id="page-144-2"></span>[ity](#page-40-1) attribute set to true). This is depicted in Example [2.49.](#page-144-2)

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-MODULE-DEF UUID=**"ECUC:c03229fe-4dca-445e-a47c-1ae11e6c1832"**>**

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-POST-BUILD**</SUPPORTED-CONFIG-VARIANT> <SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG-VARIANT**

— AUTOSAR CONFIDENTIAL —

+container

Adc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

(from ADC)

AdcConfigSet: EcucParamConfContainerDef

+container

+subContainer

**Example 2.49**

**>**

145 of 295

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

**</SUPPORTED-CONFIG-VARIANTS>**

(from ADC)

AdcHwUnit: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from ADC)

This section contains an example of how ECU configuration parameters with [post-](#page-51-2)[BuildVariantValue](#page-51-2) and [postBuildVariantMultiplicity](#page-51-0) attributes set to true or false inside containers with [postBuildVariantMultiplicity](#page-40-1) attribute set to true / false can be configured using Variant Handling. As an example, a

**<CONTAINERS>**

dfb10b76e50d"**>**

**<SUB-CONTAINERS>**

-95ae94b248d8"**>**

**MULTIPLICITY>**

**<PARAMETERS/> <SUB-CONTAINERS>**

**<!-- Container Definition: AdcConfigSet -->**

**<SHORT-NAME>**AdcConfigSet**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<!-- Container Definition: AdcHwUnit -->**

**<SHORT-NAME>**AdcHwUnit**</SHORT-NAME>**

a41-2bf12e38403d"**>**

**INFINITE>**

**<PARAMETERS>**

**MULTIPLICITY>**

-559b7a1427f2"**>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<!-- Container Definition: AdcChannel -->**

**<SHORT-NAME>**AdcChannel**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<!-- PARAMETER DEFINITION: AdcChannelId -->**

**<SHORT-NAME>**AdcChannelId**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<SYMBOLIC-NAME-VALUE>**false**</SYMBOLIC-NAME-VALUE>**

**<!-- PARAMETER DEFINITION: AdcChannelLimitCheck --> <ECUC-BOOLEAN-PARAM-DEF UUID=**"ECUC:6c8938e0-f362-4cdc

**<SHORT-NAME>**AdcChannelLimitCheck**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES>**

**</ECUC-INTEGER-PARAM-DEF>**

-8711-6d4b429215b3"**>**

**<MAX>**1024**</MAX> <MIN>**0**</MIN>**

**<DESC>**

146 of 295

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:fc6e0617-8c73-4b71-b09e-

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:c67e7c58-3daf-455b-a213

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE> <POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:bfd7d43b-017d-4755-9

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<ECUC-INTEGER-PARAM-DEF UUID=**"ECUC:482b876b-9787-4e46-875a

**<POST-BUILD-VARIANT-VALUE>**true**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-**

**<L-2 L=**"EN"**>**Enables or disables limit checking for an

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

ADC channel.**</L-2>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**VARIANT-MULTIPLICITY>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**VARIANT-MULTIPLICITY>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

— AUTOSAR CONFIDENTIAL —

**<VALUE-CONFIG-CLASSES>**

147 of 295

**</ECUC-BOOLEAN-PARAM-DEF>**

ba767591baf1"**>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<SYMBOLIC-NAME-VALUE>**false**</SYMBOLIC-NAME-VALUE>**

**<!-- PARAMETER DEFINITION: AdcChannelResolution -->**

**<SHORT-NAME>**AdcChannelResolution**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-**

**<CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**<POST-BUILD-VARIANT-VALUE>**true**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<ECUC-INTEGER-PARAM-DEF UUID=**"ECUC:c05e44f5-f418-4772-9ed3-

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-VALUE>**false**</POST-BUILD-VARIANT-VALUE**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**</DESC>**

**>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:da0aaff6-3ed6-4a15-824e-

**<ECUC-BOOLEAN-PARAM-DEF UUID=**"ECUC:db321b92-621a-4a62-8778-09

**<POST-BUILD-VARIANT-VALUE>**false**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

The parameters with fixed value in all post-build variants inside containers with fixed number of instances are provided normally inside the container structure they are de-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</VALUE-CONFIG-CLASSES>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MAX>**63**</MAX> <MIN>**1**</MIN>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<!-- Container Definition: AdcGeneral -->**

**<SHORT-NAME>**AdcGeneral**</SHORT-NAME>**

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

<span id="page-147-0"></span>fined in (see AdcDevErrorDetect parameter in Example [2.50\)](#page-147-0).

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES>**

**</ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**Example 2.50**

148 of 295

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<!-- PARAMETER DEFINITION: AdcDevErrorDetect -->**

**<SHORT-NAME>**AdcDevErrorDetect**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<SYMBOLIC-NAME-VALUE>**false**</SYMBOLIC-NAME-VALUE>**

**</PARAMETERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</SUB-CONTAINERS>**

dc32f3a8bd93"**>**

b8845d8f2c"**>**

**<PARAMETERS>**

**<CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**<SYMBOLIC-NAME-VALUE>**false**</SYMBOLIC-NAME-VALUE>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**theAdc**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS/> </ECUC-CONTAINER-VALUE>**

**<VALUE>**1**</VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**theAdc**</SHORT-NAME>**

**<SHORT-NAME>**myHwUnit**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

AdcConfigSet/AdcHwUnit**</DEFINITION-REF>**

**<SHORT-NAME>**myChannel1**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**0**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS>**

149 of 295

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<SHORT-NAME>**myGeneralValue**</SHORT-NAME>**

AdcGeneral**</DEFINITION-REF>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**VARIANT> <CONTAINERS>**

**</CONTAINERS>**

<span id="page-148-0"></span>Example [2.51\)](#page-148-0).

**Example 2.51**

**<CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF> <IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-POST-BUILD**</IMPLEMENTATION-CONFIG-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/EcucDemo/Adc/

AdcGeneral/AdcDevErrorDetect**</DEFINITION-REF>**

Similarly, the parameters with fixed value in all post-build variants inside containers with possible different number of instances in different variants (i.e. [postBuildVari](#page-40-1)[antMultiplicity](#page-40-1) is set to true) also do not need to be duplicated in every variant. Instead they should be defined only once which also guarantees that the value of these parameters are the same in all variants (see AdcChannelLimitCheck parameter in

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**</ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-149-0"></span>variants, left and right, in Example [2.52\)](#page-149-0)..

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<SHORT-NAME>**myHwUnit**</SHORT-NAME>**

AdcConfigSet/AdcHwUnit**</DEFINITION-REF>**

**<SHORT-NAME>**myChannel1**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

> **CRITERION-REF> <VALUE>**1**</VALUE>**

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

> **CRITERION-REF> <VALUE>**2**</VALUE>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

— AUTOSAR CONFIDENTIAL —

**<!-- PostBuildFrontLeft --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<VARIATION-POINT>**

**</VARIATION-POINT> <VALUE>**10**</VALUE>**

**<VARIATION-POINT>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</DEFINITION-REF>**

However for parameters which may have different value in different post-build variants (i.e. [postBuildVariantValue](#page-51-2) is set to true), the [PostBuildVariantCrite](#page-287-0)[rion](#page-287-0) shall be referenced in order to define the common selector. A specific value for the selector is defined for each post-build variant to specify to which variant this parameter value is associated to (see AdcChannelResolution parameter in two post-build

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

**</CONTAINERS>**

**Example 2.52**

150 of 295

**</VARIATION-POINT> <VALUE>**40**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**theAdc**</SHORT-NAME>**

**<SHORT-NAME>**myChannel5**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

> **<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<VALUE>**2**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VARIATION-POINT>**

**</VARIATION-POINT> <VALUE>**30**</VALUE>**

151 of 295

**<VALUE>**1**</VALUE>**

**<VALUE>**5**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

<span id="page-150-0"></span>[2.53\)](#page-150-0).

**Example 2.53**

**<CONTAINERS>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

If one container shall be used in all post-build variants (e.g. because there are precompile configurations pointing to this container), it shall not define a variation point and thus indicate its "pre-compile" nature. In case a container exists only in some post-build variants, it shall define a variation point. Also all included elements shall then define the respective variation point (see AdcChannel container in Example

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/

AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelId**</DEFINITION-REF**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION" **>**/EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution**</**

— AUTOSAR CONFIDENTIAL —

**</PARAMETER-VALUES> <VARIATION-POINT>**

**</VARIATION-POINT> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

152 of 295

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<VALUE>**2**</VALUE>**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/ EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-152-0"></span>**3 ECU Configuration Parameter Definition SWS**

In this section several aspects of applying the ECU Configuration Specification to

The ECU Configuration Parameter Definitions are distributed over the BSW SWS documents. How these parameters are specified in the documents is described in section

How the AUTOSAR COM-Stack is configured from an inter-module perspective is de-

The goal of this section is to describe how the ECU Configuration Parameter Definitions of BSW modules are specified in the SWS documents. Therefore there is not necessarily a simple translation of the ECU Configuration Parameter's values in the ECU Configuration Value description (XML file) into the module's configuration (header file). It is the duty of the module's generation tool to transform the configuration information

The ECU Configuration Parameter Definitions are formalized in an UML model. This UML model is used to partly generate the specification tables of the BSW SWS and to

Some formalization patterns have been applied when developing the ECU Configura-

• *Modified parameter names*: Due to the limitations imposed by the AUTOSAR XML format (32 character limit starting with a letter, etc.) the names of parameters and containers have been redefined. Also a different naming schema has been applied. The original names from the SWS are provided in this document

• *Added parameter multiplicities*: In the original tables from the BSW SWS there is no possibility to specify the optionality and multiplicity of parameters. The param-

• *Added references*: To allow a better interaction of the configuration Value descriptions of several modules references between the configuration have been

<span id="page-152-2"></span><sup>1</sup>The generation from the UML model is only one way to create the ECU Configuration Parameter Definition XML file. ECUC Parameters can be defined by any other method as long as an AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

generate the ECU Configuration Parameter Definition XML file. [1](#page-152-2)

**implications**

scribed in section [3.4.](#page-183-0)

[3.1.](#page-152-1)

AUTOSAR specifications are described.

<span id="page-152-1"></span>**3.1 Formalization aspects**

from the XML file into a header file.

eter multiplicities have been added.

conforming ECUC Parameter Definition XML file is created.

• *Harmonized parameter types*:

tion Parameter Definition:

as well.

introduced.

153 of 295

**–** Boolean: Some parameters have been defined as enumeration or #define where the actual information stored is of type boolean. In those cases

**–** Float: Some parameters store a time value as integer where it is stated that this is a time in e.g. micro-seconds. If the time specified is an absolute time it has been formalized as a float in seconds. If the time is a factor of

The configuration parameters are structured into containers which can hold parameters, references and other containers. Beside the graphical visualization in UML dia-

In the following table one container is specified which holds two parameters and also

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** X VARIANT-LINK-TIME,

they have been modeled as boolean.

<span id="page-153-0"></span>**3.1.1 ECU Configuration Parameter Definition table**

two additional containers as an example.

**Parent Container** [ContainerName](#page-153-1) **Description** Parameter description

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

154 of 295

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_MA\_00001] **Container Name** ContainerName

**Parent Container** aggregatingContainerName **Description** Container description

<span id="page-153-1"></span>true

**Name** ParameterName1 [ECUC\_MA\_00002]

some given time-base the integer is preserved.

grams, tables are used to specify the structure of the parameters.

**Name** ParameterName2 [ECUC\_MA\_00003]

**Parent Container** [ContainerName](#page-153-1) **Description** Parameter description

**Type** EcucIntegerParamDef

true

true

**Container Name Multiplicity Scope / Dependency** Container1 0..1 Optional sub-container Container2 0..\* Optional sub-container

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

For a detailed description of the elements in the tables please refer to chapter [2.](#page-24-0)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

155 of 295

**Range** 0 .. 64

**Scope / Dependency** scope: local

<span id="page-155-0"></span>**3.2 AUTOSAR Stack Overview**

modules. This architecture is depicted in figure [3.1.](#page-155-1)

The software architecture of an AUTOSAR ECU has been divided into several parts to allow independent modules with clean definitions of the interfaces between the different

<span id="page-155-1"></span>**Figure 3.1: ECU Architecture Overview [\[14\]](#page-14-13)**

The Application SW-Components are located at the top and can gain access to the

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

rest of the ECU and also to other ECUs only through the RTE.

156 of 295

Misc + CryIf + CryptoDrv + Cdd + CorTst + EcuC + Dlt + FlsTst + GPT + MCU + RamTst + MemMap + KeyM + IKE

ArtiDefs + Arti + ArtiGeneric + ArtiHardware + ArtiOs

AUTOSARParameterDefinition: EcucDefinitionCollection

IO

+ ADC + DIO + ICU + Ocu + PORT + PWM + SPI

COM-Stack + SecOC + Mirror + Can + Com + LdCom + Ethernet + FlexRay + IpduMplex + J1939 + Lin + PduR + Xcp

Services

+ HTTMSS + Tm + Xfrm + Crc + Csm + Dcm + Dem + Det + FiM + OS + StbM + Watchdog

> Mode\_Mgm + BswM + ComM + EcuM

between different ECUs.

ries, namely Flash and EEPROM.

drivers.

157 of 295

[3.2.](#page-156-0)

+ NetworkManagement

Memory + EA + EEPROM + FEE + Flash + MemoryInterface

> <span id="page-156-0"></span>+ Nvm + BndM

**Figure 3.2: AUTOSAR Parameter Definition Overview**

The RTE provides the encapsulation of communication and basic services to the Application SW-Components, so it is possible to map the Application SW-Components

The Basic Software Modules are located below the RTE. The Basic Software itself is divided into the subgroups: System Services, Memory, Communication and IO HW-

Among other, the Operating System (OS), the Watchdog manager and the Diagnostic

The Memory subgroup contains modules to provide access to the non-volatile memo-

In the Communication subgroup the whole AUTOSAR communication stack (COM-Stack) is specified including the COM, Network Management and the communication

The top-level structure of the AUTOSARParameterDefinition is shown in figure

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Abstraction. The Complex Drivers are also located below the RTE.

services are located in the System Services subgroup.

AUTOSAR CP R19-11

Rte: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

The container AUTOSARParameterDefinition is the top-level element of the AUTOSAR ECU Configuration Parameter Definition structure. Inside this container references to the diverse configuration container definitions for the different SW modules

The upper multiplicities defined in the context of each [EcucModuleDef](#page-36-0) directly impact the instantiation of the specific modules. If [EcucModuleDef](#page-36-0).[upperMultiplicity](#page-49-0) is set to 1 this means that the respective module can only appear once in an AUTOSAR BSW stack. If the value of [EcucModuleDef](#page-36-0).[upperMultiplicity](#page-49-0) is greater than 1

**ECU Conf. Description** Top level container for the definition of AUTOSAR configuration

are contained in this container.

ArtiGeneric 0..1 The ArtiGeneric contains definitions for generic

Adc 0..1 Configuration of the Adc (Analog Digital Conversion) module. Arti 0..1 The Arti Module contains all parameters for ARTI that

module. ArtiHardware 0..1 The ArtiHardware Module contains ARTI extensions to

ArtiOs 0..1 The ArtiOs Module contains ARTI extensions to the

BndM 0..1 Configuration of the BulkNvDataManager module. BswM 0..1 Configuration of the BswM (Basic SW Mode Manager) module. Can 0..\* This container holds the configuration of a single CAN Driver. CanIf 0..1 This container includes all necessary configuration

CanNm 0..1 Configuration Parameters for the Can Nm module.

CanTp 0..1 Configuration of the CanTp (CAN Transport Protocol) module. CanTrcv 0..\* Configuration of the CanTrcv (CAN Transceiver driver) module. Cdd 0..\* The CDD module describes the minimal requirements

modules.

— AUTOSAR CONFIDENTIAL —

Manager) module.

Com 0..1 Configuration of the AUTOSAR COM module. ComM 0..1 Configuration of the ComM (Communications

CorTst 0..1 Configuration of the CorTst module.

CanTSyn 0..1 Configuration of the Synchronized Time-base

CanSM 0..1 Configuration of the CanSM module

parameters. All of the parameter definitions for the different modules

are filled by the generators (OS, RTE, ...).

sub-containers according the CAN Interface

Manager (StbM) module with respect to global time

that are necessary for the configuration of a CDD with

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

respect to the surrounding standardized BSW

the EcucHardware module.

EcucDefs/Os module.

configuration structure.

handling on CAN.

objects, i.e. not belonging to a standard AUTOSAR

(i.e. 0..\*) the module can be multiply instantiated.

**ECU Conf. Name** AUTOSARParameterDefinition

**Module Name Multiplicity Scope / Dependency**

are defined.

**ECU Conf. SWS Item**

**Included Modules**

158 of 295

notification. On one side the application functions are specified and in general it can be decided whether Dlt

module. The module shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a 'virtually'

EEPROM driver) module. Its multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template. When no EEPROM driver is present then

Manager (StbM) module with respect to global time

driver) module. Its multiplicity describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no flash

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

driver is present then the multiplicity is 0.

shall be called at each call of Det.

unlimited number of erase cycles.

global configuration information.

Crc 0..1 Configuration of the Crc (Crc routines) module.

Crypto 0..\* Configuration of the Crypto (CryptoDriver) module Csm 0..1 Configuration of the Csm (CryptoServiceManager) module. Dcm 0..1 Configuration of the Dcm (Diagnostic Communications

Dem 0..1 Configuration of the Dem (Diagnostic Event Manager) module. Det 0..1 Det configuration includes the functions to be called at

DoIP 0..1 Configuration of the DoIP (Diagnostic over IP) module.

EcuC 0..1 Virtual module to collect ECU Configuration specific /

the multiplicity is 0.

handling on Ethernet.

EcuM 0..1 Configuration of the EcuM (ECU State Manager) module.

Eth 0..\* Configuration of the Eth (Ethernet Driver) module. EthIf 0..1 Configuration of the EthIf (Ethernet Interface) module.

EthSwt 0..\* Configuration of the EthSwt (Ethernet Switch Driver) module.

EthTrcv 0..\* Configuration of Ethernet Transceiver Driver module Fee 0..1 Configuration of the Fee (Flash EEPROM Emulation) module. FiM 0..1 Configuration of the FiM (Function Inhibition Manager) module. Fls 0..\* Configuration of the Fls (internal or external flash

Fr 0..\* Configuration of the Fr (FlexRay driver) module. FrArTp 0..1 Configuration of the FrArTp (FlexRay Transport

Protocol) module.

— AUTOSAR CONFIDENTIAL —

EthSM 0..1 Configuration of the Ethernet State Manager

EthTSyn 0..1 Configuration of the Synchronized Time-base

Eep 0..\* Configuration of the Eep (internal or external

Dio 0..1 Configuration of the Dio (Digital IO) module.

Ea 0..1 Configuration of the Ea (EEPROM Abstraction)

Dlt 0..1

FlsTst 0..1

159 of 295

Manager) module.

CryIf 0..1 Configuration of the Crypto Interface.

FrIf 0..1 Configuration of the FrIf (FlexRay Interface) module.

FrTSyn 0..1 This represents the specific configuration variant for

FrTp 0..1 Configuration of the FlexRay Transport Protocol

FrTrcv 0..\* Configuration of the FrTrcv (FlexRay Transceiver

Gpt 0..1 Configuration of the Gpt (General Purpose Timer) module. HTTMS 0..1 Configuration of the Hardware Test Management start

Icu 0..1 Configuration of the Icu (Input Capture Unit) module. IpduM 0..1 Configuration of the IpduM (Ipdu Multiplexer) module.

J1939Nm 0..1 Configuration of the J1939 Network Management module.

J1939Rm 0..1 Configuration of the J1939 Request Manager. J1939Tp 0..1 Configuration of the J1939Tp (J1939 Transport

IKE 0..1 Description for the Internet Key Exchange.

J1939Dcm 0..1 The SAE J1939 Dcm module

the TSyn on Flexray.

driver) module.

Protocol) module.

KeyM 0..1 Configuration of the Mcu (Microcontroller Unit) module. LdCom 0..1 Configuration of the AUTOSAR LdCom module. Lin 0..\* Configuration of the Lin (LIN driver) module. LinIf 0..1 Configuration of the LinIf (LIN Interface) module. LinSM 0..1 Configuration of the Lin State Manager module. LinTp 0..1 Configuration of the LIN Transport Protocol. LinTrcv 0..\* Configuration of LIN Transceiver Driver module

Mcu 0..1 Configuration of the Mcu (Microcontroller Unit) module. MemIf 0..1 Configuration of the MemIf (Memory Abstraction

MemMap 0..1 Configuration of the Memory Mapping and Compiler

Nm 0..1 The Generic Network Management Interface module NvM 0..1 Configuration of the NvM (NvRam Manager) module. Ocu 0..1 Configuration of Ocu (Output Compare Unit) module. Os 0..1 Configuration of the Os (Operating System) module. PduR 0..1 Configuration of the PduR (PDU Router) module.

Pwm 0..\* Configuration of Pwm (Pulse Width Modulation) module.

Rte 0..1 Configuration of the Rte (Runtime Environment) module. Sd 0..1 Configuration of the Service Discovery module.

SoAd 0..1 Configuration of the SoAd (Socket Adaptor) module.

Spi 0..1 Configuration of the Spi (Serial Peripheral Interface) module.

— AUTOSAR CONFIDENTIAL —

Mirror 0..1 Configuration of the Bus Mirroring module.

Port 0..1 Configuration of the Port module.

SecOC 0..1 Configuration of the SecOC

160 of 295

RamTst 0..1 Configuration of the RamTst module.

SomeIpTp 0..1 Configuration of the SomeIpTp module.

Interface) module.

Abstraction module.

(SecureOnboardCommunication) module.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

module according to ISO 10681-2.

up and shutdown (HTMSS) module.

FrSM 0..1 Configuration of the FlexRay State Manager

FrNm 0..1 The Flexray Nm module

StbM 0..1 Configuration of the Synchronized Time-base

Tm 0..1 Configuration of the Time Service module.

V2xFac 0..1 Configuration of the V2xFac module.

Xcp 0..1 Configuration of the XCP module

UdpNm 0..1

Xfrm 0..\*

161 of 295

TcpIp 0..1 Configuration of the TcpIp (TCP/IP stack) module.

V2xBtp 0..1 Configuration of the V2xBtp (Vehicle-2-X Basic

V2xGn 0..1 Configuration of the V2xGn (Vehicle-2-X Geo

V2xM 0..1 Configuration of the V2xM (V2XManagement) module. WEth 0..\* Configuration of the WEth (Wireless Ethernet Driver) module. WEthTrcv 0..\* Configuration of Ethernet Transceiver Driver module Wdg 0..\* Configuration of the Wdg (Watchdog driver) module. WdgIf 0..1 Configuration of the WdgIf (Watchdog Interface) module. WdgM 0..1 Configuration of the WdgM (Watchdog Manager) module.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Manager (StbM) module.

Transport) module.

Networking) module.

<span id="page-161-0"></span>**3.3 Virtual Module EcuC**

**Module Name** EcuC

**Module SWS Item** ECUC\_EcuC\_00008

**SWS Item** [ECUC\_EcuC\_00061]

**Container Name Multiplicity Scope / Dependency**

**Container Name** EcucConfigSet

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

**Included Containers**

162 of 295

<span id="page-161-1"></span>true

**Container Name Multiplicity Scope / Dependency**

[EcucHardware](#page-162-1) 0..1 Hardware definition of this Ecu.

Parameter Definition.

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

In the configuration of an ECU there is information which needs to be shared between multiple BSW Modules. Since it can not be defined who owns this shared information the *virtual* module [EcuC](#page-161-1) has been introduced to the AUTOSAR ECU Configuration

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

and sub containers of the global PduCollection.

initialization of BSW modules will be

generation of ASAM MCD file.

The PredefinedVariants linked inside this container will determine how many PostBuildSelectableVariants exist. If this container exist the name pattern for

<Mip>\_Config\_<PredefinedVariant.shortName>. If this

definition of values for SwSystemconst which shall be applied when resolving the variability during ECU

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

container does not exist the name pattern for initialization of BSW modlues will be <Mip>\_Config.

**Module Description** Virtual module to collect ECU Configuration specific / global configuration information.

[EcucConfigSet](#page-161-2) 0..1 This container contains the configuration parameters

[EcucPartitionCollection](#page-164-0) 0..1 Collection of Partitions defined for this ECU. [EcucPostBuildVariants](#page-168-1) 0..1 Collection of toplevel PostBuildSelectable variants.

[EcucUnitGroupAssignment](#page-171-1) 0..1 Collection of UnitGroup references to support the

**Description** This container contains the configuration parameters and sub containers of the global PduCollection.

[EcucPduCollection](#page-173-0) 0..1 Collection of all Pdu objects flowing through the

Com-Stack.

— AUTOSAR CONFIDENTIAL —

[EcucVariationResolver](#page-170-0) 0..1 Collection of PredefinedVariant elements containing

<span id="page-161-2"></span>Configuration.

<span id="page-162-0"></span>**3.3.1 Hardware description**

EcucHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

in hardware.

[EcucHardware](#page-162-1) has been introduced.

In order to allow the unique description and access to hardware resources the

One section of the [EcucHardware](#page-162-1) is concerned with the definition of computation cores and the assignment of unique [EcucCoreId](#page-162-2)s to these cores. Additionally it is possible to refer to the Ecu Resource Template [HwElement](#page-279-0) which represents the core

> EcucCoreId: EcucIntegerParamDef

<span id="page-162-1"></span>upperMultiplicity = 1 lowerMultiplicity = 0 destinationType = HW-ELEMENT

EcucCoreHwRef: EcucForeignReferenceDef

**Figure 3.3: Description of ECU Hardware**

— AUTOSAR CONFIDENTIAL —

min = 0 max = 65535

+reference

**SWS Item** [ECUC\_EcuC\_00056]

**SWS Item** [ECUC\_EcuC\_00057] **Container Name** EcucCoreDefinition **Parent Container** [EcucHardware](#page-162-1)

**Parent Container** [EcucCoreDefinition](#page-162-3) **Description** ID of the core.

**Type** EcucIntegerParamDef

**Description** Hardware definition of this Ecu.

**Container Name Multiplicity Scope / Dependency**

**Description** Definition of one Core on this Ecu.

**Name** EcucCoreId [ECUC\_EcuC\_00058]

[EcucCoreDefinition](#page-162-3) 0..\* Definition of one Core on this Ecu.

**Container Name** EcucHardware

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

163 of 295

**Range** 0 .. 65535

**Included Containers**

+parameter

AUTOSAR CP R19-11

ARElement HwDescriptionEntity HwElement

Ecu Resource Template

+destination

<span id="page-162-3"></span><span id="page-162-2"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-163-0"></span>**3.3.2 Definition of Partitions**

has been introduced into the EcuC virtual Module.

tions restricts the runnable to task mapping as shown in figure [3.4.](#page-164-2)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

164 of 295

**Multiplicity** 0..1

false

**Name** EcucCoreHwRef [ECUC\_EcuC\_00059]

**Type** Foreign reference to HW-ELEMENT

false

false

**Parent Container** [EcucCoreDefinition](#page-162-3)

**Pre-compile time** X All Variants

**Description** Optional reference to the HwElement of HwCategory ProcessingUnit

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

In order to support *memory-partitioning* and *multi-core* the notion of a *EcucPartition*

The EcuC Module can have one [EcucPartitionCollection](#page-164-0) which can hold an arbitrary number of [EcucPartition](#page-164-1) elements. The *memory-partitioning* enables to create protection boundaries around groups of SWCs. The allocation of SWCs to [EcucPartition](#page-164-1)s is possible via the [EcucPartitionSoftwareComponentIn](#page-166-0)[stanceRef](#page-166-0) reference to SW Component instances. An [EcucPartition](#page-164-1) is implemented by an OS-Application within the OS. Therefore the mapping of SWCs to parti-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

that represents this Core in the ECU Resource Template.

**Link time** – **Post-build time** –

**Value**

**Class**

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

EcucDefaultBswPartition: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+reference

+reference

ComMUser: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

OsAppTaskRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PartitionCanBeRestarted: EcucBooleanParamDef

WdgMEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 3.4: Definition of Partitions on one ECU**

[EcucPartition](#page-164-1) 0..\* Definition of one Partition on this ECU. One Partition will

— AUTOSAR CONFIDENTIAL —

<span id="page-164-2"></span><span id="page-164-0"></span>AtpPrototype

**Description** Collection of Partitions defined for this ECU.

**Container Name Multiplicity Scope / Dependency**

+destination

+destination

+destination

+destination

+parameter

+container

SwComponentPrototype

**SWS Item** [ECUC\_EcuC\_00007] **Container Name** EcucPartitionCollection

**SWS Item** [ECUC\_EcuC\_00005]

**Parent Container** [EcucPartitionCollection](#page-164-0)

**Container Name** EcucPartition

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

EcucPartitionSoftwareComponentInstanceRef: EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

upperMultiplicity = \* lowerMultiplicity = 0

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

**Included Containers**

165 of 295

+reference

EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

<span id="page-164-1"></span>be implemented using one Os-Application.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucPartitionCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-POST-BUILD

**Description** Definition of one Partition on this ECU. One Partition will be

**Link time** – **Post-build time** –

**Description** Denotes the default BSW partition. This partition will host all BSW

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Specifies the requirement whether the Partition can be restarted. If set

— AUTOSAR CONFIDENTIAL —

to true all software executing in this partition shall be capable of

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** PartitionCanBeRestarted [ECUC\_EcuC\_00006]

handling a restart.

**Name** EcucDefaultBswPartition [ECUC\_EcuC\_00037]

be omitted.

atp.Status=draft

**Tags:**

false

false

**Type** EcucBooleanParamDef

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Parent Container** [EcucPartition](#page-164-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

166 of 295

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcucPartition](#page-164-1)

**Multiplicity**

**Multiplicity**

implemented using one Os-Application.

**Pre-compile time** X VARIANT-PRE-COMPILE,

Modules, which are not explicitly mapped to a different partition.

For partitions other than the default BSW partition this parameter can

**Pre-compile time** X All Variants

**Name** EcucPartitionBswModuleDistinguishedPartition [ECUC\_EcuC\_00068]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Name** EcucPartitionSoftwareComponentInstanceRef [ECUC\_EcuC\_00036]

**Description** References the SW Component instances from the Ecu Extract that shall be executed in this partition.

**Type** Instance reference to SW-COMPONENT-PROTOTYPE context: ROO T-SW-COMPOSITION-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This maps the abstract partition of the Bsw Module to a concrete

Partition existing in the ECU.

**Type** Foreign reference to BSW-DISTINGUISHED-PARTITION

**Link time** – **Post-build time** –

<span id="page-166-0"></span>**Link time** – **Post-build time** –

false

false

false

false

**Link time** – **Post-build time** –

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

167 of 295

**Parent Container** [EcucPartition](#page-164-1)

**Multiplicity** 0..\*

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcucPartition](#page-164-1)

**Multiplicity** 0..\*

**Class**

The design principle is that after the creation of a partition the software (SWC) is mapped to this partition. In the second step the BSW is configured and every member

One example is the Os module: The Os-Application is used to implement one Partition, therefore there shall be a reference from each Os-Application to one Partition which

Another example is the interaction of a SWC with the ComM: A SWC running in a partition other than the BSW modules is requesting full communication at the ComM. If now the partition which the SWC is running in will be stopped due to an partition violation there is now an outstanding full communication request at the ComM which will prohibit a network to be sent to sleep. With the provided configuration means it is

The interaction between [EcucPartition](#page-164-1) and [EcucCoreDefinition](#page-162-3) is done via

EcucPartitionBswModuleDistinguishedPartition: EcucForeignReferenceDef destinationType = BSW-DISTINGUISHED-PARTITION

AtpPrototype

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> OsApplicationCoreRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

SwComponentPrototype

+destination

SW Component Template

+reference

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PartitionCanBeRestarted: EcucBooleanParamDef

upperMultiplicity = \* lowerMultiplicity = 0

EcucDefaultBswPartition: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 3.5: Interaction between [EcucPartition](#page-164-1) and [EcucCoreDefinition](#page-162-3)**

— AUTOSAR CONFIDENTIAL —

of a partition (BSW) defines a reference to the [EcucPartition](#page-164-1) element.

specifies which partition this Os-Application is implementing.

possible to implement counter measures for such use-cases.

the OsApplicationCoreRef of OsApplication.

+container

EcucPartitionSoftwareComponentInstanceRef: EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

+destination

+parameter

+parameter

+reference

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

upperMultiplicity = \* lowerMultiplicity = 0

+reference

min = 0 max = 65535

168 of 295

EcucCoreId: EcucIntegerParamDef

EcucPartitionCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R19-11

Referrable

BswDistinguishedPartition

BSW Module Description Template

Generic Structure Template

EcucPostBuildVariantRef: EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

PredefinedVariant

PostBuildVariantCriterionValueSet

PostBuildVariantCriterionValue «atpVariation» + value: Integer

+variantCriterion 1

<span id="page-168-1"></span>ARElement AtpDefinition PostBuildVariantCriterion

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

lowerMultiplicity = 1 upperMultiplicity = \*

+postBuildVariantCriterionValueSet 0..\*

+postBuildVariantCriterionValue 0..\*

PredefinedVariants linked inside this container will determine how many PostBuildSelectableVariants exist. If this container exist the

<Mip>\_Config\_<PredefinedVariant.shortName>. If this container does not exist the name pattern for initialization of BSW modlues will be

name pattern for initialization of BSW modules will be

+destination

+reference

**Figure 3.6: Collection of toplevel PostBuildSelectable variants**

— AUTOSAR CONFIDENTIAL —

**Description** Collection of toplevel PostBuildSelectable variants. The

<Mip>\_Config.

ARElement

+includedVariant 0..\*

ARElement

For each post-build variant (post-build configuration set) there exists exactly one "toplevel" [PredefinedVariant](#page-288-2) that is valid for all post-build capable BSW modules. This means that every module which supports post-build variants (previously known as postbuild selectable configuration sets) will need to have configurations for every single defined [PredefinedVariant](#page-288-2) that is referenced by [EcucPostBuildVariantRef](#page-169-1).

> EcucPostBuildVariants: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**SWS Item** [ECUC\_EcuC\_00070] **Container Name** EcucPostBuildVariants

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

169 of 295

<span id="page-168-0"></span>**3.3.3 PostBuild Variants**

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Name** EcucPostBuildVariantRef [ECUC\_EcuC\_00071]

**Type** Foreign reference to PREDEFINED-VARIANT

false

false

[BuildVariantRef](#page-169-1)s shall have different [shortName](#page-288-1)s.c*()*

**Description** Reference to a PredefinedVariant that defines one toplevel postBuild

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-169-2"></span>**[constr\_3307] ShortNames of [PredefinedVariant](#page-288-2)s referenced by [EcucPost-](#page-169-1)[BuildVariantRef](#page-169-1)s** dAll [PredefinedVariant](#page-288-2)s that are referenced by [EcucPost-](#page-169-1)

[PredefinedVariant](#page-288-2)s may exist in different packages and thus have the same [shortName](#page-288-1). The generation of symbols in [EcucPostBuildVariants](#page-168-1) requires these

In order to support the variant handling approach (see Generic Structure Template [\[6\]](#page-14-5)) the already given values of system constants are specified in using the collection [SwSystemconstantValueSet](#page-290-0). In the [EcuC](#page-161-1) the applicable [SwSystemconstant-](#page-290-0)[ValueSet](#page-290-0) elements are referenced indirectly via the [PredefinedVariant](#page-288-2) collec-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

PostBuildVariantCriterionValueSets.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-169-1"></span>configuration set (covering all post-build capable BSW modules). PredefinedVariants that are referenced here shall contain only

**Parent Container** [EcucPostBuildVariants](#page-168-1)

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

[shortName](#page-288-1)s to be different.

<span id="page-169-0"></span>**3.3.4 Variation Resolver Description**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

tion.

170 of 295

GenericStructureTemplate

PredefinedVariant

+includedVariant 0..\*

PredefinedVariantRef: EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

**Figure 3.7: Description of Variation Resolver**

**Description** Collection of PredefinedVariant elements containing definition of values

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

variability during ECU Configuration.

**Name** PredefinedVariantRef [ECUC\_EcuC\_00010]

**Type** Foreign reference to PREDEFINED-VARIANT

false

false

<span id="page-170-0"></span>for SwSystemconst which shall be applied when resolving the

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

**SWS Item** [ECUC\_EcuC\_00009] **Container Name** EcucVariationResolver

**Parent Container** [EcucVariationResolver](#page-170-0)

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

**Multiplicity** 1..\*

**Description**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

171 of 295

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

SwSystemconstantValueSet

+swSystemconstantValueSet 0..\*

SwSystemconstValue

+swSystemconstantValue 0..\*

ARElement AtpDefinition SwSystemconst

«atpVariation» + value: Numerical

+swSystemconst 1

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucVariationResolver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

AUTOSAR CP R19-11

ARElement

ARElement

**Scope / Dependency**

**No Included Containers**

<span id="page-171-0"></span>**3.3.5 UnitGroup Assignment**

To support the generation of ASAM MCD files [UnitGroup](#page-290-1)s may be selected in the EcuC that are relevant for the MCD system. Please note that the [EcucUnitGroupAs](#page-171-1)[signment](#page-171-1) can be used to control the generation of the A2L file in a way that the units

+container

**Figure 3.8: Assignment of UnitGroups**

**Description** Collection of UnitGroup references to support the generation of ASAM

**Description** Optional reference to the UnitGroup to support the generation of ASAM

— AUTOSAR CONFIDENTIAL —

ARElement

<span id="page-171-1"></span>UnitGroup

MCD file. These UnitGroups are selecting a set of units for a specific

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

EcucUnitGroupAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucUnitGroupRef: EcucForeignReferenceDef

upperMultiplicity = \* lowerMultiplicity = 1 destinationType = UNIT-GROUP

+reference

used for calculation are replaced by application domain specific units.

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**SWS Item** [ECUC\_EcuC\_00063] **Container Name** EcucUnitGroupAssignment

MCD file.

**Name** EcucUnitGroupRef [ECUC\_EcuC\_00062]

country.

**Type** Foreign reference to UNIT-GROUP

false

**Parent Container** [EcucUnitGroupAssignment](#page-171-1)

**Parent Container** [EcuC](#page-161-1)

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant**

**Multiplicity**

172 of 295

. Therefore a generic [Pdu](#page-175-0) container

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-172-0"></span>**3.3.6 Definition of Pdus**

standardized module.

false

need to be able to refer to the same Pdu object[2](#page-172-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

In order to support the synchronization of Handle IDs (see section [3.4.1\)](#page-183-1) two modules

has been defined which does not belong to any module but is defined in the [EcuC](#page-161-1)

Since the Pdu flowing through the COM-Stack does not belong to an individual module, the "virtual" module [EcuC](#page-161-1) has been introduced in the ECU Configuration. This module is used to collect configuration information not associated with any specific

The [EcucPduCollection](#page-173-0) may contain several "global" [Pdu](#page-175-0) objects as shown in figure [3.9.](#page-173-1) Each [Pdu](#page-175-0) may either represent a [FrameTriggering](#page-279-1) (for [Pdu](#page-286-0)s not going through the Pdu Router: [UserDefinedPdu](#page-290-2)s, [NmPdu](#page-285-2)s and [NPdu](#page-284-2)s) or [PduTrigger](#page-286-1)[ing](#page-286-1) (for all other [Pdu](#page-286-0)s) belonging to the specific ECU from the AUTOSAR System Description[\[2\]](#page-14-1) (ECU Extract). Therefore there is an optional reference to either [FrameTriggering](#page-279-1) (SysTPduToFrameTriggeringRef) or [PduTriggering](#page-286-1) (SysTPduToPduTriggeringRef) element in the System Template. Either SysT-PduToFrameTriggeringRef or SysTPduToPduTriggeringRef shall be used.

<span id="page-172-1"></span><sup>2</sup>For the aspect of the configuration it does not matter what kind of Pdu it is, i.e. I-PDU, L-PDU or

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

module.

N-PDU.

173 of 295

**Multiplicity**

UINT8: EcucEnumerationLiteralDef

UINT16: EcucEnumerationLiteralDef

UINT32: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

EcucPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPduDedicatedPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Configuration Parameters**

174 of 295

+subContainer

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

DynamicLength: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPduDefaultPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPduDedicatedPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> <span id="page-173-1"></span><span id="page-173-0"></span>lowerMultiplicity = 1 upperMultiplicity = 1

+reference

**SWS Item** [ECUC\_EcuC\_00002] **Container Name** EcucPduCollection **Parent Container** [EcucConfigSet](#page-161-2)

+reference

+parameter

+reference

+parameter

EcucPduDedicatedPartitionBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

**Figure 3.9: Generic Pdu Container**

— AUTOSAR CONFIDENTIAL —

**Description** Collection of all Pdu objects flowing through the Com-Stack.

PduLengthTypeEnum: EcucEnumerationParamDef

+parameter

+parameter

+subContainer

+reference

+reference

+reference

+destination +subContainer

MetaDataType: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MetaDataTypeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SysTPduToFrameTriggeringRef: EcucForeignReferenceDef

destinationType = FRAME-TRIGGERING

SysTPduToPduTriggeringRef: EcucForeignReferenceDef

destinationType = PDU-TRIGGERING

upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

PduIdTypeEnum: EcucEnumerationParamDef

System Template

FrameTriggering

PduTriggering

J1939Requestable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+parameter

+destination

+destination

Identifiable

Identifiable

EcuC Values

EcucModuleConfigurationValues

ARElement

**Name** PduIdTypeEnum [ECUC\_EcuC\_00041]

**Description** The PduIdType is used within the entire AUTOSAR Com Stack except

**Description** The PduLengthType is used within the entire AUTOSAR Com Stack

[MetaDataType](#page-180-1) 0..\* Meta data serves to transport information through the

[Pdu](#page-175-0) 0..\* One Pdu flowing through the COM-Stack. This Pdu is

the same Pdu.

— AUTOSAR CONFIDENTIAL —

shall be set to uint16. See

for bus drivers. The size of this global type depends on the maximum number of PDUs used within one software module. If no software module deals with more PDUs that 256, this type can be set to uint8. If at least one software module handles more than 256 PDUs, this type

AUTOSAR\_SWS\_CommunicationStackTypes for more details.

except for bus drivers. The size of this global type depends on the maximum length of PDUs to be sent by an ECU. If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is 255 bytes, therefore uint8). If segmentation is used it depends on the maximum length of a segmented N-SDU (in general uint16 is used). See AUTOSAR\_SWS\_CommunicationStackTypes for more details.

> AUTOSAR layers. It is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines the content of the meta data.

used by all Com-Stack modules to agree on referencing

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Parent Container** [EcucPduCollection](#page-173-0)

**Type** EcucEnumerationParamDef

**Parent Container** [EcucPduCollection](#page-173-0)

**Type** EcucEnumerationParamDef

UINT32 UINT8

**Container Name Multiplicity Scope / Dependency**

false

UINT8

**Name** PduLengthTypeEnum [ECUC\_EcuC\_00042]

false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**Included Containers**

**Value**

175 of 295

**Range** UINT16

**Post-Build Variant**

**Scope / Dependency**

**Value**

**Range** UINT16

**SWS Item** [ECUC\_EcuC\_00001]

true

**Name** DynamicLength [ECUC\_EcuC\_00078]

[constr\_3448].

**Name** J1939Requestable [ECUC\_EcuC\_00072]

**Description** Pdu can be triggered by the J1939 request message.

**Link time** –

— AUTOSAR CONFIDENTIAL —

**Description** One Pdu flowing through the COM-Stack. This Pdu is used by all

**Link time** –

**Link time** –

**Link time** –

**Description** This parameter defines whether the Pdu has dynamic length (true) or

<span id="page-175-0"></span>Com-Stack modules to agree on referencing the same Pdu.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

not (false). Please note that the usage of this attribute is restricted by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [EcucPduCollection](#page-173-0)

**Container Name** Pdu

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Type** EcucBooleanParamDef

true

true

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

176 of 295

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Type** EcucBooleanParamDef

true

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-176-0"></span>**Post-build time** X VARIANT-POST-BUILD

releases (Rel 2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1) this parameter was

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

**Description** Reference to EcucPartition, where the according Pdu is assigned to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EcucPduDefaultPartitionRef [ECUC\_EcuC\_00082]

**Description** Length of the Pdu in bytes. It should be noted that in former AUTOSAR

**Name** PduLength [ECUC\_EcuC\_00003]

true

**Tags:**

false

false

**Type** Reference to EcucPartition

atp.Status=draft

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

defined in bits.

**Value Configuration**

**Scope / Dependency**

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

177 of 295

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Value**

**Class**

**Class**

**Name** MetaDataTypeRef [ECUC\_EcuC\_00077]

**Type** Reference to MetaDataType

false

<span id="page-177-0"></span>AUTOSAR layers.

**Description** Reference to meta data that is transported in the Pdu through the

**Link time** – **Post-build time** –

**Link time** –

**Link time** –

**Scope / Dependency** dependency: SysTPduToFrameTriggeringRef shall be used for

SysTPduToPduTriggeringRef exists.

— AUTOSAR CONFIDENTIAL —

**Name** SysTPduToFrameTriggeringRef [ECUC\_EcuC\_00052]

Pdu belongs to.

**Type** Foreign reference to FRAME-TRIGGERING

true

true

**Pre-compile time** X All Variants

**Description** Reference to the FrameTriggering from the SystemTemplate which this

SysTPduToFrameTriggeringRef shall be used for UserDefinedPdus, NmPdus and NPdus which are not going through the Pdu Router. This reference shall not be used if SysTPduToPduTriggeringRef exists.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

the Pdu Router. This reference shall not be used if

UserDefinedPdus, NmPdus and NPdus which are not going through

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

178 of 295

**Value**

**Class**

**Name** SysTPduToPduTriggeringRef [ECUC\_EcuC\_00054]

Pdu represents.

be used.

true

true

**Container Name Multiplicity Scope / Dependency**

true

**SWS Item** [ECUC\_EcuC\_00079] **Container Name** EcucPduDedicatedPartition

**Type** Foreign reference to PDU-TRIGGERING

**Description** Reference to the PduTriggering from the SystemTemplate which this

**Link time** –

**Link time** –

**Scope / Dependency** dependency: SysTPduToPduTriggeringRef shall be used for all Pdus

SysTPduToFrameTriggeringRef exists.

<span id="page-178-0"></span>assignment.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** Module specific container for Pdu to partition assignment.

**Link time** – **Post-build time** –

SysTPduToPduTriggeringRef shall be used for all Pdus except UserDefinedPdus, NmPdus and NPdus which are not going through the Pdu Router. For these Pdus, SysTPduToFrameTriggeringRef shall

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

through the Pdu Router. This reference shall not be used if

except UserDefinedPdus, NmPdus and NPdus which are not going

0..\* Module specific container for Pdu to partition

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[EcucPduDedicated](#page-178-0)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

179 of 295

**Parent Container** [Pdu](#page-175-0)

[Partition](#page-178-0)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** EcucPduDedicatedPartitionBswModuleRef [ECUC\_EcuC\_00080]

**Description** Reference to BSW module, for which the according dedicated Pdu

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EcucPduDedicatedPartitionRef [ECUC\_EcuC\_00081]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Module specific reference to EcucPartition, where the according Pdu is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

default partition reference for the respective module.

assigned to. The dedicated partition reference shall overrule the

assignment is valid.

atp.Status=draft

**Parent Container** [EcucPduDedicatedPartition](#page-178-0)

**Multiplicity** 1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

<span id="page-179-0"></span>**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

180 of 295

**Parent Container** [EcucPduDedicatedPartition](#page-178-0)

**Type** Reference to EcucPartition

**Tags:**

false

false

atp.Status=draft

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Tags:**

false

false

**[TPS\_ECUC\_06030] Invalid [PduLength](#page-176-0) parameter value configuration** dConfiguring the [PduLength](#page-176-0) larger than the underlying layer supports results in

Meta-Data of [Pdu](#page-175-0)s is supported by a large number of modules of the AUTOSAR communication stack. The Meta-Data transports information through the layers, that is in general abstracted by the layered architecture. The content of the Meta-Data is defined by [MetaDataType](#page-180-1) and the relation to a [Pdu](#page-175-0) is created by the [MetaDataTypeRef](#page-177-0).

> MetaDataItemLength: EcucIntegerParamDef min = 1 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

MetaDataItemType: EcucEnumerationParamDef

+parameter

**SWS Item** [ECUC\_EcuC\_00073]

**Container Name** MetaDataType **Parent Container** [EcucPduCollection](#page-173-0)

181 of 295

+parameter

PRIORITY\_8: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

<span id="page-180-1"></span>**Figure 3.10: Pdu Meta-Data**

— AUTOSAR CONFIDENTIAL —

TARGET\_ADDRESS\_16: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

SOCKET\_CONNECTION\_ID\_16: EcucEnumerationLiteralDef

CAN\_ID\_32: EcucEnumerationLiteralDef

an invalid configuration.c*()*

<span id="page-180-0"></span>**3.3.7 Pdu Meta-Data**

MetaDataType: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MetaDataItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+subContainer

AUTOSAR CP R19-11

SOURCE\_ADDRESS\_16: EcucEnumerationLiteralDef

ADDRESS\_EXTENSION\_8: EcucEnumerationLiteralDef

LIN\_NAD\_8: EcucEnumerationLiteralDef

ETHERNET\_MAC\_64: EcucEnumerationLiteralDef

**Description** Meta data serves to transport information through the AUTOSAR

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

[MetaDataItem](#page-181-0) 1..\* The content of meta data in a Pdu consists of an ordered

**Description** The content of meta data in a Pdu consists of an ordered list of meta

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

contained in meta data of a Pdu.

<span id="page-181-1"></span>**Link time** – **Post-build time** –

**Description** This parameter defines the length of a meta data item in bytes.

**Link time** – **Post-build time** –

data items. This container represents a meta data item that is

data.

false

**Container Name Multiplicity Scope / Dependency**

**Attributes:**

false

requiresIndex=true

**Name** MetaDataItemLength [ECUC\_EcuC\_00075]

**SWS Item** [ECUC\_EcuC\_00074]

**Container Name** MetaDataItem **Parent Container** [MetaDataType](#page-180-1)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 1 .. 64

**Parent Container** [MetaDataItem](#page-181-0)

**Type** EcucIntegerParamDef

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

182 of 295

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

layers. It is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines the content of the meta

> <span id="page-181-0"></span>list of meta data items. This container represents a meta data item that is contained in meta data of a Pdu.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Address extension field (N\_AE) of the mixed addressing modes with 11bit and 29bit CAN ID of ISO 15765-2.

either 29 bits or 11 bits. Encoding according to Can\_IdType. Size: 32 bits.

transport protocol. Size: 8 bits.

Ethernet QoS parameter. Size: 8 bits.

SoAd socket connection ID. Size: 16

DoIP transport protocol messages, or of SAE J1939 messages. Size: 16 bits.

DoIP transport protocol messages, or destination address of SAE J1939

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

messages. Size: 16 bits.

Size: 8 bits.

CAN\_ID\_32 CAN ID according to ISO 11898-2,

ETHERNET\_MAC\_64 Ethernet MAC address. Size: 64 bits. LIN\_NAD\_8 LIN node address as used in the LIN

PRIORITY\_8 Priority field of SAE J1939 IDs, or

bits. SOURCE\_ADDRESS\_16 Source address of CanTp, FrTp, or

TARGET\_ADDRESS\_16 Target address of CanTp, FrTp, or

**Pre-compile time** X All Variants

<span id="page-182-0"></span>**[constr\_5059] Ordering of [MetaDataItem](#page-181-0)s of a [MetaDataType](#page-180-1)** dThe [Meta-](#page-181-0)[DataItem](#page-181-0)s of a [MetaDataType](#page-180-1) shall be ordered according to their [MetaDataItem-](#page-181-1)

Rationale for the existence of [\[constr\\_5059\]](#page-182-0): This ensures that all [MetaDataItem](#page-181-0)s will be properly aligned without any padding between individual [MetaDataItem](#page-181-0)s.

<span id="page-182-1"></span>**[TPS\_ECUC\_06086] Relevance of the order of [MetaDataItem](#page-181-0)s of an [Meta-](#page-180-1)[DataType](#page-180-1)** dThe order of [MetaDataItem](#page-181-0)s of an [MetaDataType](#page-180-1) defines the order and position of the meta data items in the meta data array of the respective [Pdu](#page-175-0).c*()*

— AUTOSAR CONFIDENTIAL —

[Length](#page-181-1). [MetaDataItem](#page-181-0)s with greater [MetaDataItemLength](#page-181-1) going first.c*()*

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [MetaDataItem](#page-181-0)

**Type** EcucEnumerationParamDef **Range** ADDRESS\_EXTENSION \_8

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Value**

**Class**

183 of 295

**Name** MetaDataItemType [ECUC\_EcuC\_00076]

**Description** This parameter defines the type of a meta data item.

SOCKET\_CONNECTION\_

ID\_16

false

<span id="page-183-0"></span>**3.4 COM-Stack configuration**

<span id="page-183-1"></span>**3.4.1 Handle IDs**

<span id="page-183-2"></span>**3.4.1.1 Handle ID concept**

between adjacent modules:

A typical API call is for instance:

and Can driver are not.

184 of 295

To cope with the complexity of the COM-Stack configuration, reoccurring patterns have been applied which will be described in this section. Only the patterns, together with some examples, are shown. To get detailed specification of the configuration for each individual module please refer to the actual BSW SWS documents of these modules.

<span id="page-183-3"></span>**Figure 3.11: Interfaces in the COM-Stack [\[14\]](#page-14-13)**

In figure [3.11](#page-183-3) a detailed view of the COM-Stack modules and their interaction is shown.

The API definitions in the COM-Stack utilize two concepts to achieve the interaction

• Pointers to Pdu data buffer (the Pdu data buffer contains the actual communicated information, depending on the actual layer the interaction happens)

<span id="page-183-4"></span><sup>3</sup>Modules are called adjacent if they share an interface, so PduR and Com are adjacent, while PduR

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

There are several kinds of interactions between adjacent[3](#page-183-4) modules.

• Handle IDs to identify to what Pdu the pointer is referring to.

PduR\_ComTransmit(PduIdType ComTxPduId, PduInfoType \*PduInfoPtr)

Which BSW Module is actually providing the value of the Handle ID is specified in the ECU Configuration Parameter Definition of the corresponding BSW Module (see

The choice of the value for a Handle ID is open to the implementation of the providing module. There might be different strategies to optimize the Handle ID values and therefore the internal structures of the implementation may have an influence on the

Also the Handle IDs can be chosen freely per module, so a Pdu might be sent from Com to the PduR with the ID=5 and then the PduR transmits it further to the CanIf with ID=19. In the configuration information of the PduR it has to be possible to conclude that if a Pdu arrives from Com with ID=5 it has to be forwarded to the CanIf with ID=19.

It has to be guaranteed that each Pdu does have a unique handle ID within the scope of the corresponding API. For example: The PduR gets transmission requests from both, the Com and the Dcm modules. But there are also two distinct APIs defined for

Therefore the PduR can distinguish two Pdus, even when they have the same handle

Another use-case in the COM-Stack only provides one API for all the callers: the inter-

Here it has to be guaranteed that each transmit request for a distinct Pdu does have a

The actual values of the handle IDs can only be assigned properly when the configuration of one module is completed, since only then the internal data structures can be

In the next sections the patterns used to define and utilize Handle IDs are described.

Handle IDs are defined by the module providing the API and used by the module calling the API. Handle IDs that are used in callback functions (e.g. Tx Confirmation functions or Trigger Transmit functions) shall be defined by the upper layer module. In the upper layer module the same HandleId shall be used for the Tx Confirmation and for the Trigger Transmit callback functions. I.e. the module that receives a transmission request can call the Tx confirmation callback with a different Handle Id than the transmission

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

section [3.4.1.2](#page-184-0) for details on the specification).

choice of the values.

those requests:

• PduR\_ComTransmit(...)

• PduR\_DcmTransmit(...)

ID but are requested via different APIs.

face layer (CanIf, FrIf, LinIf).

unique handle ID.

defined.

185 of 295

• CanIf\_Transmit(...)

<span id="page-184-0"></span>**3.4.1.2 Definition of Handle IDs**

request Handle Id. This is a difference to previous releases of AUTOSAR where the Tx

The ECU Configuration Value description (which holds the actual values of configuration parameters) is structured according to the individual BSW Module instances. Therefore the ECU Configuration Parameter Definition is also structured in this way.

In figure [3.12](#page-185-0) an exemplary definition of a partial Can Interface transmit configuration

+parameter

<span id="page-185-0"></span>**Figure 3.12: Example of Can Interface Tx configuration**

The configuration of the module CanIf may contain several CanIfTxPduConfig ob-

Each CanIfTxPduConfig object contains information on one Pdu which is coming from an upper layer (e.g. PduR or Nm) and is going to some Can driver. In this example the CanIfCanTxPduCanId and CanIfCanTxPduDlc are specified for each to be transmitted Pdu. There is a similar structure needed for the receive use-case as

Additionally the parameter CanIfCanTxPduId is specified. This integer parameter will later hold the actual value for the handle ID. So the handle ID value is stored inside

Since the handle ID CanIfCanTxPduId is part of the container CanIfTxPduConfig

The described example only applies for the communication between CanIf and Upper Layer modules. CanDrv does not support the handle ID concept and indicates TxCon-

— AUTOSAR CONFIDENTIAL —

+parameter

CanIfTxPduId: EcucIntegerParamDef symbolicNameValue = true

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CanIfTxPduCanId: EcucIntegerParamDef

max = 4294967295

min = 0

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

confirmation was called with the same Handle Id.

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

the structure of the defining module.

the semantics of the symbolic names can be applied.

<span id="page-185-1"></span>firmation using the PduId passed during Can\_Write().

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfInitCfg: EcucParamConfContainerDef

is shown.

jects.

well.

186 of 295

**[TPS\_ECUC\_02106] Handle Id which needs to be shared between several modules** d If a configuration parameter holds a handle Id which needs to be shared between

Thus it is required that all handle Id values are accessible via a symbolic name refer-

During the configuration of a module, information for each Pdu flowing through this module is created (see again figure [3.12:](#page-185-0) CanIfTxPduConfig) which hold modulespecific configuration information. Now each of these "local" Pdu configurations needs to be related to a "global" Pdu element (see section [3.3.6\)](#page-172-0) representing information flowing through the COM-Stack. This is done by introducing a [EcucReferenceDef](#page-75-0)

In figure [3.13](#page-186-1) this relationship is shown for the PduRDestPdu and the CanIfTxP-

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanIfTxPduId: EcucIntegerParamDef symbolicNameValue = true

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+destination

CanIfTxPduRef: EcucReferenceDef

+reference

+parameter

<span id="page-186-1"></span>**Figure 3.13: Transmission from PduR to CanIf**

There are two reasons why the "global" [Pdu](#page-175-0) has been introduced and why all "local"

• When doing the configuration of module PduR only the "global" [Pdu](#page-175-0) needs to be present, there is no need for the "local" Pdu in the CanIf to be present yet.

• The References are stored in the "local" Pdu structure, so changes applied do

Taking the structure shown in figure [3.13](#page-186-1) it is now possible to generate both modules.

— AUTOSAR CONFIDENTIAL —

+reference

min = 0 max = 4294967295

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

several modules it shall have the [symbolicNameValue](#page-60-1) = true set.c*()*

ence (see section [3.4.1.4\)](#page-187-0).

duConfig.

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

PduRRoutingPaths: EcucParamConfContainerDef

CanIfInitCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

187 of 295

<span id="page-186-0"></span>**3.4.1.3 Agreement on Handle IDs**

from the "local" Pdu to the "global" [Pdu](#page-175-0).

+subContainer

+subContainer

Pdus have to point to the "global" [Pdu](#page-175-0) only.

only influence the structure of the changed module.

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef

The CanIf (automatic) configuration editor collects all "local" CanIfTxPduConfigs and generates/stores the values for their handle ID in CanIfCanTxPduId. If the CanIf needs to know where the Pdu transmit request is coming from it can follow the PduIdRef to the "global" [Pdu](#page-175-0) and then "query" all references pointing to that [Pdu](#page-175-0). By following those references in reversed direction the transmitting module can be found.

The PduR generator has to know which handle ID to use for each Pdu that has to be sent to the CanIf. To get the actual handle ID value the mechanism is the same in the CanIf use-case: follow the "global" [Pdu](#page-175-0) reference and "query" the modules pointing to that "global" [Pdu](#page-175-0). Then find the module(s) type this [Pdu](#page-175-0) is going to be transmitted to.

With this approach a high degree of decoupling has been achieved between the configuration information of the involved modules. Even when modules are adjacent and need to share information like handle ID, the references between the modules are al-

The usage of handle Ids together with symbolic names is targeting several use-cases for the methodology of configuring adjacent modules. For the definition of possible

For the discussion of the Handle Id use-cases two basic approaches can be distinguished when dividing the methodology into the steps configuration editing and module

It is assumed that the configuration and generation of the whole stack is done using different tools (possibly from different vendors) which might implement one of the two

In order to support the definition whether a parameter value shall be provided by the user or whether it will be calculated by the editor / generator tooling the attribute [withAuto](#page-60-2) has been introduced to the [EcucParameterDef](#page-60-0) (see section [2.3.5\)](#page-58-0).

In requirement [\[TPS\\_ECUC\\_02106\]](#page-185-1) it is required that all handle Ids are represented as [symbolicNameValue](#page-60-1) = true configuration parameters thus decoupling the value

In requirement [\[TPS\\_ECUC\\_02107\]](#page-136-4) it is required that the assigned values are stored in the XML (latest after module generation) so the assigned values are documented. In case the assignment of values has to be performed at a later point in time again (with updated input information) the non affected values can be preserved. It is also needed

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

In case of a multicast there might be several modules to send the same Pdu to.

ways indirect using the "global" [Pdu](#page-175-0) elements.

<span id="page-187-0"></span>**3.4.1.4 Handle IDs with symbolic names**

generation:

from its usage.

188 of 295

to support debugging.

approaches mentioned above.

configuration approaches please refer to section [A.1.1.](#page-240-2)

• Handle Ids assigned by the configuration editor

• Handle Ids assigned by the module generator

In requirement [\[TPS\\_ECUC\\_02108\]](#page-137-0) it is required that the handle Id values are always generated into the module's header file. With this approach it is possible to freely

This approach has significant effect on the methodology due to the circular dependencies between the adjacent modules( Com sends to the PduR using PduR handle Ids, PduR indicates to Com using Com handle Ids). Therefore the configuration of all adjacent modules has to be re-visited in case some handle Id changes happen. This contributes to the approach that FIRST the *configuration* of the stack is performed and

An example of this approach is provided below: By adding the attribute [symbolic-](#page-60-1)[NameValue](#page-60-1) = true to the parameter holding the handle ID (in figure [3.13](#page-186-1) this is the parameter CanIfTxPduId) the code generator doing the CanIf will generate a #de-

According to [\[TPS\\_ECUC\\_02108\]](#page-137-0) the name of the symbol is composed of the module abbreviation <MA> of the declaring BSW Module followed by the literal "Conf\_" followed by the shortName of the EcucParamConfContainerDef of the declaring module followed by the shortName of the EcucContainerValue container which holds the symbolicNameValue configuration parameter value. The value is the actual number

The benefit is that the generator of the PduR does not need to wait for the CanIf to be configured completely and handle IDs are generated. If the CanIf publishes the symbolic names for the handle IDs, the PduR can expect those symbolic names and

CanIf\_Transmit( CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985, PduPtr

Therefore the PduR can be generated as soon as its own configuration is finished and there is no need to wait for the CanIf to be finished completely. However, at least the "local" Pdu in the CanIf has to be already created to allow this, because the name of

Of course the PduR can only be compiled after the CanIf has been generated as well, but with the utilization of the symbolic names together with handle IDs an even higher

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

#define CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985 17

generate the PduR code using those symbolic names.

the symbol has to be fetched from this configuration.

degree of decoupling in the configuration process is achieved.

choose the configuration approach of the adjacent modules.

SECOND the *generation* is triggered.

fine in the CanIf\_cfg.h file.

assigned to that handle ID.

For example in PduR.c:

)

189 of 295

For example in CanIf\_cfg.h:

<span id="page-189-0"></span>**3.4.2 Configuration examples for the Pdu Router**

only need for one global Pdu object System\_Pdu.

parameter value of CanIfCanTxPduId.

190 of 295

actually shown in these examples.

<span id="page-189-1"></span>**3.4.2.1 Tx from Com to CanIf**

In this section several use-cases of the PduR are described from the configuration point of view. The focus is on the interaction of the PduR configuration with the configuration of the other COM-Stack modules. Therefore only some configuration parameters are

In the example in figure [3.14](#page-190-0) a Pdu is sent from the Com module – via the Pdu Router – to the Can Interface. Since this one Pdu is handed over through these layers there is

The Com module's configuration points to the System\_Pdu to indicate which Pdu shall be sent. The actual Handle Id which has to be used in the API call will however be defined by the PduR in the parameter PduRSrcPdu::HandleId. In this example the

Then, since the CanIf is pointing to the same System\_Pdu the PduR can be configured to send this Pdu to the CanIf. The Handle Id is defined in the CanIf configuration in the

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Com module has to use the Hanlde Id 23 to transmit this Pdu to the PduR.

SrcPduRef: EcucReferenceValue

value = 23

DestPduRef: EcucReferenceValue

HandleId: EcucNumericalParamValue

ComIPdu: EcucContainerValue

PduRRoutingPath: EcucContainerValue

CanIfTxPduConfig: EcucContainerValue

191 of 295

PduIdRef: EcucReferenceValue

PduRSrcPdu: EcucContainerValue

PduRDestPdu: EcucContainerValue

PduIdRef: EcucReferenceValue

CanIfCanTxPduId: EcucNumericalParamValue

**Figure 3.14: Tx from Com to CanIf example**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-190-0"></span>value = 6

AUTOSAR CP R19-11

System\_Pdu: EcucContainerValue

<span id="page-191-0"></span>**3.4.2.2 Rx from CanIf to Com**

configuration.

ComIPdu: EcucContainerValue

PduRRoutingPath: EcucContainerValue

CanIfCanRxPduId: EcucContainerValue

192 of 295

In the example in figure [3.15](#page-191-1) the reception use-case from the CanIf to the Com module is configured. Here the Handle Ids are defined in the PduR and the Com module's

> SrcPduRef: EcucReferenceValue

> DestPduRef: EcucReferenceValue

> > value = 17

HandleId: EcucNumericalParamValue

PduIdRef: EcucReferenceValue

ComRxIPduHandleId: EcucNumericalParamValue

PduRSrcPdu: EcucContainerValue

<span id="page-191-1"></span>PduIdRef: EcucReferenceValue

**Figure 3.15: Rx from CanIf to Com example**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

PduRDestPdu: EcucContainerValue

value = 3

AUTOSAR CP R19-11

System\_Pdu: EcucContainerValue

<span id="page-192-0"></span>**3.4.2.3 Gateway from CanIf to FrIf**

CanIfCanRxPduId: EcucContainerValue

PduRRoutingPath: EcucContainerValue

FrIfTxPdu: EcucContainerValue

System\_Pdu objects the gateway is configured.

PduIdRef: EcucReferenceValue

PduRSrcPdu: EcucContainerValue

PduRDestPdu: EcucContainerValue

PduIdRef: EcucReferenceValue

<span id="page-192-2"></span>value = 2

<span id="page-192-1"></span>**3.4.3 Communication Channel IDs**

*ID*s are configured per module.

193 of 295

HandleId: EcucNumericalParamValue

**Figure 3.16: Gateway from CanIf to FrIf example**

For the configuration of the control path modules (e.g. Communication manager, state managers, network managers) the respective channels are identified using a unique *Communication Channel ID* approach. This is different than the configuration of the *Pdu Handle ID*s of the COM-Stack (see section [3.4.1\)](#page-183-1) where individual *Pdu Handle*

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

In the example in figure [3.16](#page-192-2) the gateway use-case is shown. Since there are two Pdus involved there are two System\_Pdu objects defined: one which is representing the Can Pdu and one which represents the Fr Pdu. Via the references to these two

> SrcPduRef: EcucReferenceValue

> > value = 17

DestPduRef: EcucReferenceValue

HandleId: EcucNumericalParamValue

AUTOSAR CP R19-11

System\_Can\_Pdu: EcucContainerValue

System\_Fr\_Pdu: EcucContainerValue

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true (from CanNm) CanSMComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true (from CanSM)

CanSMManagerNetwork: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from CanSM)

+reference

NmComMChannelRef: EcucReferenceDef requiresSymbolicNameValue = true (from NmChannelConfig)

+reference

(from NmChannelConfig)

NmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

+destination

+destination

+destination

Both approaches are currently used in the COM-Stack configuration.

Specific Module Definition are described by [\[TPS\\_ECUC\\_06038\]](#page-224-2).c*()*

**Figure 3.17: Example of Channel interaction between ComM, Can and Nm**

In figure [3.17](#page-193-1) the ComMChannel defines a global communication channel and provides the Communication Channel ID of this channel in the parameter value ComMChannelId. Other modules using communication channels (e.g. Nm, CanSM, CanNm, ...) refer to the ComMChannel and can utilize the Communication Channel ID in two ways:

• the module does not store the value of the Communication Channel ID itself but always relies on the value provided by the ComM module (like shown for CanNm).

• the module replicates the value of the Communication Channel ID and requires that the replicated id value is equal to the one provided by ComM module (like

The CDD module describes the minimal requirements that are necessary for the configuration of a Complex Driver with respect to the surrounding standardized BSW mod-

**[TPS\_ECUC\_06031] Interaction of Complex Driver with standardized AUTOSAR BSW modules** dIf a Complex Driver wants to interact with a surrounding standardized BSW module it has to define a Vendor Specific Module Definition from the Standardized CDD Module Definition. The rules that shall be followed when generating the Vendor

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ComMChannelId: EcucIntegerParamDef symbolicNameValue = true

<span id="page-193-1"></span>(from ComM)

max = 255 min = 0

shown for Nm and CanSM).

<span id="page-193-0"></span>**3.5 CDD module**

<span id="page-193-2"></span>ules.

194 of 295

+parameter

As defined in [\[TPS\\_ECUC\\_06001\]](#page-224-1) the [shortName](#page-288-1) of a VSMD module shall be the same as the [shortName](#page-288-1) of the StMD. According to this requirement the [shortName](#page-288-1)

**[TPS\_ECUC\_06036] Distinction of module definitions of Complex Drivers** dTo distinguish module definitions of Complex Drivers from each other the package structure

<span id="page-194-2"></span>**[TPS\_ECUC\_06037] [apiServicePrefix](#page-36-6) attribute for Complex Driver modules** dThe [apiServicePrefix](#page-36-6) attribute of a Complex Driver shall contain the module ab-

<span id="page-194-3"></span>**[constr\_3023] Usage of [apiServicePrefix](#page-36-6)** dThe attribute [apiServicePrefix](#page-36-6) is mandatory for VSMDs derived from the CDD StMD. The attribute shall not be provided

Consider a Complex Driver named "MyCdd". The VSMD of this Complex Driver has to be derived from the CDD StMD. The [shortName](#page-288-1) of the module definition of this Complex Driver has to be equal to "Cdd". The [apiServicePrefix](#page-36-6) attribute is mandatory

Note that the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor specific ones (see

**Module Description** The CDD module describes the minimal requirements that are

surrounding standardized BSW modules.

[CddEcucPartitionInteraction](#page-195-0) 0..1 This optional container holds the partition interaction configuration. [CddGeneral](#page-195-1) 0..1 Contains the general configuration parameters of the module.

— AUTOSAR CONFIDENTIAL —

<span id="page-194-0"></span>necessary for the configuration of a CDD with respect to the

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

for the VSMD of this Complex Driver and has to be equal to "MyCdd".

<span id="page-194-1"></span>of the module definition of a Complex Driver is always "Cdd".

for VSMDs derived from any other StMDs.c*()*

**Module SWS Item** ECUC\_Cdd\_00016

true

COMPILE

[CddComStackContribution](#page-196-0) 0..1 Contribution of COM Stack modules.

[CddGlobalTimeContribution](#page-213-1) 0..1 Contribution of Global Time modules.

**Container Name Multiplicity Scope / Dependency**

shall be used.c*()*

breviation.c*()*

[\[TPS\\_ECUC\\_02139\]](#page-233-0)).

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

195 of 295

**Module Name** Cdd

CddPartitionStoppedFunctionName: EcucFunctionNameDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

CddInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+destination

CddComStackContribution: EcucParamConfContainerDef

CddEcucPartitionInteraction: EcucParamConfContainerDef

CddGlobalTimeContribution: EcucParamConfContainerDef

<span id="page-195-1"></span>**Figure 3.18: Cdd Module**

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

<span id="page-195-0"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

> CddEcucPartitionRef: EcucReferenceDef

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

CddGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Contains the general configuration parameters of the module.

present it shall have the Id 0.

**Link time** – **Post-build time** –

+container

**Name** CddInstanceId [ECUC\_Cdd\_00084]

false

**SWS Item** [ECUC\_Cdd\_00083]

**Container Name** CddGeneral

**Parent Container** [CddGeneral](#page-195-1)

**Type** EcucIntegerParamDef

**Parent Container** [Cdd](#page-194-0)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Parent Container** [Cdd](#page-194-0)

**Value**

**Class**

196 of 295

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00038]

**Container Name** CddEcucPartitionInteraction

+container

+container

+container

Cdd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** This optional container holds the partition interaction configuration.

**Description** Function name to be called when the partition which is triggering the

**Description** Reference to the "EcucPartition" which executes the software which

0..1 Parameters that are necessary for the configuration of a

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

Communication Manager module.

Com Interface module.

Generic NM module.

— AUTOSAR CONFIDENTIAL —

0..1 Contribution of J1939Rm module

Complex Driver that serves as the UpperLayer of the

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddPartitionStoppedFunctionName [ECUC\_Cdd\_00040]

Complex Driver is stopped.

**Parent Container** [CddEcucPartitionInteraction](#page-195-0)

**Type** EcucFunctionNameDef

false

**Parent Container** [CddEcucPartitionInteraction](#page-195-0)

**Type** Reference to EcucPartition

**SWS Item** [ECUC\_Cdd\_00017] **Container Name** CddComStackContribution

<span id="page-196-0"></span>false

**Description** Contribution of COM Stack modules.

**Container Name Multiplicity Scope / Dependency**

**Name** CddEcucPartitionRef [ECUC\_Cdd\_00039]

triggers the CDD.

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Parent Container** [Cdd](#page-194-0)

**Configuration Parameters**

**Included Containers**

[CddComIfUpperLayer](#page-204-1)

[CddComMLowerLayer](#page-206-1)

[CddGenericNmLower](#page-207-1) [LayerContribution](#page-207-1)

[Contribution](#page-204-1)

[Contribution](#page-206-1)

[CddJ1939Rm](#page-212-1) [Contribution](#page-212-1)

197 of 295

**Default Value**

**Value**

**Value**

**Regular Expression Post-Build Variant**

**Scope / Dependency**

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

0..1 Parameters that are necessary for the configuration of a

0..1 Parameters that are necessary for the configuration of a

Complex Driver that serves as the UpperLayer of the

Complex Driver that serves as the UpperLayer of the

Pdu Router module.

Pdu Router module.

SoAd module.

The following sections describe particular COM stack modules and the interaction with

In the AUTOSAR COM Stack upper and lower layer Complex Drivers are allowed to access the Pdu Router. In both cases the Pdus that are exchanged between the CDD and the Pdu Router shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a HandleId. Figure [3.19](#page-197-1) shows an example of a Complex Driver between the CanIf and the PduR and one Complex Driver

<span id="page-197-1"></span>**Figure 3.19: CDD Example**

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Figure [3.20](#page-198-0) shows the CDD contribution in the configuration model.

tence of the respective APIs in the *Cdd*.

[CddPduRLowerLayer](#page-199-0)

[CddPduRUpperLayer](#page-199-1)

[CddSoAdUpperLayer](#page-209-0)

[Contribution](#page-199-0)

[Contribution](#page-199-1)

[Contribution](#page-209-0)

Complex Drivers.

<span id="page-197-0"></span>**3.5.1 Pdu Router**

above the PduR.

198 of 295

+destination

+destination

+destination

+destination

+destination

+destination

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CddComIfUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

199 of 295

CddComIfUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddComIfPduRef: EcucReferenceDef

CddComIfHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddComIfPduRef: EcucReferenceDef

+reference

+parameter

+parameter

+reference

+parameter

<span id="page-198-0"></span>**Figure 3.20: PduR and Com Interface contribution**

— AUTOSAR CONFIDENTIAL —

+reference

CddPduRLowerLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRLowerLayerPduRef: EcucReferenceDef

CddPduRLowerLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRLowerLayerPduRef: EcucReferenceDef

CddPduRUpperLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRUpperLayerPduRef: EcucReferenceDef

CddPduRUpperLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRUpperLayerPduRef: EcucReferenceDef

+reference

+parameter

+parameter

+reference

+reference

+parameter

CddPduRLowerLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

CddPduRUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddPduRLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRApiType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-199-1"></span>+parameter

**Figure 3.21: Configuration of the CDD interface API type**

**Description** Parameters that are necessary for the configuration of a Complex

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

Driver that serves as the UpperLayer of the Pdu Router module.

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

Driver that serves as the LowerLayer of the Pdu Router module.

between the CDD and the standardized BSW module.

<span id="page-199-0"></span>between the CDD and the standardized BSW module.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+parameter

+parameter

+parameter

+parameter

+parameter

CddPduRUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddSoAdUpperLayerTxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerRxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Configuration Parameters**

**Included Containers**

[Pdu](#page-201-0)

[Pdu](#page-200-0)

200 of 295

[CddPduRUpperLayerRx](#page-201-0)

[CddPduRUpperLayerTx](#page-200-0)

**Configuration Parameters**

**SWS Item** [ECUC\_Cdd\_00026]

**SWS Item** [ECUC\_Cdd\_00022]

**Container Name** CddPduRUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Container Name** CddPduRLowerLayerContribution

**Parent Container** [CddComStackContribution](#page-196-0)

**Parent Container** [CddComStackContribution](#page-196-0)

CddPduRUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R19-11

IF: EcucEnumerationLiteralDef

+literal

+literal

TP: EcucEnumerationLiteralDef

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

between the CDD and the standardized BSW module.

<span id="page-200-0"></span>between the CDD and the standardized BSW module.

**Included Containers**

[Pdu](#page-203-0)

[Pdu](#page-202-0)

[CddPduRLowerLayerRx](#page-203-0)

[CddPduRLowerLayerTx](#page-202-0)

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

201 of 295

**Value**

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Cdd\_00027]

**Container Name** CddPduRUpperLayerTxPdu **Parent Container** [CddPduRUpperLayerContribution](#page-199-1)

**Parent Container** [CddPduRUpperLayerTxPdu](#page-200-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRUpperLayerTxPdu](#page-200-0)

false

false

**Name** CddPduRUpperLayerHandleId [ECUC\_Cdd\_00029]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Name** CddPduRUpperLayerPduRef [ECUC\_Cdd\_00028]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Parent Container** [CddPduRUpperLayerTxPdu](#page-200-0)

<span id="page-201-0"></span>false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00043]

**Container Name** CddPduRUpperLayerRxPdu **Parent Container** [CddPduRUpperLayerContribution](#page-199-1)

**Parent Container** [CddPduRUpperLayerRxPdu](#page-201-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRUpperLayerRxPdu](#page-201-0)

false

false

**Name** CddPduRUpperLayerHandleId [ECUC\_Cdd\_00045]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

202 of 295

**Value**

**Value**

**Name** CddPduRUpperLayerPduRef [ECUC\_Cdd\_00044]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Parent Container** [CddPduRUpperLayerRxPdu](#page-201-0)

<span id="page-202-0"></span>false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00023]

**Container Name** CddPduRLowerLayerTxPdu **Parent Container** [CddPduRLowerLayerContribution](#page-199-0)

**Parent Container** [CddPduRLowerLayerTxPdu](#page-202-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRLowerLayerTxPdu](#page-202-0)

false

false

**Name** CddPduRLowerLayerHandleId [ECUC\_Cdd\_00025]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

203 of 295

**Value**

**Value**

**Name** CddPduRLowerLayerPduRef [ECUC\_Cdd\_00024]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Parent Container** [CddPduRLowerLayerTxPdu](#page-202-0)

<span id="page-203-0"></span>false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00046]

**Container Name** CddPduRLowerLayerRxPdu **Parent Container** [CddPduRLowerLayerContribution](#page-199-0)

**Parent Container** [CddPduRLowerLayerRxPdu](#page-203-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRLowerLayerRxPdu](#page-203-0)

false

false

**Name** CddPduRLowerLayerHandleId [ECUC\_Cdd\_00048]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

204 of 295

**Value**

**Value**

**Name** CddPduRLowerLayerPduRef [ECUC\_Cdd\_00047]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

A Complex Driver is not allowed to access the COM Stack modules FrDrv, CanDrv and LinDrv. For these modules there is no more than one user. Therefore the lower layer of the COM Stack Bus Interface modules (FrIf, LinIf, CanIf) is not regarded in the CDD module. Upper layer Complex Drivers are allowed to access the interface of these modules. Equal to the PduRContribution the CddComIfUpperLayerContribution of the Complex Driver implies a reference to the global Pdu and the definition of

a HandleId. Figure [3.20](#page-198-0) shows the CDD contribution in the configuration model.

**Description** Parameters that are necessary for the configuration of a Complex

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

— AUTOSAR CONFIDENTIAL —

<span id="page-204-1"></span>Driver that serves as the UpperLayer of the Com Interface module.

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

between the CDD and the standardized BSW module.

<span id="page-204-2"></span>between the CDD and the standardized BSW module.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

**Parent Container** [CddPduRLowerLayerRxPdu](#page-203-0)

false

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

<span id="page-204-0"></span>**3.5.2 COM Interface modules**

tence of the respective APIs in the *Cdd*.

**Configuration Parameters**

**Included Containers**

[Pdu](#page-205-0)

[Pdu](#page-204-2)

205 of 295

[CddComIfUpperLayerRx](#page-205-0)

[CddComIfUpperLayerTx](#page-204-2)

**Configuration Parameters**

**SWS Item** [ECUC\_Cdd\_00018]

**SWS Item** [ECUC\_Cdd\_00019]

**Container Name** CddComIfUpperLayerTxPdu **Parent Container** [CddComIfUpperLayerContribution](#page-204-1)

**Parent Container** [CddComStackContribution](#page-196-0)

**Container Name** CddComIfUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Value**

**Name** CddComIfHandleId [ECUC\_Cdd\_00021]

**Description** ECU wide unique, symbolic handle for the Pdu.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Parent Container** [CddComIfUpperLayerTxPdu](#page-204-2)

false

false

**Parent Container** [CddComIfUpperLayerTxPdu](#page-204-2)

<span id="page-205-0"></span>false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00049]

**Container Name** CddComIfUpperLayerRxPdu **Parent Container** [CddComIfUpperLayerContribution](#page-204-1)

**Parent Container** [CddComIfUpperLayerRxPdu](#page-205-0)

false

false

**Name** CddComIfHandleId [ECUC\_Cdd\_00051]

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddComIfPduRef [ECUC\_Cdd\_00020]

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

206 of 295

**Range** 0 .. 65535

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

**Range** 0 .. 65535

CddComMLowerLayerChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-206-1"></span>+destination

Driver that serves as the LowerLayer of the Communication Manager

1..\* This container contains the network specific parameters.

<span id="page-206-2"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CddComMLowerLayerChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

**Name** CddComIfPduRef [ECUC\_Cdd\_00050]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

Complex Drivers are allowed to access the Communication Manager on the upper layer. The contribution of the lower layer Complex Driver implies for each channel a reference to to the unique handle to identify one certain network handle in the ComM

> CddComMLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**Figure 3.22: ComM lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

**Parent Container** [CddComIfUpperLayerRxPdu](#page-205-0)

false

+subContainer

**Container Name** CddComMLowerLayerContribution

module.

**Container Name Multiplicity Scope / Dependency**

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

<span id="page-206-0"></span>**3.5.3 Communication Manager**

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item** [ECUC\_Cdd\_00030]

**SWS Item** [ECUC\_Cdd\_00031]

**Container Name** CddComMLowerLayerChannel **Parent Container** [CddComMLowerLayerContribution](#page-206-1)

**Configuration Parameters**

**Included Containers**

[CddComMLowerLayer](#page-206-2)

[Channel](#page-206-2)

207 of 295

**Parent Container** [CddComStackContribution](#page-196-0)

**Value**

configuration.

CddGenericNmLowerLayerChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CddGenericNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+subContainer

<span id="page-207-1"></span>+destination

Driver that serves as the LowerLayer of the Generic NM module.

1..\* NM Channel specific configuration parameters.

**Description** This container contains the network specific parameters.

**Name** CddComMLowerLayerChannelRef [ECUC\_Cdd\_00032]

**Description** Unique handle to identify one certain network. Reference to one of the network handles configured for the ComM.

Complex Drivers are allowed to access the GenericNm module on the upper layer. The contribution of the lower layer Complex Driver implies in each NmChannel configura-

> CddGenericNmLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**Figure 3.23: GenericNm lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

**Parent Container** [CddComMLowerLayerChannel](#page-206-2)

false

tion a reference to the respective NM channel handle.

+subContainer

**Container Name** CddGenericNmLowerLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Type** Symbolic name reference to ComMChannel

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

<span id="page-207-0"></span>**3.5.4 Generic Network Management**

**SWS Item** [ECUC\_Cdd\_00033]

**Parent Container** [CddComStackContribution](#page-196-0)

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Configuration Parameters**

**Included Containers**

[CddGenericNmLower](#page-208-1)

[LayerChannel](#page-208-1)

208 of 295

**Value**

**SWS Item** [ECUC\_Cdd\_00034]

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

<span id="page-208-0"></span>**3.5.5 Socket Adaptor**

**Value**

209 of 295

**Container Name** CddGenericNmLowerLayerChannel **Parent Container** [CddGenericNmLowerLayerContribution](#page-207-1)

**Parent Container** [CddGenericNmLowerLayerChannel](#page-208-1)

false

**Description** NM Channel specific configuration parameters.

in ComMChannelId.

**Type** Symbolic name reference to ComMChannel

**Name** CddGenericNmComMNetworkHandleRef [ECUC\_Cdd\_00035]

Complex Drivers are allowed to access the SoAd module on the upper layer. The Pdus that are exchanged between the CDD and the SoAd shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

HandleId. Figure [3.24](#page-209-1) shows the CDD contribution in the configuration model.

<span id="page-208-1"></span>ComMChannel and provides access to the unique channel index value

**Description** This reference points to the unique channel defined by the

+destination

+destination

CddSoAdUpperLayerPduRef: EcucReferenceDef

CddSoAdUpperLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

IF: EcucEnumerationLiteralDef

TP: EcucEnumerationLiteralDef

+literal

+literal

+reference

+parameter

+reference

<span id="page-209-1"></span><span id="page-209-0"></span>+parameter

**Figure 3.24: SoAd contribution**

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

Driver that serves as the UpperLayer of the SoAd module.

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

between the CDD and the standardized BSW module.

<span id="page-209-2"></span>between the CDD and the standardized BSW module.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CddSoAdUpperLayerHandleId: EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 1 upperMultiplicity = 1 min = 0 max = 65535

CddSoAdUpperLayerPduRef: EcucReferenceDef

CddSoAdUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CddSoAdUpperLayerTxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerRxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter

CddPduRApiType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

**SWS Item** [ECUC\_Cdd\_00060]

**SWS Item** [ECUC\_Cdd\_00061]

**Container Name** CddSoAdUpperLayerTxPdu **Parent Container** [CddSoAdUpperLayerContribution](#page-209-0)

**Configuration Parameters**

**Included Containers**

[Pdu](#page-210-0)

[Pdu](#page-209-2)

210 of 295

[CddSoAdUpperLayerRx](#page-210-0)

[CddSoAdUpperLayerTx](#page-209-2)

**Container Name** CddSoAdUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [CddComStackContribution](#page-196-0)

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-209-2)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-209-2)

false

false

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-209-2)

false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00062]

**Container Name** CddSoAdUpperLayerRxPdu **Parent Container** [CddSoAdUpperLayerContribution](#page-209-0)

**Name** CddSoAdUpperLayerHandleId [ECUC\_Cdd\_00064]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddSoAdUpperLayerPduRef [ECUC\_Cdd\_00063]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

— AUTOSAR CONFIDENTIAL —

<span id="page-210-0"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

211 of 295

**Value**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** IF

**Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Range** 0 .. 65535

**Multiplicity**

**Default Value Post-Build Variant**

**Scope / Dependency**

**Value**

**Value**

212 of 295

**Value**

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-210-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-210-0)

false

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-210-0)

false

**Type** Reference to Pdu

**Name** CddSoAdUpperLayerHandleId [ECUC\_Cdd\_00066]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddSoAdUpperLayerPduRef [ECUC\_Cdd\_00065]

The J1939Rm provides a CDD interface with several callout functions. To be able to generate a header file for a CDD that can in turn be included in J1939Rm to make the

callout prototypes available a J1939Rm CDD contribution is available.

**Name** CddJ1939RmAckIndication [ECUC\_Cdd\_00081]

**Name** CddJ1939RmRequestIndication [ECUC\_Cdd\_00080]

**Description** Defines whether the <User>\_RequestIndication callback function is

**Name** CddJ1939RmRequestTimeoutIndication [ECUC\_Cdd\_00082]

function is implemented.

**Description** Defines whether the <User>\_RequestTimeoutIndication callback

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-212-1"></span>implemented.

implemented.

**Description** Defines whether the <User>\_AckIndication callback function is

**SWS Item** [ECUC\_Cdd\_00079] **Container Name** CddJ1939RmContribution **Parent Container** [CddComStackContribution](#page-196-0) **Description** Contribution of J1939Rm module

**Parent Container** [CddJ1939RmContribution](#page-212-1)

**Type** EcucBooleanParamDef

**Parent Container** [CddJ1939RmContribution](#page-212-1)

**Type** EcucBooleanParamDef

**Parent Container** [CddJ1939RmContribution](#page-212-1)

**Type** EcucBooleanParamDef

false

false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

false

<span id="page-212-0"></span>**3.5.6 J1939Rm**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**No Included Containers**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

213 of 295

**Value**

**Value**

<span id="page-213-0"></span>**3.5.7 Global Time Synchronization**

Cdd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

CddGlobalTimeTxPeriod: EcucFloatParamDef

+parameter

**SWS Item** [ECUC\_Cdd\_00068]

**Parent Container** [Cdd](#page-194-0)

**Configuration Parameters**

214 of 295

**Container Name** CddGlobalTimeContribution

**Description** Contribution of Global Time modules.

min = 0.0

Complex Drivers, which implement Timebase Providers for Global Time Synchroniza-

CddGlobalTimeContribution: EcucParamConfContainerDef

CddGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

CddGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CddGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddGlobalTimeSlavePduRef: EcucReferenceDef

<span id="page-213-1"></span>CddComIfUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+destination

tion, are allowed to access the StbM to manage the synchronized time-bases.

Figure [3.25](#page-213-2) shows the CDD contribution in the configuration model.

+container

lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddGlobalTimeMasterPduRef: EcucReferenceDef

+reference +reference

**Figure 3.25: Global time contribution**

— AUTOSAR CONFIDENTIAL —

<span id="page-213-2"></span>CddComIfUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

AUTOSAR CP R19-11

CddSynSynchronizedTimeBaseRef: EcucReferenceDef requiresSymbolicNameValue = true

> CddGlobalTimeDomainId: EcucIntegerParamDef

min = 0 max = 31

+destination

+reference

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

domain. The CddGlobalTimeContribution can

CddGlobalTimeContribution can administrate several global time domains at the same time that in itself form a hierarchy of domains and

administrate several global time domains at the same time that in itself form a hierarchy of domains and

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Included Containers**

**Default Value Post-Build Variant**

**Value**

**Value**

215 of 295

**Range** 0 .. 31

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00072]

**Container Name Multiplicity Scope / Dependency**

sub-domains.

**Name** CddGlobalTimeDomainId [ECUC\_Cdd\_00071]

**Name** CddSynSynchronizedTimeBaseRef [ECUC\_Cdd\_00070]

**Description** Mandatory reference to the required synchronized time-base.

[CddGlobalTimeMaster](#page-214-1) 0..1 Configuration of the global time master. Each global

configured ECU. [CddGlobalTimeSlave](#page-215-0) 0..1 Configuration of a global time slave. Each global time

— AUTOSAR CONFIDENTIAL —

time domain is required to have exactly one global time master. This master may or may not exist on the

domain is required to have at least one time slave. The configured ECU may or may not represent a time slave.

<span id="page-214-1"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**SWS Item** [ECUC\_Cdd\_00069] **Container Name** CddGlobalTimeDomain **Parent Container** [CddGlobalTimeContribution](#page-213-1)

**Parent Container** [CddGlobalTimeDomain](#page-214-0) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**Parent Container** [CddGlobalTimeDomain](#page-214-0)

false

false

**Container Name Multiplicity Scope / Dependency**

[CddGlobalTimeDomain](#page-214-0) 1..\* This represents the existence of a CDD global time

**Description** This represents the existence of a CDD global time domain. The

<span id="page-214-0"></span>sub-domains.

**Container Name** CddGlobalTimeMaster **Parent Container** [CddGlobalTimeDomain](#page-214-0)

**Parent Container** [CddGlobalTimeMaster](#page-214-1)

**Type** EcucFloatParamDef

**SWS Item** [ECUC\_Cdd\_00073] **Container Name** CddGlobalTimeSlave **Parent Container** [CddGlobalTimeDomain](#page-214-0)

**SWS Item** [ECUC\_Cdd\_00075] **Container Name** CddGlobalTimeMasterPdu

false

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Included Containers**

[CddGlobalTimeMaster](#page-215-1)

**Configuration Parameters**

**Included Containers**

216 of 295

**Value**

[Pdu](#page-215-1)

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Description** Configuration of the global time master. Each global time domain is

may not exist on the configured ECU.

**Description** This represents configuration of the TX period. Unit: seconds

**Description** Configuration of a global time slave. Each global time domain is

[CddGlobalTimeSlavePdu](#page-216-0) 0..1 This container encloses the configuration of the PDU

— AUTOSAR CONFIDENTIAL —

may not represent a time slave.

**Name** CddGlobalTimeTxPeriod [ECUC\_Cdd\_00074]

required to have exactly one global time master. This master may or

0..1 This container encloses the configuration of the PDU

Please note that the configuration of

required to have at least one time slave. The configured ECU may or

Please note that the configuration of

<span id="page-215-1"></span>carrying timeSync information.

<span id="page-215-0"></span>carrying timeSync information.

that is supposed to contain the global time information.

CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are using Pdus for

that is supposed to contain the global time information.

CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are using Pdus for

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Parent Container** [CddGlobalTimeMaster](#page-214-1)

**Parent Container** [CddGlobalTimeMasterPdu](#page-215-1)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00077] **Container Name** CddGlobalTimeSlavePdu **Parent Container** [CddGlobalTimeSlave](#page-215-0)

**Parent Container** [CddGlobalTimeSlavePdu](#page-216-0)

**Post-Build Variant**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**No Included Containers**

**Value**

217 of 295

**Value**

**Description** This container encloses the configuration of the PDU that is supposed to contain the global time information.

Pdus for carrying timeSync information.

**Description** This represents the reference to the Pdu taken to transmit the global

**Description** This container encloses the configuration of the PDU that is supposed to contain the global time information.

Pdus for carrying timeSync information.

**Description** This represents the reference to the Pdu taken to transmit the global

— AUTOSAR CONFIDENTIAL —

**Name** CddGlobalTimeSlavePduRef [ECUC\_Cdd\_00078]

**Type** Reference to CddComIfUpperLayerRxPdu

false

<span id="page-216-0"></span>Please note that the configuration of CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are using

time information. All the time slaves are supposed to receive the Pdu.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddGlobalTimeMasterPduRef [ECUC\_Cdd\_00076]

sender of this Pdu.

**Type** Reference to CddComIfUpperLayerTxPdu

false

Please note that the configuration of CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are using

time information. The global time master of a global time domain is the

<span id="page-217-0"></span>**3.6 EcuM configuration to initialize post-build capable BSW Mod-**

The EcuMDriverInitItem contains EcuMModuleRef references to configurations [\(](#page-110-0) [EcucModuleConfigurationValues](#page-110-0)) of module instances which shall be initialized

[EcucModuleConfigurationValues](#page-110-0) may contain [VariationPoint](#page-291-0)s. In order to initialize a post-build capable BSW module the reference in the [VariationPoint](#page-291-0) to the [PostBuildVariantCriterion](#page-287-0) with the right [PostBuildVariantCriteri-](#page-287-1)

Which [PredefinedVariant](#page-288-2)s exist is defined by [EcucPostBuildVariants](#page-168-1) as de-

<span id="page-217-1"></span>**3.7 Optional reporting of Production Errors and Extended Produc-**

The reporting of Production errors from any BSW Module to the Dem is configurable (see figure [2.16](#page-82-0) for an example). The respective [EcucReferenceDef](#page-75-0)s with the attribute [requiresSymbolicNameValue](#page-74-5) set to true from the reporting module to the

**[TPS\_ECUC\_02143] Optional configuration of Production Error and Extended Production Error reporting** dThe configuration of Production Error and Extended Production Error reporting is optional for the reporting BSW module. Due to further functional requirements in the reporting BSW Module it may still be required to detect the Production Error or Extended Production Error and behave accordingly, even when the

Another possibility is to configure and report the Production Error or Extended Production Error to the Dem and then filter inside the Dem configuration the behavior for this

Typically the time related parameters in AUTOSAR are given as float values. Nevertheless for some parameters the unit [ticks] is required. The advantage of having ticks in the ECU configuration is that the final value is already known before the code generator is called. Otherwise it depends on the implementer of the code generator what

**[TPS\_ECUC\_08010] Ticks in the Ecuc Parameter Value description** dAn error shall be generated if the generated number of ticks with the current main cycle does not

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-217-2"></span>**3.8 Converting time parameters of main functions to ticks**

**ules**

scribed in section [3.3.3.](#page-168-0)

**tion Errors**

<span id="page-217-3"></span>final value is calculated.

218 of 295

match the desired timing.c*()*

<span id="page-217-4"></span>DemEventParameter are optional.

reporting to the Dem is not configured.c*()*

DemEventParameter such that it will not have an effect.

[onValue](#page-287-1) shall be used (see section [2.4.7\)](#page-143-0).

by EcuM.

McuMode: EcucIntegerParamDef symbolicNameValue = true

McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

McuClockSettingId: EcucIntegerParamDef symbolicNameValue = true

McuClockReferencePointFrequency: EcucFloatParamDef

min = 0 max = INF

+parameter

McuRamDefaultValue: EcucIntegerParamDef

McuRamSectionSize: EcucIntegerParamDef

McuRamSectionWriteSize: EcucIntegerParamDef

McuRamSectionBaseAddress: EcucIntegerParamDef

min = 0 max = 4294967295

min = 0 max = 4294967295 defaultValue = 8

<span id="page-218-1"></span>Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+parameter

min = 0 max = 4294967295

min = 0 max = 255

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 255

<span id="page-218-0"></span>**3.9 Clock Tree Configuration**

erties independent of the hardware.

Hz) is provided.

know the actual hardware specific parameters.

McuModuleConfiguration: EcucParamConfContainerDef

**SWS Item** [ECUC\_Mcu\_00174] **Container Name** McuClockReferencePoint

219 of 295

Mcu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

+container

In the standardized ECU Configuration Parameter Definition only HW independent parameters can be specified. Since the clock tree is highly HW dependent the MCU clock reference point has been introduced which allows an abstract description of clock prop-

Thus the details of the clock tree configuration shall be hardware/vendor specific additions to the MCU Driver Configuration added by the implementor of the MCU Driver. This means, that other drivers (possibly vendor specific), such as CAN Driver, need a mechanism to derive the correct settings for their timing registers, since they do not

The MCU module defines a container [McuClockReferencePoint](#page-218-1) (multiplicity 1..\*). In this container a parameter McuClockReferencePointFrequency (type float, in

> McuRamSectorSettingConf: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 3.26: MCU Setting**

— AUTOSAR CONFIDENTIAL —

+subContainer

+subContainer

+subContainer

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

McuClockSettingConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Parent Container** McuClockSettingConfig

**Parent Container** [McuClockReferencePoint](#page-218-1)

true

**Type** EcucFloatParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

220 of 295

**Range** [0 .. INF]

**Scope / Dependency** scope: ECU

further by setting local prescalers and dividers.

that can be connected physically to that peripheral.

**Description** This container defines a reference point in the Mcu Clock tree. It

**Name** McuClockReferencePointFrequency [ECUC\_Mcu\_00175]

**Link time** –

The ECU integrator and/or MCU configuration/generation tool need to derive from those required output frequencies - together with other parameters such as input clock frequency - how its internal settings for prescalers, muxes, etc. need to be configured.

The users of clock frequencies (e.g. CanDrv, LinDrv, PWM) define in their configuration a reference to the container [McuClockReferencePoint](#page-218-1) that allows them to select which input clock they choose. In that container the modules generator will find the frequency to use as input frequency (value of parameter McuClockReference-PointFrequency). The users of clock frequencies might need to adjust the clock

The configuration editor for the peripheral module (i.e. CanDrv configuration editor) can support the integrator by only allowing a selection of those clock reference points

The design guideline is that all settings until the MCU clock reference point are under the responsibility of the MCU Driver (see figure [3.27\)](#page-220-0). Further adjustments on the clock

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

frequency are under the responsibility of the specific user peripheral's driver.

**Description** This is the frequency for the specific instance of the

defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only

one frequency is used), there is one frequency to be defined.

McuClockReferencePoint container. It shall be given in Hz.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-220-0"></span>**Figure 3.27: Clocktree example**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

221 of 295

BSW Module Vendor-Specific Configuration Parameter Definition

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Basic Software Module Developer

0..1

<span id="page-221-0"></span>**4 Rules to follow in different configuration activities**

chapter 3.6.1.3).

222 of 295

**ized module definitions**

breviated StMD in this chapter) is depicted in figure [4.1.](#page-221-2)

Basic Software Designer

specific containers and references (marked with red color).

<span id="page-221-2"></span>AUTOSAR Standardized ECU Configuration Parameter Definition

This chapter defines rules relevant for the relation between standardized module definitions and vendor specific module definitions, rules for building the base ECU configuration Value description and rules for configuration editors. The generation of the base ECU configuration Value description as a part of the ECU configuration process is explained in the AUTOSAR Methodology ( [\[1\]](#page-14-0), chapter 2.7.3 and

<span id="page-221-1"></span>**4.1 Deriving vendor specific module definitions from standard-**

The basic relationship between the Vendor Specific Module Definition (abbreviated with VSMD in this chapter) and Standardized Module Definition (ab-

> Define Vendor Specific Module Definition

**Figure 4.1: Generating Vendor Specific Module Definitions (per module)**

Please note that also a pure VSMD which has no counterpart in the StMD is allowed to exist. Vendor specific parameters/containers/references with no relationship to StMD may also be available in a VSMD. Figure [4.2](#page-222-0) shows an example with pure vendor

— AUTOSAR CONFIDENTIAL —

<sup>1</sup> «input» «output» <sup>1</sup>

«performs»

0..1

«performs»

CanIfDriverRef

CanIfTrcvRef

DEST-REF (1)

pure vendor specific reference

pure vendor specific reference definition

CanGeneral

CanDrvTrcvChannel

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

pure vendor specific container

<span id="page-222-0"></span>**- AUTOSAR Confidential -**

<span id="page-222-1"></span>In example [4.1](#page-222-1) the StMD of the two modules of figure [4.2](#page-222-0) is defined.

**Figure 4.2: Relation between STMD and VSMD**

STMD VSMD

Refine

Refine

VendorX/CanIf

VendorY/CanDrv

2 20.03.2007 AUTOSAR\_SystemTemplate

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**EcucDefs**</SHORT-NAME>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**<SHORT-NAME>**CanDrv**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**CanIfDriver**</SHORT-NAME>**

**<SHORT-NAME>**CanIfDriverRef**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/CanDrv/CanGeneral**</DESTINATION-REF>**

CanIfDriverRef

DEST-REF

CanGeneral

CanIf

CanDrv

**Example 4.1 <AR-PACKAGE>**

223 of 295

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

AUTOSAR CP R19-11

DEST-REF (2)

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-223-0"></span>specific container CanDrvTrcvContainer has been introduced.

In Example [4.2](#page-223-0) the VSMD of a CanDrv implementation is shown. Here a vendor

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/CanDrv/CanGeneral**</DESTINATION-REF>**

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ VendorY/CanDrv/CanDrvTrcvChannel**</DESTINATION-REF>**

In Example [4.3](#page-223-1) the VSMD of a CanIf implementation is shown. The implicitly refined reference CanIfDriverRef still has the DESTINATION-REF in the VSMD pointing to

Additionally the pure vendor specific reference CanIfTrcvRef has been introduced which points to the vendor specific container CanDrvTrcvContainer using the

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-223-1"></span>DESTINATION-REF with a fully qualified vendor specific short-name path.

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<SHORT-NAME>**VendorX**</SHORT-NAME>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

CanIf**</REFINED-MODULE-DEF-REF>**

**<SHORT-NAME>**CanIfDriver**</SHORT-NAME>**

**<SHORT-NAME>**CanIfDriverRef**</SHORT-NAME>**

**<SHORT-NAME>**CanIfDrvTrcvRef**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF> <ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

the standardized AUTOSAR short-name path.

**<SHORT-NAME>**VendorY**</SHORT-NAME>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**Example 4.2 <AR-PACKAGE>**

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE>**

**Example 4.3 <AR-PACKAGE>**

224 of 295

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

*[ECUC\\_00002\)](#page-21-16)*

[figVariant](#page-36-5) in the StMD.c*()*

begins with "/VendorY/Can".c*()*

*[00086\)](#page-22-16)*

225 of 295

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**CanDrv**</SHORT-NAME>**

CanDrv**</REFINED-MODULE-DEF-REF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

<span id="page-224-0"></span>conforms to its AUTOSAR specification.c*[\(SRS\\_BSW\\_00167\)](#page-22-17)*

**<SHORT-NAME>**CanTrcvChannel**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

<span id="page-224-2"></span>**[TPS\_ECUC\_06038] Rules to validate a BSW module implementation** dThe following rules shall be checked by tools that validate whether a SW module implementation

• **[TPS\_ECUC\_01001] [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of modules in the VSMD** dThe [lowerMultiplicity](#page-49-1) of the module in the VSMD shall be equal or bigger to what is defined in the StMD. The [upperMultiplic](#page-49-0)[ity](#page-49-0) of that module shall be equal or less to what is defined in the StMD. StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult.c*[\(RS\\_-](#page-21-16)*

<span id="page-224-1"></span>• **[TPS\_ECUC\_06001] [shortName](#page-288-1) of a VSMD module** dThe [shortName](#page-288-1) of a VSMD module shall be the same as the [shortName](#page-288-1) of the StMD.c*[\(RS\\_ECUC\\_-](#page-22-16)*

<span id="page-224-3"></span>• **[TPS\_ECUC\_06049] Restriction of [supportedConfigVariant](#page-36-5)s in the VSMD** dThe supported [EcucModuleDef](#page-36-0).[supportedConfigVariant](#page-36-5) shall be restricted in the VSMD to the actually supported configuration variants of this implementation. This can be a subset of the [EcucModuleDef](#page-36-0).[supportedCon-](#page-36-5)

• **[TPS\_ECUC\_06003] Package structure of the VSMD** dThe package structure of the VSMD has to be different than "/AUTOSAR/EcucDefs/" so that it is possible to distinguish the standardized from the vendor specific module definitions. Example [4.4](#page-225-0) shows the difference between the VSMD and StMD. The package structure of the vendor specific CanIf module definition begins with "/VendorX/- CanIf" and the package structure of the vendor specific CanDrv module definition

<span id="page-224-4"></span>• **[TPS\_ECUC\_06015] DESTINATION-REF in the VSMD** dThe DESTINATION-REF in the VSMD shall point to the standardized AUTOSAR short-name path (e.g. /AUTOSAR/EcucDefs/Can/CanController) if the reference definition has an

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

STMD counterpart. In this case the vendor specific short-name path (e.g. /VendorX/Can) shall not be used. Example [4.4](#page-225-0) shows a DESTINATION-REF from the CanIf module provided from VendorX to the CanDrv module provided by VendorY. The DESTINATION-REF content is not changed from "/AUTOSAR/EcucDefs/..."

<span id="page-225-1"></span>• **[TPS\_ECUC\_06046] Vendor specific reference definition with no counterpart in the STMD** dA pure vendor specific reference definition (which has no

In either case it is possible to use the fully qualified vendor specific short-name path for the DESTINATION-REF. Only for the first option (reference to standardized container) it is alternatively possible to use the standardized AUTOSAR

**–** to a standardized container (has a counterpart in the STMD) or

in the VSMD.c*()*

short-name path.c*()*

<span id="page-225-0"></span>**Example 4.4**

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

counterpart in the STMD) can refer either

**–** to a vendor specific container.

CanIf and CanDrv AUTOSAR standardized XML:

**<SHORT-NAME>**EcucDefs**</SHORT-NAME>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**<SHORT-NAME>**Can**</SHORT-NAME>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

**<SHORT-NAME>**CanIfDriverConfig**</SHORT-NAME>**

**<!--Reference Definition:CanIfDriverRef-->**

**<SHORT-NAME>**CanIfDriverRef**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Can/CanGeneral**</DESTINATION-REF>**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS>**

226 of 295

**</ECUC-MODULE-DEF>**

**<SHORT-NAME>**VendorX**</SHORT-NAME>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

CanIf**</REFINED-MODULE-DEF-REF>**

**<SHORT-NAME>**CanIfDriverConfig**</SHORT-NAME>**

**<!--Reference Definition:CanIfDriverRef-->**

**<SHORT-NAME>**CanIfDriverRef**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Can/CanGeneral**</DESTINATION-REF>**

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Can**<**

For all [EcucContainerDef](#page-39-2)s and [EcucParameterDef](#page-60-0)s and [EcucAbstractRef-](#page-74-2)

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[erenceDef](#page-74-2)s defined within the [EcucModuleDef](#page-36-0) in the StMD, it holds:

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**<SHORT-NAME>**VendorY**</SHORT-NAME>**

**<SHORT-NAME>**Can**</SHORT-NAME>**

**/REFINED-MODULE-DEF-REF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE>**

227 of 295

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

CanDrv VendorY XML:

CanIf VendorX XML:

**<AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-227-0"></span>• **[TPS\_ECUC\_06007] Elements defined in the StMD shall be present in the VSMD** dElements defined in the StMD shall be present in the VSMD and shall not be omitted, even if the [upperMultiplicity](#page-49-0) of an element in the VSMD is set to 0.c*[\(RS\\_ECUC\\_00002,](#page-21-16) [SRS\\_BSW\\_00171,](#page-22-4) [RS\\_ECUC\\_00055,](#page-21-7) [RS\\_ECUC\\_-](#page-21-8)*

<span id="page-227-1"></span>• **[TPS\_ECUC\_06008] [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of elements in the VSMD** dThe [lowerMultiplicity](#page-49-1) of an element in the VSMD shall be bigger or equal and the [upperMultiplicity](#page-49-0) shall be equal or less

StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult.c*()*

<span id="page-227-3"></span>• **[TPS\_ECUC\_08006] The value of the [EcucContainerDef](#page-39-2).[multiplicity-](#page-40-2)[ConfigClass](#page-40-2) attribute in the VSMD in case it is defined in the StMD** dIf the [multiplicityConfigClass](#page-40-2) attribute of an [EcucContainerDef](#page-39-2) is defined in the StMD and its [upperMultiplicity](#page-49-0) is greater than [lowerMulti](#page-49-1)[plicity](#page-49-1), [multiplicityConfigClass](#page-40-2).[configClass](#page-54-0) for each [multiplic](#page-40-2)[ityConfigClass](#page-40-2).[configVariant](#page-54-1) in the VSMD shall be the same or higher (where [PreCompile](#page-55-2) is considered to be the lowest and [PostBuild](#page-55-4) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-36-5) of the corresponding [EcucModuleDef](#page-36-0).c

<span id="page-227-4"></span>• **[TPS\_ECUC\_08036] The value of the [EcucParameterDef](#page-60-0).[valueCon](#page-52-2)[figClass](#page-52-2) and the [EcucAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-52-2) attributes in the VSMD in case they are not defined in the StMD** dIf the [value-](#page-52-2)[ConfigClass](#page-52-2) attribute for an [EcucParameterDef](#page-60-0) or an [EcucAbstractRe](#page-74-2)[ferenceDef](#page-74-2) is not defined in the StMD, it shall be defined in the VSMD for all

<span id="page-227-5"></span>• **[TPS\_ECUC\_08037] The value of the [EcucParameterDef](#page-60-0).[multiplicity-](#page-51-3)[ConfigClass](#page-51-3) and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityCon](#page-51-3)[figClass](#page-51-3) attributes in the VSMD in case they are not defined in the StMD** dIf the [multiplicityConfigClass](#page-51-3) attribute for an [EcucParameterDef](#page-60-0) or an [EcucAbstractReferenceDef](#page-74-2) is not defined in the StMD, it shall be defined in the VSMD for all [EcucParameterDef](#page-60-0)s and [EcucAbstractReferenceDef](#page-74-2)s.c

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[EcucParameterDef](#page-60-0)s and [EcucAbstractReferenceDef](#page-74-2)s.c*()*

cludes vendor specific [EcucContainerDef](#page-39-2)s.c*()*

<span id="page-227-2"></span>**[TPS\_ECUC\_08005] The value of the [EcucContainerDef](#page-39-2).[multiplicity-](#page-40-2)[ConfigClass](#page-40-2) attribute in the VSMD in case it is not defined in the StMD** dIf the [multiplicityConfigClass](#page-40-2) attribute of an [EcucContainerDef](#page-39-2) is not defined in the StMD, it shall be defined in the VSMD for all [EcucContainerDef](#page-39-2)s that have [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1). This in-

*[00070\)](#page-21-8)*

*()*

<span id="page-227-6"></span>*()*

228 of 295

than in the StMD:

• **[TPS\_ECUC\_08038] The value of the [EcucParameterDef](#page-60-0).[valueCon](#page-52-2)[figClass](#page-52-2) and the [EcucAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-52-2) attributes in the VSMD in case they are defined in the StMD** dIf the [valueCon](#page-52-2)[figClass](#page-52-2) attribute for an [EcucParameterDef](#page-60-0) or an [EcucAbstractRefer](#page-74-2)[enceDef](#page-74-2) is defined in the StMD, [valueConfigClass](#page-52-2).[configClass](#page-54-0) for each [valueConfigClass](#page-52-2).[configVariant](#page-54-1) in the VSMD shall be the same or higher (where [PreCompile](#page-55-2) is considered to be the lowest and [PostBuild](#page-55-4) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-36-5) of the corresponding [EcucModuleDef](#page-36-0).c

<span id="page-228-2"></span>• **[TPS\_ECUC\_08039] The value of the [EcucParameterDef](#page-60-0).[multiplicity-](#page-51-3)[ConfigClass](#page-51-3) and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityCon](#page-51-3)[figClass](#page-51-3) attributes in the VSMD in case they are defined in the StMD** dIf the [multiplicityConfigClass](#page-51-3) attribute for an [EcucParameterDef](#page-60-0) or an [Ecu](#page-74-2)[cAbstractReferenceDef](#page-74-2) is defined in the StMD, [multiplicityConfig-](#page-51-3)[Class](#page-51-3).[configClass](#page-54-0) for each [multiplicityConfigClass](#page-51-3).[configVari](#page-54-1)[ant](#page-54-1) in the VSMD shall be the same or higher (where [PreCompile](#page-55-2) is considered to be the lowest and [PostBuild](#page-55-4) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVari-](#page-36-5)

<span id="page-228-0"></span>• **[TPS\_ECUC\_08021] The value of the [EcucModuleDef](#page-36-0).[postBuildVari](#page-36-2)[antSupport](#page-36-2) attribute in the VSMD in case it is not defined in the StMD** dIf the [postBuildVariantSupport](#page-36-2) attribute for an [EcucModuleDef](#page-36-0) is not defined in the StMD, the corresponding VSMD can set it to either false or true.c

<span id="page-228-3"></span>• **[TPS\_ECUC\_08041] The value of the [EcucModuleDef](#page-36-0).[postBuildVari](#page-36-2)[antSupport](#page-36-2) attribute in the VSMD in case it set to false in the StMD** dIf the [postBuildVariantSupport](#page-36-2) attribute for an [EcucModuleDef](#page-36-0) is set to false,

This means that if the value of the [postBuildVariantSupport](#page-36-2) attribute for one BSW module is set to false in the StMD, this BSW module does not support

<span id="page-228-4"></span>• **[TPS\_ECUC\_08042] The value of the [EcucModuleDef](#page-36-0).[postBuildVari](#page-36-2)[antSupport](#page-36-2) attribute in the VSMD in case it is set to true in the StMD** dIf the [postBuildVariantSupport](#page-36-2) attribute for an [EcucModuleDef](#page-36-0) is set to

This means that if the value of the [postBuildVariantSupport](#page-36-2) attribute for one BSW module is set to true in the StMD, this BSW module supports variation

<span id="page-228-1"></span>• **[TPS\_ECUC\_08025] The value of the [EcucContainerDef](#page-39-2).[postBuildVari](#page-40-1)[antMultiplicity](#page-40-1) attribute in the VSMD in case it is not defined in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

true, the corresponding VSMD can set it to either false or true.c*()*

points bound at post-build time which may or may not be used.

[ant](#page-36-5) of the corresponding [EcucModuleDef](#page-36-0).c*()*

the corresponding VSMD shall also set it to false.c*()*

variation points bound at post-build time.

*()*

*()*

229 of 295

the [postBuildVariantMultiplicity](#page-40-1) attribute of an [EcucContainerDef](#page-39-2) in this [EcucModuleDef](#page-36-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucContainerDef](#page-39-2)s that have [upperMultiplicity](#page-49-0) greater than [low](#page-49-1)[erMultiplicity](#page-49-1). This includes vendor specific [EcucContainerDef](#page-39-2)s.c*()*

<span id="page-229-0"></span>• **[TPS\_ECUC\_08026] The value of the [EcucContainerDef](#page-39-2).[postBuildVari](#page-40-1)[antMultiplicity](#page-40-1) attribute in the VSMD in case it is set to false in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantMultiplicity](#page-40-1) attribute of an [EcucContainerDef](#page-39-2) in this [EcucModuleDef](#page-36-0) in the StMD is set to false, the corresponding VSMD may

<span id="page-229-1"></span>• **[TPS\_ECUC\_08027] The value of the [EcucContainerDef](#page-39-2).[postBuildVari](#page-40-1)[antMultiplicity](#page-40-1) in the VSMD in case it is set to true in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [post-](#page-40-1)[BuildVariantMultiplicity](#page-40-1) attribute of an [EcucContainerDef](#page-39-2) in this [EcucModuleDef](#page-36-0) in the StMD is set to true, the corresponding VSMD shall

<span id="page-229-2"></span>• **[TPS\_ECUC\_08028] The value of the [EcucParameterDef](#page-60-0).[postBuildVari](#page-51-0)[antMultiplicity](#page-51-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-51-0)[VariantMultiplicity](#page-51-0) attributes in the VSMD in case they are not defined in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantMultiplicity](#page-51-0) for an [EcucParam](#page-60-0)[eterDef](#page-60-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-60-0)s and [EcucAbstractReferenceDef](#page-74-2)s that have [upperMultiplicity](#page-49-0) greater than [lowerMultiplicity](#page-49-1). This includes vendor specific [EcucParameter-](#page-60-0)

<span id="page-229-3"></span>• **[TPS\_ECUC\_08029] The value of the [EcucParameterDef](#page-60-0).[postBuild-](#page-51-2)[VariantValue](#page-51-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-51-2)[antValue](#page-51-2) attributes in the VSMD in case they are not defined in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantValue](#page-51-2) for an [EcucParameterDef](#page-60-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-60-0)s and [EcucAbstractRefer](#page-74-2)[enceDef](#page-74-2)s. This includes vendor specific [EcucParameterDef](#page-60-0)s and [EcucAb-](#page-74-2)

<span id="page-229-4"></span>• **[TPS\_ECUC\_08030] The value of the [EcucParameterDef](#page-60-0).[postBuild-](#page-51-2)[VariantValue](#page-51-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-51-2)[antValue](#page-51-2) attributes in the VSMD in case they are set to false in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantValue](#page-51-2) for an [EcucParameterDef](#page-60-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD is set to false, the cor-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-229-5"></span>responding VSMD may set it to either false or true.c*()*

set it to either false or true (if [\[constr\\_5506\]](#page-41-1) is fulfilled).c*()*

[Def](#page-60-0)s and [EcucAbstractReferenceDef](#page-74-2)s.c*()*

[stractReferenceDef](#page-74-2)s.c*()*

230 of 295

also set it to true.c*()*

• **[TPS\_ECUC\_08031] The value of the [EcucParameterDef](#page-60-0).[postBuildVari](#page-51-0)[antMultiplicity](#page-51-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-51-0)[VariantMultiplicity](#page-51-0) attributes in the VSMD in case they are set to false in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantMultiplicity](#page-51-0) for an [EcucParam](#page-60-0)[eterDef](#page-60-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD is set to false, the corresponding VSMD may set it to either false or

<span id="page-230-1"></span>• **[TPS\_ECUC\_08032] The value of the [EcucParameterDef](#page-60-0).[postBuild-](#page-51-2)[VariantValue](#page-51-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-51-2)[antValue](#page-51-2) attributes in the VSMD in case they are set to true in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantValue](#page-51-2) for an [EcucParameterDef](#page-60-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD is set to true, the corre-

<span id="page-230-2"></span>• **[TPS\_ECUC\_08033] The value of the [EcucParameterDef](#page-60-0).[postBuildVari](#page-51-0)[antMultiplicity](#page-51-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-51-0)[VariantMultiplicity](#page-51-0) attributes in the VSMD in case they are set to true in the StMD** dIf the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) is set to true and the [postBuildVariantMultiplicity](#page-51-0) for an [EcucParameter-](#page-60-0)[Def](#page-60-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-36-0) in the StMD

• **[TPS\_ECUC\_01034] ShortName of elements in the VSMD that are taken over from the StMD** dElements taken over from the StMD to the VSMD shall use exactly the same [shortName](#page-288-1), since the short name identifies the element. This

<span id="page-230-5"></span>• **[TPS\_ECUC\_01035] UUID of elements in the VSMD that are taken over from the StMD** dElements taken over from the StMD to the VSMD shall have unique [uuid](#page-281-4) in each Value description. Thus a new [uuid](#page-281-4) might be generated when

<span id="page-230-3"></span>• **[TPS\_ECUC\_01005] Origin attribute of parameters in the VSMD that are taken over from the StMD** dThe [origin](#page-51-5) attribute shall not be changed for any parameter taken over from the StMD, even when attributes of the parameter are

• **[TPS\_ECUC\_01006] DefaultValues of parameters in the VSMD** dThe de-

<span id="page-230-4"></span>• **[TPS\_ECUC\_01007] min, max values of parameters in the VSMD** dThe min values specified in the VSMD shall be bigger or equal, the max value shall be

c*()* StMD minValue ≤ VSMD minValue ≤ VSMD maxValue ≤ StMD maxValue.

<span id="page-230-0"></span>• **[TPS\_ECUC\_06045] min, max values of parameters in the VSMD in case that the min or max value in the StMD is set to infinite** dIf the min value equals *-inf*

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

faultValue attribute may be changed (or added, if missing).c*()*

less or equal than the corresponding value specified in the StMD:

is set to true, the corresponding VSMD shall also set it to true.c*()*

holds for container definitions and individual parameters.c*()*

sponding VSMD shall also set it to true.c*()*

taking over an element.c*()*

modified in the VSMD.c*()*

231 of 295

true.c*()*

or the max value equals *inf* in the StMD the min/max values in the VSMD shall be replaced with the actually supported min/max values for this implementation.c

• **[TPS\_ECUC\_01009] Calculation of derived parameters in the StMD may change in the VSMD** dFor derived parameters defined in the StMD, the values of the [calculationFormula](#page-90-2) and calculationLanguage may change in the

<span id="page-231-0"></span>• **[TPS\_ECUC\_01011] Vendor specific [choice](#page-44-2)s in [EcucChoiceContain](#page-44-1)[erDef](#page-44-1)s** dAdditional vendor specific [choice](#page-44-2)s (i.e. aggregated [EcucParam-](#page-42-0)[ConfContainerDef](#page-42-0)s) may be added to [EcucChoiceContainerDef](#page-44-1)s in the

<span id="page-231-1"></span>• **[TPS\_ECUC\_01013] Vendor specific [destination](#page-76-2)s in [EcucChoiceRef](#page-76-1)[erenceDef](#page-76-1)s** dAdditional vendor specific references may be added for [Ecuc-](#page-76-1)

<span id="page-231-2"></span>• **[TPS\_ECUC\_01014] Addition of vendor specific parameter definitions, container definitions and references** dAdditional vendor specific parameter definitions, container definitions and references shall be added to the VSMD according

<span id="page-231-3"></span>• **[TPS\_ECUC\_01015] Origin attribute in vendor specific elements** dThe [ori](#page-51-5)[gin](#page-51-5) attribute of vendor specific additional elements shall contain the name of the

• **[TPS\_ECUC\_02084] Addition of vendor specific [EcucEnumerationLiter](#page-70-0)[alDef](#page-70-0)s to an [EcucEnumerationParamDef](#page-69-2) from the StMD** dFor an [EcucEnu](#page-69-2)[merationParamDef](#page-69-2) from the StMD there can be additional [EcucEnumera](#page-70-0)[tionLiteralDef](#page-70-0)s added in the VSMD if the [scope](#page-49-5) of the [EcucEnumera-](#page-69-2)

<span id="page-231-4"></span>• **[TPS\_ECUC\_05002] Creation of VSMD from the StMD** dInduce VSMD into the StMD in a simplified manner, so that the configuration can be carried out without

<span id="page-231-5"></span>• **[TPS\_ECUC\_05003] [desc](#page-281-0) field of parameters in VSMD** dThe [desc](#page-281-0) in VSMD can be used to specify detailed information about the respective parameter.c

<span id="page-231-6"></span>• **[TPS\_ECUC\_02134] [requiresIndex](#page-51-6) setting in the VSMD** dThe [re-](#page-51-6)

<span id="page-231-7"></span>• **[TPS\_ECUC\_02137] [EcucValidationCondition](#page-106-0)s from the StMD shall be taken over to the VSMD.** dIf the StMD defines any [ecucValidationCond](#page-49-6)s

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[ChoiceReferenceDef](#page-76-1)s in the VSMD.c*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

to the alphabetical order.c*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

vendor that defines the element.c*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

[quiresIndex](#page-51-6) setting may be changed in the VSMD.c*()*

*()*

VSMD.c*()*

VSMD.c*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

[tionParamDef](#page-69-2) is [local](#page-50-1).c*()*

*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

232 of 295

any disarray.c*[\(RS\\_ECUC\\_00002\)](#page-21-16)*

<span id="page-231-8"></span>they shall be taken to the VSMD.c*()*

• **[TPS\_ECUC\_02138] Addition of vendor specific [EcucValidationCondi](#page-106-0)[tion](#page-106-0)s** dAdditional [ecucValidationCond](#page-49-6)s may be added to the VSMD. Semantically they shall provide more restrictive validation conditions than the ones

Figure [4.3](#page-233-1) shows an overview about rules, which shall be checked by tools that validate whether a SW module implementation conforms to its AUTOSAR specification. In this

The multiplicity in each of these parameter definitions specifies how often a parameter is allowed to occur in the ECU Configuration Value description. In the VSMD optional elements (with [lowerMultiplicity](#page-49-1) = 0) shall be present, but the [lowerMulti](#page-49-1)[plicity](#page-49-1) and [upperMultiplicity](#page-49-0) may be set to 0, as it happens with parameter A (1). The [lowerMultiplicity](#page-49-1) of parameters in the VSMD shall be bigger or equal than in the StMD (1, 2, 3). The [upperMultiplicity](#page-49-0) of parameters in the VSMD shall be equal (2) or less (1, 3) than in the StMD. New vendor specific parameters may

The VSMD defines which parameters are available in which container and what kind of

**[TPS\_ECUC\_06009] Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero** dIf the [upperMultiplicity](#page-49-0) of a parameter definition in the VSMD is 0, the parameter may be omitted in the parameter Value description. If such a parameter exists in the param-

<span id="page-232-1"></span>**[TPS\_ECUC\_06010] Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero** dIf the [lowerMultiplicity](#page-49-1) of a parameter definition is bigger than 0, the pa-

<span id="page-232-3"></span>**[TPS\_ECUC\_06011] Missing parameters in the Ecuc Parameter Value description**

<span id="page-232-4"></span>**[TPS\_ECUC\_06012] Parameters without parameter definitions in the Ecuc Parameter Value description** dIf Parameters without parameter definitions exist this shall

<span id="page-232-2"></span>**[TPS\_ECUC\_06013] Number of parameters in the Ecuc Parameter Value description** dThe number of parameters in the ECUC Value description shall not exceed the [upperMultiplicity](#page-49-0) of the parameter definition in the VSMD (7).c*[\(RS\\_ECUC\\_-](#page-22-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

eter Value description it shall be ignored by the tool (5).c*[\(RS\\_ECUC\\_00082\)](#page-22-3)*

rameter shall exist in the parameter Value description (6).c*[\(RS\\_ECUC\\_00082\)](#page-22-3)*

dMissing parameters shall be detected by tools (8).c*()*

be reported latest during code generation (9).c*()*

*[00082\)](#page-22-3)*

233 of 295

defined in the StMD.c*()*

also be added in the VSMD (4).

<span id="page-232-0"></span>restrictions are to be respected.

example three parameters are defined in the StMD.

Param Value

a=8

5

6

7

8

9

b=15

c=16

c=8

d=2

e=5

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Container

**definition**

**Example 4.5**

**Example 4.6**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF> <ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**123**</VALUE>**

**<VALUE>**1**</VALUE>**

<span id="page-233-0"></span>specific ones.

234 of 295

Param A 0..1

Param B 1..1

Param C 0..\*

**<SHORT-NAME>**ClockRate**</SHORT-NAME> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ORIGIN>**VendorXYZ\_v1.3**</ORIGIN>**

ClockRate**</DEFINITION-REF>**

**<SHORT-NAME>**VendorExtensionEnabled**</SHORT-NAME>**

VendorExtensionEnabled**</DEFINITION-REF>**

Standardized MD VSMD

Container

<span id="page-233-2"></span>Example [4.5](#page-233-2) depicts the usage of VSMD in case of parameter definition.

<span id="page-233-3"></span>Example [4.6](#page-233-3) depicts the usage of VSMD in case of parameter description.

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/VendorXYZ/Mcu/McuGeneral/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/VendorXYZ/Mcu/McuGeneral/

In case of a CDD module the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor

— AUTOSAR CONFIDENTIAL —

Param A 0..0 Param B 1..1

1

2

3

4

<span id="page-233-1"></span>**Figure 4.3: Relation between standardized module definition and vendor specific module**

Param C 0..255

Param D 1..1

AUTOSAR CP R19-11

Container

**[TPS\_ECUC\_02139] Definition of configuration classes for all CDD configuration parameters and references** dFor the CDD module the standardized configuration parameters do not specify any configuration class. It is up to the implementor of the specific CDD module to define the configuration class for all configuration parameters

<span id="page-234-2"></span>**[TPS\_ECUC\_02144] Definition of supported config variants for CDD** dFor the CDD module the standardized configuration does not specify any supported configuration variants. It is up to the implementor of the specific CDD module to define the configu-

The AUTOSAR Methodology ( [\[1\]](#page-14-0), chapter 2.7.3 and chapter 3.6.1.3) defines the activity how to generate the base ECU configuration Value description. The following rules

• **[TPS\_ECUC\_01016] Generation of instances for mandatory definitions** dFor mandatory containers, parameters and references (i.e. with [lowerMultiplic](#page-49-1)[ity](#page-49-1) > 0 in their definition) at least the number of instances defined by the [low-](#page-49-1)

E.g. the configuration of a CAN controller may contain the configuration of one or more hardware objects, depending on the hardware. The configuration of hardware objects is done in a subcontainer. Since at least one hardware object is always present, one instance of this subcontainer always has to be present and shall be generated together with the enclosing container for the CAN controller.

• **[TPS\_ECUC\_01017] Generation of instances for optional definitions** dFor optional containers, parameters and references (i.e. with [lowerMultiplicity](#page-49-1)

E.g. the configuration may contain the definition of RX PDUs in a subcontainer. One subcontainer instance is defined for each PDU received. Since there may be no RX PDUs, it is well possible that no container instance needs to be generated.

• **[TPS\_ECUC\_01018] Generation of instances for container definitions with variable multiplicity** dFor containers with variable multiplicity (i.e. [lowerMul](#page-49-1)[tiplicity](#page-49-1) < [upperMultiplicity](#page-49-0)), any number of instances between lower and upper multiplicity may be generated. (additional instances may be added

E.g., continuing the previous example, several instances may be generated if the definition of RX PDUs can be derived from the ECU extract of System description. If the ECU receives several frames on a CAN bus, at least one RX PDU is

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ration variant in the VSMD (therefore [\[TPS\\_ECUC\\_06049\]](#page-224-3) does not apply).c*()*

<span id="page-234-0"></span>**4.2 Rules for building the Base ECU configuration**

apply during generation of the base ECU configuration for a module:

= 0 in their definition), no instances may be generated.c*()*

during editing of the configuration Value description).c*()*

<span id="page-234-1"></span>normally present per received frame.

235 of 295

[erMultiplicity](#page-49-1) shall be generated.c*()*

- standardized and vendor specific ones in the VSMD.c*()*

• **[TPS\_ECUC\_01019] Setting of the initial values for configuration parameters** dFor the setting of the initial values for configuration parameters, the follow-

**– [TPS\_ECUC\_01020] Values fixed by the implementation as defined in the Vendor Specific Pre-configured Configuration Value description** dSince the module implementation fixes those configuration parameters, those values shall be included in the base ECU configuration Value descrip-

<span id="page-235-0"></span>**– [TPS\_ECUC\_01021] Values derived from the ECU extract of the system configuration.** dThe ECU extract may define the basis for the Ecu configuration Value description, e.g. for COM stack configuration, the system description provides configuration information for bus speed, frame definitions etc, which can be taken over into the ECU configuration Value description. This derivation of the Ecu configuration Value description from the ECU extract of the system configuration shall take place according to the mapping rules defined in annex D "Harmonization between Upstream Templates and ECU Configuration" of [\[2\]](#page-14-1).c*()* E.g. The signal definitions relevant for the COM stack can be derived from the ECU extract of system configuration. One container instance with all relevant parameter values taken from the system

**– [TPS\_ECUC\_01022] Values provided by the implementor in the BSWMD in the Vendor Specific Recommended Configuration Value description.** dImplementors may provide configuration settings in the BSWMD provided with their implementation. This allows the implementor to provide the integrator with his hints which values might be most useful for his implementa-

**– [TPS\_ECUC\_01023] Default values provided as part of the parameter definition.** dSince each configuration parameter is defined only once, all instances of the parameter will have the same initial value when the default

**[TPS\_ECUC\_01024] Generation of parameters without an initial value** dIf no initial value can be derived from any of these sources for a parameter, the param-

<span id="page-235-1"></span>**[TPS\_ECUC\_04004] Iterative development of the ECU Configuration Value description** dIf an existing ECU Configuration Value description exist and an updated ECU Extract of System Configuration or BSW Module Description is released the existing ECU Configuration Value Description shall be taken into consideration when updating to a new version of ECU Configuration Value description, i.e, the Generate Base ECU Configuration Value description activity shall consist of a merge functionality. This functionality is optional since the first time an ECU Configuration Value description is generated there is no existing

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ing sources shall be used (in decreasing priority)c*()*

tion and shall not be changed in later editing.c*()*

configuration will be generated for each signal.

tion of the module on a specific ECU.c*()*

eter will be generated without an initial value.c*()*

ECU Configuration Value description.c*()*

236 of 295

values is taken as input to the base configuration.c*()*

<span id="page-236-0"></span>**4.3 Rules for Configuration Editors**

wrong kind of parameters.c*()*

definition package structure.c*()*

<span id="page-236-3"></span>For referencing the following requirements apply:

tor shall support:

module instance.c*()*

users.c*()*

237 of 295

<span id="page-236-6"></span>methodology:

tions.c*()*

The Autosar Methodology ( [\[1\]](#page-14-0) chapter 2.7.4) describes the process for editing configuration parameters. The following rules apply for a configuration editor supporting the

• **[TPS\_ECUC\_04002] ECU Configuration Editor shall be able to merge ECU Configuration Value descriptions** dThe ECU Configuration Editor shall be able to perform a simple merge of ECU Configuration Value descrip-

• **[TPS\_ECUC\_04003] ECU Configuration Editor shall be able to work with subsets of parameters** dThe ECU Configuration Editor shall be able to work with subsets of parameters. The subset shall be any combination of pre-compile time, link-time and post-build time parameters. This feature is to avoid editing

<span id="page-236-1"></span>• **[TPS\_ECUC\_04005] ECU Configuration Editor shall be able to generate and import [EcucModuleConfigurationValues](#page-110-0)** dThe ECU Configuration Editor shall be able to generate and import files describing a specific aspect of the configuration of a module. The files that shall be generated and imported are [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0). The rationale for this is to support post-build time loadable configuration from a Configuration Management perspective. See

<span id="page-236-4"></span>• **[TPS\_ECUC\_06071] ECU Configuration Editor shall be able to read parameter values in any order** dThe ECU Configuration Editor shall be able to read

<span id="page-236-5"></span>• **[TPS\_ECUC\_06073] The ECU Configuration Editor shall be able to work with arbitrary package structures** dThe ECU Configuration Editor shall be able to work with Ecu Configuration value descriptions in arbitrary package structure. This structure does not need to correlate in any way with the Ecu configuration

Following is a list (not complete) of additional requirements which a Configuration Edi-

<span id="page-236-2"></span>**[TPS\_ECUC\_02088] Configuration Editor shall display the content of the [long-](#page-284-1)[Name](#page-284-1) to users** dWhen a [longName](#page-284-1) (LONG-NAME in XML) is provided for a configuration element the Configuration Editor shall display the content of the [longName](#page-284-1) to it's

**[TPS\_ECUC\_06047] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in the same module definition** dFor reference definitions that refer to container definitions in the same module definition the references on the value side shall only refer to container instances of this

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Autosar Methodology [\[1\]](#page-14-0) chapter 2.7.8.3.c*[\(SRS\\_BSW\\_00399\)](#page-23-0)*

parameter values in any ordering according to the input.c*()*

CanDrv: MyCanVendorY CanGeneral: Ygeneral

CanDrv: MyCanVendorZ CanGeneral: Zgeneral CanTrcvRef: /MyCanVendorZ/Ztrcv CavTrcvContainer: Ztrcv

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

CavTrcvContainer: Ytrcv

The example in figure [4.4](#page-237-0) defines a reference inside the CanDrv module. Thus the values can only refer to container instances within the respective CanDrv configuration

CanGeneral

CanTrcvContainer

CanTrcvRef

CanGeneral

STMD VSMD

Refine

VendorY/CanDrv

VendorZ/CanDrv

module instances according to the same module definition.c*()*

<span id="page-237-0"></span>**- AUTOSAR Confidential -**

CanTrcvContainer

**Figure 4.4: Reference inside a module**

<span id="page-237-1"></span>**[TPS\_ECUC\_06048] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in different module definitions** dFor reference definitions that refer to container definitions in a different module definition the references on the value side may refer to container instances of different

The example in figure [4.5](#page-238-1) defines a reference between the CanIf and the CanDrv module. Thus the values can refer to container instances of different CanDrv configuration

— AUTOSAR CONFIDENTIAL —

CanTrcvRef

instance.

CanDrv

instances.

238 of 295

CanGeneral

CanTrcvRef

CanTrcvContainer

AUTOSAR CP R19-11

Values

CanTrcvRef: /MyCanVendorY/Ytrcv

CanIf: MyCanIf CanIfDriverRef:

CanDrv: MyCanVendorY CanGeneral: Ygeneral

CanDrv: MyCanVendorZ CanGeneral: Zgeneral

ARElement

ARElement

Implementation

EcucValueCollection

«atpVariation» +ecucValue 1..\*

EcucModuleConfigurationValues

+ implementationConfigVariant: EcucConfigurationVariantEnum

BswImplementation

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

+ ecucDefEdition: RevisionLabelString

+ postBuildVariantUsed: Boolean [0..1]

+ arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

+moduleDescription 0..1

<span id="page-238-1"></span>**- AUTOSAR Confidential -**

CanIf

CanDrv

CanIfDriverRef

DEST-REF

CanGeneral

STMD VSMD

Refine

Refine

Refine

VendorX/CanIf

VendorY/CanDrv

VendorZ/CanDrv

<span id="page-238-0"></span>**4.4 Rules for navigating in Ecu Configuration Artifacts**

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

EcucModuleDef

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

239 of 295

CanIfDriverRef

CanGeneral

CanGeneral

**Figure 4.5: Reference between modules**

The following rules apply for tools that are navigating in Ecu Configuration Artifacts:

+definition 1

**Figure 4.6: Ecu Configuration Artifacts**

— AUTOSAR CONFIDENTIAL —

<span id="page-238-3"></span>element and subsequently the [vendorSpecificModuleDef](#page-275-1).c*()*

<span id="page-238-2"></span>• **[TPS\_ECUC\_06039] [BswImplementation](#page-274-0) and [vendorSpecificMod](#page-275-1)[uleDef](#page-275-1) shall be known by tools** dThe tool knows his [BswImplementation](#page-274-0)

AUTOSAR CP R19-11

/MyCanVendorY/Ygeneral or /MyCanVendorZ/Zgeneral

Values

• **[TPS\_ECUC\_06040] [EcucValueCollection](#page-108-3) is the input for tools** dThe tool shall get the [EcucValueCollection](#page-108-3) as input information. Please note that the input can be provided as multiple files and can be structured in an arbitrary

<span id="page-239-1"></span>• **[TPS\_ECUC\_06041] Tools shall respect the [EcucModuleConfigura](#page-110-0)[tionValues](#page-110-0) elements that are referenced by the [EcucValueCollection](#page-108-3)** d. The tool shall respect only those [EcucModuleConfigurationValues](#page-110-0) ele-

<span id="page-239-2"></span>• **[TPS\_ECUC\_06042] Tools interaction with [EcucModuleConfigurationVa](#page-110-0)[lues](#page-110-0)** dThe tool shall directly interact only with those [EcucModuleConfigu](#page-110-0)[rationValues](#page-110-0) elements whose definition reference is equal to the [vendor-](#page-275-1)[SpecificModuleDef](#page-275-1) reference from the [BswImplementation](#page-274-0).c*()* Example: If two CAN drivers from different vendors are to be configured with respective tools each tool can find the [EcucModuleConfigurationValues](#page-110-0) to directly in-

When generating a post-build configuration, it shall be assured that the correct pre-

During initialization, it shall be possible to determine if the pre-compile and link-time configurations matches the post-build configuration (e.g. this can be done by placing a checksum based on the pre-compile and link-time configuration parameters in the pre-compile and link-time configuration and also placing the same checksum in the

Note that pre-compile and link time configuration parameters that are part of the containers that are introduced at post-build time (according to [\[TPS\\_ECUC\\_08002\]](#page-126-0)) shall

In addition to this, additional check may be applied in order to assure that the compati-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ments which are referenced by the [EcucValueCollection](#page-108-3).c*()*

teract with using the definition references.

<span id="page-239-0"></span>**4.5 Post-build Time Consistency**

compile and link-time configuration is used.

post-build configuration which are then compared).

not be considered for the consistency check.

240 of 295

ble version of the configuration generator is used.

package structure.c*()*

<span id="page-240-0"></span>**A Possible Implementations for the Configuration**

part of the AUTOSAR, but can be helpful and give some guidance.

<span id="page-240-2"></span>**A.1.1 Alternative Configuration Editor Approaches**

*[ECUC\\_00043,](#page-21-17) [RS\\_ECUC\\_00071,](#page-21-18) [RS\\_ECUC\\_00074\)](#page-21-19)*

s/parameters with variable multiplicity).

strengths and weaknesses.

241 of 295

the point of reference, the backbone of the process.

sor vendors providing specialized debuggers for their own micros).

This chapter contains description of alternative approaches and information that is not

<span id="page-240-3"></span>**[TPS\_ECUC\_02124] Tooling approaches that are supported by the ECUC parameter definition and ECUC Value description** dThe ECUC parameter definitions and ECUC Value descriptions are designed to support a variety of different tooling ap-

In the following, the different approaches that have been considered during the development of the specification are introduced. These tooling approaches are supported by ECUC parameter definition and ECUC Value description. Other approaches might be consistent with this specification, but have not been considered explicitly.c*[\(RS\\_-](#page-21-17)*

Tool suppliers have a high degree of freedom in the approach their tools may take to

ECU Configuration tools might consist of a single monolithic editor capable of manipulating all aspects of ECU Configuration, it could be a core tool framework that takes plug-in components to manipulate particular aspects of ECU Configuration, it might be a set of specialized tools each capable of configuring a particular type or subset of software modules or, probably more likely, software vendors could supply individual custom tools to configure only the code blocks that they supply (similar to microproces-

Common to the different tool approaches is that each configuration editor shall be capable of reading an (possibly incomplete) ECU Configuration Value descrip-

The modification may include changed values of ECU Configuration values and added instances of containers with all included ECU Configuration Values (only for container-

In every case, the ECU Configuration Value description is expected to be

The sections below look at some possible tool forms and identify some of their

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

tion and writing back its modified configuration results in the same format.

**Steps**

proaches.

ECU Configuration.

<span id="page-240-1"></span>**A.1 Alternative Approaches**

**.h OS Configuration Header**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**.c OS Configuration Code**

**Generate OS**

**AUTOSAR OS Generator**

**Generate COM**

**AUTOSAR COM Generator**

**Generate RTE**

**AUTOSAR RTE Generator**

> **.h COM Configuration Header**

> **.c COM Configuration Code**

**.h RTE Header**

**.c RTE Code**

<span id="page-241-0"></span>**A.1.1.1 Custom Editors (Informative)**

**Configure COM**

**AUTOSAR COM Configuration Editor**

> **Configure OS**

<span id="page-241-1"></span>**AUTOSAR OS Configuration Editor**

scription could be expressed and supported in the tool.

training and experience required to become proficient.

242 of 295

**Configure RTE**

**AUTOSAR RTE Configuration Editor**

> **.XML ECU Configuration Values**

**Figure A.1: Custom Editors and Generators**

In the custom editors approach as shown in figure [A.1,](#page-241-1) each BSW module is delivered bundled with a custom configuration editor and a generator (E.g. in figure [A.1](#page-241-1) the

These tools can be optimized to the particular task of configuring one BSW module and would likely be quite powerful. The complex dependencies between the BSW module configuration and other configuration items in the ECU Configuration Value de-

Each vendor of a BSW module would need to provide a tool. System and ECU engineers would require a large number of tools to deal with the range of BSW modules. Each tool would probably have an individual look and feel and this could increase the

— AUTOSAR CONFIDENTIAL —

AUTOSAR RTE Configuration Editor and AUTOSAR RTE Generator).

<span id="page-242-0"></span>**A.1.1.2 Generic Tools (Informative)**

**AUTOSAR Generic Configuration Editor**

between generic tools.

243 of 295

**Configure SPI**

**.XML Configuration Parameter Definition for ADC** 

> **Configure EEPROM**

<span id="page-242-1"></span>**.XML Configuration Parameter Definition for** 

for all parameters in the ECU Configuration Value description.

**Figure A.2: Generic Configuration Editor**

An AUTOSAR Generic Configuration Editor as shown in figure [A.2](#page-242-1) would be able to configure any parameter defined in Configuration Parameter Definitions. It would read those definitions and provide a generic interface to edit values

It would only be able to resolve the relatively simple dependencies explicitly defined in the Configuration Parameter Definitions. Only a limited number of editors would be required, maybe only one, and the look and feel is less likely to vary greatly

Training and tooling costs are therefore likely to be lower. Examples of such tools that already exist are tresos, GENy, DAvE and MICROSAR. On the generation side, either a generic generator may be used, or custom generators for the individual modules.

— AUTOSAR CONFIDENTIAL —

**Configure DIO** 

**.XML Configuration Parameter Definition for DIO** 

AUTOSAR CP R19-11

**.h EEPROM Configuration Header**

**.c EEPROM Configuration Code**

**Generate EEPROM** 

**AUTOSAR EEPROM Generator**

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Generate SPI**

**.XML ECU Configuration Values**

**AUTOSAR Generic Generator**

**Generate DIO** 

> **.h SPI Configuration Header**

> **.c SPI Configuration Code**

**.h DIO Configuration Header**

**.c DIO Configuration Code**

EcuC1

<span id="page-243-0"></span>**A.1.1.3 Tools Framework (Informative)**

ECU Configuration Editor

Standardized API

MCAL Configuration Plug-In

OS Configuration Plug-In

COM Configuration Plug-In

plug-ins into the common ECU Configuration framework.

to add plug-in modules that extend the core functionality.

way.

lead to high tool costs.

AUTOSAR based ECU.

244 of 295

Instruments and the Eclipse framework.

<span id="page-243-1"></span>**A.1.2 Alternative Generation Approaches**

ECU Configuration Framework

<span id="page-243-2"></span>**Figure A.3: Framework Tools**

The tool framework as shown in figure [A.3](#page-243-2) is a cross between custom tools and generic tools where dedicated configuration steps (OS, COM, MCAL, etc.) are integrated as

The heart of the tool would be a framework that provides certain core services such as importing and exporting data from standard file formats, maintaining standard internal data structures and providing an HMI to the user. This ensures that the ECU Configuration Value description is read, interpreted and written in a defined

The frame could also monitor and control the user / project work flow. It provides a low initial tooling and training investment. The power of the approach would be the ability

These would allow very sophisticated features, potentially dedicated to one BSW module, to be added by individual suppliers. Additionally, it would be possible to add generic plug-ins that addressed a specific aspect of configuration across all BSW modules. This approach relies upon a standard framework: multiple framework standards could

An example of this kind of tool is the LabVIEW test and measurement tool from National

As stated before, the ECU Configuration Value description is the only configuration source that stores the configuration parameters for all modules of an

However, for several modules such as OS, existing configuration languages have already been established. Those languages probably will in future still be used for

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

non-AUTOSAR systems. Thus, modules that are used both for AUTOSAR and non-

AUTOSAR systems shall support different configuration languages in parallel.

**Extract OIL Generate** 

**Figure A.4: Module generator implementation alternatives, example for OS**

In a fully AUTOSAR based approach, the generator reads in the ECU Configuration Value Description and output the relevant source code directly in one step,

To support reuse of existing generator tools, this single step can be split into two steps. Then the first activity is to extract all OS configuration information from the ECU Configuration Value description using an AUTOSAR OS to OIL Rewriter and to store it in the format used by the legacy tools (OIL file in the

The existing OSEK OS Generator may then read the intermediate format to generate the code. However, the intermediate format shall **not** be changed by any legacy configuration tools, since those changes would possibly make the overall configuration inconsistent, and since changes would be lost with the next generation of the interme-

**[TPS\_ECUC\_01025] Generate and extract activities are fully automatic** dThus, none of the activities (extract, generate) shall include any engineering step with decisions taken by an engineer. They are fully automatic, since all input driving these

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

steps is included in the ECU Configuration Value Description.c*()*

**OIL file**

**OSEK OIL based OS** 

**OSEK OS Generator**

This can be implemented in different ways, as shown in figure [A.4.](#page-244-0)

**Generate OS**

{xor}

**AUTOSAR OS to OIL Rewriter**

<span id="page-244-0"></span>**AUTOSAR OS Generator**

supported by a AUTOSAR OS Generator in the example given.

**.XML ECU Configuration Values**

example chosen).

<span id="page-244-1"></span>diate format.

245 of 295

AUTOSAR CP R19-11

**.h OS Configuration Header**

**.c OS Configuration Code**

<span id="page-245-0"></span>**B AUTOSAR Service Components**

figure [B.1](#page-245-1) *EcuTopLevelCompositionPrototype*).

<span id="page-245-1"></span>Service B

EcuTopLevelCompositionPrototype

be provided.

**Configuration**

246 of 295

atpSplitable.

In the ECU Extract of the System Configuration only application Software Components are considered, while RTE and all BSW modules are not taken into account. In contrast, the ECU Configuration needs to consider all aspects of the ECU software, therefore means to support the addition of the BSW and RTE need to

To support this, the ECU Configuration Description allows the ECU extract to be extended by adding AUTOSAR Service prototypes and assembly connectors establishing the connections between applications and AUTOSAR service components (see

AUTOSAR Services are modules like the NvRam Manager, the Watchdog Manager, the ECU State Manager, etc., which possess the characteristic trait that they interact

Service A Module prototype

**Figure B.1: Structure of the EcuTopLevelCompositionPrototype introduced in the ECU**

To enable the extension of the existing ECU Extract towards a complete software system in the ECU Configuration, the aggregation of [SwComponentPro](#page-289-0)[totype](#page-289-0) and [SwConnector](#page-289-1) by [CompositionSwComponentType](#page-275-2) is stereotyped

This is shown in figure [B.2.](#page-246-2) Making these aggregations atpSplitable allows the addition of AUTOSAR service component prototypes and connector prototypes to the [CompositionSwComponentType](#page-275-2) contained in the ECU extract during the ECU integration without changing the artifacts which had been delivered as ECU extract.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

with application software components using standardized AUTOSAR interfaces.

SwComponentType

AtpStructureElement SwConnector

+connector \* «atpVariation,atpSplitable»

ARElement

ARElement AtpStructureElement

EcucValueCollection

+ecuExtract 1

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

> AtpPrototype Identifiable

CompositionSwComponentType

<span id="page-246-2"></span>**Figure B.2: Splittable aggregations of SwComponentPrototype and SwConnector**

<span id="page-246-0"></span>**[TPS\_ECUC\_02087] Creation of [ServiceSwComponentType](#page-289-2)s** dWhen generating the AUTOSAR Service SW-Components the actual *service needs*[1](#page-246-3) expressed by the

For each AUTOSAR service required, a [ServiceSwComponentType](#page-289-2) shall be created complete with an appropriate number of ports to enable the connection of all application component ports expressing the needs for the AUTOSAR service.c*[\(RS\\_ECUC\\_00073\)](#page-21-20)*

<span id="page-246-1"></span>**[TPS\_ECUC\_06014] Content of [CompositionSwComponentType](#page-275-2) in the ECU Configuration** dThe [CompositionSwComponentType](#page-275-2) in the ECU Configuration shall contain, additionally to prototypes of all application SW-Components running on the ECU as contained in the ECU Extract, [SwComponentPrototype](#page-289-0)s for all required AUTOSAR Service modules and [AssemblySwConnector](#page-273-1)s for the required connections between the Application SW-Component ports and the AUTOSAR Service mod-

<span id="page-246-3"></span><sup>1</sup>The *needs* of the Application SW-Components are defined in the SW-Component description in the

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

AtpPrototype

+softwareComposition

+rootSoftwareComposition 0..1

SwComponentPrototype

+component 0..\* «atpVariation,atpSplitable»

Application SW-Components are collected.

ule's ports.c*[\(RS\\_ECUC\\_00076\)](#page-21-21)*

[ServiceNeeds](#page-288-3) section.

247 of 295

RootSwCompositionPrototype

«atpVariation,atpSplitable»

«isOfType»

1 {redefines atpType}

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[15\]](#page-14-14)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

— AUTOSAR CONFIDENTIAL —

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-247-0"></span>**C Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

248 of 295

**AUTOSAR Partial Model** In AUTOSAR, the possible partitioning of models is marked

**AUTOSAR Processor Tool** An AUTOSAR Tool used to create non-AUTOSAR files by processing information from AUTOSAR XML files. Example: RTE Generator

**AUTOSAR Specification Element** An AUTOSAR Specification Element is a named

**AUTOSAR Template** The term "Template" is used in AUTOSAR to describe the for-

**AUTOSAR Validation Tool** A specialized AUTOSAR Tool which is able to check an

**AUTOSAR XML Schema** This is a W3C XML schema that defines the language for

**Blueprint** This is a model from which other models can be derived by copy and re-

**Life Cycle** Life Cycle is the course of development/evolutionary stages of a model

**Meta-Model** This defines the building blocks of a model. In that sense, a Meta-Model

**Meta-Data** This includes pertinent information about data, including information about

**Model** A Model is an simplified representation of reality. The model represents the

**Partial Model** This is a part of a model which is intended to be persisted in one par-

**Pattern in GST** This is an approach to simplify the definition of the meta model by ap-

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

exchanging AUTOSAR models. This Schema is derived from the AUTOSAR meta-model. The AUTOSAR XML Schema defines the AUTOSAR data exchange

finement. Note that in contrast to meta model resp. types, this process is *not* an

element that is part of an AUTOSAR specification. Examples: requirement, constraint, specification item, class or attribute in the meta model, methodology, de-

mat different kinds of descriptions. The term template comes from the idea, that AUTOSAR defines a kind of form which shall be filled out in order to describe a

fulfill all semantic constraints applicable to an AUTOSAR model.

liverable, methodology activity, model element, bsw module etc.

In fact the AUTOSAR templates are now defined as a meta-model.

model. The filled form is then called the description.

AUTOSAR model against the rules defined by a profile.

**Instance** Generally this is a particular exemplar of a model or of a type.

the authorship, versioning, access-rights, timestamps etc.

format.

instantiation.

ticular artifact.

249 of 295

element during its life time.

out of an annotated model.

represents the language for building models.

aspects suitable for an intended purpose.

in the meta-model by atpSplitable. One partial model is represented in an AUTOSAR XML description by one file. The partial model does not need to

**Profile Authoring Support Data** Data that is used for efficient authoring of a profile.

**Profile Authoring Tool** A specialized AUTOSAR Tool which focuses on the authoring

**Profile Compatibility Checker Tool** A specialized AUTOSAR Tool which focuses on

**Profile Consistency Checker Tool** A specialized AUTOSAR Tool which focuses on

**Property** A property is a structural feature of an object. As an example a "connector"

**Prototype** This is the implementation of a role of a type within the definition of another

**Variability** Variability of a system is its quality to describe a set of variants. These

**Variant** A system variant is a concrete realization of a system, so that all its proper-

**Variation Binding** A variant is the result of a variation binding process that resolves

**Variation Binding Time** The variation binding time determines the step in the methodology at which the variability given by a set of variable properties is resolved.

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ties have been set respectively selected. The software system has no variability

the variability of the system by assigning particular values/selections to all the

variants are characterized by variant specific property settings and / or selections. As an example, such a system property selection manifests itself in a particular

type. In other words a type may contain Prototypes that in turn are typed by "Types". Each one of these prototypes becomes an instance when this type is

model assets (blueprints)

assistance using more formal algorithms.

has the properties "receive port" and "send port"

**Value** This is a particular value assigned to a "Definition".

This is implemented using the atpVariation.

This is implemented using EvaluatedVariantSet.

anymore with respect to the binding time.

This is implemented by VariationPoint.

"receive port" for a connection.

system's properties.

250 of 295

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties.

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

251 of 295

system context for the selection / setting of a concrete variant.

<span id="page-251-0"></span>**D Change History**

meta-mode elements.

<span id="page-251-3"></span>**D.1.2 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-251-1"></span>**D.1 Change History between AUTOSAR R4.0.1 against R3.1.5**

In the course of preparing AUTOSAR Release 4.0 some of the existing meta-model elements have been renamed for a better clarity and consistency with respect to other

[ecuc\_sws\_1031] The requirement from chapter [A.1.1](#page-240-2) has been changed to

[ecuc\_sws\_2046] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2048] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2049] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2050] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2051] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2052] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2053] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3022] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3023] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3024] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3025] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3026] Removed due to changes on the derived parameter structure. [ecuc\_sws\_1008] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5004] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5005] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5006] Removed due to changes on the derived parameter structure.

[ecuc\_sws\_2085] Removed due to changes in Ecu Extract description. [ecuc\_sws\_2086] Removed due to changes in Ecu Extract description.

[ecuc\_sws\_2068] Replaced requirement by [\[TPS\\_ECUC\\_02012\]](#page-44-3). [ecuc\_sws\_1000] Replaced requirement by [\[TPS\\_ECUC\\_06038\]](#page-224-2).

of derivation rules.

of derivation rules. [ecuc\_sws\_1010] Removed for clarification of derivation rules. [ecuc\_sws\_1012] Removed for clarification of derivation rules.

itives).

252 of 295

[ecuc\_sws\_2045] EcuC Parameter Definitions can also be manually generated.

[ecuc\_sws\_2113] currently not supported by the Variant Handling concept (aggregation of Prim-

[ecuc\_sws\_1002] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-227-0) and [\[TPS\\_ECUC\\_06008\]](#page-227-1) for clarification

[ecuc\_sws\_1003] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-227-0) and [\[TPS\\_ECUC\\_06008\]](#page-227-1) for clarification

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02124\]](#page-240-3) because there were two requirements for this Id.

<span id="page-251-2"></span>**D.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0**

[ecuc\_sws\_3000] Removed type specific value definitions. [ecuc\_sws\_3001] Removed type specific value definitions. [ecuc\_sws\_3002] Removed type specific value definitions. [ecuc\_sws\_3003] Removed type specific value definitions. [ecuc\_sws\_3041] Removed type specific value definitions. [ecuc\_sws\_3005] Removed type specific value definitions.

**Table D.1: Deleted SWS Items**

[\[TPS\\_ECUC\\_02031\]](#page-67-4) Restriction on the length of EcucLinkerSymbolDef values and defaultValue [\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters with

[\[TPS\\_ECUC\\_03021\]](#page-142-2) EcucParameterDefs with EcucDerivationSpecification result in a EcucNumer-

[\[TPS\\_ECUC\\_02000\]](#page-25-1) Modeling of ECU Configuration Value and ECU Configuration Parameter Def-

icalParamValue in the ECUC Value description

[\[TPS\\_ECUC\\_03007\]](#page-124-2) Attribute value stores the configuration value in XML-based description [\[TPS\\_ECUC\\_03034\]](#page-125-3) Each parameter in an Ecuc Configuration Value description shall have a value [\[TPS\\_ECUC\\_03010\]](#page-125-0) Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description [\[TPS\\_ECUC\\_03040\]](#page-63-5) The value of an EcucNumericalParamValue shall be unambiguously an integer

[\[TPS\\_ECUC\\_02107\]](#page-136-4) Values of parameters with the symbolicNameValue set to TRUE that are as-

[\[TPS\\_ECUC\\_02001\]](#page-25-0) Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions

[\[TPS\\_ECUC\\_02012\]](#page-44-3) Allowed choice of available to be chosen containers in the ECU Configuration

**Table D.2: Changed SWS Items**

[\[TPS\\_ECUC\\_02110\]](#page-48-1) Variable lower and upper multiplicity in ECU Configuration Parameter definition

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06004\]](#page-29-3) AdminData field in ECU Configuration Parameter Definition XML file

[\[TPS\\_ECUC\\_02009\]](#page-48-0) Expression of optionality of containers, parameters and references

signed by the configuration editor or module generator shall be stored in the

the symbolicNameValue set to TRUE

<span id="page-252-0"></span>**D.1.3 Changed SWS Items**

*SWS Item Heading*

[TPS\_ECUC\_-

01032]

[\[TPS\\_ECUC\\_02029\]](#page-66-4) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02030\]](#page-67-3) Programming language identifier limitations

[ecuc\_sws\_5001] Refined because of unclear requirement.

[\[TPS\\_ECUC\\_02087\]](#page-246-0) Creation of ServiceSwComponentTypes

inition metamodels [ecuc\_sws\_2084] Incompatible inter module queries. [ecuc\_sws\_6002] Incompatible inter module queries.

Link time configuration

[\[TPS\\_ECUC\\_02030\]](#page-67-3) Programming language identifier limitations

[\[TPS\\_ECUC\\_02002\]](#page-28-6) Generic structure of all AUTOSAR templates

[\[TPS\\_ECUC\\_02067\]](#page-44-4) Multiplicity of the to be chosen containers

Value description

[\[TPS\\_ECUC\\_02029\]](#page-66-4) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02087\]](#page-246-0) Creation of ServiceSwComponentTypes

[\[TPS\\_ECUC\\_02047\]](#page-90-3) Derivation of parameter values

[\[TPS\\_ECUC\\_02095\]](#page-37-0) VSMD refines the StMD

value

XML file

<span id="page-252-1"></span>**D.1.4 Added SWS Items**

*SWS Item Heading*

253 of 295

[\[TPS\\_ECUC\\_02111\]](#page-61-1) Variable default value in EcucBooleanParamDef [\[TPS\\_ECUC\\_02112\]](#page-66-1) Variable default value in EcucAbstractStringParamDef

[\[TPS\\_ECUC\\_02114\]](#page-62-1) Variable default value in EcucIntegerParamDef [\[TPS\\_ECUC\\_02115\]](#page-64-2) Variable default value in EcucFloatParamDef [\[TPS\\_ECUC\\_02116\]](#page-62-2) Variable min, max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_02117\]](#page-64-3) Variable min, max values in EcucFloatParamDef [\[TPS\\_ECUC\\_02119\]](#page-108-1) Variable existence of container on value side

[\[TPS\\_ECUC\\_02123\]](#page-129-4) The value of the parameter type EcucAddInfoParamDef

[\[TPS\\_ECUC\\_02125\]](#page-142-3) Value of parameters with a defined derivation specification

ECU Configuration Value description

[\[TPS\\_ECUC\\_02127\]](#page-61-3) Possible values for EcucBooleanParamDef parameters

[\[TPS\\_ECUC\\_02130\]](#page-28-7) Standardized Module Definition package structure

ECUC Value description

[\[TPS\\_ECUC\\_02124\]](#page-240-3) Tooling approaches that are supported by the ECUC parameter definition and

[\[TPS\\_ECUC\\_02126\]](#page-127-4) Values for parameter types stored in the element EcucTextualParamValue

[\[TPS\\_ECUC\\_06014\]](#page-246-1) Content of CompositionSwComponentType in the ECU Configuration

[\[TPS\\_ECUC\\_06016\]](#page-47-4) Countably infinite number of containers, parameters and references in the

[\[TPS\\_ECUC\\_06017\]](#page-48-4) Existence of upperMultiplicityInfinite and upperMultiplicity is mutually exclusive

[\[TPS\\_ECUC\\_06019\]](#page-92-3) Output of the refvalue function if the EcucDefinitionElement points to a not

[\[TPS\\_ECUC\\_06020\]](#page-92-4) Output of the refvalue function if no element in the ECU Configuration Value

[\[TPS\\_ECUC\\_06022\]](#page-93-2) Output of the deref function in case the first input parameter is a reference

[\[TPS\\_ECUC\\_06029\]](#page-94-3) Output of the count function in case the input parameter set is empty

[\[TPS\\_ECUC\\_06031\]](#page-193-2) Interaction of Complex Driver with standardized AUTOSAR BSW modules

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

existing element in the ECU Configuration Parameter Definition

[ecuc\_sws\_2113] Implement Variant Handling Concept.

[\[TPS\\_ECUC\\_02120\]](#page-120-0) Variable subContainers [\[TPS\\_ECUC\\_02121\]](#page-120-1) Variable parameterValues [\[TPS\\_ECUC\\_02122\]](#page-120-2) Variable referenceValues

[\[TPS\\_ECUC\\_02118\]](#page-72-4) EcucAddInfoParamDef properties

[\[TPS\\_ECUC\\_02128\]](#page-90-4) Formal description of the derivation [\[TPS\\_ECUC\\_02129\]](#page-90-5) Informal description of the derivation

[\[TPS\\_ECUC\\_06015\]](#page-224-4) DESTINATION-REF in the VSMD

[\[TPS\\_ECUC\\_06018\]](#page-92-2) Input and Output of the refvalue function

description is found [\[TPS\\_ECUC\\_06021\]](#page-92-5) Input and Output of the deref function

[\[TPS\\_ECUC\\_06024\]](#page-93-4) Input of the value function [\[TPS\\_ECUC\\_06025\]](#page-93-5) Output of the value function

[\[TPS\\_ECUC\\_06027\]](#page-94-1) Input of the count function [\[TPS\\_ECUC\\_06028\]](#page-94-2) Output of the count function

[\[TPS\\_ECUC\\_06034\]](#page-64-7) Special float values

[\[TPS\\_ECUC\\_06035\]](#page-66-5) Regular expression

[\[TPS\\_ECUC\\_06043\]](#page-37-1) EcucModuleDef categories

[TPS\_ECUC\_-

01032]

254 of 295

[\[TPS\\_ECUC\\_06023\]](#page-93-3) Cases where the deref function reports an error

[\[TPS\\_ECUC\\_06026\]](#page-93-6) Cases where the value function reports an error

[\[TPS\\_ECUC\\_06030\]](#page-179-0) Invalid PduLength parameter value configuration

[\[TPS\\_ECUC\\_06032\]](#page-63-6) Min and max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_06033\]](#page-64-6) Min and max values in EcucFloatParamDef

Link time configuration

[\[TPS\\_ECUC\\_06044\]](#page-37-2) refinedModuleDef reference in the StMD

[\[TPS\\_ECUC\\_06036\]](#page-194-1) Distinction of module definitions of Complex Drivers [\[TPS\\_ECUC\\_06037\]](#page-194-2) apiServicePrefix attribute for Complex Driver modules [\[TPS\\_ECUC\\_06038\]](#page-224-2) Rules to validate a BSW module implementation

[\[TPS\\_ECUC\\_06006\]](#page-67-5) EcucLinkerSymbolDef properties

scription

[\[TPS\\_ECUC\\_02072\]](#page-62-7) Signed EcucIntegerParamDef value range

[\[TPS\\_ECUC\\_02131\]](#page-70-2) Origin information in literal definitions

[\[TPS\\_ECUC\\_06043\]](#page-37-1) EcucModuleDef categories

[\[TPS\\_ECUC\\_06040\]](#page-238-3) EcucValueCollection is the input for tools

[\[TPS\\_ECUC\\_06044\]](#page-37-2) refinedModuleDef reference in the StMD

[ecuc\_sws\_5001] Removed because it was unclear.

in the StMD is set to infinite

<span id="page-254-1"></span>**D.2.1 Changed SWS Items**

*SWS Item Heading*

<span id="page-254-2"></span>**D.2.2 Added SWS Items**

*SWS Item Heading*

<span id="page-254-4"></span>**D.3.1 Deleted SWS Items**

*SWS Item Rationale*

255 of 295

[\[TPS\\_ECUC\\_02095\]](#page-37-0) VSMD refines the StMD

[\[TPS\\_ECUC\\_06007\]](#page-227-0) Elements defined in the StMD shall be present in the VSMD [\[TPS\\_ECUC\\_06008\]](#page-227-1) lowerMultiplicity and upperMultiplicity of elements in the VSMD

[\[TPS\\_ECUC\\_06011\]](#page-232-3) Missing parameters in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_06013\]](#page-232-2) Number of parameters in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_06009\]](#page-232-0) Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero [\[TPS\\_ECUC\\_06010\]](#page-232-1) Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero

[\[TPS\\_ECUC\\_06012\]](#page-232-4) Parameters without parameter definitions in the Ecuc Parameter Value de-

**Table D.3: Added SWS Items**

**Table D.4: Changed SWS Items**

[\[TPS\\_ECUC\\_06039\]](#page-238-2) BswImplementation and vendorSpecificModuleDef shall be known by tools

erenced by the EcucValueCollection [\[TPS\\_ECUC\\_06042\]](#page-239-2) Tools interaction with EcucModuleConfigurationValues

[\[TPS\\_ECUC\\_06041\]](#page-239-1) Tools shall respect the EcucModuleConfigurationValues elements that are ref-

[\[TPS\\_ECUC\\_06045\]](#page-230-0) min, max values of parameters in the VSMD in case that the min or max value

**Table D.5: Added SWS Items**

**Table D.6: Deleted SWS Items**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-254-3"></span>**D.3 Change History between AUTOSAR R4.0.3 against R4.0.2**

<span id="page-254-0"></span>**D.2 Change History between AUTOSAR R4.0.2 against R4.0.1**

<span id="page-255-0"></span>**D.3.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-255-1"></span>**D.3.3 Added SWS Items**

*SWS Item Heading*

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

02132]

02133]

06050]

06051]

06052]

06053]

06054]

06055]

06056]

256 of 295

06002]

[\[TPS\\_ECUC\\_02041\]](#page-77-4) EcucForeignReferenceDef properties

[\[TPS\\_ECUC\\_06015\]](#page-224-4) DESTINATION-REF in the VSMD [\[TPS\\_ECUC\\_06025\]](#page-93-5) Output of the value function

[\[TPS\\_ECUC\\_02082\]](#page-79-3) Specification of the destinationType in a EcucInstanceReferenceDef [\[TPS\\_ECUC\\_02083\]](#page-79-4) Specification of the destinationContext in a EcucInstanceReferenceDef

[\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters with

**Table D.7: Changed SWS Items**

cated within a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06046\]](#page-225-1) Vendor specific reference definition with no counterpart in the STMD

Supported configuration variants in the VSMD

VSMD Configuration variant "VariantLinkTime"

VSMD Configuration variant "VariantPreCompile"

VSMD Configuration variant "VariantPostBuildLoadable"

VSMD Configuration variant "VariantPostBuildSelectable"

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06049\]](#page-224-3) Restriction of supportedConfigVariants in the VSMD

[\[TPS\\_ECUC\\_06059\]](#page-93-9) Cases where the strValue function reports an error

[\[TPS\\_ECUC\\_06062\]](#page-94-6) Cases where the valueAt function reports an error

[\[TPS\\_ECUC\\_06065\]](#page-94-9) Cases where the strValueAt function reports an error [\[TPS\\_ECUC\\_06066\]](#page-109-2) Order of Container-, Parameter- and Reference-Values

in the StMD

[\[TPS\\_ECUC\\_06057\]](#page-93-7) Input of the strValue function [\[TPS\\_ECUC\\_06058\]](#page-93-8) Output of the strValue function

[\[TPS\\_ECUC\\_06060\]](#page-94-4) Input of the valueAt function [\[TPS\\_ECUC\\_06061\]](#page-94-5) Output of the valueAt function

[\[TPS\\_ECUC\\_06063\]](#page-94-7) Input of the strValueAt function [\[TPS\\_ECUC\\_06064\]](#page-94-8) Output of the strValueAt function

enceDef in VSMD

upperMultiplicity of a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06047\]](#page-236-3) References in the ECUC Parameter Value description with reference defini-

[\[TPS\\_ECUC\\_06048\]](#page-237-1) References in the ECUC Parameter Value description with reference defini-

tions that refer to container definitions in the same module definition

tions that refer to container definitions in different module definitions

[\[TPS\\_ECUC\\_06037\]](#page-194-2) apiServicePrefix attribute for Complex Driver modules

the symbolicNameValue set to TRUE

Removal of standardized EcucEnumerationLiteralDefs in the VSMD

The postBuildChangeable attribute shall only be set to true for containers lo-

supportedConfigVariants in the VSMD in case VariantPostBuild is supported

ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

[\[TPS\\_ECUC\\_06067\]](#page-109-3) Sorting criteria for Containers on the Values side [\[TPS\\_ECUC\\_06068\]](#page-109-4) Sorting criteria for References on the Values side [\[TPS\\_ECUC\\_06069\]](#page-109-5) Sorting criteria for Parameters on the Values side [\[TPS\\_ECUC\\_06070\]](#page-28-8) Sorting of Ecu Configuration Parameter Definitions

[\[TPS\\_ECUC\\_06074\]](#page-139-0) Invalid configuration due to symbolic name values

[\[TPS\\_ECUC\\_06067\]](#page-109-3) Sorting criteria for Containers on the Values side

[\[TPS\\_ECUC\\_02040\]](#page-76-4) EcucChoiceReferenceDef properties

[\[TPS\\_ECUC\\_02134\]](#page-231-6) requiresIndex setting in the VSMD [\[TPS\\_ECUC\\_02135\]](#page-105-1) Validation of EcucValidationCondition

enceDef in VSMD

structures

[\[constr\\_3022\]](#page-37-3) EcucModuleDef category restriction

[\[constr\\_3023\]](#page-194-3) Usage of apiServicePrefix

<span id="page-256-0"></span>**D.3.4 Added Constraints**

<span id="page-256-2"></span>**D.4.1 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-256-3"></span>**D.4.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-256-4"></span>**D.4.3 Added SWS Items**

*SWS Item Heading*

[TPS\_ECUC\_-

06051]

257 of 295

**Number Heading**

[\[TPS\\_ECUC\\_06071\]](#page-236-4) ECU Configuration Editor shall be able to read parameter values in any order [\[TPS\\_ECUC\\_06072\]](#page-109-6) Container-, Parameter-, and Reference-Values with requiresIndex set to true [\[TPS\\_ECUC\\_06073\]](#page-236-5) The ECU Configuration Editor shall be able to work with arbitrary package

**Table D.8: Added SWS Items**

**Table D.9: Added Constraints in R4.0.3**

**Table D.10: Deleted SWS Items**

[\[TPS\\_ECUC\\_06072\]](#page-109-6) Container-, Parameter-, and Reference-Values with requiresIndex set to true [\[TPS\\_ECUC\\_02039\]](#page-74-1) References between containers are established with the EcucReferenceDef

**Table D.11: Changed SWS Items**

— AUTOSAR CONFIDENTIAL —

ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-256-1"></span>**D.4 Change History between AUTOSAR R4.1.1 against R4.0.3**

[\[TPS\\_ECUC\\_02136\]](#page-105-2) Validation of multiple EcucValidationConditions

references

able containers

Containers

time

StMD

StMD

StMD

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

<span id="page-257-0"></span>**D.4.4 Added Constraints**

08001]

08004]

08007]

08008]

08009]

258 of 295

[\[TPS\\_ECUC\\_02138\]](#page-231-8) Addition of vendor specific EcucValidationConditions

loadable configuration set

[\[TPS\\_ECUC\\_08010\]](#page-217-3) Ticks in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_02144\]](#page-234-2) Definition of supported config variants for CDD

build Bsw modules

reporting

[\[constr\\_3509\]](#page-50-2) Applicability of [scope](#page-49-5) attribute

[\[constr\\_5500\]](#page-40-5) Applicability of postBuildChangeable attribute

[\[TPS\\_ECUC\\_02141\]](#page-108-2) Variable reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4) [\[TPS\\_ECUC\\_02142\]](#page-128-1) Variable value of [EcucNumericalParamValue](#page-128-2).[value](#page-128-5)

[\[TPS\\_ECUC\\_02137\]](#page-231-7) EcucValidationConditions from the StMD shall be taken over to the VSMD.

[\[TPS\\_ECUC\\_02139\]](#page-233-0) Definition of configuration classes for all CDD configuration parameters and

[\[TPS\\_ECUC\\_08002\]](#page-126-0) Introduction of new EcucParamConfContainerDef instances in a post-build

[\[TPS\\_ECUC\\_08003\]](#page-41-2) Usage of postBuildChangeable attribute is independent of aggregated sub-

[\[TPS\\_ECUC\\_08005\]](#page-227-2) postBuildChangeable attribute in the VSMD in case it is not defined in the

[\[TPS\\_ECUC\\_08006\]](#page-227-3) postBuildChangeable attribute in the VSMD in case it is set to false in the

Names of containers inside a multiple configuration set

[\[TPS\\_ECUC\\_08011\]](#page-143-1) Pattern for creating a C symbol used by the EcuM/BswM to initialize post-

[\[TPS\\_ECUC\\_02143\]](#page-217-4) Optional configuration of Production Error and Extended Production Error

**Table D.12: Added SWS Items**

[constr\_5501] [EcucParameterValue](#page-125-1)s and [EcucAbstractReferenceValue](#page-131-1)s in [EcucCon-](#page-120-4)

**Table D.13: Added Constraints in R4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[tainerValue](#page-120-4)s that exist in multiple configuration sets

[\[constr\\_5502\]](#page-126-1) [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-1) [constr\_5503] [symbolicNameValue](#page-60-1) parameters in post-build configuration sets [\[constr\\_5504\]](#page-41-3) Removing an instance of the [EcucContainerDef](#page-39-2) in post-build time [\[constr\\_5505\]](#page-92-6) Configuration class of the elements of the [EcucQueryExpression](#page-91-2)

portedConfigVariant of VariantPostBuild

Configuration class of parameters and references within postBuildChange-

Changing of values and multiplicities of EcucParameterValues at post-build

postBuildChangeable attribute in the VSMD in case it is set to true in the

Usage of the multiple configuration container in EcucModuleDefs with sup-

<span id="page-258-0"></span>**D.5 Change History between AUTOSAR R4.1.2 against R4.1.1**

Migrated to TR\_METH\_01114

Migrated to TR\_METH\_01115

Migrated to TR\_METH\_01116

Equivalent to TR\_METH\_01095

Equivalent to TR\_METH\_01098

Equivalent to TR\_METH\_01104

Equivalent to TR\_METH\_01107

Migrated to TR\_METH\_01117

Equivalent to TR\_METH\_01089

Relies on deprecated chapter

[tReferenceDef](#page-74-2) in VSMD

[\[TPS\\_ECUC\\_06075\]](#page-69-5) [EcucFunctionNameDef](#page-68-1) shall represent a valid C Identifier

Value descriptions

Deprecated

Removal of standardized [EcucEnumerationLiteralDef](#page-70-0)s in the VSMD

Contradictory to the variant handling approach described in chapter [2.4.7](#page-143-0)

ImplementationConfigClass of an [EcucParameterDef](#page-60-0) or [EcucAbstrac-](#page-74-2)

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Table D.14: Deleted SWS Items**

[\[TPS\\_ECUC\\_04002\]](#page-236-6) ECU Configuration Editor shall be able to merge ECU Configuration

**Table D.15: Changed SWS Items**

— AUTOSAR CONFIDENTIAL —

<span id="page-258-1"></span>**D.5.1 Deleted SWS Items**

*SWS Item Rationale*

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

06051]

259 of 295

<span id="page-258-2"></span>**D.5.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-258-3"></span>**D.5.3 Added SWS Items**

*SWS Item Heading*

06002]

01036]

01027]

01028]

01031]

01032]

04006]

04007]

01029]

01030]

04000]

04001]

02132]

**Table D.16: Added SWS Items**

**Table D.17: Deleted SWS Items**

**Table D.18: Changed SWS Items**

**Table D.19: Changed SWS Items**

[\[constr\\_3092\]](#page-56-0) Usage of EcucImplementationConfigurationClass.configVariant and EcucImplemen-

**Table D.20: Added Constraints in R4.1.3**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-259-5"></span>**D.7 Change History between AUTOSAR R4.2.1 against R4.1.3**

tationConfigurationClass.configClass attributes

[\[TPS\\_ECUC\\_06076\]](#page-37-4) Use cases where the reference [refinedModuleDef](#page-36-4) is mandatory [\[TPS\\_ECUC\\_06077\]](#page-37-5) Use cases where the reference [refinedModuleDef](#page-36-4) is optional

Configuration variants of a BSW module in the ECU Configuration Parameter

Mandatory configuration of CddConfigSet for post build configured CDD

<span id="page-259-0"></span>**D.6 Change History between AUTOSAR R4.1.3 against R4.1.2**

<span id="page-259-1"></span>**D.6.1 Deleted SWS Items**

*SWS Item Heading*

<span id="page-259-2"></span>**D.6.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-259-3"></span>**D.6.3 Added SWS Items**

*SWS Item Heading*

<span id="page-259-4"></span>**D.6.4 Added Constraints**

<span id="page-259-6"></span>**D.7.1 Added Traceables in 4.2.1**

**Id Heading**

260 of 295

[\[constr\\_3091\]](#page-54-3) Multiplicity of implementationConfigClass

[\[TPS\\_ECUC\\_02095\]](#page-37-0) VSMD refines the StMD

Definition

[TPS\_ECUC\_-

[TPS\_ECUC\_-

02140]

02022]

[\[TPS\\_ECUC\\_06078\]](#page-83-3) [EcucUriReferenceDef](#page-83-1) properties

[tainer](#page-85-8) [\[TPS\\_ECUC\\_08012\]](#page-36-7) Module support for post-build variants

variants

build variants

build variants

uration times

261 of 295

figuration times

[\[TPS\\_ECUC\\_06079\]](#page-86-0) [destinationUriNestingContract](#page-85-5) is set to [targetContainer](#page-85-6)

aggregated [subContainer](#page-43-0)s

[\[TPS\\_ECUC\\_06080\]](#page-86-1) [destinationUriNestingContract](#page-85-5) is set to [leafOfTargetContainer](#page-85-7) [\[TPS\\_ECUC\\_06081\]](#page-86-2) [destinationUriNestingContract](#page-85-5) is set to [vertexOfTargetCon-](#page-85-8)

[\[TPS\\_ECUC\\_08013\]](#page-41-4) Different number of [EcucContainerDef](#page-39-2) instances in different post-build

[\[TPS\\_ECUC\\_08014\]](#page-41-5) Usage of [postBuildVariantMultiplicity](#page-40-1) attribute is independent of

[\[TPS\\_ECUC\\_08015\]](#page-57-1) Different number of [EcucCommonAttributes](#page-51-1)s instances in different post-

[\[TPS\\_ECUC\\_08016\]](#page-57-2) Different values of [EcucCommonAttributes](#page-51-1)s instances in different post-

[\[TPS\\_ECUC\\_08017\]](#page-101-2) Derivation of information from parameter values bound at PreCompile time

attribute in the VSMD in case it is set to false in the StMD

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic-](#page-51-0)

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-51-2) attributes

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-51-2) attributes

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic](#page-51-0)[ity](#page-51-0) attributes in the VSMD in case they are set to false in the StMD

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-51-2) attributes

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic-](#page-51-0)

[cAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-52-2) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityConfigClass](#page-51-3) at-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[ity](#page-51-0) attributes in the VSMD in case they are set to true in the StMD

[ity](#page-51-0) attributes in the VSMD in case they are not defined in the StMD

[\[TPS\\_ECUC\\_08027\]](#page-229-1) The value of the [EcucContainerDef](#page-39-2).[postBuildVariantMultiplicity](#page-40-1) in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08028\]](#page-229-2) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantMultiplicity](#page-51-0)

[\[TPS\\_ECUC\\_08029\]](#page-229-3) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantValue](#page-51-2) and

in the VSMD in case they are not defined in the StMD [\[TPS\\_ECUC\\_08030\]](#page-229-4) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantValue](#page-51-2) and

in the VSMD in case they are set to false in the StMD [\[TPS\\_ECUC\\_08031\]](#page-229-5) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantMultiplicity](#page-51-0)

[\[TPS\\_ECUC\\_08032\]](#page-230-1) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantValue](#page-51-2) and

[\[TPS\\_ECUC\\_08034\]](#page-53-6) Different values of [EcucCommonAttributes](#page-51-1)s instances in different config-

[\[TPS\\_ECUC\\_08035\]](#page-53-7) Different number of instances of [EcucCommonAttributes](#page-51-1)s in different con-

[\[TPS\\_ECUC\\_08036\]](#page-227-4) The value of the [EcucParameterDef](#page-60-0).[valueConfigClass](#page-52-2) and the [Ecu-](#page-74-2)

[\[TPS\\_ECUC\\_08037\]](#page-227-5) The value of the [EcucParameterDef](#page-60-0).[multiplicityConfigClass](#page-51-3)

— AUTOSAR CONFIDENTIAL —

tributes in the VSMD in case they are not defined in the StMD

case they are not defined in the StMD

in the VSMD in case they are set to true in the StMD [\[TPS\\_ECUC\\_08033\]](#page-230-2) The value of the [EcucParameterDef](#page-60-0).[postBuildVariantMultiplicity](#page-51-0)

[\[TPS\\_ECUC\\_08018\]](#page-101-3) Derivation of information from parameter values bound at Link time [\[TPS\\_ECUC\\_08019\]](#page-101-4) Derivation of information from parameter values bound at PostBuild time [\[TPS\\_ECUC\\_08021\]](#page-228-0) The value of the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08025\]](#page-228-1) The value of the [EcucContainerDef](#page-39-2).[postBuildVariantMultiplicity](#page-40-1) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08026\]](#page-229-0) The value of the [EcucContainerDef](#page-39-2).[postBuildVariantMultiplicity](#page-40-1)

[\[TPS\\_ECUC\\_08038\]](#page-227-6) The value of the [EcucParameterDef](#page-60-0).[valueConfigClass](#page-52-2) and the [Ecu-](#page-74-2)

[\[TPS\\_ECUC\\_08039\]](#page-228-2) The value of the [EcucParameterDef](#page-60-0).[multiplicityConfigClass](#page-51-3)

[\[TPS\\_ECUC\\_08044\]](#page-118-3) The number of [EcucContainerValue](#page-120-4) instances in different post-build vari-

[\[TPS\\_ECUC\\_08045\]](#page-125-4) The value of [EcucParameterValue](#page-125-1) instances in post-build time updated

[\[TPS\\_ECUC\\_08046\]](#page-126-2) The value of [EcucParameterValue](#page-125-1) instances in different post-build variants [\[TPS\\_ECUC\\_08047\]](#page-126-3) The number of [EcucParameterValue](#page-125-1) instances in post-build time updated

[\[TPS\\_ECUC\\_08048\]](#page-126-4) The number of [EcucParameterValue](#page-125-1) instances in different post-build vari-

[\[TPS\\_ECUC\\_08049\]](#page-132-3) The value of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time

[\[TPS\\_ECUC\\_08050\]](#page-133-1) The value of [EcucAbstractReferenceValue](#page-131-1) instances in different post-

[\[TPS\\_ECUC\\_08051\]](#page-133-2) The number of [EcucAbstractReferenceValue](#page-131-1) instances in post-build

[\[TPS\\_ECUC\\_08052\]](#page-133-3) The number of [EcucAbstractReferenceValue](#page-131-1) instances in different

**Table D.21: Added Traceables in 4.2.1**

[\[TPS\\_ECUC\\_02102\]](#page-56-1) Configuration class selection for parameters and references for supported

[\[TPS\\_ECUC\\_02139\]](#page-233-0) Definition of configuration classes for all CDD configuration parameters and

[\[TPS\\_ECUC\\_06008\]](#page-227-1) [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of elements in the VSMD

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06046\]](#page-225-1) Vendor specific reference definition with no counterpart in the STMD

tributes in the VSMD in case they are defined in the StMD [\[TPS\\_ECUC\\_08041\]](#page-228-3) The value of the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) attribute in the VSMD in case it set to false in the StMD [\[TPS\\_ECUC\\_08042\]](#page-228-4) The value of the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) attribute in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08043\]](#page-118-2) The number of [EcucContainerValue](#page-120-4) instances in post-build time updated

case they are defined in the StMD

ECU configurations

ECU configurations

ECU configurations

build variants

post-build variants

[\[TPS\\_ECUC\\_02056\]](#page-101-5) Derivation of information from Link parameters [\[TPS\\_ECUC\\_02057\]](#page-101-6) Derivation of information from PostBuild parameters [\[TPS\\_ECUC\\_02058\]](#page-101-7) Derivation of information from PreCompile parameters [\[TPS\\_ECUC\\_02097\]](#page-53-8) Supported configuration variants in the StMD and the VSMD

[\[TPS\\_ECUC\\_02098\]](#page-53-9) StMD Configuration variant "VariantPreCompile" [\[TPS\\_ECUC\\_02099\]](#page-53-10) StMD Configuration variant "VariantLinkTime" [\[TPS\\_ECUC\\_02100\]](#page-53-11) StMD Configuration variant "VariantPostBuild" [\[TPS\\_ECUC\\_02101\]](#page-55-10) [EcucAbstractConfigurationClass](#page-54-5) usage

configuration variants

references [\[TPS\\_ECUC\\_06001\]](#page-224-1) [shortName](#page-288-1) of a VSMD module

updated ECU configurations

time updated ECU configurations

[\[TPS\\_ECUC\\_01021\]](#page-235-0) Values derived from the ECU extract of the system configuration. [\[TPS\\_ECUC\\_02016\]](#page-52-0) Configuration class of parameter and reference definitions

ants

ants

<span id="page-261-0"></span>**D.7.2 Changed Traceables in 4.2.1**

[\[TPS\\_ECUC\\_02019\]](#page-53-0) Configuration class "PostBuild"

**Id Heading**

262 of 295

[cAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-52-2) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityConfigClass](#page-51-3) at-

[\[TPS\\_ECUC\\_08000\]](#page-40-4) Different number of [EcucContainerDef](#page-39-2) instances in different configuration

[\[TPS\\_ECUC\\_08002\]](#page-126-0) Introduction of new [EcucParamConfContainerDef](#page-42-0) instances in updated

[\[TPS\\_ECUC\\_08003\]](#page-41-2) Usage of [multiplicityConfigClass](#page-40-2).configClass attribute is indepen-

[\[TPS\\_ECUC\\_08005\]](#page-227-2) The value of the [EcucContainerDef](#page-39-2).[multiplicityConfigClass](#page-40-2) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08006\]](#page-227-3) The value of the [EcucContainerDef](#page-39-2).[multiplicityConfigClass](#page-40-2) attribute in the VSMD in case it is defined in the StMD [\[TPS\\_ECUC\\_08011\]](#page-143-1) Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW

**Table D.22: Changed Traceables in 4.2.1**

[TPS\_ECUC\_02081] Parameters or references which are affected may be referenced with the

[TPS\_ECUC\_02092] multipleConfigurationContainer allows several [EcucContainer-](#page-120-4)

[TPS\_ECUC\_03043] Occurrence of multiple configuration containers in the ECUC Value descrip-

[TPS\_ECUC\_03045] Parameter value description structure underneath the multiple configuration

[TPS\_ECUC\_03046] Values of pre-compile time and link time parameters in different configuration

[TPS\_ECUC\_06050] [supportedConfigVariant](#page-36-5)s in the VSMD in case [VariantPostBuild](#page-55-7) is

[TPS\_ECUC\_06051] ImplementationConfigClass of an [EcucParameterDef](#page-60-0) or [EcucAbstrac-](#page-74-2)

[TPS\_ECUC\_08001] Configuration class of parameters and references within

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[Value](#page-120-4) elements in the ECU Configuration

[TPS\_ECUC\_02133] [upperMultiplicity](#page-49-0) of a multipleConfigurationContainer [TPS\_ECUC\_02140] Mandatory configuration of CddConfigSet for post build configured CDD

dent of its aggregated [subContainer](#page-43-0)s

modules with different post-build variants

times

<span id="page-262-0"></span>**D.7.3 Deleted Traceables in 4.2.1**

[TPS\_ECUC\_02076] "NOAffect" affection [TPS\_ECUC\_02077] "PCAffectsLT" affection [TPS\_ECUC\_02078] "PCAffectsPB" affection [TPS\_ECUC\_02079] "PCAffectsLTAndPB" affection

[TPS\_ECUC\_02080] "LTAffectsPB" affection

[TPS\_ECUC\_02104] Valid configuration set names

tion [TPS\_ECUC\_03044] Name of the configuration set

sets

263 of 295

container

[TPS\_ECUC\_03047] [EcucReferenceValue](#page-132-1) in multiple configuration sets

[tReferenceDef](#page-74-2) in VSMD [TPS\_ECUC\_06052] Supported configuration variants in the VSMD [TPS\_ECUC\_06053] VSMD Configuration variant "VariantPreCompile" [TPS\_ECUC\_06054] VSMD Configuration variant "VariantLinkTime"

[TPS\_ECUC\_06055] VSMD Configuration variant "VariantPostBuildLoadable" [TPS\_ECUC\_06056] VSMD Configuration variant "VariantPostBuildSelectable"

postBuildChangeable containers.

supported in the StMD

[TPS\_ECUC\_02105] Uniqueness of configuration set names

[TPS\_ECUC\_03042] Definition of multiple configuration sets

**Id Heading**

post-build configuration

[TPS\_ECUC\_02055] Derivation of information from AUTOSAR Templates

affected reference [TPS\_ECUC\_02091] multipleConfigurationContainer approach

[TPS\_ECUC\_08004] Changing of values and multiplicities of [EcucParameterValue](#page-125-1)s at post-

[TPS\_ECUC\_08007] postBuildChangeable attribute in the VSMD in case it is set to true in the

[TPS\_ECUC\_08008] Usage of the multiple configuration container in [EcucModuleDef](#page-36-0)s with [sup](#page-36-5)[portedConfigVariant](#page-36-5) of [VariantPostBuild](#page-55-7)

**Table D.23: Deleted Traceables in 4.2.1**

[\[constr\\_3119\]](#page-85-9) Necessary content of [EcucDestinationUriDef](#page-84-0)s that are referenced by an [Ecuc-](#page-39-2)

[\[constr\\_3120\]](#page-86-3) Applicable attributes when [destinationUriNestingContract](#page-85-5) is set to [tar-](#page-85-6)

[\[constr\\_5507\]](#page-36-8) Value of [EcucContainerDef](#page-39-2).postBuildVariantMultiplicity if [post-](#page-36-2)

[\[constr\\_5509\]](#page-36-9) Value of postBuildVariantMultiplicity if [postBuildVariantSupport](#page-36-2) is

[\[constr\\_5510\]](#page-37-6) Value of postBuildVariantValue if [postBuildVariantSupport](#page-36-2) is set to

[\[constr\\_5512\]](#page-81-1) postBuildVariantValue attribute of [symbolicNameValue](#page-60-1) parameters

[\[constr\\_5521\]](#page-81-3) [multiplicityConfigClass](#page-51-3) attribute of [symbolicNameValue](#page-60-1) parameters [\[constr\\_5522\]](#page-81-4) postBuildVariantMultiplicity attribute of [symbolicNameValue](#page-60-1) parame-

**Table D.24: Added Constraints in 4.2.1**

[\[constr\\_5502\]](#page-126-1) Introduction of new [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-1) at

**Table D.25: Changed Constraints in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[constr\\_5520\]](#page-81-2) [valueConfigClass](#page-52-2) attribute of [symbolicNameValue](#page-60-1) parameters

[TPS\_ECUC\_08009] Names of containers inside a multiple configuration set

[\[constr\\_5506\]](#page-41-1) Applicability of postBuildVariantMultiplicity attribute

[BuildVariantSupport](#page-36-2) is set to false [\[constr\\_5508\]](#page-58-6) Applicability of postBuildVariantMultiplicity attribute

[\[constr\\_5514\]](#page-54-6) Applicability of the [multiplicityConfigClass](#page-51-3) attribute

[\[constr\\_5523\]](#page-56-2) Allowed [configClass](#page-54-0)es for paired [configVariant](#page-54-1)s

[\[constr\\_3092\]](#page-56-0) Usage of [configVariant](#page-54-1) and [configClass](#page-54-0) attributes [\[constr\\_5500\]](#page-40-5) Applicability of the [multiplicityConfigClass](#page-40-2) attribute

[\[constr\\_5504\]](#page-41-3) Removing an instance of the [EcucContainerDef](#page-39-2) at post-build time

build time

StMD

[ContainerDef](#page-39-2)

[getContainer](#page-85-6)

set to false

false

ters

<span id="page-263-1"></span>**D.7.5 Changed Constraints in 4.2.1**

[\[constr\\_3091\]](#page-54-3) Multiplicity of [valueConfigClass](#page-52-2)

post-build time

<span id="page-263-2"></span>**D.7.6 Deleted Constraints in 4.2.1**

**Id Heading**

**Id Heading**

264 of 295

[\[constr\\_5015\]](#page-54-4) Multiplicity of [multiplicityConfigClass](#page-51-3)

<span id="page-263-0"></span>**D.7.4 Added Constraints in 4.2.1**

**Id Heading**

[constr\_5501] [EcucParameterValue](#page-125-1)s and [EcucAbstractReferenceValue](#page-131-1)s in [EcucCon-](#page-120-4)

**Table D.26: Deleted Constraints in 4.2.1**

[\[TPS\\_ECUC\\_08054\]](#page-124-3) Semantic of an optional parameter that is not present in the ECU Configura-

**Table D.27: Added Traceables in 4.2.2**

[\[TPS\\_ECUC\\_01001\]](#page-224-0) [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of modules in the VSMD

[\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters

[\[TPS\\_ECUC\\_03027\]](#page-132-0) [EcucReferenceValue](#page-132-1) provides the mechanism to reference model ele-

[\[TPS\\_ECUC\\_03033\]](#page-134-1) [EcucInstanceReferenceValue](#page-135-1) provides the mechanism to reference an

[\[TPS\\_ECUC\\_03034\]](#page-125-3) Each parameter in an ECU Configuration Value description shall have a

[\[TPS\\_ECUC\\_06008\]](#page-227-1) [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of elements in the VSMD

**Table D.28: Changed Traceables in 4.2.2**

[\[constr\\_3200\]](#page-50-3) Restriction on values of [EcucDefinitionElement](#page-48-2).[relatedTraceItem](#page-49-4) in the

[\[constr\\_3217\]](#page-136-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table D.29: Added Constraints in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

with the [symbolicNameValue](#page-60-1) set to TRUE

[tainerValue](#page-120-4)s that exist in multiple configuration sets [constr\_5503] [symbolicNameValue](#page-60-1) parameters in post-build configuration sets

<span id="page-264-0"></span>**D.8 Change History between AUTOSAR R4.2.2 against R4.2.1**

<span id="page-264-1"></span>**D.8.1 Added Traceables in 4.2.2**

<span id="page-264-2"></span>**D.8.2 Changed Traceables in 4.2.2**

<span id="page-264-3"></span>**D.8.3 Deleted Traceables in 4.2.2**

<span id="page-264-4"></span>**D.8.4 Added Constraints in 4.2.2**

VSMD

defined

**Id Heading**

none

265 of 295

**Id Heading**

[\[TPS\\_ECUC\\_08053\]](#page-30-2) AUTOSAR release version in VSMD

tion Value description

[\[TPS\\_ECUC\\_02072\]](#page-62-7) Signed [EcucIntegerParamDef](#page-63-0) value range

ments that are [Referrable](#page-288-0)

instance of a prototype

value

**Id Heading**

<span id="page-265-0"></span>**D.8.5 Changed Constraints in 4.2.2**

[\[constr\\_3022\]](#page-37-3) [EcucModuleDef](#page-36-0) category restriction [\[constr\\_3023\]](#page-194-3) Usage of [apiServicePrefix](#page-36-6)

set to false

false

<span id="page-265-1"></span>**D.8.6 Deleted Constraints in 4.2.2**

<span id="page-265-3"></span>**D.9.1 Added Traceables in 4.3.0**

<span id="page-265-4"></span>**D.9.2 Changed Traceables in 4.3.0**

<span id="page-265-5"></span>**D.9.3 Deleted Traceables in 4.3.0**

**Id Heading**

**Id Heading**

none

none

266 of 295

[\[constr\\_5505\]](#page-92-6) Configuration class of the elements of the [EcucQueryExpression](#page-91-2) [\[constr\\_5506\]](#page-41-1) Applicability of [postBuildVariantMultiplicity](#page-40-1) attribute

[BuildVariantSupport](#page-36-2) is set to false

[\[constr\\_5507\]](#page-36-8) Value of [EcucContainerDef](#page-39-2).[postBuildVariantMultiplicity](#page-40-1) if [post-](#page-36-2)

[\[constr\\_5509\]](#page-36-9) Value of [postBuildVariantMultiplicity](#page-51-0) if [postBuildVariantSupport](#page-36-2) is

[\[constr\\_5510\]](#page-37-6) Value of [postBuildVariantValue](#page-51-2) if [postBuildVariantSupport](#page-36-2) is set to

**Table D.30: Changed Constraints in 4.2.2**

<span id="page-265-2"></span>**D.9 Change History between AUTOSAR R4.3.0 against R4.2.2**

[\[TPS\\_ECUC\\_02147\]](#page-112-1) Introducing new post build variants at post build configuration time

[\[TPS\\_ECUC\\_06083\]](#page-65-6) Attribute [EcucFloatParamDef](#page-65-0).[min](#page-65-1).[intervalType](#page-283-1) is not defined [\[TPS\\_ECUC\\_06084\]](#page-65-7) Attribute [EcucFloatParamDef](#page-65-0).[max](#page-65-2).[intervalType](#page-283-1) is not defined

[\[TPS\\_ECUC\\_06086\]](#page-182-1) Relevance of the order of [MetaDataItem](#page-181-0)s of an [MetaDataType](#page-180-1)

[\[TPS\\_ECUC\\_06082\]](#page-65-5) Definition of interval type for [EcucFloatParamDef](#page-65-0).[min](#page-65-1) and [EcucFloat-](#page-65-0)

**Table D.31: Added Traceables in 4.3.0**

[\[TPS\\_ECUC\\_08042\]](#page-228-4) The value of the [EcucModuleDef](#page-36-0).[postBuildVariantSupport](#page-36-2) attribute in the VSMD in case it is set to true in the StMD

**Table D.32: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[TPS\_ECUC\_02145] Attribute [requiresSymbolicNameValue](#page-74-5) [\[TPS\\_ECUC\\_02146\]](#page-81-5) Symbolic Name Reference properties

[ParamDef](#page-65-0).[max](#page-65-2)

[TPS\_ECUC\_06085] Ordering of [MetaDataItem](#page-181-0)s of an [MetaDataType](#page-180-1)

**Id Heading**

<span id="page-266-0"></span>**D.9.4 Added Constraints in 4.3.0**

[antRef](#page-169-1)s

<span id="page-266-1"></span>**D.9.5 Changed Constraints in 4.3.0**

defined

<span id="page-266-2"></span>**D.9.6 Deleted Constraints in 4.3.0**

<span id="page-266-4"></span>**D.10.1 Added Traceables in 4.3.1**

**Number Heading**

**Id Heading**

none

267 of 295

[NameValue](#page-74-5) set to true

[constr\_3228] EcucSymbolicNameReferenceDef presupposes [requiresSymbolic-](#page-74-5)

[\[constr\\_3233\]](#page-58-5) [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [valueConfig-](#page-52-2)[Class](#page-52-2) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0) [\[constr\\_3234\]](#page-59-1) [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [multiplicity-](#page-51-3)[ConfigClass](#page-51-3) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0) [\[constr\\_3235\]](#page-42-3) [EcucModuleDef](#page-36-0) that relies on [EcucContainerDef](#page-39-2)s with [multiplicityCon](#page-51-3)[figClass](#page-51-3) set to [Link](#page-55-3)/[PostBuild](#page-55-4) of another [EcucModuleDef](#page-36-0) [\[constr\\_3236\]](#page-58-3) [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [postBuildVari-](#page-51-2)

[\[constr\\_3237\]](#page-58-4) [EcucModuleDef](#page-36-0) that relies on [EcucCommonAttributes](#page-51-1) with [postBuildVari](#page-51-0)[antMultiplicity](#page-51-0) set to true of another [EcucModuleDef](#page-36-0) [\[constr\\_3238\]](#page-42-4) [EcucModuleDef](#page-36-0) that relies on [EcucContainerDef](#page-39-2) with [postBuildVariant-](#page-40-1)

[\[constr\\_3307\]](#page-169-2) ShortNames of [PredefinedVariant](#page-288-2)s referenced by [EcucPostBuildVari-](#page-169-1)

**Table D.33: Added Constraints in 4.3.0**

[\[constr\\_3217\]](#page-136-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table D.34: Changed Constraints in 4.3.0**

<span id="page-266-3"></span>**D.10 Change History between AUTOSAR R4.3.0 against R4.3.1**

**Table D.35: Added Traceables in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06087\]](#page-64-1) INF and -INF allowed as defaultValue in EcucFloatParamDef

[antValue](#page-51-2) set to true of another [EcucModuleDef](#page-36-0)

[Multiplicity](#page-40-1) set to true of another [EcucModuleDef](#page-36-0)

**Id Heading**

<span id="page-267-0"></span>**D.10.2 Changed Traceables in 4.3.1**

<span id="page-267-1"></span>**D.10.3 Deleted Traceables in 4.3.1**

<span id="page-267-2"></span>**D.10.4 Added Constraints in 4.3.1**

<span id="page-267-3"></span>**D.10.5 Changed Constraints in 4.3.1**

<span id="page-267-4"></span>**D.10.6 Deleted Constraints in 4.3.1**

<span id="page-267-6"></span>**D.11.1 Added Traceables in 4.4.0**

**Number Heading**

[\[TPS\\_ECUC\\_06074\]](#page-139-0) Invalid configuration due to symbolic name values

**Table D.36: Changed Traceables in 4.3.1**

<span id="page-267-5"></span>**D.11 Change History between AUTOSAR R4.3.1 against R4.4.0**

**Table D.37: Added Traceables in 4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[TPS\_ECUC\_02148] Replacement for EcucSymbolicNameReferenceDef

**Number Heading**

none

none

none

none

268 of 295

<span id="page-268-0"></span>**D.11.2 Changed Traceables in 4.4.0**

<span id="page-268-1"></span>**D.11.3 Deleted Traceables in 4.4.0**

<span id="page-268-2"></span>**D.11.4 Added Constraints in 4.4.0**

<span id="page-268-3"></span>**D.11.5 Changed Constraints in 4.4.0**

**Number Heading**

[\[constr\\_3451\]](#page-112-4)

[\[constr\\_3452\]](#page-112-5)

none

269 of 295

**Number Heading**

[\[TPS\\_ECUC\\_02063\]](#page-81-6) Parameters with [symbolicNameValue](#page-60-1) = true

the implementation

[TPS\_ECUC\_02032] EcucSymbolicNameReferenceDef properties

[\[constr\\_3449\]](#page-112-2) Impact of [postBuildVariantUsed](#page-111-1) value set to FALSE

[\[constr\\_3450\]](#page-112-3) [postBuildVariantUsed](#page-111-1) value in case of post build [VariationPoint](#page-291-0)s

striction in case [postBuildVariantSupport](#page-36-2) is set to TRUE

striction in case [postBuildVariantSupport](#page-36-2) is set to FALSE **Table D.40: Added Constraints in 4.4.0**

— AUTOSAR CONFIDENTIAL —

[EcucModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) value setting re-

[EcucModuleConfigurationValues](#page-110-0).[postBuildVariantUsed](#page-111-1) value setting re-

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

[TPS\_ECUC\_02145] Attribute [requiresSymbolicNameValue](#page-74-5)

scription

[\[TPS\\_ECUC\\_02147\]](#page-112-1) Introducing new post build variants at post build configuration time

**Table D.38: Changed Traceables in 4.4.0**

[TPS\_ECUC\_03036] EcucSymbolicNameReferenceDef translates to a [EcucReference-](#page-132-1)[Value](#page-132-1) in the ECU Configuration Value description **Table D.39: Deleted Traceables in 4.4.0**

Configuration Value description

[EcucReferenceValue](#page-132-1) describes [EcucReferenceDef](#page-75-0)s, [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1)s, and [EcucForeignReferenceDef](#page-77-1)s in the Ecu

The [shortName](#page-288-1) of the referenced container provides the symbolic name in

Parameters without parameter definitions in the Ecuc Parameter Value de-

**Number Heading**

[\[TPS\\_ECUC\\_03028\]](#page-132-4)

[\[TPS\\_ECUC\\_03037\]](#page-136-5)

[\[TPS\\_ECUC\\_06012\]](#page-232-4)

<span id="page-269-0"></span>**D.11.6 Deleted Constraints in 4.4.0**

<span id="page-269-2"></span>**D.12.1 Added Traceables in 19-11**

<span id="page-269-3"></span>**D.12.2 Changed Traceables in 19-11**

<span id="page-269-4"></span>**D.12.3 Deleted Traceables in 19-11**

**Number Heading**

**Number Heading**

**Number Heading**

[\[TPS\\_ECUC\\_06088\]](#page-78-5)

[\[TPS\\_ECUC\\_06010\]](#page-232-1)

270 of 295

[NameValue](#page-74-5) set to true

[enceDef](#page-77-1)

[\[TPS\\_ECUC\\_01007\]](#page-230-4) min, max values of parameters in the VSMD [\[TPS\\_ECUC\\_01025\]](#page-244-1) Generate and extract activities are fully automatic

[\[TPS\\_ECUC\\_06032\]](#page-63-6) Min and max values in [EcucIntegerParamDef](#page-63-0) [\[TPS\\_ECUC\\_06033\]](#page-64-6) Min and max values in [EcucFloatParamDef](#page-65-0)

[TPS\_ECUC\_02148] Replacement for EcucSymbolicNameReferenceDef [TPS\_ECUC\_06085] Ordering of [MetaDataItem](#page-181-0)s of an [MetaDataType](#page-180-1)

[constr\_3228] EcucSymbolicNameReferenceDef presupposes [requiresSymbolic-](#page-74-5)

**Table D.41: Deleted Constraints in 4.4.0**

**Table D.42: Added Traceables in 19-11**

[\[TPS\\_ECUC\\_01001\]](#page-224-0) [lowerMultiplicity](#page-49-1) and [upperMultiplicity](#page-49-0) of modules in the VSMD [\[TPS\\_ECUC\\_01005\]](#page-230-3) Origin attribute of parameters in the VSMD that are taken over from the StMD

[\[TPS\\_ECUC\\_04004\]](#page-235-1) Iterative development of the ECU Configuration Value description

[\[TPS\\_ECUC\\_06031\]](#page-193-2) Interaction of Complex Driver with standardized AUTOSAR BSW modules

**Table D.43: Changed Traceables in 19-11**

**Table D.44: Deleted Traceables in 19-11**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity of the parameter definition is bigger than zero

[\[TPS\\_ECUC\\_01035\]](#page-230-5) UUID of elements in the VSMD that are taken over from the StMD

Specification of the [destinationType](#page-78-1) format in a [EcucForeignRefer-](#page-77-1)

Existence of a parameter in the Ecuc Parameter Value description in case the

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-269-1"></span>**D.12 Change History between AUTOSAR R4.4.0 against R19-11**

**Number Heading**

<span id="page-270-0"></span>**D.12.4 Added Constraints in 19-11**

<span id="page-270-1"></span>**D.12.5 Changed Constraints in 19-11**

<span id="page-270-2"></span>**D.12.6 Deleted Constraints in 19-11**

[\[constr\\_5059\]](#page-182-0) Ordering of [MetaDataItem](#page-181-0)s of a [MetaDataType](#page-180-1)

**Table D.45: Added Constraints in 19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Number Heading**

none

none

271 of 295

<span id="page-271-0"></span>**E Mentioned Class Tables**

<span id="page-271-2"></span>packages of course).

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

TransformationPropsSet, Unit, [UnitGroup,](#page-290-1) ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **ARPackage**

272 of 295

*[Referrable](#page-288-0)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

<span id="page-271-1"></span>**Table E.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*,

5

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModuleDescription, BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, CryptoServiceQueue, DataConstr, DataExchangePoint, DataTransformationSet, Data TypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterToSlaveEventMappingSet, [Documentation,](#page-278-0) [EcucDefinitionCollection,](#page-29-1) [EcucDestination](#page-84-1) [UriDefSet,](#page-84-1) [EcucModuleConfigurationValues,](#page-110-0) [EcucModuleDef,](#page-36-0) [EcucValueCollection,](#page-108-3) EndToEndProtection Set, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, Flat Map, GeneralPurposeConnection, HwCategory, [HwElement,](#page-279-0) HwType, IPSecConfigProps, IPv6Ext HeaderFilterSet, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, Keyword Set, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, Port InterfaceMappingSet, PortPrototypeBlueprint, [PostBuildVariantCriterion,](#page-287-0) PostBuildVariantCriterionValue Set, [PredefinedVariant,](#page-288-2) RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, Someip SdClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponent Type*, SwRecordLayout, SwSystemconst, [SwSystemconstantValueSet,](#page-290-0) SwcBswMapping, System, SystemSignal, SystemSignalGroup, TcpOptionFilterSet, *TimingExtension*, TlvDataIdDefinitionSet,

thus allowing for an unlimited package hierarchy.

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

the basis for all relative references within the package. The base needs to be selected according to the base

Note that information about previous revisions can also be logged here. The entries shall be sorted descendant by date in order to reflect the history. Therefore the most recent entry representing the current version is denoted

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=30

xml.sequenceOffset=20

atp.Splitkey=shortLabel xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

4

<span id="page-272-3"></span>referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table E.2: ARPackage**

*Note* AdminData represents the ability to express administrative information for an element. This

**Tags:**

**Tags:**

**Tags:**

<span id="page-272-0"></span>administration information is to be treated as meta-data such as revision id or state of the file. There are

information can be given in general as well as related to a particular company.

[DocRevision](#page-277-0) \* aggr This allows to denote information about the current

first. **Tags:**

5

— AUTOSAR CONFIDENTIAL —

• Revision information covering e.g. revision number, state, release date, changes. Note that this

revision of the object.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=50 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-272-1"></span>arPackage [ARPackage](#page-271-1) \* aggr This represents a sub package within an ARPackage,

<span id="page-272-2"></span>element [PackageableElement](#page-285-0) \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AdminData**

*Base ARObject*

docRevision (ordered)

273 of 295

*Package* M2::MSR::AsamHdo::AdminData

basically four kinds of meta-data

*Attribute Type Mult. Kind Note*

• The language and/or used languages.

• Document meta-data specific for a company

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages are derived from. In particular in case of inconsistencies, the information in

represented by the standard model. It can be utilized to

in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlain Text. The content of each entry can be used for illustration of the language. The used language itself depends on the language attribute in the entry.

the master language is priority. **Tags:**xml.sequenceOffset=20

keep e.g. tool specific data. **Stereotypes:** atpSplitable

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpDerived

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

instance ref.

4

language LEnum 0..1 attr This attribute specifies the master language of the

sdg Sdg \* aggr This property allows to keep special data which is not

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

<span id="page-273-0"></span>**Table E.3: AdminData**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

target AtpFeature <sup>1</sup> ref This is the target of the instance ref.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

CompositionSwComponentType.

*[Referrable](#page-288-0)*, *[SwConnector](#page-289-1)*

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

base AtpClassifier <sup>1</sup> ref This is the base from which navigation path begins.

contextElement AtpFeature \* ref This is one step in the navigation path specified by the

<span id="page-273-1"></span>**Table E.4: AnyInstanceRef**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*,

**Tags:**

atp.Splitkey=sdg xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

*Class* **AdminData**

*Class* **AnyInstanceRef**

*Base ARObject*, *AtpInstanceRef*

*Class* **AssemblySwConnector**

274 of 295

*Attribute Type Mult. Kind Note*

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

5

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:**xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

4

<span id="page-274-0"></span>**Table E.5: AssemblySwConnector**

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *Implementation*, *[MultilanguageReferrable](#page-284-0)*,

Version RevisionLabelString <sup>1</sup> attr Version of the AUTOSAR Release on which this

vendorApiInfix [Identifier](#page-281-3) 0..1 attr In driver modules which can be instantiated several times

5

— AUTOSAR CONFIDENTIAL —

SWS>.

behavior BswInternalBehavior <sup>1</sup> ref The behavior of this implementation.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

Description and BswBehavior). It is possible to have several different BswImplementations referring to

AUTOSAR.

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

*Class* **BswImplementation**

arRelease

preconfigured Configuration

recommended Configuration

275 of 295

*Attribute Type Mult. Kind Note*

the same BswBehavior.

<span id="page-274-1"></span>[EcucModule](#page-110-0) [ConfigurationValues](#page-110-0)

<span id="page-274-2"></span>[EcucModule](#page-110-0) [ConfigurationValues](#page-110-0)

*[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:**atp.recommendedPackage=BswImplementations

4 This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

> • the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

• several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

value shall be defined when deriving objects from the

define the value of the identifier if the CIdentifier in

For more details refer to TPS\_StandardizationTemplate.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

4

<span id="page-275-0"></span>**Table E.6: BswImplementation**

blueprintValue String <sup>1</sup> attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

<span id="page-275-2"></span>**Table E.7: CIdentifier**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-271-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0)*, *SwComponentType* 5

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

question is part of a blueprint.

**Tags:**xml.attribute=true

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* This datatype represents a string, that follows the rules of C-identifiers.

xml.xsd.customType=C-IDENTIFIER xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*

*Attribute Type Mult. Kind Note*

<span id="page-275-1"></span>[EcucModuleDef](#page-36-0) \* ref Reference to

upper multiplicity =1.

module

modules

**Tags:**xml.roleWrapperElement=true

See also SWS\_BSW\_00102.

*Class* **BswImplementation**

vendorSpecific ModuleDef

*Primitive* **CIdentifier**

**Tags:**

xml.xsd.type=string

*Class* **CompositionSwComponentType**

276 of 295

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

atp.Splitkey=shortName, variationPoint.shortLabel

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=shortName, variationPoint.shortLabel

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the 5

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

\* aggr The instantiated components that are part of this

they are not scheduled by the RTE.

extract during the ECU integration.

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Tags:**

**Tags:**

Spec.

Types.

Mapping DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

5

— AUTOSAR CONFIDENTIAL —

connector [SwConnector](#page-289-1) \* aggr SwConnectors have the principal ability to establish a

**Stereotypes:** atpSplitable; atpVariation

4

*Class* **CompositionSwComponentType**

[Prototype](#page-289-0)

component [SwComponent](#page-289-0)

constantValue

dataType

277 of 295

Mapping ConstantSpecification MappingSet

*Attribute Type Mult. Kind Note*

4 mapping to ImplementationDataTypes is not impacting

RTE Events, in particular for instance specific scheduling.

issued the current revision of the document or document

atp.Splitkey=shortLabel, variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

4

<span id="page-277-0"></span>**Table E.8: CompositionSwComponentType**

*Note* This meta-class represents the ability to maintain information which relates to revision management of

date DateTime <sup>1</sup> attr This specifies the date and time, when the object in

<span id="page-277-2"></span>issuedBy String 0..1 attr This is the name of an individual or an organization who

modification Modification \* aggr This property represents one particular modification in

<span id="page-277-1"></span>revisionLabel RevisionLabelString 0..1 attr This attribute represents the version number of the object.

revisionLabelP1 RevisionLabelString 0..1 attr This attribute represents the version number of the first

revisionLabelP2 RevisionLabelString 0..1 attr This attribute represents the version number of the

5

— AUTOSAR CONFIDENTIAL —

compatibility.

**Tags:**

**Stereotypes:** atpSplitable

question was released **Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=60

comparison to its predecessor.

**Tags:**xml.sequenceOffset=20

second predecessor of the object.

**Tags:**xml.sequenceOffset=40

This attribute is used if the object is the result of a merge process in which two branches are merged in to one new

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

predecessor of the object. **Tags:**xml.sequenceOffset=30

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=100 xml.typeElement=false xml.typeWrapperElement=false

fragment.

**Tags:**

revision.

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

*Class* **CompositionSwComponentType**

RTEEventProps InstantiationRTEEvent Props

*Class* **DocRevision**

*Base ARObject*

278 of 295

*Package* M2::MSR::AsamHdo::AdminData

documents or objects. **Tags:**xml.sequenceOffset=20

*Attribute Type Mult. Kind Note*

instantiation

current file according to the configuration management plan. It is a NameToken until possible states are

4

<span id="page-278-0"></span>**Table E.9: DocRevision**

*Note* This meta-class represents the ability to handle a so called standalone documentation. Standalone

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

context DocumentationContext \* aggr This is the context of the particular documentation.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

Content PredefinedChapter 0..1 aggr This is the content of the documentation related to the

**Table E.10: Documentation**

*Note* Data frame which is sent over a communication medium. This element describes the pure Layout of a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

frameLength Integer 0..1 attr The used length (in bytes) of the referencing frame.

**Table E.11: Frame**

— AUTOSAR CONFIDENTIAL —

Mapping PduToFrameMapping \* aggr A frames layout as a sequence of Pdus.

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

**Tags:**atp.recommendedPackage=Documentations

standardized.

means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects

specified contexts.

**Tags:**xml.sequenceOffset=200

Should not be confused with a static byte length reserved for each frame by some platforms (e.g. FlexRay). The frameLength of zero bytes is allowed. Please consider also TPS\_SYST\_02255.

atpVariation: The content of a frame can be variable.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

**Tags:**xml.sequenceOffset=50

state NameToken 0..1 attr The attribute state represents the current state of the

*Class* **DocRevision**

*Class* **Documentation**

*Class Frame* (abstract)

documentation

pduToFrame

279 of 295

and instances.

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

<span id="page-278-1"></span>frame sent on a channel.

*Subclasses AbstractEthernetFrame*, CanFrame, FlexrayFrame, *LinFrame*

*Attribute Type Mult. Kind Note*

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

different channels. If a frame has no frame triggering, it won't be sent at all. A frame triggering has assigned

References for both the sender and the receiver side shall be included when the system is completely defined.

Triggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be

exactly one frame, which it triggers.

which sends and/or receives the frame.

defined for NmPdus and XCP Pdus.

**Tags:**vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

*Class FrameTriggering* (abstract)

*Class* **HwElement**

hwElement

280 of 295

in is handled by the Bus interface. *Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* The FrameTriggering describes the instance of a frame sent on a channel and defines the manner of

*Subclasses* CanFrameTriggering, EthernetFrameTriggering, FlexrayFrameTriggering, LinFrameTriggering

frame [Frame](#page-278-1) 1 ref One frame can be triggered several times, e.g. on

pduTriggering [PduTriggering](#page-286-1) \* ref This reference provides the relationship to the Pdu

framePort FramePort \* ref References to the FramePort on every ECU of the system

<span id="page-279-0"></span>**Table E.12: FrameTriggering**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *HwDescriptionEntity*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*,

Connection HwElementConnector \* aggr This represents one particular connection between two

hwPinGroup HwPinGroup \* aggr This aggregation is used to describe the connection

5

— AUTOSAR CONFIDENTIAL —

possible categories and attributes are defined in HwCategory.

**Tags:**atp.recommendedPackage=HwElements

hardware are distinguished by the category. This category determines the applicable attributes. The

**Tags:**

**Tags:**

hardware elements. **Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

xml.sequenceOffset=90

vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups.

vh.latestBindingTime=systemDesignTime

facilities of a hardware element. Note that hardware

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-279-1"></span>triggering (timing information) and identification of a frame on the channel, on which it is sent.

For the same frame, if FrameTriggerings exist on more than one channel of the same cluster the fan-out/

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

vh.latestBindingTime=systemDesignTime

4

**Table E.13: HwElement**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Subclasses* [ARPackage,](#page-271-1) *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-280-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DltArgument, DltLog Channel, DltMessage, DoIpInterface, DoIpLogicAddress, ECUMapping, *EOCExecutableEntityRef Abstract*, EcuPartition, [EcucContainerValue,](#page-120-4) *[EcucDefinitionElement](#page-48-2)*, [EcucDestinationUriDef,](#page-84-0) [Ecuc](#page-70-0) [EnumerationLiteralDef,](#page-70-0) [EcucQuery,](#page-91-1) [EcucValidationCondition,](#page-106-0) EndToEndProtection, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, F MFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstance Descriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *[Frame](#page-279-1) [Triggering](#page-279-1)*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignal ToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, Mc DataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *[PackageableElement](#page-285-0)*, ParameterAccess, PduToFrameMapping, [PduTriggering,](#page-286-1) PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterface Mapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, Rpt Component, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, Rpt Profile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *[ServiceNeeds](#page-288-3)*, Signal ServiceTranslationElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplication PartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls CryptoCipherSuite, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *Transformation Props*, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

any hierarchy level). **Stereotypes:** atpVariation

xml.sequenceOffset=70

**Tags:**

nestedElement [HwElement](#page-279-0) \* ref This association is used to establish hierarchies of hw

*Class* **HwElement**

*Class Identifiable* (abstract)

WaitPoint

281 of 295

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

4

adminData [AdminData](#page-272-0) 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-281-2"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-281-1"></span>introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-281-3"></span>**Table E.14: Identifiable**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-281-4"></span>uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Class Identifiable* (abstract)

<span id="page-281-0"></span>desc MultiLanguageOverview Paragraph

*Primitive* **Identifier**

282 of 295

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

4

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

<span id="page-282-0"></span>**Table E.15: Identifier**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-271-2)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

SizeProfile String 0..1 attr Specifies the profile which the array will follow in case this

5

— AUTOSAR CONFIDENTIAL —

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:**xml.attribute=true

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

programming languages define for their Identifiers.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

*Primitive* **Identifier**

**Tags:**

*Class* **ImplementationDataType**

C-code.

(ordered) ImplementationData

TypeElement

dynamicArray

isStructWith Optional Element

subElement

283 of 295

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

xml.xsd.type=string

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-283-2"></span>**Table E.16: ImplementationDataType**

**Table E.17: IntervalTypeEnum**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType [IntervalTypeEnum](#page-283-2) 0..1 attr This specifies the type of the interval. If the attribute is

**Table E.18: Limit**

*Note* This meta-class represents the ability to express a formula in a documentation. The formula can be

formulaCaption Caption 0..1 aggr This element specifies the identification or heading of a

5

— AUTOSAR CONFIDENTIAL —

The rendering system can use the representation which is most appropriate.

<span id="page-283-5"></span>expressed by various means. If more than one representation is available, they need to be consistent.

formula.

**Tags:**xml.sequenceOffset=20

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

DataType.

definitions.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

AUTOSAR toolchain is supposed to trigger data type

missing the interval shall be considered as "CLOSED".

**Tags:**xml.attribute=true

*Class* **ImplementationDataType**

*Enumeration* **IntervalTypeEnum**

**Tags:**

<span id="page-283-1"></span>xml.xsd.type=string

*Literal Description*

*Primitive* **Limit**

*Class* **MlFormula**

284 of 295

*Note* This enumerator specifies the type of an interval.

<span id="page-283-3"></span>closed The area is limited by the value given. The value itself is included. **Tags:**atp.EnumerationLiteralIndex=0

<span id="page-283-0"></span>Point but has the additional attribute intervalType.

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::Formula

*Base ARObject*, *DocumentViewSelectable*, *Paginateable Attribute Type Mult. Kind Note*

**Tags:**atp.EnumerationLiteralIndex=2

<span id="page-283-4"></span>open The area is limited by the value given. The value itself is not included.

descriptions which are processed by a math-processor.

formula can be processed by a TeX or a LaTeX processor.

It can be used to denote the formula in a kind of pseudo

**Tags:**xml.sequenceOffset=80

xml.roleWrapperElement=false xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

code or whatever appears approprate.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

4

genericMath MultiLanguagePlainText 0..1 aggr this rpresents the semantic and mathematical

lGraphic LGraphic \* aggr This represents a formula as an embedded figure.

texMath MultiLanguagePlainText 0..1 aggr this is the TeX representation of TeX formula. A TeX

verbatim MultiLanguageVerbatim 0..1 aggr this represents a formula using only text and white-space.

<span id="page-284-0"></span>**Table E.19: MlFormula**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table E.20: MultilanguageReferrable**

*Note* This is a Pdu of the Transport Layer. The main purpose of the TP Layer is to segment and reassemble

*Base ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

**Table E.21: NPdu**

— AUTOSAR CONFIDENTIAL —

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-280-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Tags:**

*Class* **MlFormula**

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=Pdus

*[Element](#page-285-0)*, *[Pdu](#page-286-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Referrable](#page-288-0)*

<span id="page-284-1"></span>longName MultilanguageLong Name

<span id="page-284-2"></span>IPdus.

*Class* **NPdu**

285 of 295

Data that is transmitted in the NmPdu. The counting of the startPosition starts at the beginning of the NmPdu

not aggregate any ISignalToIPduMappings it still may contain UserData that is set via Nm\_SetUserData(). If the ISignalToIPduMapping exists then the nmDataInformation

this bit-pattern. This attribute can only be used if the nm

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

regardless whether Cbv or Nid are used.

<span id="page-285-1"></span>DataInformation attribute is set to true.

attribute shall be ignored.

*Class* **NmPdu**

iSignalToIPdu

nmData

nmVote

unusedBit

286 of 295

*Note* Network Management Pdu

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

Mapping ISignalToIPduMapping \* aggr This optional aggregation is used to describe NmUser

Information Boolean 0..1 attr Defines if the Pdu contains NM Data. If the NmPdu does

Information Boolean 0..1 attr Defines if the Pdu contains NM Vote information.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints

*Base ARObject*, *AbstractNumericalVariationPoint*, *AttributeValueVariationPoint*, *FormulaExpression*, *Sw*

<span id="page-285-0"></span>**Table E.23: NumericalValueVariationPoint**

**Table E.24: PackageableElement**

— AUTOSAR CONFIDENTIAL —

Note that this class might be used in the extended meta-model only.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Note* This class represents an attribute value variation point for Numerical attributes.

Pattern Integer 0..1 attr AUTOSAR COM is filling not used areas of an Pdu with

**Table E.22: NmPdu**

<span id="page-285-2"></span>**Tags:**atp.recommendedPackage=Pdus

*[Element](#page-285-0)*, *[Pdu](#page-286-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **NumericalValueVariationPoint**

*SystemconstDependentFormula Attribute Type Mult. Kind Note* – – – – –

*Subclasses [ARElement](#page-271-2)*, EnumerationMappingTable, *FibexElement Attribute Type Mult. Kind Note* – – – – –

*Class PackageableElement* (abstract)

length (true) or not (false). Please note that the usage of

defined. One I-Pdu can be triggered on different channels (PduR fan-out). The Pdu routing by the PduR is only

Nevertheless is the reference to the Pdu element necessary since the PduTriggering element is also used to specify the sending and receiving connections to Ecu

References for both the sender and the receiver side shall be included when the system is completely defined.

Triggerings that are implemented by the PduTriggering. The reference is optional since no ISignalTriggering can

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

which sends and/or receives the I-PDU.

be defined for DCM and Multiplexed Pdus.

**Tags:**vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

allowed for subclasses of IPdu.

this attribute is restricted by [constr\_3448].

The Pdu length of zero bytes is allowed.

(containing a dynamical length signal), this value indicates the maximum data length. It should be noted that in former AUTOSAR releases (Rel 2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1) this parameter was defined in bits.

*Class Pdu* (abstract)

*Class* **PduTriggering**

hasDynamic

iSignal

287 of 295

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

Length Boolean 0..1 attr This attribute defines whether the Pdu has dynamic

length Integer 0..1 attr Pdu length in bytes. In case of dynamic length IPdus

<span id="page-286-1"></span>**Table E.25: Pdu**

*Note* The PduTriggering describes on which channel the IPdu is transmitted. The Pdu routing by the PduR is

iPdu [Pdu](#page-286-0) 1 ref Reference to the Pdu for which the PduTriggering is

iPduPort IPduPort \* ref References to the IPduPort on every ECU of the system

Triggering ISignalTriggering \* ref This reference provides the relationship to the ISignal

5

— AUTOSAR CONFIDENTIAL —

Depending on its relation to entities such channels and clusters it can be unambiguously deduced

If the fan-out is specified between different clusters it shall be handled by the Pdu Router. If the fan-out is specified between different channels of the same cluster it shall be handled by the Bus Interface.

Ports.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

whether a fan-out is handled by the Pdu router or the Bus Interface.

*Note* Collection of all Pdus that can be routed through a bus interface.

<span id="page-286-0"></span>*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

*Subclasses* GeneralPurposePdu, *IPdu*, [NmPdu,](#page-285-2) [UserDefinedPdu](#page-290-2) *Attribute Type Mult. Kind Note*

only allowed for subclasses of IPdu.

*Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

the usage (send, receive) of the also referenced Secured

Obviously, this reference is only applicable if the Pdutriggering also references a SecuredIPdu in the role i

call. Only if all defined TriggerIPduSendConditions evaluate to true (AND associated) the Com\_Trigger

0..1 ref This reference identifies the crypto profile applicable to

\* aggr Defines the trigger for the Com\_TriggerIPDUSend API

<span id="page-287-1"></span>variant criterion serving as an enumerator.

IPDUSend API shall be called.

4

<span id="page-287-0"></span>**Table E.26: PduTriggering**

IPdu.

Pdu.

*Class* **PduTriggering**

Condition TriggerIPduSend

Condition

*Class* **PostBuildVariantCriterion**

*Class* **PostBuildVariantCriterionValue**

point.

*Base ARObject*

variantCriterion [PostBuildVariant](#page-287-0)

288 of 295

[Criterion](#page-287-0)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

*[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=PostBuildVariantCriterions

*Base [ARElement](#page-271-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*,

compuMethod CompuMethod <sup>1</sup> ref The compuMethod specifies the possible values for the

**Table E.27: PostBuildVariantCriterion**

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

annotation Annotation \* aggr This provides the ability to add information why the value

**Table E.28: PostBuildVariantCriterionValue**

— AUTOSAR CONFIDENTIAL —

value Integer <sup>1</sup> attr This is the particular value of the post-build variant

variation point. If multiple criterion/value pairs are specified, they all shall match to bind the variation

is set like it is.

criterion.

is specified.

**Tags:**

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

vh.latestBindingTime=preCompileTime

1 ref This association selects the variant criterion whose value

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Mapping SecOcCryptoService Mapping

secOcCrypto

triggerIPduSend

PredefinedVariant. This means the settings of the included variants are included in the settings of the referencing PredefinedVariant. Nevertheless the included variants might be included in several predefined variants.

needs to be unique within its context and is intended for humans but even more for technical reference.

\* ref This is the postBuildVariantCriterionValueSet contributing

\* ref This ist the set of Systemconstant Values contributing to

to the predefinded variant.

the predefined variant.

*Class* **PredefinedVariant**

postBuildVariant CriterionValue

Systemconstant ValueSet

shortName

289 of 295

Set

sw

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

PostBuildVariant CriterionValueSet

[SwSystemconstant](#page-290-0)

[ValueSet](#page-290-0)

*Class Referrable* (abstract)

*Class ServiceNeeds* (abstract)

*Base ARObject*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:**atp.recommendedPackage=PredefinedVariants

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and

build variant criterion value sets plus the value sets of the included variants.

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

includedVariant [PredefinedVariant](#page-288-2) \* ref The associated variants are considered part of this

<span id="page-288-0"></span>**Table E.29: PredefinedVariant**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-288-1"></span>shortName [Identifier](#page-281-3) 1 attr This specifies an identifying shortName for the object. It

<span id="page-288-3"></span>**Table E.30: Referrable**

*Note* This expresses the abstract needs that a Software Component or Basic Software Module has on the

model abstracts from the Configuration Parameters of the underlying Basic Software. 5

— AUTOSAR CONFIDENTIAL —

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

Fragment ShortNameFragment \* aggr This specifies how the Referrable.shortName is

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-284-0)*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

configuration of an AUTOSAR Service to which it will be connected. "Abstract needs" means that the

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

composed of several shortNameFragments.

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-288-2"></span>post-build variant criterion values aggregated within all referenced system constant value sets and post

4

<span id="page-289-2"></span>**Table E.31: ServiceNeeds**

*Note* ServiceSwComponentType is used for configuring services for a given ECU. Instances of this class are

*Base [ARElement](#page-271-2)*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-289-0"></span>**Table E.32: ServiceSwComponentType**

<span id="page-289-1"></span>**Table E.33: SwComponentPrototype**

*Note* The base class for connectors between ports. Connectors have to be identifiable to allow references from

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*,

only to be created in ECU Configuration phase for the specific purpose of the service configuration.

*Type*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[PackageableElement](#page-285-0)*, *[Referrable](#page-288-0)*, *Sw*

**Stereotypes:** isOfType

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

*CapabilityElement*, DltUserNeeds, *DoIpServiceNeeds*, EcuStateMgrUserNeeds, ErrorTracerNeeds, FunctionInhibitionAvailabilityNeeds, FunctionInhibitionNeeds, GlobalSupervisionNeeds, HardwareTest Needs, IndicatorStatusNeeds, J1939RmIncomingRequestServiceNeeds, J1939RmOutgoingRequest ServiceNeeds, NvBlockNeeds, SecureOnBoardCommunicationNeeds, SupervisedEntityCheckpoint Needs, SupervisedEntityNeeds, SyncTimeBaseMgrUserNeeds, V2xFacUserNeeds, V2xMUserNeeds,

*Subclasses* BswMgrNeeds, ComMgrUserNeeds, CryptoServiceJobNeeds, CryptoServiceNeeds, *Diagnostic*

*Class ServiceNeeds* (abstract)

*Class* **ServiceSwComponentType**

*ComponentType*

*Class* **SwComponentPrototype**

*Class SwConnector* (abstract)

*[Referrable](#page-288-0)*

290 of 295

*Attribute Type Mult. Kind Note* – – – – –

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

the system constraint template.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type SwComponentType <sup>1</sup> tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Subclasses* [AssemblySwConnector,](#page-273-1) DelegationSwConnector, PassThroughSwConnector

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Referrable](#page-288-0)*

**Tags:**atp.recommendedPackage=SwComponentTypes

VendorSpecificServiceNeeds *Attribute Type Mult. Kind Note* – – – – –

mapping of unequal named PortInterface elements of the two different PortInterfaces typing the two PortPrototypes which are referenced by the ConnectorPrototype.

4

<span id="page-290-0"></span>**Table E.34: SwConnector**

mapping PortInterfaceMapping 0..1 ref Reference to a PortInterfaceMapping specifying the

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

SwSystemconstValue \* aggr This is one particular value of a system constant.

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be defined as well as

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group

Note that the UnitGroup does not ensure the physical compliance of the units. This is maintained by the

**Tags:**xml.sequenceOffset=20

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-290-1"></span>**Table E.35: SwSystemconstantValueSet**

*Note* This meta-class represents the ability to specify a logical grouping of units.The category denotes the unit

*Base [ARElement](#page-271-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

unit Unit \* ref This represents one particular unit in the UnitGroup.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-290-2"></span>**Table E.36: UnitGroup**

*Note* UserDefinedPdu allows to describe PDU-based communication over Complex Drivers. If a new BSW

5

— AUTOSAR CONFIDENTIAL —

module is added above the BusIf (e.g. a new Nm module) then this Pdu element shall be used to

*Class SwConnector* (abstract)

*Class* **SwSystemconstantValueSet**

sw

Value

Systemconstant

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

named "speed".

physical dimension.

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

*Class* **UserDefinedPdu**

291 of 295

*Attribute Type Mult. Kind Note*

describe the communication.

**Tags:**atp.recommendedPackage=Pdus

*[Element](#page-285-0)*, *[Referrable](#page-288-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:**atp.recommendedPackage=SwSystemconstantValueSets

system that the referenced units are associated to.

specific unit systems for certain application domains.

**Tags:**atp.recommendedPackage=UnitGroups

the UserDefinedIPdu. If several CDDs are defined this attribute is used to distinguish between them.

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

Note that variationPoints are not allowed within a

4

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-280-0)*, *[MultilanguageReferrable](#page-284-0)*, *[Packageable](#page-285-0)*

cddType String 0..1 attr This attribute defines the CDD that transmits or receives

<span id="page-291-0"></span>**Table E.37: UserDefinedPdu**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

Condition DocumentationBlock 0..1 aggr This represents a description that documents how the

Generator BlueprintGenerator 0..1 aggr This represents a description that documents how the

sdg Sdg 0..1 aggr An optional special data group is attached to every

shortLabel [Identifier](#page-281-3) 0..1 attr This provides a name to the particular variation point to

5

— AUTOSAR CONFIDENTIAL —

variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

from the blueprint.

blueprintCondition.

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

**Tags:**

point.

**Tags:**xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:**xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=50

the same ShortName. **Tags:**xml.sequenceOffset=10

*Class* **UserDefinedPdu**

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

blueprint

formalBlueprint

postBuildVariant

292 of 295

Condition PostBuildVariant

Condition

*[Element](#page-285-0)*, *[Pdu](#page-286-0)*, *[Referrable](#page-288-0) Attribute Type Mult. Kind Note*

Criterion is fulfilled.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Point. Note that the mulitplicity is 0..1 in order to support

value shall be defined when deriving objects from the

element, white space should be preserved by applications. It is defined according to xml:space as

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

atp.Status=shallBecomeMandatory

pure postBuild variants. **Tags:**xml.sequenceOffset=30

4

swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

<span id="page-292-0"></span>**Table E.38: VariationPoint**

blueprintValue String 0..1 attr This represents a description that documents how the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table E.39: VerbatimString**

— AUTOSAR CONFIDENTIAL —

blueprint. **Tags:**

**Tags:**

atp.Status=draft xml.attribute=true

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.name=space xml.nsPrefix=xml

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive represents a string in which white-space needs to be preserved.

xml.xsd.customType=VERBATIM-STRING

*Class* **VariationPoint**

*Primitive* **VerbatimString**

293 of 295

**Tags:**

xml.xsd.type=string

xml.xsd.whiteSpace=preserve *Attribute Type Mult. Kind Note*

<span id="page-293-0"></span>**F Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[6\]](#page-14-5).

294 of 295

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [F.1](#page-293-1) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[ARPackage](#page-271-1).[arPackage](#page-272-1) shortName, variationPoint.shortLabel [ARPackage](#page-271-1).[element](#page-272-2) shortName, variationPoint.shortLabel

[EcucContainerValue](#page-120-4).[parameterValue](#page-120-7) definition, variationPoint.shortLabel [EcucContainerValue](#page-120-4).[referenceValue](#page-120-8) definition, variationPoint.shortLabel [EcucContainerValue](#page-120-4).[subContainer](#page-120-6) definition, shortName, variationPoint.

[EcucModuleConfigurationValues](#page-110-0).[container](#page-110-2) definition, shortName, variationPoint.

**Table F.1: Usage of splitable elements**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration

shortLabel

shortLabel

and the applicable value of the tagged value atp.Splitkey.

<span id="page-293-1"></span>**Name of splitable element Splitkey**

[ARPackage](#page-271-1).[referenceBase](#page-272-3) shortLabel [EcucChoiceContainerDef](#page-44-1).[choice](#page-44-2) shortName

[EcucEnumerationParamDef](#page-69-2).[literal](#page-69-4) shortName

[EcucModuleDef](#page-36-0).[container](#page-36-1) shortName [EcucParamConfContainerDef](#page-42-0).[parameter](#page-42-1) shortName [EcucParamConfContainerDef](#page-42-0).[reference](#page-42-2) shortName [EcucParamConfContainerDef](#page-42-0).[subContainer](#page-43-0) shortName

<span id="page-294-0"></span>**G Variation Points in the Scope of this Document**

the applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[6\]](#page-14-5).

in the scope of this document.

295 of 295

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [G.1](#page-294-1) consists of the identification of the model element itself and

For more information about the concept of variation points and how model elements

[ARPackage](#page-271-1).[arPackage](#page-272-1) blueprintDerivationTime

<span id="page-294-1"></span>**Variation Point Latest Binding Time**

[ARPackage](#page-271-1).[element](#page-272-2) systemDesignTime [EcucAbstractStringParamDef](#page-66-2) codeGenerationTime [EcucBooleanParamDef](#page-61-2).[defaultValue](#page-62-4) codeGenerationTime

[EcucDefinitionElement](#page-48-2).[lowerMultiplicity](#page-49-1) codeGenerationTime [EcucDefinitionElement](#page-48-2).[upperMultiplicity](#page-49-0) codeGenerationTime [EcucDefinitionElement](#page-48-2).[upperMultiplicityInfinite](#page-49-2) codeGenerationTime [EcucFloatParamDef](#page-65-0).[defaultValue](#page-65-3) codeGenerationTime [EcucFloatParamDef](#page-65-0).[max](#page-65-2) codeGenerationTime [EcucFloatParamDef](#page-65-0).[min](#page-65-1) codeGenerationTime [EcucFunctionNameDef](#page-68-1) codeGenerationTime [EcucIntegerParamDef](#page-63-0).[defaultValue](#page-63-3) codeGenerationTime [EcucIntegerParamDef](#page-63-0).[max](#page-63-2) codeGenerationTime [EcucIntegerParamDef](#page-63-0).[min](#page-63-1) codeGenerationTime [EcucLinkerSymbolDef](#page-68-2) codeGenerationTime

[EcucContainerValue](#page-120-4).[parameterValue](#page-120-7) postBuild [EcucContainerValue](#page-120-4).[referenceValue](#page-120-8) postBuild [EcucContainerValue](#page-120-4).[subContainer](#page-120-6) postBuild

[EcucModuleConfigurationValues](#page-110-0).[container](#page-110-2) postBuild

[EcucMultilineStringParamDef](#page-67-1) codeGenerationTime [EcucNumericalParamValue](#page-128-2).[value](#page-128-5) preCompileTime [EcucStringParamDef](#page-67-2) codeGenerationTime [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4) preCompileTime SwDataDefProps codeGenerationTime SwDataDefProps.swValueBlockSize preCompileTime SwDataDefProps.swValueBlockSizeMult preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime

**Table G.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 87: AUTOSAR\_TPS\_ECUConfiguration