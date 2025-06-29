• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Improved description of Post-build

• Improved Post-build loadable

• Introduction of Uri References • Minor corrections / clarifications /

refer to the BWCStatement

• Various fixes and clarifications

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

variants

approach

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please

**Document Title** Specification of ECU

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 087

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

1 of 292

Configuration

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Support unidirectional CDD

• Adapted range of parameter

• Added "origin" attribute to the

• Harmonization with TR\_Methodology

• Adapted CDD configuration to allow the configuration of the CDD

• Adapted the upper limit of PduLength

• Stereotyped EcucChoiceReferenceDef.destination and EcucSymbolicNameReferenceDef.destination with

• Description of the variant handling approach to cope with PreCompile, Link and Post-Build Configuration parameters as alternative to the usage of multiple configuration

• Made the CDD configuration postBuildConfigurable • Updated sorting criteria for EcucContainerValues

• Clarified the production error

EcucReferenceDef and EcucChoiceReferenceDef is changed to EcucContainerDef

• Extended CDD configuration with

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

communication

MetaDataLength

EcucContainerDef

interface type (IF/TP)

parameter

atpUriDef

containers

SoAd interaction

configuration • The destination of

— AUTOSAR CONFIDENTIAL —

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2 of 292

AUTOSAR Release Management

Administration

• Extended the Ecu Query Language to describe configuration validity

• Added apiServicePrefix attribute to

EcucPartitionBswModuleExecution and EcucPartitionBswModuleDistin-

conversion of time parameters of

• Added EcucCoreDefinition to Ecuc

• Clarified modeling of destinationType

EcucAbstractReferenceValue. • Updated semantics of definitionRef and introduced the term "pure

• Clarification of PostBuildSelectable, PostBuildLoadable in VSMD • Set configuration class affection

• Reworked CDD configuration to reflect the direction of the

• Clarified usage of symbolic name

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

rules

• Added

module

VSMD"

2011-12-22 4.0.3 AUTOSAR

3 of 292

Administration

EcucModuleDef

guishedPartition

• Updated section about the

main functions to ticks

• ecuc\_sws\_5001 removed.

and destinationContext. • Clarified scope of parameters. • Clarified postBuildChangeable and multipleConfigurationContainer.

• Added annotation to

support to deprecated • Support for ordering of EcucParameters and EcucReferences

communication

references

— AUTOSAR CONFIDENTIAL —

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

4 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

define what is allowed when creating a Vendor Specific Module Definition

to ParamConfContainerDef.

• Changed representation of a ChoiceContainerDef in an ECU

Configuration Description • Moved sections from "ECU

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

5 of 292

Administration

Administration

Administration

Administration

Administration

2006-05-16 2.0 AUTOSAR

6 of 292

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

7 of 292

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

8 of 292

writing from the publisher.

[1 Introduction](#page-13-0) 14

[2 Configuration Metamodel](#page-22-0) 23

[2.1 Introduction](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2 ECU Configuration Template Structure](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [2.3 ECU Configuration Parameter Definition Metamodel](#page-26-0) . . . . . . . . . . 27 [2.3.1 ECU Configuration Parameter Definition top-level structure](#page-26-1) . 27 [2.3.1.1 Usage of the Admin Data](#page-27-0) . . . . . . . . . . . . . . . 28 [2.3.1.2 Life Cycle definition](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [2.3.1.3 Documentation Support](#page-30-0) . . . . . . . . . . . . . . . . 31 [2.3.2 ECU Configuration Module Definition](#page-32-0) . . . . . . . . . . . . . 33 [2.3.3 Container Definition](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [2.3.3.1 Choice Container Definition](#page-42-0) . . . . . . . . . . . . . . 43 [2.3.4 Common Configuration Elements](#page-45-0) . . . . . . . . . . . . . . . 46 [2.3.4.1 Variant Handling](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [2.3.4.2 Configuration Multiplicity](#page-45-2) . . . . . . . . . . . . . . . . 46 [2.3.4.3 Common Configuration Attributes](#page-48-0) . . . . . . . . . . . 49 [2.3.5 Parameter Definition](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [2.3.5.1 Boolean Type](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [2.3.5.2 Integer Type](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . 62 [2.3.5.3 Float Type](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [2.3.5.4 String Parameter](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [2.3.5.5 Linker Symbol Parameter](#page-67-0) . . . . . . . . . . . . . . . 68 [2.3.5.6 Function Name Parameter](#page-68-0) . . . . . . . . . . . . . . . 69 [2.3.5.7 Enumeration Parameter](#page-69-0) . . . . . . . . . . . . . . . . 70 [2.3.5.8 Enumeration Literal Definition](#page-70-0) . . . . . . . . . . . . . 71 [2.3.5.9 AddInfo](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [2.3.6 References in Parameter Definition](#page-72-1) . . . . . . . . . . . . . . 73 [2.3.6.1 Reference](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [2.3.6.2 Choice Reference](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [2.3.6.3 Foreign Reference](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [2.3.6.4 Instance Reference](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [2.3.6.5 Symbolic Name Reference](#page-81-0) . . . . . . . . . . . . . . 82 [2.3.6.6 Uri Reference](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [2.3.7 Derived Parameter Specification](#page-90-0) . . . . . . . . . . . . . . . . 91 [2.3.7.1 Derived Parameter Calculation Formula](#page-91-0) . . . . . . . 92

[2.3.7.2 Restrictions on Configuration Class of Derived Pa-](#page-102-0)

[2.3.8 Existence dependence of ECUC Parameter Definition elements1](#page-102-1)03 [2.3.9 Validation conditions](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . 107 [2.4 ECU Configuration Value Metamodel](#page-107-0) . . . . . . . . . . . . . . . . . . . 108

— AUTOSAR CONFIDENTIAL —

[rameters](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . 103

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[1.1 Abbreviations](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [1.2 Document Conventions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.3 Requirements Tracing](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Table of Contents**

9 of 292

[2.4.1 ECU Configuration Value Top-Level Structure](#page-107-1) . . . . . . . . . 108 [2.4.2 Module Configurations](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [2.4.2.1 Splitable ModuleConfiguration](#page-114-0) . . . . . . . . . . . . 115 [2.4.3 Parameter Container Description](#page-118-0) . . . . . . . . . . . . . . . . 119 [2.4.3.1 Choice Containers](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [2.4.4 Parameter Values](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . 125 [2.4.4.1 Textual Parameter Value](#page-127-0) . . . . . . . . . . . . . . . . 128 [2.4.4.2 Numerical Parameter Value](#page-128-0) . . . . . . . . . . . . . . 129 [2.4.4.3 AddInfo Parameter Value](#page-130-0) . . . . . . . . . . . . . . . 131 [2.4.5 References in the ECU Configuration Metamodel](#page-130-1) . . . . . . 131 [2.4.5.1 Instance Reference Values](#page-134-0) . . . . . . . . . . . . . . 135 [2.4.5.2 Representation of Symbolic Names](#page-136-0) . . . . . . . . . . 137 [2.4.6 Derived Parameters in an ECU Configuration Description](#page-142-0) . . 143

2.4.7 Using Variant Handling [to Cope with Several Binding](#page-143-0)

[3 ECU Configuration Parameter Definition SWS implications](#page-152-0) 153

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

10 of 292

[3.1 Formalization aspects](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [3.1.1 ECU Configuration Parameter Definition table](#page-153-0) . . . . . . . . 154 [3.2 AUTOSAR Stack Overview](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [3.3 Virtual Module EcuC](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [3.3.1 Hardware description](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . 163 [3.3.2 Definition of Partitions](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . 164 [3.3.3 PostBuild Variants](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . 169 [3.3.4 Variation Resolver Description](#page-169-0) . . . . . . . . . . . . . . . . . 170 [3.3.5 UnitGroup Assignment](#page-171-0) . . . . . . . . . . . . . . . . . . . . . 172 [3.3.6 Definition of Pdus](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . 173 [3.3.7 Pdu Meta-Data](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [3.4 COM-Stack configuration](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [3.4.1 Handle IDs](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [3.4.1.1 Handle ID concept](#page-181-1) . . . . . . . . . . . . . . . . . . . 182 [3.4.1.2 Definition of Handle IDs](#page-182-0) . . . . . . . . . . . . . . . . 183 [3.4.1.3 Agreement on Handle IDs](#page-184-0) . . . . . . . . . . . . . . . 185 [3.4.1.4 Handle IDs with symbolic names](#page-185-0) . . . . . . . . . . . 186 [3.4.2 Configuration examples for the Pdu Router](#page-186-0) . . . . . . . . . . 187 [3.4.2.1 Tx from Com to CanIf](#page-187-0) . . . . . . . . . . . . . . . . . 188 [3.4.2.2 Rx from CanIf to Com](#page-188-0) . . . . . . . . . . . . . . . . . 189 [3.4.2.3 Gateway from CanIf to FrIf](#page-189-0) . . . . . . . . . . . . . . . 190 [3.4.3 Communication Channel IDs](#page-189-1) . . . . . . . . . . . . . . . . . . 190 [3.5 CDD module](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [3.5.1 Pdu Router](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 195 [3.5.2 COM Interface modules](#page-200-0) . . . . . . . . . . . . . . . . . . . . . 201 [3.5.3 Communication Manager](#page-203-0) . . . . . . . . . . . . . . . . . . . . 204 [3.5.4 Generic Network Management](#page-204-0) . . . . . . . . . . . . . . . . . 205

[2.4.7.1 Example of ECU configuration using](#page-144-0) Variant

Times in the [ECU Configuration Value Description](#page-143-0) 144

[Handling](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . 145

[3.5.5 Socket Adaptor](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [3.5.6 J1939Rm](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 209 [3.5.7 Global Time Synchronization](#page-209-0) . . . . . . . . . . . . . . . . . . 210 [3.6 EcuM configuration to initialize post-build capable BSW Modules](#page-213-0) . . . 214 [3.7 Optional reporting of Production Errors and Extended Production Errors](#page-213-1) 214 [3.8 Converting time parameters of main functions to ticks](#page-213-2) . . . . . . . . . . 214 [3.9 Clock Tree Configuration](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 215

[definitions](#page-217-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 218

[4 Rules to follow in different configuration activities](#page-217-0) 218

[4.2 Rules for building the Base ECU configuration](#page-230-0) . . . . . . . . . . . . . . 231 [4.3 Rules for Configuration Editors](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . 233 [4.4 Rules for navigating in Ecu Configuration Artifacts](#page-234-0) . . . . . . . . . . . . 235 [4.5 Post-build Time Consistency](#page-235-0) . . . . . . . . . . . . . . . . . . . . . . . . 236

[A Possible Implementations for the Configuration Steps](#page-236-0) 237

[B AUTOSAR Service Components](#page-241-0) 242

[C Glossary](#page-243-0) 244

[D Change History](#page-247-0) 248

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

11 of 292

[D.1 Change History between AUTOSAR R4.0.1 against R3.1.5](#page-247-1) . . . . . . . 248 [D.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0](#page-247-2) 248 [D.1.2 Deleted SWS Items](#page-247-3) . . . . . . . . . . . . . . . . . . . . . . . 248 [D.1.3 Changed SWS Items](#page-248-0) . . . . . . . . . . . . . . . . . . . . . . 249 [D.1.4 Added SWS Items](#page-248-1) . . . . . . . . . . . . . . . . . . . . . . . . 249 [D.2 Change History between AUTOSAR R4.0.2 against R4.0.1](#page-250-0) . . . . . . . 251 [D.2.1 Changed SWS Items](#page-250-1) . . . . . . . . . . . . . . . . . . . . . . 251 [D.2.2 Added SWS Items](#page-250-2) . . . . . . . . . . . . . . . . . . . . . . . . 251 [D.3 Change History between AUTOSAR R4.0.3 against R4.0.2](#page-250-3) . . . . . . . 251 [D.3.1 Deleted SWS Items](#page-250-4) . . . . . . . . . . . . . . . . . . . . . . . 251 [D.3.2 Changed SWS Items](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . 252 [D.3.3 Added SWS Items](#page-251-1) . . . . . . . . . . . . . . . . . . . . . . . . 252 [D.3.4 Added Constraints](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . . . 253 [D.4 Change History between AUTOSAR R4.1.1 against R4.0.3](#page-252-1) . . . . . . . 253 [D.4.1 Deleted SWS Items](#page-252-2) . . . . . . . . . . . . . . . . . . . . . . . 253 [D.4.2 Changed SWS Items](#page-252-3) . . . . . . . . . . . . . . . . . . . . . . 253 [D.4.3 Added SWS Items](#page-252-4) . . . . . . . . . . . . . . . . . . . . . . . . 253 [D.4.4 Added Constraints](#page-253-0) . . . . . . . . . . . . . . . . . . . . . . . . 254

[A.1 Alternative Approaches](#page-236-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 237 [A.1.1 Alternative Configuration Editor Approaches](#page-236-2) . . . . . . . . . 237 [A.1.1.1 Custom Editors \(Informative\)](#page-237-0) . . . . . . . . . . . . . 238 [A.1.1.2 Generic Tools \(Informative\)](#page-238-0) . . . . . . . . . . . . . . 239 [A.1.1.3 Tools Framework \(Informative\)](#page-239-0) . . . . . . . . . . . . 240 [A.1.2 Alternative Generation Approaches](#page-239-1) . . . . . . . . . . . . . . 240

[4.1 Deriving vendor specific module definitions from standardized module](#page-217-1)

[D.5 Change History between AUTOSAR R4.1.2 against R4.1.1](#page-253-1) . . . . . . . 254 [D.5.1 Deleted SWS Items](#page-253-2) . . . . . . . . . . . . . . . . . . . . . . . 254 [D.5.2 Changed SWS Items](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . 255 [D.5.3 Added SWS Items](#page-254-1) . . . . . . . . . . . . . . . . . . . . . . . . 255 [D.6 Change History between AUTOSAR R4.1.3 against R4.1.2](#page-254-2) . . . . . . . 255 [D.6.1 Deleted SWS Items](#page-254-3) . . . . . . . . . . . . . . . . . . . . . . . 255 [D.6.2 Changed SWS Items](#page-254-4) . . . . . . . . . . . . . . . . . . . . . . 255 [D.6.3 Added SWS Items](#page-255-0) . . . . . . . . . . . . . . . . . . . . . . . . 256 [D.6.4 Added Constraints](#page-255-1) . . . . . . . . . . . . . . . . . . . . . . . . 256 [D.7 Change History between AUTOSAR R4.2.1 against R4.1.3](#page-255-2) . . . . . . . 256 [D.7.1 Added Traceables in 4.2.1](#page-255-3) . . . . . . . . . . . . . . . . . . . . 256 [D.7.2 Changed Traceables in 4.2.1](#page-257-0) . . . . . . . . . . . . . . . . . . 258 [D.7.3 Deleted Traceables in 4.2.1](#page-257-1) . . . . . . . . . . . . . . . . . . . 258 [D.7.4 Added Constraints in 4.2.1](#page-258-0) . . . . . . . . . . . . . . . . . . . 259 [D.7.5 Changed Constraints in 4.2.1](#page-259-0) . . . . . . . . . . . . . . . . . . 260 [D.7.6 Deleted Constraints in 4.2.1](#page-259-1) . . . . . . . . . . . . . . . . . . 260 [D.8 Change History between AUTOSAR R4.2.2 against R4.2.1](#page-259-2) . . . . . . . 260 [D.8.1 Added Traceables in 4.2.2](#page-259-3) . . . . . . . . . . . . . . . . . . . . 260 [D.8.2 Changed Traceables in 4.2.2](#page-259-4) . . . . . . . . . . . . . . . . . . 260 [D.8.3 Deleted Traceables in 4.2.2](#page-260-0) . . . . . . . . . . . . . . . . . . . 261 [D.8.4 Added Constraints in 4.2.2](#page-260-1) . . . . . . . . . . . . . . . . . . . 261 [D.8.5 Changed Constraints in 4.2.2](#page-260-2) . . . . . . . . . . . . . . . . . . 261 [D.8.6 Deleted Constraints in 4.2.2](#page-260-3) . . . . . . . . . . . . . . . . . . 261 [D.9 Change History between AUTOSAR R4.3.0 against R4.2.2](#page-261-0) . . . . . . . 262 [D.9.1 Added Traceables in 4.3.0](#page-261-1) . . . . . . . . . . . . . . . . . . . . 262 [D.9.2 Changed Traceables in 4.3.0](#page-261-2) . . . . . . . . . . . . . . . . . . 262 [D.9.3 Deleted Traceables in 4.3.0](#page-261-3) . . . . . . . . . . . . . . . . . . . 262 [D.9.4 Added Constraints in 4.3.0](#page-261-4) . . . . . . . . . . . . . . . . . . . 262 [D.9.5 Changed Constraints in 4.3.0](#page-262-0) . . . . . . . . . . . . . . . . . . 263 [D.9.6 Deleted Constraints in 4.3.0](#page-262-1) . . . . . . . . . . . . . . . . . . 263 [D.10 Change History between AUTOSAR R4.3.0 against R4.3.1](#page-262-2) . . . . . . . 263 [D.10.1 Added Traceables in 4.3.1](#page-262-3) . . . . . . . . . . . . . . . . . . . . 263 [D.10.2 Changed Traceables in 4.3.1](#page-262-4) . . . . . . . . . . . . . . . . . . 263 [D.10.3 Deleted Traceables in 4.3.1](#page-262-5) . . . . . . . . . . . . . . . . . . . 263 [D.10.4 Added Constraints in 4.3.1](#page-262-6) . . . . . . . . . . . . . . . . . . . 263 [D.10.5 Changed Constraints in 4.3.1](#page-262-7) . . . . . . . . . . . . . . . . . . 263 [D.10.6 Deleted Constraints in 4.3.1](#page-263-0) . . . . . . . . . . . . . . . . . . 264

[E Mentioned Class Tables](#page-264-0) 265

[F Splitable Elements in the Scope of this Document](#page-290-0) 291

[G Variation Points in the Scope of this Document](#page-291-0) 292

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

12 of 292

**Bibliography**

<span id="page-12-0"></span>[1] Methodology

<span id="page-12-2"></span>[3] Glossary

<span id="page-12-1"></span>[2] System Template

AUTOSAR\_TR\_Methodology

AUTOSAR\_TR\_Glossary

<span id="page-12-3"></span>[4] Standardization Template

AUTOSAR\_TPS\_SystemTemplate

<span id="page-12-4"></span>[5] Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

<span id="page-12-5"></span>[6] Interoperability of AUTOSAR Tools

<span id="page-12-6"></span>[7] Generic Structure Template

<span id="page-12-7"></span>[8] XML Schema Production Rules

(ANSI/IEEE Std 854-1987)

<span id="page-12-12"></span>[13] Software Component Template

<span id="page-12-13"></span>[14] List of Basic Software Modules

<span id="page-12-14"></span>[15] Layered Software Architecture

AUTOSAR\_MMOD\_MetaModel

<span id="page-12-11"></span>[12] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

AUTOSAR\_TR\_BSWModuleList

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-12-10"></span>[11] Meta Model

13 of 292

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-12-15"></span>[16] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-12-8"></span>[9] Specification of ECU Configuration Parameters (XML) AUTOSAR\_MOD\_ECUConfigurationParameters

<span id="page-12-9"></span>[10] IEEE standard for radix-independent floating-point arithmetic

-

«input»

1

 «output» 1

VFB AUTOSAR Standard Package

1..\* «input»

Overall VFB System

 --

Develop Application Software

 

Delivered Atomic Software Components

1..\*

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

 «output» 1..\* Develop a VFB System Description

According to the AUTOSAR Methodology (see figure [1.1\)](#page-13-1) the configuration process is a major part of the ECU software integration that is represented by the activity Inter-

-

Develop an Abstract System Description

> Integrate Software for ECU

«input»

ECU Extract

Develop Sub-System

Abstract System Description

«input»

1..\*

«input»

0..\* «input»

1..\*

System Extract

 «output» 1..\*

«output»

1..\*

1 «input» «output»

0..\* «input»

«output»

0..\*

1 «input»

<span id="page-13-1"></span>ECU Software Delivered

**Figure 1.1: AUTOSAR Methodology Overview (from [\[1\]](#page-12-0))**

— AUTOSAR CONFIDENTIAL —

 «output» 1

<span id="page-13-0"></span>**1 Introduction**

grate Software for ECU.

BSW Standard Package

-

1

System Constraint Description

Develop System

0..1 «input»

0..1 «input»

«input» 0..1

«output»

Transformer Design Bundle

0..\*

«input»

Develop Basic Software

 «output» 1..\*

0..\* «input»

BSW Module Delivered Bundle

14 of 292

1..\*

The configuration process of an ECU starts with the splitting of the System Description into several descriptions, whereas each contains all information about one single ECU. In figure [1.1](#page-13-1) the artifact System Description is hidden in the activity Develop System. The creation of an Ecu Extract is described in detail in the System Tem-

The Ecu Extract and the BSW Module Delivered Bundle are the inputs for the ECU configuration step. This is also visible in figure [1.2](#page-14-0) where the ECU configuration is described by the activities Prepare ECU Configuration and Configure BSW

A detailed description about this activities is given in the AUTOSAR Methodology [\[1\]](#page-12-0),

ECU Configuration Values

1

«output»

<span id="page-14-0"></span>Configure BSW and RTE

**Figure 1.2: Ecu Configuration Overview (from [\[1\]](#page-12-0))**

Within the ECU Configuration process each single module of the AUTOSAR Architecture can be configured for the special needs of this ECU. Because of a quite complex AUTOSAR Architecture, modules and interdependencies between the modules, toolsupport is required: AUTOSAR ECU Configuration Editor(s). Some basic rules for such

The tool strategy and tooling details for the ECU Configuration are out of scope of this specification. Nevertheless tools need the knowledge about ECU Configuration Parameters and their constraints such as configuration class, value range, multiplicities etc. This description is the input for the tools. The description of configuration parameters is called ECU Configuration Parameter Definition and described in detail in this

To make sure, that all tools are using the same output-format within the configured values of the parameters, the ECU Configuration Value description is also part of this specification and described in detail later on (chapter [2.4\)](#page-107-0). The ECU Configuration Value description may be on one hand the input format for other configuration tools (within a tool-chain of several configuration editors) and on the other hand it is the basis

— AUTOSAR CONFIDENTIAL —

 «inoutput» 1

1

«input»

Generate BSW and RTE

plate specification [\[2\]](#page-12-1).

ECU Extract Prepare ECU

1 «input»

1..\* «input» Configuration

Ecu Configuration Editor(s) are described in chapter [4.3.](#page-232-0)

and RTE.

chapter 2.7.

BSW Module Delivered Bundle

specification (chapter [2.3\)](#page-26-0).

15 of 292

AUTOSAR CP Release 4.3.1

BSW Module Configuration Data Source Code

BSW Module Configuration Header File

«output»

«output»

«output»

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

1

1

1

RTE Source Code

of generators. The configured parameters are generated into ECU executables. This is the last step of the configuration process and again out of scope of this specification.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

16 of 292

This section describes abbreviations that are specific to the ECU Configuration Speci-

Following abbreviations are mentioned that are specifically used in this specification:

**Table 1.1: Abbreviations used in the scope of this Document**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ECU Configuration Value Description

fication and that are not part of the official AUTOSAR Glossary [\[3\]](#page-12-2).

ECUC ParamDef ECU Configuration Parameter Definition

<span id="page-16-0"></span>**1.1 Abbreviations**

*Abbreviation meaning*

ECUC Value descrip-

tion

17 of 292

ECUC ECU Configuration

ECUC Value ECU Configuration Value StMD Standardized Module Definition VSMD Vendor Specific Module Definition

<span id="page-17-0"></span>**1.2 Document Conventions**

AUTOSAR XML Schema.

*Class* **AUTOSAR**

*Base* ARObject

fileInfoCo mment

introductio

n

18 of 292

XML documents.

FileInfoComme

Documentation

nt

Block

tool.

Technical terms are typeset in mono spaced font, e.g. PortPrototype. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. PortPrototypes. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

*Note* Root element of an AUTOSAR description, also the root element in corresponding

adminData [AdminData](#page-265-0) 0..1 aggr This represents the administrative data of an

arPackage [ARPackage](#page-264-1) \* aggr This is the top level package in an AUTOSAR

Autosar file.

Point.shortLabel

and legal notes.

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

0..1 aggr This represents a possibility to provide a

model.

**Tags:** xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

structured comment in an AUTOSAR file.

Offset=-10; xml.typeElement=false

0..1 aggr This represents an introduction on the Autosar file.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.roleElement=true; xml.sequence

It is intended for example to rpresent disclaimers

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

vh.latestBindingTime=blueprintDerivationTime

text starting after the d character and terminated by the c character.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

behavior implemented in an instance of the meta-model (i.e. on M1 level).

*Attribute Type Mul. Kind Note*

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[4\]](#page-12-3)).

19 of 292

ventions of the standard.

Traceability ([\[4\]](#page-12-3)).

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

**Table 1.2: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_01001\]](#page-220-0) [\[TPS\\_ECUC\\_01011\]](#page-227-0) [\[TPS\\_ECUC\\_01013\]](#page-227-1) [\[TPS\\_ECUC\\_01014\]](#page-227-2) [\[TPS\\_ECUC\\_01015\]](#page-227-3) [\[TPS\\_ECUC\\_05002\]](#page-227-4) [\[TPS\\_ECUC\\_05003\]](#page-227-5) [\[TPS\\_ECUC\\_06007\]](#page-223-0)

[\[TPS\\_ECUC\\_02008\]](#page-45-3) [\[TPS\\_ECUC\\_02059\]](#page-32-1)

[\[TPS\\_ECUC\\_02065\]](#page-26-3) [\[TPS\\_ECUC\\_06087\]](#page-64-0)

[\[TPS\\_ECUC\\_02008\]](#page-45-3) [\[TPS\\_ECUC\\_02009\]](#page-46-0) [\[TPS\\_ECUC\\_03010\]](#page-125-0) [\[TPS\\_ECUC\\_03011\]](#page-119-0) [\[TPS\\_ECUC\\_03030\]](#page-131-0) [\[TPS\\_ECUC\\_06007\]](#page-223-0)

[\[TPS\\_ECUC\\_02008\]](#page-45-3) [\[TPS\\_ECUC\\_02009\]](#page-46-0)

[\[TPS\\_ECUC\\_02039\]](#page-74-1) [\[TPS\\_ECUC\\_03027\]](#page-132-0)

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02019\]](#page-51-0)

[\[TPS\\_ECUC\\_02016\]](#page-51-1)

[\[TPS\\_ECUC\\_02003\]](#page-26-2)

[\[TPS\\_ECUC\\_02016\]](#page-51-1)

[\[TPS\\_ECUC\\_02017\]](#page-51-2)

[\[TPS\\_ECUC\\_02018\]](#page-51-3)

[\[TPS\\_ECUC\\_02001\]](#page-23-0)

[\[TPS\\_ECUC\\_02000\]](#page-23-1)

[\[TPS\\_ECUC\\_02001\]](#page-23-0)

[\[TPS\\_ECUC\\_06007\]](#page-223-0)

[\[TPS\\_ECUC\\_02124\]](#page-236-3)

[\[TPS\\_ECUC\\_03033\]](#page-134-1)

[\[TPS\\_ECUC\\_02087\]](#page-242-0)

[\[TPS\\_ECUC\\_02124\]](#page-236-3)

<span id="page-19-0"></span>**1.3 Requirements Tracing**

<span id="page-19-15"></span>**[RS\_ECUC\_00002]** Support of vendor-specific

<span id="page-19-13"></span>**[RS\_ECUC\_00008]** Post-build time configuration of BSW

<span id="page-19-9"></span>**[RS\_ECUC\_00012]** One description mechanism

<span id="page-19-6"></span>**[RS\_ECUC\_00015]** Configuration of multiple

<span id="page-19-4"></span>**[RS\_ECUC\_00032]** ECU Configuration

<span id="page-19-10"></span>**[RS\_ECUC\_00046]** Support definition of

<span id="page-19-12"></span>**[RS\_ECUC\_00048]** Link time configuration of BSW

<span id="page-19-5"></span>**[RS\_ECUC\_00050]** Specify ECU Configuration

<span id="page-19-7"></span>**[RS\_ECUC\_00055]** Support standardization of

<span id="page-19-3"></span>**[RS\_ECUC\_00066]** Transformation of ECUC

<span id="page-19-8"></span>**[RS\_ECUC\_00070]** Support mandatory and

<span id="page-19-14"></span>**[RS\_ECUC\_00072]** Support for referencing from

<span id="page-19-18"></span>**[RS\_ECUC\_00074]** Support Sequential ECU

<span id="page-19-17"></span>**[RS\_ECUC\_00071]** Support for Generic

<span id="page-19-19"></span>**[RS\_ECUC\_00073]** Support Service

20 of 292

<span id="page-19-1"></span>**[RS\_ECUC\_00065]** Development according to the

<span id="page-19-11"></span>**[RS\_ECUC\_00047]** Pre-compile time

<span id="page-19-2"></span>**[RS\_ECUC\_00049]** ECU Configuration

classes

ments of these.

The following table references the requirements specified in [\[5\]](#page-12-4) and links to the fulfill-

**Requirement Description Satisfied by**

for different configuration

instances of BSW modules

Description shall be the root for the whole configuration information of an ECU

<span id="page-19-16"></span>**[RS\_ECUC\_00043]** Duplication free description [\[TPS\\_ECUC\\_02124\]](#page-236-3)

configuration class

configuration of BSW

description shall be tool

Parameter Definition

Template document

Production Rules

optional containers

Configuration Editor

dependent containers

SW Components

Configuration

Configuration of AUTOSAR

— AUTOSAR CONFIDENTIAL —

model according to the AUTOSAR XML Schema

mandatory and optional configuration parameters

AUTOSAR Generic Structure

process-able

ECU Configuration Parameters

[\[TPS\\_ECUC\\_02119\]](#page-108-1) [\[TPS\\_ECUC\\_02120\]](#page-120-0)

[\[TPS\\_ECUC\\_02110\]](#page-46-1) [\[TPS\\_ECUC\\_06009\]](#page-228-0) [\[TPS\\_ECUC\\_06010\]](#page-228-1) [\[TPS\\_ECUC\\_06013\]](#page-228-2)

[\[TPS\\_ECUC\\_02111\]](#page-60-1) [\[TPS\\_ECUC\\_02112\]](#page-66-1) [\[TPS\\_ECUC\\_02114\]](#page-61-1) [\[TPS\\_ECUC\\_02115\]](#page-64-1)

[\[TPS\\_ECUC\\_02116\]](#page-61-2) [\[TPS\\_ECUC\\_02117\]](#page-64-2)

[\[TPS\\_ECUC\\_06001\]](#page-220-1) [\[TPS\\_ECUC\\_08011\]](#page-143-1)

[\[TPS\\_ECUC\\_02009\]](#page-46-0) [\[TPS\\_ECUC\\_06007\]](#page-223-0)

[\[TPS\\_ECUC\\_02027\]](#page-61-3) [\[TPS\\_ECUC\\_02028\]](#page-63-1)

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06014\]](#page-242-1)

[\[TPS\\_ECUC\\_02141\]](#page-108-2)

[\[TPS\\_ECUC\\_06016\]](#page-45-4)

[\[TPS\\_ECUC\\_06038\]](#page-220-2)

[\[TPS\\_ECUC\\_02006\]](#page-36-1)

[\[TPS\\_ECUC\\_02039\]](#page-74-1)

[\[TPS\\_ECUC\\_02016\]](#page-51-1)

<span id="page-20-17"></span>**[RS\_ECUC\_00076]** Support the configuration of

<span id="page-20-13"></span>**[RS\_ECUC\_00078]** Variable existence of

<span id="page-20-3"></span>**[RS\_ECUC\_00082]** Variable lower and upper

definition

definition

<span id="page-20-8"></span>**[RS\_ECUC\_00083]** Variable default value in ECU

<span id="page-20-10"></span>**[RS\_ECUC\_00084]** Variable min and max ranges

<span id="page-20-15"></span>**[RS\_ECUC\_00086]** The TPS\_ECUConfiguration

symbols.

<span id="page-20-16"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-20-4"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-20-0"></span>**[SRS\_BSW\_00388]** Containers shall be used to

<span id="page-20-9"></span>**[SRS\_BSW\_00393]** Parameters shall have a range

<span id="page-20-11"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-20-5"></span>**[SRS\_BSW\_00396]** The Basic Software Module

21 of 292

dependencies

which AUTOSAR Services are available on a specific ECU

<span id="page-20-14"></span>**[RS\_ECUC\_00080]** Variable value [\[TPS\\_ECUC\\_02142\]](#page-129-0)

<span id="page-20-12"></span>**[RS\_ECUC\_00079]** Variable existence of value [\[TPS\\_ECUC\\_02121\]](#page-120-1) [\[TPS\\_ECUC\\_02122\]](#page-120-2)

container on value side

multiplicity in ECU Configuration Parameter

Configuration Parameter

in ECU Configuration Parameter definition

shall provide naming conventions for public

Modules shall provide configuration rules and constraints to enable plausibility checks

be configurable at pre-compile-time

group configuration

for the same object

Basic-SW component that is not required in the ECU shall

<span id="page-20-6"></span>**[SRS\_BSW\_00387]** No description [\[TPS\\_ECUC\\_02016\]](#page-51-1)

<span id="page-20-1"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[TPS\\_ECUC\\_02043\]](#page-38-0)

<span id="page-20-7"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[TPS\\_ECUC\\_02014\]](#page-57-1)

specifications shall list all configuration parameter

specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

<span id="page-20-2"></span>**[SRS\_BSW\_00391]** No description [\[TPS\\_ECUC\\_02014\]](#page-57-1) [\[TPS\\_ECUC\\_02043\]](#page-38-0)

— AUTOSAR CONFIDENTIAL —

parameters that are defined

[\[TPS\\_ECUC\\_02017\]](#page-51-2)

[\[TPS\\_ECUC\\_02018\]](#page-51-3)

[\[TPS\\_ECUC\\_04005\]](#page-232-1)

<span id="page-21-0"></span>**[SRS\_BSW\_00397]** The configuration parameters

<span id="page-21-1"></span>**[SRS\_BSW\_00398]** The link-time configuration is

<span id="page-21-2"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be

22 of 292

code

in pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling

located in a separate segment and shall be loaded after the

**Table 1.3: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

and before linking

<span id="page-22-0"></span>**2 Configuration Metamodel**

• ECU Configuration Parameter Definition

<span id="page-22-2"></span>**2.2 ECU Configuration Template Structure**

relationship between the two file types is shown in figure [2.1.](#page-23-2)

.

• ECU Configuration Values

AUTOSAR exchange formats are specified using a metamodel based approach (see also *Specification of Interoperability of Authoring Tools* [\[6\]](#page-12-5)). The metamodel for the configuration of ECU artifacts uses an universal description language so that it is possible to specify different kinds of configuration aspects. This is important as it is possible to describe AUTOSAR-standardized and vendor-specific ECU Configuration Parameters with the same set of language elements. This eases the development of tools and introduces the possibility to standardize vendor-specific ECU Configuration Parameters

In general the configuration language uses containers and actual parameters. Containers are used to group corresponding parameters. Parameters hold the relevant values that configure the specific parts of an ECU. Due to the flexibility that has to be achieved by the configuration language the configuration description is divided into two parts:

A detailed description of these two parts and their relationships is presented in the

In this section the relationships between the different AUTOSAR templates involved in the ECU Configuration are introduced. A template is defining the structure and possible content of an actual description. The concept is open to be implemented in several possible ways, in AUTOSAR XML files have been chosen to be used for the exchange formats. If XML files are used there is no conceptual limit in the number of files making up the description. All the contributing files are virtually merged to build

The goal of the ECU Configuration Value Template is to specify an exchange format for the ECU Configuration Values of one ECU. The actual output of ECU Configuration editors is stored in the ECU Configuration Value description, which might be one or several XML files. But the ECU Configuration editors need to know how the content of an ECU Configuration Values should be structured (which parameters are available in which container) and what kind of restrictions are to be respected (e.g. the ECU Configuration Parameter is an integer value in the range between 0 and 255). This is specified in the ECU Configuration Parameter Definition which is also an XML file. The

<span id="page-22-3"></span><sup>1</sup>The rules are defined in the Specification of Interoperability of Authoring Tools document [\[6\]](#page-12-5).

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-22-1"></span>**2.1 Introduction**

at a later point in time.

following sections.

the actual description[1](#page-22-3)

23 of 292

<span id="page-23-2"></span>**Figure 2.1: Parameter Definition and ECU Configuration Value files**

For the ECU Configuration editors there are basically two possible approaches how to implement these definitions. Either the ECU Configuration Parameter Definition is read and interpreted directly from the XML file or the defined structures are hard-coded into

For the development of the ECU Configuration Parameter Definition and the ECU Configuration Value description a model-based approach has been chosen which already

The main approach is to use a subset of UML to graphically model the desired entities and their relationships. Then, in a generation step, the actual XML formats are

**[TPS\_ECUC\_02000] Modeling of ECU Configuration Value and ECU Configuration Parameter Definition metamodels** d The modeling of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels is done according to

Please note that the Generic Structure Template [\[7\]](#page-12-6) contains some fundamental infras-

<span id="page-23-0"></span>**[TPS\_ECUC\_02001] Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions** d The transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions is done according to the XML Schema Pro-

Because of these transformation rules there is a given discrepancy between the UML model and the generated XML-Schema names. This also affects this document. The major descriptions will be based on the UML model notations (figures and tables), although the corresponding XML notation might be given for reference purposes.

<span id="page-23-3"></span><sup>2</sup>The advantage of using the interpreter is that changes on the ECU Configuration Parameter Definition are directly available in the tool. But the hard-coded approach allows for more custom user support

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tructure meta-classes and common patterns and provides details about:

has been used during the development of other AUTOSAR template formats.

the tool[2](#page-23-3)

.

<span id="page-23-1"></span>automatically generated out of the model.

• Autosar Top level structure,

• Variant Handling

• Documentation

in the tool

24 of 292

the Generic Structure Template [\[7\]](#page-12-6). c*[\(RS\\_ECUC\\_00065\)](#page-19-1)*

• Commonly used metaclasses and primitives

duction Rules [\[8\]](#page-12-7). c*[\(RS\\_ECUC\\_00049,](#page-19-2) [RS\\_ECUC\\_00066\)](#page-19-3)*

In this section the application of the modeling approach for the ECU Configuration is

AUTOSAR uses the UML metamodel (M2-level) to describe the classes and objects that may be used in an AUTOSAR-compliant system. These metamodel elements may be used in an application model (M1-level) to describe the content of a real vehicle. ECU Configuration is a part of the AUTOSAR standard so the elements of ECU Configuration Description must be described in the UML metamodel at M2-level. The (M2) metamodel has therefore been populated with UML descriptions from which ECU

With M2 definitions in place, it is possible to create AUTOSAR-conforming models of real application ECU Configuration Parameters (an ECU Configuration Parameter Definition Model) at M1-level. Certain aspects of real application configurations are already defined: BSW Modules have standard interfaces and configuration requirements. These 'real' configuration parameters have therefore already been modeled at M1-level for each defined BSW Module. These are described in detail in the SWS

XML has been chosen as the technology that will be used by AUTOSAR-compliant tools in order to define and share information during an AUTOSAR-compliant system development. It must therefore be possible to transform the UML Configuration Parameter Definition Model (M1-level) into an XML Configuration Parameter Definition so that it may be used by ECU Configuration tools. This is the way that the tool gets a definition of exactly which ECU Configuration Parameters are available and how they may be configured. The XML Schema Production Rules [\[8\]](#page-12-7) describes how the UML metamodel (M2-level) may be transformed into a schema that describes the format of

This same formalization is also true for the ECU Configuration Parameter Definition Metamodel elements on M2-level: the XML Schema Production Rules dictate how ECU Configuration Parameter Definition elements will generate a schema to hold ECU Configuration Parameter Model (M1-level) elements in an XML ECU Configuration Pa-

ECU Configuration editors allow a system designer to set ECU Configuration Parameter Values for their particular application. The actual values are then stored in an ECU Configuration Value description that conforms to the template described in the UML.

An ECU Configuration Value description is an XML file that conforms to an AUTOSAR schema called an ECU Configuration Value Template. The template in turn is an AUTOSAR standard defined by placing ECU Configuration Value Template elements into the UML Meta-Model (M2-level) such that the schema (the ECU Configuration

There are three different parts involved in the development of the ECU Configuration: UML models, Schema and XML content files. The overview is shown in figure [2.2.](#page-25-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

rameter Definition, that can then be interpreted by ECU Configuration tools.

Value Template) can be generated (using the Formalization Guide rules).

described.

documents.

25 of 292

XML to contain model elements.

Configuration Parameter models may be built.

<span id="page-25-0"></span>**Figure 2.2: Relationship between UML models and XML files**

The following section describes one way to define ECU Configuration Parameter definitions. Other ways of defining and maintaining of ECU Configuration Parameter defi-

The ECU Configuration Parameter Definition Model is used to specify the ECU Configuration Parameter Definition. This is done using object diagrams (this is the M1 level of metamodeling) with special semantics defined in section [2.3.](#page-26-0) What kind of UML elements are allowed in the ECU Configuration Parameter Definition Model is defined in the ECU Configuration Parameter Definition Metamodel which is conforming to the Generic Structure Template [\[7\]](#page-12-6). The definition is done using UML class diagrams

and the generated ECU Configuration Parameter Definition XML file has to conform to this schema. Vendor-specific ECU Configuration Parameter Definitions need to con-

The ECU Configuration Value XML file needs to conform to the ECU Configuration Value Template schema which itself is generated out of the ECU Configuration Value

In the next section the ECU Configuration Parameter Definition Metamodel and its application toward the ECU Configuration Parameter Definition Model is described.

In the following figures and tables the names from the UML model are shown. In the generated XML-Schema the names may differ based on the XML Schema Production Rules [\[8\]](#page-12-7). For instance, the attribute shortName will become SHORT-NAME in the

<span id="page-25-1"></span><sup>3</sup>Whether a DTD or an XML-Schema is used is not relevant for this explanation and is left to the

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Out of the ECU Configuration Parameter Definition Metamodel a schema [3](#page-25-1)

nitions are also possible.

form to this schema as well.

formalization strategy defined in [\[8\]](#page-12-7).

XML-Schema.

26 of 292

(which is done on M2 level of metamodeling).

Metamodel specified in UML class diagrams as well.

AUTOSAR CP Release 4.3.1

is generated

<span id="page-26-0"></span>**2.3 ECU Configuration Parameter Definition Metamodel**

<span id="page-26-1"></span>**2.3.1 ECU Configuration Parameter Definition top-level structure**

EcucModuleDef

<span id="page-26-5"></span>+ supportedConfigVariant :EcucConfigurationVariantEnum [0..\*]

**Figure 2.3: ECU Configuration Parameter Definition top-level structure**

<span id="page-26-6"></span>**[TPS\_ECUC\_02002] Generic structure of all AUTOSAR templates** d The generic structure of all AUTOSAR templates is described in detail in the AUTOSAR Generic

<span id="page-26-7"></span>**[TPS\_ECUC\_02130] Standardized Module Definition package structure** d The Standardized Module Definition (StMD) as delivered by AUTOSAR [\[9\]](#page-12-8) shall be pro-

**[TPS\_ECUC\_06070] Sorting of Ecu Configuration Parameter Definitions** d Ecu

<span id="page-26-2"></span>**[TPS\_ECUC\_02003] [EcucDefinitionCollection](#page-27-1) class** d First ECU Configuration specific class is the [EcucDefinitionCollection](#page-27-1) which inherits from [ARElement](#page-264-2). Through this inheritance the [EcucDefinitionCollection](#page-27-1) can be part of an AUTOSAR [ARPackage](#page-264-1) and thus part of an AUTOSAR description. c

<span id="page-26-4"></span><sup>4</sup>A Software Module might be Basic Software, RTE, Application Software Component or Complex Driver; see AUTOSAR Glossary [\[3\]](#page-12-2). The approach of Ecu configuration may be applied to nonstandardized AUTOSAR Software modules (Application Software Component or Complex Driver) using

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+ apiServicePrefix :CIdentifier [0..1] + postBuildVariantSupport :Boolean [0..1]

<span id="page-26-8"></span>vided inside the package structure */AUTOSAR/EcucDefs/*. c*()*

Configuration Parameter Definitions shall be sorted alphabetically. c*()*

structure please refer to chapter [2.4.1.](#page-107-1)

+module 1..\*

PackageableElement ARElement

«atpUriDef» +refinedModuleDef 0..1

AtpBlueprint AtpBlueprintable EcucDefinitionCollection

Structure Template [\[7\]](#page-12-6). c*()*

<span id="page-26-3"></span>*[\(RS\\_ECUC\\_00032\)](#page-19-4)*

27 of 292

the Vendor Specific Module Definition.

The two major building blocks for the specification of ECU Configuration Parameter Definitions are containers and parameters/references. With the ability to establish relationships between containers and parameters and the means to specify references, the definition of parameters has enough power for the needs of the ECU Configuration.

The definition of each Software Module's[4](#page-26-4) configuration has at the top level the structure shown in figure [2.3.](#page-26-5) For an overview of the complete ECU Configuration top level

> AtpBlueprint AtpBlueprintable EcucDefinitionElement

+container 1..\* «atpSplitable»

AUTOSAR CP Release 4.3.1

EcucDefinitionElement

EcucContainerDef + postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

**[TPS\_ECUC\_02065] [EcucModuleDef](#page-33-0) class** d The ECU Configuration Parameter Definition of one module is called [EcucModuleDef](#page-33-0) and inherits from [ARElement](#page-264-2). c

[ARElement](#page-264-2) itself inherits from [PackageableElement](#page-281-0), [Identifiable](#page-275-0) and [Re](#page-284-0)[ferrable](#page-284-0) which has two consequences: First, each [Referrable](#page-284-0) has to have a machine readable [shortName](#page-285-0). Second, the [Identifiable](#page-275-0) introduces the concept of a namespace for the contained [Identifiable](#page-275-0) objects, so those objects need to have unique [shortName](#page-285-0)s in the scope of that namespace. For additional information about the consequences of being a [Referrable](#page-284-0) and [Identifiable](#page-275-0) and the additional

**[TPS\_ECUC\_02004] [EcucDefinitionCollection](#page-27-1) collects all references to individual module configuration definitions** d The use-case of the [EcucDefini](#page-27-1)[tionCollection](#page-27-1) class is to collect all references to individual module configuration definitions of the AUTOSAR ECU Configuration. Therefore the [EcucDefinition-](#page-27-1)[Collection](#page-27-1) specifies a reference relationship to the definition of several Software

Please note that it is allowed to have several [EcucDefinitionCollection](#page-27-1)s to collect the [EcucModuleDef](#page-33-0)s based on various criteria e.g. modules from different ven-

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within

[Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [PackageableElement,](#page-281-0) [Referrable](#page-284-0)

<span id="page-27-2"></span>module [EcucModuleDef](#page-33-0) 1..\* ref References to the module definitions of individual

**Table 2.1: EcucDefinitionCollection**

[AdminData](#page-265-0) is an attribute of [Identifiable](#page-275-0) [\[7\]](#page-12-6) and can be used to set administrative information for an element (e.g. version information). Such administrative information can be set for the whole ECU Configuration Parameter Definition XML file and for each

**[TPS\_ECUC\_06004] [AdminData](#page-265-0) field in ECU Configuration Parameter Definition XML file** d An [AdminData](#page-265-0) field is required at the beginning of every ECU Configuration Parameter Definition XML file (regardless whether it is the StMD or the VSMD file) to

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

software modules.

**Tags:** atp.recommendedPackage=EcucDefinitionCollections *Base* [ARElement,](#page-264-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

attributes please refer to the AUTOSAR Generic Structure Template [\[7\]](#page-12-6).

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-27-1"></span>the AUTOSAR templates structure.

allow the setting of [AdminData](#page-265-0) for the whole XML File. c*()*

*Attribute Type Mul. Kind Note*

*[\(RS\\_ECUC\\_00050\)](#page-19-5)*

dors.

Modules in the [module](#page-27-2) attribute. c*()*

*Class* **EcucDefinitionCollection**

<span id="page-27-0"></span>**2.3.1.1 Usage of the Admin Data**

<span id="page-27-3"></span>module definition.

28 of 292

Example [2.1](#page-28-0) shows how [AdminData](#page-265-0) can be used for the whole ECU Configuration Parameter Definition file. For the files provided by AUTOSAR the [AdminData](#page-265-0) shall be filled out with the AUTOSAR release information (Release and Revision number). For the files provided by Vendor the [AdminData](#page-265-0) shall be filled out with the Vendor release

**<REVISION-LABEL>**optional\_file\_revision**</REVISION-LABEL>**

**[TPS\_ECUC\_06005] Usage of [AdminData](#page-265-0) on [EcucModuleDef](#page-33-0) is mandatory** d For each module definition, the revision of the StMD shall be provided. For the VSMD the AUTOSAR release version and the vendor's own version information shall be provided.

<span id="page-28-2"></span>**[TPS\_ECUC\_08053] AUTOSAR release version in VSMD** d In the VSMD the

• [DocRevision](#page-271-0).[revisionLabel](#page-271-1) shall be set to the AUTOSAR release number.

Example [2.2](#page-28-1) shows that there are possibilities to specify several elements for the [Ad](#page-265-0)[minData](#page-265-0). The initial one would be provided by AUTOSAR, the additional one is the

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

**<ISSUED-BY>**AUTOSAR\_or\_VendorShortName**</ISSUED-BY>**

The usage of [AdminData](#page-265-0) on [EcucModuleDef](#page-33-0) is mandatory. c*()*

AUTOSAR release version shall be provided in following format:

• [DocRevision](#page-271-0).[issuedBy](#page-271-2) shall be set to AUTOSAR.

<span id="page-28-1"></span>vendor's information which is based on the AUTOSAR one.

**<REVISION-LABEL>**4.2.1**</REVISION-LABEL>**

**<REVISION-LABEL>**15.3.0**</REVISION-LABEL>**

**<REVISION-LABEL-P-1>**2.1.1**</REVISION-LABEL-P-1>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<ISSUED-BY>**AUTOSAR**</ISSUED-BY>**

**<DATE>**2014-10-31**</DATE>**

**<!--predecessor -->**

**<DATE>**optional\_file\_date**</DATE>**

<span id="page-28-0"></span>information.

**Example 2.1 <ADMIN-DATA>**

**</ADMIN-DATA>**

c*()*

**Example 2.2**

**<DESC>**

**</DESC> <ADMIN-DATA>**

29 of 292

**<ECUC-MODULE-DEF>**

**<DOC-REVISIONS> <DOC-REVISION>**

> **</DOC-REVISION> <DOC-REVISION>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<DOC-REVISIONS> <DOC-REVISION>**

**</DOC-REVISION> </DOC-REVISIONS>**

**<ISSUED-BY>**VendorX**</ISSUED-BY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</DOC-REVISION> </DOC-REVISIONS>**

<span id="page-29-0"></span>**2.3.1.2 Life Cycle definition**

**</ADMIN-DATA>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

Template [\[4\]](#page-12-3).

<span id="page-29-1"></span>**Example 2.3**

• atp.Status

**<LIFE-CYCLE-INFO-SET>**

**LC-STATE-REF> <DEFAULT-PERIOD-BEGIN>**

**</DEFAULT-PERIOD-BEGIN> <LIFE-CYCLE-INFOS> <LIFE-CYCLE-INFO>**

**OBJECT-REF>**

**-STATE-REF> <PERIOD-BEGIN>**

**</PERIOD-BEGIN>**

**<REMARK> <P>**

30 of 292

• atp.StatusComment

• atp.StatusRevisionBegin

**<DATE>**2007-06-21T09:30:00+01:00**</DATE>**

the following tagged value pairs can be used (see example [2.3\)](#page-29-1):

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<L-1 L=**"EN"**>**obsolete since R4.1.1**</L-1>**

AUTOSAR provides support for life cycle handling, defined in the Generic Structure Template [\[7\]](#page-12-6). A standardized usage of this approach is defined in the Standardization

For the definition of ECU Configuration Parameters there is support in the MetaModel to annotate the life cycle state of each [EcucDefinitionElement](#page-46-2). For the annotation

**<DEFAULT-LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GeneralDefinitions /LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/valid**</DEFAULT-**

**<LC-OBJECT-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/EcuC/ EcucConfigSet/EcucPduCollection/Pdu/SysTPduToFrameMappingRef**</LC-**

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/obsolete**</LC**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GeneralDefinitions/

— AUTOSAR CONFIDENTIAL —

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates**</USED-LIFE-CYCLE**

AUTOSAR provides support for integrated and well-structured documentation. More details about the AUTOSAR Documentation Support concept can be found in the

• a single paragraph can be inserted in any [Identifiable](#page-275-0) element using the

• a documentation block is available in any [Identifiable](#page-275-0) element as [intro](#page-276-0)[duction](#page-276-0). This type of documentation is typically used to capture a short intro-

• a standalone documentation structured into multiple chapters is also offered in AUTOSAR. It is provided as [Documentation](#page-272-0) which is an [ARElement](#page-264-2) of its own

With the introduction of this concept the container and parameter notes in the ECU Configuration Parameter Definition XML file are split into a [desc](#page-275-1) and an [introduc](#page-276-0)[tion](#page-276-0) field. The [desc](#page-275-1) field contains a brief description about the element and the [introduction](#page-276-0) field contains the documentation about how the element is built and

In the ECU Configuration Parameter Definition XML file of the current AUTOSAR Release the proper usage of the [desc](#page-275-1) and the [introduction](#page-276-0) fields is not guaranteed. Therefore the content of the [desc](#page-275-1) and [introduction](#page-276-0) shall be read as one cohesive

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

duction about the role of an element or respectively how it is built.

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToFrameTriggeringRef**</USE-INSTEAD-REF>**

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToPduTriggeringRef**</USE-INSTEAD-REF>**

DEFINITION-GROUP"**>**/AUTOSAR/GeneralDefinitions/

The documentation can be specified within in the following levels:

rights allowing for a reference to the documents context.

**<USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF DEST=**"LIFE-CYCLE-STATE-

**</P> </REMARK>**

**<USE-INSTEAD-REFS>**

**</USE-INSTEAD-REFS> </LIFE-CYCLE-INFO> </LIFE-CYCLE-INFOS>**

<span id="page-30-0"></span>**2.3.1.3 Documentation Support**

**</LIFE-CYCLE-INFO-SET>**

[desc](#page-275-1) element.

used.

note.

31 of 292

**-STATE-DEFINITION-GROUP-REF>**

AUTOSAR Generic Structure Template [\[7\]](#page-12-6).

<span id="page-31-0"></span>Example [2.4](#page-31-0) shows the split of the [desc](#page-275-1) and [introduction](#page-276-0).

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

<span id="page-31-1"></span>refer to the AUTOSAR Generic Structure Template [\[7\]](#page-12-6).

**<SHORT-NAME>**AUTOSAR\_Adc**</SHORT-NAME>**

**<SHORT-NAME>**Introduction**</SHORT-NAME>**

**<L-2 L=**"EN"**>**This container contains the Driver configuration ( parameters) depending on grouping of channels**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

Example [2.5](#page-31-1) shows the usage of the [Documentation](#page-272-0) element to describe elements like chapters, lists, tables and figures. For details on this description means please

**<IDENTIFIABLE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Adc**</**

**<P><L-1 L=**"EN"**>**The ADC module initializes and controls the internal Analogue Digital Converter Unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source for a conversion.**</L-1></P>**

**<P><L-1 L=**"EN"**>**The consistency of the group channel results can be

**<P><L-1 L=**"EN"**>**Using group notification mechanism**</L-1></P>**

— AUTOSAR CONFIDENTIAL —

obtained with the following methods on the application side:**</L-1>**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<L-1 L=**"EN"**>**This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They must be added in the Vendor Specific Module Definition.**</**

**Example 2.4**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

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

**L-1>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**Adc\_AddInfo**</SHORT-NAME>**

**<DOCUMENTATION-CONTEXT>**

**<DOCUMENTATION-CONTENT>**

**</P> <LIST> <ITEM>**

32 of 292

**IDENTIFIABLE-REF> </DOCUMENTATION-CONTEXT>**

**</INTRODUCTION>**

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**AdcHwUnit**</SHORT-NAME>**

**<P><L-1 L=**"EN"**>**Polling via API function Adc\_GetGroupStatus**</L-1><**

**<P><L-1 L=**"EN"**>**column1**</L-1></P>**

**<P><L-1 L=**"EN"**>**column2**</L-1></P>**

**<P><L-1 L=**"EN"**>**element11**</L-1></P>**

**<P><L-1 L=**"EN"**>**element12**</L-1></P>**

**<P><L-1 L=**"EN"**>**element21**</L-1></P>**

**<P><L-1 L=**"EN"**>**element22**</L-1></P>**

**[TPS\_ECUC\_02005] [EcucModuleDef](#page-33-0) class** d The class [EcucModuleDef](#page-33-0) is defin-

[ARElement](#page-264-2), so each individual [EcucModuleDef](#page-33-0) needs to have a unique name within

<span id="page-32-2"></span><sup>5</sup>A Software Module is not restricted to the BSW Modules but also includes the RTE, Application

— AUTOSAR CONFIDENTIAL —

**</ITEM> <ITEM>**

**</ITEM> </LIST> <TABLE>**

**/P>**

**<THEAD> <ROW>**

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

<span id="page-32-0"></span>**2.3.2 ECU Configuration Module Definition**

Software Components and generic ECU Configuration.

ing the ECU Configuration Parameters of one Software Module[5](#page-32-2)

**</ROW> <ROW>**

**</ROW> </TBODY> </TGROUP> </TABLE> </CHAPTER>**

**</DOCUMENTATION-CONTENT>**

<span id="page-32-1"></span>its enclosing [ARPackage](#page-264-1). c*()*

**</DOCUMENTATION>**

33 of 292

**</ROW> </THEAD> <TBODY> <ROW>**

AUTOSAR CP Release 4.3.1

. It is inheriting form

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**[TPS\_ECUC\_02059] Number of instances of a BSW module in the ECU Configuration Value description** d The [EcucModuleDef](#page-33-0) is using the [EcucDefi](#page-46-2)[nitionElement](#page-46-2) attributes to specify how many instances of that specific module are allowed in the ECU Configuration Value description (see section [2.3.4.2\)](#page-45-2). c

*Note* Used as the top-level element for configuration definition for Software Modules,

*Base* [ARElement,](#page-264-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpDefinition, Collectable

Element, [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Packageable](#page-281-0)

apiServicePrefix.

described with this attribute.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

Boolean 0..1 attr Indicates if a module supports different post-build

[EcucModuleDef](#page-33-0) 0..1 ref Optional reference from the Vendor Specific

**Table 2.2: EcucModuleDef**

— AUTOSAR CONFIDENTIAL —

FALSE means no.

has the category

1..\* aggr Aggregates the top-level container definitions of this specific module definition.

variants (previously known as post-build

selectable configuration sets). TRUE means yes,

Module Definition to the Standardized Module Definition it refines. In case this EcucModuleDef

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION

supported by this software module. This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucModuleDef has the category

this reference is mandatory.

\* attr Specifies which ConfigurationVariants are

then this attribute is mandatory.

**Stereotypes:** atpUriDef

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is

[CIdentifier](#page-268-0) 0..1 attr For CDD modules this attribute holds the

<span id="page-33-0"></span>including BSW and RTE as well as ECU Infrastructure.

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[\(RS\\_ECUC\\_00015\)](#page-19-6)*

<span id="page-33-5"></span>apiService Prefix

<span id="page-33-2"></span>postBuildV ariantSupp

<span id="page-33-3"></span>refinedMod uleDef

<span id="page-33-4"></span>supported ConfigVari [EcucConfigurati](#page-54-0) [onVariantEnum](#page-54-0)

ant

34 of 292

ort

*Class* **EcucModuleDef**

<span id="page-33-1"></span>container [EcucContainerD](#page-37-0) [ef](#page-37-0)

[Element,](#page-281-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

**[TPS\_ECUC\_02094] [EcucModuleDef](#page-33-0) is able to aggregate container definitions** d The [EcucModuleDef](#page-33-0) aggregates container definitions ([EcucModuleDef](#page-33-0)) with the role name [container](#page-33-1) which may hold other container definitions, parameter defini-

<span id="page-34-5"></span>**[TPS\_ECUC\_08012] Module support for post-build variants** d The [postBuild-](#page-33-2)[VariantSupport](#page-33-2) attribute of the [EcucModuleDef](#page-33-0) specifies if this [EcucModuleDef](#page-33-0)

<span id="page-34-6"></span>**[constr\_5507] Value of [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1) if [postBuildVariantSupport](#page-33-2) is set to false** d If [postBuildVariantSupport](#page-33-2) is set to false, every [EcucContainerDef](#page-37-0) in this [EcucModuleDef](#page-33-0) with [upperMul](#page-47-0)[tiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1) shall have its [postBuildVariant-](#page-37-1)

<span id="page-34-7"></span>**[constr\_5509] Value of [postBuildVariantMultiplicity](#page-49-0) if [postBuildVari](#page-33-2)[antSupport](#page-33-2) is set to false** d If [postBuildVariantSupport](#page-33-2) is set to false, every [EcucCommonAttributes](#page-49-1) in this [EcucModuleDef](#page-33-0) with [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1) shall have its [postBuildVariantMultiplic-](#page-49-0)

<span id="page-34-8"></span>**[constr\_5510] Value of [postBuildVariantValue](#page-49-2) if [postBuildVariantSup](#page-33-2)[port](#page-33-2) is set to false** d If [postBuildVariantSupport](#page-33-2) is set to false, every [Ecuc-](#page-49-1)[CommonAttributes](#page-49-1) in this [EcucModuleDef](#page-33-0) shall have its [postBuildVariant-](#page-49-2)

<span id="page-34-1"></span>**[TPS\_ECUC\_02095] VSMD refines the StMD** d The reference [re](#page-33-3)[finedModuleDef](#page-33-3) from an [EcucModuleDef](#page-33-0) with the [category](#page-275-2) *VEN-DOR\_SPECIFIC\_MODULE\_DEFINITION* to an [EcucModuleDef](#page-33-0) with the [category](#page-275-2) *STANDARDIZED\_MODULE\_DEFINITION* specifies that the source [EcucModuleDef](#page-33-0) is the *Vendor Specific Module Definition* which refines the referenced Standardized

<span id="page-34-3"></span>**[TPS\_ECUC\_06076] Use cases where the reference [refinedModuleDef](#page-33-3) is mandatory** d The [refinedModuleDef](#page-33-3) reference is mandatory if the [Ecuc-](#page-33-0)[ModuleDef](#page-33-0) with the [category](#page-275-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* actually refines the [EcucModuleDef](#page-33-0) with the [category](#page-275-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of Com

<span id="page-34-4"></span>**[TPS\_ECUC\_06077] Use cases where the reference [refinedModuleDef](#page-33-3) is optional** d The [refinedModuleDef](#page-33-3) reference is not necessary if the [Ecuc-](#page-33-0)[ModuleDef](#page-33-0) with the [category](#page-275-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* does not actually refines any [EcucModuleDef](#page-33-0)s with the [category](#page-275-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of CDD which

<span id="page-34-0"></span><sup>6</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

BSW module refines Standardized Module Definition of Com BSW module). c*()*

<span id="page-34-2"></span>does not contribute to the ComStack configuration). c*()*

supports different variants bound at post-build time (post-build variants)[6](#page-34-0)

tions and reference definitions. c*()*

[Multiplicity](#page-37-1) attribute set to false. c*()*

yes, false means no. c*()*

[ity](#page-49-0) attribute set to false. c*()*

[Value](#page-49-2) attribute set to false. c*()*

[EcucModuleDef](#page-33-0). c*()*

35 of 292

AUTOSAR CP Release 4.3.1

. true means

**[TPS\_ECUC\_06044] [refinedModuleDef](#page-33-3) reference in the StMD** d The reference [refinedModuleDef](#page-33-3) from an [EcucModuleDef](#page-33-0) with the category *STANDARD-*

<span id="page-35-2"></span>**[TPS\_ECUC\_06043] [EcucModuleDef](#page-33-0) categories** d The [category](#page-275-2) attribute shall be used to clearly distinguish between the different roles of the [EcucModuleDef](#page-33-0) class. c

**Table 2.3: [EcucModuleDef](#page-33-0) class categories**

<span id="page-35-3"></span>**[constr\_3022] [EcucModuleDef](#page-33-0) category restriction** d The category definition shall

**[TPS\_ECUC\_02096] Supported configuration variants in a BSW module** d The [EcucModuleDef](#page-33-0) specifies which configuration variants are supported by this software modules configuration using the element [supportedConfigVariant](#page-33-4). For each con-

For a detailed description how the configuration variants are related to the configuration

In figure [2.4](#page-35-0) an example of the top-level structure is provided and in the example [2.6](#page-35-1) the corresponding ECU Configuration Parameter Definition XML file extract is shown. In the example XML also the overall XML structure of AUTOSAR descriptions is shown. The corresponding ECU Configuration Value description XML file extract is shown in

> Rte :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 2.4: ECU Configuration Definition example**

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

<span id="page-35-0"></span>+container +module

RteGeneration : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

The [EcucModuleDef](#page-33-0) class is used to describe the Standardized Module

The [EcucModuleDef](#page-33-0) class is used to describe Vendor Specific Module

*IZED\_MODULE\_DEFINITION* shall not be used. c*()*

Definition (StMD)

figuration variant that is supported one entry shall be provided. c*()*

Definition

• VENDOR\_SPECIFIC\_MODULE\_DEFINITION

• STANDARDIZED\_MODULE\_DEFINITION

be restricted to exactly the two defined ones:

classes please refer to section [2.3.4.3.2.](#page-51-4)

AUTOSARParameterDefinition : EcucDefinitionCollection

**<SHORT-NAME>**EcucDefs**</SHORT-NAME>**

**<ECUC-DEFINITION-COLLECTION>**

**<MODULE-REFS>**

*category Meaning*

STANDARDIZED\_ MODULE\_DEFINITION

VENDOR\_SPECIFIC\_ MODULE\_DEFINITION

*()*

c*()*

example [2.28.](#page-113-0)

<span id="page-35-1"></span>**Example 2.6**

36 of 292

**<AR-PACKAGE>**

**<ELEMENTS>**

**<MODULE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</**

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG**

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

In the next sections the structure of containers, individual parameters and references

<span id="page-36-1"></span>**[TPS\_ECUC\_02006] Container definition** d The container definition is used to group other parameter container definitions, parameter definitions and reference definitions.

There are two specializations of a container definition. The abstract class [EcucCon-](#page-37-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[tainerDef](#page-37-0) is used to gather the common features (see figure [2.5\)](#page-37-2).

**<!-- Further references to module definitions -->**

**MODULE-REF>**

**</ECUC-DEFINITION-COLLECTION>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

**</SUPPORTED-CONFIG-VARIANTS>**

**-VARIANT>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-36-0"></span>**2.3.3 Container Definition**

c*[\(SRS\\_BSW\\_00388\)](#page-20-0)*

37 of 292

is introduced.

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</MODULE-REFS>**

**<ECUC-MODULE-DEF>**

**<DESC>**

**</DESC>**

EcucAbstractConfigurationClass + configClass :EcucConfigurationClassEnum + configVariant :EcucConfigurationVariantEnum

MultilanguageReferrable Traceable

+trace 0..\*

EcucParamConfContainerDef

**Figure 2.5: Class diagram for parameter container definition**

*Note* Base class used to gather common attributes of configuration container definitions.

*Base* ARObject, AtpDefinition, [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

+subContainer \*

«atpSplitable»

AtpDefinition Identifiable

> «atpUriDef» +relatedTraceItem

0..1

+multiplicityConfigClass

\* ref Several destinationUris can be defined for an

\* aggr Specifies which MultiplicityConfigurationClass this container is available for which

then this aggregation is mandatory.

EcucUriReferenceDefs.

**Stereotypes:** atpUriDef

Category

LASSES

means no.

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr Indicates if a container may have different number

EcucContainerDef. With such destinationUris an EcucContainerDef is applicable for several

ConfigurationVariant. This aggregation is optional

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION,

**Tags:** xml.namePlural=MULTIPLICITY-CONFIG-C

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

if the surrounding EcucModuleDef has the

of instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE means yes, FALSE

EcucContainerDef + postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

EcucDefinitionElement + scope :EcucScopeEnum [0..1]

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

«atpVariation»

<span id="page-37-2"></span><span id="page-37-0"></span>+choice «atpSplitable» \*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

EcucChoiceContainerDef

<span id="page-37-4"></span>destination

<span id="page-37-3"></span>multiplicity ConfigClas

<span id="page-37-1"></span>postBuildV ariantMulti plicity

38 of 292

Uri

s

*Class* **EcucContainerDef (abstract)**

[EcucDestination](#page-85-0)

[EcucMultiplicity](#page-53-0) [ConfigurationCl](#page-53-0)

[UriDef](#page-85-0)

[ass](#page-53-0)

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

AUTOSAR CP Release 4.3.1

EcucCommonAttributes

EcucCommonAttributes EcucAbstractReferenceDef

EcucParameterDef + symbolicNameValue :Boolean + withAuto :Boolean [0..1]

+reference «atpSplitable» \*

+parameter «atpSplitable»\*

0..\*

EcucMultiplicityConfigurationClass

Boolean 0..1 attr Used to define whether the value element for this

**Table 2.4: EcucContainerDef**

<span id="page-38-0"></span>**[TPS\_ECUC\_02043] Each [EcucContainerDef](#page-37-0) is [Identifiable](#page-275-0)** d Each [Ecuc-](#page-37-0)[ContainerDef](#page-37-0) is an [Identifiable](#page-275-0). c*[\(SRS\\_BSW\\_00389,](#page-20-1) [SRS\\_BSW\\_00391\)](#page-20-2)*

**[TPS\_ECUC\_02044] Number of instances of a [EcucContainerDef](#page-37-0) in the ECU Configuration Value description** d Each [EcucContainerDef](#page-37-0) also has the features of [EcucDefinitionElement](#page-46-2) which enables to specify for each [EcucCon](#page-37-0)[tainerDef](#page-37-0) how often it is allowed to occur in the ECU Configuration Value description

<span id="page-38-1"></span>**[TPS\_ECUC\_08000] Different number of [EcucContainerDef](#page-37-0) instances in different configuration times** d The assignment of [configClass](#page-52-0)es to [configVari](#page-52-1)[ant](#page-52-1)s of the [EcucContainerDef](#page-37-0).[multiplicityConfigClass](#page-37-3) specifies when (i.e. [PreCompile](#page-54-1) time, [Link](#page-54-2) time, [PostBuild](#page-54-3) time) the number of instances of this [EcucContainerDef](#page-37-0) at latest may change for each implementation variant of the [EcucModuleDef](#page-33-0) (i.e. [VariantPreCompile](#page-54-4), [VariantLinkTime](#page-54-5), [VariantPost-](#page-54-6)

For example if a [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) of one container equals [PostBuild](#page-54-3) for [multiplicityConfigClass](#page-37-3).[configVariant](#page-52-1) [Variant-](#page-54-6)[PostBuild](#page-54-6), this means that the number of instances of this container at latest may change at post-build time (i.e. updated post-build configurations may contain different

The assignment of [configClass](#page-52-0)es to [configVariant](#page-52-1)s is described in Section

**[constr\_5500] Applicability of the [multiplicityConfigClass](#page-37-3) attribute** d The [multiplicityConfigClass](#page-37-3) attribute is applicable only to [EcucContainerDef](#page-37-0)s

<span id="page-38-4"></span>**[constr\_5504] Removing an instance of the [EcucContainerDef](#page-37-0) at post-build time** d Only instances of [EcucContainerDef](#page-37-0)s with [multiplicityConfig-](#page-37-3)[Class](#page-37-3).[configClass](#page-52-0) set to [PostBuild](#page-54-3) in the [multiplicityConfigClass](#page-37-3).[con](#page-52-1)[figVariant](#page-52-1) [VariantPostBuild](#page-54-6) which are not referenced or are exclusively referenced by [EcucAbstractReferenceDef](#page-74-2)s with [valueConfigClass](#page-50-0).[configClass](#page-52-0) set to [PostBuild](#page-54-3) in the [valueConfigClass](#page-50-0).[configVariant](#page-52-1) [VariantPost-](#page-54-6)[Build](#page-54-6) and have been introduced at post-build time (not part of the initial configuration

<span id="page-38-2"></span>**[TPS\_ECUC\_08003] Usage of [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) attribute is independent of its aggregated [subContainer](#page-40-0)s** d An [EcucContain](#page-37-0)[erDef](#page-37-0) may have the attribute [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) set to [PostBuild](#page-54-3) in the [multiplicityConfigClass](#page-37-3).[configVariant](#page-52-1) [VariantPost-](#page-54-6)[Build](#page-54-6) even if one or more of its aggregated [EcucContainerDef](#page-37-0)s in the role [sub-](#page-40-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

which have [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1). c*()*

before post-build updates) can be removed at post-build time. c*()*

definition shall be provided with an index.

*Attribute Type Mul. Kind Note*

number of instances of this container, e.g. ComIPdu).

later on (see section [2.3.4.2\)](#page-45-2). c*()*

requiresInd

[Build](#page-54-6)). c*()*

<span id="page-38-3"></span>[2.3.4.3.2.](#page-51-4)

39 of 292

ex

. true means yes, false means

[Container](#page-40-0) have the attribute [multiplicityConfigClass](#page-49-3).[configClass](#page-52-0) set to [PreCompile](#page-54-1) or [Link](#page-54-2) in the [valueConfigClass](#page-50-0).[configVariant](#page-52-1) [VariantPost-](#page-54-6)

If a container "A" has the attribute [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) set to [PostBuild](#page-54-3) and its sub-container "B" set to [Link](#page-54-2), it is not possible to add a new instance "b2" of sub-container "B" to the existing container instance "a1" of "A" in postbuild time. However, it is allowed to add a new instance "a2" of the container "A"

**[TPS\_ECUC\_08013] Different number of [EcucContainerDef](#page-37-0) instances in different post-build variants** d The [postBuildVariantMultiplicity](#page-37-1) attribute of the [EcucContainerDef](#page-37-0) specifies if a different number of instances of this [EcucCon-](#page-37-0)

<span id="page-39-3"></span>**[constr\_5506] Applicability of [postBuildVariantMultiplicity](#page-37-1) attribute** d The [postBuildVariantMultiplicity](#page-37-1) attribute of [EcucContainerDef](#page-37-0) is applicable only to [EcucContainerDef](#page-37-0)s which have [upperMultiplicity](#page-47-0) greater than [low-](#page-47-1)

<span id="page-39-5"></span>**[TPS\_ECUC\_08014] Usage of [postBuildVariantMultiplicity](#page-37-1) attribute is independent of aggregated [subContainer](#page-40-0)s** d An [EcucContainerDef](#page-37-0) may have the attribute [postBuildVariantMultiplicity](#page-37-1) set to true even if one or more of its aggregated [EcucContainerDef](#page-37-0)s in the role [subContainer](#page-40-0) have the attribute

If container "A" has [postBuildVariantMultiplicity](#page-37-1) attribute set to true and its sub-container "B" set to false, it is not possible to have a different number of instances of "B" in the same instance of "A" in different post-build variants. However it is allowed to have a different number of instances of container "A" where new instances may have

<span id="page-39-1"></span>**[constr\_3235] [EcucModuleDef](#page-33-0) that relies on [EcucContainerDef](#page-37-0)s with [mul](#page-49-3)[tiplicityConfigClass](#page-49-3) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0)** d If one [EcucModuleDef](#page-33-0) relies on the [EcucContainerDef](#page-37-0)s with [multiplicity-](#page-49-3)[ConfigClass](#page-49-3).[configClass](#page-52-0) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0), the number of instances of these [EcucContainerDef](#page-37-0)s can only be changed at [Link](#page-54-2)/[PostBuild](#page-54-3) time if the corresponding [EcucModuleConfigurationValues](#page-110-0) of the using [EcucModuleDef](#page-33-0) has the [implementationConfigVariant](#page-111-0) set to [Vari-](#page-54-5)

Note: [\[constr\\_3235\]](#page-39-1) shall be checked by the using module, i.e., the module that is not post-build capable shall assure that the number of the post-build container instances

<span id="page-39-2"></span>**[constr\_3238] [EcucModuleDef](#page-33-0) that relies on [EcucContainerDef](#page-37-0) with [post-](#page-37-1)[BuildVariantMultiplicity](#page-37-1) set to true of another [EcucModuleDef](#page-33-0)** d If one

<span id="page-39-0"></span><sup>7</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-39-4"></span>together with a new instance "b2" of its sub-container "B".

[tainerDef](#page-37-0) may exist in different post-build variants[7](#page-39-0)

[postBuildVariantMultiplicity](#page-37-1) set to false. c*()*

[antLinkTime](#page-54-5)/[VariantPostBuild](#page-54-6), respectively. c*()*

used from other modules is not changed.

arbitrary number of instances of container "B".

[Build](#page-54-6). c*()*

no. c*()*

40 of 292

[erMultiplicity](#page-47-1). c*()*

[EcucModuleDef](#page-33-0) relies on the [EcucContainerDef](#page-37-0)s with [postBuildVariantMul](#page-37-1)[tiplicity](#page-37-1) set to true of another [EcucModuleDef](#page-33-0), the number of instances of these [EcucContainerDef](#page-37-0)s can can only differ in different post-build variants if the imple-

Note: [\[constr\\_3238\]](#page-39-2) shall be checked by the using module, i.e., the module that does not support post-build variation shall assure that the number of post-build variable con-

**[TPS\_ECUC\_02007] [EcucParamConfContainerDef](#page-40-1) class** d A [EcucParamConf-](#page-40-1)[ContainerDef](#page-40-1) is the main container class definition and can contain other containers,

mentation of the using [EcucModuleDef](#page-33-0) supports post-build variations. c*()*

*Note* Used to define configuration containers that can hierarchically contain other

*Base* ARObject, AtpDefinition, [EcucContainerDef,](#page-37-0) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0)

<span id="page-40-1"></span>\* aggr The parameters defined within the

\* aggr The references defined within the

\* aggr The containers defined within the

**Table 2.5: EcucParamConfContainerDef**

One example of a [EcucContainerDef](#page-37-0) and its embedding in the ECU Configuration Parameter Definition is shown in figure [2.6.](#page-41-0) One [EcucModuleDef](#page-33-0) Rte is specified being part of the [EcucDefinitionCollection](#page-27-1). Two containers of type [EcucParam-](#page-40-1)

When specifying the containment relationship between the [EcucModuleDef](#page-33-0) and containers the role name [container](#page-33-1) is used. When specifying the containment relationship between two containers an aggregation with the role name [subContainer](#page-40-0) at the

— AUTOSAR CONFIDENTIAL —

[ConfContainerDef](#page-40-1) are specified as part of the module definition.

EcucParamConfContainerDef.

EcucParamConfContainerDef.

EcucParamConfContainerDef.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

tainer instances used from other modules is the same in all variants.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

containers and/or parameter definitions.

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

configuration parameters and references. c*()*

*Class* **EcucParamConfContainerDef**

<span id="page-40-2"></span>parameter [EcucParameter](#page-59-0) [Def](#page-59-0)

<span id="page-40-3"></span>reference [EcucAbstractRe](#page-74-2)

[ef](#page-37-0)

contained container is used.

<span id="page-40-0"></span>subContai ner

41 of 292

[ferenceDef](#page-74-2)

[EcucContainerD](#page-37-0)

+subContainer

. The corresponding ECU Configuration

RteGeneration : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1 RteSwComponentInstance : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**Figure 2.6: Example of an object diagram for container definition**

In the XML outtake in example [2.7](#page-41-1) only the relevant part from figure [2.6](#page-41-0) is shown, not

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

<span id="page-41-2"></span><sup>8</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper multiplicity is shown as *upperMultiplicity = \** resulting in <*UPPER-MULTIPLICITY-*

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+container

AUTOSARParameterDefinition : EcucDefinitionCollection

**Example 2.7**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

Rte :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-41-1"></span>Value description XML file extract is shown in example [2.32.](#page-121-0)

<span id="page-41-0"></span>+module

including the [EcucDefinitionCollection](#page-27-1)[8](#page-41-2)

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**RteGeneration**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**SwComponentInstance**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

*INFINITE*>*true*<*/UPPER-MULTIPLICITY-INFINITE*>

**MULTIPLICITY>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

42 of 292

**<SHORT-NAME>**Rte**</SHORT-NAME>**

AUTOSAR CP Release 4.3.1

RteEventToTaskMapping : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-42-0"></span>**2.3.3.1 Choice Container Definition**

*Class* **EcucChoiceContainerDef**

[ContainerDef](#page-40-1)

<span id="page-42-2"></span>choice [EcucParamConf](#page-40-1)

values side shall be allowed. c*()*

<span id="page-42-3"></span>time. c*()*

43 of 292

of those specified containers will actually be present. c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

instance from the choice list will be present.

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

**[TPS\_ECUC\_02011] [EcucChoiceContainerDef](#page-42-1) class** d The [EcucChoiceCon](#page-42-1)[tainerDef](#page-42-1) can be used to specify that certain containers might occur exclusively in the ECU Configuration Value description. In the ECU Configuration Parameter Definition the potential containers are specified as part of the [EcucChoiceContainerDef](#page-42-1) and the constraint is that in the actual ECU Configuration Value description only some

*Note* Used to define configuration containers that provide a choice between several

*Base* ARObject, AtpDefinition, [EcucContainerDef,](#page-37-0) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0)

**Table 2.6: EcucChoiceContainerDef**

<span id="page-42-4"></span>**[TPS\_ECUC\_02067] Multiplicity of the** *to be chosen* **containers** d The multiplicity of the *to be chosen* containers shall always be 0..1, indicating that each time a choice is performed you can only choose exactly one of these *to be chosen* containers at a

**[TPS\_ECUC\_02012] Allowed choice of available** *to be chosen* **containers in the ECU Configuration Value description** d Each time a choice can be performed, the user is free to choose one of the available *to be chosen* containers. The [upperMul](#page-47-0)[tiplicity](#page-47-0) of the [EcucChoiceContainerDef](#page-42-1) specifies how many instances on the

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucParamConfContainerDef. But in the actual ECU Configuration Values only one

<span id="page-42-1"></span>\* aggr The choices available in a

EcucChoiceContainerDef.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

An example of the usage of a [EcucChoiceContainerDef](#page-42-1) is shown in figure [2.7](#page-43-0) and the XML definition is shown in example [2.8.](#page-43-1) The corresponding ECU Configuration

ComGwMapping :EcucParamConfContainerDef

ComGwSignal : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-43-0"></span>**Figure 2.7: Example of an object diagram for two choice container definitions**

The example shows two use-cases of [EcucChoiceContainerDef](#page-42-1) with different mul-

The [EcucChoiceContainerDef](#page-42-1) ComGwSource is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-47-0) of ComGwSource = 1 there can only be one choice taken.

The [EcucChoiceContainerDef](#page-42-1) ComGwDestination is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-47-0) of ComGwDestination = \* several choices can

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

+choice

ComGwDestinationDescription : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwDestination : EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+choice

+subContainer +subContainer

ComGwSource : EcucChoiceContainerDef

ComGwSourceDescription : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

tiplicities of the [EcucChoiceContainerDef](#page-42-1).

<span id="page-43-1"></span>be taken.

44 of 292

**Example 2.8**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**LINK**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

Value description is shown in example [2.33.](#page-122-1)

**<CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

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

**<SHORT-NAME>**ComGwDestinationDescription**</SHORT-NAME>**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-CHOICE-CONTAINER-DEF>**

**<!-- ... -->**

**<!-- ... -->**

**</ECUC-CHOICE-CONTAINER-DEF> <ECUC-CHOICE-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**MULTIPLICITY>**

**<!-- ... -->**

**<!-- ... -->**

**<CHOICES>**

**</CHOICES>**

45 of 292

**MULTIPLICITY> <SUB-CONTAINERS>**

**<CHOICES>**

**</CHOICES>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**</ECUC-CHOICE-CONTAINER-DEF>**

specified in more detail in an actual definition file.

<span id="page-45-0"></span>**2.3.4 Common Configuration Elements**

which are described in this section.

<span id="page-45-2"></span>**2.3.4.2 Configuration Multiplicity**

<span id="page-45-6"></span>ment shall exist and shall be set to true.

multiplicity is shown as *upperMultiplicity = \**

<span id="page-45-4"></span>*[\(RS\\_ECUC\\_00015,](#page-19-6) [RS\\_ECUC\\_00055,](#page-19-7) [RS\\_ECUC\\_00070\)](#page-19-8)*

<span id="page-45-1"></span>**2.3.4.1 Variant Handling**

individually.

46 of 292

The containers from the example, which the choice is from, will of course have to be

Configuration Containers, Parameters and References have some common attributes

Variant Handling has been introduced to AUTOSAR in a generic way. The major specification can be found in the AUTOSAR Generic Structure Template [\[7\]](#page-12-6). Every element

Variant Handling is used in both areas of ECU Configuration, the ECU Configuration Parameter Definition and ECU Configuration Value description. In this specification the semantics of variant handling are specified at the actual location where they occur

<span id="page-45-3"></span>**[TPS\_ECUC\_02008] Number of occurrences of containers, parameters and references in the ECU Configuration Value description** d To be able to specify how often a specific configuration element (container, parameter or reference) may occur in the ECU Configuration Value description the class [EcucDefinitionElement](#page-46-2) is introduced. With the two attributes [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) the minimum and maximum occurrence of the configuration element is specified. c

**[TPS\_ECUC\_06016] Countably infinite number of containers, parameters and references in the ECU Configuration Value description** d To express a countable infinite number of occurrences of this element the [upperMultiplicityInfinite](#page-47-2) ele-

[9](#page-45-5)

<span id="page-45-5"></span><sup>9</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_ECUC\\_00082\)](#page-20-3)*

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

which is subject to variability shall have the stereotype «atpVariation» set.

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**[TPS\_ECUC\_06017] Existence of [upperMultiplicityInfinite](#page-47-2) and [upper-](#page-47-0)[Multiplicity](#page-47-0) is mutually exclusive** d The existence of the elements [upperMul](#page-47-2)[tiplicityInfinite](#page-47-2) and [upperMultiplicity](#page-47-0) shall be mutually exclusive. c*()*

<span id="page-46-1"></span>**[TPS\_ECUC\_02110] Variable lower and upper multiplicity in ECU Configuration Parameter definition** d The attributes [lowerMultiplicity](#page-47-1), [upperMultiplic](#page-47-0)[ity](#page-47-0) and [upperMultiplicityInfinite](#page-47-2) are subject to variant handling (see section [2.3.4.1\)](#page-45-1). The values can be computed using the variant handling mechanism. c

In this specification the literals n and m are used to represent some natural number in order to allow the definition of relations between the [lowerMultiplicity](#page-47-1) and the

**[TPS\_ECUC\_02009] Expression of optionality of containers, parameters and references** d When there is no multiplicity specified the default is exactly '1' meaning the element is mandatory in the ECU Configuration Value description and has to occur exactly once. To express an optional element the [lowerMultiplicity](#page-47-1) has to be set

Configuration Parameter and Reference definitions with an [upperMultiplicity](#page-47-0) > 1 have to be considered with care, since it is not possible to reference to individual parameters. So such multiple occurrences of a parameter in the Value description will just be mere collections, it is neither guaranteed that the order will be preserved nor

**[TPS\_ECUC\_02010] Multiplicity attributes in ECU Configuration Parameter Model diagrams** d In the specification object diagrams (ECU Configuration Parameter Model) the multiplicity attributes may be omitted if both values are equal to the default value of

*Note* Common class used to express the commonalities of configuration parameters,

— AUTOSAR CONFIDENTIAL —

references and containers. If not stated otherwise the default multiplicity is exactly

<span id="page-46-2"></span>0..1 aggr If it evaluates to true the Ecu Parameter definition

**Tags:** xml.sequenceOffset=100

\* aggr Collection of validation conditions which all need

parameter definition shall be ignored.

shall be processed as specified. Otherwise the

to evaluate to true in order to indicate a valid validation condition of the EcucDefinitionElement.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

to '0'. c*[\(RS\\_ECUC\\_00055,](#page-19-7) [RS\\_ECUC\\_00070,](#page-19-8) [SRS\\_BSW\\_00171\)](#page-20-4)*

that individual elements do have a special semantics.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

one mandatory occurrence of the specified element.

*Base* ARObject, AtpDefinition, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

'1'. Otherwise both attributes are shown. c*()*

*Class* **EcucDefinitionElement (abstract)**

*Attribute Type Mul. Kind Note*

ecucCond [EcucConditionS](#page-103-0)

<span id="page-46-3"></span>ecucValida tionCond

47 of 292

[pecification](#page-103-0)

[EcucValidation](#page-106-1) [Condition](#page-106-1)

*[\(RS\\_ECUC\\_00082\)](#page-20-3)*

<span id="page-46-0"></span>[upperMultiplicity](#page-47-0).

optional 1: at least one occurrence n: at least n

**Tags:** vh.latestBindingTime=codeGenerationTime

compatible identifier of the element (EcucId).

no occurrence (used for VSMD) 1: at most one

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

this element this attribute has to be set to true.

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-20-3)

**Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpUriDef **Tags:** xml.sequenceOffset=-10

0..1 attr Specifies the scope of this configuration element.

occurrence m: at most m occurrences

upperMultiplicityInfinite shall not be used.

**Tags:** xml.sequenceOffset=150

If upperMultiplicity is set than

**Stereotypes:** atpVariation

xml.sequenceOffset=120

Boolean 0..1 attr To express an infinite number of occurrences of

<span id="page-47-3"></span>**Table 2.7: EcucDefinitionElement**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* Possible scope settings for a configuration element.

ECU An element may be shared with other modules.

**Tags:** atp.EnumerationValue=0

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-20-3)

If upperMultiplicityInfinite is set than upperMultiplicity shall not be used.

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-20-3)

**Stereotypes:** atpVariation

xml.sequenceOffset=130

PositiveInteger 1 attr The lower multiplicity of the specified element. 0:

occurrences

Traceable 0..1 ref This contains a sloppy reference to the Autosar

PositiveInteger 0..1 attr The upper multiplicity of the specified element. 0:

*Attribute Type Mul. Kind Note*

<span id="page-47-1"></span>lowerMulti plicity

<span id="page-47-4"></span>relatedTra ceItem

<span id="page-47-0"></span>upperMulti plicity

<span id="page-47-2"></span>upperMulti plicityInfinit

e

<span id="page-47-5"></span>scope [EcucScopeEnu](#page-47-3) [m](#page-47-3)

*Enumeration* **EcucScopeEnum**

*Literal Description*

48 of 292

<span id="page-48-1"></span>local An element is only be applicable for the module it is defined in.

**Table 2.8: EcucScopeEnum**

The reference [EcucDefinitionElement](#page-46-2).[relatedTraceItem](#page-47-4) is used to provide the Specification ID of the respective [EcucDefinitionElement](#page-46-2) in the StMD. Please note that the same Specification ID can occur several times in the StMD because the same [EcucDefinitionElement](#page-46-2) can be part of several [EcucParamConfContain-](#page-40-1)

[EcucDefinitionElement](#page-46-2).[relatedTraceItem](#page-47-4) can be used in the VSMD but the

<span id="page-48-3"></span>**[constr\_3200] Restriction on values of [EcucDefinitionElement](#page-46-2).[relatedTra](#page-47-4)[ceItem](#page-47-4) in the VSMD** d The value of [EcucDefinitionElement](#page-46-2).[relatedTra-](#page-47-4)

The values of [EcucDefinitionElement](#page-46-2).[relatedTraceItem](#page-47-4) starting with

**[constr\_3509] Applicability of [scope](#page-47-5) attribute** d The usage of the attribute [scope](#page-47-5) is prohibited for [EcucModuleDef](#page-33-0) and for sub-classes of [EcucContainerDef](#page-37-0) (i.e.

Several attributes are available on both, parameters and references. These common

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[EcucChoiceContainerDef](#page-42-1) and [EcucParamConfContainerDef](#page-40-1)). c*()*

**Tags:** atp.EnumerationValue=1

value shall not conflict with the AUTOSAR defined namespace.

[ceItem](#page-47-4) in the VSMD shall never start with 'ECUC\_'. c*()*

<span id="page-48-2"></span>'ECUC\_' are reserved for AUTOSAR standardization.

For examples please refer to figure [2.6](#page-41-0) and example [2.7](#page-41-1)

<span id="page-48-0"></span>**2.3.4.3 Common Configuration Attributes**

attributes are shown in figure [2.8.](#page-49-4)

[erDef](#page-40-1)s.

49 of 292

MultilanguageReferrable Traceable

+trace 0..\*

EcucValueConfigurationClass

+multiplicityConfigClass

«atpUriDef» +relatedTraceItem

+valueConfigClass

\* aggr Specifies in which MultiplicityConfigurationClass

then this aggregation is mandatory.

an AUTOSAR standardized configuration parameter or if the parameter is hardware- or

different number of instances in different

different value in different post-build variants (previously known as post-build selectable configuration sets). TRUE means yes, FALSE

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

the Category

LASSES

vendor-specific.

FALSE means no.

Boolean 0..1 attr Indicates if a parameter or a reference may have

Boolean 0..1 attr Indicates if a parameter or a reference may have

means no.

— AUTOSAR CONFIDENTIAL —

<span id="page-49-5"></span>origin String 1 attr String specifying if this configuration parameter is

this parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef has

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION,

**Tags:** xml.namePlural=MULTIPLICITY-CONFIG-C

post-build variants (previously known as post-build selectable configuration sets). TRUE means yes,

0..\*

0..1

0..\*

EcucAbstractConfigurationClass + configClass :EcucConfigurationClassEnum + configVariant :EcucConfigurationVariantEnum

EcucMultiplicityConfigurationClass

<span id="page-49-4"></span><span id="page-49-1"></span>EcucParameterDef + symbolicNameValue :Boolean + withAuto :Boolean [0..1]

**Figure 2.8: Common Attributes for parameters and references**

EcucCommonAttributes

EcucDefinitionElement + scope :EcucScopeEnum [0..1]

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

AtpDefinition Identifiable

+ postBuildVariantMultiplicity :Boolean [0..1] + postBuildVariantValue :Boolean [0..1] + requiresIndex :Boolean [0..1]

+ origin :String

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Attributes used by Configuration Parameters as well as References.

*Base* ARObject, AtpDefinition, [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

«atpVariation»

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

EcucAbstractReferenceDef

*Class* **EcucCommonAttributes (abstract)**

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

> [EcucMultiplicity](#page-53-0) [ConfigurationCl](#page-53-0)

[ass](#page-53-0)

<span id="page-49-3"></span>multiplicity ConfigClas

<span id="page-49-0"></span>postBuildV ariantMulti plicity

<span id="page-49-2"></span>postBuildV ariantValu

e

50 of 292

s

Boolean 0..1 attr Used to define whether the value element for this

Category

S

**Table 2.9: EcucCommonAttributes**

**[TPS\_ECUC\_02015] Origin information in parameter and reference definitions** d Each parameter type has to provide information on its [origin](#page-49-5), which contains a string describing if the parameter is defined in the AUTOSAR standard ('AUTOSAR\_ECUC') or if the parameter is defined as a vendor specific parameter (e.g.

In example [2.9](#page-50-1) two parameters are defined, one which belongs to the AUTOSAR standard and one which is introduced by the module vendor in a specific version of his own

— AUTOSAR CONFIDENTIAL —

definition shall be provided with an index.

if the surrounding EcucModuleDef has the

parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION,

**Tags:** xml.namePlural=VALUE-CONFIG-CLASSE

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

\* aggr Specifies in which ValueConfigurationClass this

then this aggregation is mandatory.

*Attribute Type Mul. Kind Note*

[EcucValueConfi](#page-53-1) [gurationClass](#page-53-1)

**2.3.4.3.1 Parameter Origin**

<span id="page-50-1"></span>'VendorXYZ\_v1.3'). c*()*

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF> <ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF>**

ECU Configuration tools.

51 of 292

**<SHORT-NAME>**ClockRate**</SHORT-NAME> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ORIGIN>**VendorXYZ\_v1.3**</ORIGIN>**

**<SHORT-NAME>**VendorExtensionEnabled**</SHORT-NAME>**

**Example 2.9**

<span id="page-50-2"></span>requiresInd

<span id="page-50-0"></span>valueConfi gClass

ex

<span id="page-51-4"></span>**2.3.4.3.2 Value and Multiplicity Configuration Classes**

[lishedInformation](#page-54-7) c*()*

*[SRS\\_BSW\\_00398\)](#page-21-1)*

*[\(RS\\_ECUC\\_00008\)](#page-19-13)*

all configuration variants. c*()*

[antLinkTime](#page-54-5) c*()*

LINK, POST-BUILD.

TIME, VARIANT-POST-BUILD.

used.

52 of 292

[VariantPreCompile](#page-54-4) c*()*

[VariantPostBuild](#page-54-6) c*()*

*[\(RS\\_ECUC\\_00047,](#page-19-11) [SRS\\_BSW\\_00397\)](#page-21-0)*

<span id="page-51-8"></span>mation is fixed even before the pre-compile stage.

<span id="page-51-1"></span>**[TPS\_ECUC\_02016] Configuration class of parameter and reference definitions** d Supported configuration classes in the StMD and the VSMD are[10](#page-51-5): c

• **[TPS\_ECUC\_02070] Configuration class "PubilishedInformation"** d [Pub-](#page-54-7)

<span id="page-51-2"></span>• **[TPS\_ECUC\_02017] Configuration class "PreCompile"** d [PreCompile](#page-54-1) c

<span id="page-51-3"></span>• **[TPS\_ECUC\_02018] Configuration class "Link"** d [Link](#page-54-2) c*[\(RS\\_ECUC\\_00048,](#page-19-12)*

<span id="page-51-0"></span>• **[TPS\_ECUC\_02019] Configuration class "PostBuild"** d [PostBuild](#page-54-3)[11](#page-51-6) c

The element [PublishedInformation](#page-54-7) is used to specify the fact that certain infor-

**[TPS\_ECUC\_02071] Usage of [PublishedInformation](#page-54-7) configuration class** d If [PublishedInformation](#page-54-7) is selected as configuration class it has to be the same for

<span id="page-51-11"></span>**[TPS\_ECUC\_02097] Supported configuration variants in the StMD and the VSMD**

• **[TPS\_ECUC\_02098] StMD Configuration variant "VariantPreCompile"** d

<span id="page-51-13"></span>• **[TPS\_ECUC\_02099] StMD Configuration variant "VariantLinkTime"** d [Vari-](#page-54-5)

<span id="page-51-14"></span>• **[TPS\_ECUC\_02100] StMD Configuration variant "VariantPostBuild"** d

<span id="page-51-9"></span>**[TPS\_ECUC\_08034] Different values of [EcucCommonAttributes](#page-49-1)s instances in different configuration times** d The assignment of [configClass](#page-52-0)es to [config-](#page-52-1)[Variant](#page-52-1)s of the [valueConfigClass](#page-50-0) specifies when (i.e. [PreCompile](#page-54-1) time, [Link](#page-54-2) time, [PostBuild](#page-54-3) time) the value of this [EcucCommonAttributes](#page-49-1) instances at latest may change for each [implementationConfigVariant](#page-111-0) of the [EcucModuleDef](#page-33-0)

<span id="page-51-10"></span>**[TPS\_ECUC\_08035] Different number of instances of [EcucCommonAttributes](#page-49-1)s [i](#page-52-1)n different configuration times** d The assignment of [configClass](#page-52-0)es to [config-](#page-52-1)

<span id="page-51-5"></span><sup>10</sup>In the XML-Schema the values are represented as PUBLISHED-INFORMATION, PRE-COMPILE,

<span id="page-51-6"></span><sup>11</sup>The configuration classes PostBuildLoadable and PostBuildSelectable are no longer

<span id="page-51-7"></span><sup>12</sup>In the XML-Schema the values are represented as VARIANT-PRE-COMPILE, VARIANT-LINK-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

(i.e. [VariantPreCompile](#page-54-4), [VariantLinkTime](#page-54-5), [VariantPostBuild](#page-54-6)). c*()*

<span id="page-51-12"></span>d The supported configuration variants in the StMD and the VSMD are[12](#page-51-7): c*()*

*[\(SRS\\_BSW\\_00396,](#page-20-5) [RS\\_ECUC\\_00012,](#page-19-9) [RS\\_ECUC\\_00046,](#page-19-10) [SRS\\_BSW\\_00387\)](#page-20-6)*

[Variant](#page-52-1)s of the [multiplicityConfigClass](#page-49-3) specifies when (i.e. [PreCompile](#page-54-1) time, [Link](#page-54-2) time, [PostBuild](#page-54-3) time) the number of instances of this [EcucCommonAt](#page-49-1)[tributes](#page-49-1) at latest may change for each [implementationConfigVariant](#page-111-0) of the [EcucModuleDef](#page-33-0) (i.e. [VariantPreCompile](#page-54-4), [VariantLinkTime](#page-54-5), [VariantPost-](#page-54-6)

For example if a [multiplicityConfigClass](#page-49-3).[configClass](#page-52-0) of one parameter equals [PostBuild](#page-54-3) for the [multiplicityConfigClass](#page-49-3).[configVariant](#page-52-1) [Vari](#page-54-6)[antPostBuild](#page-54-6), this means that the number of instances of this parameter at latest may change at post-build time (i.e. updated post-build configurations may contain dif-

<span id="page-52-5"></span>**[constr\_5514] Applicability of the [multiplicityConfigClass](#page-49-3) attribute** d The [multiplicityConfigClass](#page-49-3) attribute is applicable only to [EcucCommonAt](#page-49-1)[tributes](#page-49-1) which have [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1). c

<span id="page-52-2"></span>**[constr\_3091] Multiplicity of [valueConfigClass](#page-50-0)** d The multiplicity of the attribute

<span id="page-52-3"></span>**[constr\_5015] Multiplicity of [multiplicityConfigClass](#page-49-3)** d The multiplicity of the attribute [EcucCommonAttributes](#page-49-1).[multiplicityConfigClass](#page-49-3) shall not exceed

[\[constr\\_3091\]](#page-52-2) and [\[constr\\_5015\]](#page-52-3) mean that the implementer of the module does not have complete freedom how the configuration classes are chosen for each individual

The mapping of the [EcucConfigurationVariantEnum](#page-54-0) to the [EcucConfigura](#page-54-8)[tionClassEnum](#page-54-8) is done using the [EcucValueConfigurationClass](#page-53-1) and [Ecuc-](#page-53-0)[MultiplicityConfigurationClass](#page-53-0) inherited from the [EcucAbstractConfig-](#page-52-4)

MultiplicityConfigurationClass of a parameter/reference or a container for each

**Table 2.10: EcucAbstractConfigurationClass**

— AUTOSAR CONFIDENTIAL —

1 attr Specifies the ConfigurationClass for the given

ConfigurationClass is specified for.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-52-4"></span>ConfigurationVariant.

1 attr Specifies the ConfigurationVariant the

ferent number of instances of this parameter, e.g. ComIPduHandleId).

[EcucCommonAttributes](#page-49-1).[valueConfigClass](#page-50-0) shall not exceed 3. c*()*

configuration parameter but needs to select one of the specified variants.

*Note* Specifies the ValueConfigurationClass of a parameter/reference or the

*Class* **EcucAbstractConfigurationClass (abstract)**

*Attribute Type Mul. Kind Note*

[EcucConfigurati](#page-54-8) [onClassEnum](#page-54-8)

[EcucConfigurati](#page-54-0) [onVariantEnum](#page-54-0)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

ConfigurationVariant of the EcucModuleDef.

[Build](#page-54-6)). c*()*

*()*

3. c*()*

[urationClass](#page-52-4):

*Base* ARObject

<span id="page-52-0"></span>configClas

<span id="page-52-1"></span>configVaria

s

nt

53 of 292

*Class* **EcucValueConfigurationClass**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

ConfigurationVariant of the EcucModuleDef.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

for each ConfigurationVariant of the EcucModuleDef.

*Base* ARObject, [EcucAbstractConfigurationClass](#page-52-4) *Attribute Type Mul. Kind Note* – – – – –

*Class* **EcucMultiplicityConfigurationClass**

54 of 292

*Base* ARObject, [EcucAbstractConfigurationClass](#page-52-4) *Attribute Type Mul. Kind Note* – – – – –

*Note* Specifies the ValueConfigurationClass of a parameter/reference for each

<span id="page-53-1"></span><span id="page-53-0"></span>**Table 2.11: EcucValueConfigurationClass**

*Note* Specifies the MultiplicityConfigurationClass of a parameter/reference or a container

**Table 2.12: EcucMultiplicityConfigurationClass**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Enumeration* **EcucConfigurationClassEnum**

any more.

*Literal Description*

<span id="page-54-7"></span>Published Information

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-54-8"></span>**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=6

configuration parameters.

LinkTime configuration parameters.

*Enumeration* **EcucConfigurationVariantEnum**

*Literal Description*

Preconfigured Configuration

Recommended Configuration

<span id="page-54-5"></span>VariantLink Time

<span id="page-54-6"></span>VariantPost Build

<span id="page-54-4"></span>VariantPre Compile

55 of 292

even before the pre-compile stage.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

Recommended configuration for a module.

LinkTime and PostBuild configuration parameters.

*Note* Possible configuration classes for the AUTOSAR configuration parameters.

<span id="page-54-2"></span>Link Link Time: parts of configuration are delivered from another object code file

<span id="page-54-3"></span>PostBuild PostBuildTime: after compilation a configuration parameter can be changed.

<span id="page-54-1"></span>PreCompile PreCompile Time: after compilation a configuration parameter can not be changed

<span id="page-54-0"></span>**Table 2.13: EcucConfigurationClassEnum**

*Note* Specifies the possible Configuration Variants used for AUTOSAR BSW Modules.

Preconfigured (i.e. fixed) configuration which cannot be changed.

Specifies that the BSW Module implementation may use PreCompileTime and

Specifies that the BSW Module implementation may use PreCompileTime,

Specifies that the BSW Module implementation uses only PreCompileTime

**Table 2.14: EcucConfigurationVariantEnum**

<span id="page-54-9"></span>**[TPS\_ECUC\_02101] [EcucAbstractConfigurationClass](#page-52-4) usage** d For each [EcucConfigurationVariantEnum](#page-54-0) the [EcucModuleDef](#page-33-0) supports, there shall [b](#page-53-1)e one [EcucAbstractConfigurationClass](#page-52-4) element ([EcucValueConfigura-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

PublishedInformation is used to specify the fact that certain information is fixed

[tionClass](#page-53-1) or [EcucMultiplicityConfigurationClass](#page-53-0) depending on the con-

**[constr\_3092] Usage of [configVariant](#page-52-1) and [configClass](#page-52-0) attributes** d [config-](#page-52-1)[Variant](#page-52-1) and [configClass](#page-52-0) shall always exist as a pair for each existing [EcucAb](#page-52-4)[stractConfigurationClass](#page-52-4) ([EcucValueConfigurationClass](#page-53-1) or [EcucMul-](#page-53-0)

<span id="page-55-2"></span>**[constr\_5523] Allowed [configClass](#page-52-0)es for paired [configVariant](#page-52-1)s** d [Pub](#page-54-7)[lishedInformation](#page-54-7) [configClass](#page-52-0) is supported by all [configVariant](#page-52-1)s where [\[TPS\\_ECUC\\_02071\]](#page-51-8) applies. Additionally, [VariantPreCompile](#page-54-4) [configVariant](#page-52-1) supports [PreCompile](#page-54-1) [configClass](#page-52-0), [VariantLinkTime](#page-54-5) [configVariant](#page-52-1) supports [PreCompile](#page-54-1) and [Link](#page-54-2) [configClass](#page-52-0)es, and [VariantPostBuild](#page-54-6) [config-](#page-52-1)

<span id="page-55-1"></span>**[TPS\_ECUC\_02102] Configuration class selection for parameters and references for supported configuration variants** d Every [EcucAbstractConfigura](#page-52-4)[tionClass](#page-52-4) specifies which [EcucConfigurationClassEnum](#page-54-8) this parameter or reference shall be implemented for the [EcucConfigurationVariantEnum](#page-54-0) the [Ecuc-](#page-33-0)

The example [2.10](#page-56-0) shows how the [EcucValueConfigurationClass](#page-53-1) and the the [EcucMultiplicityConfigurationClass](#page-53-0) is provided in XML for three configuration variants of one module. The integer configuration parameter SignalSize shall be implemented as a PRE-COMPILE parameter for the configuration variants VARIANT-PRE-COMPILE and VARIANT-LINK-TIME. It shall be POST-BUILD for the configura-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[Variant](#page-52-1) supports [PreCompile](#page-54-1), [Link](#page-54-2) and [PostBuild](#page-54-3) [configClass](#page-52-0)es. c*()*

<span id="page-55-0"></span>The supported configuration variants of the module are described in section [2.3.2.](#page-32-0)

[tiplicityConfigurationClass](#page-53-0) depending on the context). c*()*

text). c*()*

[ModuleDef](#page-33-0) supports. c*()*

56 of 292

tion variant VARIANT-POST-BUILD.

<span id="page-56-0"></span>**Example 2.10**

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

<span id="page-56-2"></span>**[TPS\_ECUC\_08016] Different values of [EcucCommonAttributes](#page-49-1)s instances in different post-build variants** d The [postBuildVariantValue](#page-49-2) attribute of [Ecuc-](#page-49-1)[CommonAttributes](#page-49-1) specifies if a different value of this [EcucCommonAttributes](#page-49-1)

<span id="page-56-1"></span>**[TPS\_ECUC\_08015] Different number of [EcucCommonAttributes](#page-49-1)s instances in different post-build variants** d The [postBuildVariantMultiplicity](#page-49-0) attribute of [EcucCommonAttributes](#page-49-1) specifies if a different number of instances of this [Ecuc-](#page-49-1)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

may exist in different post-build variants. true means yes, false means no. c*()*

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES> </ECUC-INTEGER-PARAM-DEF>**

file [\[9\]](#page-12-8).

57 of 292

[CommonAttributes](#page-49-1) may exist in different post-build variants[13](#page-57-2)

parameter SignalSize shall be implemented with both values true.

<span id="page-57-6"></span>**[constr\_5508] Applicability of [postBuildVariantMultiplicity](#page-49-0) attribute** d The [postBuildVariantMultiplicity](#page-49-0) attribute is applicable only to [EcucCommonAt](#page-49-1)[tributes](#page-49-1) which have [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1). c

The example [2.10](#page-56-0) above shows how the [postBuildVariantValue](#page-49-2) and the [post-](#page-49-0)[BuildVariantMultiplicity](#page-49-0) is provided in the XML file. The integer configuration

<span id="page-57-3"></span>**[constr\_3236] [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [postBuildVariantValue](#page-49-2) set to true of another [EcucModuleDef](#page-33-0)** d If one [Ecuc-](#page-33-0)[ModuleDef](#page-33-0) relies on the [EcucCommonAttributes](#page-49-1) (parameters and references) with [postBuildVariantValue](#page-49-2) set to true of another [EcucModuleDef](#page-33-0), the values of these [EcucCommonAttributes](#page-49-1) can only differ in different post-build variants if the

<span id="page-57-4"></span>**[constr\_3237] [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [postBuildVariantMultiplicity](#page-49-0) set to true of another [EcucModuleDef](#page-33-0)** d If one [EcucModuleDef](#page-33-0) relies on the [EcucCommonAttributes](#page-49-1) (parameters and references) with [postBuildVariantMultiplicity](#page-49-0) set to true of another [EcucMod](#page-33-0)[uleDef](#page-33-0), the number of instances of these [EcucCommonAttributes](#page-49-1) can only differ in different post-build variants if the implementation of the using [EcucModuleDef](#page-33-0) sup-

Note: [\[constr\\_3236\]](#page-57-3) and [\[constr\\_3237\]](#page-57-4) shall be checked by the using module, e.g., the module that does not support post-build variation shall assure that the value of the post-build variable parameters used from other modules is the same in all variants.

**[TPS\_ECUC\_02013] Definition of parameters within a [EcucParamConfContain](#page-40-1)[erDef](#page-40-1)** d Parameters are defined within a [EcucParamConfContainerDef](#page-40-1) using an

<span id="page-57-1"></span>**[TPS\_ECUC\_02014] Parameter types** d The possible parameter types are specified using one of the specialized classes derived from [EcucParameterDef](#page-59-0). The [Ecuc-](#page-59-0)[ParameterDef](#page-59-0) does inherit from [Identifiable](#page-275-0), [EcucCommonAttributes](#page-49-1) and

<span id="page-57-5"></span>**[constr\_3233] [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [val](#page-50-0)[ueConfigClass](#page-50-0) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0)** d If one

<span id="page-57-2"></span><sup>13</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

aggregation with the role name [parameter](#page-40-2) at the parameter side. c*()*

[EcucDefinitionElement](#page-46-2). c*[\(SRS\\_BSW\\_00391,](#page-20-2) [SRS\\_BSW\\_00392\)](#page-20-7)*

The available parameter types are shown in figure [2.9.](#page-58-0)

implementation of the using [EcucModuleDef](#page-33-0) supports post-build variations. c*()*

false means no. c*()*

ports post-build variations. c*()*

<span id="page-57-0"></span>**2.3.5 Parameter Definition**

58 of 292

*()*

AUTOSAR CP Release 4.3.1

. true means yes,

[EcucModuleDef](#page-33-0) relies on the [EcucCommonAttributes](#page-49-1) (parameters and references) with [valueConfigClass](#page-50-0).[configClass](#page-52-0) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0), the values of these [EcucCommonAttributes](#page-49-1) can only be changed at [Link](#page-54-2)/[PostBuild](#page-54-3) time if the corresponding [EcucModuleConfigurationVal](#page-110-0)[ues](#page-110-0) of the using [EcucModuleDef](#page-33-0) has the [implementationConfigVariant](#page-111-0) set

<span id="page-58-1"></span>**[constr\_3234] [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [mul](#page-49-3)[tiplicityConfigClass](#page-49-3) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0)** d If one [EcucModuleDef](#page-33-0) relies on the [EcucCommonAttributes](#page-49-1) (parameters and references) with [multiplicityConfigClass](#page-49-3).[configClass](#page-52-0) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0), the number of instances of these [EcucCommonAt](#page-49-1)[tributes](#page-49-1) can only be changed at [Link](#page-54-2)/[PostBuild](#page-54-3) time if the corresponding [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0) of the using [EcucModuleDef](#page-33-0) has the [implemen](#page-111-0)[tationConfigVariant](#page-111-0) set to [VariantLinkTime](#page-54-5)/[VariantPostBuild](#page-54-6), respec-

Note: [\[constr\\_3233\]](#page-57-5) and [\[constr\\_3234\]](#page-58-1) shall be checked by the using module, e.g., the module that is not post-build capable shall assure that the value of the post-build

> + symbolicNameValue :Boolean + withAuto :Boolean [0..1]

EcucAddInfoParamDef

EcucEnumerationParamDef

EcucLinkerSymbolDef

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucCommonAttributes

EcucParameterDef

«atpVariation» EcucAbstractStringParamDef + defaultValue :VerbatimString [0..1] + maxLength :PositiveInteger [0..1] + minLength :PositiveInteger [0..1] + regularExpression :RegularExpression [0..1] Identifiable

EcucEnumerationLiteralDef + origin :String

«primitive» RegularExpression

«primitive» Identifier + namePattern :String [0..1]

+defaultValue 0..1

+literal «atpSplitable» 0..\*

<span id="page-58-0"></span>EcucStringParamDef EcucFunctionNameDef

**Figure 2.9: Class diagram for parameter definition**

— AUTOSAR CONFIDENTIAL —

EcucMultilineStringParamDef

to [VariantLinkTime](#page-54-5)/[VariantPostBuild](#page-54-6), respectively. c*()*

parameters used from other modules is not changed.

EcucContainerDef

EcucFloatParamDef

+parameter «atpSplitable» \*

«atpVariation» + defaultValue :Float [0..1] + max :Limit [0..1] + min :Limit [0..1]

EcucIntegerParamDef

+ defaultValue :UnlimitedInteger [0..1] + max :UnlimitedInteger [0..1] + min :UnlimitedInteger [0..1]

«primitive» VerbatimString + xmlSpace :XmlSpaceEnum [0..1] tags xml.xsd.customType = VERBATIM-STRING

«atpVariation»

xml.xsd.type = string xml.xsd.whiteSpace = preserve

EcucBooleanParamDef

EcucParamConfContainerDef

+ defaultValue :Boolean [0..1]A

«atpVariation»

59 of 292

tively. c*()*

*Class* **EcucParameterDef (abstract)**

derivation [EcucDerivation](#page-90-1)

<span id="page-59-1"></span>symbolicN ameValue

60 of 292

[Specification](#page-90-1)

<span id="page-59-0"></span>types defined as subclasses.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter

Boolean 1 attr Specifies that this parameter's value is used,

these values.

**Table 2.15: EcucParameterDef**

The use-case for the attribute [symbolicNameValue](#page-59-1) is described in section [2.3.6.5.](#page-81-0)

In the next sections the different parameter types will be described in detail. The ex-

— AUTOSAR CONFIDENTIAL —

The use-case for the attribute [withAuto](#page-59-2) is described in section [3.4.1.](#page-181-0)

amples for the individual parameters are taken from figure [2.10.](#page-60-2)

parameter to "true".

<span id="page-59-2"></span>withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value

0..1 aggr A derivation of a Configuration Parameter value

to specify the computational rules.

specification for more details.

can be specified by an informal Calculation Formula or by a formal language that can be used

a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc

implicit updated values might require a

together with the aggregating container, to derive

side to specify this parameter value as "AUTO".

If withAuto is "true" it shall be possible to set the "isAutoValue" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These

re-generation of other modules which reference

If withAuto is "false" it shall not be possible to set the "isAutoValue" attribute of the respective

If withAuto is not present the default is "false".

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2)

EepJobEndNotification :EcucFunctionNameDef defaultValue = Eep\_JobEndNotification

RtePimInitialisationSymbol :EcucLinkerSymbolDef defaultValue = MyPimInitValuesLightMaster

DiagnosticTesterMessage :EcucAddInfoParamDef

RTE\_DEV\_ERROR\_DETECT : EcucBooleanParamDef defaultValue = false

> CompatibilityMode : EcucEnumerationLiteralDef

<span id="page-60-0"></span>**2.3.5.1 Boolean Type**

the parameter. c*()*

handling. c*()*

the semantic of:

• 1 / 0

61 of 292

• ON / OFF

[\[TPS\\_ECUC\\_02127\]](#page-60-3).

• ENABLE / DISABLE

BooleanLiteral true /false by the formula processor.

that true evaluates to 1 and false to 0 (see [\[7\]](#page-12-6) for more details).

PositionInTask : EcucIntegerParamDef defaultValue = 0 max = 255 min = 0

<span id="page-60-2"></span>VendorMode : EcucEnumerationLiteralDef

RteGenerationMode : EcucEnumerationParamDef defaultValue = CompatibilityMode

+literal +literal

SchedulingPeriod : EcucFloatParamDef defaultValue = 0.01 max = 10 min = 0

**Figure 2.10: Example of parameter definitions using different types**

**[TPS\_ECUC\_02026] [EcucBooleanParamDef](#page-61-4) properties** d With the [Ecuc-](#page-61-4)[BooleanParamDef](#page-61-4) parameter a 'true' or 'false' parameter can be specified. The only additional attribute is the [defaultValue](#page-61-5) which may be specified while defining

<span id="page-60-3"></span>**[TPS\_ECUC\_02127] Possible values for [EcucBooleanParamDef](#page-61-4) parameters** d The alternative representation of 'true' and 'false' are '1' and '0' which allows the usage of a numerical representation of the value in order to be computed in the variant

This parameter can also be used for other 'boolean'-type configuration parameters with

even if the ECU Configuration Values are restricted as described in

Please note that the representation of an boolean parameter value or an attribute which supports atpVariation as true / false already requires the processing of the

On the ECU Configuration Value description side boolean parameter values are represented as [EcucNumericalParamValue](#page-128-1)s (see chapter [2.4.4.2\)](#page-128-0). The attribute "value" in the [EcucNumericalParamValue](#page-128-1) supports atpVariation and therefore the BooleanLiteral true /false is supported by the formula language as well. Please note

<span id="page-60-1"></span>**[TPS\_ECUC\_02111] Variable default value in [EcucBooleanParamDef](#page-61-4)** d The attribute [defaultValue](#page-61-5) of [EcucBooleanParamDef](#page-61-4) is subject to variant handling (see

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

section [2.3.4.1\)](#page-45-1). The value can be computed using the variant handling mechanism. c

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

> Boolean 0..1 attr Default value of the boolean configuration parameter.

> > **Table 2.16: EcucBooleanParamDef**

Example [2.11](#page-61-6) shows the ECUC Parameter definition XML file. The corresponding

<span id="page-61-3"></span>**[TPS\_ECUC\_02027] [EcucIntegerParamDef](#page-63-2) properties** d With the [EcucInte](#page-63-2)[gerParamDef](#page-63-2) parameter a signed/unsigned whole number can be specified. With the additional attributes [min](#page-63-3) and [max](#page-63-4) the range of this parameters values in the ECU Configuration Value description can be limited[14](#page-61-7). Also the [defaultValue](#page-63-5) can be

<span id="page-61-1"></span>**[TPS\_ECUC\_02114] Variable default value in [EcucIntegerParamDef](#page-63-2)** d The attribute [defaultValue](#page-63-5) of [EcucIntegerParamDef](#page-63-2) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The value can be computed using the variant handling mechanism. c

<span id="page-61-7"></span><sup>14</sup>The [min](#page-63-3) and [max](#page-63-4) values are defined optional, however in the 'Vendor Specific Module Definition'

— AUTOSAR CONFIDENTIAL —

<span id="page-61-6"></span>ECUC Value description XML file extract is shown in example [2.37.](#page-129-1)

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-20-8)

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpVariation

*[\(RS\\_ECUC\\_00083\)](#page-20-8)*

<span id="page-61-5"></span>defaultValu

**Example 2.11**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

specified. c*[\(SRS\\_BSW\\_00393\)](#page-20-9)*

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

<span id="page-61-0"></span>**2.3.5.2 Integer Type**

<span id="page-61-2"></span>*[\(RS\\_ECUC\\_00083\)](#page-20-8)*

62 of 292

these values are mandatory.

e

*Class* **EcucBooleanParamDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-61-4"></span>**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

**[TPS\_ECUC\_02116] Variable min, max values in [EcucIntegerParamDef](#page-63-2)** d The attributes [min](#page-63-3) and [max](#page-63-4) of [EcucIntegerParamDef](#page-63-2) are subject to variant handling (see section [2.3.4.1\)](#page-45-1). The values can be computed using the variant handling mecha-

The value range of the [EcucIntegerParamDef](#page-63-2) has two use-cases, signed and un-

<span id="page-62-2"></span>**[TPS\_ECUC\_02072] Signed [EcucIntegerParamDef](#page-63-2) value range** d If a signed value is represented the [min](#page-63-3) value can be down to -9223372036854775808 and

**[TPS\_ECUC\_02073] Unsigned [EcucIntegerParamDef](#page-63-2) value range** d If an unsigned value is represented the [min](#page-63-3) value can be down to 0 and the [max](#page-63-4) value can be

<span id="page-62-1"></span>**[TPS\_ECUC\_06032] Min and max values in [EcucIntegerParamDef](#page-63-2)** d The [max](#page-63-4) value must be equal or bigger than the [min](#page-63-3) value and the [min](#page-63-3) value must be equal or

**[TPS\_ECUC\_02074] +/- sign in the [EcucNumericalParamValue](#page-128-1) is optional** d If the optional +/- sign in the [EcucNumericalParamValue](#page-128-1) is omitted, "+" is assumed.

<span id="page-62-0"></span>**[TPS\_ECUC\_03040] The value of an [EcucNumericalParamValue](#page-128-1) shall be unambiguously an integer value** d The value of an [EcucNumericalParamValue](#page-128-1) shall be specified such that it is unambiguously an integer value. In particular the result of the

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[NumericalValueVariationPoint](#page-281-1) shall yield an integer, not a float. c*()*

nism. c*[\(RS\\_ECUC\\_00084\)](#page-20-10)*

less than the [max](#page-63-4) value. c*()*

c*()*

63 of 292

signed, which both have to fit in a 64-bit number space.

the [max](#page-63-4) value can be up to 9223372036854775807. c*()*

up to 18446744073709551615 (in hex 0xFFFFFFFFFFFFFFFF). c*()*

*Class* **EcucIntegerParamDef**

<span id="page-63-5"></span>defaultValu

**Example 2.12**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

<span id="page-63-0"></span>**2.3.5.3 Float Type**

64 of 292

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

e

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

<span id="page-63-4"></span>max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

<span id="page-63-3"></span>min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

**Table 2.17: EcucIntegerParamDef**

Example [2.12](#page-63-6) shows the ECUC Parameter definition XML file. The corresponding

<span id="page-63-1"></span>**[TPS\_ECUC\_02028] [EcucFloatParamDef](#page-64-3) properties** d To be able to specify parameters with floating number values the [EcucFloatParamDef](#page-64-3) can be used. The

— AUTOSAR CONFIDENTIAL —

<span id="page-63-6"></span>ECUC Value description XML file extract is shown in example [2.38.](#page-129-2)

UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-20-8)

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-20-10)

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-20-10)

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

*Note* Configuration parameter type for Integer.

*Attribute Type Mul. Kind Note*

<span id="page-63-2"></span>**Tags:** xml.sequenceOffset=0

additional attributes [min](#page-65-0), [max](#page-65-1) and [defaultValue](#page-65-2) can be specified as well[15](#page-64-4)

<span id="page-64-1"></span>**[TPS\_ECUC\_02115] Variable default value in [EcucFloatParamDef](#page-64-3)** d The attribute [defaultValue](#page-65-2) of [EcucFloatParamDef](#page-64-3) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The value can be computed using the variant handling mechanism. c

<span id="page-64-2"></span>**[TPS\_ECUC\_02117] Variable min, max values in [EcucFloatParamDef](#page-64-3)** d The attributes [min](#page-65-0) and [max](#page-65-1) of [EcucFloatParamDef](#page-64-3) are subject to variant handling (see section [2.3.4.1\)](#page-45-1). The values can be computed using the variant handling mechanism.

<span id="page-64-5"></span>**[TPS\_ECUC\_06033] Min and max values in [EcucFloatParamDef](#page-64-3)** d The [max](#page-65-1) value must be equal or bigger than the [min](#page-65-0) value and the [min](#page-65-0) value must be equal or less

<span id="page-64-6"></span>**[TPS\_ECUC\_06034] Special float values** d The notation of the special float values

<span id="page-64-0"></span>**[TPS\_ECUC\_06087] INF and -INF allowed as defaultValue in EcucFloatParamDef** d The special float values INF and -INF are allowed to be specified as [defaultValue](#page-65-2)

**[TPS\_ECUC\_02075] Representation of [EcucFloatParamDef](#page-64-3)s** d For the representation the IEEE double-precision 64-bit floating point of the *IEEE 754-*

Float values that exist on a target ECU which does not support 64 bit have to be converted to the nearest approximation of the value in float 32 for the target. In AUTOSAR

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

<span id="page-64-4"></span><sup>15</sup>The [min](#page-65-0) and [max](#page-65-1) values are defined optional, however in the 'Vendor Specific Module Definition'

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

"Not a Number" and positive/negative "infinity" shall be:

of [EcucFloatParamDef](#page-64-3) c*[\(RS\\_ECUC\\_00050\)](#page-19-5)*

XML the value shall be kept in 64 bit representation.

*Note* Configuration parameter type for Float.

<span id="page-64-3"></span>**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*1985* standard [\[10\]](#page-12-9) is used. c*()*

*Class* **EcucFloatParamDef**

these values are mandatory.

65 of 292

*[\(SRS\\_BSW\\_00393\)](#page-20-9)*

*[\(RS\\_ECUC\\_00083\)](#page-20-8)*

c*[\(RS\\_ECUC\\_00084\)](#page-20-10)*

than the [max](#page-65-1) value. c*()*

• NaN

• INF

• -INF

c*()*

AUTOSAR CP Release 4.3.1

. c

Float 0..1 attr Default value of the float configuration parameter.

<span id="page-65-1"></span>max [Limit](#page-278-0) 0..1 attr Max value allowed for the parameter defined.

<span id="page-65-0"></span>min [Limit](#page-278-0) 0..1 attr Min value allowed for the parameter defined.

**Table 2.18: EcucFloatParamDef**

<span id="page-65-4"></span>**[TPS\_ECUC\_06082] Definition of interval type for [EcucFloatParamDef](#page-64-3).[min](#page-65-0) and [EcucFloatParamDef](#page-64-3).[max](#page-65-1)** d The attributes [EcucFloatParamDef](#page-64-3).[min](#page-65-0) and [EcucFloatParamDef](#page-64-3).[max](#page-65-1) are used to define the usable interval of the respective [EcucFloatParamDef](#page-64-3). The interval itself may on both ends be defined as either

• closed: the provided value is included in the interval. This is expressed by setting the attribute [min](#page-65-0).[intervalType](#page-278-1) resp. [max](#page-65-1).[intervalType](#page-278-1) to [Interval-](#page-278-2)

• open: the provided value in not included in the interval. This is expressed by setting the attribute [min](#page-65-0).[intervalType](#page-278-1) resp. [max](#page-65-1).[intervalType](#page-278-1) to [Inter-](#page-278-2)

<span id="page-65-5"></span>**[TPS\_ECUC\_06083] Attribute [EcucFloatParamDef](#page-64-3).[min](#page-65-0).[intervalType](#page-278-1) is not defined** d If the attribute [min](#page-65-0).[intervalType](#page-278-1) is not defined then a closed interval

<span id="page-65-6"></span>**[TPS\_ECUC\_06084] Attribute [EcucFloatParamDef](#page-64-3).[max](#page-65-1).[intervalType](#page-278-1) is not defined** d If the attribute [max](#page-65-1).[intervalType](#page-278-1) is not defined then a closed interval

Example [2.13](#page-65-3) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-20-8)

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-20-10)

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-20-10)

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

*Attribute Type Mul. Kind Note*

[TypeEnum](#page-278-2).[closed](#page-278-3).

[valTypeEnum](#page-278-2).[open](#page-278-4).

is implicitly assumed for [EcucFloatParamDef](#page-64-3).[min](#page-65-0). c*()*

is implicitly assumed for [EcucFloatParamDef](#page-64-3).[max](#page-65-1). c*()*

**<SHORT-NAME>**SchedulingPeriod**</SHORT-NAME>**

<span id="page-65-3"></span>ECUC Value description XML file extract is shown in example [2.39.](#page-129-3)

c*()*

**Example 2.13**

66 of 292

**<ECUC-FLOAT-PARAM-DEF>**

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

<span id="page-65-2"></span>defaultValu

e

**<DEFAULT-VALUE>**NaN**</DEFAULT-VALUE> <MAX INTERVAL-TYPE=**"CLOSED"**>**80**</MAX> <MIN INTERVAL-TYPE=**"OPEN"**>**0**</MIN>**

<span id="page-66-4"></span>**[TPS\_ECUC\_02029] Subclasses of [EcucAbstractStringParamDef](#page-66-2)** d The subclasses of the class [EcucAbstractStringParamDef](#page-66-2) provide means to specify strings in the ECUC Value description. Additionally an optional [defaultValue](#page-66-3) can

<span id="page-66-1"></span>**[TPS\_ECUC\_02112] Variable default value in [EcucAbstractStringParamDef](#page-66-2)** d The attribute [defaultValue](#page-66-3) of [EcucAbstractStringParamDef](#page-66-2) and its subclasses is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The value can be computed

<span id="page-66-5"></span>**[TPS\_ECUC\_06035] Regular expression** d The regular expression is provided ac-

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef, FunctionNameDef and MultilineStringParamDefs.

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

**Table 2.19: EcucAbstractStringParamDef**

— AUTOSAR CONFIDENTIAL —

[VerbatimString](#page-289-0) 0..1 attr Default value of the string configuration parameter.

0..1 attr This represents the regular expression which shall

<span id="page-66-2"></span>be used to validate the string parameter value.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

using the variant handling mechanism. c*[\(RS\\_ECUC\\_00083\)](#page-20-8)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Class* **atpVariation EcucAbstractStringParamDef (abstract)**

**Tags:** vh.latestBindingTime=codeGenerationTime

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

cording to the Generic Structure Template [\[7\]](#page-12-6). c*()*

atpVariation: [RS\_ECUC\_0083]

*Attribute Type Mul. Kind Note*

RegularExpress

ion

**</ECUC-FLOAT-PARAM-DEF>**

<span id="page-66-0"></span>**2.3.5.4 String Parameter**

be provided. c*()*

<span id="page-66-3"></span>defaultValu

regularExp ression

67 of 292

e

*Class* **atpVariation EcucStringParamDef**

**Tags:** xml.sequenceOffset=0

*Note* Configuration parameter type for String.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-67-1"></span>software and are not subject to configuration. c*()*

[Referrable](#page-284-0)

[Referrable](#page-284-0)

<span id="page-67-0"></span>**2.3.5.5 Linker Symbol Parameter**

characters:

68 of 292

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Class* **atpVariation EcucMultilineStringParamDef** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, AtpDefinition, [EcucAbstractStringParamDef,](#page-66-2) [EcucCommonAttributes,](#page-49-1)

<span id="page-67-5"></span><span id="page-67-4"></span>**Table 2.20: EcucStringParamDef**

**Table 2.21: EcucMultilineStringParamDef**

<span id="page-67-3"></span>**[TPS\_ECUC\_06006] [EcucLinkerSymbolDef](#page-68-1) properties** d When a parameter represents a linker symbol in the configured software the [EcucLinkerSymbolDef](#page-68-1) shall be used. The actual values of the symbol defined will be specified by the implementing

**[TPS\_ECUC\_02030] Programming language identifier limitations** d The restriction on the [defaultValue](#page-66-3) and the value of a [EcucLinkerSymbolDef](#page-68-1) and its subclass are the common programming language identifier limitations: start with a letter or a special character (sc) followed by upper- and lower-case letters, digits and special

<span id="page-67-2"></span>**[TPS\_ECUC\_02031] Restriction on the length of [EcucLinkerSymbolDef](#page-68-1) values and defaultValue** d The restriction on the length of the default value and the value of

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

The class [EcucLinkerSymbolDef](#page-68-1) does not introduce any additional attributes.

identifier := (letter | sc) ( letter | digit | sc )\*

where letter is [a-z] or [A-Z], sc is ( \_ | . | \$ | % ) and digit is [0-9]. c*()*

a [EcucLinkerSymbolDef](#page-68-1) is set to 255 characters. c*()*

*Note* Configuration parameter type for multiline Strings (including "carriage return"). *Base* ARObject, AtpDefinition, [EcucAbstractStringParamDef,](#page-66-2) [EcucCommonAttributes,](#page-49-1)

[EcucDefinitionElement,](#page-46-2) [EcucParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

[EcucDefinitionElement,](#page-46-2) [EcucParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

The [EcucLinkerSymbolDef](#page-68-1) in fact represents the C-compiler symbol which later is translated into a linker symbol. With this element the usage of the external declara-

*Note* Configuration parameter type for Linker Symbol Names like those used to specify

*Base* ARObject, AtpDefinition, [EcucAbstractStringParamDef,](#page-66-2) [EcucCommonAttributes,](#page-49-1)

<span id="page-68-1"></span>**Table 2.22: EcucLinkerSymbolDef**

Example [2.14](#page-68-2) shows the ECUC Parameter definition XML file. The corresponding

**<DEFAULT-VALUE>**MyPimInitValuesLightMaster**</DEFAULT-VALUE>**

**[TPS\_ECUC\_02033] [EcucFunctionNameDef](#page-68-3) properties** d When a parameter represents a function name in the configured software the [EcucFunctionNameDef](#page-68-3) shall be used. With this feature functions (like callbacks) can be specified. The class [Ecuc-](#page-68-3)

*Note* Configuration parameter type for Function Names like those used to specify callback

**Table 2.23: EcucFunctionNameDef**

— AUTOSAR CONFIDENTIAL —

[EcucDefinitionElement,](#page-46-2) [EcucParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

<span id="page-68-3"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Base* ARObject, AtpDefinition, [EcucAbstractStringParamDef,](#page-66-2) [EcucCommonAttributes,](#page-49-1)

[FunctionNameDef](#page-68-3) does not introduce any additional attributes. c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[EcucDefinitionElement,](#page-46-2) [EcucParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

tion of symbols (e.g. variables, constants) is possible.

*Class* **atpVariation EcucLinkerSymbolDef**

*Attribute Type Mul. Kind Note* – – – – –

[Referrable](#page-284-0)

**Example 2.14**

**<ECUC-LINKER-SYMBOL-DEF>**

**</ECUC-LINKER-SYMBOL-DEF>**

**<ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

**</ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

<span id="page-68-0"></span>**2.3.5.6 Function Name Parameter**

functions.

[Referrable](#page-284-0)

69 of 292

**<ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

**</ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

*Class* **atpVariation EcucFunctionNameDef**

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

memory locations of variables and constants.

<span id="page-68-2"></span>ECUC Value description XML file extract is shown in example [2.34.](#page-128-2)

**<SHORT-NAME>**RtePimInitializationSymbol**</SHORT-NAME>**

Example [2.15](#page-69-1) shows the ECUC Parameter definition XML file. The corresponding

<span id="page-69-5"></span>**[TPS\_ECUC\_06075] [EcucFunctionNameDef](#page-68-3) shall represent a valid C Identifier** d The defaultValue and the value of a [EcucFunctionNameDef](#page-68-3) shall follow the pattern

**[TPS\_ECUC\_02034] [EcucEnumerationParamDef](#page-69-2) properties** d When the parameter can be one choice of several possibilities the [EcucEnumerationParamDef](#page-69-2) shall be used. It defines the parameter that will hold the actual value and may also define

The specification of variable default value for the enumeration is currently not sup-

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

[Identifier](#page-277-0) 0..1 attr Default value of the enumeration configuration

the category

— AUTOSAR CONFIDENTIAL —

<span id="page-69-2"></span>parameter. This string needs to be one of the

enumeration parameter. This aggregation is optional if the surrounding EcucModuleDef has

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

literals specified for this enumeration.

then this aggregation is mandatory.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

\* aggr Aggregation on the literals used to define this

<span id="page-69-1"></span>ECUC Value description XML file extract is shown in example [2.35.](#page-128-3)

**<DEFAULT-VALUE>**Eep\_JobEndNotification**</DEFAULT-VALUE>**

[a-zA-Z\_][a-zA-Z0-9\_]\* defined in the context of the [CIdentifier](#page-268-0). c*()*

**<SHORT-NAME>**EepJobEndNotification**</SHORT-NAME>**

**<ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**</ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**<ECUC-FUNCTION-NAME-DEF-VARIANTS>**

**</ECUC-FUNCTION-NAME-DEF-VARIANTS>**

**Example 2.15**

ported.

<span id="page-69-3"></span>defaultValu

<span id="page-69-4"></span>literal [EcucEnumerati](#page-70-1)

[onLiteralDef](#page-70-1)

e

70 of 292

**<ECUC-FUNCTION-NAME-DEF>**

**</ECUC-FUNCTION-NAME-DEF>**

<span id="page-69-0"></span>**2.3.5.7 Enumeration Parameter**

the [defaultValue](#page-69-3) for the enumeration. c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Configuration parameter type for Enumeration.

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Class* **EcucEnumerationParamDef**

*Attribute Type Mul. Kind Note*

able choice there needs to be one [literal](#page-69-4) defined. c*()*

[Identifiable](#page-275-0) is used to define the [literal](#page-69-4)s. c*()*

to the users, see also requirement [\[TPS\\_ECUC\\_02088\]](#page-232-2).

<span id="page-70-2"></span>[literal](#page-69-4) at the side of the [EcucEnumerationLiteralDef](#page-70-1).

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Configuration parameter type for enumeration literals definition. *Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

<span id="page-70-0"></span>**2.3.5.8 Enumeration Literal Definition**

[Identifier](#page-277-0). c*()*

'VendorXYZ\_v1.3'). c*()*

ecucCond [EcucConditionS](#page-103-0)

71 of 292

[pecification](#page-103-0)

*Class* **EcucEnumerationLiteralDef**

*Attribute Type Mul. Kind Note*

**Table 2.24: EcucEnumerationParamDef**

**[TPS\_ECUC\_02035] Available choices of [EcucEnumerationParamDef](#page-69-2)s are defined by aggregated [literal](#page-69-4)s** d To provide the available choices for the [EcucEnu](#page-69-2)[merationParamDef](#page-69-2) the [EcucEnumerationLiteralDef](#page-70-1) is used. For each avail-

**[TPS\_ECUC\_02036] The shortName of an [EcucEnumerationLiteralDef](#page-70-1) is used to define the literal** d For the text used to define the [EcucEnumerationLit](#page-70-1)[eralDef](#page-70-1) no additional attribute is needed because the [shortName](#page-285-0) inherited from

**[TPS\_ECUC\_02054] Allowed literal strings** d For the allowed string in [shortName](#page-285-0) the restrictions apply as defined in the Generic Structure Template [\[7\]](#page-12-6), in the primitive

This basically restricts the [shortName](#page-285-0) to only containing the characters [a-zA-Z][a-zA-Z0-9\_] and have a maximum length of 128 characters. If a more human readable text shall be provided the [longName](#page-279-1) can be used which has much more freedom. This requires that configuration tools will show the optional [longName](#page-279-1)

The relationship between the [EcucEnumerationParamDef](#page-69-2) and the available [Ecu](#page-70-1)[cEnumerationLiteralDef](#page-70-1) is established using aggregations with the role name

**[TPS\_ECUC\_02131] Origin information in literal definitions** d Each [EcucEnu](#page-70-1)[merationLiteralDef](#page-70-1) has to provide information on its [origin](#page-49-5), which contains a string describing if the parameter is defined in the AUTOSAR standard ('AUTOSAR\_ECUC') or if the parameter is defined as a vendor specific parameter (e.g.

origin String 1 attr String specifying if this literal is an AUTOSAR

**Table 2.25: EcucEnumerationLiteralDef**

— AUTOSAR CONFIDENTIAL —

<span id="page-70-1"></span>0..1 aggr If it evaluates to true the literal definition shall be

standardized literal or if the literal is

definition shall be ignored.

vendor-specific.

processed as specified. Otherwise the literal

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Example [2.16](#page-71-0) shows the ECUC Parameter definition XML file. The corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-71-0"></span>ECUC Value description XML file extract is shown in example [2.36.](#page-128-4)

**<SHORT-NAME>**RteGenerationMode**</SHORT-NAME>**

**<SHORT-NAME>**VendorMode**</SHORT-NAME>**

**<SHORT-NAME>**CompatibilityMode**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Generate in Vendor Mode**</L-4>**

**<L-4 L=**"EN"**>**Generate in Compatibility Mode**</L-4>**

**<ECUC-ENUMERATION-LITERAL-DEF>**

**</ECUC-ENUMERATION-LITERAL-DEF> <ECUC-ENUMERATION-LITERAL-DEF>**

**</ECUC-ENUMERATION-LITERAL-DEF>**

**Example 2.16**

**<LITERALS>**

**<ECUC-ENUMERATION-PARAM-DEF>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**</ECUC-ENUMERATION-PARAM-DEF>**

**</LITERALS>**

72 of 292

<span id="page-72-4"></span>**[TPS\_ECUC\_02118] [EcucAddInfoParamDef](#page-72-2) properties** d The parameter [Ecu](#page-72-2)[cAddInfoParamDef](#page-72-2) is used to specify the need for formated text in the ECU Configuration Value description. The specification of the details on formated text can be

*Note* Configuration Parameter Definition for the specification of formatted text in the ECU

**Table 2.26: EcucAddInfoParamDef**

Example [2.17](#page-72-3) shows the ECUC Parameter definition XML file. The corresponding

There are six kinds of references available for the definition of configuration parameters

• Reference to other configuration containers within the ECU Configuration Value

• A choice in the referenced configuration container can be specified and the ECU Configuration Value description has the freedom (with restrictions) to choose to

• Entities outside the ECU Configuration Value description can be referenced when they have been specified in a different AUTOSAR Template (see section [2.3.6.3\)](#page-78-0).

• Entities outside the ECU Configuration Value description can be referenced using the instanceRef semantics defined in the Generic Structure Template [\[7\]](#page-12-6) (see

• A container can be referenced to achieve a symbolic name semantics (see sec-

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

which target type the reference is pointing to (see section [2.3.6.2\)](#page-76-0).

*Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Ecuc](#page-59-0) [ParameterDef,](#page-59-0) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

found in the AUTOSAR Generic Structure Template [\[7\]](#page-12-6). c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-72-3"></span>ECUC Value description XML file extract is shown in example [2.40.](#page-130-2)

**<SHORT-NAME>**DiagnosticTesterMessage**</SHORT-NAME>**

<span id="page-72-1"></span>**2.3.6 References in Parameter Definition**

description (see section [2.3.6.1\)](#page-74-0).

<span id="page-72-2"></span>Configuration Parameter Description.

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-72-0"></span>**2.3.5.9 AddInfo**

**Example 2.17**

**<ECUC-ADD-INFO-PARAM-DEF>**

**</ECUC-ADD-INFO-PARAM-DEF>**

referring to other entities.

section [2.3.6.4\)](#page-79-0).

tion [2.3.6.5\)](#page-81-0).

73 of 292

*Class* **EcucAddInfoParamDef**

EcucForeignReferenceDef + destinationType :String

EcucSymbolicNameReferenceDef

• Reference to a destination that is specified via destinationUri (see sec-

EcucAbstractReferenceDef

EcucInstanceReferenceDef + destinationContext :String + destinationType :String

EcucUriReferenceDef

«atpUriDef»

+destinationUriDef 1..\*

+destinationUri 1

«atpUriDef» +destinationUri 0..\*

EcucAbstractExternalReferenceDef

Identifiable EcucDestinationUriDef

ARElement AtpBlueprint AtpBlueprintable EcucDestinationUriDefSet

«atpUriDef»

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucReferenceDef

«atpUriDef»

EcucDefinitionElement

+destination 1

EcucChoiceContainerDef

+choice \* «atpSplitable»

> <span id="page-73-0"></span>+destination 1

configuration container later in the ECU Configuration Value description. c*()*

**Figure 2.11: Class diagram for parameter references**

**[TPS\_ECUC\_02037] [EcucAbstractReferenceDef](#page-74-2) properties** d The abstract class [EcucAbstractReferenceDef](#page-74-2) is used to specify the common parts of all reference definitions. [EcucAbstractReferenceDef](#page-74-2) is an [Identifiable](#page-275-0) so it is mandatory to give each reference definition a name. Also [EcucAbstractRefer](#page-74-2)[enceDef](#page-74-2) is inheriting from [EcucDefinitionElement](#page-46-2) so for each reference definition it can be specified how many such references might be present in the same

— AUTOSAR CONFIDENTIAL —

EcucContainerDef + postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

The metamodel of those references is shown in figure [2.11.](#page-73-0)

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue :Boolean [0..1]

EcucChoiceReferenceDef

«atpUriDef» +destination \*

EcucParamConfContainerDef

«atpSplitable»

+subContainer \*

tion [2.3.6.6\)](#page-84-0).

+reference \*

«atpSplitable»

74 of 292

AUTOSAR CP Release 4.3.1

EcucCommonAttributes

*Class* **EcucAbstractReferenceDef (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

<span id="page-74-5"></span>requiresSy mbolicNam eValue

<span id="page-74-0"></span>**2.3.6.1 Reference**

75 of 292

*Class* **EcucAbstractInternalReferenceDef (abstract)**

*Class* **EcucAbstractExternalReferenceDef (abstract)**

AUTOSAR Template).

*Attribute Type Mul. Kind Note* – – – – –

used. c*[\(RS\\_ECUC\\_00072,](#page-19-14) [SRS\\_BSW\\_00395\)](#page-20-11)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Common class to gather the attributes for the definition of references. *Base* ARObject, AtpDefinition, [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2)

<span id="page-74-3"></span><span id="page-74-2"></span>**Table 2.27: EcucAbstractReferenceDef**

*Note* Common abstract class to gather attributes for internal references (where the destination is located in the Ecu Configuration Description).

*Base* ARObject, AtpDefinition, [EcucAbstractReferenceDef,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [Ecuc](#page-46-2) [DefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

**Table 2.28: EcucAbstractInternalReferenceDef**

destination is not located in the ECU Configuration Description but in an another

*Note* Common abstract class to gather attributes for external references (where the

*Base* ARObject, AtpDefinition, [EcucAbstractReferenceDef,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [Ecuc](#page-46-2) [DefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

**Table 2.29: EcucAbstractExternalReferenceDef**

<span id="page-74-1"></span>**[TPS\_ECUC\_02039] References between containers are established with the [EcucReferenceDef](#page-75-0)** d The [EcucReferenceDef](#page-75-0) is used to establish references from one [EcucParamConfContainerDef](#page-40-1) to one other specific [EcucParamConf-](#page-40-1)[ContainerDef](#page-40-1) or [EcucChoiceContainerDef](#page-42-1) within the same ECU Configuration Value description. For this purpose an object representing the reference has to be

**[TPS\_ECUC\_02038] Destination of [EcucReferenceDef](#page-75-0) and [EcucChoiceRefer](#page-76-1)[enceDef](#page-76-1)s is the [EcucContainerDef](#page-37-0)** d The [destination](#page-75-1) for the [EcucRefer-](#page-75-0)

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr If this attribute is set to true the implementation of

<span id="page-74-4"></span>TPS\_ECUC\_02108.

the reference is done using a Symbolic Name defined by the referenced container according to

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

[enceDef](#page-75-0) and the [EcucChoiceReferenceDef](#page-76-1) is both the [EcucContainerDef](#page-37-0). So it is not possible to reference to a specific [EcucParameterDef](#page-59-0), [EcucReferenceDef](#page-75-0)

The reason is that there is no use-case where a direct reference to a parameter would

*Note* Specify references within the ECU Configuration Description between parameter

*Base* ARObject, AtpDefinition, [EcucAbstractInternalReferenceDef,](#page-74-3) [EcucAbstractReference](#page-74-2)

**Table 2.30: EcucReferenceDef**

The role name at the [EcucReferenceDef](#page-75-0) has to be [reference](#page-40-3) and the role name at the referenced container has to be [destination](#page-75-1) (see figure [2.12](#page-75-2) for an example).

> OsAppScheduleTableRef : EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 2.12: Example of an object diagram for a reference**

In the example in figure [2.12](#page-75-2) the 'OsApplication' is defined to contain references to the 'OsScheduleTable'. The references are called 'OsAppScheduleTableRef' and there can be several such references in the actual ECU Configuration Value description document. For the multiplicity of references the multiplicity definition on the [Ecu](#page-75-0)[cReferenceDef](#page-75-0) are relevant (in the example the [lowerMultiplicity](#page-47-1) is '0' and the [upperMultiplicity](#page-47-0) is '\*'). The multiplicity of the referenced container is not

In the ECU Configuration Parameter Definition XML file the [destination](#page-75-1) has to be identified unambiguously because the names of configuration parameters are not required to be unique throughout the whole ECU Configuration Parameter Definition. So there might be a parameter defined in the CAN-Driver with the same name as one parameter defined in the ADC-Driver. For this reason the containment hierarchy of the referenced configuration parameter has to be denoted in the definition XML file, as shown in example [2.18.](#page-76-2) In this example the referenced parameter will be found in

— AUTOSAR CONFIDENTIAL —

<span id="page-75-2"></span>+reference +destination

[Def,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

1 ref Exactly one reference to a parameter container is

OsScheduleTable : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

allowed as destination.

**Stereotypes:** atpUriDef

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

or [EcucModuleDef](#page-33-0). c*()*

*Class* **EcucReferenceDef**

<span id="page-75-1"></span>destination [EcucContainerD](#page-37-0) [ef](#page-37-0)

considered for references.

76 of 292

<span id="page-75-0"></span>containers.

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

> OsApplication : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

be needed.

the definition of the Os module directly in the AUTOSARParameterDefinition. The corresponding ECUC Value description XML file extract is shown in example [2.41.](#page-133-0)

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**OsAppScheduleTableRef**</SHORT-NAME>**

EcucDefs/Os/OsScheduleTable**</DESTINATION-REF>**

<span id="page-76-4"></span>**[TPS\_ECUC\_02040] [EcucChoiceReferenceDef](#page-76-1) properties** d With the [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) it is possible to define one reference where the destination is specified to be one of several possible kinds. To be able to define such a choice an object of the class [EcucChoiceReferenceDef](#page-76-1) has to be aggregated in a container with the role name [reference](#page-40-3) at the [EcucChoiceReferenceDef](#page-76-1) object. The [des](#page-76-3)[tination](#page-76-3)s of a [EcucChoiceReferenceDef](#page-76-1) may be [EcucParamConfContain-](#page-40-1)

*Note* Specify alternative references where in the ECU Configuration description only one of

*Base* ARObject, AtpDefinition, [EcucAbstractInternalReferenceDef,](#page-74-3) [EcucAbstractReference](#page-74-2)

**Table 2.31: EcucChoiceReferenceDef**

All the available choices are connected via associations with the role name [destina-](#page-76-3)

— AUTOSAR CONFIDENTIAL —

[Def,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

<span id="page-76-1"></span>\* ref All the possible parameter containers for the reference are specified.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpUriDef

<span id="page-76-2"></span>**Example 2.18**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

<span id="page-76-0"></span>**2.3.6.2 Choice Reference**

[erDef](#page-40-1) and [EcucChoiceContainerDef](#page-42-1). c*()*

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[tion](#page-76-3) at the referenced object (see example in figure [2.13\)](#page-77-0).

the specified references will actually be used.

*Class* **EcucChoiceReferenceDef**

<span id="page-76-3"></span>destination [EcucContainerD](#page-37-0) [ef](#page-37-0)

77 of 292

SpiCsDirect : EcucParamConfContainerDef

PortPin : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PortPinMode : EcucChoiceReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference

<span id="page-77-0"></span>+destination +destination +destination

AdcChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 2.13: Example of an object diagram for a choice reference**

In this example an actual instance of the 'PortPinMode' container can reference one of the three defined containers. Once again the multiplicity is defined by the [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) (here the default '1' for lower and upper) and the multiplicities

Also the destination needs to be defined unambiguously in the ECU Configuration Parameter Definition XML file like shown in example [2.19.](#page-77-1) The corresponding ECUC

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

In the ECU Configuration Value description the actual choice will be taken and there

.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-77-2"></span><sup>16</sup>The [EcucDefinitionElement](#page-46-2) is used to specify the possible occurrences of each reference later in the ECU Configuration Description. The [EcucChoiceReferenceDef](#page-76-1) specifies multiple possible destinations for one reference but later in the ECU Configuration Value description there can only be exactly one destination described. So the freedom of multiple destinations is only available on the definition of references, if several containers need to be referenced the [EcucDefinitionElement](#page-46-2)

of the referenced containers are not relevant for choice references.

<span id="page-77-1"></span>Value description XML file extract is shown in example [2.42.](#page-134-2)

/Can/CanDrvCanController**</DESTINATION-REF>**

/Adc/AdcChannel**</DESTINATION-REF>**

/Spi/SpiCsDirect**</DESTINATION-REF>**

has to be set to more than 1, even for the [EcucChoiceReferenceDef](#page-76-1).

CanDrvCanController : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Example 2.19**

78 of 292

**<ECUC-CHOICE-REFERENCE-DEF>**

**<DESTINATION-REFS>**

**</DESTINATION-REFS> </ECUC-CHOICE-REFERENCE-DEF>**

**<SHORT-NAME>**PortPinMode**</SHORT-NAME>**

will be only one reference destination left[16](#page-77-2)

<span id="page-78-5"></span>**[TPS\_ECUC\_02041] [EcucForeignReferenceDef](#page-78-1) properties** d To be able to reference to descriptions of other AUTOSAR templates the parameter definition [EcucFor](#page-78-1)[eignReferenceDef](#page-78-1) is used. With the attribute [destinationType](#page-78-2) the type of the

*Note* Specify a reference to an XML description of an entity described in another

*Base* ARObject, AtpDefinition, [EcucAbstractExternalReferenceDef,](#page-74-4) [EcucAbstract](#page-74-2)

[ReferenceDef,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0)

**Table 2.32: EcucForeignReferenceDef**

**[TPS\_ECUC\_02042] Specification of the [destinationType](#page-78-2) in a [EcucForeign-](#page-78-1)[ReferenceDef](#page-78-1)** d Since the AUTOSAR Generic Structure Template [\[7\]](#page-12-6) requires the class names of all [Identifiable](#page-275-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name of the referenced class in the [destinationType](#page-78-2), as shown in example [2.20.](#page-78-3) c*()*

> SystemFrame : EcucForeignReferenceDef destinationType = FRAME

**Figure 2.14: Example of an object diagram for a foreign reference**

In the example in figure [2.14](#page-78-4) the reference is defined to be pointing to a description of a [Frame](#page-273-0). The [Frame](#page-273-0) is defined in the System Template metamodel [\[2\]](#page-12-1) and is derived from [Identifiable](#page-275-0). The corresponding ECUC Value description XML file extract is

— AUTOSAR CONFIDENTIAL —

<span id="page-78-4"></span>+reference

String 1 attr The type in the AUTOSAR Metamodel to which

<span id="page-78-1"></span>instance this reference is allowed to point to.

System template

CoreCommunication::Frame + frameLength :Integer

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

FibexElement

<span id="page-78-0"></span>**2.3.6.3 Foreign Reference**

<span id="page-78-2"></span>destination Type

referenced entity has to be specified. c*()*

AUTOSAR template.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Class* **EcucForeignReferenceDef**

FrameMapping : EcucParamConfContainerDef

<span id="page-78-3"></span>shown in example [2.43.](#page-134-3)

**<ECUC-FOREIGN-REFERENCE-DEF>**

**</ECUC-FOREIGN-REFERENCE-DEF>**

**<SHORT-NAME>**SystemFrame**</SHORT-NAME>**

**<DESTINATION-TYPE>**FRAME**</DESTINATION-TYPE>**

**Example 2.20**

79 of 292

**[TPS\_ECUC\_02060] [EcucInstanceReferenceDef](#page-79-1) properties** d To be able to reference to descriptions of other AUTOSAR templates with the instanceRef semantic[s](#page-79-2) [17](#page-79-2) the parameter definition [EcucInstanceReferenceDef](#page-79-1) is used. With the attribute [destinationType](#page-79-3) the type of the referenced entity has to be specified. With the

<span id="page-79-5"></span>**[TPS\_ECUC\_02082] Specification of the [destinationType](#page-79-3) in a [EcucIn](#page-79-1)[stanceReferenceDef](#page-79-1)** d The string entered as [destinationType](#page-79-3) shall have the name of a M2 class defined in the metamodel [\[11\]](#page-12-10) under 'M2::AUTOSAR Templates' as it is represented in the XML-Schema [\[12\]](#page-12-11) and the referenced class needs to be derived (directly or indirectly) from [Identifiable](#page-275-0). In the generated Parameter Defi-

<span id="page-79-6"></span>**[TPS\_ECUC\_02083] Specification of the [destinationContext](#page-79-4) in a [EcucIn](#page-79-1)[stanceReferenceDef](#page-79-1)** d The string entered as [destinationContext](#page-79-4) shall be an ordered list of M2 class names defined in the metamodel [\[11\]](#page-12-10) under 'M2::AUTOSAR Templates' as it is represented in the XML schema [\[12\]](#page-12-11) separated by the SPACE character. Additionally the '\*' character can be used to indicate none or multiple occurrence

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

[ReferenceDef,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0)

**Table 2.33: EcucInstanceReferenceDef**

<span id="page-79-2"></span><sup>17</sup>For a detailed description of the instanceRef concept please refer to the Generic Structure Tem-

— AUTOSAR CONFIDENTIAL —

String 1 attr The context in the AUTOSAR Metamodel to which'

String 1 attr The type in the AUTOSAR Metamodel to which'

<span id="page-79-1"></span>this reference is allowed to point to.

instance this reference is allowed to point to.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Note* Specify a reference to an XML description of an entity described in another AUTOSAR template using the INSTANCE REFERENCE semantics.

*Base* ARObject, AtpDefinition, [EcucAbstractExternalReferenceDef,](#page-74-4) [EcucAbstract](#page-74-2)

attribute [destinationContext](#page-79-4) the context expression has to be specified. c*()*

nition XML file [\[9\]](#page-12-8) the XML-Schema name shall be used. c*()*

of the M2 class BEFORE the '\*' character. c*()*

*Class* **EcucInstanceReferenceDef**

DATA-PROTOTYPE\*

<span id="page-79-4"></span>destination Context

<span id="page-79-3"></span>destination Type

plate [\[7\]](#page-12-6)

80 of 292

Examples of [destinationContext](#page-79-4) expressions are:

SW-COMPONENT-PROTOTYPE R-PORT-PROTOTYPE

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

<span id="page-79-0"></span>**2.3.6.4 Instance Reference**

RPortPrototype

requiredInterface

«isOfType»

ARElement AtpBlueprint AtpBlueprintable AtpType

1 {redefines atpType}

VariableDataPrototoypeRef :EcucInstanceReferenceDef

VariableDataPrototype

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

destinationContext = SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE

destinationType = VARIABLE-DATA-PROTOTYPE

SenderReceiverInterface AutosarDataPrototype

dataElement 1..\*

**Figure 2.15: Example of an object diagram for an instance reference**

In the example in figure [2.15](#page-80-0) the reference is defined to be pointing to a description of a 'VARIABLE-DATA-PROTOTYPE'. The 'VARIABLE-DATA-PROTOTYPE' is defined in the Software Component Template metamodel [\[13\]](#page-12-12) and is derived from [Identi](#page-275-0)[fiable](#page-275-0). Via the [destinationContext](#page-79-4) it is specified that each 'VARIABLE-DATA-PROTOTYPE' exists in the context of a 'PORT-PROTOTYPE', which itself is in the

— AUTOSAR CONFIDENTIAL —

**[TPS\_ECUC\_02061] Specification of the destinationType in a EcucInstanceReferenceDef** d Since the AUTOSAR Generic Structure Template [\[7\]](#page-12-6) requires the class names of all [Identifiable](#page-275-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name of the ref-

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

erenced class in the [destinationType](#page-79-3), as shown in example [2.21.](#page-81-1) c*()*

type 1 {redefines atpType}

«isOfType»

AtpPrototype SwComponentPrototype

PPortPrototype

1 {redefines atpType}

«isOfType»

providedInterface

isService :Boolean

serviceKind :ServiceProviderEnum [0..1]

DataInterface

reference

<span id="page-80-0"></span>SenderReceiverMapping : EcucParamConfContainerDef

81 of 292

context of the 'SW-COMPONENT-PROTOTYPE'. The corresponding ECUC Value de-

**<DESTINATION-CONTEXT>**SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE**</DESTINATION-**

Although the ECU Configuration Parameter Definition of the [EcucForeignRefer](#page-78-1)[enceDef](#page-78-1) and [EcucInstanceReferenceDef](#page-79-1) are similar there is a difference how those references are represented in the ECU Configuration Value description (see sec-

<span id="page-81-5"></span>**[constr\_3228] [EcucSymbolicNameReferenceDef](#page-82-0) presupposes [requiresSym](#page-74-5)[bolicNameValue](#page-74-5) set to true** d For [EcucSymbolicNameReferenceDef](#page-82-0) the at-

<span id="page-81-3"></span>**[TPS\_ECUC\_02145] Attribute [requiresSymbolicNameValue](#page-74-5)** d An [Ecu](#page-74-3)[cAbstractInternalReferenceDef](#page-74-3) with the attribute [requiresSymbolic-](#page-74-5)[NameValue](#page-74-5) set to true is equivalent to a [EcucSymbolicNameReferenceDef](#page-82-0). c

<span id="page-81-2"></span>**[TPS\_ECUC\_02032] [EcucSymbolicNameReferenceDef](#page-82-0) properties** d The [Ecuc-](#page-82-0)[SymbolicNameReferenceDef](#page-82-0) is used to establish the relationship between the user of a symbolic name and the provider of a symbolic name. The object defining the [EcucSymbolicNameReferenceDef](#page-82-0) is the user and the [destination](#page-82-1) of the refer-

Please note that in future the [EcucSymbolicNameReferenceDef](#page-82-0) and

**[TPS\_ECUC\_02146] Symbolic Name Reference properties** d An [EcucAbstract-](#page-74-3)[InternalReferenceDef](#page-74-3) with the attribute [requiresSymbolicNameValue](#page-74-5) set to true is used to establish the relationship between the user of a symbolic name and the provider of a symbolic name. The object defining the [EcucAbstractInternal-](#page-74-3)[ReferenceDef](#page-74-3) is the user and the destination of the reference is the provider of the

The [EcucSymbolicNameReferenceDef](#page-82-0) can only be used to point to elements of the kind of [EcucParamConfContainerDef](#page-40-1) within the ECU Configuration Value descrip-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-81-1"></span>scription XML file extract is shown in example [2.44.](#page-135-0)

**<SHORT-NAME>**VariableDataPrototypeRef**</SHORT-NAME>**

**<DESTINATION-TYPE>**VARIABLE-DATA-PROTOTYPE**</DESTINATION-TYPE>**

tribute [requiresSymbolicNameValue](#page-74-5) shall always be set to true. c*()*

**Example 2.21**

tion [2.4.5\)](#page-130-1).

*()*

symbolic name. c*()*

tion.

82 of 292

**CONTEXT>**

**<ECUC-INSTANCE-REFERENCE-DEF>**

**</ECUC-INSTANCE-REFERENCE-DEF>**

<span id="page-81-0"></span>**2.3.6.5 Symbolic Name Reference**

ence is the provider of the symbolic name. c*()*

<span id="page-81-4"></span>[\[TPS\\_ECUC\\_02032\]](#page-81-2) will be set to deprecated.

*Class* **EcucSymbolicNameReferenceDef**

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

[valueConfigClass](#page-50-0).[configVariant](#page-52-1)s. c*()*

<span id="page-82-1"></span>destination [EcucParamConf](#page-40-1)

<span id="page-82-3"></span>false.

[ity](#page-49-0) set to false. c*()*

DemEventParameter.

83 of 292

[ContainerDef](#page-40-1)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* This meta-class specifies that the implementation of the reference is done using a symbolic name defined by the referenced Container's shortName. *Base* ARObject, AtpDefinition, [EcucAbstractInternalReferenceDef,](#page-74-3) [EcucAbstractReference](#page-74-2)

**Table 2.34: EcucSymbolicNameReferenceDef**

**[TPS\_ECUC\_02063] Parameters with [symbolicNameValue](#page-59-1) = true** d If the attribute [symbolicNameValue](#page-59-1) of a configuration parameter (see section [2.3.5\)](#page-57-0) is set to true this configuration parameter is used as the actual value for the symbolic name. Only one configuration parameter within a container may have this attribute set to true. c*()*

If the attribute [symbolicNameValue](#page-59-1) is not present it shall be assumed to be set to

**[constr\_5520] [valueConfigClass](#page-50-0) attribute of [symbolicNameValue](#page-59-1) parameters** d The values of [EcucParameterDef](#page-59-0)s with [symbolicNameValue](#page-59-1) attribute set to true shall have their [valueConfigClass](#page-50-0).[configClass](#page-52-0) set to [PreCompile](#page-54-1) for all

<span id="page-82-4"></span>**[constr\_5521] [multiplicityConfigClass](#page-49-3) attribute of [symbolicNameValue](#page-59-1) parameters** d The values of [EcucParameterDef](#page-59-0)s with [symbolicNameValue](#page-59-1) attribute set to true shall have their [multiplicityConfigClass](#page-49-3).[configClass](#page-52-0) set

<span id="page-82-2"></span>**[constr\_5512] [postBuildVariantValue](#page-49-2) attribute of [symbolicNameValue](#page-59-1) parameters** d The values of [EcucParameterDef](#page-59-0)s with [symbolicNameValue](#page-59-1) attribute

<span id="page-82-5"></span>**[constr\_5522] [postBuildVariantMultiplicity](#page-49-0) attribute of [symbolic-](#page-59-1)[NameValue](#page-59-1) parameters** d The values of [EcucParameterDef](#page-59-0)s with [symbolic-](#page-59-1)[NameValue](#page-59-1) attribute set to true shall have their [postBuildVariantMultiplic-](#page-49-0)

In the example definition shown in figure [2.16](#page-83-0) the CorTst module can contain a CorTstDemEventParameterRefs. Those errors need to be defined in the Dem module. And only the Dem module is able to define actual numbers associated with these errors when all errors have been specified and collected in the Dem module. Those associated values can be stored in the DemEventId parameter which belongs to each

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

to [PreCompile](#page-54-1) for all [multiplicityConfigClass](#page-49-3).[configVariant](#page-52-1)s. c*()*

set to true shall have their [postBuildVariantValue](#page-49-2) set to false. c*()*

[Def,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

1 ref Exactly one reference to a parameter container is

<span id="page-82-0"></span>allowed as destination.

**Stereotypes:** atpUriDef

DemEventId : EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

CORTST\_E\_CORE\_FAILURE : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

For an example how this is used in the ECU Configuration Value description refer to section [2.4.5.2.](#page-136-0) The corresponding ECUC Value description XML file extract is shown

> DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Dem/DemEventParameter**</DESTINATION-REF>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+destination

**Figure 2.16: Example of an object diagram for a Symbolic Name Reference**

CorTstDemEventParameterRefs : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +container

+subContainer

**<SHORT-NAME>**CorTstDemEventParameterRefs**</SHORT-NAME>**

**<SHORT-NAME>**CORTST\_E\_CORE\_FAILURE**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-SYMBOLIC-NAME-REFERENCE-DEF>**

**</ECUC-SYMBOLIC-NAME-REFERENCE-DEF>**

**<SHORT-NAME>**DemEventParameter**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**DemEventId**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY> <SYMBOLIC-NAME-VALUE>**true**</SYMBOLIC-NAME-VALUE>**

in example [2.45.](#page-136-1)

<span id="page-83-1"></span>**Example 2.22**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**<PARAMETERS>**

**<SHORT-NAME>**Dem**</SHORT-NAME>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

84 of 292

CorTst :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Dem :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-83-0"></span>DemConfigSet : EcucParamConfContainerDef

**<SHORT-NAME>**CorTst**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

<span id="page-84-0"></span>**2.3.6.6 Uri Reference**

*Class* **EcucUriReferenceDef**

<span id="page-84-2"></span>destination

destination UriDef

85 of 292

Uri

[Referrable,](#page-279-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note*

[EcucDestination](#page-85-0)

*Class* **EcucDestinationUriDefSet**

*Attribute Type Mul. Kind Note*

[EcucDestination](#page-85-0)

[UriDef](#page-85-0)

[UriDef](#page-85-0)

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-84-3"></span>**[TPS\_ECUC\_06078] [EcucUriReferenceDef](#page-84-1) properties** d With the [EcucUriRef](#page-84-1)[erenceDef](#page-84-1) it is possible to define one reference where the destination is specified via a [destinationUri](#page-37-4). Any [EcucContainerDef](#page-37-0) with an identical [destinationUri](#page-37-4) defines a valid reference target. The destination of an [EcucUriReferenceDef](#page-84-1) may

Please note that an [EcucContainerDef](#page-37-0) can define several [destinationUri](#page-37-4)s and therefore be applicable for several [EcucUriReferenceDef](#page-84-1)s. With the [EcucUriRef](#page-84-1)[erenceDef](#page-84-1) it is possible to define a reference to containers in different modules inde-

*Note* Definition of reference with a destination that is specified via a destinationUri. With

*Base* ARObject, AtpDefinition, [EcucAbstractInternalReferenceDef,](#page-74-3) [EcucAbstractReference](#page-74-2)

**Table 2.35: EcucUriReferenceDef**

**Tags:** atp.recommendedPackage=EcucDestinationUriDefSets *Base* [ARElement,](#page-264-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

[Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [PackageableElement,](#page-281-0) [Referrable](#page-284-0)

**Table 2.36: EcucDestinationUriDefSet**

— AUTOSAR CONFIDENTIAL —

<span id="page-84-1"></span>such a reference it is possible to define a reference to a EcucContainerDef in a different module independent from the concrete definition of the target container.

[Def,](#page-74-2) [EcucCommonAttributes,](#page-49-1) [EcucDefinitionElement,](#page-46-2) [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

1 ref Any EcucContainerDef with a destinationUri that is

here defines a valid target.

1..\* aggr This is one particular EcucDestinationUriDef.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpUriDef

identical to the destinationUri that is referenced

be a [EcucParamConfContainerDef](#page-40-1) or a [EcucChoiceContainerDef](#page-42-1). c*()*

pendent from the concrete definition of the target container.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* This class represents a list of EcucDestinationUriDefs.

<span id="page-85-0"></span>1 aggr Description of the targeted EcucContainerDef.

+reference 0..\*

\* aggr Description of the targetContainer in case that the destinationUriNestingPolicy is set to targetContainer. In all other cases the

subContainers of the target container are defined

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+parameter 0..\*

+container 0..\*

*Class* **EcucDestinationUriDef**

destination UriPolicy

EcucUriReferenceDefs.

*Attribute Type Mul. Kind Note*

[EcucDestination](#page-85-1)

Identifiable

[UriPolicy](#page-85-1)

EcucDestinationUriDef

+destinationUriPolicy 1

«enumeration» EcucDestinationUriNestingContractEnum

*Class* **EcucDestinationUriPolicy**

 targetContainer leafOfTargetContainer vertexOfTargetContainer

*Base* ARObject

86 of 292

<span id="page-85-2"></span>container [EcucContainerD](#page-37-0) [ef](#page-37-0)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

[reference](#page-86-1)s the referenced [EcucContainerDef](#page-37-0) shall own.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

destinationUriNestingContract attribute.

*Attribute Type Mul. Kind Note*

EcucDestinationUriPolicy + destinationUriNestingContract :EcucDestinationUriNestingContractEnum

+destinationUri 0..\*

*Note* Description of an EcucDestinationUriDef that is used as target of

**Table 2.37: EcucDestinationUriDef**

In order to define the expected content of the referenced [EcucContainerDef](#page-37-0) the [EcucDestinationUriPolicy](#page-85-1) qualifies which [container](#page-85-2)s, [parameter](#page-86-0)s and / or

<span id="page-85-1"></span>**Figure 2.17: EcucDestinationUriDef details**

*Note* The EcucDestinationUriPolicy describes the EcucContainerDef that will be targeted by EcucUriReferenceDefs. The type of the description is dependent of the

here.

— AUTOSAR CONFIDENTIAL —

«atpUriDef»

AUTOSAR CP Release 4.3.1

EcucDefinitionElement

EcucContainerDef + postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

EcucCommonAttributes EcucParameterDef + symbolicNameValue :Boolean + withAuto :Boolean [0..1] EcucCommonAttributes EcucAbstractReferenceDef

1 attr This attribute defines how the referenced target EcucContainerDef is described.

\* aggr Description of parameters that are contained in

\* aggr Description of references that are contained in the

the target container.

<span id="page-86-2"></span>target container.

**Table 2.38: EcucDestinationUriPolicy**

*Note* EcucDestinationUriNestingContractEnum is used to determine what is qualified by

References) that are directly owned by the target container.

EcucDestinationUriPolicy describes elements (subContainers, Parameters,

EcucDestinationUriPolicy describes elements (subContainers, Parameters, References) of the target container which can be defined in arbitrary nested

**Table 2.39: EcucDestinationUriNestingContractEnum**

<span id="page-86-8"></span>**[constr\_3119] Necessary content of [EcucDestinationUriDef](#page-85-0)s that are referenced by an [EcucContainerDef](#page-37-0)** d The [EcucDestinationUriDef](#page-85-0) that is referenced by the [EcucContainerDef](#page-37-0) in the role [destinationUri](#page-37-4) shall define at least the analogous set of [container](#page-85-2)s, [parameter](#page-86-0)s and [reference](#page-86-1)s defined by the [EcucDestinationUriPolicy](#page-85-1) of the [EcucDestinationUriDef](#page-85-0) that is referenced

Dependent from the attribute [destinationUriNestingContract](#page-86-3) the [EcucDes-](#page-85-1)

• [container](#page-85-2)s, [parameter](#page-86-0)s and [reference](#page-86-1)s being leafs of the referenced

• [container](#page-85-2)s, [parameter](#page-86-0)s and [reference](#page-86-1)s defined in an arbitrary nested sub-

<span id="page-86-7"></span>**[TPS\_ECUC\_06079] [destinationUriNestingContract](#page-86-3) is set to [targetCon](#page-86-4)[tainer](#page-86-4)** d When the [destinationUriNestingContract](#page-86-3) is set to [targetCon-](#page-86-4)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

by the [EcucUriReferenceDef](#page-84-1) that targets the [EcucContainerDef](#page-37-0). c*()*

Container structure below the referenced [EcucContainerDef](#page-37-0)

EcucDestinationUriPolicy describes the target container of EcucUriReferenceDef.

*Attribute Type Mul. Kind Note*

*Enumeration* **EcucDestinationUriNestingContractEnum**

the EcucDestinationUriPolicy.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

subContainer structure.

[tinationUriPolicy](#page-85-1) can qualify either

[EcucContainerDef](#page-37-0)

87 of 292

• the referenced [EcucContainerDef](#page-37-0)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[EcucDestination](#page-86-2) [UriNestingContr](#page-86-2) [actEnum](#page-86-2)

<span id="page-86-0"></span>parameter [EcucParameter](#page-59-0) [Def](#page-59-0)

<span id="page-86-1"></span>reference [EcucAbstractRe](#page-74-2)

*Literal Description*

<span id="page-86-5"></span>leafOfTarget Container

<span id="page-86-4"></span>targetContainer

<span id="page-86-6"></span>vertexOfTargetContainer [ferenceDef](#page-74-2)

<span id="page-86-3"></span>destination UriNesting Contract

[tainer](#page-86-4) the [EcucContainerDef](#page-37-0) in the role [container](#page-85-2) qualifies as the target container of [EcucUriReferenceDef](#page-84-1). The according [EcucContainerDef](#page-37-0) shall have the identical [shortName](#page-285-0) and at least the defined subContainers, references and pa-

<span id="page-87-2"></span>**[constr\_3120] Applicable attributes when [destinationUriNestingContract](#page-86-3) is set to [targetContainer](#page-86-4)** d If the [destinationUriNestingContract](#page-86-3) is set to [targetContainer](#page-86-4) the attributes [parameter](#page-86-0) and [reference](#page-86-1) shall not exist. c*()*

<span id="page-87-0"></span>**[TPS\_ECUC\_06080] [destinationUriNestingContract](#page-86-3) is set to [leafOfTar](#page-86-5)[getContainer](#page-86-5)** d When the [destinationUriNestingContract](#page-86-3) is set to [leafOf-](#page-86-5)[TargetContainer](#page-86-5) the attributes [container](#page-85-2)s, [parameter](#page-86-0)s and [reference](#page-86-1)s qualify directly owned elements of the target container. In this case the according [Ecuc-](#page-37-0)[ContainerDef](#page-37-0) shall have at least the defined subContainers, references and param-

This is in particular useful to define parameters or references owned by the target container without further specification of the target container (e.g. type of container or

**[TPS\_ECUC\_06081] [destinationUriNestingContract](#page-86-3) is set to [vertexOf-](#page-86-6)[TargetContainer](#page-86-6)** d When the [destinationUriNestingContract](#page-86-3) is set to [ver](#page-86-6)[texOfTargetContainer](#page-86-6) the attributes [container](#page-85-2)s, [parameter](#page-86-0)s and [refer](#page-86-1)[ence](#page-86-1)s qualify elements of the target container which can be defined in arbitrary nested subContainer structure. In this case the according [EcucContainerDef](#page-37-0) or any sub-Container shall have at least the defined subContainers, references and parameters

The following example shows the definition of the destinationUri "/Example/UriSetA/Uri1". The [EcucDestinationUriPolicy](#page-85-1) qualifies the targetContainer with the shortName "UriReferableContainer" and one parameter "InterestingParam1" of type [EcucIntegerParamDef](#page-63-2). The module "UriTarget" defines a fitting container and the

**<SHORT-NAME>**UriReferableContainer**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<DESTINATION-URI-REF DEST=**"ECUC-DESTINATION-URI-DEF"**>**/ Example/UriSetA/Uri1**</DESTINATION-URI-REF>**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

rameters with the given attributes (e.g [shortName](#page-285-0), range and multiplicity). c*()*

eters with the given attributes (e.g shortName, range and multiplicity). c*()*

with the given attributes (e.g shortName, range and multiplicity). c*()*

module "UriRef" defines an according [EcucUriReferenceDef](#page-84-1).

**<SHORT-NAME>**EcucModuleDefs**</SHORT-NAME>**

**<DESTINATION-URI-REFS>**

**</DESTINATION-URI-REFS>**

**<ECUC-INTEGER-PARAM-DEF>**

**<PARAMETERS>**

**<SHORT-NAME>**UriTarget**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-87-1"></span>shortName)

**Example 2.23**

88 of 292

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**InterestingParam1**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

**</DESTINATION-URI-DEFS> </ECUC-DESTINATION-URI-DEF-SET>**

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

89 of 292

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

90 of 292

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

FormulaExpression

EcucDefinitionElement

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+ scope :EcucScopeEnum [0..1]

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

«atpVariation»

MlFormula

Paginateable

Identifiable

«atpMixedString» EcucParameterDerivationFormula

EcucQueryExpression AtpDefinition

0..1

0..1

• elements (attributes/classes) defined in other AUTOSAR templates such as

«atpUriDef» +configElementDefGlobal

<span id="page-90-2"></span><span id="page-90-1"></span>«atpUriDef» +configElementDefLocal

*Note* Allows to define configuration items that are calculated based on the value of

System template and SW component template

**Figure 2.18: Definition of Derived Parameters**

— AUTOSAR CONFIDENTIAL —

+informalFormula

+calculationFormula

0..1

0..1

<span id="page-90-0"></span>**2.3.7 Derived Parameter Specification**

tion parameters are called Derived Configuration Parameters.

EcucParamConfContainerDef

EcucParameterDef

+parameter \* «atpSplitable»

EcucDerivationSpecification

+derivation 0..1

«atpMixedString»

EcucQuery

+ecucQuery 0..\*

+ecucQueryExpression 1

*Class* **EcucDerivationSpecification**

*Base* ARObject

91 of 292

Identifiable

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

• other parameter values

*Attribute Type Mul. Kind Note*

+ symbolicNameValue :Boolean + withAuto :Boolean [0..1]

EcucContainerDef

EcucCommonAttributes

+ecucQuery 0..1 {subsets atpReference} +ecucQueryString 0..1 {subsets atpStringReference}

The parameter definitions introduced in the previous sections are meant to define configuration parameter types regardless how the actual values will be captured. But since the ECU Configuration is dependent on lots of other input information many values for the configuration of the BSW and the RTE can be taken over or calculated from other values already available in the description (e.g. the System Extract or the Software-Component description) or other sections of the ECU Configuration. Such configura-

0..1 aggr Definition of the formula used to calculate the value of the configuration element.

calculate the value of the configuration element.

ecucQuery [EcucQuery](#page-92-0) \* aggr Query to the ECU Configuration Description.

**Table 2.40: EcucDerivationSpecification**

<span id="page-91-4"></span>**[TPS\_ECUC\_02047] Derivation of parameter values** d For each [EcucParameter-](#page-59-0)[Def](#page-59-0) it can be specified how the parameter value will be computed. This is captured in

<span id="page-91-6"></span>**[TPS\_ECUC\_02129] Informal description of the derivation** d For all [EcucParame](#page-59-0)[terDef](#page-59-0) types an informal description of the derivation can be specified in the element

<span id="page-91-5"></span>**[TPS\_ECUC\_02128] Formal description of the derivation** d For the [EcucParame-](#page-59-0)

a formal [calculationFormula](#page-91-3) can be specified in the element [EcucParameter-](#page-91-1)

Note: The application of the formal calculation formula to the above mentioned types

A derivation of a Configuration Parameter value can be specified by an informal Calculation Formula or by a formal language that can be used to specify the computational rules (see figure [2.18\)](#page-90-2). The formal language is defined in the Generic Structure Template [\[7\]](#page-12-6). With this formal language it is possible to express dependencies between parameters and e.g. to calculate a value of one parameter based on other parameter

*Note* This formula is intended to specify how an ecu parameter can be derived from other

ecucQuery [EcucQuery](#page-92-0) 0..1 ref This is one particular EcucQuery used in the

— AUTOSAR CONFIDENTIAL —

<span id="page-91-1"></span>calculation formula.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

is due to the fact that the result of the calculation formula is numerical.

*Class* **atpMixedString EcucParameterDerivationFormula** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

information in the Autosar Templates.

*Base* ARObject, FormulaExpression

*Attribute Type Mul. Kind Note*

<span id="page-91-0"></span>**2.3.7.1 Derived Parameter Calculation Formula**

[MlFormula](#page-278-5) 0..1 aggr Informal description of the derivation used to

*Attribute Type Mul. Kind Note*

the element [EcucDerivationSpecification](#page-90-1). c*()*

[EcucParameter](#page-91-1) [DerivationForm](#page-91-1)

[ula](#page-91-1)

[informalFormula](#page-91-2). c*()*

• [EcucBooleanParamDef](#page-61-4)

• [EcucIntegerParamDef](#page-63-2)

• [EcucFloatParamDef](#page-64-3)

[DerivationFormula](#page-91-1). c*()*

[terDef](#page-59-0) types

values.

92 of 292

<span id="page-91-3"></span>calculation Formula

<span id="page-91-2"></span>informalFo rmula

*Attribute Type Mul. Kind Note*

be defined within an [EcucQueryExpression](#page-92-1).

*Note* Defines a query to the ECUC Description.

*Attribute Type Mul. Kind Note*

*Class* **atpMixedString EcucQueryExpression**

<span id="page-92-2"></span><sup>18</sup>[configElementDefLocal](#page-93-0), [configElementDefGlobal](#page-93-1)

EcuQueryExpressions used.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[EcucQueryExpr](#page-92-1)

[ession](#page-92-1)

*Class* **EcucQuery**

*Base* ARObject

ecucQuery Expression

93 of 292

[EcucQuery](#page-92-0) 0..1 ref This indicates that the referenced query shall return a string.

**Table 2.41: EcucParameterDerivationFormula**

The informal Calculation Formula ([MlFormula](#page-278-5)) can be used for the same purpose. But here, the rules how the derived values are computed are not defined. Different representations can be used to specify such an informal computational rule. More details can be found in MSRSW. Although the [MlFormula](#page-278-5) is informal there can be

To derive Configuration Parameter values with the formal calculation formula one or several [EcucQuery](#page-92-0)s can be defined. An [EcucQuery](#page-92-0) is [Identifiable](#page-275-0) and aggregates one [EcucQueryExpression](#page-92-1). The [EcucQueryExpression](#page-92-1) defines a query to the ECU Configuration Value description and outputs the result as a numerical value. Four functions are currently supported by the [EcucQueryExpression](#page-92-1): *count*, *value*, *deref* and *refvalue*. Due the atpMixedString nature of the [EcucQueryExpres](#page-92-1)[sion](#page-92-1) several function keywords mixed with several local and global references[18](#page-92-2) can

<span id="page-92-1"></span>**Table 2.42: EcucQuery**

*Note* Defines a query expression to the ECUC Description and output the result as an

— AUTOSAR CONFIDENTIAL —

numerical value. Due to the "mixedString" nature of the formula there can be several

<span id="page-92-0"></span>1 aggr This is the EcucQuery used in the calculation formula or the condition formula.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

some programming language syntax and semantics interpreted.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

ecucQuery String

0..1 ref The EcucQueryExpression points to an

EcucQueryExpression.

**Stereotypes:** atpUriDef

0..1 ref The EcucQueryExpression points to an

**Stereotypes:** atpUriDef

**Table 2.43: EcucQueryExpression**

<span id="page-93-6"></span>**[constr\_5505] Configuration class of the elements of the [EcucQueryExpression](#page-92-1)** d The elements of the [EcucQueryExpression](#page-92-1) involved in one calculation formula shall have lower or equal configuration class (where [PreCompile](#page-54-1) configuration class is considered to be the lowest and [PostBuild](#page-54-3) the highest) with respect to the context element in which the calculation is performed (e.g. a [Link](#page-54-2) configuration parameter

<span id="page-93-2"></span>**[TPS\_ECUC\_06018] Input and Output of the** *refvalue* **function** d The *refvalue* function is provided with a [EcucDefinitionElement](#page-46-2) and delivers a set of elements from the ECU Configuration Value description which share the definition role of the pro-

<span id="page-93-3"></span>**[TPS\_ECUC\_06019] Output of the refvalue function if the EcucDefinitionElement points to a not existing element in the ECU Configuration Parameter Definition** d The *refvalue* function shall result in an error if the [EcucDefinitionElement](#page-46-2) points

**[TPS\_ECUC\_06020] Output of the refvalue function if no element in the ECU Configuration Value description is found** d The *refvalue* function shall return an empty set if the [EcucDefinitionElement](#page-46-2) points to an existing element in the ECU Configuration Parameter Definition but no element in the ECU Configuration Value description

— AUTOSAR CONFIDENTIAL —

can not calculate its value based on a [PostBuild](#page-54-3) parameters value). c*()*

<span id="page-93-4"></span>to a not existing element in the ECU Configuration Parameter Definition. c*()*

EcucDefinitionElement that is used to find an element in the EcucDescription. In order to find the right element in the EcucDescription a search is necessary. If the complete EcucDescription needs to be searched this global reference shall be used. Due to the "mixedString" nature of the EcucQueryExpression several references to EcucDefintionElements can be used in one

EcucDefinitionElement that is used to find an element in the EcucDescription. In order to find the right element in the EcucDescription a search is necessary. If the search is executed inside of the same module that contains the EcucQuery this

local reference shall be used. Due to the

be used in one EcucQueryExpression.

"mixedString" nature of the EcucQueryExpression several references to EcucDefintionElements can

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Attribute Type Mul. Kind Note*

[EcucDefinitionEl](#page-46-2)

[EcucDefinitionEl](#page-46-2)

vided [EcucDefinitionElement](#page-46-2). c*()*

<span id="page-93-5"></span>has been found. c*()*

94 of 292

[ement](#page-46-2)

[ement](#page-46-2)

<span id="page-93-1"></span>configElem entDefGlo bal

<span id="page-93-0"></span>configElem entDefLoc

al

**[TPS\_ECUC\_06021] Input and Output of the** *deref* **function** d The *deref* function

1. result of another *deref* function or *refvalue* function, which is an element set

and returns the member of the first parameter that is denoted by the second parameter.

<span id="page-94-2"></span>**[TPS\_ECUC\_06022] Output of the** *deref* **function in case the first input parameter is a reference** d In case the member of the first parameter is a reference the *deref*

<span id="page-94-3"></span>**[TPS\_ECUC\_06023] Cases where the** *deref* **function reports an error** d The *deref*

• second parameter points to a not existing element in the ECU Configuration Pa-

<span id="page-94-4"></span>**[TPS\_ECUC\_06024] Input of the** *value* **function** d The *value* function takes the result

**[TPS\_ECUC\_06025] Output of the** *value* **function** d The *value* function returns the

**[TPS\_ECUC\_06026] Cases where the** *value* **function reports an error** d The *value*

• the parameter's single element does not have a value (e.g. is a container)

result of a *deref* function or *refvalue* function, which is an element set. c*()*

<span id="page-94-7"></span>**[TPS\_ECUC\_06057] Input of the** *strValue* **function** d The *strValue* function takes the

<span id="page-94-8"></span>**[TPS\_ECUC\_06058] Output of the** *strValue* **function** d The *strValue* function returns

<span id="page-94-0"></span><sup>19</sup>The *deref* function shall only be applied to element sets which are guaranteed to contain only up to

<span id="page-94-1"></span><sup>20</sup>The *value* function shall only be applied to element sets which are guaranteed to contain only up to

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

2. reference to a member of the first parameter

function returns the referenced element as a set. c*()*

• the first parameter is a set with more than 1 elements[19](#page-94-0)

<span id="page-94-5"></span>of a *deref* function or *refvalue* function, which is an element set. c*()*

rameter Definition or to the AUTOSAR Schema.

• the parameter is a set with more than 1 elements[20](#page-94-1)

• the first parameter contains one element which is a value (e.g. 5)

function shall result in an error if

• the first parameter is an empty set

<span id="page-94-6"></span>parameter's value as numerical value. c*()*

• the parameter is an empty set

<span id="page-94-9"></span>the parameter's value as string. c*()*

function shall result in an error if

takes two parameters

c*()*

c*()*

c*()*

1 element.

1 element.

95 of 292

**[TPS\_ECUC\_06059] Cases where the** *strValue* **function reports an error** d The

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-95-2"></span>**[TPS\_ECUC\_06060] Input of the** *valueAt* **function** d The *valueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a zero-based

<span id="page-95-3"></span>**[TPS\_ECUC\_06061] Output of the** *valueAt* **function** d The *valueAt* function returns the value of the parameter as numerical value at the position according to the sorting

<span id="page-95-4"></span>**[TPS\_ECUC\_06062] Cases where the** *valueAt* **function reports an error** d The *val-*

• the parameter's single element does not have a value (e.g. is a container)

**[TPS\_ECUC\_06063] Input of the** *strValueAt* **function** d The *strValueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a

<span id="page-95-6"></span>**[TPS\_ECUC\_06064] Output of the** *strValueAt* **function** d The *strValueAt* function returns the value of the parameter as string at the position according to the sorting

<span id="page-95-7"></span>**[TPS\_ECUC\_06065] Cases where the** *strValueAt* **function reports an error** d The

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-95-0"></span><sup>21</sup>The *strValue* function shall only be applied to element sets which are guaranteed to contain only up

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*strValue* function shall result in an error if

• the parameter is a set with more than 1 elements[21](#page-95-0)

• the parameter is an empty set

c*()*

<span id="page-95-5"></span>c*()*

<span id="page-95-1"></span>c*()*

to 1 element.

96 of 292

position argument. c*()*

criteria defined in section xxx c*()*

*ueAt* function function shall result in an error if

• the position is larger than the count-1

*strValueAt* function function shall result in an error if

• the parameter is a set with more than 1 elements

• the parameter is a set with more than 1 elements

• the parameter is an empty set

zero-based position argument. c*()*

criteria defined in section x.x.x. c*()*

• the parameter is an empty set

• the position is larger than the count-1

**[TPS\_ECUC\_06027] Input of the** *count* **function** d The *count* function gets the result

<span id="page-96-0"></span>**[TPS\_ECUC\_06028] Output of the** *count* **function** d The *count* function returns the

<span id="page-96-1"></span>**[TPS\_ECUC\_06029] Output of the** *count* **function in case the input parameter set is empty** d The *count* function returns zero if the input parameter set is empty. c*()*

In order to find the referenced element in the ECUC Value description the reference to the [EcucDefinitionElement](#page-46-2) needs to be traced. If the complete ECUC Value description needs to be searched a global reference ([configElementDefGlobal](#page-93-1)) shall be used. If the search is executed inside of the same module a local reference

ecuQueryExpr : (valueExpr|stringValueExpr|valueAtExpr|stringValueAtExpr|countExpr);

stringValueAtExpr : 'strValueAt('(derefExpr | refValueExpr) ',' index ')'

refString '</CONFIG-ELEMENT-DEF-LOCAL-REF>';

refString '</CONFIG-ELEMENT-DEF-GLOBAL-REF>';

Figure [2.19](#page-97-0) shows a COM Gateway example where the CheckConsistency boolean parameter is calculated. This parameter checks the length of the Source Signal and compares it with the length of the Destination Signal. If the length of both signals is equal this parameter is set to true, otherwise to false. An XML extract from an ECUC

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

of the *deref* or *refvalue* function as input parameter. c*()*

The following section shows the [EcucQueryExpression](#page-92-1) syntax:

stringValueExpr : 'strValue('(derefExpr | refValueExpr) ')'; valueAtExpr : 'valueAt('(derefExpr | refValueExpr) ',' index ')'

derefExpr : 'deref('(derefExpr| refValueExpr) ',' refString ')';

globalRef : '<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST="' NCName\* '">'

localRef : '<CONFIG-ELEMENT-DEF-LOCAL-REF DEST="' NCName\* '">'

valueExpr : 'value('(derefExpr | refValueExpr) ')';

countExpr : 'count('(derefExpr | refValueExpr) ')';

NCName : (Letter) (Letter | ('0'..'9') | '\_')\*;

Parameter Definition file is is shown in example [2.24.](#page-97-1)

number of elements in the input parameter set. c*()*

([configElementDefLocal](#page-93-0)) is sufficient.

refValueExpr : 'refvalue(' refExpr ')';

refExpr : (localRef | globalRef);

refString : '/'NCName('/'NCName)\*; index: '0' | ('1'..'9')('0'..'9')\*;

97 of 292

ComConfig :EcucParamConfContainerDef

ComGwDestination : EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+choice

ComGwSignalRef : ComSignal :EcucParamConfContainerDef

+destination

**Figure 2.19: Calculation Formula Example**

To determine the parameter value the [EcucDerivationSpecification](#page-90-1) within the

The first [EcucQuery](#page-92-0) "getSourceSignalLength" contains a [EcucQueryExpression](#page-92-1) with a local reference to the ComGwSignalRef element. To get the signal length from the referenced ComGwSignal two *deref* functions are used. The first *deref* function takes the reference to the ComGwSignalRef element as input and returns the ComGwSignal that is searched by the second input parameter. The second *deref* function takes the ComGwSignal as the first input parameter and the reference to the searched ECUC parameter within the ComGwSignal as the second input parameter and returns the ComBitSize parameter. The value of the ComBitSize parameter is provided by

To find the right source signal in the ECUC Value description the biggest common prefix from the local reference and from the CheckConsistency parameter path is used as entry point to the ECUC Value description. In this example the biggest common prefix

The second [EcucQuery](#page-92-0) "getDestinationSignalLength" provides the ComBitSize Pa-

The CalculationFormula compares both values and determines the value for the CheckConsistency parameter. The corresponding ECUC Value description XML file

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

is the following path: /AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/.

rameter Value of the destination Signal accordingly.

<span id="page-97-1"></span>extract is shown in example [2.24.](#page-97-1)

checkConsistency : EcucBooleanParamDef

> ComBitSize : EcucIntegerParamDef

+parameter

ComGwMapping :EcucParamConfContainerDef

ComGwSignal :EcucParamConfContainerDef

<span id="page-97-0"></span>EcucReferenceDef

CheckConsistency parameter aggregates two EcucQueries.

+reference

upperMultiplicity = \* lowerMultiplicity = 0

ComGwSource : EcucChoiceContainerDef

+choice

the *value* function.

**Example 2.24**

98 of 292

+subContainer +subContainer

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

99 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

The next example [2.25](#page-99-0) shows the usage of the *count* operation. Within the COM module an Integer Parameter countNoOfCanDrv is introduced which counts the available

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**countNoOfCanDrv**</ECUC-QUERY**

<span id="page-99-0"></span>CanDrv modules. To cover all CanDrv modules a global reference is used.

**<SHORT-NAME>**numberOfCanDrivers**</SHORT-NAME>**

**<SHORT-NAME>**countNoOfCanDrv**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/

A third example [2.20](#page-100-0) shows a reference into the System Description. The referenced ComSignal contains a ForeignReference into the System Template (SystemTemplateSystemSignalRef). The searched startPosition attribute is defined in the Sys-

To get the value of this attribute three *deref* functions are used. The first *deref* function provides the ComSignal. The second *deref* function provides the ISignalToPduMapping element of the System Description and the third *deref* function returns the startPosition attribute of the ISignalToPduMapping element. The attribute

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tem Template and describes a bitposition of a SystemSignal within a PDU.

value is provided by the *value* function and is used in the calculation formula.

**</CONTAINERS> </ECUC-MODULE-DEF>**

**Example 2.25**

count(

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

100 of 292

**<ECUC-QUERYS> <ECUC-QUERY>**

**<SHORT-NAME>**ComConfig**</SHORT-NAME>**

**<CALCULATION-FORMULA>**

**</CALCULATION-FORMULA>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

EcucDefs/Can**</CONFIG-ELEMENT-DEF-GLOBAL-REF>**)

System Description Template

ISignalToIPduMapping + packingByteOrder :ByteOrderEnum [0..1] + startPosition :Integer [0..1]

+ transferProperty :TransferPropertyEnum [0..1] + updateIndicationBitPosition :Integer [0..1]

Identifiable

SystemTemplateSystemSignalRef : EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

ComSignal : EcucParamConfContainerDef +reference

+destination

+reference

EcucReferenceDef

<span id="page-100-0"></span>**Figure 2.20: Calculation Formula Example**

ComConfig :EcucParamConfContainerDef

ComGwMapping :EcucParamConfContainerDef

ComGwDestination : EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+choice

ComGwSignal :EcucParamConfContainerDef ComGwSignalRef :

upperMultiplicity = \* lowerMultiplicity = 0

ComGwSource : EcucChoiceContainerDef

+subContainer +subContainer

+subContainer

+choice

**Example 2.26**

value( deref( deref( deref(

101 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

/SystemTemplateSystemSignalRef), /SystemTemplateSystemSignalRef),

**</PARAMETERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</ECUC-QUERY-EXPRESSION>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

/startPosition)

**</CONTAINERS> </ECUC-MODULE-DEF>**

102 of 292

)

<span id="page-102-0"></span>**2.3.7.2 Restrictions on Configuration Class of Derived Parameters**

<span id="page-102-7"></span>Configuration Value description then certain rules have to be applied:

of configuration class a derived parameter might be.

value can be bound at any time. c*()*

at either Link or PostBuild time. c*()*

shall be bound at PostBuild time. c*()*

parameters are ignored.

103 of 292

*()*

Derived Parameters have to be defined similar to plain configuration parameters which means that also the configuration class has to be specified in the actual implementation of the configuration. But since derived parameters do depend on other information there are certain restrictions applicable which reduce the degree of freedom what kind

If the derived parameter is derived from other Configuration Parameters in the ECU

• **[TPS\_ECUC\_02058] Derivation of information from PreCompile parameters** d If the derived parameter uses information from parameters defined as PreCompile, then the derived parameter can be of any configuration class. c*()*

<span id="page-102-5"></span>• **[TPS\_ECUC\_02056] Derivation of information from Link parameters** d If the derived parameter uses information from parameters defined as Link, then the derived parameter shall be of either Link or PostBuild configuration class. c*()*

<span id="page-102-6"></span>• **[TPS\_ECUC\_02057] Derivation of information from PostBuild parameters** d If the derived parameter uses information from parameters defined as Post-Build, then the derived parameter shall be of PostBuild configuration class. c

<span id="page-102-2"></span>• **[TPS\_ECUC\_08017] Derivation of information from parameter values bound at PreCompile time** d If the derived parameter uses information from parameter values which are bound at PreCompile time, then the derived parameter

<span id="page-102-3"></span>• **[TPS\_ECUC\_08018] Derivation of information from parameter values bound at Link time** d If the derived parameter uses information from parameter values which are bound at Link time, then the derived parameter value shall be bound

<span id="page-102-4"></span>• **[TPS\_ECUC\_08019] Derivation of information from parameter values bound at PostBuild time** d If the derived parameter uses information from parameter values which are bound at PostBuild time, then the derived parameter value

ECUC Parameter Values can be calculated from other parameter values that are available in other sections of the ECU Configuration. Such derived configuration parameters are described in detail in chapter [2.3.7.](#page-90-0) But also the existence of a ECUC Container, Parameter and Reference definition elements can depend on the setting of ECUC Parameter Values. Such it is for example possible to define parameters that are only considered if a specific switch parameter is set to a certain value. Otherwise these

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-102-1"></span>**2.3.8 Existence dependence of ECUC Parameter Definition elements**

«atpMixedString» EcucQueryExpression

EcucQuery

+ecucQuery 1

+ecucQuery 0..\*

> {subsets atpReference}

+ecucQueryExpression 1

+ecucQueryString 1

FormulaExpression EcucConditionFormula

purpose. But here, the rules how the condition is evaluated are not defined.

[QueryExpression](#page-92-1) syntax is described in chapter [2.3.7.1.](#page-91-0)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Class* **EcucConditionSpecification**

[EcucConditionF](#page-104-0)

[ormula](#page-104-0)

*Attribute Type Mul. Kind Note*

**Figure 2.21: Existence dependence of parameter definitions and literal definitions**

To allow the description of such existence dependencies the [EcucDefinitionEle](#page-46-2)[ment](#page-46-2) and the [EcucEnumerationLiteralDef](#page-70-1) aggregate the [EcucCondition-](#page-103-0)[Specification](#page-103-0). The [EcucConditionSpecification](#page-103-0) aggregates an [Ecuc-](#page-104-0)[ConditionFormula](#page-104-0) or a informal Calculation Formula ([MlFormula](#page-278-5)). If the [Ecuc-](#page-104-0)[ConditionFormula](#page-104-0) evaluates to true the parameter definition/literal definition shall be processed as specified. Otherwise the parameter definition/literal definition shall be ignored. The informal Calculation Formula ([MlFormula](#page-278-5)) can be used for the same

An [EcucQuery](#page-92-0) to the ECU Configuration Value Description serves as an argument for the [EcucConditionFormula](#page-104-0). Due the atpMixedString nature of the [Ecuc-](#page-104-0)[ConditionFormula](#page-104-0) several EcucQueries can be defined within an [EcucCondi-](#page-104-0)

An [EcucQuery](#page-92-0) is [Identifiable](#page-275-0) and aggregates one [EcucQueryExpression](#page-92-1). The [EcucQueryExpression](#page-92-1) outputs the result as a numerical value. The [Ecuc-](#page-92-1)

*Note* Allows to define existence dependencies based on the value of parameter values.

ecucQuery [EcucQuery](#page-92-0) \* aggr Query to the ECU Configuration Description.

**Table 2.44: EcucConditionSpecification**

— AUTOSAR CONFIDENTIAL —

<span id="page-103-0"></span>0..1 aggr Definition of the formula used to define existence

define existence dependencies.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

dependencies.

[MlFormula](#page-278-5) 0..1 aggr Informal description of the condition used to to

+conditionFormula 0..1

+ecucCond 0..1

EcucDefinitionElement + scope :EcucScopeEnum [0..1]

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

«atpVariation»

Identifiable

EcucConditionSpecification

EcucEnumerationLiteralDef

Paginateable

MlFormula

+informalFormula 0..1

[tionFormula](#page-104-0).

*Base* ARObject

conditionF ormula

informalFo rmula

104 of 292

+ecucCond 0..1

+ origin :String

AtpDefinition Identifiable

«atpUriDef» +configElementDefLocal

«atpUriDef» +configElementDefGlobal

0..1

0..1

AUTOSAR CP Release 4.3.1

Identifiable

{subsets atpStringR

*Class* **atpMixedString EcucConditionFormula**

multiplicity 1. *Base* ARObject, FormulaExpression

ecucQuery String

**Example 2.27**

105 of 292

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<PARAMETERS>**

**<SHORT-NAME>**CanIf**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfPrivateCfg**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

*Attribute Type Mul. Kind Note*

possible usage of the condition formula is shown.

CanIfPrivateCfg : EcucParamConfContainerDef

+container

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* This formula must yield a boolean expression depending on ecuc queries. Note that

ecucQuery [EcucQuery](#page-92-0) 1 ref The EcucQuery serves as a argument for the

**Table 2.45: EcucConditionFormula**

In the following example in figure [2.22](#page-104-1) – taken from the Can Interface module – a

+parameter

+parameter

<span id="page-104-1"></span>+subContainer

**Figure 2.22: Example for condition formula**

The container CanIfPrivateCfg contains 2 parameters and one sub container. The use case is to make the existance of the container CanIfTTGeneral dependent on the value configured in the parameter CanIfSupportTTCAN. If the value of CanIf-SupportTTCAN is set to true the container CanIfTTGeneral and its content shall be available for configuration. If the value of CanIfSupportTTCAN is set to false

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-104-2"></span>the container CanIfTTGeneral shall not be considered for configuration.

the EcucConditionFormula is a mixed string. Therefore, the properties have the upper

<span id="page-104-0"></span>formula.

[EcucQuery](#page-92-0) 1 ref This indicates that the referenced query shall return a string.

> CanIfSupportTTCAN : EcucBooleanParamDef defaultValue = FALSE

CanIfPrivateDataLengthCheck : EcucBooleanParamDef defaultValue = True

CanIfTTGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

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

with the name GetTTCanEnabled.

which matches the definition

**</CONTAINERS> </ECUC-MODULE-DEF>**

106 of 292

**</ECUC-QUERY> </ECUC-QUERYS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

in the local context using the refvalue function.

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<!-- ... -->**

**</PARAMETERS> <SUB-CONTAINERS>**

value(

)

**<ECUC-COND>**

**<SHORT-NAME>**CanIfPrivateDlcCheck**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfSupportTTCAN**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DEFAULT-VALUE>**false**</DEFAULT-VALUE>**

**<SHORT-NAME>**CanIfTTGeneral**</SHORT-NAME>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**GetTTCanEnabled**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN**</CONFIG-**

The condition formula is part of the CanIfTTGeneral container definition (see example [2.27\)](#page-104-2). The formula itself is pretty simple, it just returns the value of the [EcucQuery](#page-92-0)

The [EcucQuery](#page-92-0) looks for an element in the ECU Configuration Value description

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

(/AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN)

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**GetTTCanEnabled**</ECUC-QUERY**

«atpMixedString» EcucQueryExpression

+ecucQueryExpression 1

Identifiable

EcucQuery

1 aggr Definition of the formula used to define validation

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Identifiable

+ecucQueryString

condition.

<span id="page-106-1"></span>**Figure 2.23: Validation condition**

+ecucQuery

The [EcucQuery](#page-92-0) then takes the value of the element and returns. Since the element is of boolean type the result of the [EcucQuery](#page-92-0) is already a boolean value which can be

In order to describe validity constrains on a configuration element the [ecucValida](#page-46-3)[tionCond](#page-46-3) can define a set of [EcucValidationCondition](#page-106-1)s which can be aggre-

<span id="page-106-3"></span>**[TPS\_ECUC\_02135] Validation of [EcucValidationCondition](#page-106-1)** d An [EcucVali](#page-106-1)[dationCondition](#page-106-1) of an [EcucDefinitionElement](#page-46-2) is considered *valid* if the [val-](#page-106-2)

<span id="page-106-4"></span>**[TPS\_ECUC\_02136] Validation of multiple [EcucValidationCondition](#page-106-1)s** d A configuration of an [EcucDefinitionElement](#page-46-2) is considered *valid* if all of the defined

«atpUriDef»

«atpUriDef» +configElementDefGlobal

+configElementDefLocal

[idationFormula](#page-106-2) of that [EcucValidationCondition](#page-106-1) evaluates to true. c*()*

[ecucValidationCond](#page-46-3)s of that [EcucDefinitionElement](#page-46-2) are *valid*. c*()*

0..1

0..1

AtpDefinition Identifiable

FormulaExpression EcucConditionFormula

> 1 {subsets atpStringReference}

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

EcucValidationCondition

+validationFormula 1 +ecucQuery 0..\*

1 {subsets atpReference}

*Note* Validation condition to perform a formula calculation based on EcucQueries.

ecucQuery [EcucQuery](#page-92-0) \* aggr Query to the ECU Configuration Description.

**Table 2.46: EcucValidationCondition**

— AUTOSAR CONFIDENTIAL —

processed by the condition formula.

gated by any subclass of [EcucDefinitionElement](#page-46-2).

EcucDefinitionElement + scope :EcucScopeEnum [0..1]

+ecucValidationCond 0..\*

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

«atpVariation»

*Class* **EcucValidationCondition**

[EcucConditionF](#page-104-0)

[ormula](#page-104-0)

<span id="page-106-2"></span>validationF ormula

107 of 292

*Attribute Type Mul. Kind Note*

<span id="page-106-0"></span>**2.3.9 Validation conditions**

<span id="page-107-0"></span>**2.4 ECU Configuration Value Metamodel**

<span id="page-107-1"></span>**2.4.1 ECU Configuration Value Top-Level Structure**

ARElement AtpBlueprint AtpBlueprintable

> ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

> > +definition 1

EcucDefinitionCollection

+module 1..\*

EcucModuleDef

+ supportedConfigVariant :EcucConfigurationVariantEnum [0..\*]

+container 1..\* «atpSplitable»

EcucContainerDef + postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

EcucDefinitionElement

+ apiServicePrefix :CIdentifier [0..1] + postBuildVariantSupport :Boolean [0..1]

description.

each other.

108 of 292

As mentioned in section [2.2](#page-22-2) the ECU Configuration Definition metamodel provides the means to declare the parameters and their permitted occurrences within a configuration file. This section will specify the complement to that ECU Configuration Parameter Definition on the actual Value description side, namely the ECU Configuration Value

The following sections will depict the ECU Configuration Value metamodel. Sections [2.4.1](#page-107-1) and [2.4.2](#page-108-0) will introduce the top-level structure of a configuration Value description and the module configurations, whereas the sections [2.4.3,](#page-118-0) [2.4.4](#page-124-0) and [2.4.5](#page-130-1)

The top-level entry point to an AUTOSAR ECU Configuration Value description is the [EcucValueCollection](#page-108-3) (see figure [2.24\)](#page-107-2). Because of the inheritance from [AREle](#page-264-2)[ment](#page-264-2) the [EcucValueCollection](#page-108-3) can be part of an AUTOSAR description like its counterpart the [EcucDefinitionCollection](#page-27-1) does. Please note that the [Ecuc-](#page-108-3)[ValueCollection](#page-108-3) and the [EcucDefinitionCollection](#page-27-1) are independent from

> ARElement EcucValueCollection

> > EcucIndexableValue Identifiable

+container 1..\* «atpVariation,atpSplitable»

+ ecucDefEdition :RevisionLabelString

+ecuExtract 1

EcucModuleConfigurationValues

+ implementationConfigVariant :EcucConfigurationVariantEnum

+subContainer \* «atpVariation,atpSplitable»

EcucContainerValue

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

<span id="page-107-2"></span>**Figure 2.24: ECU Configuration Value Top-Level Structure**

A valid [EcucValueCollection](#page-108-3) needs to reference the System description (provided as an ecuExtract) [\[2\]](#page-12-1) that specifies the environment in which the configured ECU op-

— AUTOSAR CONFIDENTIAL —

ECU Configuration Parameter Definition ECU Configuration Parameter Values

«atpVariation» +ecucValue 1..\*

+definition 1

will describe the means to file and structure the actual configuration values.

AUTOSAR CP Release 4.3.1

ARElement AtpStructureElement

System + containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

ARElement

Implementation

BswImplementation + arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+moduleDescription 0..1

Configuration that is relevant for the ECU configured with that ECU Configuration

software modules that are present on this ECU.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

1..\* ref References to the configuration of individual

atpVariation: [RS\_ECUC\_0079]

**Stereotypes:** atpVariation

erates. Additionally it references all Software Module configurations (see section [2.4.2\)](#page-108-0) that are part of this ECU Configuration. It shall be noted that several [EcucValueCol-](#page-108-3)

[lection](#page-108-3)s are allowed in the context of one ecuExtract.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

*Note* This represents the anchor point of the ECU configuration description.

<span id="page-108-3"></span>**Tags:** atp.recommendedPackage=EcucValueCollections

ecuExtract System 1 ref Represents the extract of the System

*Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

Description.

**Table 2.47: EcucValueCollection**

<span id="page-108-2"></span>**[TPS\_ECUC\_02141] Variable reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4)** d The reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The existence can be evaluated using the variant handling mech-

**[TPS\_ECUC\_03016] [EcucModuleConfigurationValues](#page-110-0) properties** d The [EcucModuleConfigurationValues](#page-110-0) subsumes all configuration objects that belong to one managed Software Module, namely Application Software Components, BSW

**[TPS\_ECUC\_02089] The content of [EcucModuleConfigurationValues](#page-110-0) is splitable among several XML-Files** d The [EcucModuleConfigurationValues](#page-110-0) aggregates the [EcucContainerValue](#page-120-3) with the role [container](#page-110-1) and the stereotype atpSplitable which allows the content of a [EcucModuleConfigurationVa-](#page-110-0)

<span id="page-108-1"></span>**[TPS\_ECUC\_02119] Variable existence of container on value side** d The aggregated [container](#page-110-1) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The existence

— AUTOSAR CONFIDENTIAL —

can be evaluated using the variant handling mechanism. c*[\(RS\\_ECUC\\_00078\)](#page-20-13)*

modules, RTE and generic ECU Configuration artifacts (e.g. memory maps). c*()*

[lues](#page-110-0) to be split among several XML-Files (see also section [2.4.2.1\)](#page-114-0). c*()*

*Class* **EcucValueCollection**

<span id="page-108-4"></span>ecucValue [EcucModuleCo](#page-110-0)

[s](#page-110-0)

anism. c*[\(RS\\_ECUC\\_00079\)](#page-20-12)*

109 of 292

<span id="page-108-0"></span>**2.4.2 Module Configurations**

[nfigurationValue](#page-110-0)

**[TPS\_ECUC\_03017] [EcucModuleConfigurationValues](#page-110-0) reference to [BswIm](#page-267-0)[plementation](#page-267-0)** d If the [EcucModuleConfigurationValues](#page-110-0) holds the configuration values of a BSW module, a reference to the according [BswImplementation](#page-267-0) shall

The reference is established to the [BswImplementation](#page-267-0) because this is the most

**[TPS\_ECUC\_03035] Assignment of [EcucModuleConfigurationValues](#page-110-0) to an [EcucModuleDef](#page-33-0)** d The reference [definition](#page-110-2) assigns the [EcucModuleConfigu-](#page-110-0)

<span id="page-109-2"></span>**[TPS\_ECUC\_06066] Order of Container-, Parameter- and Reference-Values** d Container-, Parameter- and Reference-Values shall be ordered according to the [shortName](#page-285-0) of the parameter definition (which is the last chunk of DEFINITION-REF).

<span id="page-109-3"></span>**[TPS\_ECUC\_06067] Sorting criteria for Containers on the Values side** d Containers on the Values side which have the same parameter definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0). Containers without an [index](#page-109-0) are to be sorted after the containers with [index](#page-109-0). Secondary sorting

<span id="page-109-4"></span>**[TPS\_ECUC\_06068] Sorting criteria for References on the Values side** d References on the Values side which have the same definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0). Values without an [in](#page-109-0)[dex](#page-109-0) are to be sorted after the values with [index](#page-109-0). Secondary sorting criterion is the

**[TPS\_ECUC\_06069] Sorting criteria for Parameters on the Values side** d Parameters on the Values side which have the same definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-0). c*()* Values without an [in](#page-109-0)[dex](#page-109-0) are to be sorted after the values with [index](#page-109-0). Secondary sorting criterion is the

The [index](#page-109-0) is defined in the [EcucIndexableValue](#page-109-1) class. [EcucParameterValue](#page-125-1)

<span id="page-109-0"></span>index PositiveInteger 0..1 attr Used to support the specification of ordering of

**Table 2.48: EcucIndexableValue**

— AUTOSAR CONFIDENTIAL —

<span id="page-109-1"></span>parameter values.

**Tags:** xml.sequenceOffset=-5

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

and [EcucAbstractReferenceValue](#page-131-1) inherit from [EcucIndexableValue](#page-109-1).

[rationValues](#page-110-0) to the according [EcucModuleDef](#page-33-0) it is depending on. c*()*

criterion is the [shortName](#page-285-0) of the [EcucContainerValue](#page-120-3). c*()*

<span id="page-109-5"></span>reference value (Base + reference). c*()*

*Class* **EcucIndexableValue (abstract)**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Note* Used to support the specification of ordering of parameter values.

parameter value.

*Base* ARObject

<span id="page-109-6"></span>110 of 292

detailed information available for the configuration.

be provided. c*()*

c*()*

**[TPS\_ECUC\_06072] Container-, Parameter-, and Reference-Values with [re](#page-50-2)[quiresIndex](#page-50-2) set to true** d Container-, Parameter-, and Reference-Values which have the [requiresIndex](#page-50-2) set to true in their definition shall provide an [index](#page-109-0). c*()*

**[TPS\_ECUC\_03031] [EcucModuleDef](#page-33-0) includes standardized and vendor-specific parameter definitions** d The [EcucModuleDef](#page-33-0), to which the [EcucModuleConfig](#page-110-0)[urationValues](#page-110-0) is associated to, is specified by the implementor of the according Software Module. Therefore the [EcucModuleDef](#page-33-0) includes standardized as well as

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as

These two EcucModuleConfigurationValues are used when the base

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

As part of the BSW module description, the EcucModuleConfigurationValues element

The preconfiguredConfiguration contains values for those parameters which are fixed

EcucModuleConfigurationValues (as part of the base ECU configuration) is created to

1..\* aggr Aggregates all containers that belong to this

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-20-13)

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

EcucModuleConfigurationValues element. Typically, this is a vendor specific module

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

module configuration.

variationPoint.shortLabel vh.latestBindingTime=postBuild

xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

configuration.

— AUTOSAR CONFIDENTIAL —

The recommendedConfiguration contains parameter values recommended by the

vendor-specific parameter definitions. c*()*

*Class* **EcucModuleConfigurationValues**

has two different roles:

BSW module vendor.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

by the implementation and cannot be changed.

<span id="page-110-2"></span>definition [EcucModuleDef](#page-33-0) 1 ref Reference to the definition of this

<span id="page-110-0"></span>the RTE and ECU Infrastructure.

fill parameters with initial values.

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

<span id="page-110-1"></span>container [EcucContainerV](#page-120-3) [alue](#page-120-3)

111 of 292

1 attr This is the version info of the ModuleDef ECUC

to / are based on.

up to the module's vendor.

1 attr Specifies the kind of deliverable this

VariantPostBuild.

published information.

**Table 2.49: EcucModuleConfigurationValues**

Figure [2.25](#page-112-0) depicts the different associations between the [EcucModuleConfigu](#page-110-0)[rationValues](#page-110-0) and the Basic Software Module Description. The [BswIm](#page-267-0)[plementation](#page-267-0) may specify a vendor specific pre-configured configuration Value description ([preconfiguredConfiguration](#page-267-1)) that includes the configuration values already assigned by the implementor of the Software Module and a vendor specific recommended configuration Value description ([recommendedConfiguration](#page-267-2)) that

— AUTOSAR CONFIDENTIAL —

Parameter definition to which this values conform

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules

between the definition and value revision labels is

provides. If this element is not used in a particular

recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLinkTime,

this EcucModuleConfigurationValues element is configuring. This is optional because the

EcucModuleConfigurationValues element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common"

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucModuleConfigurationValues element

role (e.g. preconfiguredConfiguration or

0..1 ref Referencing the BSW module description, which

*Attribute Type Mul. Kind Note*

RevisionLabelSt

[EcucConfigurati](#page-54-0) [onVariantEnum](#page-54-0)

[BswImplementa](#page-267-0)

can be used to initialize configuration editors.

[tion](#page-267-0)

ring

ecucDefEd ition

<span id="page-111-0"></span>implement ationConfi gVariant

moduleDe scription

112 of 292

ARElement AtpStructureElement

EcucModuleConfigurationValues

+preconfiguredConfiguration 0..\* +recommendedConfiguration 0..\*

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+ implementationConfigVariant :EcucConfigurationVariantEnum

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 1

+module 1..\* +ecucValue 1..\*

+moduleDescription 0..1

**Figure 2.25: Dependencies of ModuleConfigurations**

**[TPS\_ECUC\_02103] Configuration variant of [EcucModuleConfigurationVal](#page-110-0)[ues](#page-110-0)** d The [implementationConfigVariant](#page-111-0) specifies which configuration variant has been chosen for this [EcucModuleConfigurationValues](#page-110-0). The choice is taken from the [supportedConfigVariant](#page-33-4) elements specified in the [EcucModuleDef](#page-33-0) associated to this [EcucModuleConfigurationValues](#page-110-0). The values [preconfig](#page-267-1)[uredConfiguration](#page-267-1) and [recommendedConfiguration](#page-267-2) are for documentation

The element [supportedConfigVariant](#page-33-4) is described in section [2.3.2](#page-32-0) and sec-

**[TPS\_ECUC\_02147] Introducing new post build variants at post build configuration time** d In order to indicate that new post build variants are intended to be added at post build configuration time, the configuration values of a BSW module shall contain

Note that this post build [VariationPoint](#page-288-0) can be defined such that its [PostBuild-](#page-283-0)[VariantCondition](#page-283-0)s are always fulfilled. This means that if there are no post build [VariationPoint](#page-288-0)s defined in the configuration values of one BSW module, it is not

To illustrate the structure of an ECU Configuration Value description example [2.28](#page-113-0) depicts the top-level structure of an ECU Configuration Value description XML file that conforms to the ECU Configuration Definition XML file that was presented in exam-

— AUTOSAR CONFIDENTIAL —

possible to add a new post build variant at post build configuration time.

ARElement AtpBlueprint AtpBlueprintable

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

<span id="page-112-0"></span>+ arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

EcucDefinitionCollection

EcucModuleDef

«atpUriDef»

+ supportedConfigVariant :EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

purposes and cannot be used for code generation. c*()*

at least one post build [VariationPoint](#page-288-0). c*()*

+ apiServicePrefix :CIdentifier [0..1] + postBuildVariantSupport :Boolean [0..1]

+refinedModuleDef 0..1

<span id="page-112-1"></span>tion [2.3.4.3.2.](#page-51-4)

113 of 292

ARElement

+ ecucDefEdition :RevisionLabelString

BswImplementation

System + containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

EcucValueCollection

«atpVariation»

+ecuExtract 1

AUTOSAR CP Release 4.3.1

ARElement

Implementation

ple [2.6.](#page-35-1) Please note that it is allowed to have an arbitrary number of packages before

The only [supportedConfigVariant](#page-33-4) of example [2.6](#page-35-1) is taken for the [implementa-](#page-111-0)

a module package definition (e.g. /AUTOSAR/Ecuc\_VendorX/CanIf/...).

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

<span id="page-113-0"></span>[tionConfigVariant](#page-111-0) element.

**<SHORT-NAME>**ECUC1**</SHORT-NAME>**

**<SHORT-NAME>**Configuration**</SHORT-NAME>**

**CONFIGURATION-VALUES-REF>**

**<SHORT-NAME>**theRteConfig**</SHORT-NAME>**

theEcuExtractForEcuXY**</ECU-EXTRACT-REF>**

**<SHORT-NAME>**theGeneration**</SHORT-NAME>**

**<ECUC-VALUE-COLLECTION>**

**<ECUC-VALUES>**

**</ECUC-VALUES>**

**REF> <CONTAINERS>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE>**

114 of 292

**</ECUC-VALUE-COLLECTION>**

**DEFINITION-REF>**

**CONFIG-VARIANT>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**Example 2.28 <AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-114-0"></span>**2.4.2.1 Splitable ModuleConfiguration**

with the stereotype atpSplitable.

Generic Structure Template [\[7\]](#page-12-6).

can be used to describe both values.

Value value is given.

one XML file.

115 of 292

In the document *Generic Structure Template* [\[7\]](#page-12-6) it is specified that the elements of an aggregation are allowed to be split over several XML files if the relationship is marked

The stereotype atpSplitable has been introduced to support the delivery of *one* module's [EcucModuleConfigurationValues](#page-110-0) in *several* XML files, see also

Each splitable property (attribute, aggregation, reference) need to be uniquely identifiable. This happens usually by [shortName](#page-285-0). The DEFINITION-REF can also be used. For example, the [EcucParameterValue](#page-125-1)s of an [EcucContainerValue](#page-120-3) are allowed to be split over several XML files. Each [EcucParameterValue](#page-125-1) is uniquely identifiable via the reference to the [EcucParameterDef](#page-59-0). More details can be found in the

In Example [2.29](#page-115-0) a simple definition of a module's configuration parameters is shown. It just consists of one container which has two parameters, one parameter defined to be PRE-COMPILE time configurable and the other parameter is POST-BUILD time configurable with respect to both their value and multiplicity. The values and the multiplicities for these parameters are defined in different process steps and therefore two XML files

In example [2.30](#page-116-0) the value for the PRE-COMPILE time parameter ComSignalLength is specified, while in example [2.31](#page-116-1) the POST-BUILD parameter's ComSignalInit-

The XML structure in both EcucModuleConfigurationValues XML files is equivalent with respect to the packages and containers. In both XML files a container with the name theSignal is defined. It is up to the configuration tool to *merge* the content of these two files into one model. Also is the number of possible XML files not limited, so it would be possible (although probably not reasonable) to put each parameter value into

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Autosar Methodology [\[1\]](#page-12-0) chapter 2.7.8.3 and 2.7.8.4 for use-cases.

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

116 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

117 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

118 of 292

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Identifiable

+subContainer \*

«atpVariation,atpSplitable»

EcucContainerValue

EcucParameterValue + isAutoValue :Boolean [0..1]

+parameterValue \*

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

«atpVariation,atpSplitable»

+ index :PositiveInteger [0..1]

<span id="page-118-0"></span>**2.4.3 Parameter Container Description**

as well as a [EcucParameterValue](#page-125-1) and a ParameterType.

EcucContainerDef

+ postBuildVariantMultiplicity :Boolean [0..1] + requiresIndex :Boolean [0..1]

> +choice «atpSplitable» \*

all variants bound at post-build time. c*()*

c*()*

119 of 292

<span id="page-118-1"></span>EcucCommonAttributes

EcucParamConfContainerDef

+subContainer \* «atpSplitable»

EcucChoiceContainerDef EcucIndexableValue

EcucDefinitionElement

EcucParameterDef + symbolicNameValue :Boolean + withAuto :Boolean [0..1]

+parameter \* «atpSplitable»

Symmetrically to the parameter container definition (see section [2.3.3\)](#page-36-0) the parameter container description is specified to group other containers, parameter values and references. Figure [2.26](#page-118-1) depicts the general structure of the configuration container Value description and its association to the configuration definition. The dependencies reflect the direct relationship between a [EcucContainerValue](#page-120-3) and a [EcucContainerDef](#page-37-0)

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 1

+definition 1

**Figure 2.26: Parameter container Value description**

**[TPS\_ECUC\_03012] [EcucContainerValue](#page-120-3) defines a namespace for all included containers, parameters and references** d The [EcucContainerValue](#page-120-3) inherits from [Identifiable](#page-275-0) defining a namespace for all [EcucContainerValue](#page-120-3), [EcucParam](#page-125-1)[eterValue](#page-125-1) and [EcucReferenceValue](#page-132-1) that belong to that [EcucContainerValue](#page-120-3).

<span id="page-118-2"></span>**[TPS\_ECUC\_08043] The number of [EcucContainerValue](#page-120-3) instances in postbuild time updated ECU configurations** d ECU configuration tools shall check that the number of [EcucContainerValue](#page-120-3) instances of [EcucContainerDef](#page-37-0)s with [Pre-](#page-54-1)[Compile](#page-54-1) or [Link](#page-54-2) [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) in the [Variant-](#page-54-6)[PostBuild](#page-54-6) [multiplicityConfigClass](#page-37-3).[configVariant](#page-52-1) within identical [Ecuc-](#page-120-3)[ContainerValue](#page-120-3)s or [EcucModuleConfigurationValues](#page-110-0)s (the qualified [short-](#page-285-0)[Name](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigurationValues](#page-110-0)

<span id="page-118-3"></span>**[TPS\_ECUC\_08044] The number of [EcucContainerValue](#page-120-3) instances in different post-build variants** d ECU configuration tools shall check that the number of [EcucContainerValue](#page-120-3) instances of [EcucContainerDef](#page-37-0)s with [postBuildVari](#page-37-1)[antMultiplicity](#page-37-1) set to false within identical [EcucContainerValue](#page-120-3)s or [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in

— AUTOSAR CONFIDENTIAL —

is the same) is the same in ECU configurations updated at post-build time. c*()*

**[TPS\_ECUC\_03019] [EcucContainerValue](#page-120-3) [definition](#page-120-4) reference** d The reference [definition](#page-120-4) assigns the [EcucContainerValue](#page-120-3) to the according [EcucCon-](#page-37-0)

If the configuration Value description would be provided without an according configuration definition an editor could not reconstruct what kind of [EcucContainerDef](#page-37-0) a

<span id="page-119-0"></span>**[TPS\_ECUC\_03011] [EcucContainerDef](#page-37-0)s with [lowerMultiplicity](#page-47-1)** < **1 and the effect on the corresponding [EcucContainerValue](#page-120-3)s** d If a [EcucContainerDef](#page-37-0) has specified a [lowerMultiplicity](#page-47-1) < 1 the corresponding [EcucContainerValue](#page-120-3) may be omitted in the ECU Configuration Value description because of being treated

[tainerDef](#page-37-0)[22](#page-119-1) it is depending on. c*()*

[EcucContainerValue](#page-120-3) is based upon.

<span id="page-119-1"></span><sup>22</sup>including all [EcucContainerDef](#page-37-0)'s decendants

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

120 of 292

as optional. c*[\(RS\\_ECUC\\_00055\)](#page-19-7)*

<span id="page-120-3"></span>1 ref Reference to the definition of this Container in the ECU Configuration Parameter Definition.

**Tags:** xml.sequenceOffset=-10

this Container.

Label

Label

**Table 2.50: EcucContainerValue**

<span id="page-120-0"></span>**[TPS\_ECUC\_02120] Variable [subContainer](#page-120-5)s** d The aggregated [subContainer](#page-120-5) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The existence can be evaluated

<span id="page-120-1"></span>**[TPS\_ECUC\_02121] Variable [parameterValue](#page-120-6)s** d The aggregated [parameter-](#page-120-6)[Value](#page-120-6) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The existence can be eval-

<span id="page-120-2"></span>**[TPS\_ECUC\_02122] Variable [referenceValue](#page-120-7)s** d The aggregated [reference-](#page-120-7)[Value](#page-120-7) is subject to variant handling (see section [2.3.4.1\)](#page-45-1). The existence can be eval-

In example [2.32](#page-121-0) a snippet of an ECU Configuration Value description XML file is shown that conforms to the ECU Configuration Parameter Definition described in example [2.7.](#page-41-1)

— AUTOSAR CONFIDENTIAL —

using the variant handling mechanism. c*[\(RS\\_ECUC\\_00078\)](#page-20-13)*

uated using the variant handling mechanism. c*[\(RS\\_ECUC\\_00079\)](#page-20-12)*

uated using the variant handling mechanism. c*[\(RS\\_ECUC\\_00079\)](#page-20-12)*

container.

\* aggr Aggregates all ECU Configuration Values within

atpVariation: [\[RS\\_ECUC\\_00079\]](#page-20-12)

vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container.

atpVariation: [\[RS\\_ECUC\\_00079\]](#page-20-12)

vh.latestBindingTime=postBuild

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-20-13)

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

\* aggr Aggregates all sub-containers within this

variationPoint.shortLabel vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=definition, variationPoint.short

**Tags:** atp.Splitkey=definition, variationPoint.short

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Class* **EcucContainerValue**

<span id="page-120-4"></span>definition [EcucContainerD](#page-37-0) [ef](#page-37-0)

[Value](#page-125-1)

<span id="page-120-6"></span>parameter Value

<span id="page-120-7"></span>referenceV alue

<span id="page-120-5"></span>subContai ner

121 of 292

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mul. Kind Note*

[EcucParameter](#page-125-1)

[EcucAbstractRe](#page-131-1) [ferenceValue](#page-131-1)

[EcucContainerV](#page-120-3)

[alue](#page-120-3)

*Note* Represents a Container definition in the ECU Configuration Description.

*Base* ARObject, [EcucIndexableValue,](#page-109-1) [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

The container RteGeneration is specified to have an [upperMultiplicity](#page-47-0) of 1, so there can only be one [EcucContainerValue](#page-120-3) representation. The container SwComponentInstance has an [upperMultiplicity](#page-47-0) of \*, so there can be several repre-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</IMPLEMENTATION-CONFIG**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/some\_path /theUsed\_Rte\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucDefs/Rte/SwComponentInstance**</DEFINITION-REF>**

EcucDefs/Rte/SwComponentInstance**</DEFINITION-REF>**

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

<span id="page-121-0"></span>sentations of this [EcucContainerValue](#page-120-3).

**<SHORT-NAME>**theRteConfig**</SHORT-NAME>**

**<SHORT-NAME>**theGeneration**</SHORT-NAME>**

**<SHORT-NAME>**SwcInstance1**</SHORT-NAME>**

**<SHORT-NAME>**SwcInstance2**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

122 of 292

**Example 2.32**

**REF>**

**<CONTAINERS>**

**-VARIANT>**

**[TPS\_ECUC\_03020] [EcucChoiceContainerDef](#page-42-1) on the value side** d In the ECU Configuration Parameter Definition the container choices are specified as part of the [EcucChoiceContainerDef](#page-42-1). On the Value side a [EcucChoiceContainerDef](#page-42-1) is treated as a usual container, though it depends on the [upperMultiplicity](#page-47-0) of the [EcucChoiceContainerDef](#page-42-1) how often the choice can be taken. Which choice has been taken is defined by the <DEFINITION-REF> of the <SUB-CONTAINER>. c*()*

Example [2.33](#page-122-1) depicts the notation of a filled out [EcucChoiceContainerDef](#page-42-1) as de-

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComGwMapping/ComGwSource/ComGwSignal**</**

<span id="page-122-0"></span>**2.4.3.1 Choice Containers**

scribed in example [2.8.](#page-43-1)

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

123 of 292

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComGwMapping/ComGwDestination/ComGwSignal**</**

**DEFINITION-REF>**

**<SHORT-NAME>**myGwDestination022**</SHORT-NAME>**

**<SHORT-NAME>**myGwDestination023**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

/EcucDefs/Com/ComGwMapping/ComGwDestination/ ComGwDestinationDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**myGwDestination023a**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

124 of 292

Identifiable EcucContainerValue

EcucAddInfoParamValue «atpMixed»

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+value 1 DocumentationBlock

+subContainer \* «atpVariation,atpSplitable»

In the ECU Configuration Parameter Definition exist individual elements for the different types of parameters (e.g. Boolean, Integer, String, see section [2.3.5\)](#page-57-0). On the ECU Configuration Value description side this distinction is no longer needed, because every parameter value element references the corresponding definition element and

However there is a different distinction for the parameter values based on the variant handling implementation (see section [2.3.4.1\)](#page-45-1) and the documentation support (see

**[TPS\_ECUC\_03006] [EcucParameterValue](#page-125-1) is the base class for all parameter values** d All metamodel classes specifying parameter values are derived from [Ecuc-](#page-125-1)

> <span id="page-124-1"></span>EcucTextualParamValue + value :VerbatimString

**Figure 2.27: Parameter description**

<span id="page-124-3"></span>**[TPS\_ECUC\_03007] Attribute value stores the configuration value in XML-based description** d All inheriting metamodel classes representing an ECU Configuration Value specify an attribute value that stores the configuration value in XML-based

**[TPS\_ECUC\_03038] Assignment of an [EcucParameterValue](#page-125-1) to the corresponding [EcucParameterDef](#page-59-0)** d The reference [definition](#page-125-2) assigns the [EcucParame](#page-125-1)[terValue](#page-125-1)[23](#page-124-2) to the according [EcucParameterDef](#page-59-0) it is providing the value for. c*()*

**[TPS\_ECUC\_03009] A defaultValue that is specified in the ECU Configuration Parameter Definition may be used as the initial value in the ECU Configuration Value description** d If a defaultValue is specified in the ECU Configuration Parameter Definition that given value can be used as the initial value of the according [EcucParameterValue](#page-125-1) for the ECU Configuration Value description as explained in

— AUTOSAR CONFIDENTIAL —

+parameterValue «atpVariation,atpSplitable» \*

ECU Configuration Parameter Definition ECU Configuration Parameter Values

EcucNumericalParamValue «atpVariation» + value :Numerical

EcucParameterValue + isAutoValue :Boolean [0..1]

EcucIndexableValue + index :PositiveInteger [0..1]

<span id="page-124-0"></span>**2.4.4 Parameter Values**

therefore has its type bound.

[ParameterValue](#page-125-1) (see figure [2.27\)](#page-124-1). c*()*

+definition 1

EcucCommonAttributes EcucParameterDef + symbolicNameValue :Boolean + withAuto :Boolean [0..1]

section [2.3.5.9\)](#page-72-0).

description. c*()*

<span id="page-124-4"></span>section [4.2.](#page-230-0) c*()*

125 of 292

<span id="page-124-2"></span><sup>23</sup>and all its sub-classes

<span id="page-125-1"></span>defining the ECU Configuration Parameter Values. These are not intended as documentation but are

EcucParameterValue subclasses in the ECU

definition the isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These

re-generation of other modules which reference

If isAutoValue is not present the default is "false".

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**[TPS\_ECUC\_08054] Semantic of an optional parameter that is not present in the ECU Configuration Value description** d The semantic of an optional parameter that is not present in the ECU Configuration Value description is that there is no parameter value available, even if the ECU Parameter Definition provides a default value. c*()*

<span id="page-125-3"></span>**[TPS\_ECUC\_03034] Each parameter in an ECU Configuration Value description shall have a value** d In a well-formed and completed ECU Configuration Value description each provided parameter needs to have a value specified even if it is just

For further rules how a value can be provided if no defaultValue is specified in the

**[TPS\_ECUC\_03010] Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description** d If an ECU Configuration Parameter has specified a [lowerMultiplicity](#page-47-1) < 1 an ECU Configuration Value may be left out in the ECU Configuration Value description

annotation Annotation \* aggr Possibility to provide additional notes while

mere design notes.

1 ref Reference to the definition of this

Boolean 0..1 attr If withAuto is set to "true" for this parameter

these values.

**Table 2.51: EcucParameterValue**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=10

Configuration Parameter Definition.

implicit updated values might require a

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=-10

copied from the defaultValue of the ECU Configuration Definition. c*()*

<span id="page-125-0"></span>ECU Configuration Definition see section [4.2.](#page-230-0)

*Class* **EcucParameterValue (abstract)**

*Base* ARObject, [EcucIndexableValue](#page-109-1)

<span id="page-125-2"></span>definition [EcucParameter](#page-59-0) [Def](#page-59-0)

isAutoValu

<span id="page-125-4"></span>126 of 292

e

*Attribute Type Mul. Kind Note*

because of being treated as optional. c*[\(RS\\_ECUC\\_00055\)](#page-19-7)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

**[TPS\_ECUC\_08045] The value of [EcucParameterValue](#page-125-1) instances in post-build time updated ECU configurations** d ECU configuration tools shall check that the value of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-59-0)s with [Pre-](#page-54-1)[Compile](#page-54-1) or [Link](#page-54-2) [valueConfigClass](#page-50-0).[configClass](#page-52-0) in the [VariantPostBuild](#page-54-6) [valueConfigClass](#page-50-0).[configVariant](#page-52-1) within identical [EcucContainerValue](#page-120-3)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfig](#page-110-0)[urationValues](#page-110-0) is the same) is the same in ECU configurations updated at post-build

<span id="page-126-1"></span>**[TPS\_ECUC\_08046] The value of [EcucParameterValue](#page-125-1) instances in different post-build variants** d ECU configuration tools shall check that the value of [Ecuc-](#page-125-1)[ParameterValue](#page-125-1) instances of [EcucParameterDef](#page-59-0)s with [postBuildVariant-](#page-49-2)[Value](#page-49-2) set to false within identical [EcucContainerValue](#page-120-3)s (the qualified [short-](#page-285-0)[Name](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigurationValues](#page-110-0)

<span id="page-126-2"></span>**[TPS\_ECUC\_08047] The number of [EcucParameterValue](#page-125-1) instances in postbuild time updated ECU configurations** d ECU configuration tools shall check that the number of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-59-0)s with [Pre-](#page-54-1)[Compile](#page-54-1) or [Link](#page-54-2) [multiplicityConfigClass](#page-49-3).[configClass](#page-52-0) in the [Variant-](#page-54-6)[PostBuild](#page-54-6) [multiplicityConfigClass](#page-49-3).[configVariant](#page-52-1) within identical [Ecuc-](#page-120-3)[ContainerValue](#page-120-3)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in ECU configu-

<span id="page-126-3"></span>**[TPS\_ECUC\_08048] The number of [EcucParameterValue](#page-125-1) instances in different post-build variants** d ECU configuration tools shall check that the number of [EcucParameterValue](#page-125-1) instances of [EcucParameterDef](#page-59-0)s with [postBuildVari](#page-49-0)[antMultiplicity](#page-49-0) set to false within identical [EcucParameterValue](#page-125-1)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigu](#page-110-0)[rationValues](#page-110-0) is the same) is the same in all variants bound at post-build time. c

<span id="page-126-0"></span>**[TPS\_ECUC\_08002] Introduction of new [EcucParamConfContainerDef](#page-40-1) instances in updated post-build configuration** d If a new [EcucParamConfContain](#page-40-1)[erDef](#page-40-1) instance is introduced according to the [\[TPS\\_ECUC\\_08000\]](#page-38-1) in an updated post-build configuration, each [EcucParameterValue](#page-125-1) and [EcucReferenceValue](#page-132-1) within that [EcucParamConfContainerDef](#page-40-1) instance and its aggregated [Ecuc-](#page-40-1)[ParamConfContainerDef](#page-40-1)s instanced in the role [subContainer](#page-40-0) may be assigned a new value and have arbitrary number of instances (if [upperMultiplicity](#page-47-0) is greater than [lowerMultiplicity](#page-47-1)) regardless of its [valueConfigClass](#page-50-0) and [multiplic-](#page-49-3)

Example: HandleId value of an existing ComIPdu shall not be changed at post-build time as it is link-time configurable. However if a new ComIPdu instance is introduced at post-build time, it shall receive a new HandleId value. This basically means that [val](#page-50-0)[ueConfigClass](#page-50-0) and [multiplicityConfigClass](#page-49-3) are applicable only to parame-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[ityConfigClass](#page-49-3) ([PreCompile](#page-54-1), [Link](#page-54-2) or [PostBuild](#page-54-3)), respectively. c*()*

is the same) is the same in all variants bound at post-build time. c*()*

rations updated at post-build time. c*()*

time. c*()*

*()*

127 of 292

ters and references in container instances which already exist in the initial configuration

<span id="page-127-4"></span>**[constr\_5502] Introduction of new [EcucParameterValue](#page-125-1)s of type [EcucFunc](#page-68-3)[tionNameDef](#page-68-3) at post-build time** d In case a new [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-3) (see Chapter [2.3.5.6\)](#page-68-0) is introduced at post-build time, it's value shall be one of the existing function names (e.g. callouts). This means that it is

For the storage of values of parameters which do not have a numerical representation

**[TPS\_ECUC\_02126] Values for parameter types stored in the element [EcucTex-](#page-127-1)**

The actual value is stored in the element [value](#page-127-2) as [VerbatimString](#page-289-0) and shall conform to the definition of the ECU Configuration Parameter Definition which is referenced in the [definition](#page-125-2) element. The restrictions on the textual representation specified in section [2.3.5.4,](#page-66-0) section [2.3.5.5,](#page-67-0) section [2.3.5.6](#page-68-0) and section [2.3.5.7](#page-69-0) are applicable to

In case the value of the [EcucTextualParamValue](#page-127-1) shall be affected by the variant handling, the existence of the individual alternative [EcucTextualParamValue](#page-127-1) elements shall be made variant. The value element itself can not be affected by variant

<span id="page-127-2"></span>value [VerbatimString](#page-289-0) 1 attr Value of the parameter, not subject to variant

**Table 2.52: EcucTextualParamValue**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-127-1"></span>handling.

not allowed to introduce new functions at post-build time. c*()*

<span id="page-127-3"></span>the element [EcucTextualParamValue](#page-127-1) shall be used.

• [EcucAbstractStringParamDef](#page-66-2) and its sub-classes

shall be stored in the element [EcucTextualParamValue](#page-127-1). c*()*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base* ARObject, [EcucIndexableValue,](#page-109-1) [EcucParameterValue](#page-125-1)

*Attribute Type Mul. Kind Note*

**[tualParamValue](#page-127-1)** d Values for parameter types

• [EcucEnumerationParamDef](#page-69-2)

the corresponding value specifications.

*Class* **EcucTextualParamValue**

handling.

128 of 292

before the post-build updates.

<span id="page-127-0"></span>**2.4.4.1 Textual Parameter Value**

**2.4.4.1.1 Examples of EcucTextualParamValue**

**<VALUE>**MyPimInitValuesLightMaster**</VALUE>**

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

RteGeneration/RteGenerationMode**</DEFINITION-REF>**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base* ARObject, [EcucIndexableValue,](#page-109-1) [EcucParameterValue](#page-125-1)

<span id="page-128-2"></span>[SymbolDef](#page-68-1) for example [2.14.](#page-68-2)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-128-3"></span>[NameDef](#page-68-3) for example [2.15.](#page-69-1)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-128-4"></span>[tionParamDef](#page-69-2) for example [2.16.](#page-71-0)

**<VALUE>**CompatibilityMode**</VALUE>**

<span id="page-128-0"></span>**2.4.4.2 Numerical Parameter Value**

*Class* **EcucNumericalParamValue**

*Attribute Type Mul. Kind Note*

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**Example 2.34**

**Example 2.35**

**Example 2.36**

129 of 292

Example [2.34](#page-128-2) depicts the configuration description of definition type [EcucLinker-](#page-68-1)

**<DEFINITION-REF DEST=**"ECUC-LINKER-SYMBOL-DEF"**>**/AUTOSAR/EcucDefs/Rte/ Resource/Pim/RtePimInitializationSymbol**</DEFINITION-REF>**

Example [2.35](#page-128-3) depicts the configuration description of definition type [EcucFunction-](#page-68-3)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

Example [2.36](#page-128-4) depicts the configuration description of definition type [EcucEnumera-](#page-69-2)

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

If the value of a configuration parameter shall be provided as subject to variant handling the element [EcucNumericalParamValue](#page-128-1) shall be used. The [value](#page-129-4) element of [EcucNumericalParamValue](#page-128-1) is defined as «atpVariation» (see section [2.3.4.1\)](#page-45-1).

— AUTOSAR CONFIDENTIAL —

<span id="page-128-1"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

atpVariation: [\[RS\\_ECUC\\_00080\]](#page-20-14)

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

*Attribute Type Mul. Kind Note*

**2.4.4.2.1 Examples of EcucNumericalParamValue**

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

tion [2.3.4.1\)](#page-45-1). c*[\(RS\\_ECUC\\_00080\)](#page-20-14)*

<span id="page-129-1"></span>[ParamDef](#page-61-4) for example [2.11.](#page-61-6)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

<span id="page-129-2"></span>[gerParamDef](#page-63-2) for example [2.12.](#page-63-6)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-129-3"></span>[ParamDef](#page-64-3) for example [2.13.](#page-65-3)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**74.8**</VALUE>**

**<VALUE>**1**</VALUE>**

**Example 2.37**

**Example 2.38**

**Example 2.39**

130 of 292

<span id="page-129-4"></span>value Numerical 1 attr Value which is subject to variant handling.

**Table 2.53: EcucNumericalParamValue**

<span id="page-129-0"></span>**[TPS\_ECUC\_02142] Variable value of [EcucNumericalParamValue](#page-128-1).[value](#page-129-4)** d The value of [EcucNumericalParamValue](#page-128-1).[value](#page-129-4) is subject to variant handling (see sec-

Example [2.37](#page-129-1) depicts the configuration description of definition type [EcucBoolean-](#page-61-4)

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Example [2.38](#page-129-2) depicts the configuration description of definition type [EcucInte-](#page-63-2)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

Example [2.39](#page-129-3) depicts the configuration description of definition type [EcucFloat-](#page-64-3)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-FLOAT-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/ RunnableEntityMapping/SchedulingPeriod**</DEFINITION-REF>**

RteGeneration/RTE\_DEV\_ERROR\_DETECT**</DEFINITION-REF>**

<span id="page-130-0"></span>**2.4.4.3 AddInfo Parameter Value**

*Class* **EcucAddInfoParamValue**

value Documentation Block

<span id="page-130-2"></span>[foParamDef](#page-72-2) for example [2.17.](#page-72-3)

**<ECUC-ADD-INFO-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-ADD-INFO-PARAM-VALUE>**

**Example 2.40**

**<VALUE> <P>**

**</P> </VALUE>**

elements.

131 of 292

<span id="page-130-4"></span>Type [EcucAddInfoParamDef](#page-72-2) (see section [2.3.5.9\)](#page-72-0).

The only type-specific distinction for the values is the ECU Configuration Parameter

**[TPS\_ECUC\_02123] The value of the parameter type [EcucAddInfoParamDef](#page-72-2)** d The value of the parameter type [EcucAddInfoParamDef](#page-72-2) shall be provided in the element [EcucAddInfoParamValue](#page-130-3). This allows the usage of formated text (see

**Table 2.54: EcucAddInfoParamValue**

Example [2.40](#page-130-2) depicts the configuration description of definition type [EcucAddIn-](#page-72-2)

**<DEFINITION-REF DEST=**"ECUC-ADD-INFO-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Dcm/Dtc**<**

Figure [2.28](#page-131-2) depicts the ECU Configuration Metamodel to reference other description

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<L-1 L=**"EN"**>**Description of the Dtc 0815.**</L-1>**

<span id="page-130-1"></span>**2.4.5 References in the ECU Configuration Metamodel**

<span id="page-130-3"></span>1 aggr Holds the content of the formated text.

AUTOSAR Generic Structure Template [\[7\]](#page-12-6) for further information). c*()*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* This parameter corresponds to EcucAddInfoParamDef. *Base* ARObject, [EcucIndexableValue,](#page-109-1) [EcucParameterValue](#page-125-1)

*Attribute Type Mul. Kind Note*

EcucReferenceValue

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

MultilanguageReferrable Identifiable + category :CategoryString [0..1] + uuid :String [0..1]

+subContainer \*

+referenceValue \* «atpVariation,atpSplitable»

«atpVariation,atpSplitable»

ECU Configuration Parameter Definition ECU Configuration Parameter Values

<span id="page-131-2"></span>**Figure 2.28: Parameter references**

**[TPS\_ECUC\_03032] Generalization of all reference types** d The metamodel class [EcucAbstractReferenceValue](#page-131-1) acts as the generalization of all reference types in

**[TPS\_ECUC\_03039] [EcucAbstractReferenceValue](#page-131-1) [definition](#page-132-2) reference** d The reference [definition](#page-132-2) assigns the [EcucAbstractReferenceValue](#page-131-1)[24](#page-131-3) to the

<span id="page-131-0"></span>**[TPS\_ECUC\_03030] [EcucAbstractReferenceDef](#page-74-2)s with [lowerMultiplicity](#page-47-1)** < **1 and the effect on the corresponding [EcucAbstractReferenceValue](#page-131-1)s** d If a [EcucAbstractReferenceDef](#page-74-2) has specified a [lowerMultiplicity](#page-47-1) < 1 an according [EcucAbstractReferenceValue](#page-131-1) may be omitted in the ECU Configuration

Value description because of being treated as optional. c*[\(RS\\_ECUC\\_00055\)](#page-19-7)*

*Note* Abstract class to be used as common parent for all reference values in the ECU

— AUTOSAR CONFIDENTIAL —

EcucIndexableValue EcucContainerValue

EcucCommonAttributes EcucAbstractReferenceDef

EcucChoiceReferenceDef

the ECU Configuration Value description. c*()*

*Class* **EcucAbstractReferenceValue (abstract)**

<span id="page-131-1"></span>Configuration Description.

*Attribute Type Mul. Kind Note*

*Base* ARObject, [EcucIndexableValue](#page-109-1)

<span id="page-131-3"></span><sup>24</sup>and all its descendants

132 of 292

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue :Boolean [0..1]

EcucUriReferenceDef

EcucReferenceDef

EcucSymbolicNameReferenceDef

EcucInstanceReferenceDef + destinationContext :String + destinationType :String

according [EcucAbstractReferenceDef](#page-74-2) it is depending on. c*()*

EcucAbstractExternalReferenceDef

+definition 1

EcucForeignReferenceDef + destinationType :String

AUTOSAR CP Release 4.3.1

EcucIndexableValue EcucAbstractReferenceValue

AtpFeature

«instanceRef» +value 1

EcucInstanceReferenceValue

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

EcucAbstractReferenceValue subclasses in the ECU Configuration Parameter Definition.

*Attribute Type Mul. Kind Note*

<span id="page-132-2"></span>definition [EcucAbstractRe](#page-74-2)

[ferenceDef](#page-74-2)

[Referrable](#page-284-0). c*[\(RS\\_ECUC\\_00072\)](#page-19-14)*

*Class* **EcucReferenceValue**

tail. c*()*

133 of 292

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

**Table 2.55: EcucAbstractReferenceValue**

<span id="page-132-0"></span>**[TPS\_ECUC\_03027] [EcucReferenceValue](#page-132-1) provides the mechanism to reference model elements that are [Referrable](#page-284-0)** d The metamodel class [EcucRef](#page-132-1)[erenceValue](#page-132-1) provides the mechanism to reference to any model element of type

**[TPS\_ECUC\_03028] [EcucReferenceValue](#page-132-1) describes [EcucReferenceDef](#page-75-0)s, [EcucChoiceReferenceDef](#page-76-1)s, [EcucForeignReferenceDef](#page-78-1)s and [EcucSymbol](#page-82-0)[icNameReferenceDef](#page-82-0)s in the Ecu Configuration Value description** d [EcucRef](#page-132-1)[erenceValue](#page-132-1) provides the means to describe all kinds of reference definitions except an [EcucInstanceReferenceDef](#page-79-1), which is described in section [2.4.5.1](#page-134-0) in more de-

**[TPS\_ECUC\_03029] [EcucChoiceReferenceDef](#page-76-1) translates to a [EcucRefer](#page-132-1)[enceValue](#page-132-1) in the ECU Configuration Value description** d A [EcucChoiceRef](#page-76-1)[erenceDef](#page-76-1) translates to a [EcucReferenceValue](#page-132-1) in the ECU Configuration Value description because the choice has to be resolved in that description. Therefore no

*Note* Used to represent a configuration value that has a parameter definition of type EcucAbstractReferenceDef (used for all of its specializations excluding

value [Referrable](#page-284-0) 1 ref Specifies the destination of the reference.

**Table 2.56: EcucReferenceValue**

<span id="page-132-3"></span>**[TPS\_ECUC\_08049] The value of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time updated ECU configurations** d ECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractRe](#page-74-2)[ferenceDef](#page-74-2)s with [PreCompile](#page-54-1) or [Link](#page-54-2) [valueConfigClass](#page-50-0).[configClass](#page-52-0) in the [VariantPostBuild](#page-54-6) [valueConfigClass](#page-50-0).[configVariant](#page-52-1) within identical [Ecuc-](#page-120-3)[ContainerValue](#page-120-3)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

special configuration Value description type is introduced. c*()*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Base* ARObject, [EcucAbstractReferenceValue,](#page-131-1) [EcucIndexableValue](#page-109-1)

<span id="page-132-1"></span>EcucInstanceReferenceDef).

*Attribute Type Mul. Kind Note*

1 ref Reference to the definition of this

**Tags:** xml.sequenceOffset=-10

the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in ECU configu-

<span id="page-133-1"></span>**[TPS\_ECUC\_08050] The value of [EcucAbstractReferenceValue](#page-131-1) instances in different post-build variants** d ECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractReferenceDef](#page-74-2)s with [postBuildVariantValue](#page-49-2) set to false within identical [EcucContainer-](#page-120-3)[Value](#page-120-3)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0) is the same) is the same in all variants bound at

<span id="page-133-2"></span>**[TPS\_ECUC\_08051] The number of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time updated ECU configurations** d ECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractReferenceDef](#page-74-2)s with [PreCompile](#page-54-1) or [Link](#page-54-2) [multiplicityCon](#page-49-3)[figClass](#page-49-3).[configClass](#page-52-0) in the [VariantPostBuild](#page-54-6) [multiplicityConfig-](#page-49-3)[Class](#page-49-3).[configVariant](#page-52-1) within identical [EcucContainerValue](#page-120-3)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigura](#page-110-0)[tionValues](#page-110-0) is the same) is the same in ECU configurations updated at post-build

<span id="page-133-3"></span>**[TPS\_ECUC\_08052] The number of [EcucAbstractReferenceValue](#page-131-1) instances in different post-build variants** d ECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-131-1) instances of [EcucAbstractReferenceDef](#page-74-2)s with [postBuildVariantMultiplicity](#page-49-0) set to false within identical [EcucParam](#page-125-1)[eterValue](#page-125-1)s (the qualified [shortName](#page-285-0) path starting from the [shortName](#page-285-0) of the [EcucModuleConfigurationValues](#page-110-0) is the same) is the same in all variants bound

**[TPS\_ECUC\_02093] Referenced containers shall be part of the same [EcucVal](#page-108-3)[ueCollection](#page-108-3) as the reference itself** d If a [EcucAbstractReferenceValue](#page-131-1) references a container within some [EcucModuleConfigurationValues](#page-110-0) the referenced container shall be part of a [EcucModuleConfigurationValues](#page-110-0) which is it-

According to figure [2.24](#page-107-2) a [EcucModuleConfigurationValues](#page-110-0) is part of the [Ecuc-](#page-108-3)

The following examples will picture that [EcucReferenceValue](#page-132-1) can be used to represent most of the specializations of [EcucAbstractReferenceDef](#page-74-2) (namely [Ecu](#page-75-0)[cReferenceDef](#page-75-0), [EcucChoiceReferenceDef](#page-76-1), [EcucForeignReferenceDef](#page-78-1) and

Example [2.41](#page-133-0) depicts the configuration description of definition type [EcucRefer-](#page-75-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Os/ OsApplication/OsAppScheduleTableRef**</DEFINITION-REF>**

rations updated at post-build time. c*()*

post-build time. c*()*

time. c*()*

at post-build time. c*()*

self part of the [EcucValueCollection](#page-108-3). c*()*

[EcucSymbolicNameReferenceDef](#page-82-0)).

<span id="page-133-0"></span>[enceDef](#page-75-0) for example [2.18.](#page-76-2)

**<ECUC-REFERENCE-VALUE>**

**Example 2.41**

134 of 292

[ValueCollection](#page-108-3) if it is referenced with the [ecucValue](#page-108-4) role.

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/myOs/myOsScheduleTable1**</**

Example [2.42](#page-134-2) depicts the configuration description of definition type [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) for example [2.19.](#page-77-1) To illustrate the usage of a [Ecuc-](#page-76-1)[ChoiceReferenceDef](#page-76-1) in more detail, this example takes advantage of the fact that a PortPin may be used in several modes at once. Therefore it has multiple references

**<DEFINITION-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Port/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/mySpi/aSpiExternalDevice1**</**

Example [2.43](#page-134-3) depicts the configuration description of definition type [EcucForeign-](#page-78-1)

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Due to the formalization of prototypes in the AUTOSAR Templates (see [\[7\]](#page-12-6)) the reference to the instance of a prototype needs to declare the complete context in which the

**[TPS\_ECUC\_03033] [EcucInstanceReferenceValue](#page-135-1) provides the mechanism to reference an instance of a prototype** d The metamodel class [EcucIn](#page-135-1)[stanceReferenceValue](#page-135-1) provides the mechanism to reference to an actual instance of a prototype. This is achieved by specifying a relation with the stereotype

In figure [2.29](#page-135-2) the detailed modeling of the [EcucInstanceReferenceValue](#page-135-1)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<VALUE-REF DEST=**"FRAME"**>**/SystemDescription/SystemFrameNo42**</VALUE-REF>**

Communication/FrameMapping/SystemFrame**</DEFINITION-REF>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

<span id="page-134-2"></span>of different type.

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

<span id="page-134-1"></span>instance is residing.

135 of 292

<span id="page-134-3"></span>[ReferenceDef](#page-78-1) for example [2.20.](#page-78-3)

<span id="page-134-0"></span>**2.4.5.1 Instance Reference Values**

<<*instanceRef*>>. c*[\(RS\\_ECUC\\_00072\)](#page-19-14)*

<<*instanceRef*>> is specified.

PortPin/PortPinMode**</DEFINITION-REF>**

**Example 2.42**

**Example 2.43**

EcucAbstractReferenceValue

<span id="page-135-1"></span>AtpInstanceRef

Configuration.

EcucInstanceReferenceValue

<span id="page-135-2"></span>AnyInstanceRef +value 1

**Figure 2.29: Instance Reference Value details**

value AtpFeature 1 iref InstanceReference representation in the ECU

**Table 2.57: EcucInstanceReferenceValue**

Example [2.44](#page-135-0) depicts the configuration description of definition type [EcucIn](#page-79-1)[stanceReferenceDef](#page-79-1) for example [2.21.](#page-81-1) As one can see in the example the reference value is decomposed of the context path of the instance and the reference to

**<DEFINITION-REF DEST=**"ECUC-INSTANCE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/ DataMappings/DataSRMapping/DataElementPrototypeRef**</DEFINITION-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/DoorFR**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"R-PORT-PROTOTYPE"**>**/DoorAntennaReceiver**</**

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AntennaStatus**</TARGET-REF>**

The usage of [ImplementationDataType](#page-277-1)s within an [AnyInstanceRef](#page-266-0) is described

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Class* **EcucInstanceReferenceValue**

<span id="page-135-0"></span>the instance itself.

**<VALUE-IREF>**

**</VALUE-IREF>**

in detail in [\[7\]](#page-12-6).

136 of 292

**<ECUC-INSTANCE-REFERENCE-VALUE>**

**CONTEXT-ELEMENT-REF>**

**</ECUC-INSTANCE-REFERENCE-VALUE>**

**ELEMENT-REF>**

**Example 2.44**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Note* InstanceReference representation in the ECU Configuration. *Base* ARObject, [EcucAbstractReferenceValue,](#page-131-1) [EcucIndexableValue](#page-109-1)

<span id="page-136-0"></span>**2.4.5.2 Representation of Symbolic Names**

ECU Configuration Value description. c*()*

shall have a symbolic name value defined.

[destinationUri](#page-84-2).

**Example 2.45**

137 of 292

**<CONTAINERS>**

**[TPS\_ECUC\_03036] [EcucSymbolicNameReferenceDef](#page-82-0) translates to a [Ecu](#page-132-1)[cReferenceValue](#page-132-1) in the ECU Configuration Value description** d A [EcucSym](#page-82-0)[bolicNameReferenceDef](#page-82-0) is represented by an usual [EcucReferenceValue](#page-132-1) in the

<span id="page-136-2"></span>**[constr\_3217] Symbolic name reference shall point only to containers with a symbolic name value defined** d If an [EcucReferenceValue](#page-132-1) exists that refers in the role [definition](#page-132-2) to an [EcucAbstractInternalReferenceDef](#page-74-3) with the attribute [requiresSymbolicNameValue](#page-74-5) set to true, then the [EcucContainerValue](#page-120-3) that is the target of the reference shall refer to an [EcucParamConfContainerDef](#page-40-1) in the role [definition](#page-132-2) that contains a definition of an [EcucParameterDef](#page-59-0) where the attribute [symbolicNameValue](#page-59-1) exists and is set to true. The [EcucContainerValue](#page-120-3) shall define an [EcucParameterValue](#page-125-1) that refers to an [EcucParameterDef](#page-59-0) where

Note: In other words if a symbolic name reference points to a container this container

Please note that [\[constr\\_3217\]](#page-136-2) also applies to [EcucReferenceValue](#page-132-1)s of [Ecu](#page-84-1)[cUriReferenceDef](#page-84-1)s although the target of the reference is determined by matching

**[TPS\_ECUC\_03037] The [shortName](#page-285-0) of the referenced container provides the symbolic name in the implementation** d The [shortName](#page-285-0) of the referenced [des](#page-82-1)[tination](#page-82-1) is expected to be the provided symbolic name in the implementation later on. Therefore the code generator of the providing module has the responsibility to

<span id="page-136-4"></span>**[TPS\_ECUC\_02107] Values of parameters with the [symbolicNameValue](#page-59-1) set to TRUE that are assigned by the configuration editor or module generator shall be stored in the XML file** d Configuration parameter values which represent symbolic name values shall be stored in the corresponding XML file after the configuration editor

Example [2.45](#page-136-1) depicts the configuration description of definition type [EcucSymbolic-](#page-82-0)[NameReferenceDef](#page-82-0) for example [2.22.](#page-83-1) To give a better impression how the referencing mechanism and code generation may work the [EcucModuleConfigurationVa-](#page-110-0)

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/CorTst**</**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

the attribute [symbolicNameValue](#page-59-1) exists and is set to true. c*()*

associate the provided symbolic name[25](#page-136-3) to its actual value. c*()*

<span id="page-136-1"></span>[lues](#page-110-0) of the using and the providing modules are shown here.

or module generator assigned the actual value. c*()*

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**myCorTst**</SHORT-NAME>**

**DEFINITION-REF>**

<span id="page-136-3"></span><sup>25</sup>The one that is referenced to

**<ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**Dem\_PLL\_lock\_error**</SHORT-NAME>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

• either

c*()*

...

...

138 of 292

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

module as #defines. The symbol shall be composed of

cording to BswModuleList [\[14\]](#page-12-13))

• followed by the literal "Conf\_" followed by

followed by "\_" followed by

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/CorTst/CorTstDemEventParameterRefs**</DEFINITION-REF>**

EcucDefs/CorTst/CorTstDemEventParameterRefs/

CORTST\_E\_CORE\_FAILURE**</DEFINITION-REF>**

CORTST\_E\_CORE\_FAILURE\_1**</VALUE-REF>**

**–** or the apiServicePrefix for Complex Driver Modules

bolicNameValue configuration parameter value.

**<DEFINITION-REF DEST=**"ECUC-SYMBOLIC-NAME-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ECUC/myDem/

<span id="page-137-0"></span>**[TPS\_ECUC\_02108] Rule for the creation of #define symbols in the header file for parameters with the [symbolicNameValue](#page-59-1) set to TRUE** d The values of [EcucParameterDef](#page-59-0)s with effective configuration class [PreCompile](#page-54-1) and [symbol](#page-59-1)[icNameValue](#page-59-1) set to TRUE shall be generated into the header file of the declaring

**–** the module implementation prefix {Mip} of the declaring BSW Module (ac-

• the [shortName](#page-285-0) of the [EcucParamConfContainerDef](#page-40-1) of the declaring module

• the [shortName](#page-285-0) of the [EcucContainerValue](#page-120-3) container which holds the sym-

Taking the specification requirements above the configuration snippet results in the according symbolic name definition in the header file of the providing Dem module:

Especially in case of production error reporting this pattern is used extensively: The integrator has the freedom to call the DemEventParameter container name arbitrarily. In general it is reasonable to name the DemEventParameter like the actual production error (e.g. FLS\_E\_ERASE\_FAILED), however there are use-cases where the same production error shall be reported for several instances / channels individually, thus it is required to distinguish between these different production error occurrences (e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

#define DemConf\_DemEventParameter\_CORTST\_E\_CORE\_FAILURE\_1 17

ComHandleId : EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

+parameter

FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1 where FRIF\_E\_NIT\_CH\_A is the production error name and \_CLUSTER\_1 encodes one specific FlexRay cluster). This needs to be kept in mind when accessing the production error symbolic name from the reporting module,

Dem\_SetEventStatus(DemConf\_DemEventParameter\_FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1, DEM\_EVENT\_STATUS\_PASSED);

In figure [2.30](#page-138-0) another example of a symbolic name value configuration setup is shown.

ComMPncComSignalRef : EcucSymbolicNameReferenceDef

ComSignal : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DbgComSignalRef : EcucSymbolicNameReferenceDef

**Figure 2.30: Example of ComSignal symbolic name definition**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+destination

+destination

The example [2.46](#page-138-1) shows a possible value description for this definition.

+reference

+subContainer

<span id="page-138-0"></span>+reference

EcucDefs/Com/ComConfig**</DEFINITION-REF>**

**<SHORT-NAME>**myComConfig**</SHORT-NAME>**

**<SHORT-NAME>**PNC\_02**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**<SHORT-NAME>**Debuging\_Sig5**</SHORT-NAME>**

ComConfig : EcucParamConfContainerDef

DbgAddInfoComSignal : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**231**</VALUE>**

ComMPncComSignal : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

e.g. FrIf shall call:

<span id="page-138-1"></span>**Example 2.46**

139 of 292

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

#define ComConf\_ComSignal\_PNC\_02 231

#define ComConf\_ComSignal\_Debuging\_Sig5 245

**Invalid configuration due to symbolic name values**

ComM: Com\_SendSignal(ComConf\_ComSignal\_PNC\_02, value)

Dgb: Com\_SendSignal(ComConf\_ComSignal\_Debuging\_Sig5, value)

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

Com module using these symbols:

build variations.

140 of 292

**<VALUE>**245**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

This leads to the generation of the following definitions in the Com header file:

Such that the other BSW Modules - which include the Com header file - can call the

<span id="page-139-0"></span>**[TPS\_ECUC\_06074] Invalid configuration due to symbolic name values** d Due to the hierarchical structure of the [EcucParameterValue](#page-125-1)s or the existence of post-build variants, it is possible that the same [shortName](#page-285-0) is the base for multiple [symbol](#page-59-1)[icNameValue](#page-59-1) definitions. If the respective value is equal in all occurrences of the [shortName](#page-285-0) according to [\[TPS\\_ECUC\\_02108\]](#page-137-0), the generation of the #define shall only be done once. If the respective value is different in any of the occurrences of the

Example [2.31](#page-140-0) shows a valid and an invalid configuration due to the existence of post-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[shortName](#page-285-0) according to [\[TPS\\_ECUC\\_02108\]](#page-137-0), the configuration is invalid. c*()*

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

IcuConfigSet : EcucContainerValue

MyIcu2 : EcucModuleConfigurationValues

> IcuChannel0 : EcucContainerValue

> > IcuChannelId : EcucNumericalParamValue value = 1

> > > :VariationPoint

:PostBuildVariantCondition value = 1

:PostBuildVariantCriterion

IcuChannelId : EcucNumericalParamValue value = 0

:VariationPoint

:PostBuildVariantCondition value = 0

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

DEFINITION Valid Icu configuration Invalid Icu configuration

IcuConfigSet : EcucContainerValue

MyIcu1 : EcucModuleConfigurationValues

Icu :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IcuConfigSet :EcucParamConfContainerDef

+container

+subContainer

IcuChannelId : EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

configuration.

141 of 292

+parameter

IcuChannel0 : EcucContainerValue

:VariationPoint

IcuChannelId : EcucNumericalParamValue value = 0

:PostBuildVariantCondition value = 1

IcuChannelId : EcucNumericalParamValue value = 0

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

Channel\_02 :EcucContainerValue

Foo2 : EcucContainerValue

CanNmRxPduId : EcucNumericalParamValue value = 3

DEFINITION Valid CanNm Configuration

Foo : EcucContainerValue

CanNmRxPduId : EcucNumericalParamValue value = 1

**Figure 2.32: SymbolicNameValues and the generation of #defines: valid configuration**

Channel\_01 :EcucContainerValue

Bar : EcucContainerValue

CanNmTxConfirmationId : EcucNumericalParamValue value = 2

DEFINITION Invalid CanNm Configuration

Foo : EcucContainerValue

CanNmRxPduId : EcucNumericalParamValue value = 1

**Figure 2.33: SymbolicNameValues and the generation of #defines: invalid configuration**

— AUTOSAR CONFIDENTIAL —

Channel\_01 :EcucContainerValue

Bar : EcucContainerValue

CanNmTxConfirmationId : EcucNumericalParamValue value = 2

CanNmChannelConfig :EcucParamConfContainerDef

CanNmTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId : EcucIntegerParamDef

**due to the hierarchical structure of the EcucParameterValues**

<span id="page-141-0"></span>min = 0 max = 65535 symbolicNameValue = true

CanNmChannelConfig :EcucParamConfContainerDef

CanNmTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId : EcucIntegerParamDef

**due to the hierarchical structure of the EcucParameterValues**

<span id="page-141-1"></span>min = 0 max = 65535 symbolicNameValue = true

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId : EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

142 of 292

+parameter

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId : EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

AUTOSAR CP Release 4.3.1

Bar2 : EcucContainerValue

CanNmTxConfirmationId : EcucNumericalParamValue value = 4

Channel\_02 :EcucContainerValue

Bar : EcucContainerValue

CanNmTxConfirmationId : EcucNumericalParamValue value = 4

Foo : EcucContainerValue

CanNmRxPduId : EcucNumericalParamValue value = 3

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

The *valid* example in figure [2.32](#page-141-0) does lead to the following definition:

<span id="page-142-0"></span>**2.4.6 Derived Parameters in an ECU Configuration Description**

[terDef](#page-59-0) has a [EcucDerivationSpecification](#page-90-1). c*()*

formula the value is still available.

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

The *invalid* example in figure [2.33](#page-141-1) would possibly lead to the following definitions:

where different values would be assigned to the same symbol. The value 1 would be redefined to 3 and the value 2 would be redefined to 4. This is an invalid configuration.

<span id="page-142-2"></span>**[TPS\_ECUC\_03021] [EcucParameterDef](#page-59-0)s with [EcucDerivationSpecifica](#page-90-1)[tion](#page-90-1) result in a [EcucNumericalParamValue](#page-128-1) in the ECUC Value description** d Providing the configuration value for an instance of an [EcucParameterDef](#page-59-0) which has as [EcucDerivationSpecification](#page-90-1) results in a [EcucNumericalParamValue](#page-128-1). c

<span id="page-142-3"></span>**[TPS\_ECUC\_02125] Value of parameters with a defined derivation specification** d The value of a parameter shall be provided even when the defining [EcucParame-](#page-59-0)

In this way it is guaranteed that even when a tool does not support the derivation

With the storage of the value it is also possible to implement consistency checks

Example [2.47](#page-142-1) depicts the configuration description of derived parameters for exam-

whether the actually provided value matches the result of the derivation formula.

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Com/ ComConfig/ComGwMapping/CheckConsistency**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2

#define CanNmConf\_CanNmRxPdu\_Foo2 3 #define CanNmConf\_CanNmTxPdu\_Bar2 4

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2 #define CanNmConf\_CanNmRxPdu\_Foo 3 #define CanNmConf\_CanNmTxPdu\_Bar 4

*()*

<span id="page-142-1"></span>ple [2.24.](#page-97-1)

143 of 292

**Example 2.47**

<span id="page-143-0"></span>**2.4.7 Using Variant Handling to Cope with Several Binding Times in the ECU**

The goal of this feature is to provide modeling support to handle several binding times of the ECU Configuration Value Description in one model. The idea is to utilize Variant Handling approach to allow different values and/or different number of instances of certain configuration parameters in different variants bound at postbuild time (referred to as post-build variants). In order to achieve this, at least one [PostBuildVariantCriterion](#page-283-1) shall be declared in order to define a common selecting element for different post-build variants. The variants are specified using different [PostBuildVariantCriterionValue](#page-283-2)s. An example of one criterion with two

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

<span id="page-143-1"></span>**[TPS\_ECUC\_08011] Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW modules with different post-build variants** d For the name mangling of symbols of different post-build variants (configuration sets) of one BSW module, the

where <Mip> is the module implementation prefix according to [SWS\_BSW\_00102], <[PredefinedVariant](#page-284-1).[shortName](#page-285-0)> is the [shortName](#page-285-0) of the [PredefinedVari](#page-284-1)[ant](#page-284-1) referenced by [EcucPostBuildVariantRef](#page-169-1) reference in the [EcucPostBuild-](#page-168-1)

In case of pure post-build configuration without post-build variants, the optional suffix

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Configuration Value Description**

**<SHORT-NAME>**PostBuildConfigSet**</SHORT-NAME>**

**<SHORT-NAME>**PostBuildVariants**</SHORT-NAME> <POST-BUILD-VARIANT-CRITERION-VALUES> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> </POST-BUILD-VARIANT-CRITERION-VALUES> </POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

[Variants](#page-168-1) container of the respective module.

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

<Mip>\_ConfigType <Mip>\_Config[\_<PredefinedVariant.shortName>]

\_<PredefinedVariant.shortName> shall be omitted. c*[\(RS\\_ECUC\\_00086\)](#page-20-15)*

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

<span id="page-143-2"></span>values is shown in [2.48:](#page-143-2)

**<POST-BUILD-VARIANT-CRITERION>**

**</POST-BUILD-VARIANT-CRITERION>**

**<VALUE>**1**</VALUE>**

**<VALUE>**2**</VALUE>**

following pattern shall be used:

144 of 292

**Example 2.48**

AdcChannelResolution :EcucIntegerParamDef

(from ADC)

AdcChannelId :EcucIntegerParamDef

AdcDevErrorDetect : EcucBooleanParamDef defaultValue = false (from ADC)

(from ADC)

AdcChannelLimitCheck :EcucBooleanParamDef

(from ADC)

upperMultiplicity = 1 lowerMultiplicity = 0 min = 1 max = 63

lowerMultiplicity = 0 upperMultiplicity = 1

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

min = 0 max = 1024

+parameter

+parameter

+parameter

+parameter

<span id="page-144-0"></span>**2.4.7.1 Example of ECU configuration using Variant Handling**

part of the Adc module configuration parameters is taken (see Figure [2.34\)](#page-144-1).

+container

+subContainer

<span id="page-144-2"></span>[ity](#page-37-1) attribute set to true). This is depicted in Example [2.49.](#page-144-2)

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-MODULE-DEF UUID=**"ECUC:c03229fe-4dca-445e-a47c-1ae11e6c1832"**>**

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-POST-BUILD**</SUPPORTED-CONFIG-VARIANT> <SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG-VARIANT**

— AUTOSAR CONFIDENTIAL —

AdcChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AdcGeneral : EcucParamConfContainerDef (from ADC)

(from ADC)

<span id="page-144-1"></span>**Figure 2.34: Example of Parameters Configuration Using Variant Handling**

The AdcDevErrorDetect parameter of the AdcGeneral container and the Adc-ChannelLimitCheck parameter of the AdcChannel container shall have the same value in all post-build variants (i.e. [postBuildVariantValue](#page-49-2) is set to false) while the AdcChannelId and the AdcChannelResolution parameters of the AdcChannel container can have different values in different post-build variants (i.e. [post-](#page-49-2)[BuildVariantValue](#page-49-2) is set to true). All parameters shall have the same number of instances in different post-build variants (i.e. [postBuildVariantMultiplicity](#page-49-0) is set to false). The container AdcGeneral cannot change its number of instances between different variants (i.e. [postBuildVariantMultiplicity](#page-37-1) attribute set to false) while the container AdcChannel can (i.e. [postBuildVariantMultiplic-](#page-37-1)

Adc :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

(from ADC)

AdcConfigSet :EcucParamConfContainerDef

(from ADC)

AdcHwUnit : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from ADC)

+subContainer

**Example 2.49**

**>**

145 of 292

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

+container

This section contains an example of how ECU configuration parameters with [post-](#page-49-2)[BuildVariantValue](#page-49-2) and [postBuildVariantMultiplicity](#page-49-0) attributes set to true or false inside containers with [postBuildVariantMultiplicity](#page-37-1) attribute set to true / false can be configured using Variant Handling. As an example, a

**</SUPPORTED-CONFIG-VARIANTS>**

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

146 of 292

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:fc6e0617-8c73-4b71-b09e-

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:c67e7c58-3daf-455b-a213

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE> <POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:bfd7d43b-017d-4755-9

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<ECUC-INTEGER-PARAM-DEF UUID=**"ECUC:482b876b-9787-4e46-875a

**<POST-BUILD-VARIANT-VALUE>**true**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-**

**<CONTAINERS>**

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

147 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

148 of 292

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

149 of 292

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

Similarly, the parameters with fixed value in all post-build variants inside containers with possible different number of instances in different variants (i.e. [postBuildVari](#page-37-1)[antMultiplicity](#page-37-1) is set to true) also do not need to be duplicated in every variant. Instead they should be defined only once which also guarantees that the value of these parameters are the same in all variants (see AdcChannelLimitCheck parameter in

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

However for parameters which may have different value in different post-build variants (i.e. [postBuildVariantValue](#page-49-2) is set to true), the [PostBuildVariantCrite](#page-283-1)[rion](#page-283-1) shall be referenced in order to define the common selector. A specific value for the selector is defined for each post-build variant to specify to which variant this parameter value is associated to (see AdcChannelResolution parameter in two post-build

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

**</CONTAINERS>**

**Example 2.52**

150 of 292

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

**</PARAMETER-VALUES>**

151 of 292

**<VALUE>**1**</VALUE>**

**<VALUE>**5**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

<span id="page-150-0"></span>**Example 2.53**

**<CONTAINERS>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

If one container shall be used in all post-build variants (e.g. because there are precompile configurations pointing to this container), it shall not define a variation point and thus indicate its "pre-compile" nature. In case a container exists only in some post-build variants, it shall define a variation point. Also all included elements shall then define the respective variation point (see AdcChannel container in Example [2.53\)](#page-150-0).

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/

AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelId**</DEFINITION-REF**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION" **>**/EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution**</**

— AUTOSAR CONFIDENTIAL —

**<VARIATION-POINT>**

**</VARIATION-POINT> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

152 of 292

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<VALUE>**2**</VALUE>**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/ EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-152-0"></span>**3 ECU Configuration Parameter Definition SWS**

In this section several aspects of applying the ECU Configuration Specification to

The ECU Configuration Parameter Definitions are distributed over the BSW SWS documents. How these parameters are specified in the documents is described in sec-

How the AUTOSAR COM-Stack is configured from an inter-module perspective is de-

The goal of this section is to describe how the ECU Configuration Parameter Definitions of BSW modules are specified in the SWS documents. Therefore there is not necessarily a simple translation of the ECU Configuration Parameter's values in the ECU Configuration Value description (XML file) into the module's configuration (header file). It is the duty of the module's generation tool to transform the configuration information

The ECU Configuration Parameter Definitions are formalized in an UML model. This UML model is used to partly generate the specification tables of the BSW SWS and to

Some formalization patterns have been applied when developing the ECU Configura-

• *Modified parameter names*: Due to the limitations imposed by the AUTOSAR XML format (32 character limit starting with a letter, etc.) the names of parameters and containers have been redefined. Also a different naming schema has been applied. The original names from the SWS are provided in this document

• *Added parameter multiplicities*: In the original tables from the BSW SWS there is no possibility to specify the optionality and multiplicity of parameters. The param-

• *Added references*: To allow a better interaction of the configuration Value descriptions of several modules references between the configuration have been

<span id="page-152-2"></span><sup>1</sup>The generation from the UML model is only one way to create the ECU Configuration Parameter Definition XML file. ECUC Parameters can be defined by any other method as long as an AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

generate the ECU Configuration Parameter Definition XML file. [1](#page-152-2)

**implications**

tion [3.1.](#page-152-1)

scribed in section [3.4.](#page-180-0)

AUTOSAR specifications are described.

<span id="page-152-1"></span>**3.1 Formalization aspects**

from the XML file into a header file.

eter multiplicities have been added.

conforming ECUC Parameter Definition XML file is created.

• *Harmonized parameter types*:

tion Parameter Definition:

as well.

introduced.

153 of 292

**–** Boolean: Some parameters have been defined as enumeration or #define where the actual information stored is of type boolean. In those

**–** Float: Some parameters store a time value as integer where it is stated that this is a time in e.g. micro-seconds. If the time specified is an absolute time it has been formalized as a float in seconds. If the time is a factor of

The configuration parameters are structured into containers which can hold parameters, references and other containers. Beside the graphical visualization in UML dia-

In the following table one container is specified which holds two parameters and also

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** ParameterName1 {original name from SWS} [SWS requiremenets IDs]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** X VARIANT-LINK-TIME,

cases they have been modeled as boolean.

some given time-base the integer is preserved.

grams, tables are used to specify the structure of the parameters.

**Container Name** ContainerName {original name from SWS}

true / false

true / false

true / false

<span id="page-153-0"></span>**3.1.1 ECU Configuration Parameter Definition table**

two additional containers as an example.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Type**

**Value**

154 of 292

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**SWS Item** [SWS requirement IDs]

**Description** Container description.

**Parent Container** Parameter description. **Description** Parameter multiplicity **Multiplicity** Parameter type

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

Container\_2 0..\* Optional sub-container which can be present several times.

For a detailed description of the elements in the tables please refer to chapter [2.](#page-22-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Name** ParameterName2 {original name from SWS} [SWS requiremenets IDs]

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

**Multiplicity**

**Multiplicity**

**Parent Container** Parameter description. **Description** Parameter multiplicity **Multiplicity** Parameter type

true / false

true / false

**Container Name Multiplicity Scope / Dependency** Container\_1 0..1 Optional sub-container.

**Class**

**Type**

**Value**

**Class**

155 of 292

<span id="page-155-0"></span>**3.2 AUTOSAR Stack Overview**

modules. This architecture is depicted in figure [3.1.](#page-155-1)

The software architecture of an AUTOSAR ECU has been divided into several parts to allow independent modules with clean definitions of the interfaces between the different

<span id="page-155-1"></span>**Figure 3.1: ECU Architecture Overview [\[15\]](#page-12-14)**

The Application SW-Components are located at the top and can gain access to the

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

rest of the ECU and also to other ECUs only through the RTE.

156 of 292

+module

Misc

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+ CryIf + CryptoDrv + Cdd + CorTst + EcuC + Dbg + Dlt + FlsTst + GPT + MCU + RamTst + MemMap

AUTOSARParameterDefinition :EcucDefinitionCollection

IO

+ ADC + DIO + ICU + Ocu + PORT + PWM + SPI

COM-Stack + SecOC + Can + Com + LdCom + Ethernet + FlexRay + IpduMplex + J1939 + Lin + PduR + Xcp

Mode\_Mgm + BswM + ComM + EcuM

between different ECUs.

ries, namely Flash and EEPROM.

drivers.

157 of 292

Services + Tm + Xfrm + Cal + Crc + Csm + Dcm + Dem + Det + FiM + OS + StbM + Watchdog

+ NetworkManagement

Memory + EA + EEPROM + FEE + Flash

+ MemoryInterface

<span id="page-156-0"></span>**Figure 3.2: AUTOSAR Parameter Definition Overview**

The RTE provides the encapsulation of communication and basic services to the Application SW-Components, so it is possible to map the Application SW-Components

The Basic Software Modules are located below the RTE. The Basic Software itself is divided into the subgroups: System Services, Memory, Communication and IO HW-

Among other, the Operating System (OS), the Watchdog manager and the Diagnostic

The Memory subgroup contains modules to provide access to the non-volatile memo-

In the Communication subgroup the whole AUTOSAR communication stack (COM-Stack) is specified including the COM, Network Management and the communication

The top-level structure of the AUTOSARParameterDefinition is shown in figure [3.2.](#page-156-0)

The container AUTOSARParameterDefinition is the top-level element of the AUTOSAR ECU Configuration Parameter Definition structure. Inside this container ref-

— AUTOSAR CONFIDENTIAL —

Abstraction. The Complex Drivers are also located below the RTE.

services are located in the System Services subgroup.

+ Nvm

AUTOSAR CP Release 4.3.1

Rte :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0 (from RTE)

erences to the diverse configuration container definitions for the different SW modules

The upper multiplicities defined in the context of each [EcucModuleDef](#page-33-0) directly impact the instantiation of the specific modules. If [EcucModuleDef](#page-33-0).[upperMultiplicity](#page-47-0) is set to 1 this means that the respective module can only appear once in an AUTOSAR BSW stack. If the value of [EcucModuleDef](#page-33-0).[upperMultiplicity](#page-47-0) is greater than 1

**ECU Conf. Name** Top level container for the definition of AUTOSAR configuration pa-

are contained in this container.

Adc 0..1 Configuration of the Adc (Analog Digital Conversion) module.

BswM 0..1 Configuration of the BswM (Basic SW Mode Manager)

Can 0..\* This container holds the configuration of a single CAN

CanNm 0..1 Configuration Parameters for the Can Nm module.

handling on CAN. CanTp 0..1 Configuration of the CanTp (CAN Transport Protocol)

CanTrcv 0..\* Configuration of the CanTrcv (CAN Transceiver driver)

Cdd 0..\* The CDD module describes the minimal requirements

Manager) module.

CanTSyn 0..1 Configuration of the Synchronized Time-base

module.

module.

modules. Com 0..1 Configuration of the AUTOSAR COM module. ComM 0..1 Configuration of the ComM (Communications

Crc 0..1 Configuration of the Crc (Crc routines) module.

module.

Crypto 0..\* Configuration of the Crypto (CryptoDriver) module Csm 0..1 Configuration of the Csm (CryptoServiceManager) module. Dbg 0..1 Configuration of the debugging module.

Dcm 0..1 Configuration of the Dcm (Diagnostic Communications Manager) module. Dem 0..1 Configuration of the Dem (Diagnostic Event Manager)

— AUTOSAR CONFIDENTIAL —

CorTst 0..1 Configuration of the CorTst module.

CryIf 0..1 Configuration of the Crypto Interface.

configuration structure.

module. Cal 0..1 Configuration of the Cal (CryptoAbstractionLibrary) module.

Driver. CanIf 0..1 This container includes all necessary configuration

CanSM 0..1 Configuration of the CanSM module

rameters. All of the parameter definitions for the different modules

sub-containers according the CAN Interface

Manager (StbM) module with respect to global time

that are necessary for the configuration of a CDD with

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

respect to the surrounding standardized BSW

(i.e. 0..\*) the module can be multiply instantiated.

**ECU Conf. SWS Item** AUTOSARParameterDefinition

are defined.

**ECU Conf. Description**

158 of 292

Det 0..1 Det configuration includes the functions to be called at

DoIP 0..1 Configuration of the DoIP (Diagnostic over IP) module.

EcuC 0..1 Virtual module to collect ECU Configuration specific /

the multiplicity is 0. Eth 0..\* Configuration of the Eth (Ethernet Driver) module. EthIf 0..1 Configuration of the EthIf (Ethernet Interface) module.

EthSwt 0..\* Configuration of the EthSwt (Ethernet Switch Driver) module. EthTSyn 0..1 Configuration of the Synchronized Time-base

handling on Ethernet. EthTrcv 0..\* Configuration of Ethernet Transceiver Driver module Fee 0..1 Configuration of the Fee (Flash EEPROM Emulation)

FiM 0..1 Configuration of the FiM (Function Inhibition Manager)

EcuM 0..1 Configuration of the EcuM (ECU State Manager) module. Eep 0..\* Configuration of the Eep (internal or external

EthSM 0..1 Configuration of the Ethernet State Manager

module.

module. Fls 0..\* Configuration of the Fls (internal or external flash

Fr 0..\* Configuration of the Fr (FlexRay driver) module. FrArTp 0..1 Configuration of the FrArTp (FlexRay Transport

FrSM 0..1 Configuration of the FlexRay State Manager

FrNm 0..1 The Flexray Nm module

Protocol) module. FrIf 0..1 Configuration of the FrIf (FlexRay Interface) module.

FrTSyn 0..1 This represents the specific configuration variant for the TSyn on Flexray.

FrTp 0..1 Configuration of the FlexRay Transport Protocol

FrTrcv 0..\* Configuration of the FrTrcv (FlexRay Transceiver driver) module.

Dio 0..1 Configuration of the Dio (Digital IO) module.

Ea 0..1 Configuration of the Ea (EEPROM Abstraction)

Dlt 0..1

FlsTst 0..1

159 of 292

shall be called at each call of Det.

unlimited number of erase cycles.

global configuration information.

notification. On one side the application functions are specified and in general it can be decided whether Dlt

module. The module shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a 'virtually'

EEPROM driver) module. Its multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template. When no EEPROM driver is present then

Manager (StbM) module with respect to global time

driver) module. Its multiplicity describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no flash

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

driver is present then the multiplicity is 0.

module according to ISO 10681-2.

— AUTOSAR CONFIDENTIAL —

Gpt 0..1 Configuration of the Gpt (General Purpose Timer) module. Icu 0..1 Configuration of the Icu (Input Capture Unit) module. IpduM 0..1 Configuration of the IpduM (Ipdu Multiplexer) module.

J1939Nm 0..1 Configuration of the J1939 Network Management module. J1939Rm 0..1 Configuration of the J1939 Request Manager. J1939Tp 0..1 Configuration of the J1939Tp (J1939 Transport

LdCom 0..1 Configuration of the AUTOSAR LdCom module. Lin 0..\* Configuration of the Lin (LIN driver) module. LinIf 0..1 Configuration of the LinIf (LIN Interface) module. LinNm 0..1 Configuration Parameters for the Lin Nm module. LinSM 0..1 Configuration of the Lin State Manager module. LinTp 0..1 Configuration of the LIN Transport Protocol. LinTrcv 0..\* Configuration of LIN Transceiver Driver module

Protocol) module.

Mcu 0..1 Configuration of the Mcu (Microcontroller Unit) module. MemIf 0..1 Configuration of the MemIf (Memory Abstraction

Interface) module. MemMap 0..1 Configuration of the Memory Mapping and Compiler Abstraction module. Nm 0..1 The Generic Network Management Interface module NvM 0..1 Configuration of the NvM (NvRam Manager) module. Ocu 0..1 Configuration of Ocu (Output Compare Unit) module. Os 0..1 Configuration of the Os (Operating System) module. PduR 0..1 Configuration of the PduR (PDU Router) module.

J1939Dcm 0..1 The SAE J1939 Dcm module

Port 0..1 Configuration of the Port module.

SecOC 0..1 Configuration of the SecOC

UdpNm 0..1

160 of 292

RamTst 0..1 Configuration of the RamTst module.

SomeIpTp 0..1 Configuration of the SomeIpTp module.

Pwm 0..\* Configuration of Pwm (Pulse Width Modulation) module.

Rte 0..1 Configuration of the Rte (Runtime Environment) module. Sd 0..1 Configuration of the Service Discovery module.

SoAd 0..1 Configuration of the SoAd (Socket Adaptor) module.

Spi 0..1 Configuration of the Spi (Serial Peripheral Interface) module. StbM 0..1 Configuration of the Synchronized Time-base

TcpIp 0..1 Configuration of the TcpIp (TCP/IP stack) module.

V2xBtp 0..1 Configuration of the V2xBtp (Vehicle-2-X Basic

V2xGn 0..1 Configuration of the V2xGn (Vehicle-2-X Geo

Transport) module.

Networking) module. V2xM 0..1 Configuration of the V2xM (V2XManagement) module. WEth 0..\* Configuration of the WEth (Wireless Ethernet Driver) module.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Tm 0..1 Configuration of the Time Service module.

V2xFac 0..1 Configuration of the V2xFac module.

Manager (StbM) module.

(SecureOnboardCommunication) module.

WEthTrcv 0..\* Configuration of Ethernet Transceiver Driver module Wdg 0..\* Configuration of the Wdg (Watchdog driver) module. WdgIf 0..1 Configuration of the WdgIf (Watchdog Interface) module. WdgM 0..1 Configuration of the WdgM (Watchdog Manager) module.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Xcp 0..1 Configuration of the XCP module

Xfrm 0..\*

161 of 292

<span id="page-161-0"></span>**3.3 Virtual Module EcuC**

**Module Name** EcuC

**Module SWS Item** ECUC\_EcuC\_00008

**SWS Item** [ECUC\_EcuC\_00061]

**Container Name Multiplicity Scope / Dependency**

**Container Name** EcucConfigSet

**Configuration Parameters**

**Included Containers**

162 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

EcucHardware : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

(from EcuC)

EcucCoreDefinition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item** [ECUC\_EcuC\_00056]

**SWS Item** [ECUC\_EcuC\_00057] **Container Name** EcucCoreDefinition

**Parent Container** [EcucCoreDefinition](#page-162-3) **Description** ID of the core.

**Type** EcucIntegerParamDef

**Description** Hardware definition of this Ecu.

**Container Name Multiplicity Scope / Dependency**

**Description** Definition of one Core on this Ecu.

**Name** EcucCoreId [ECUC\_EcuC\_00058]

<span id="page-162-2"></span>false

[EcucCoreDefinition](#page-162-3) 0..\* Definition of one Core on this Ecu.

**Container Name** EcucHardware

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

163 of 292

**Range** 0 .. 65535

**Included Containers**

+subContainer

in hardware.

[EcucHardware](#page-162-1) has been introduced.

In order to allow the unique description and access to hardware resources the

One section of the [EcucHardware](#page-162-1) is concerned with the definition of computation cores and the assignment of unique [EcucCoreId](#page-162-2)s to these cores. Additionally it is possible to refer to the Ecu Resource Template [HwElement](#page-274-0) which represents the core

> EcucCoreId : EcucIntegerParamDef

<span id="page-162-1"></span>upperMultiplicity = 1 lowerMultiplicity = 0 destinationType = HW-ELEMENT

EcucCoreHwRef :EcucForeignReferenceDef

<span id="page-162-3"></span>**Figure 3.3: Description of ECU Hardware**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+reference +destination

min = 0 max = 65535

+parameter

AUTOSAR CP Release 4.3.1

ARElement HwDescriptionEntity EcuResourceTemplate:: HwElement

Ecu Resource Template

**Pre-compile time** X All Variants

**Description** Optional reference to the HwElement of HwCategory ProcessingUnit

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

In order to support *memory-partitioning* and *multi-core* the notion of a *EcucPartition*

The EcuC Module can have one [EcucPartitionCollection](#page-164-0) which can hold an arbitrary number of [EcucPartition](#page-164-1) elements. The *memory-partitioning* enables to create protection boundaries around groups of SWCs. The allocation of SWCs to [EcucPartition](#page-164-1)s is possible via the [EcucPartitionSoftwareComponentIn](#page-166-0)[stanceRef](#page-166-0) reference to SW Component instances. An [EcucPartition](#page-164-1) is implemented by an OS-Application within the OS. Therefore the mapping of SWCs to parti-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

that represents this Core in the ECU Resource Template.

**Link time** – **Post-build time** –

**Name** EcucCoreHwRef [ECUC\_EcuC\_00059]

**Type** Foreign reference to HW-ELEMENT

false

false

**Parent Container** [EcucCoreDefinition](#page-162-3)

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

164 of 292

**Multiplicity** 0..1

**Class**

OsApplication : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 (from OS)

WdgMSupervisedEntity : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0 (from WdgManager)

EcucPartitionBswModuleExecution : EcucBooleanParamDef

> ComMUser : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0 (from ComM)

> EcuMFlexUserConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from EcuMFlex)

OsAppTaskRef :EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0 (from OsApplication)

+reference

<span id="page-164-0"></span>RunnableEntity

**Figure 3.4: Definition of Partitions on one ECU**

[EcucPartition](#page-164-1) 0..\* Definition of one Partition on this ECU. One Partition will

— AUTOSAR CONFIDENTIAL —

OsTask : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 (from OS)

+reference

+destination

<span id="page-164-1"></span>be implemented using one Os-Application.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

OsAppEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from OsApplication)

<span id="page-164-2"></span>AtpPrototype

**Description** Collection of Partitions defined for this ECU.

**Container Name Multiplicity Scope / Dependency**

+destination

Composition:: SwComponentPrototype

**SWS Item** [ECUC\_EcuC\_00007] **Container Name** EcucPartitionCollection

**SWS Item** [ECUC\_EcuC\_00005]

**Container Name** EcucPartition

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

EcucPartitionSoftwareComponentInstanceRef : EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

upperMultiplicity = \* lowerMultiplicity = 0

**Configuration Parameters**

**Included Containers**

165 of 292

+reference

EcuMFlexEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from EcuMFlex)

+reference +destination

EcuC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0 (from EcuC)

PartitionCanBeRestarted : EcucBooleanParamDef

WdgMEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from WdgManager)

+destination +reference

EcucPartitionQmBswModuleExecution : EcucBooleanParamDef defaultValue = true

+parameter

ComMUserEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from ComM)

+destination +reference

EcucPartition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucPartitionCollection : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+parameter

+parameter

VARIANT-POST-BUILD

**Description** Definition of one Partition on this ECU. One Partition will be

**Link time** – **Post-build time** –

**Name** EcucPartitionBswModuleExecution [ECUC\_EcuC\_00037]

**Link time** – **Post-build time** –

**Name** EcucPartitionQmBswModuleExecution [ECUC\_EcuC\_00069]

**Link time** – **Post-build time** –

**Description** Denotes that this partition will execute QM BSW.

**Name** PartitionCanBeRestarted [ECUC\_EcuC\_00006]

handling a restart.

**Description** Denotes that this partition will execute BSW Modules. BSW Modules can only be executed in such partitions.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Specifies the requirement whether the Partition can be restarted. If set

— AUTOSAR CONFIDENTIAL —

to true all software executing in this partition shall be capable of

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [EcucPartition](#page-164-1)

**Parent Container** [EcucPartition](#page-164-1)

**Scope / Dependency** scope: ECU

**Parent Container** [EcucPartition](#page-164-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value**

166 of 292

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value** true

**Type** EcucBooleanParamDef

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

implemented using one Os-Application.

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Post-Build Variant**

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

**Multiplicity**

**Multiplicity**

**Value**

**Class**

167 of 292

**Parent Container** [EcucPartition](#page-164-1)

**Multiplicity** 0..\*

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcucPartition](#page-164-1)

**Multiplicity** 0..\*

false

false

false

false

false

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This maps the abstract partition of the Bsw Module to a concrete

Partition existing in the ECU.

**Type** Foreign reference to BSW-DISTINGUISHED-PARTITION

**Link time** – **Post-build time** –

<span id="page-166-0"></span>**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

The design principle is that after the creation of a partition the software (SWC) is mapped to this partition. In the second step the BSW is configured and every member

One example is the Os module: The Os-Application is used to implement one Partition, therefore there shall be a reference from each Os-Application to one Partition which

Another example is the interaction of a SWC with the ComM: A SWC running in a partition other than the BSW modules is requesting full communication at the ComM. If now the partition which the SWC is running in will be stopped due to an partition violation there is now an outstanding full communication request at the ComM which will prohibit a network to be sent to sleep. With the provided configuration means it is

The interaction between [EcucPartition](#page-164-1) and [EcucCoreDefinition](#page-162-3) is done via

EcucPartitionBswModuleDistinguishedPartition : EcucForeignReferenceDef destinationType = BSW-DISTINGUISHED-PARTITION

EcuC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0 (from EcuC)

PartitionCanBeRestarted : EcucBooleanParamDef

upperMultiplicity = \* lowerMultiplicity = 0

EcucPartitionBswModuleExecution : EcucBooleanParamDef

OsAppEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from OsApplication)

> EcucCoreDefinition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucHardware)

**Figure 3.5: Interaction between [EcucPartition](#page-164-1) and [EcucCoreDefinition](#page-162-3)**

— AUTOSAR CONFIDENTIAL —

AtpPrototype

OsApplication : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 (from OS)

> OsApplicationCoreRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from OsApplication)

+reference

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Referrable

BswBehavior:: BswDistinguishedPartition

BSW Module Description Template

Composition:: SwComponentPrototype

+destination

SW Component Template

+reference

of a partition (BSW) defines a reference to the [EcucPartition](#page-164-1) element.

specifies which partition this Os-Application is implementing.

possible to implement counter measures for such use-cases.

the OsApplicationCoreRef of OsApplication.

+container

+reference

+parameter

+parameter

+destination

EcucPartitionSoftwareComponentInstanceRef : EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

+parameter

EcucPartition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

upperMultiplicity = \* lowerMultiplicity = 0

+reference

min = 0 max = 65535

168 of 292

EcucCoreId : EcucIntegerParamDef

(from EcucHardware)

EcucPartitionCollection : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**No Included Containers**

Generic Structure Template

PredefinedVariant

PostBuildVariantCriterionValueSet

PostBuildVariantCriterionValue

ARElement AtpDefinition PostBuildVariantCriterion

«atpVariation» + value :Integer

+postBuildVariantCriterionValue 0..\*

<span id="page-168-1"></span>PredefinedVariants linked inside this container will determine how many PostBuildSelectableVariants exist. If this container exist the

<Mip>\_Config\_<PredefinedVariant.shortName>. If this container does not exist the name pattern for initialization of BSW modlues will be

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

name pattern for initialization of BSW modules will be

+postBuildVariantCriterionValueSet 0..\*

+variantCriterion 1

EcucPostBuildVariantRef :EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

ARElement

+includedVariant 0..\*

ARElement

For each post-build variant (post-build configuration set) there exists exactly one "toplevel" [PredefinedVariant](#page-284-1) that is valid for all post-build capable BSW modules. This means that every module which supports post-build variants (previously known as postbuild selectable configuration sets) will need to have configurations for every single defined [PredefinedVariant](#page-284-1) that is referenced by [EcucPostBuildVariantRef](#page-169-1).

+reference

**Figure 3.6: Collection of toplevel PostBuildSelectable variants**

— AUTOSAR CONFIDENTIAL —

**Description** Collection of toplevel PostBuildSelectable variants. The

<Mip>\_Config.

EcucPostBuildVariants : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**SWS Item** [ECUC\_EcuC\_00070] **Container Name** EcucPostBuildVariants

**Configuration Parameters**

169 of 292

<span id="page-168-0"></span>**3.3.3 PostBuild Variants**

EcuC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Name** EcucPostBuildVariantRef [ECUC\_EcuC\_00071]

**Type** Foreign reference to PREDEFINED-VARIANT

false

false

[BuildVariantRef](#page-169-1)s shall have different [shortName](#page-285-0)s. c*()*

**Description** Reference to a PredefinedVariant that defines one toplevel postBuild

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-169-2"></span>**[constr\_3307] ShortNames of [PredefinedVariant](#page-284-1)s referenced by [EcucPost-](#page-169-1)[BuildVariantRef](#page-169-1)s** d All [PredefinedVariant](#page-284-1)s that are referenced by [EcucPost-](#page-169-1)

[PredefinedVariant](#page-284-1)s may exist in different packages and thus have the same [shortName](#page-285-0). The generation of symbols in [EcucPostBuildVariants](#page-168-1) requires these

In order to support the variant handling approach (see Generic Structure Template [\[7\]](#page-12-6)) the already given values of system constants are specified in using the collection [SwSystemconstantValueSet](#page-286-0). In the [EcuC](#page-161-1) the applicable [SwSystemconstant-](#page-286-0)[ValueSet](#page-286-0) elements are referenced indirectly via the [PredefinedVariant](#page-284-1) collec-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

[shortName](#page-285-0)s to be different.

<span id="page-169-0"></span>**3.3.4 Variation Resolver Description**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

tion.

170 of 292

GenericStructureTemplate

VariantHandling:: PredefinedVariant

PredefinedVariantRef :EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

+container +includedVariant 0..\*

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

**Configuration Parameters**

**Multiplicity** 1..\*

**Description**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

171 of 292

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

VariantHandling:: SwSystemconstantValueSet

+swSystemconstantValueSet 0..\*

VariantHandling::SwSystemconstValue

+swSystemconstantValue 0..\*

ARElement AtpDefinition SystemConstant:: SwSystemconst

«atpVariation» + value :Numerical

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+swSystemconst 1

EcuC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0 (from EcuC)

EcucVariationResolver : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP Release 4.3.1

ARElement

ARElement

**No Included Containers**

<span id="page-171-0"></span>**3.3.5 UnitGroup Assignment**

To support the generation of ASAM MCD files [UnitGroup](#page-287-0)s may be selected in the EcuC that are relevant for the MCD system. Please note that the [EcucUnitGroupAs](#page-171-1)[signment](#page-171-1) can be used to control the generation of the A2L file in a way that the units

+container

**Figure 3.8: Assignment of UnitGroups**

**Description** Collection of UnitGroup references to support the generation of ASAM

**Description** Optional reference to the UnitGroup to support the generation of ASAM

— AUTOSAR CONFIDENTIAL —

ARElement

<span id="page-171-1"></span>UnitGroup

MCD file. These UnitGroups are selecting a set of units for a specific

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

EcucUnitGroupAssignment : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucUnitGroupRef :EcucForeignReferenceDef

upperMultiplicity = \* lowerMultiplicity = 1 destinationType = UNIT-GROUP

+reference

used for calculation are replaced by application domain specific units.

EcuC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**SWS Item** [ECUC\_EcuC\_00063] **Container Name** EcucUnitGroupAssignment

**Parent Container** [EcucUnitGroupAssignment](#page-171-1)

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

172 of 292

MCD file.

**Name** EcucUnitGroupRef [ECUC\_EcuC\_00062]

country.

**Type** Foreign reference to UNIT-GROUP

false

false

. Therefore a generic [Pdu](#page-175-0) container

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

In order to support the synchronization of Handle IDs (see section [3.4.1\)](#page-181-0) two modules

has been defined which does not belong to any module but is defined in the [EcuC](#page-161-1)

Since the Pdu flowing through the COM-Stack does not belong to an individual module, the "virtual" module [EcuC](#page-161-1) has been introduced in the ECU Configuration. This module is used to collect configuration information not associated with any specific

The [EcucPduCollection](#page-173-0) may contain several "global" [Pdu](#page-175-0) objects as shown in figure [3.9.](#page-173-1) Each [Pdu](#page-175-0) may either represent a [FrameTriggering](#page-274-1) (for [Pdu](#page-281-2)s not going through the Pdu Router: [UserDefinedPdu](#page-287-1)s, [NmPdu](#page-280-0)s and [NPdu](#page-280-1)s) or [PduTrigger](#page-282-0)[ing](#page-282-0) (for all other [Pdu](#page-281-2)s) belonging to the specific ECU from the AUTOSAR System Description[\[2\]](#page-12-1) (ECU Extract). Therefore there is an optional reference to either [FrameTriggering](#page-274-1) (SysTPduToFrameTriggeringRef) or [PduTriggering](#page-282-0) (SysTPduToPduTriggeringRef) element in the System Template. Either SysT-PduToFrameTriggeringRef or SysTPduToPduTriggeringRef shall be used.

<span id="page-172-1"></span><sup>2</sup>For the aspect of the configuration it does not matter what kind of Pdu it is, i.e. I-PDU, L-PDU or

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Multiplicity**

**Class**

module.

N-PDU.

173 of 292

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-172-0"></span>**3.3.6 Definition of Pdus**

standardized module.

need to be able to refer to the same Pdu object[2](#page-172-1)

UINT8 : EcucEnumerationLiteralDef

UINT16 : EcucEnumerationLiteralDef

+literal

+literal

+literal +literal

> UINT32 : EcucEnumerationLiteralDef

EcucPduCollection : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

(from EcuC)

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EcucConfigSet : EcucParamConfContainerDef

Pdu :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduLength : EcucIntegerParamDef min = 0 max = 4294967295

+parameter

+reference

+reference

+parameter

**SWS Item** [ECUC\_EcuC\_00002] **Container Name** EcucPduCollection

**Configuration Parameters**

174 of 292

<span id="page-173-1"></span>J1939Requestable : EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Collection of all Pdu objects flowing through the Com-Stack.

PduLengthTypeEnum : EcucEnumerationParamDef

MetaDataType : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +literal

MetaDataTypeRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

SysTPduToFrameTriggeringRef : EcucForeignReferenceDef

destinationType = FRAME-TRIGGERING

SysTPduToPduTriggeringRef : EcucForeignReferenceDef

<span id="page-173-0"></span>**Figure 3.9: Generic Pdu Container**

— AUTOSAR CONFIDENTIAL —

destinationType = PDU-TRIGGERING

upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

PduIdTypeEnum : EcucEnumerationParamDef

+parameter

+parameter

+subContainer

AUTOSAR CP Release 4.3.1

System Template

CoreCommunication:: FrameTriggering

CoreCommunication::PduTriggering

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Identifiable

Identifiable

**Name** PduIdTypeEnum [ECUC\_EcuC\_00041]

**Description** The PduIdType is used within the entire AUTOSAR Com Stack except

**Description** The PduLengthType is used within the entire AUTOSAR Com Stack

[MetaDataType](#page-178-0) 0..\* Meta data serves to transport information through the

[Pdu](#page-175-0) 0..\* One Pdu flowing through the COM-Stack. This Pdu is

the same Pdu.

— AUTOSAR CONFIDENTIAL —

must be set to uint16. See

for bus drivers. The size of this global type depends on the maximum number of PDUs used within one software module. If no software module deals with more PDUs that 256, this type can be set to uint8. If at least one software module handles more than 256 PDUs, this type

AUTOSAR\_SWS\_CommunicationStackTypes for more details.

except for bus drivers. The size of this global type depends on the maximum length of PDUs to be sent by an ECU. If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is 255 bytes, therefore uint8). If segmentation is used it depends on the maximum length of a segmented N-SDU (in general uint16 is used). See AUTOSAR\_SWS\_CommunicationStackTypes for more details.

> AUTOSAR layers. It is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines the content of the meta data.

used by all Com-Stack modules to agree on referencing

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

175 of 292

**Range** UINT16

**Post-Build Variant**

**Scope / Dependency**

**Value**

**Range** UINT16

**SWS Item** [ECUC\_EcuC\_00001]

true

**Name** J1939Requestable [ECUC\_EcuC\_00072]

**Description** Pdu can be triggered by the J1939 request message.

**Link time** –

**Link time** –

**Link time** –

— AUTOSAR CONFIDENTIAL —

**Description** Length of the Pdu in bytes. It should be noted that in former AUTOSAR

**Description** One Pdu flowing through the COM-Stack. This Pdu is used by all

**Link time** –

<span id="page-175-0"></span>Com-Stack modules to agree on referencing the same Pdu.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-1"></span>**Post-build time** X VARIANT-POST-BUILD

releases (Rel 2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1) this parameter was

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Container Name** Pdu

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Type** EcucBooleanParamDef

true

true

**Name** PduLength [ECUC\_EcuC\_00003]

true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

defined in bits.

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Value**

**Class**

176 of 292

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** MetaDataTypeRef [ECUC\_EcuC\_00077]

**Type** Reference to MetaDataType

false

<span id="page-176-0"></span>AUTOSAR layers.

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

177 of 292

**Value**

**Class**

**Name** SysTPduToPduTriggeringRef [ECUC\_EcuC\_00054]

Pdu represents.

be used.

true

true

**Type** Foreign reference to PDU-TRIGGERING

**Description** Reference to the PduTriggering from the SystemTemplate which this

**Link time** –

**Link time** –

**Scope / Dependency** dependency: SysTPduToPduTriggeringRef shall be used for all Pdus

SysTPduToFrameTriggeringRef exists.

<span id="page-177-1"></span>**[TPS\_ECUC\_06030] Invalid [PduLength](#page-175-1) parameter value configuration** d Configuring the [PduLength](#page-175-1) larger than the underlying layer supports results in an invalid

Meta-Data of [Pdu](#page-175-0)s is supported by a large number of modules of the AUTOSAR communication stack. The Meta-Data transports information through the layers, that is in general abstracted by the layered architecture. The content of the Meta-Data is defined by [MetaDataType](#page-178-0) and the relation to a [Pdu](#page-175-0) is created by the [MetaDataTypeRef](#page-176-0).

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

SysTPduToPduTriggeringRef shall be used for all Pdus except UserDefinedPdus, NmPdus and NPdus which are not going through the Pdu Router. For these Pdus, SysTPduToFrameTriggeringRef shall

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

through the Pdu Router. This reference shall not be used if

except UserDefinedPdus, NmPdus and NPdus which are not going

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [Pdu](#page-175-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

<span id="page-177-0"></span>**3.3.7 Pdu Meta-Data**

configuration. c*()*

178 of 292

**Multiplicity**

**Multiplicity**

**Value**

**Class**

PRIORITY\_8 : EcucEnumerationLiteralDef

TARGET\_ADDRESS\_16 : EcucEnumerationLiteralDef

SOCKET\_CONNECTION\_ID\_16 : EcucEnumerationLiteralDef

CAN\_ID\_32 : EcucEnumerationLiteralDef

+literal

layers. It is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines the content of the meta

<span id="page-178-0"></span>**Figure 3.10: Pdu Meta-Data**

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Description** Meta data serves to transport information through the AUTOSAR

**Link time** – **Post-build time** –

+literal

+literal

+literal

+literal

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+literal

+literal

+literal

MetaDataType : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

MetaDataItem : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+subContainer

MetaDataItemLength : EcucIntegerParamDef min = 1 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

MetaDataItemType : EcucEnumerationParamDef

+parameter

**SWS Item** [ECUC\_EcuC\_00073]

data.

false

**Container Name** MetaDataType

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

179 of 292

+parameter

AUTOSAR CP Release 4.3.1

SOURCE\_ADDRESS\_16 : EcucEnumerationLiteralDef

ADDRESS\_EXTENSION\_8 : EcucEnumerationLiteralDef

LIN\_NAD\_8 : EcucEnumerationLiteralDef

ETHERNET\_MAC\_64 : EcucEnumerationLiteralDef

<span id="page-179-0"></span>list of meta data items. This container represents a meta data item that is contained in meta data of a Pdu.

> Address extension field (N\_AE) of the mixed addressing modes with 11bit and 29bit CAN ID of ISO 15765-2.

either 29 bits or 11 bits. Encoding according to Can\_IdType. Size: 32 bits.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Size: 8 bits.

CAN\_ID\_32 CAN ID according to ISO 11898-2,

ETHERNET\_MAC\_64 Ethernet MAC address. Size: 64 bits.

— AUTOSAR CONFIDENTIAL —

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 1 .. 64

**Scope / Dependency** scope: local

**Parent Container** [MetaDataItem](#page-179-0)

**Type** EcucEnumerationParamDef **Range** ADDRESS\_EXTENSION \_8

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

180 of 292

**Container Name Multiplicity Scope / Dependency**

**Attributes:**

false

requiresIndex=true

**Name** MetaDataItemLength [ECUC\_EcuC\_00075]

**SWS Item** [ECUC\_EcuC\_00074]

**Container Name** MetaDataItem

**Parent Container** [MetaDataItem](#page-179-0)

**Type** EcucIntegerParamDef

false

**Name** MetaDataItemType [ECUC\_EcuC\_00076]

**Description** This parameter defines the type of a meta data item.

[MetaDataItem](#page-179-0) 1..\* The content of meta data in a Pdu consists of an ordered

**Description** The content of meta data in a Pdu consists of an ordered list of meta

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

contained in meta data of a Pdu.

<span id="page-179-1"></span>**Link time** – **Post-build time** –

**Description** This parameter defines the length of a meta data item in bytes.

**Link time** – **Post-build time** –

data items. This container represents a meta data item that is

transport protocol. Size: 8 bits.

Ethernet QoS parameter. Size: 8 bits.

SoAd socket connection ID. Size: 16

DoIP transport protocol messages, or of SAE J1939 messages. Size: 16 bits.

DoIP transport protocol messages, or destination address of SAE J1939

messages. Size: 16 bits.

LIN\_NAD\_8 LIN node address as used in the LIN

PRIORITY\_8 Priority field of SAE J1939 IDs, or

bits. SOURCE\_ADDRESS\_16 Source address of CanTp, FrTp, or

TARGET\_ADDRESS\_16 Target address of CanTp, FrTp, or

**Pre-compile time** X All Variants

<span id="page-180-1"></span>**[TPS\_ECUC\_06085] Ordering of [MetaDataItem](#page-179-0)s of an [MetaDataType](#page-178-0)** d The [MetaDataItem](#page-179-0)s of an [MetaDataType](#page-178-0) shall be ordered according to their [Meta-](#page-179-1)[DataItemLength](#page-179-1). [MetaDataItem](#page-179-0)s with greater [MetaDataItemLength](#page-179-1) going first. Rationale: This ensures that all [MetaDataItem](#page-179-0)s will be properly aligned without any

<span id="page-180-2"></span>**[TPS\_ECUC\_06086] Relevance of the order of [MetaDataItem](#page-179-0)s of an [Meta-](#page-178-0)[DataType](#page-178-0)** d The order of [MetaDataItem](#page-179-0)s of an [MetaDataType](#page-178-0) defines the order and position of the meta data items in the meta data array of the respective [Pdu](#page-175-0). c*()*

To cope with the complexity of the COM-Stack configuration, reoccurring patterns have been applied which will be described in this section. Only the patterns, together with some examples, are shown. To get detailed specification of the configuration for each individual module please refer to the actual BSW SWS documents of these modules.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Link time** – **Post-build time** –

SOCKET\_CONNECTION\_

ID\_16

false

padding between individual [MetaDataItem](#page-179-0)s. c*()*

<span id="page-180-0"></span>**3.4 COM-Stack configuration**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Value**

**Class**

181 of 292

<span id="page-181-2"></span>**Figure 3.11: Interfaces in the COM-Stack [\[15\]](#page-12-14)**

In figure [3.11](#page-181-2) a detailed view of the COM-Stack modules and their interaction is shown.

The API definitions in the COM-Stack utilize two concepts to achieve the interaction

PduR\_ComTransmit(PduIdType ComTxPduId, PduInfoType \*PduInfoPtr)

Which BSW Module is actually providing the value of the Handle ID is specified in the ECU Configuration Parameter Definition of the corresponding BSW Module (see

The choice of the value for a Handle ID is open to the implementation of the providing module. There might be different strategies to optimize the Handle ID values and

<span id="page-181-3"></span><sup>3</sup>Modules are called adjacent if they share an interface, so PduR and Com are adjacent, while PduR

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

• Pointers to Pdu data buffer (the Pdu data buffer contains the actual communicated information, depending on the actual layer the interaction happens)

There are several kinds of interactions between adjacent[3](#page-181-3) modules.

• Handle IDs to identify to what Pdu the pointer is referring to.

<span id="page-181-0"></span>**3.4.1 Handle IDs**

<span id="page-181-1"></span>**3.4.1.1 Handle ID concept**

between adjacent modules:

A typical API call is for instance:

and Can driver are not.

182 of 292

section [3.4.1.2](#page-182-0) for details on the specification).

therefore the internal structures of the implementation may have an influence on the

Also the Handle IDs can be chosen freely per module, so a Pdu might be sent from Com to the PduR with the ID=5 and then the PduR transmits it further to the CanIf with ID=19. In the configuration information of the PduR it has to be possible to conclude that if a Pdu arrives from Com with ID=5 it has to be forwarded to the CanIf with ID=19.

It has to be guaranteed that each Pdu does have a unique handle ID within the scope of the corresponding API. For example: The PduR gets transmission requests from both, the Com and the Dcm modules. But there are also two distinct APIs defined for

Therefore the PduR can distinguish two Pdus, even when they have the same handle

Another use-case in the COM-Stack only provides one API for all the callers: the inter-

Here it has to be guaranteed that each transmit request for a distinct Pdu does have a

The actual values of the handle IDs can only be assigned properly when the configuration of one module is completed, since only then the internal data structures can be

In the next sections the patterns used to define and utilize Handle IDs are described.

Handle IDs are defined by the module providing the API and used by the module calling the API. Handle IDs that are used in callback functions (e.g. Tx Confirmation functions or Trigger Transmit functions) shall be defined by the upper layer module. In the upper layer module the same HandleId shall be used for the Tx Confirmation and for the Trigger Transmit callback functions. I.e. the module that receives a transmission request can call the Tx confirmation callback with a different Handle Id than the transmission request Handle Id. This is a difference to previous releases of AUTOSAR where the Tx

The ECU Configuration Value description (which holds the actual values of configuration parameters) is structured according to the individual BSW Module instances. Therefore the ECU Configuration Parameter Definition is also structured in this way.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

choice of the values.

those requests:

• PduR\_ComTransmit(...)

• PduR\_DcmTransmit(...)

ID but are requested via different APIs.

face layer (CanIf, FrIf, LinIf).

unique handle ID.

defined.

183 of 292

• CanIf\_Transmit(...)

<span id="page-182-0"></span>**3.4.1.2 Definition of Handle IDs**

confirmation was called with the same Handle Id.

CanIfTxPduId : EcucIntegerParamDef symbolicNameValue = true

CanIfTxPduCanId : EcucIntegerParamDef

max = 4294967295

min = 0

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

In figure [3.12](#page-183-0) an exemplary definition of a partial Can Interface transmit configuration

+parameter

<span id="page-183-0"></span>**Figure 3.12: Example of Can Interface Tx configuration**

The configuration of the module CanIf may contain several CanIfTxPduConfig ob-

Each CanIfTxPduConfig object contains information on one Pdu which is coming from an upper layer (e.g. PduR or Nm) and is going to some Can driver. In this example the CanIfCanTxPduCanId and CanIfCanTxPduDlc are specified for each to be transmitted Pdu. There is a similar structure needed for the receive use-case as

Additionally the parameter CanIfCanTxPduId is specified. This integer parameter will later hold the actual value for the handle ID. So the handle ID value is stored inside

Since the handle ID CanIfCanTxPduId is part of the container CanIfTxPduConfig

The described example only applies for the communication between CanIf and Upper Layer modules. CanDrv does not support the handle ID concept and indicates TxCon-

**[TPS\_ECUC\_02106] Handle Id which needs to be shared between several modules** d If a configuration parameter holds a handle Id which needs to be shared be-

Thus it is required that all handle Id values are accessible via a symbolic name refer-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tween several modules it shall have the [symbolicNameValue](#page-59-1) = true set. c*()*

+parameter

CanIfTxPduCfg : EcucParamConfContainerDef

+subContainer

the structure of the defining module.

ence (see section [3.4.1.4\)](#page-185-0).

184 of 292

the semantics of the symbolic names can be applied.

<span id="page-183-1"></span>firmation using the PduId passed during Can\_Write().

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfInitCfg : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

is shown.

jects.

well.

<span id="page-184-0"></span>**3.4.1.3 Agreement on Handle IDs**

from the "local" Pdu to the "global" [Pdu](#page-175-0).

+subContainer

Pdus have to point to the "global" [Pdu](#page-175-0) only.

only influence the structure of the changed module.

+subContainer

duConfig.

PduRRoutingPath : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

PduRRoutingPaths : EcucParamConfContainerDef

CanIfInitCfg :EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

185 of 292

During the configuration of a module, information for each Pdu flowing through this module is created (see again figure [3.12:](#page-183-0) CanIfTxPduConfig) which hold modulespecific configuration information. Now each of these "local" Pdu configurations needs to be related to a "global" Pdu element (see section [3.3.6\)](#page-172-0) representing information flowing through the COM-Stack. This is done by introducing a [EcucReferenceDef](#page-75-0)

In figure [3.13](#page-184-1) this relationship is shown for the PduRDestPdu and the CanIfTxP-

+reference

+parameter

<span id="page-184-1"></span>**Figure 3.13: Transmission from PduR to CanIf**

There are two reasons why the "global" [Pdu](#page-175-0) has been introduced and why all "local"

• When doing the configuration of module PduR only the "global" [Pdu](#page-175-0) needs to be present, there is no need for the "local" Pdu in the CanIf to be present yet.

• The References are stored in the "local" Pdu structure, so changes applied do

Taking the structure shown in figure [3.13](#page-184-1) it is now possible to generate both modules.

The CanIf (automatic) configuration editor collects all "local" CanIfTxPduConfigs and generates/stores the values for their handle ID in CanIfCanTxPduId. If the CanIf needs to know where the Pdu transmit request is coming from it can follow the PduIdRef to the "global" [Pdu](#page-175-0) and then "query" all references pointing to that [Pdu](#page-175-0). By following those references in reversed direction the transmitting module can be found.

— AUTOSAR CONFIDENTIAL —

PduRRoutingPathGroupRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanIfTxPduId : EcucIntegerParamDef symbolicNameValue = true

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

CanIfTxPduRef : EcucReferenceDef

+destination +reference

min = 0 max = 4294967295

PduRDestPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanIfTxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP Release 4.3.1

Pdu : EcucParamConfContainerDef

The PduR generator has to know which handle ID to use for each Pdu that has to be sent to the CanIf. To get the actual handle ID value the mechanism is the same in the CanIf use-case: follow the "global" [Pdu](#page-175-0) reference and "query" the modules pointing to that "global" [Pdu](#page-175-0). Then find the module(s) type this [Pdu](#page-175-0) is going to be transmitted to.

With this approach a high degree of decoupling has been achieved between the configuration information of the involved modules. Even when modules are adjacent and need to share information like handle ID, the references between the modules are al-

The usage of handle Ids together with symbolic names is targeting several use-cases for the methodology of configuring adjacent modules. For the definition of possible

For the discussion of the Handle Id use-cases two basic approaches can be distinguished when dividing the methodology into the steps configuration editing and module

It is assumed that the configuration and generation of the whole stack is done using different tools (possibly from different vendors) which might implement one of the two

In order to support the definition whether a parameter value shall be provided by the user or whether it will be calculated by the editor / generator tooling the attribute [with-](#page-59-2)

In requirement [\[TPS\\_ECUC\\_02106\]](#page-183-1) it is required that all handle Ids are represented as [symbolicNameValue](#page-59-1) = true configuration parameters thus decoupling the value

In requirement [\[TPS\\_ECUC\\_02107\]](#page-136-4) it is required that the assigned values are stored in the XML (latest after module generation) so the assigned values are documented. In case the assignment of values has to be performed at a later point in time again (with updated input information) the non affected values can be preserved. It is also needed

In requirement [\[TPS\\_ECUC\\_02108\]](#page-137-0) it is required that the handle Id values are always generated into the module's header file. With this approach it is possible to freely

This approach has significant effect on the methodology due to the circular dependencies between the adjacent modules( Com sends to the PduR using PduR handle

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[Auto](#page-59-2) has been introduced to the [EcucParameterDef](#page-59-0) (see section [2.3.5\)](#page-57-0).

In case of a multicast there might be several modules to send the same Pdu to.

ways indirect using the "global" [Pdu](#page-175-0) elements.

<span id="page-185-0"></span>**3.4.1.4 Handle IDs with symbolic names**

generation:

from its usage.

186 of 292

to support debugging.

approaches mentioned above.

configuration approaches please refer to section [A.1.1.](#page-236-2)

• Handle Ids assigned by the configuration editor

• Handle Ids assigned by the module generator

choose the configuration approach of the adjacent modules.

Ids, PduR indicates to Com using Com handle Ids). Therefore the configuration of all adjacent modules has to be re-visited in case some handle Id changes happen. This contributes to the approach that FIRST the *configuration* of the stack is performed and

An example of this approach is provided below: By adding the attribute [symbol](#page-59-1)[icNameValue](#page-59-1) = true to the parameter holding the handle ID (in figure [3.13](#page-184-1) this is the parameter CanIfTxPduId) the code generator doing the CanIf will generate a

According to [\[TPS\\_ECUC\\_02108\]](#page-137-0) the name of the symbol is composed of the module abbreviation <MA> of the declaring BSW Module followed by the literal "Conf\_" followed by the shortName of the EcucParamConfContainerDef of the declaring module followed by the shortName of the EcucContainerValue container which holds the symbolicNameValue configuration parameter value. The value is the actual number

The benefit is that the generator of the PduR does not need to wait for the CanIf to be configured completely and handle IDs are generated. If the CanIf publishes the symbolic names for the handle IDs, the PduR can expect those symbolic names and

CanIf\_Transmit( CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985, PduPtr )

Therefore the PduR can be generated as soon as its own configuration is finished and there is no need to wait for the CanIf to be finished completely. However, at least the "local" Pdu in the CanIf has to be already created to allow this, because the name of

Of course the PduR can only be compiled after the CanIf has been generated as well, but with the utilization of the symbolic names together with handle IDs an even higher

In this section several use-cases of the PduR are described from the configuration point of view. The focus is on the interaction of the PduR configuration with the configuration of the other COM-Stack modules. Therefore only some configuration parameters are

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

#define CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985 17

generate the PduR code using those symbolic names.

the symbol has to be fetched from this configuration.

<span id="page-186-0"></span>**3.4.2 Configuration examples for the Pdu Router**

actually shown in these examples.

187 of 292

degree of decoupling in the configuration process is achieved.

SECOND the *generation* is triggered.

#define in the CanIf\_cfg.h file.

assigned to that handle ID.

For example in PduR.c:

For example in CanIf\_cfg.h:

<span id="page-187-0"></span>**3.4.2.1 Tx from Com to CanIf**

only need for one global Pdu object System\_Pdu.

parameter value of CanIfCanTxPduId.

ComIPdu : EcucContainerValue

PduRRoutingPath : EcucContainerValue

CanIfTxPduConfig : EcucContainerValue

188 of 292

In the example in figure [3.14](#page-187-1) a Pdu is sent from the Com module – via the Pdu Router – to the Can Interface. Since this one Pdu is handed over through these layers there is

The Com module's configuration points to the System\_Pdu to indicate which Pdu shall be sent. The actual Handle Id which has to be used in the API call will however be defined by the PduR in the parameter PduRSrcPdu::HandleId. In this example the

Then, since the CanIf is pointing to the same System\_Pdu the PduR can be configured to send this Pdu to the CanIf. The Handle Id is defined in the CanIf configuration in the

> SrcPduRef : EcucReferenceValue

> > value = 23

DestPduRef : EcucReferenceValue

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

HandleId : EcucNumericalParamValue

Com module has to use the Hanlde Id 23 to transmit this Pdu to the PduR.

PduIdRef : EcucReferenceValue

PduRSrcPdu : EcucContainerValue

PduRDestPdu : EcucContainerValue

PduIdRef : EcucReferenceValue

CanIfCanTxPduId : EcucNumericalParamValue

**Figure 3.14: Tx from Com to CanIf example**

— AUTOSAR CONFIDENTIAL —

<span id="page-187-1"></span>value = 6

AUTOSAR CP Release 4.3.1

System\_Pdu : EcucContainerValue

<span id="page-188-0"></span>**3.4.2.2 Rx from CanIf to Com**

configuration.

ComIPdu : EcucContainerValue

PduRRoutingPath : EcucContainerValue

CanIfCanRxPduId : EcucContainerValue

189 of 292

In the example in figure [3.15](#page-188-1) the reception use-case from the CanIf to the Com module is configured. Here the Handle Ids are defined in the PduR and the Com module's

> SrcPduRef : EcucReferenceValue

> DestPduRef : EcucReferenceValue

> > value = 17

HandleId : EcucNumericalParamValue

PduIdRef : EcucReferenceValue

ComRxIPduHandleId : EcucNumericalParamValue

PduRSrcPdu : EcucContainerValue

<span id="page-188-1"></span>PduIdRef : EcucReferenceValue

**Figure 3.15: Rx from CanIf to Com example**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

PduRDestPdu : EcucContainerValue

value = 3

AUTOSAR CP Release 4.3.1

System\_Pdu : EcucContainerValue

<span id="page-189-0"></span>**3.4.2.3 Gateway from CanIf to FrIf**

CanIfCanRxPduId : EcucContainerValue

PduRRoutingPath : EcucContainerValue

FrIfTxPdu : EcucContainerValue

System\_Pdu objects the gateway is configured.

PduIdRef : EcucReferenceValue

PduRSrcPdu : EcucContainerValue

PduRDestPdu : EcucContainerValue

PduIdRef : EcucReferenceValue

<span id="page-189-2"></span>value = 2

<span id="page-189-1"></span>**3.4.3 Communication Channel IDs**

*ID*s are configured per module.

190 of 292

HandleId : EcucNumericalParamValue

**Figure 3.16: Gateway from CanIf to FrIf example**

For the configuration of the control path modules (e.g. Communication manager, state managers, network managers) the respective channels are identified using a unique *Communication Channel ID* approach. This is different than the configuration of the *Pdu Handle ID*s of the COM-Stack (see section [3.4.1\)](#page-181-0) where individual *Pdu Handle*

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

In the example in figure [3.16](#page-189-2) the gateway use-case is shown. Since there are two Pdus involved there are two System\_Pdu objects defined: one which is representing the Can Pdu and one which represents the Fr Pdu. Via the references to these two

> SrcPduRef : EcucReferenceValue

> > value = 17

DestPduRef : EcucReferenceValue

HandleId : EcucNumericalParamValue

AUTOSAR CP Release 4.3.1

System\_Can\_Pdu : EcucContainerValue

System\_Fr\_Pdu : EcucContainerValue

CanNmComMNetworkHandleRef : EcucSymbolicNameReferenceDef (from CanNm) CanSMComMNetworkHandleRef : EcucSymbolicNameReferenceDef (from CanSM)

CanSMManagerNetwork : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \* (from CanSM)

+reference

NmComMChannelRef : EcucSymbolicNameReferenceDef (from NmChannelConfig)

(from NmChannelConfig)

NmChannelConfig : EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

+reference

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

+destination +destination +destination

**Figure 3.17: Example of Channel interaction between ComM, Can and Nm**

In figure [3.17](#page-190-1) the ComMChannel defines a global communication channel and provides the Communication Channel ID of this channel in the parameter value ComMChannelId. Other modules using communication channels (e.g. Nm, CanSM, CanNm, ...) refer to the ComMChannel and can utilize the Communication Channel ID in two ways:

• the module does not store the value of the Communication Channel ID itself but always relies on the value provided by the ComM module (like shown for CanNm).

• the module replicates the value of the Communication Channel ID and requires that the replicated id value is equal to the one provided by ComM module (like

The CDD module describes the minimal requirements that are necessary for the configuration of a Complex Driver with respect to the surrounding standardized BSW mod-

**[TPS\_ECUC\_06031] Interaction of Complex Driver with standardized AUTOSAR BSW modules** d If a Complex Driver wants to interact with a surrounding standardized BSW module it has to define a Vendor Specific Module Definition from the Standardized CDD Module Definition. The rules that must be followed when generating the Vendor

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Both approaches are currently used in the COM-Stack configuration.

Specific Module Definition are described in chapter [4.1.](#page-217-1) c*()*

ComMChannelId : EcucIntegerParamDef symbolicNameValue = true

<span id="page-190-1"></span>(from ComM)

max = 255 min = 0

shown for Nm and CanSM).

<span id="page-190-0"></span>**3.5 CDD module**

<span id="page-190-2"></span>ules.

191 of 292

+parameter

As defined in [\[TPS\\_ECUC\\_06001\]](#page-220-1) the [shortName](#page-285-0) of a VSMD module shall be the same as the [shortName](#page-285-0) of the StMD. According to this requirement the [shortName](#page-285-0)

**[TPS\_ECUC\_06036] Distinction of module definitions of Complex Drivers** d To distinguish module definitions of Complex Drivers from each other the package structure

<span id="page-191-1"></span>**[TPS\_ECUC\_06037] [apiServicePrefix](#page-33-5) attribute for Complex Driver modules** d The [apiServicePrefix](#page-33-5) attribute of a Complex Driver shall contain the module

<span id="page-191-2"></span>**[constr\_3023] Usage of [apiServicePrefix](#page-33-5)** d The attribute [apiServicePrefix](#page-33-5) is mandatory for VSMDs derived from the CDD StMD. The attribute shall not be provided

Consider a Complex Driver named "MyCdd". The VSMD of this Complex Driver has to be derived from the CDD StMD. The [shortName](#page-285-0) of the module definition of this Complex Driver has to be equal to "Cdd". The [apiServicePrefix](#page-33-5) attribute is mandatory

Note that the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor specific ones (see

**Module Description** The CDD module describes the minimal requirements that are

surrounding standardized BSW modules.

[CddEcucPartitionInteraction](#page-192-0) 0..1 This optional container holds the partition interaction configuration. [CddGeneral](#page-192-1) 0..1 Contains the general configuration parameters of the module.

— AUTOSAR CONFIDENTIAL —

necessary for the configuration of a CDD with respect to the

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

for the VSMD of this Complex Driver and has to be equal to "MyCdd".

<span id="page-191-0"></span>of the module definition of a Complex Driver is always "Cdd".

for VSMDs derived from any other StMDs. c*()*

**Module SWS Item** ECUC\_Cdd\_00016

true

COMPILE

[CddComStackContribution](#page-193-0) 0..1 Contribution of COM Stack modules.

[CddGlobalTimeContribution](#page-209-1) 0..1 Contribution of Global Time modules.

**Container Name Multiplicity Scope / Dependency**

shall be used. c*()*

abbreviation. c*()*

[\[TPS\\_ECUC\\_02139\]](#page-229-0)).

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

192 of 292

**Module Name** Cdd

EcucPartition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

+parameter

CddInstanceId : EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+destination

CddComStackContribution :EcucParamConfContainerDef

CddEcucPartitionInteraction :EcucParamConfContainerDef

CddGlobalTimeContribution :EcucParamConfContainerDef

<span id="page-192-1"></span>**Figure 3.18: Cdd Module**

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Pre-compile time** X All Variants

lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

+container

+container

**Name** CddInstanceId [ECUC\_Cdd\_00084]

false

**SWS Item** [ECUC\_Cdd\_00083]

**Type** EcucIntegerParamDef

**Container Name** CddGeneral

**Parent Container** [CddGeneral](#page-192-1)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

193 of 292

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00038]

**Container Name** CddEcucPartitionInteraction

lowerMultiplicity = 0 upperMultiplicity = 1

> CddEcucPartitionRef : EcucReferenceDef

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

CddGeneral : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Contains the general configuration parameters of the module.

present it shall have the Id 0.

**Link time** – **Post-build time** –

**Description** This optional container holds the partition interaction configuration.

— AUTOSAR CONFIDENTIAL —

<span id="page-192-0"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Cdd :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \* AUTOSAR CP Release 4.3.1

CddPartitionStoppedFunctionName : EcucFunctionNameDef

**Name** CddPartitionStoppedFunctionName [ECUC\_Cdd\_00040]

Complex Driver is stopped.

**Description** Function name to be called when the partition which is triggering the

**Description** Reference to the "EcucPartition" which executes the software which

0..1 Parameters that are necessary for the configuration of a

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

0..1 Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the

0..1 Parameters that are necessary for the configuration of a

Complex Driver that serves as the UpperLayer of the

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Communication Manager module.

Com Interface module.

Generic NM module.

Pdu Router module.

Pdu Router module.

— AUTOSAR CONFIDENTIAL —

0..1 Contribution of J1939Rm module

<span id="page-193-0"></span>Complex Driver that serves as the UpperLayer of the

**Parent Container** [CddEcucPartitionInteraction](#page-192-0)

**Type** EcucFunctionNameDef

false

**Parent Container** [CddEcucPartitionInteraction](#page-192-0)

**Type** Reference to EcucPartition

**SWS Item** [ECUC\_Cdd\_00017] **Container Name** CddComStackContribution

false

**Description** Contribution of COM Stack modules.

**Container Name Multiplicity Scope / Dependency**

**Name** CddEcucPartitionRef [ECUC\_Cdd\_00039]

triggers the CDD.

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

[CddComIfUpperLayer](#page-201-0)

[CddComMLowerLayer](#page-203-1)

[CddGenericNmLower](#page-204-1) [LayerContribution](#page-204-1)

[CddPduRLowerLayer](#page-196-0)

[CddPduRUpperLayer](#page-196-1)

[Contribution](#page-201-0)

[Contribution](#page-203-1)

[CddJ1939Rm](#page-208-1) [Contribution](#page-208-1)

[Contribution](#page-196-0)

[Contribution](#page-196-1)

194 of 292

**Default Value**

**Value**

**Value**

**Regular Expression Post-Build Variant**

**Scope / Dependency**

0..1 Parameters that are necessary for the configuration of a

SoAd module.

The following sections describe particular COM stack modules and the interaction with

In the AUTOSAR COM Stack upper and lower layer Complex Drivers are allowed to access the Pdu Router. In both cases the Pdus that are exchanged between the CDD and the Pdu Router shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a HandleId. Figure [3.19](#page-194-1) shows an example of a Complex Driver between the CanIf and the PduR and one Complex Driver

<span id="page-194-1"></span>**Figure 3.19: CDD Example**

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Figure [3.20](#page-195-0) shows the CDD contribution in the configuration model.

tence of the respective APIs in the *Cdd*.

Complex Driver that serves as the UpperLayer of the

[CddSoAdUpperLayer](#page-205-1)

[Contribution](#page-205-1)

Complex Drivers.

<span id="page-194-0"></span>**3.5.1 Pdu Router**

above the PduR.

195 of 292

+destination

+destination

CddComIfUpperLayerContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

196 of 292

CddComIfUpperLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfUpperLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddComIfPduRef : EcucReferenceDef +destination

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+destination

CddComIfHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddComIfPduRef : EcucReferenceDef

CddPduRLowerLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+parameter

<span id="page-195-0"></span>**Figure 3.20: PduR and Com Interface contribution**

— AUTOSAR CONFIDENTIAL —

CddPduRLowerLayerPduRef : EcucReferenceDef

+parameter +destination

CddPduRLowerLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRLowerLayerPduRef : EcucReferenceDef

CddPduRUpperLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRUpperLayerPduRef : EcucReferenceDef

CddPduRUpperLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

CddPduRUpperLayerPduRef : EcucReferenceDef

+reference +destination

CddPduRLowerLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

CddPduRLowerLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddPduRLowerLayerContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP Release 4.3.1

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

CddPduRApiType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-196-1"></span>+parameter

**Figure 3.21: Configuration of the CDD interface API type**

**Description** Parameters that are necessary for the configuration of a Complex

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

Driver that serves as the UpperLayer of the Pdu Router module.

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

0..\* This container specifies Rx PDUs that are exchanged

between the CDD and the standardized BSW module.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Driver that serves as the LowerLayer of the Pdu Router module.

between the CDD and the standardized BSW module.

<span id="page-196-0"></span>between the CDD and the standardized BSW module.

+parameter

+parameter

+parameter

+parameter

+parameter

CddPduRUpperLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddSoAdUpperLayerTxPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerRxPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Configuration Parameters**

**Included Containers**

[Pdu](#page-198-0)

[Pdu](#page-197-0)

[Pdu](#page-199-0)

197 of 292

[CddPduRUpperLayerRx](#page-198-0)

[CddPduRUpperLayerTx](#page-197-0)

**Configuration Parameters**

**Included Containers**

[CddPduRLowerLayerRx](#page-199-0)

**SWS Item** [ECUC\_Cdd\_00026]

**SWS Item** [ECUC\_Cdd\_00022]

**Container Name** CddPduRUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Container Name** CddPduRLowerLayerContribution

**Container Name Multiplicity Scope / Dependency**

CddPduRUpperLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP Release 4.3.1

IF : EcucEnumerationLiteralDef

+literal

+literal

TP : EcucEnumerationLiteralDef

0..\* This container specifies Tx PDUs that are exchanged

<span id="page-197-0"></span>between the CDD and the standardized BSW module.

[CddPduRLowerLayerTx](#page-198-1)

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

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

198 of 292

**Value**

**SWS Item** [ECUC\_Cdd\_00027]

**Container Name** CddPduRUpperLayerTxPdu

**Parent Container** [CddPduRUpperLayerTxPdu](#page-197-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRUpperLayerTxPdu](#page-197-0)

false

false

**Parent Container** [CddPduRUpperLayerTxPdu](#page-197-0)

false

**Type** Reference to Pdu

**Name** CddPduRUpperLayerHandleId [ECUC\_Cdd\_00029]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRUpperLayerPduRef [ECUC\_Cdd\_00028]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

[Pdu](#page-198-1)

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

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

199 of 292

**Value**

**SWS Item** [ECUC\_Cdd\_00043]

**Container Name** CddPduRUpperLayerRxPdu

**Parent Container** [CddPduRUpperLayerRxPdu](#page-198-0)

**Type** EcucEnumerationParamDef

<span id="page-198-0"></span>TP

false

false

**Parent Container** [CddPduRUpperLayerRxPdu](#page-198-0)

false

false

**Parent Container** [CddPduRUpperLayerRxPdu](#page-198-0)

false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00023]

**Name** CddPduRUpperLayerHandleId [ECUC\_Cdd\_00045]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRUpperLayerPduRef [ECUC\_Cdd\_00044]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

<span id="page-198-1"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Container Name** CddPduRLowerLayerTxPdu

**Parent Container** [CddPduRLowerLayerTxPdu](#page-198-1)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRLowerLayerTxPdu](#page-198-1)

false

false

**Parent Container** [CddPduRLowerLayerTxPdu](#page-198-1)

false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00046]

**Container Name** CddPduRLowerLayerRxPdu

**Name** CddPduRLowerLayerHandleId [ECUC\_Cdd\_00025]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRLowerLayerPduRef [ECUC\_Cdd\_00024]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

— AUTOSAR CONFIDENTIAL —

<span id="page-199-0"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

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

200 of 292

**Value**

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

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

<span id="page-200-0"></span>**3.5.2 COM Interface modules**

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

201 of 292

**Value**

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Parent Container** [CddPduRLowerLayerRxPdu](#page-199-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddPduRLowerLayerRxPdu](#page-199-0)

false

false

**Parent Container** [CddPduRLowerLayerRxPdu](#page-199-0)

false

**Type** Reference to Pdu

**Name** CddPduRLowerLayerHandleId [ECUC\_Cdd\_00048]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddPduRLowerLayerPduRef [ECUC\_Cdd\_00047]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

A Complex Driver is not allowed to access the COM Stack modules FrDrv, CanDrv and LinDrv. For these modules there is no more than one user. Therefore the lower layer

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

of the COM Stack Bus Interface modules (FrIf, LinIf, CanIf) is not regarded in the CDD module. Upper layer Complex Drivers are allowed to access the interface of these modules. Equal to the PduRContribution the CddComIfUpperLayerContribution of the Complex Driver implies a reference to the global Pdu and the definition of

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

a HandleId. Figure [3.20](#page-195-0) shows the CDD contribution in the configuration model.

**Description** Parameters that are necessary for the configuration of a Complex

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

<span id="page-201-0"></span>Driver that serves as the UpperLayer of the Com Interface module.

0..\* This container specifies Rx PDUs that are exchanged

0..\* This container specifies Tx PDUs that are exchanged

between the CDD and the standardized BSW module.

<span id="page-201-1"></span>between the CDD and the standardized BSW module.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tence of the respective APIs in the *Cdd*.

**Configuration Parameters**

**Included Containers**

[Pdu](#page-202-0)

[Pdu](#page-201-1)

[CddComIfUpperLayerRx](#page-202-0)

[CddComIfUpperLayerTx](#page-201-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Scope / Dependency**

**Multiplicity**

**Value**

202 of 292

**Range** 0 .. 65535

**SWS Item** [ECUC\_Cdd\_00018]

**SWS Item** [ECUC\_Cdd\_00019]

**Container Name** CddComIfUpperLayerTxPdu

**Parent Container** [CddComIfUpperLayerTxPdu](#page-201-1)

false

false

**Name** CddComIfHandleId [ECUC\_Cdd\_00021]

**Description** ECU wide unique, symbolic handle for the Pdu.

**Container Name** CddComIfUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Name** CddComIfPduRef [ECUC\_Cdd\_00020]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Parent Container** [CddComIfUpperLayerTxPdu](#page-201-1)

<span id="page-202-0"></span>false

**Type** Reference to Pdu

**SWS Item** [ECUC\_Cdd\_00049]

**Container Name** CddComIfUpperLayerRxPdu

**Parent Container** [CddComIfUpperLayerRxPdu](#page-202-0)

false

false

**Parent Container** [CddComIfUpperLayerRxPdu](#page-202-0)

false

**Type** Reference to Pdu

**Name** CddComIfPduRef [ECUC\_Cdd\_00050]

**Name** CddComIfHandleId [ECUC\_Cdd\_00051]

**Description** ECU wide unique, symbolic handle for the Pdu.

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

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

203 of 292

**Range** 0 .. 65535

**Value**

CddComMLowerLayerChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CddComMLowerLayerChannelRef : EcucSymbolicNameReferenceDef

+reference

+destination

Driver that serves as the LowerLayer of the Communication Manager

<span id="page-203-2"></span>1..\* This container contains the network specific parameters.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-203-0"></span>**3.5.3 Communication Manager**

CddComStackContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item** [ECUC\_Cdd\_00030]

**SWS Item** [ECUC\_Cdd\_00031]

**Container Name** CddComMLowerLayerChannel

**Parent Container** [CddComMLowerLayerChannel](#page-203-2)

false

**Type** Symbolic name reference to ComMChannel

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Value**

204 of 292

**Included Containers**

[CddComMLowerLayer](#page-203-2)

[Channel](#page-203-2)

**Container Name** CddComMLowerLayerContribution

module.

**Container Name Multiplicity Scope / Dependency**

configuration.

Complex Drivers are allowed to access the Communication Manager on the upper layer. The contribution of the lower layer Complex Driver implies for each channel a reference to to the unique handle to identify one certain network handle in the ComM

> CddComMLowerLayerContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

**Figure 3.22: ComM lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex

**Description** This container contains the network specific parameters.

**Name** CddComMLowerLayerChannelRef [ECUC\_Cdd\_00032]

**Description** Unique handle to identify one certain network. Reference to one of the network handles configured for the ComM.

— AUTOSAR CONFIDENTIAL —

ComMChannel : EcucParamConfContainerDef

<span id="page-203-1"></span>lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

CddGenericNmLowerLayerChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CddGenericNmComMNetworkHandleRef : EcucSymbolicNameReferenceDef

+reference

<span id="page-204-0"></span>**3.5.4 Generic Network Management**

**SWS Item** [ECUC\_Cdd\_00033]

**SWS Item** [ECUC\_Cdd\_00034]

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Scope / Dependency**

**No Included Containers**

**Value**

205 of 292

**Included Containers**

[CddGenericNmLower](#page-204-2)

[LayerChannel](#page-204-2)

**Container Name** CddGenericNmLowerLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Container Name** CddGenericNmLowerLayerChannel

**Parent Container** [CddGenericNmLowerLayerChannel](#page-204-2)

false

**Description** NM Channel specific configuration parameters.

in ComMChannelId.

**Type** Symbolic name reference to ComMChannel

**Name** CddGenericNmComMNetworkHandleRef [ECUC\_Cdd\_00035]

— AUTOSAR CONFIDENTIAL —

**Description** This reference points to the unique channel defined by the

CddComStackContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

tion a reference to the respective NM channel handle.

Complex Drivers are allowed to access the GenericNm module on the upper layer. The contribution of the lower layer Complex Driver implies in each NmChannel configura-

> CddGenericNmLowerLayerContribution : EcucParamConfContainerDef

+subContainer +subContainer

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

**Figure 3.23: GenericNm lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex

<span id="page-204-1"></span>+destination

Driver that serves as the LowerLayer of the Generic NM module.

<span id="page-204-2"></span>1..\* NM Channel specific configuration parameters.

ComMChannel and provides access to the unique channel index value

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

lowerMultiplicity = 0 upperMultiplicity = 1

Complex Drivers are allowed to access the SoAd module on the upper layer. The Pdus that are exchanged between the CDD and the SoAd shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a

> CddSoAdUpperLayerPduRef : EcucReferenceDef

+reference +destination

CddSoAdUpperLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

IF : EcucEnumerationLiteralDef

TP : EcucEnumerationLiteralDef

+literal

<span id="page-205-2"></span>+parameter

<span id="page-205-1"></span>**Figure 3.24: SoAd contribution**

**Description** Parameters that are necessary for the configuration of a Complex

— AUTOSAR CONFIDENTIAL —

Driver that serves as the UpperLayer of the SoAd module.

0..\* This container specifies Rx PDUs that are exchanged

between the CDD and the standardized BSW module.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+literal

+parameter

CddSoAdUpperLayerHandleId : EcucIntegerParamDef symbolicNameValue = true lowerMultiplicity = 1 upperMultiplicity = 1 min = 0 max = 65535

CddSoAdUpperLayerPduRef : EcucReferenceDef

+destination +reference

HandleId. Figure [3.24](#page-205-2) shows the CDD contribution in the configuration model.

CddSoAdUpperLayerTxPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerRxPdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter

+subContainer

**SWS Item** [ECUC\_Cdd\_00060]

**Configuration Parameters**

**Included Containers**

[Pdu](#page-207-0)

206 of 292

[CddSoAdUpperLayerRx](#page-207-0)

**Container Name** CddSoAdUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

+subContainer

CddPduRApiType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-205-0"></span>**3.5.5 Socket Adaptor**

CddSoAdUpperLayerContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddComStackContribution : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP Release 4.3.1

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

0..\* This container specifies Tx PDUs that are exchanged

<span id="page-206-0"></span>between the CDD and the standardized BSW module.

[CddSoAdUpperLayerTx](#page-206-0)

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

**Scope / Dependency**

**Multiplicity** 1

**Multiplicity**

**Value**

**Value**

207 of 292

**Value**

**SWS Item** [ECUC\_Cdd\_00061]

**Container Name** CddSoAdUpperLayerTxPdu

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-206-0)

**Type** EcucEnumerationParamDef

TP

false

false

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-206-0)

false

false

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-206-0)

false

**Type** Reference to Pdu

**Name** CddSoAdUpperLayerHandleId [ECUC\_Cdd\_00064]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddSoAdUpperLayerPduRef [ECUC\_Cdd\_00063]

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

[Pdu](#page-206-0)

**No Included Containers**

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

208 of 292

**Value**

**SWS Item** [ECUC\_Cdd\_00062]

**Container Name** CddSoAdUpperLayerRxPdu

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-207-0)

**Type** EcucEnumerationParamDef

<span id="page-207-0"></span>TP

false

false

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-207-0)

false

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-207-0)

false

**Type** Reference to Pdu

**Name** CddSoAdUpperLayerHandleId [ECUC\_Cdd\_00066]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Description** ECU wide unique, symbolic handle for the Pdu.

**Name** CddSoAdUpperLayerPduRef [ECUC\_Cdd\_00065]

**Name** CddPduRApiType [ECUC\_Cdd\_00052]

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

The J1939Rm provides a CDD interface with several callout functions. To be able to generate a header file for a CDD that can in turn be included in J1939Rm to make the

callout prototypes available a J1939Rm CDD contribution is available.

**Name** CddJ1939RmAckIndication [ECUC\_Cdd\_00081]

**Name** CddJ1939RmRequestIndication [ECUC\_Cdd\_00080]

**Description** Defines whether the <User>\_RequestIndication callback function is

**Name** CddJ1939RmRequestTimeoutIndication [ECUC\_Cdd\_00082]

function is implemented.

**Description** Defines whether the <User>\_RequestTimeoutIndication callback

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-208-1"></span>implemented.

implemented.

**Description** Defines whether the <User>\_AckIndication callback function is

**SWS Item** [ECUC\_Cdd\_00079] **Container Name** CddJ1939RmContribution

**Description** Contribution of J1939Rm module

**Parent Container** [CddJ1939RmContribution](#page-208-1)

**Type** EcucBooleanParamDef

**Parent Container** [CddJ1939RmContribution](#page-208-1)

**Type** EcucBooleanParamDef

**Parent Container** [CddJ1939RmContribution](#page-208-1)

**Type** EcucBooleanParamDef

false

false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

false

<span id="page-208-0"></span>**3.5.6 J1939Rm**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**No Included Containers**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

209 of 292

**Value**

**Value**

<span id="page-209-0"></span>**3.5.7 Global Time Synchronization**

Cdd :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

CddGlobalTimeTxPeriod : EcucFloatParamDef

+parameter

**SWS Item** [ECUC\_Cdd\_00068]

**Configuration Parameters**

210 of 292

**Container Name** CddGlobalTimeContribution

**Description** Contribution of Global Time modules.

min = 0.0

Complex Drivers, which implement Timebase Providers for Global Time Synchroniza-

CddGlobalTimeContribution :EcucParamConfContainerDef

CddGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CddGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > CddGlobalTimeSlavePdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeSlavePduRef : EcucReferenceDef

+reference

+subContainer

<span id="page-209-1"></span>CddComIfUpperLayerRxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+destination

tion, are allowed to access the StbM to manage the synchronized time-bases.

Figure [3.25](#page-209-2) shows the CDD contribution in the configuration model.

+container

lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeMaster : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

+subContainer

CddGlobalTimeMasterPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeMasterPduRef : EcucReferenceDef

<span id="page-209-2"></span>CddComIfUpperLayerTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 3.25: Global time contribution**

— AUTOSAR CONFIDENTIAL —

+destination

+reference

+subContainer

AUTOSAR CP Release 4.3.1

CddSynSynchronizedTimeBaseRef : EcucSymbolicNameReferenceDef

> CddGlobalTimeDomainId : EcucIntegerParamDef

min = 0 max = 31

+destination

+parameter

+reference

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

domain. The CddGlobalTimeContribution can

CddGlobalTimeContribution can administrate several global time domains at the same time that in itself form a hierarchy of domains and

administrate several global time domains at the same time that in itself form a hierarchy of domains and

time domain is required to have exactly one global time master. This master may or may not exist on the

<span id="page-210-1"></span>domain is required to have at least one time slave. The configured ECU may or may not represent a time slave.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Included Containers**

**Default Value Post-Build Variant**

**Value**

**Value**

211 of 292

**Range** 0 .. 31

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00072] **Container Name** CddGlobalTimeMaster

**Container Name Multiplicity Scope / Dependency**

sub-domains.

**Name** CddGlobalTimeDomainId [ECUC\_Cdd\_00071]

**Name** CddSynSynchronizedTimeBaseRef [ECUC\_Cdd\_00070]

**Description** Mandatory reference to the required synchronized time-base.

[CddGlobalTimeMaster](#page-210-1) 0..1 Configuration of the global time master. Each global

configured ECU. [CddGlobalTimeSlave](#page-211-0) 0..1 Configuration of a global time slave. Each global time

— AUTOSAR CONFIDENTIAL —

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**SWS Item** [ECUC\_Cdd\_00069] **Container Name** CddGlobalTimeDomain

**Parent Container** [CddGlobalTimeDomain](#page-210-0) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**Parent Container** [CddGlobalTimeDomain](#page-210-0)

false

false

**Container Name Multiplicity Scope / Dependency**

[CddGlobalTimeDomain](#page-210-0) 1..\* This represents the existence of a CDD global time

**Description** This represents the existence of a CDD global time domain. The

<span id="page-210-0"></span>sub-domains.

**Description** Configuration of the global time master. Each global time domain is

may not exist on the configured ECU.

**Description** This represents configuration of the TX period. Unit: seconds

**Description** Configuration of a global time slave. Each global time domain is

[CddGlobalTimeSlavePdu](#page-212-0) 0..1 This container encloses the configuration of the PDU

— AUTOSAR CONFIDENTIAL —

may not represent a time slave.

**Name** CddGlobalTimeTxPeriod [ECUC\_Cdd\_00074]

**Parent Container** [CddGlobalTimeMaster](#page-210-1)

**Type** EcucFloatParamDef

**SWS Item** [ECUC\_Cdd\_00073] **Container Name** CddGlobalTimeSlave

**SWS Item** [ECUC\_Cdd\_00075] **Container Name** CddGlobalTimeMasterPdu

false

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Included Containers**

[CddGlobalTimeMaster](#page-211-1)

**Configuration Parameters**

**Included Containers**

212 of 292

**Value**

[Pdu](#page-211-1)

**Range** [0 .. INF]

**Scope / Dependency** scope: local

required to have exactly one global time master. This master may or

0..1 This container encloses the configuration of the PDU

Please note that the configuration of

required to have at least one time slave. The configured ECU may or

Please note that the configuration of

<span id="page-211-1"></span>carrying timeSync information.

<span id="page-211-0"></span>carrying timeSync information.

that is supposed to contain the global time information.

CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are using Pdus for

that is supposed to contain the global time information.

CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are using Pdus for

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

**Name** CddGlobalTimeMasterPduRef [ECUC\_Cdd\_00076]

sender of this Pdu.

**Type** Reference to CddComIfUpperLayerTxPdu

false

**Parent Container** [CddGlobalTimeMasterPdu](#page-211-1)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Cdd\_00077] **Container Name** CddGlobalTimeSlavePdu

**Parent Container** [CddGlobalTimeSlavePdu](#page-212-0)

**Post-Build Variant**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**No Included Containers**

**Value**

213 of 292

**Value**

Please note that the configuration of CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are using

time information. The global time master of a global time domain is the

<span id="page-212-0"></span>Please note that the configuration of CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are using

time information. All the time slaves are supposed to receive the Pdu.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-213-0"></span>**3.6 EcuM configuration to initialize post-build capable BSW Mod-**

The EcuMDriverInitItem contains EcuMModuleRef references to configurations [\(](#page-110-0) [EcucModuleConfigurationValues](#page-110-0)) of module instances which shall be initialized

[EcucModuleConfigurationValues](#page-110-0) may contain [VariationPoint](#page-288-0)s. In order to initialize a post-build capable BSW module the reference in the [VariationPoint](#page-288-0) to the [PostBuildVariantCriterion](#page-283-1) with the right [PostBuildVariantCriteri-](#page-283-2)

Which [PredefinedVariant](#page-284-1)s exist is defined by [EcucPostBuildVariants](#page-168-1) as de-

<span id="page-213-1"></span>**3.7 Optional reporting of Production Errors and Extended Produc-**

The reporting of Production errors from any BSW Module to the Dem is configurable (see figure [2.16](#page-83-0) for an example). The respective [EcucSymbolicNameRef](#page-82-0)[erenceDef](#page-82-0)s from the reporting module to the DemEventParameter are optional.

<span id="page-213-4"></span>**[TPS\_ECUC\_02143] Optional configuration of Production Error and Extended Production Error reporting** d The configuration of Production Error and Extended Production Error reporting is optional for the reporting BSW module. Due to further functional requirements in the reporting BSW Module it may still be required to detect the Production Error or Extended Production Error and behave accordingly, even when

Another possibility is to configure and report the Production Error or Extended Production Error to the Dem and then filter inside the Dem configuration the behavior for this

Typically the time related parameters in AUTOSAR are given as float values. Nevertheless for some parameters the unit [ticks] is required. The advantage of having ticks in the ECU configuration is that the final value is already known before the code generator is called. Otherwise it depends on the implementer of the code generator what

**[TPS\_ECUC\_08010] Ticks in the Ecuc Parameter Value description** d An error shall be generated if the generated number of ticks with the current main cycle does not

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-213-2"></span>**3.8 Converting time parameters of main functions to ticks**

**ules**

scribed in section [3.3.3.](#page-168-0)

**tion Errors**

<span id="page-213-3"></span>final value is calculated.

214 of 292

match the desired timing. c*()*

[onValue](#page-283-2) shall be used (see section [2.4.7\)](#page-143-0).

the reporting to the Dem is not configured. c*()*

DemEventParameter such that it will not have an effect.

by EcuM.

McuMode :EcucIntegerParamDef symbolicNameValue = true

McuClockReferencePoint : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

McuClockSettingId : EcucIntegerParamDef symbolicNameValue = true

McuClockReferencePointFrequency : EcucFloatParamDef

min = 0 max = INF

+parameter

McuRamDefaultValue : EcucIntegerParamDef

McuRamSectionSize : EcucIntegerParamDef

McuRamSectionWriteSize : EcucIntegerParamDef

McuRamSectionBaseAddress : EcucIntegerParamDef

min = 0 max = 4294967295

min = 0 max = 4294967295 defaultValue = 8

<span id="page-214-1"></span>Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

min = 0 max = 4294967295

min = 0 max = 255

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 255

<span id="page-214-0"></span>**3.9 Clock Tree Configuration**

erties independent of the hardware.

Hz) is provided.

know the actual hardware specific parameters.

McuModuleConfiguration : EcucParamConfContainerDef

**SWS Item** [ECUC\_Mcu\_00174]

215 of 292

Mcu :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

+container

In the standardized ECU Configuration Parameter Definition only HW independent parameters can be specified. Since the clock tree is highly HW dependent the MCU clock reference point has been introduced which allows an abstract description of clock prop-

Thus the details of the clock tree configuration must be hardware/vendor specific additions to the MCU Driver Configuration added by the implementor of the MCU Driver. This means, that other drivers (possibly vendor specific), such as CAN Driver, need a mechanism to derive the correct settings for their timing registers, since they do not

The MCU module defines a container [McuClockReferencePoint](#page-214-1) (multiplicity 1..\*). In this container a parameter McuClockReferencePointFrequency (type float, in

> McuRamSectorSettingConf : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 3.26: MCU Setting**

— AUTOSAR CONFIDENTIAL —

McuModeSettingConf : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

McuClockSettingConfig : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Container Name** McuClockReferencePoint

**Parent Container** [McuClockReferencePoint](#page-214-1)

true

**Type** EcucFloatParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

216 of 292

**Range** [0 .. INF]

**Scope / Dependency** scope: ECU

further by setting local prescalers and dividers.

that can be connected physically to that peripheral.

**Description** This container defines a reference point in the Mcu Clock tree. It

**Name** McuClockReferencePointFrequency [ECUC\_Mcu\_00175]

**Link time** –

The ECU integrator and/or MCU configuration/generation tool need to derive from those required output frequencies - together with other parameters such as input clock frequency - how its internal settings for prescalers, muxes, etc. need to be configured.

The users of clock frequencies (e.g. CanDrv, LinDrv, PWM) define in their configuration a reference to the container [McuClockReferencePoint](#page-214-1) that allows them to select which input clock they choose. In that container the modules generator will find the frequency to use as input frequency (value of parameter McuClockReference-PointFrequency). The users of clock frequencies might need to adjust the clock

The configuration editor for the peripheral module (i.e. CanDrv configuration editor) can support the integrator by only allowing a selection of those clock reference points

The design guideline is that all settings until the MCU clock reference point are under the responsibility of the MCU Driver (see figure [3.27\)](#page-216-0). Further adjustments on the clock

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

frequency are under the responsibility of the specific user peripheral's driver.

**Description** This is the frequency for the specific instance of the

defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only

one frequency is used), there is one frequency to be defined.

McuClockReferencePoint container. It shall be given in Hz.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-216-0"></span>**Figure 3.27: Clocktree example**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

217 of 292

BSW Module Vendor-Specific Configuration Parameter Definition

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Basic Software Module Developer

«output» <sup>1</sup>

0..1

«performs»

<span id="page-217-0"></span>**4 Rules to follow in different configuration activities**

chapter 3.6.1.3).

218 of 292

**ized module definitions**

breviated StMD in this chapter) is depicted in figure [4.1.](#page-217-2)

Basic Software Designer

1 «input»

specific containers and references (marked with red color).

<span id="page-217-2"></span>AUTOSAR Standardized ECU Configuration Parameter Definition

This chapter defines rules relevant for the relation between standardized module definitions and vendor specific module definitions, rules for building the base ECU configuration Value description and rules for configuration editors. The generation of the base ECU configuration Value description as a part of the ECU configuration process is explained in the AUTOSAR Methodology ( [\[1\]](#page-12-0), chapter 2.7.3 and

<span id="page-217-1"></span>**4.1 Deriving vendor specific module definitions from standard-**

The basic relationship between the Vendor Specific Module Definition (abbreviated with VSMD in this chapter) and Standardized Module Definition (ab-

> Define Vendor Specific Module Definition

**Figure 4.1: Generating Vendor Specific Module Definitions (per module)**

Please note that also a pure VSMD which has no counterpart in the StMD is allowed to exist. Vendor specific parameters/containers/references with no relationship to StMD may also be available in a VSMD. Figure [4.2](#page-218-0) shows an example with pure vendor

— AUTOSAR CONFIDENTIAL —

0..1

«performs»

CanIfDriverRef

CanIfTrcvRef

DEST-REF (1)

pure vendor specific reference

pure vendor specific reference definition

DEST-REF (2)

CanGeneral

CanDrvTrcvChannel

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

pure vendor specific container

<span id="page-218-0"></span>**- AUTOSAR Confidential -**

<span id="page-218-1"></span>In example [4.1](#page-218-1) the StMD of the two modules of figure [4.2](#page-218-0) is defined.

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

219 of 292

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-219-0"></span>specific container CanDrvTrcvContainer has been introduced.

In Example [4.2](#page-219-0) the VSMD of a CanDrv implementation is shown. Here a vendor

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/CanDrv/CanGeneral**</DESTINATION-REF>**

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ VendorY/CanDrv/CanDrvTrcvChannel**</DESTINATION-REF>**

In Example [4.3](#page-219-1) the VSMD of a CanIf implementation is shown. The implicitly refined reference CanIfDriverRef still has the DESTINATION-REF in the VSMD pointing to

Additionally the pure vendor specific reference CanIfTrcvRef has been introduced which points to the vendor specific container CanDrvTrcvContainer using the

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-219-1"></span>DESTINATION-REF with a fully qualified vendor specific short-name path.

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

220 of 292

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

*[\(RS\\_ECUC\\_00086\)](#page-20-15)*

[figVariant](#page-33-4) in the StMD. c*()*

begins with "/VendorY/Can". c*()*

221 of 292

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**CanDrv**</SHORT-NAME>**

CanDrv**</REFINED-MODULE-DEF-REF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

<span id="page-220-0"></span>conforms to its AUTOSAR specification. c*[\(SRS\\_BSW\\_00167\)](#page-20-16)*

**<SHORT-NAME>**CanTrcvChannel**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

<span id="page-220-2"></span>**[TPS\_ECUC\_06038] Rules to validate a BSW module implementation** d The following rules shall be checked by tools that validate whether a SW module implementation

• **[TPS\_ECUC\_01001] [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) of modules in the VSMD** d The [lowerMultiplicity](#page-47-1) of the module in the VSMD must be equal or bigger to what is defined in the StMD. The [upperMulti](#page-47-0)[plicity](#page-47-0) of that module must be equal or less to what is defined in the StMD. StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult. c

<span id="page-220-1"></span>• **[TPS\_ECUC\_06001] [shortName](#page-285-0) of a VSMD module** d The [shortName](#page-285-0) of a VSMD module shall be the same as the [shortName](#page-285-0) of the StMD. c

<span id="page-220-3"></span>• **[TPS\_ECUC\_06049] Restriction of [supportedConfigVariant](#page-33-4)s in the VSMD** d The supported [EcucModuleDef](#page-33-0).[supportedConfigVariant](#page-33-4) shall be restricted in the VSMD to the actually supported configuration variants of this implementation. This can be a subset of the [EcucModuleDef](#page-33-0).[supportedCon-](#page-33-4)

• **[TPS\_ECUC\_06003] Package structure of the VSMD** d The package structure of the VSMD has to be different than "/AUTOSAR/EcucDefs/" so that it is possible to distinguish the standardized from the vendor specific module definitions. Example [4.4](#page-221-0) shows the difference between the VSMD and StMD. The package structure of the vendor specific CanIf module definition begins with "/VendorX/- CanIf" and the package structure of the vendor specific CanDrv module definition

<span id="page-220-4"></span>• **[TPS\_ECUC\_06015] DESTINATION-REF in the VSMD** d The DESTINATION-REF in the VSMD shall point to the standardized AUTOSAR short-name path (e.g. /AUTOSAR/EcucDefs/Can/CanController) if the reference definition has an STMD counterpart. In this case the vendor specific short-name path (e.g. /Ven-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

dorX/Can) shall not be used. Example [4.4](#page-221-0) shows a DESTINATION-REF from the CanIf module provided from VendorX to the CanDrv module provided by VendorY. The DESTINATION-REF content is not changed from "/AUTOSAR/EcucDefs/..."

<span id="page-221-1"></span>• **[TPS\_ECUC\_06046] Vendor specific reference definition with no counterpart in the STMD** d A pure vendor specific reference definition (which has no

In either case it is possible to use the fully qualified vendor specific short-name path for the DESTINATION-REF. Only for the first option (reference to standardized container) it is alternatively possible to use the standardized AUTOSAR

**–** to a standardized container (has a counterpart in the STMD) or

in the VSMD. c*()*

short-name path. c*()*

<span id="page-221-0"></span>**Example 4.4**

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

222 of 292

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

223 of 292

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

CanDrv VendorY XML:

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

For all [EcucContainerDef](#page-37-0)s and [EcucParameterDef](#page-59-0)s and [EcucAbstractRef-](#page-74-2)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[erenceDef](#page-74-2)s defined within the [EcucModuleDef](#page-33-0) in the StMD, it holds:

CanIf VendorX XML:

**<AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-223-0"></span>• **[TPS\_ECUC\_06007] Elements defined in the StMD shall be present in the VSMD** d Elements defined in the StMD shall be present in the VSMD and shall not be omitted, even if the [upperMultiplicity](#page-47-0) of an element in the VSMD is set to 0. c*[\(RS\\_ECUC\\_00002,](#page-19-15) [SRS\\_BSW\\_00171,](#page-20-4) [RS\\_ECUC\\_00055,](#page-19-7)*

<span id="page-223-1"></span>• **[TPS\_ECUC\_06008] [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) of elements in the VSMD** d The [lowerMultiplicity](#page-47-1) of an element in the VSMD shall be bigger or equal and the [upperMultiplicity](#page-47-0) shall be equal or less

StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult. c*()*

<span id="page-223-2"></span>**[TPS\_ECUC\_08005] The value of the [EcucContainerDef](#page-37-0).[multiplicity-](#page-37-3)[ConfigClass](#page-37-3) attribute in the VSMD in case it is not defined in the StMD** d If the [multiplicityConfigClass](#page-37-3) attribute of an [EcucContainerDef](#page-37-0) is not defined in the StMD, it shall be defined in the VSMD for all [EcucContain](#page-37-0)[erDef](#page-37-0)s that have [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1).

<span id="page-223-3"></span>• **[TPS\_ECUC\_08006] The value of the [EcucContainerDef](#page-37-0).[multiplicity-](#page-37-3)[ConfigClass](#page-37-3) attribute in the VSMD in case it is defined in the StMD** d If the [multiplicityConfigClass](#page-37-3) attribute of an [EcucContainerDef](#page-37-0) is defined in the StMD and its [upperMultiplicity](#page-47-0) is greater than [lowerMulti](#page-47-1)[plicity](#page-47-1), [multiplicityConfigClass](#page-37-3).[configClass](#page-52-0) for each [multiplic](#page-37-3)[ityConfigClass](#page-37-3).[configVariant](#page-52-1) in the VSMD shall be the same or higher (where [PreCompile](#page-54-1) is considered to be the lowest and [PostBuild](#page-54-3) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-33-4) of the corresponding [EcucModuleDef](#page-33-0). c

<span id="page-223-4"></span>• **[TPS\_ECUC\_08036] The value of the [EcucParameterDef](#page-59-0).[valueCon](#page-50-0)[figClass](#page-50-0) and the [EcucAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-50-0) attributes in the VSMD in case they are not defined in the StMD** d If the [value-](#page-50-0)[ConfigClass](#page-50-0) attribute for an [EcucParameterDef](#page-59-0) or an [EcucAbstractRe](#page-74-2)[ferenceDef](#page-74-2) is not defined in the StMD, it shall be defined in the VSMD for all

<span id="page-223-5"></span>• **[TPS\_ECUC\_08037] The value of the [EcucParameterDef](#page-59-0).[multiplicity-](#page-49-3)[ConfigClass](#page-49-3) and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityCon](#page-49-3)[figClass](#page-49-3) attributes in the VSMD in case they are not defined in the StMD** d If the [multiplicityConfigClass](#page-49-3) attribute for an [EcucParameterDef](#page-59-0) or an [EcucAbstractReferenceDef](#page-74-2) is not defined in the StMD, it shall be defined in the VSMD for all [EcucParameterDef](#page-59-0)s and [EcucAbstractReferenceDef](#page-74-2)s.

<span id="page-223-6"></span>• **[TPS\_ECUC\_08038] The value of the [EcucParameterDef](#page-59-0).[valueCon](#page-50-0)[figClass](#page-50-0) and the [EcucAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-50-0) attributes in the VSMD in case they are defined in the StMD** d If the [valueCon-](#page-50-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[EcucParameterDef](#page-59-0)s and [EcucAbstractReferenceDef](#page-74-2)s. c*()*

This includes vendor specific [EcucContainerDef](#page-37-0)s. c*()*

*[RS\\_ECUC\\_00070\)](#page-19-8)*

than in the StMD:

*()*

c*()*

224 of 292

[figClass](#page-50-0) attribute for an [EcucParameterDef](#page-59-0) or an [EcucAbstractRefer](#page-74-2)[enceDef](#page-74-2) is defined in the StMD, [valueConfigClass](#page-50-0).[configClass](#page-52-0) for each [valueConfigClass](#page-50-0).[configVariant](#page-52-1) in the VSMD shall be the same or higher (where [PreCompile](#page-54-1) is considered to be the lowest and [PostBuild](#page-54-3) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-33-4) of the corresponding [EcucModuleDef](#page-33-0). c

<span id="page-224-2"></span>• **[TPS\_ECUC\_08039] The value of the [EcucParameterDef](#page-59-0).[multiplicity-](#page-49-3)[ConfigClass](#page-49-3) and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityCon](#page-49-3)[figClass](#page-49-3) attributes in the VSMD in case they are defined in the StMD** d If the [multiplicityConfigClass](#page-49-3) attribute for an [EcucParameterDef](#page-59-0) or an [Ecu](#page-74-2)[cAbstractReferenceDef](#page-74-2) is defined in the StMD, [multiplicityConfig-](#page-49-3)[Class](#page-49-3).[configClass](#page-52-0) for each [multiplicityConfigClass](#page-49-3).[configVari](#page-52-1)[ant](#page-52-1) in the VSMD shall be the same or higher (where [PreCompile](#page-54-1) is considered to be the lowest and [PostBuild](#page-54-3) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVari-](#page-33-4)

<span id="page-224-0"></span>• **[TPS\_ECUC\_08021] The value of the [EcucModuleDef](#page-33-0).[postBuildVari](#page-33-2)[antSupport](#page-33-2) attribute in the VSMD in case it is not defined in the StMD** d If the [postBuildVariantSupport](#page-33-2) attribute for an [EcucModuleDef](#page-33-0) is not defined in the StMD, the corresponding VSMD can set it to either false or true. c

<span id="page-224-3"></span>• **[TPS\_ECUC\_08041] The value of the [EcucModuleDef](#page-33-0).[postBuildVari](#page-33-2)[antSupport](#page-33-2) attribute in the VSMD in case it set to false in the StMD** d If the [postBuildVariantSupport](#page-33-2) attribute for an [EcucModuleDef](#page-33-0) is set to

This means that if the value of the [postBuildVariantSupport](#page-33-2) attribute for one BSW module is set to false in the StMD, this BSW module does not support

<span id="page-224-4"></span>• **[TPS\_ECUC\_08042] The value of the [EcucModuleDef](#page-33-0).[postBuildVari](#page-33-2)[antSupport](#page-33-2) attribute in the VSMD in case it is set to true in the StMD** d If the [postBuildVariantSupport](#page-33-2) attribute for an [EcucModuleDef](#page-33-0) is set to

This means that if the value of the [postBuildVariantSupport](#page-33-2) attribute for one BSW module is set to true in the StMD, this BSW module supports variation

<span id="page-224-1"></span>• **[TPS\_ECUC\_08025] The value of the [EcucContainerDef](#page-37-0).[postBuildVari](#page-37-1)[antMultiplicity](#page-37-1) attribute in the VSMD in case it is not defined in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-37-1) attribute of an [EcucContain](#page-37-0)[erDef](#page-37-0) in this [EcucModuleDef](#page-33-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucContainerDef](#page-37-0)s that have [upperMultiplicity](#page-47-0)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

true, the corresponding VSMD can set it to either false or true. c*()*

points bound at post-build time which may or may not be used.

false, the corresponding VSMD shall also set it to false. c*()*

[ant](#page-33-4) of the corresponding [EcucModuleDef](#page-33-0). c*()*

variation points bound at post-build time.

*()*

*()*

225 of 292

greater than [lowerMultiplicity](#page-47-1). This includes vendor specific [EcucCon-](#page-37-0)

<span id="page-225-0"></span>• **[TPS\_ECUC\_08026] The value of the [EcucContainerDef](#page-37-0).[postBuildVari](#page-37-1)[antMultiplicity](#page-37-1) attribute in the VSMD in case it is set to false in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-37-1) attribute of an [EcucContain](#page-37-0)[erDef](#page-37-0) in this [EcucModuleDef](#page-33-0) in the StMD is set to false, the corresponding

VSMD may set it to either false or true (if [\[constr\\_5506\]](#page-39-3) is fulfilled). c*()*

<span id="page-225-1"></span>• **[TPS\_ECUC\_08027] The value of the [EcucContainerDef](#page-37-0).[postBuildVari](#page-37-1)[antMultiplicity](#page-37-1) in the VSMD in case it is set to true in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-37-1) attribute of an [EcucContainerDef](#page-37-0) in this [EcucModuleDef](#page-33-0) in the StMD is set to true, the corresponding VSMD shall

<span id="page-225-2"></span>• **[TPS\_ECUC\_08028] The value of the [EcucParameterDef](#page-59-0).[postBuildVari](#page-49-0)[antMultiplicity](#page-49-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-49-0)[VariantMultiplicity](#page-49-0) attributes in the VSMD in case they are not defined in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-49-0) for an [EcucParam](#page-59-0)[eterDef](#page-59-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-59-0)s and [EcucAbstractReferenceDef](#page-74-2)s that have [upperMultiplicity](#page-47-0) greater than [lowerMultiplicity](#page-47-1). This includes vendor specific [EcucParameter-](#page-59-0)

<span id="page-225-3"></span>• **[TPS\_ECUC\_08029] The value of the [EcucParameterDef](#page-59-0).[postBuild-](#page-49-2)[VariantValue](#page-49-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-49-2)[antValue](#page-49-2) attributes in the VSMD in case they are not defined in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantValue](#page-49-2) for an [EcucParameterDef](#page-59-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-59-0)s and [EcucAbstractRefer](#page-74-2)[enceDef](#page-74-2)s. This includes vendor specific [EcucParameterDef](#page-59-0)s and [EcucAb-](#page-74-2)

<span id="page-225-4"></span>• **[TPS\_ECUC\_08030] The value of the [EcucParameterDef](#page-59-0).[postBuild-](#page-49-2)[VariantValue](#page-49-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-49-2)[antValue](#page-49-2) attributes in the VSMD in case they are set to false in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantValue](#page-49-2) for an [EcucParameterDef](#page-59-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD is set to false, the cor-

<span id="page-225-5"></span>• **[TPS\_ECUC\_08031] The value of the [EcucParameterDef](#page-59-0).[postBuildVari](#page-49-0)[antMultiplicity](#page-49-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-49-0)[VariantMultiplicity](#page-49-0) attributes in the VSMD in case they are set to**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

responding VSMD may set it to either false or true. c*()*

[tainerDef](#page-37-0)s. c*()*

also set it to true. c*()*

[Def](#page-59-0)s and [EcucAbstractReferenceDef](#page-74-2)s. c*()*

[stractReferenceDef](#page-74-2)s. c*()*

226 of 292

**false in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-49-0) for an [EcucParam](#page-59-0)[eterDef](#page-59-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD is set to false, the corresponding VSMD may set it to either false or

<span id="page-226-1"></span>• **[TPS\_ECUC\_08032] The value of the [EcucParameterDef](#page-59-0).[postBuild-](#page-49-2)[VariantValue](#page-49-2) and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVari](#page-49-2)[antValue](#page-49-2) attributes in the VSMD in case they are set to true in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantValue](#page-49-2) for an [EcucParameterDef](#page-59-0) or an [EcucAbstrac](#page-74-2)[tReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD is set to true, the corre-

<span id="page-226-2"></span>• **[TPS\_ECUC\_08033] The value of the [EcucParameterDef](#page-59-0).[postBuildVari](#page-49-0)[antMultiplicity](#page-49-0) and the [EcucAbstractReferenceDef](#page-74-2).[postBuild-](#page-49-0)[VariantMultiplicity](#page-49-0) attributes in the VSMD in case they are set to true in the StMD** d If the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) is set to true and the [postBuildVariantMultiplicity](#page-49-0) for an [EcucParameter-](#page-59-0)[Def](#page-59-0) or an [EcucAbstractReferenceDef](#page-74-2) in this [EcucModuleDef](#page-33-0) in the StMD

• **[TPS\_ECUC\_01034] ShortName of elements in the VSMD that are taken over from the StMD** d Elements taken over from the StMD to the VSMD shall use exactly the same [shortName](#page-285-0), since the short name identifies the element. This

• **[TPS\_ECUC\_01035] UUID of elements in the VSMD that are taken over from the StMD** d Elements taken over from the StMD to the VSMD must have unique [uuid](#page-276-1) in each Value description. Thus a new [uuid](#page-276-1) might be generated when

• **[TPS\_ECUC\_01005] Origin attribute of parameters in the VSMD that are taken over from the StMD** d The [origin](#page-49-5) attribute must not be changed for any parameter taken over from the StMD, even when attributes of the parameter

• **[TPS\_ECUC\_01006] DefaultValues of parameters in the VSMD** d The de-

• **[TPS\_ECUC\_01007] min, max values of parameters in the VSMD** d The min values specified in the VSMD must be bigger or equal, the max value must be

c*()* StMD minValue ≤ VSMD minValue ≤ VSMD maxValue ≤ StMD maxValue.

<span id="page-226-0"></span>• **[TPS\_ECUC\_06045] min, max values of parameters in the VSMD in case that the min or max value in the StMD is set to infinite** d If the min value equals *-inf* or the max value equals *inf* in the StMD the min/max values in the VSMD shall be replaced with the actually supported min/max values for this implementation.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

faultValue attribute may be changed (or added, if missing). c*()*

less or equal than the corresponding value specified in the StMD:

is set to true, the corresponding VSMD shall also set it to true. c*()*

holds for container definitions and individual parameters. c*()*

sponding VSMD shall also set it to true. c*()*

taking over an element. c*()*

are modified in the VSMD. c*()*

c*()*

227 of 292

true. c*()*

• **[TPS\_ECUC\_01009] Calculation of derived parameters in the StMD may change in the VSMD** d For derived parameters defined in the StMD, the values of the [calculationFormula](#page-91-3) and calculationLanguage may change

<span id="page-227-0"></span>• **[TPS\_ECUC\_01011] Vendor specific [choice](#page-42-2)s in [EcucChoiceContain](#page-42-1)[erDef](#page-42-1)s** d Additional vendor specific [choice](#page-42-2)s (i.e. aggregated [EcucParam-](#page-40-1)[ConfContainerDef](#page-40-1)s) may be added to [EcucChoiceContainerDef](#page-42-1)s in the

<span id="page-227-1"></span>• **[TPS\_ECUC\_01013] Vendor specific [destination](#page-76-3)s in [EcucChoiceRefer](#page-76-1)[enceDef](#page-76-1)s** d Additional vendor specific references may be added for [Ecuc-](#page-76-1)

<span id="page-227-2"></span>• **[TPS\_ECUC\_01014] Addition of vendor specific parameter definitions, container definitions and references** d Additional vendor specific parameter definitions, container definitions and references shall be added to the VSMD according

<span id="page-227-3"></span>• **[TPS\_ECUC\_01015] Origin attribute in vendor specific elements** d The [ori](#page-49-5)[gin](#page-49-5) attribute of vendor specific additional elements shall contain the name of the

• **[TPS\_ECUC\_02084] Addition of vendor specific [EcucEnumerationLiter](#page-70-1)[alDef](#page-70-1)s to an [EcucEnumerationParamDef](#page-69-2) from the StMD** d For an [Ecu](#page-69-2)[cEnumerationParamDef](#page-69-2) from the StMD there can be additional [EcucEnu](#page-70-1)[merationLiteralDef](#page-70-1)s added in the VSMD if the [scope](#page-47-5) of the [EcucEnumer-](#page-69-2)

<span id="page-227-4"></span>• **[TPS\_ECUC\_05002] Creation of VSMD from the StMD** d Induce VSMD into the StMD in a simplified manner, so that the configuration can be carried out without

<span id="page-227-5"></span>• **[TPS\_ECUC\_05003] [desc](#page-275-1) field of parameters in VSMD** d The [desc](#page-275-1) in VSMD can be used to specify detailed information about the respective parameter. c

<span id="page-227-6"></span>• **[TPS\_ECUC\_02134] [requiresIndex](#page-50-2) setting in the VSMD** d The [re-](#page-50-2)

<span id="page-227-7"></span>• **[TPS\_ECUC\_02137] [EcucValidationCondition](#page-106-1)s from the StMD shall be taken over to the VSMD.** d If the StMD defines any [ecucValidationCond](#page-46-3)s

<span id="page-227-8"></span>• **[TPS\_ECUC\_02138] Addition of vendor specific [EcucValidationCondi](#page-106-1)[tion](#page-106-1)s** d Additional [ecucValidationCond](#page-46-3)s may be added to the VSMD. Semantically they shall provide more restrictive validation conditions than the ones

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[ChoiceReferenceDef](#page-76-1)s in the VSMD. c*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

to the alphabetical order. c*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

vendor that defines the element. c*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

[quiresIndex](#page-50-2) setting may be changed in the VSMD. c*()*

in the VSMD. c*()*

VSMD. c*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

[ationParamDef](#page-69-2) is [local](#page-48-1). c*()*

any disarray. c*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

they shall be taken to the VSMD. c*()*

*[\(RS\\_ECUC\\_00002\)](#page-19-15)*

defined in the StMD. c*()*

228 of 292

Figure [4.3](#page-229-1) shows an overview about rules, which shall be checked by tools that validate whether a SW module implementation conforms to its AUTOSAR specification. In this

The multiplicity in each of these parameter definitions specifies how often a parameter is allowed to occur in the ECU Configuration Value description. In the VSMD optional elements (with [lowerMultiplicity](#page-47-1) = 0) must be present, but the [lowerMulti](#page-47-1)[plicity](#page-47-1) and [upperMultiplicity](#page-47-0) may be set to 0, as it happens with parameter A (1). The [lowerMultiplicity](#page-47-1) of parameters in the VSMD must be bigger or equal than in the StMD (1, 2, 3). The [upperMultiplicity](#page-47-0) of parameters in the VSMD must be equal (2) or less (1, 3) than in the StMD. New vendor specific parameters may

The VSMD defines which parameters are available in which container and what kind of

**[TPS\_ECUC\_06009] Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero** d If the [upperMultiplicity](#page-47-0) of a parameter definition in the VSMD is 0, the parameter may be omitted in the parameter Value description. If such a parameter exists in the param-

**[TPS\_ECUC\_06010] Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero** d If the [lowerMultiplicity](#page-47-1) of a parameter definition is bigger than 0, the pa-

<span id="page-228-3"></span>**[TPS\_ECUC\_06011] Missing parameters in the Ecuc Parameter Value description**

<span id="page-228-4"></span>**[TPS\_ECUC\_06012] Parameters without parameter definitions in the Ecuc Parameter Value description** d Parameters without parameter definitions shall be ig-

**[TPS\_ECUC\_06013] Number of parameters in the Ecuc Parameter Value description** d The number of parameters in the ECUC Value description shall not exceed the [upperMultiplicity](#page-47-0) of the parameter definition in the VSMD (7). c

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-228-1"></span>eter Value description it shall be ignored by the tool (5). c*[\(RS\\_ECUC\\_00082\)](#page-20-3)*

rameter must exist in the parameter Value description (6). c*[\(RS\\_ECUC\\_00082\)](#page-20-3)*

d Missing parameters shall be detected by tools (8). c*()*

example three parameters are defined in the StMD.

also be added in the VSMD (4).

<span id="page-228-0"></span>restrictions are to be respected.

<span id="page-228-2"></span>nored by tools (9). c*()*

*[\(RS\\_ECUC\\_00082\)](#page-20-3)*

229 of 292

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

<span id="page-229-0"></span>specific ones.

230 of 292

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

<span id="page-229-2"></span>Example [4.5](#page-229-2) depicts the usage of VSMD in case of parameter definition.

<span id="page-229-3"></span>Example [4.6](#page-229-3) depicts the usage of VSMD in case of parameter description.

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/VendorXYZ/Mcu/McuGeneral/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/VendorXYZ/Mcu/McuGeneral/

In case of a CDD module the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Param A 0..0 Param B 1..1

1

2

3

4

<span id="page-229-1"></span>**Figure 4.3: Relation between standardized module definition and vendor specific module**

Param C 0..255

Param D 1..1

AUTOSAR CP Release 4.3.1

Param Value

Container

**[TPS\_ECUC\_02139] Definition of configuration classes for all CDD configuration parameters and references** d For the CDD module the standardized configuration parameters do not specify any configuration class. It is up to the implementor of the specific CDD module to define the configuration class for all configuration parameters

<span id="page-230-1"></span>**[TPS\_ECUC\_02144] Definition of supported config variants for CDD** d For the CDD module the standardized configuration does not specify any supported configuration variants. It is up to the implementor of the specific CDD module to define the configu-

The AUTOSAR Methodology ( [\[1\]](#page-12-0), chapter 2.7.3 and chapter 3.6.1.3) defines the activity how to generate the base ECU configuration Value description. The following rules

• **[TPS\_ECUC\_01016] Generation of instances for mandatory definitions** d For mandatory containers, parameters and references (i.e. with [lowerMultiplic](#page-47-1)[ity](#page-47-1) > 0 in their definition) at least the number of instances defined by the [low-](#page-47-1)

E.g. the configuration of a CAN controller may contain the configuration of one or more hardware objects, depending on the hardware. The configuration of hardware objects is done in a subcontainer. Since at least one hardware object is always present, one instance of this subcontainer always has to be present and must be generated together with the enclosing container for the CAN controller.

• **[TPS\_ECUC\_01017] Generation of instances for optional definitions** d For optional containers, parameters and references (i.e. with [lowerMultiplicity](#page-47-1)

E.g. the configuration may contain the definition of RX PDUs in a subcontainer. One subcontainer instance is defined for each PDU received. Since there may be no RX PDUs, it is well possible that no container instance needs to be generated.

• **[TPS\_ECUC\_01018] Generation of instances for container definitions with variable multiplicity** d For containers with variable multiplicity (i.e. [lowerMul](#page-47-1)[tiplicity](#page-47-1) < [upperMultiplicity](#page-47-0)), any number of instances between lower and upper multiplicity may be generated. (additional instances may be added

E.g., continuing the previous example, several instances may be generated if the definition of RX PDUs can be derived from the ECU extract of System description. If the ECU receives several frames on a CAN bus, at least one RX PDU is

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ration variant in the VSMD (therefore [\[TPS\\_ECUC\\_06049\]](#page-220-3) does not apply). c*()*

<span id="page-230-0"></span>**4.2 Rules for building the Base ECU configuration**

apply during generation of the base ECU configuration for a module:

= 0 in their definition), no instances may be generated. c*()*

during editing of the configuration Value description). c*()*

normally present per received frame.

231 of 292

[erMultiplicity](#page-47-1) shall be generated. c*()*

- standardized and vendor specific ones in the VSMD. c*()*

• **[TPS\_ECUC\_01019] Setting of the initial values for configuration parameters** d For the setting of the initial values for configuration parameters, the follow-

**– [TPS\_ECUC\_01020] Values fixed by the implementation as defined in the Vendor Specific Pre-configured Configuration Value description** d Since the module implementation fixes those configuration parameters, those values shall be included in the base ECU configuration Value descrip-

<span id="page-231-0"></span>**– [TPS\_ECUC\_01021] Values derived from the ECU extract of the system configuration.** d The ECU extract may define the basis for the Ecu configuration Value description, e.g. for COM stack configuration, the system description provides configuration information for bus speed, frame definitions etc, which can be taken over into the ECU configuration Value description. This derivation of the Ecu configuration Value description from the ECU extract of the system configuration shall take place according to the mapping rules defined in annex D "Harmonization between Upstream Templates and ECU Configuration" of [\[2\]](#page-12-1). c*()* E.g. The signal definitions relevant for the COM stack can be derived from the ECU extract of system configuration. One container instance with all relevant parameter values taken from the

**– [TPS\_ECUC\_01022] Values provided by the implementor in the BSWMD in the Vendor Specific Recommended Configuration Value description.** d Implementors may provide configuration settings in the BSWMD provided with their implementation. This allows the implementor to provide the integrator with his hints which values might be most useful for his implementa-

**– [TPS\_ECUC\_01023] Default values provided as part of the parameter definition.** d Since each configuration parameter is defined only once, all instances of the parameter will have the same initial value when the default

**[TPS\_ECUC\_01024] Generation of parameters without an initial value** d If no initial value can be derived from any of these sources for a parameter, the

**[TPS\_ECUC\_04004] Iterative development of the ECU Configuration Value description** d If an existing ECU Configuration Value description exist and an updated ECU Extract of System Configuration or BSW Module Description is released the existing ECU Configuration Value Description must be taken into consideration when updating to a new version of ECU Configuration Value description, i.e, the Generate Base ECU Configuration Value description activity shall consist of a merge functionality. This functionality is optional since the first time an ECU Configuration Value description is generated there is no existing

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ing sources shall be used (in decreasing priority) c*()*

tion and shall not be changed in later editing. c*()*

system configuration will be generated for each signal.

values is taken as input to the base configuration. c*()*

parameter will be generated without an initial value. c*()*

ECU Configuration Value description. c*()*

232 of 292

tion of the module on a specific ECU. c*()*

<span id="page-232-0"></span>**4.3 Rules for Configuration Editors**

wrong kind of parameters. c*()*

definition package structure. c*()*

<span id="page-232-3"></span>For referencing the following requirements apply:

tor shall support:

module instance. c*()*

users. c*()*

233 of 292

<span id="page-232-6"></span>methodology:

tions. c*()*

The Autosar Methodology ( [\[1\]](#page-12-0) chapter 2.7.4) describes the process for editing configuration parameters. The following rules apply for a configuration editor supporting the

• **[TPS\_ECUC\_04002] ECU Configuration Editor shall be able to merge ECU Configuration Value descriptions** d The ECU Configuration Editor shall be able to perform a simple merge of ECU Configuration Value descrip-

• **[TPS\_ECUC\_04003] ECU Configuration Editor shall be able to work with subsets of parameters** d The ECU Configuration Editor shall be able to work with subsets of parameters. The subset shall be any combination of pre-compile time, link-time and post-build time parameters. This feature is to avoid editing

<span id="page-232-1"></span>• **[TPS\_ECUC\_04005] ECU Configuration Editor shall be able to generate and import [EcucModuleConfigurationValues](#page-110-0)** d The ECU Configuration Editor shall be able to generate and import files describing a specific aspect of the configuration of a module. The files that shall be generated and imported are [Ecuc-](#page-110-0)[ModuleConfigurationValues](#page-110-0). The rationale for this is to support post-build time loadable configuration from a Configuration Management perspective. See

<span id="page-232-4"></span>• **[TPS\_ECUC\_06071] ECU Configuration Editor shall be able to read parameter values in any order** d The ECU Configuration Editor shall be able to read

<span id="page-232-5"></span>• **[TPS\_ECUC\_06073] The ECU Configuration Editor shall be able to work with arbitrary package structures** d The ECU Configuration Editor shall be able to work with Ecu Configuration value descriptions in arbitrary package structure. This structure does not need to correlate in any way with the Ecu configuration

Following is a list (not complete) of additional requirements which a Configuration Edi-

<span id="page-232-2"></span>**[TPS\_ECUC\_02088] Configuration Editor shall display the content of the [long-](#page-279-1)[Name](#page-279-1) to users** d When a [longName](#page-279-1) (LONG-NAME in XML) is provided for a configuration element the Configuration Editor shall display the content of the [longName](#page-279-1) to it's

**[TPS\_ECUC\_06047] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in the same module definition** d For reference definitions that refer to container definitions in the same module definition the references on the value side shall only refer to container instances of this

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

Autosar Methodology [\[1\]](#page-12-0) chapter 2.7.8.3. c*[\(SRS\\_BSW\\_00399\)](#page-21-2)*

parameter values in any ordering according to the input. c*()*

CanDrv: MyCanVendorY CanGeneral: Ygeneral

CanDrv: MyCanVendorZ CanGeneral: Zgeneral CanTrcvRef: /MyCanVendorZ/Ztrcv CavTrcvContainer: Ztrcv

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

CavTrcvContainer: Ytrcv

The example in figure [4.4](#page-233-0) defines a reference inside the CanDrv module. Thus the values can only refer to container instances within the respective CanDrv configuration

CanGeneral

CanTrcvContainer

CanTrcvRef

CanGeneral

STMD VSMD

Refine

VendorY/CanDrv

VendorZ/CanDrv

module instances according to the same module definition. c*()*

<span id="page-233-0"></span>**- AUTOSAR Confidential -**

CanTrcvContainer

**Figure 4.4: Reference inside a module**

<span id="page-233-1"></span>**[TPS\_ECUC\_06048] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in different module definitions** d For reference definitions that refer to container definitions in a different module definition the references on the value side may refer to container instances of different

The example in figure [4.5](#page-234-1) defines a reference between the CanIf and the CanDrv module. Thus the values can refer to container instances of different CanDrv configuration

— AUTOSAR CONFIDENTIAL —

CanTrcvRef

instance.

CanDrv

instances.

234 of 292

CanGeneral

CanTrcvRef

CanTrcvContainer

AUTOSAR CP Release 4.3.1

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

+ implementationConfigVariant :EcucConfigurationVariantEnum

BswImplementation

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

+ ecucDefEdition :RevisionLabelString

+ arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

+moduleDescription 0..1

<span id="page-234-1"></span>**- AUTOSAR Confidential -**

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

<span id="page-234-0"></span>**4.4 Rules for navigating in Ecu Configuration Artifacts**

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

EcucModuleDef

+ supportedConfigVariant :EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

+ apiServicePrefix :CIdentifier [0..1] + postBuildVariantSupport :Boolean [0..1]

235 of 292

CanIfDriverRef

CanGeneral

CanGeneral

**Figure 4.5: Reference between modules**

The following rules apply for tools that are navigating in Ecu Configuration Artifacts:

+definition 1

**Figure 4.6: Ecu Configuration Artifacts**

— AUTOSAR CONFIDENTIAL —

<span id="page-234-3"></span>element and subsequently the [vendorSpecificModuleDef](#page-268-1). c*()*

<span id="page-234-2"></span>• **[TPS\_ECUC\_06039] [BswImplementation](#page-267-0) and [vendorSpecificMod](#page-268-1)[uleDef](#page-268-1) shall be known by tools** d The tool knows his [BswImplementation](#page-267-0)

AUTOSAR CP Release 4.3.1

Values

/MyCanVendorY/Ygeneral or /MyCanVendorZ/Zgeneral

• **[TPS\_ECUC\_06040] [EcucValueCollection](#page-108-3) is the input for tools** d The tool shall get the [EcucValueCollection](#page-108-3) as input information. Please note that according to the IOAT [\[6\]](#page-12-5) the input can be provided as multiple files and can be

<span id="page-235-1"></span>• **[TPS\_ECUC\_06041] Tools shall respect the [EcucModuleConfigura](#page-110-0)[tionValues](#page-110-0) elements that are referenced by the [EcucValueCollection](#page-108-3)** d. The tool shall respect only those [EcucModuleConfigurationValues](#page-110-0) ele-

<span id="page-235-2"></span>• **[TPS\_ECUC\_06042] Tools interaction with [EcucModuleConfigurationVa](#page-110-0)[lues](#page-110-0)** d The tool shall directly interact only with those [EcucModuleConfigu](#page-110-0)[rationValues](#page-110-0) elements whose definition reference is equal to the [vendor-](#page-268-1)[SpecificModuleDef](#page-268-1) reference from the [BswImplementation](#page-267-0). c*()* Example: If two CAN drivers from different vendors are to be configured with respective tools each tool can find the [EcucModuleConfigurationValues](#page-110-0) to directly in-

When generating a post-build configuration, it shall be assured that the correct pre-

During initialization, it shall be possible to determine if the pre-compile and link-time configurations matches the post-build configuration (e.g. this can be done by placing a checksum based on the pre-compile and link-time configuration parameters in the pre-compile and link-time configuration and also placing the same checksum in the

Note that pre-compile and link time configuration parameters that are part of the containers that are introduced at post-build time (according to [\[TPS\\_ECUC\\_08002\]](#page-126-0)) shall

In addition to this, additional check may be applied in order to assure that the compati-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ments which are referenced by the [EcucValueCollection](#page-108-3). c*()*

structured in an arbitrary package structure. c*()*

teract with using the definition references.

<span id="page-235-0"></span>**4.5 Post-build Time Consistency**

compile and link-time configuration is used.

post-build configuration which are then compared).

not be considered for the consistency check.

236 of 292

ble version of the configuration generator is used.

<span id="page-236-0"></span>**A Possible Implementations for the Configuration**

part of the AUTOSAR, but can be helpful and give some guidance.

<span id="page-236-2"></span>**A.1.1 Alternative Configuration Editor Approaches**

*[\(RS\\_ECUC\\_00043,](#page-19-16) [RS\\_ECUC\\_00071,](#page-19-17) [RS\\_ECUC\\_00074\)](#page-19-18)*

sor vendors providing specialized debuggers for their own micros).

This chapter contains description of alternative approaches and information that is not

<span id="page-236-3"></span>**[TPS\_ECUC\_02124] Tooling approaches that are supported by the ECUC parameter definition and ECUC Value description** d The ECUC parameter definitions and ECUC Value descriptions are designed to support a variety of different tooling ap-

In the following, the different approaches that have been considered during the development of the specification are introduced. These tooling approaches are supported by ECUC parameter definition and ECUC Value description. Other approaches might be consistent with this specification, but have not been considered explicitly. c

Tool suppliers have a high degree of freedom in the approach their tools may take to

ECU Configuration tools might consist of a single monolithic editor capable of manipulating all aspects of ECU Configuration, it could be a core tool framework that takes plug-in components to manipulate particular aspects of ECU Configuration, it might be a set of specialized tools each capable of configuring a particular type or subset of software modules or, probably more likely, software vendors could supply individual custom tools to configure only the code blocks that they supply (similar to microproces-

Common to the different tool approaches is that each configuration editor must be capable of reading an (possibly incomplete) ECU Configuration Value descrip-

The modification may include changed values of ECU Configuration values and added instances of containers with all included ECU Configuration Values (only for container-

In every case, the ECU Configuration Value description is expected to be

The sections below look at some possible tool forms and identify some of their

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tion and writing back its modified configuration results in the same format.

**Steps**

proaches.

ECU Configuration.

s/parameters with variable multiplicity).

strengths and weaknesses.

237 of 292

the point of reference, the backbone of the process.

<span id="page-236-1"></span>**A.1 Alternative Approaches**

**.h OS Configuration Header**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

<span id="page-237-0"></span>**A.1.1.1 Custom Editors (Informative)**

**Configure COM**

**AUTOSAR COM Configuration Editor**

> **Configure OS**

<span id="page-237-1"></span>**AUTOSAR OS Configuration Editor**

scription could be expressed and supported in the tool.

training and experience required to become proficient.

238 of 292

**Configure RTE**

**AUTOSAR RTE Configuration Editor**

> **.XML ECU Configuration Values**

**Figure A.1: Custom Editors and Generators**

In the custom editors approach as shown in figure [A.1,](#page-237-1) each BSW module is delivered bundled with a custom configuration editor and a generator (E.g. in figure [A.1](#page-237-1) the

These tools can be optimized to the particular task of configuring one BSW module and would likely be quite powerful. The complex dependencies between the BSW module configuration and other configuration items in the ECU Configuration Value de-

Each vendor of a BSW module would need to provide a tool. System and ECU engineers would require a large number of tools to deal with the range of BSW modules. Each tool would probably have an individual look and feel and this could increase the

— AUTOSAR CONFIDENTIAL —

AUTOSAR RTE Configuration Editor and AUTOSAR RTE Generator).

<span id="page-238-0"></span>**A.1.1.2 Generic Tools (Informative)**

**AUTOSAR Generic Configuration Editor**

between generic tools.

239 of 292

**Configure SPI**

**.XML Configuration Parameter Definition for ADC** 

> **Configure EEPROM**

<span id="page-238-1"></span>**.XML Configuration Parameter Definition for** 

for all parameters in the ECU Configuration Value description.

**Figure A.2: Generic Configuration Editor**

An AUTOSAR Generic Configuration Editor as shown in figure [A.2](#page-238-1) would be able to configure any parameter defined in Configuration Parameter Definitions. It would read those definitions and provide a generic interface to edit values

It would only be able to resolve the relatively simple dependencies explicitly defined in the Configuration Parameter Definitions. Only a limited number of editors would be required, maybe only one, and the look and feel is less likely to vary greatly

Training and tooling costs are therefore likely to be lower. Examples of such tools that already exist are tresos, GENy, DAvE and MICROSAR. On the generation side, either a generic generator may be used, or custom generators for the individual modules.

— AUTOSAR CONFIDENTIAL —

**Configure DIO** 

**.XML Configuration Parameter Definition for DIO** 

AUTOSAR CP Release 4.3.1

**.h EEPROM Configuration Header**

**.c EEPROM Configuration Code**

**Generate EEPROM** 

**AUTOSAR EEPROM Generator**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Generate SPI**

**.XML ECU Configuration Values**

**AUTOSAR Generic Generator**

**Generate DIO** 

> **.h SPI Configuration Header**

> **.c SPI Configuration Code**

**.h DIO Configuration Header**

**.c DIO Configuration Code**

EcuC1

<span id="page-239-0"></span>**A.1.1.3 Tools Framework (Informative)**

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

240 of 292

Instruments and the Eclipse framework.

<span id="page-239-1"></span>**A.1.2 Alternative Generation Approaches**

ECU Configuration Framework

<span id="page-239-2"></span>**Figure A.3: Framework Tools**

The tool framework as shown in figure [A.3](#page-239-2) is a cross between custom tools and generic tools where dedicated configuration steps (OS, COM, MCAL, etc.) are integrated as

The heart of the tool would be a framework that provides certain core services such as importing and exporting data from standard file formats, maintaining standard internal data structures and providing an HMI to the user. This ensures that the ECU Configuration Value description is read, interpreted and written in a defined

The frame could also monitor and control the user / project work flow. It provides a low initial tooling and training investment. The power of the approach would be the ability

These would allow very sophisticated features, potentially dedicated to one BSW module, to be added by individual suppliers. Additionally, it would be possible to add generic plug-ins that addressed a specific aspect of configuration across all BSW modules. This approach relies upon a standard framework: multiple framework standards could

An example of this kind of tool is the LabVIEW test and measurement tool from National

As stated before, the ECU Configuration Value description is the only configuration source that stores the configuration parameters for all modules of an

However, for several modules such as OS, existing configuration languages have already been established. Those languages probably will in future still be used for

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

non-AUTOSAR systems. Thus, modules that are used both for AUTOSAR and non-

AUTOSAR systems must support different configuration languages in parallel.

**Extract OIL Generate** 

**Figure A.4: Module generator implementation alternatives, example for OS**

In a fully AUTOSAR based approach, the generator reads in the ECU Configuration Value Description and output the relevant source code directly in one step,

To support reuse of existing generator tools, this single step can be split into two steps. Then the first activity is to extract all OS configuration information from the ECU Configuration Value description using an AUTOSAR OS to OIL Rewriter and to store it in the format used by the legacy tools (OIL file in the

The existing OSEK OS Generator may then read the intermediate format to generate the code. However, the intermediate format must **not** be changed by any legacy configuration tools, since those changes would possibly make the overall configuration inconsistent, and since changes would be lost with the next generation of the interme-

**[TPS\_ECUC\_01025] Generate and extract activities are fully automatic** d Thus, none of the activities (extract, generate) shown in figure [A.4](#page-240-0) must include any engineering step with decisions taken by an engineer. They are fully automatic, since all input driving these steps is included in the ECU Configuration Value Descrip-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**OIL file**

**OSEK OIL based OS** 

**OSEK OS Generator**

This can be implemented in different ways, as shown in figure [A.4.](#page-240-0)

**Generate OS**

{xor}

**AUTOSAR OS to OIL Rewriter**

<span id="page-240-0"></span>**AUTOSAR OS Generator**

supported by a AUTOSAR OS Generator in the example given.

**.XML ECU Configuration Values**

example chosen).

diate format.

tion. c*()*

241 of 292

AUTOSAR CP Release 4.3.1

**.h OS Configuration Header**

**.c OS Configuration Code**

<span id="page-241-0"></span>**B AUTOSAR Service Components**

figure [B.1](#page-241-1) *EcuTopLevelCompositionPrototype*).

<span id="page-241-1"></span>Service B

EcuTopLevelCompositionPrototype

be provided.

**Configuration**

242 of 292

atpSplitable.

In the ECU Extract of the System Configuration only application Software Components are considered, while RTE and all BSW modules are not taken into account. In contrast, the ECU Configuration needs to consider all aspects of the ECU software, therefore means to support the addition of the BSW and RTE need to

To support this, the ECU Configuration Description allows the ECU extract to be extended by adding AUTOSAR Service prototypes and assembly connectors establishing the connections between applications and AUTOSAR service components (see

AUTOSAR Services are modules like the NvRam Manager, the Watchdog Manager, the ECU State Manager, etc., which possess the characteristic trait that they interact

Service A Module prototype

**Figure B.1: Structure of the EcuTopLevelCompositionPrototype introduced in the ECU**

To enable the extension of the existing ECU Extract towards a complete software system in the ECU Configuration, the aggregation of [SwComponentPro](#page-285-1)[totype](#page-285-1) and [SwConnector](#page-286-1) by [CompositionSwComponentType](#page-269-0) is stereotyped

This is shown in figure [B.2.](#page-242-2) Making these aggregations atpSplitable allows the addition of AUTOSAR service component prototypes and connector prototypes to the [CompositionSwComponentType](#page-269-0) contained in the ECU extract during the ECU integration without changing the artifacts which had been delivered as ECU extract.

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

with application software components using standardized AUTOSAR interfaces.

SwComponentType

AtpStructureElement SwConnector

«atpVariation,atpSplitable»

+connector \*

ARElement

ARElement AtpStructureElement

EcucValueCollection

+ecuExtract 1

System + containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

> AtpPrototype Identifiable

CompositionSwComponentType

<span id="page-242-2"></span>**Figure B.2: Splittable aggregations of SwComponentPrototype and SwConnector**

<span id="page-242-0"></span>**[TPS\_ECUC\_02087] Creation of [ServiceSwComponentType](#page-285-2)s** d When generating the AUTOSAR Service SW-Components the actual *service needs*[1](#page-242-3) expressed by the

For each AUTOSAR service required, a [ServiceSwComponentType](#page-285-2) shall be created complete with an appropriate number of ports to enable the connection of all application component ports expressing the needs for the AUTOSAR service. c

**[TPS\_ECUC\_06014] Content of [CompositionSwComponentType](#page-269-0) in the ECU Configuration** d The [CompositionSwComponentType](#page-269-0) in the ECU Configuration shall contain, additionally to prototypes of all application SW-Components running on the ECU as contained in the ECU Extract, [SwComponentPrototype](#page-285-1)s for all required AUTOSAR Service modules and [AssemblySwConnector](#page-266-1)s for the required connections between the Application SW-Component ports and the AUTOSAR Service mod-

<span id="page-242-3"></span><sup>1</sup>The *needs* of the Application SW-Components are defined in the SW-Component description in the

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

AtpPrototype

SwComponentPrototype

«atpVariation,atpSplitable»

+component 0..\*

Application SW-Components are collected.

<span id="page-242-1"></span>*[\(RS\\_ECUC\\_00073\)](#page-19-19)*

[ServiceNeeds](#page-285-3) section.

243 of 292

ule's ports. c*[\(RS\\_ECUC\\_00076\)](#page-20-17)*

RootSwCompositionPrototype

\* «isOfType»

1 {redefines atpType}

«atpVariation,atpSplitable»

+rootSoftwareComposition 0..1

+softwareComposition

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[16\]](#page-12-15)).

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-243-0"></span>**C Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

244 of 292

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

**Pattern in GST** : This is an approach to simplify the definition of the meta model by ap-

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

245 of 292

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

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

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

246 of 292

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties .

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

247 of 292

system context for the selection / setting of a concrete variant.

<span id="page-247-0"></span>**D Change History**

meta-mode elements.

<span id="page-247-3"></span>**D.1.2 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-247-1"></span>**D.1 Change History between AUTOSAR R4.0.1 against R3.1.5**

In the course of preparing AUTOSAR Release 4.0 some of the existing meta-model elements have been renamed for a better clarity and consistency with respect to other

[ecuc\_sws\_1031] The requirement from chapter [A.1.1](#page-236-2) has been changed to

[ecuc\_sws\_2046] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2048] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2049] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2050] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2051] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2052] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2053] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3022] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3023] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3024] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3025] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3026] Removed due to changes on the derived parameter structure. [ecuc\_sws\_1008] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5004] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5005] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5006] Removed due to changes on the derived parameter structure.

[ecuc\_sws\_2085] Removed due to changes in Ecu Extract description. [ecuc\_sws\_2086] Removed due to changes in Ecu Extract description.

[ecuc\_sws\_2068] Replaced requirement by [\[TPS\\_ECUC\\_02012\]](#page-42-3). [ecuc\_sws\_1000] Replaced requirement by [\[TPS\\_ECUC\\_06038\]](#page-220-2).

of derivation rules.

of derivation rules. [ecuc\_sws\_1010] Removed for clarification of derivation rules. [ecuc\_sws\_1012] Removed for clarification of derivation rules.

itives).

248 of 292

[ecuc\_sws\_2045] EcuC Parameter Definitions can also be manually generated.

[ecuc\_sws\_2113] currently not supported by the Variant Handling concept (aggregation of Prim-

[ecuc\_sws\_1002] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-223-0) and [\[TPS\\_ECUC\\_06008\]](#page-223-1) for clarification

[ecuc\_sws\_1003] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-223-0) and [\[TPS\\_ECUC\\_06008\]](#page-223-1) for clarification

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02124\]](#page-236-3) because there were two requirements for this Id.

<span id="page-247-2"></span>**D.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0**

[ecuc\_sws\_3000] Removed type specific value definitions. [ecuc\_sws\_3001] Removed type specific value definitions. [ecuc\_sws\_3002] Removed type specific value definitions. [ecuc\_sws\_3003] Removed type specific value definitions. [ecuc\_sws\_3041] Removed type specific value definitions. [ecuc\_sws\_3005] Removed type specific value definitions.

**Table D.1: Deleted SWS Items**

[\[TPS\\_ECUC\\_02031\]](#page-67-2) Restriction on the length of EcucLinkerSymbolDef values and defaultValue [\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters with

[\[TPS\\_ECUC\\_03021\]](#page-142-2) EcucParameterDefs with EcucDerivationSpecification result in a EcucNumer-

[\[TPS\\_ECUC\\_02000\]](#page-23-1) Modeling of ECU Configuration Value and ECU Configuration Parameter Def-

icalParamValue in the ECUC Value description

[\[TPS\\_ECUC\\_03007\]](#page-124-3) Attribute value stores the configuration value in XML-based description [\[TPS\\_ECUC\\_03034\]](#page-125-3) Each parameter in an Ecuc Configuration Value description shall have a value [\[TPS\\_ECUC\\_03010\]](#page-125-0) Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description [\[TPS\\_ECUC\\_03040\]](#page-62-0) The value of an EcucNumericalParamValue shall be unambiguously an integer

[\[TPS\\_ECUC\\_02107\]](#page-136-4) Values of parameters with the symbolicNameValue set to TRUE that are as-

[\[TPS\\_ECUC\\_02001\]](#page-23-0) Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions

[\[TPS\\_ECUC\\_02012\]](#page-42-3) Allowed choice of available to be chosen containers in the ECU Configuration

**Table D.2: Changed SWS Items**

[\[TPS\\_ECUC\\_02110\]](#page-46-1) Variable lower and upper multiplicity in ECU Configuration Parameter definition

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06004\]](#page-27-3) AdminData field in ECU Configuration Parameter Definition XML file

[\[TPS\\_ECUC\\_02009\]](#page-46-0) Expression of optionality of containers, parameters and references

signed by the configuration editor or module generator shall be stored in the

the symbolicNameValue set to TRUE

<span id="page-248-0"></span>**D.1.3 Changed SWS Items**

*SWS Item Heading*

[\[TPS\\_ECUC\\_02029\]](#page-66-4) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02030\]](#page-67-1) Programming language identifier limitations

[ecuc\_sws\_5001] Refined because of unclear requirement.

[\[TPS\\_ECUC\\_02087\]](#page-242-0) Creation of ServiceSwComponentTypes

inition metamodels [ecuc\_sws\_2084] Incompatible inter module queries. [ecuc\_sws\_6002] Incompatible inter module queries.

[\[TPS\\_ECUC\\_02030\]](#page-67-1) Programming language identifier limitations

[\[TPS\\_ECUC\\_02002\]](#page-26-6) Generic structure of all AUTOSAR templates

[\[TPS\\_ECUC\\_02067\]](#page-42-4) Multiplicity of the to be chosen containers

Value description

[\[TPS\\_ECUC\\_02029\]](#page-66-4) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02087\]](#page-242-0) Creation of ServiceSwComponentTypes

[\[TPS\\_ECUC\\_02111\]](#page-60-1) Variable default value in EcucBooleanParamDef

[\[TPS\\_ECUC\\_02047\]](#page-91-4) Derivation of parameter values

[TPS\_ECUC\_01032] Link time configuration

[\[TPS\\_ECUC\\_02095\]](#page-34-1) VSMD refines the StMD

value

XML file

<span id="page-248-1"></span>**D.1.4 Added SWS Items**

*SWS Item Heading*

249 of 292

[\[TPS\\_ECUC\\_02112\]](#page-66-1) Variable default value in EcucAbstractStringParamDef

[\[TPS\\_ECUC\\_02123\]](#page-130-4) The value of the parameter type EcucAddInfoParamDef

[\[TPS\\_ECUC\\_02125\]](#page-142-3) Value of parameters with a defined derivation specification

ECU Configuration Value description

[\[TPS\\_ECUC\\_02127\]](#page-60-3) Possible values for EcucBooleanParamDef parameters

[\[TPS\\_ECUC\\_02130\]](#page-26-7) Standardized Module Definition package structure

ECUC Value description

[\[TPS\\_ECUC\\_02124\]](#page-236-3) Tooling approaches that are supported by the ECUC parameter definition and

[\[TPS\\_ECUC\\_02126\]](#page-127-3) Values for parameter types stored in the element EcucTextualParamValue

[\[TPS\\_ECUC\\_06014\]](#page-242-1) Content of CompositionSwComponentType in the ECU Configuration

[\[TPS\\_ECUC\\_06016\]](#page-45-4) Countably infinite number of containers, parameters and references in the

[\[TPS\\_ECUC\\_06017\]](#page-45-6) Existence of upperMultiplicityInfinite and upperMultiplicity is mutually exclusive

[\[TPS\\_ECUC\\_06019\]](#page-93-3) Output of the refvalue function if the EcucDefinitionElement points to a not

[\[TPS\\_ECUC\\_06020\]](#page-93-4) Output of the refvalue function if no element in the ECU Configuration Value

[\[TPS\\_ECUC\\_06022\]](#page-94-2) Output of the deref function in case the first input parameter is a reference

[\[TPS\\_ECUC\\_06029\]](#page-96-1) Output of the count function in case the input parameter set is empty

[\[TPS\\_ECUC\\_06031\]](#page-190-2) Interaction of Complex Driver with standardized AUTOSAR BSW modules

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

existing element in the ECU Configuration Parameter Definition

[\[TPS\\_ECUC\\_02114\]](#page-61-1) Variable default value in EcucIntegerParamDef [\[TPS\\_ECUC\\_02115\]](#page-64-1) Variable default value in EcucFloatParamDef [\[TPS\\_ECUC\\_02116\]](#page-61-2) Variable min, max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_02117\]](#page-64-2) Variable min, max values in EcucFloatParamDef [\[TPS\\_ECUC\\_02119\]](#page-108-1) Variable existence of container on value side

[ecuc\_sws\_2113] Implement Variant Handling Concept.

[\[TPS\\_ECUC\\_02120\]](#page-120-0) Variable subContainers [\[TPS\\_ECUC\\_02121\]](#page-120-1) Variable parameterValues [\[TPS\\_ECUC\\_02122\]](#page-120-2) Variable referenceValues

[\[TPS\\_ECUC\\_02118\]](#page-72-4) EcucAddInfoParamDef properties

[\[TPS\\_ECUC\\_02128\]](#page-91-5) Formal description of the derivation [\[TPS\\_ECUC\\_02129\]](#page-91-6) Informal description of the derivation

[\[TPS\\_ECUC\\_06015\]](#page-220-4) DESTINATION-REF in the VSMD

[\[TPS\\_ECUC\\_06018\]](#page-93-2) Input and Output of the refvalue function

description is found [\[TPS\\_ECUC\\_06021\]](#page-93-5) Input and Output of the deref function

[\[TPS\\_ECUC\\_06024\]](#page-94-4) Input of the value function [\[TPS\\_ECUC\\_06025\]](#page-94-5) Output of the value function

[\[TPS\\_ECUC\\_06027\]](#page-95-1) Input of the count function [\[TPS\\_ECUC\\_06028\]](#page-96-0) Output of the count function

[\[TPS\\_ECUC\\_06034\]](#page-64-6) Special float values [TPS\_ECUC\_01032] Link time configuration

[\[TPS\\_ECUC\\_06035\]](#page-66-5) Regular expression

250 of 292

[\[TPS\\_ECUC\\_06043\]](#page-35-2) EcucModuleDef categories

[\[TPS\\_ECUC\\_06006\]](#page-67-3) EcucLinkerSymbolDef properties

[\[TPS\\_ECUC\\_06023\]](#page-94-3) Cases where the deref function reports an error

[\[TPS\\_ECUC\\_06026\]](#page-94-6) Cases where the value function reports an error

[\[TPS\\_ECUC\\_06030\]](#page-177-1) Invalid PduLength parameter value configuration

[\[TPS\\_ECUC\\_06036\]](#page-191-0) Distinction of module definitions of Complex Drivers [\[TPS\\_ECUC\\_06037\]](#page-191-1) apiServicePrefix attribute for Complex Driver modules [\[TPS\\_ECUC\\_06038\]](#page-220-2) Rules to validate a BSW module implementation

[\[TPS\\_ECUC\\_06007\]](#page-223-0) Elements defined in the StMD shall be present in the VSMD

[\[TPS\\_ECUC\\_06032\]](#page-62-1) Min and max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_06033\]](#page-64-5) Min and max values in EcucFloatParamDef

[\[TPS\\_ECUC\\_06044\]](#page-34-2) refinedModuleDef reference in the StMD

[\[TPS\\_ECUC\\_06008\]](#page-223-1) lowerMultiplicity and upperMultiplicity of elements in the VSMD

[\[TPS\\_ECUC\\_06011\]](#page-228-3) Missing parameters in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_06013\]](#page-228-2) Number of parameters in the Ecuc Parameter Value description

scription

[\[TPS\\_ECUC\\_02072\]](#page-62-2) Signed EcucIntegerParamDef value range

[\[TPS\\_ECUC\\_02131\]](#page-70-2) Origin information in literal definitions

[\[TPS\\_ECUC\\_06043\]](#page-35-2) EcucModuleDef categories

[\[TPS\\_ECUC\\_06040\]](#page-234-3) EcucValueCollection is the input for tools

[\[TPS\\_ECUC\\_06044\]](#page-34-2) refinedModuleDef reference in the StMD

[ecuc\_sws\_5001] Removed because it was unclear.

in the StMD is set to infinite

<span id="page-250-1"></span>**D.2.1 Changed SWS Items**

*SWS Item Heading*

<span id="page-250-2"></span>**D.2.2 Added SWS Items**

*SWS Item Heading*

<span id="page-250-4"></span>**D.3.1 Deleted SWS Items**

*SWS Item Rationale*

251 of 292

[\[TPS\\_ECUC\\_02095\]](#page-34-1) VSMD refines the StMD

[\[TPS\\_ECUC\\_06009\]](#page-228-0) Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero [\[TPS\\_ECUC\\_06010\]](#page-228-1) Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero

[\[TPS\\_ECUC\\_06012\]](#page-228-4) Parameters without parameter definitions in the Ecuc Parameter Value de-

**Table D.3: Added SWS Items**

**Table D.4: Changed SWS Items**

[\[TPS\\_ECUC\\_06039\]](#page-234-2) BswImplementation and vendorSpecificModuleDef shall be known by tools

erenced by the EcucValueCollection [\[TPS\\_ECUC\\_06042\]](#page-235-2) Tools interaction with EcucModuleConfigurationValues

[\[TPS\\_ECUC\\_06041\]](#page-235-1) Tools shall respect the EcucModuleConfigurationValues elements that are ref-

[\[TPS\\_ECUC\\_06045\]](#page-226-0) min, max values of parameters in the VSMD in case that the min or max value

**Table D.5: Added SWS Items**

**Table D.6: Deleted SWS Items**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-250-3"></span>**D.3 Change History between AUTOSAR R4.0.3 against R4.0.2**

<span id="page-250-0"></span>**D.2 Change History between AUTOSAR R4.0.2 against R4.0.1**

<span id="page-251-0"></span>**D.3.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-251-1"></span>**D.3.3 Added SWS Items**

*SWS Item Heading*

[\[TPS\\_ECUC\\_02041\]](#page-78-5) EcucForeignReferenceDef properties

[\[TPS\\_ECUC\\_06015\]](#page-220-4) DESTINATION-REF in the VSMD [\[TPS\\_ECUC\\_06025\]](#page-94-5) Output of the value function

[\[TPS\\_ECUC\\_02082\]](#page-79-5) Specification of the destinationType in a EcucInstanceReferenceDef [\[TPS\\_ECUC\\_02083\]](#page-79-6) Specification of the destinationContext in a EcucInstanceReferenceDef [TPS\_ECUC\_06002] Removal of standardized EcucEnumerationLiteralDefs in the VSMD

[\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters with

**Table D.7: Changed SWS Items**

[TPS\_ECUC\_02132] The postBuildChangeable attribute shall only be set to true for containers lo-

[\[TPS\\_ECUC\\_06047\]](#page-232-3) References in the ECUC Parameter Value description with reference defini-

[\[TPS\\_ECUC\\_06048\]](#page-233-1) References in the ECUC Parameter Value description with reference defini-

[TPS\_ECUC\_06050] supportedConfigVariants in the VSMD in case VariantPostBuild is supported

[TPS\_ECUC\_06051] ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

[\[TPS\\_ECUC\\_06071\]](#page-232-4) ECU Configuration Editor shall be able to read parameter values in any order [\[TPS\\_ECUC\\_06072\]](#page-109-6) Container-, Parameter-, and Reference-Values with requiresIndex set to true

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

tions that refer to container definitions in the same module definition

tions that refer to container definitions in different module definitions

cated within a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06046\]](#page-221-1) Vendor specific reference definition with no counterpart in the STMD

[\[TPS\\_ECUC\\_06037\]](#page-191-1) apiServicePrefix attribute for Complex Driver modules

[TPS\_ECUC\_02133] upperMultiplicity of a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06049\]](#page-220-3) Restriction of supportedConfigVariants in the VSMD

[TPS\_ECUC\_06055] VSMD Configuration variant "VariantPostBuildLoadable" [TPS\_ECUC\_06056] VSMD Configuration variant "VariantPostBuildSelectable"

[\[TPS\\_ECUC\\_06059\]](#page-94-9) Cases where the strValue function reports an error

[\[TPS\\_ECUC\\_06062\]](#page-95-4) Cases where the valueAt function reports an error

[\[TPS\\_ECUC\\_06065\]](#page-95-7) Cases where the strValueAt function reports an error [\[TPS\\_ECUC\\_06066\]](#page-109-2) Order of Container-, Parameter- and Reference-Values [\[TPS\\_ECUC\\_06067\]](#page-109-3) Sorting criteria for Containers on the Values side [\[TPS\\_ECUC\\_06068\]](#page-109-4) Sorting criteria for References on the Values side [\[TPS\\_ECUC\\_06069\]](#page-109-5) Sorting criteria for Parameters on the Values side [\[TPS\\_ECUC\\_06070\]](#page-26-8) Sorting of Ecu Configuration Parameter Definitions

in the StMD

[\[TPS\\_ECUC\\_06057\]](#page-94-7) Input of the strValue function [\[TPS\\_ECUC\\_06058\]](#page-94-8) Output of the strValue function

[\[TPS\\_ECUC\\_06060\]](#page-95-2) Input of the valueAt function [\[TPS\\_ECUC\\_06061\]](#page-95-3) Output of the valueAt function

[\[TPS\\_ECUC\\_06063\]](#page-95-5) Input of the strValueAt function [\[TPS\\_ECUC\\_06064\]](#page-95-6) Output of the strValueAt function

252 of 292

enceDef in VSMD [TPS\_ECUC\_06052] Supported configuration variants in the VSMD [TPS\_ECUC\_06053] VSMD Configuration variant "VariantPreCompile" [TPS\_ECUC\_06054] VSMD Configuration variant "VariantLinkTime"

the symbolicNameValue set to TRUE

[\[TPS\\_ECUC\\_06073\]](#page-232-5) The ECU Configuration Editor shall be able to work with arbitrary package

**Table D.8: Added SWS Items**

**Table D.9: Added Constraints in R4.0.3**

**Table D.10: Deleted SWS Items**

[\[TPS\\_ECUC\\_06072\]](#page-109-6) Container-, Parameter-, and Reference-Values with requiresIndex set to true [\[TPS\\_ECUC\\_02039\]](#page-74-1) References between containers are established with the EcucReferenceDef

[TPS\_ECUC\_06051] ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

**Table D.11: Changed SWS Items**

[\[TPS\\_ECUC\\_02137\]](#page-227-7) EcucValidationConditions from the StMD shall be taken over to the VSMD.

[\[TPS\\_ECUC\\_02139\]](#page-229-0) Definition of configuration classes for all CDD configuration parameters and

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-252-1"></span>**D.4 Change History between AUTOSAR R4.1.1 against R4.0.3**

structures

[\[constr\\_3022\]](#page-35-3) EcucModuleDef category restriction

[\[constr\\_3023\]](#page-191-2) Usage of apiServicePrefix

<span id="page-252-0"></span>**D.3.4 Added Constraints**

<span id="page-252-2"></span>**D.4.1 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-252-3"></span>**D.4.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-252-4"></span>**D.4.3 Added SWS Items**

253 of 292

*SWS Item Heading*

**Number Heading**

[\[TPS\\_ECUC\\_06074\]](#page-139-0) Invalid configuration due to symbolic name values

[\[TPS\\_ECUC\\_06067\]](#page-109-3) Sorting criteria for Containers on the Values side

[\[TPS\\_ECUC\\_02040\]](#page-76-4) EcucChoiceReferenceDef properties

[\[TPS\\_ECUC\\_02134\]](#page-227-6) requiresIndex setting in the VSMD [\[TPS\\_ECUC\\_02135\]](#page-106-3) Validation of EcucValidationCondition

references

[\[TPS\\_ECUC\\_02136\]](#page-106-4) Validation of multiple EcucValidationConditions

[\[TPS\\_ECUC\\_02138\]](#page-227-8) Addition of vendor specific EcucValidationConditions

[\[TPS\\_ECUC\\_02141\]](#page-108-2) Variable reference [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4)

enceDef in VSMD

[\[TPS\\_ECUC\\_02142\]](#page-129-0) Variable value of [EcucNumericalParamValue](#page-128-1).[value](#page-129-4)

loadable configuration set

able containers

Containers

time

StMD

StMD

StMD

[TPS\_ECUC\_08001] Configuration class of parameters and references within postBuildChange-

[\[TPS\\_ECUC\\_08002\]](#page-126-0) Introduction of new EcucParamConfContainerDef instances in a post-build

[\[TPS\\_ECUC\\_08003\]](#page-38-2) Usage of postBuildChangeable attribute is independent of aggregated sub-

[TPS\_ECUC\_08004] Changing of values and multiplicities of EcucParameterValues at post-build

[\[TPS\\_ECUC\\_08005\]](#page-223-2) postBuildChangeable attribute in the VSMD in case it is not defined in the

[\[TPS\\_ECUC\\_08006\]](#page-223-3) postBuildChangeable attribute in the VSMD in case it is set to false in the

[TPS\_ECUC\_08007] postBuildChangeable attribute in the VSMD in case it is set to true in the

[TPS\_ECUC\_08008] Usage of the multiple configuration container in EcucModuleDefs with sup-

[\[TPS\\_ECUC\\_08011\]](#page-143-1) Pattern for creating a C symbol used by the EcuM/BswM to initialize post-

[\[TPS\\_ECUC\\_02143\]](#page-213-4) Optional configuration of Production Error and Extended Production Error

**Table D.12: Added SWS Items**

[constr\_5501] [EcucParameterValue](#page-125-1)s and [EcucAbstractReferenceValue](#page-131-1)s in [EcucCon-](#page-120-3)

**Table D.13: Added Constraints in R4.1.1**

<span id="page-253-1"></span>**D.5 Change History between AUTOSAR R4.1.2 against R4.1.1**

[TPS\_ECUC\_06002] Removal of standardized [EcucEnumerationLiteralDef](#page-70-1)s in the VSMD

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[tainerValue](#page-120-3)s that exist in multiple configuration sets

[\[constr\\_5502\]](#page-127-4) [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-3) [constr\_5503] [symbolicNameValue](#page-59-1) parameters in post-build configuration sets [\[constr\\_5504\]](#page-38-4) Removing an instance of the [EcucContainerDef](#page-37-0) in post-build time [\[constr\\_5505\]](#page-93-6) Configuration class of the elements of the [EcucQueryExpression](#page-92-1)

portedConfigVariant of VariantPostBuild

[TPS\_ECUC\_08009] Names of containers inside a multiple configuration set

[\[TPS\\_ECUC\\_08010\]](#page-213-3) Ticks in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_02144\]](#page-230-1) Definition of supported config variants for CDD

build Bsw modules

reporting

[\[constr\\_3509\]](#page-48-2) Applicability of [scope](#page-47-5) attribute

[\[constr\\_5500\]](#page-38-3) Applicability of postBuildChangeable attribute

<span id="page-253-0"></span>**D.4.4 Added Constraints**

<span id="page-253-2"></span>**D.5.1 Deleted SWS Items**

*SWS Item Rationale*

254 of 292

[TPS\_ECUC\_01036] Migrated to TR\_METH\_01114 [TPS\_ECUC\_01027] Migrated to TR\_METH\_01115 [TPS\_ECUC\_01028] Migrated to TR\_METH\_01116

[TPS\_ECUC\_01031] Equivalent to TR\_METH\_01095 [TPS\_ECUC\_01032] Equivalent to TR\_METH\_01098 [TPS\_ECUC\_04006] Equivalent to TR\_METH\_01104 [TPS\_ECUC\_04007] Equivalent to TR\_METH\_01107 [TPS\_ECUC\_01029] Migrated to TR\_METH\_01117 [TPS\_ECUC\_01030] Equivalent to TR\_METH\_01089

[TPS\_ECUC\_04001] Relies on deprecated chapter

[TPS\_ECUC\_02132] Contradictory to the variant handling approach described in chapter [2.4.7](#page-143-0)

**Table D.14: Deleted SWS Items**

[TPS\_ECUC\_06051] ImplementationConfigClass of an [EcucParameterDef](#page-59-0) or [EcucAbstrac-](#page-74-2)

[\[TPS\\_ECUC\\_04002\]](#page-232-6) ECU Configuration Editor shall be able to merge ECU Configuration

**Table D.15: Changed SWS Items**

**Table D.16: Added SWS Items**

[TPS\_ECUC\_02022] Configuration variants of a BSW module in the ECU Configuration Parameter

**Table D.17: Deleted SWS Items**

[TPS\_ECUC\_02140] Mandatory configuration of CddConfigSet for post build configured CDD

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-254-2"></span>**D.6 Change History between AUTOSAR R4.1.3 against R4.1.2**

[tReferenceDef](#page-74-2) in VSMD

[\[TPS\\_ECUC\\_06075\]](#page-69-5) [EcucFunctionNameDef](#page-68-3) shall represent a valid C Identifier

Value descriptions

[TPS\_ECUC\_04000] Deprecated

<span id="page-254-0"></span>**D.5.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-254-1"></span>**D.5.3 Added SWS Items**

*SWS Item Heading*

<span id="page-254-3"></span>**D.6.1 Deleted SWS Items**

*SWS Item Heading*

<span id="page-254-4"></span>**D.6.2 Changed SWS Items**

*SWS Item Heading*

255 of 292

[\[TPS\\_ECUC\\_02095\]](#page-34-1) VSMD refines the StMD

Definition

**Table D.18: Changed SWS Items**

**Table D.19: Changed SWS Items**

[\[constr\\_3092\]](#page-55-0) Usage of EcucImplementationConfigurationClass.configVariant and EcucImplemen-

**Table D.20: Added Constraints in R4.1.3**

<span id="page-255-2"></span>**D.7 Change History between AUTOSAR R4.2.1 against R4.1.3**

[\[TPS\\_ECUC\\_06079\]](#page-86-7) [destinationUriNestingContract](#page-86-3) is set to [targetContainer](#page-86-4)

aggregated [subContainer](#page-40-0)s

[\[TPS\\_ECUC\\_06080\]](#page-87-0) [destinationUriNestingContract](#page-86-3) is set to [leafOfTargetContainer](#page-86-5) [\[TPS\\_ECUC\\_06081\]](#page-87-1) [destinationUriNestingContract](#page-86-3) is set to [vertexOfTargetCon-](#page-86-6)

[\[TPS\\_ECUC\\_08013\]](#page-39-4) Different number of [EcucContainerDef](#page-37-0) instances in different post-build

[\[TPS\\_ECUC\\_08014\]](#page-39-5) Usage of [postBuildVariantMultiplicity](#page-37-1) attribute is independent of

[\[TPS\\_ECUC\\_08015\]](#page-56-1) Different number of [EcucCommonAttributes](#page-49-1)s instances in different post-

[\[TPS\\_ECUC\\_08016\]](#page-56-2) Different values of [EcucCommonAttributes](#page-49-1)s instances in different post-

[\[TPS\\_ECUC\\_08017\]](#page-102-2) Derivation of information from parameter values bound at PreCompile time

attribute in the VSMD in case it is set to false in the StMD

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_ECUC\\_08018\]](#page-102-3) Derivation of information from parameter values bound at Link time [\[TPS\\_ECUC\\_08019\]](#page-102-4) Derivation of information from parameter values bound at PostBuild time [\[TPS\\_ECUC\\_08021\]](#page-224-0) The value of the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08025\]](#page-224-1) The value of the [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08026\]](#page-225-0) The value of the [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1)

tationConfigurationClass.configClass attributes

[\[TPS\\_ECUC\\_06076\]](#page-34-3) Use cases where the reference [refinedModuleDef](#page-33-3) is mandatory [\[TPS\\_ECUC\\_06077\]](#page-34-4) Use cases where the reference [refinedModuleDef](#page-33-3) is optional

<span id="page-255-0"></span>**D.6.3 Added SWS Items**

*SWS Item Heading*

<span id="page-255-1"></span>**D.6.4 Added Constraints**

<span id="page-255-3"></span>**D.7.1 Added Traceables in 4.2.1**

**Id Heading**

256 of 292

[\[constr\\_3091\]](#page-52-2) Multiplicity of implementationConfigClass

[\[TPS\\_ECUC\\_06078\]](#page-84-3) [EcucUriReferenceDef](#page-84-1) properties

[tainer](#page-86-6) [\[TPS\\_ECUC\\_08012\]](#page-34-5) Module support for post-build variants

variants

build variants

build variants

[\[TPS\\_ECUC\\_08027\]](#page-225-1) The value of the [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1) in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08028\]](#page-225-2) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantMultiplicity](#page-49-0)

[\[TPS\\_ECUC\\_08029\]](#page-225-3) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantValue](#page-49-2) and

in the VSMD in case they are not defined in the StMD [\[TPS\\_ECUC\\_08030\]](#page-225-4) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantValue](#page-49-2) and

in the VSMD in case they are set to false in the StMD [\[TPS\\_ECUC\\_08031\]](#page-225-5) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantMultiplicity](#page-49-0)

[\[TPS\\_ECUC\\_08032\]](#page-226-1) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantValue](#page-49-2) and

[\[TPS\\_ECUC\\_08034\]](#page-51-9) Different values of [EcucCommonAttributes](#page-49-1)s instances in different config-

[\[TPS\\_ECUC\\_08035\]](#page-51-10) Different number of instances of [EcucCommonAttributes](#page-49-1)s in different con-

[\[TPS\\_ECUC\\_08036\]](#page-223-4) The value of the [EcucParameterDef](#page-59-0).[valueConfigClass](#page-50-0) and the [Ecu-](#page-74-2)

[\[TPS\\_ECUC\\_08037\]](#page-223-5) The value of the [EcucParameterDef](#page-59-0).[multiplicityConfigClass](#page-49-3)

[\[TPS\\_ECUC\\_08038\]](#page-223-6) The value of the [EcucParameterDef](#page-59-0).[valueConfigClass](#page-50-0) and the [Ecu-](#page-74-2)

[\[TPS\\_ECUC\\_08039\]](#page-224-2) The value of the [EcucParameterDef](#page-59-0).[multiplicityConfigClass](#page-49-3)

[\[TPS\\_ECUC\\_08044\]](#page-118-3) The number of [EcucContainerValue](#page-120-3) instances in different post-build vari-

[\[TPS\\_ECUC\\_08045\]](#page-125-4) The value of [EcucParameterValue](#page-125-1) instances in post-build time updated

[\[TPS\\_ECUC\\_08046\]](#page-126-1) The value of [EcucParameterValue](#page-125-1) instances in different post-build variants [\[TPS\\_ECUC\\_08047\]](#page-126-2) The number of [EcucParameterValue](#page-125-1) instances in post-build time updated

[\[TPS\\_ECUC\\_08048\]](#page-126-3) The number of [EcucParameterValue](#page-125-1) instances in different post-build vari-

[\[TPS\\_ECUC\\_08049\]](#page-132-3) The value of [EcucAbstractReferenceValue](#page-131-1) instances in post-build time

— AUTOSAR CONFIDENTIAL —

tributes in the VSMD in case they are defined in the StMD [\[TPS\\_ECUC\\_08041\]](#page-224-3) The value of the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) attribute in the VSMD in case it set to false in the StMD [\[TPS\\_ECUC\\_08042\]](#page-224-4) The value of the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) attribute in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08043\]](#page-118-2) The number of [EcucContainerValue](#page-120-3) instances in post-build time updated

tributes in the VSMD in case they are not defined in the StMD

case they are not defined in the StMD

case they are defined in the StMD

uration times

figuration times

ECU configurations

ECU configurations

ECU configurations

updated ECU configurations

ants

ants

257 of 292

in the VSMD in case they are set to true in the StMD [\[TPS\\_ECUC\\_08033\]](#page-226-2) The value of the [EcucParameterDef](#page-59-0).[postBuildVariantMultiplicity](#page-49-0)

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic-](#page-49-0)

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-49-2) attributes

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-49-2) attributes

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic](#page-49-0)[ity](#page-49-0) attributes in the VSMD in case they are set to false in the StMD

the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantValue](#page-49-2) attributes

and the [EcucAbstractReferenceDef](#page-74-2).[postBuildVariantMultiplic-](#page-49-0)

[cAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-50-0) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityConfigClass](#page-49-3) at-

[cAbstractReferenceDef](#page-74-2).[valueConfigClass](#page-50-0) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-74-2).[multiplicityConfigClass](#page-49-3) at-

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[ity](#page-49-0) attributes in the VSMD in case they are set to true in the StMD

[ity](#page-49-0) attributes in the VSMD in case they are not defined in the StMD

[\[TPS\\_ECUC\\_08050\]](#page-133-1) The value of [EcucAbstractReferenceValue](#page-131-1) instances in different post-

[\[TPS\\_ECUC\\_08051\]](#page-133-2) The number of [EcucAbstractReferenceValue](#page-131-1) instances in post-build

[\[TPS\\_ECUC\\_08052\]](#page-133-3) The number of [EcucAbstractReferenceValue](#page-131-1) instances in different

**Table D.21: Added Traceables in 4.2.1**

[\[TPS\\_ECUC\\_02102\]](#page-55-1) Configuration class selection for parameters and references for supported

[\[TPS\\_ECUC\\_02139\]](#page-229-0) Definition of configuration classes for all CDD configuration parameters and

[\[TPS\\_ECUC\\_06008\]](#page-223-1) [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) of elements in the VSMD

[\[TPS\\_ECUC\\_08000\]](#page-38-1) Different number of [EcucContainerDef](#page-37-0) instances in different configuration

[\[TPS\\_ECUC\\_08002\]](#page-126-0) Introduction of new [EcucParamConfContainerDef](#page-40-1) instances in updated

[\[TPS\\_ECUC\\_08003\]](#page-38-2) Usage of [multiplicityConfigClass](#page-37-3).configClass attribute is indepen-

[\[TPS\\_ECUC\\_08005\]](#page-223-2) The value of the [EcucContainerDef](#page-37-0).[multiplicityConfigClass](#page-37-3) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08006\]](#page-223-3) The value of the [EcucContainerDef](#page-37-0).[multiplicityConfigClass](#page-37-3) attribute in the VSMD in case it is defined in the StMD [\[TPS\\_ECUC\\_08011\]](#page-143-1) Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW

**Table D.22: Changed Traceables in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06046\]](#page-221-1) Vendor specific reference definition with no counterpart in the STMD

dent of its aggregated [subContainer](#page-40-0)s

modules with different post-build variants

time updated ECU configurations

[\[TPS\\_ECUC\\_01021\]](#page-231-0) Values derived from the ECU extract of the system configuration. [\[TPS\\_ECUC\\_02016\]](#page-51-1) Configuration class of parameter and reference definitions

build variants

<span id="page-257-0"></span>**D.7.2 Changed Traceables in 4.2.1**

[\[TPS\\_ECUC\\_02019\]](#page-51-0) Configuration class "PostBuild"

**Id Heading**

post-build variants

[\[TPS\\_ECUC\\_02056\]](#page-102-5) Derivation of information from Link parameters [\[TPS\\_ECUC\\_02057\]](#page-102-6) Derivation of information from PostBuild parameters [\[TPS\\_ECUC\\_02058\]](#page-102-7) Derivation of information from PreCompile parameters [\[TPS\\_ECUC\\_02097\]](#page-51-11) Supported configuration variants in the StMD and the VSMD

[\[TPS\\_ECUC\\_02098\]](#page-51-12) StMD Configuration variant "VariantPreCompile" [\[TPS\\_ECUC\\_02099\]](#page-51-13) StMD Configuration variant "VariantLinkTime" [\[TPS\\_ECUC\\_02100\]](#page-51-14) StMD Configuration variant "VariantPostBuild" [\[TPS\\_ECUC\\_02101\]](#page-54-9) [EcucAbstractConfigurationClass](#page-52-4) usage

configuration variants

post-build configuration

[TPS\_ECUC\_02055] Derivation of information from AUTOSAR Templates

references [\[TPS\\_ECUC\\_06001\]](#page-220-1) [shortName](#page-285-0) of a VSMD module

times

<span id="page-257-1"></span>**D.7.3 Deleted Traceables in 4.2.1**

[TPS\_ECUC\_02076] "NOAffect" affection [TPS\_ECUC\_02077] "PCAffectsLT" affection [TPS\_ECUC\_02078] "PCAffectsPB" affection

**Id Heading**

258 of 292

[TPS\_ECUC\_02079] "PCAffectsLTAndPB" affection

[TPS\_ECUC\_02104] Valid configuration set names

tion [TPS\_ECUC\_03044] Name of the configuration set

sets

container

[TPS\_ECUC\_03047] [EcucReferenceValue](#page-132-1) in multiple configuration sets

[tReferenceDef](#page-74-2) in VSMD [TPS\_ECUC\_06052] Supported configuration variants in the VSMD [TPS\_ECUC\_06053] VSMD Configuration variant "VariantPreCompile" [TPS\_ECUC\_06054] VSMD Configuration variant "VariantLinkTime"

[TPS\_ECUC\_06055] VSMD Configuration variant "VariantPostBuildLoadable" [TPS\_ECUC\_06056] VSMD Configuration variant "VariantPostBuildSelectable"

Changeable containers.

[TPS\_ECUC\_08009] Names of containers inside a multiple configuration set

[\[constr\\_5506\]](#page-39-3) Applicability of [postBuildVariantMultiplicity](#page-37-1) attribute

[BuildVariantSupport](#page-33-2) is set to false [\[constr\\_5508\]](#page-57-6) Applicability of [postBuildVariantMultiplicity](#page-49-0) attribute

build time

StMD

[ContainerDef](#page-37-0)

[getContainer](#page-86-4)

[\[constr\\_5015\]](#page-52-3) Multiplicity of [multiplicityConfigClass](#page-49-3)

<span id="page-258-0"></span>**D.7.4 Added Constraints in 4.2.1**

**Id Heading**

259 of 292

supported in the StMD

fected reference [TPS\_ECUC\_02091] multipleConfigurationContainer approach

[TPS\_ECUC\_02105] Uniqueness of configuration set names

[TPS\_ECUC\_03042] Definition of multiple configuration sets

[TPS\_ECUC\_02081] Parameters or references which are affected may be referenced with the af-

[TPS\_ECUC\_02092] multipleConfigurationContainer allows several [EcucContainer-](#page-120-3)

[TPS\_ECUC\_03043] Occurrence of multiple configuration containers in the ECUC Value descrip-

[TPS\_ECUC\_03045] Parameter value description structure underneath the multiple configuration

[TPS\_ECUC\_03046] Values of pre-compile time and link time parameters in different configuration

[TPS\_ECUC\_06050] [supportedConfigVariant](#page-33-4)s in the VSMD in case [VariantPostBuild](#page-54-6) is

[TPS\_ECUC\_06051] ImplementationConfigClass of an [EcucParameterDef](#page-59-0) or [EcucAbstrac-](#page-74-2)

[TPS\_ECUC\_08001] Configuration class of parameters and references within postBuild-

[TPS\_ECUC\_08004] Changing of values and multiplicities of [EcucParameterValue](#page-125-1)s at post-

[TPS\_ECUC\_08007] postBuildChangeable attribute in the VSMD in case it is set to true in the

[TPS\_ECUC\_08008] Usage of the multiple configuration container in [EcucModuleDef](#page-33-0)s with [sup](#page-33-4)[portedConfigVariant](#page-33-4) of [VariantPostBuild](#page-54-6)

**Table D.23: Deleted Traceables in 4.2.1**

[\[constr\\_3119\]](#page-86-8) Necessary content of [EcucDestinationUriDef](#page-85-0)s that are referenced by an [Ecuc-](#page-37-0)

[\[constr\\_3120\]](#page-87-2) Applicable attributes when [destinationUriNestingContract](#page-86-3) is set to [tar-](#page-86-4)

[\[constr\\_5507\]](#page-34-6) Value of [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1) if [post-](#page-33-2)

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[Value](#page-120-3) elements in the ECU Configuration

[TPS\_ECUC\_02133] [upperMultiplicity](#page-47-0) of a multipleConfigurationContainer [TPS\_ECUC\_02140] Mandatory configuration of CddConfigSet for post build configured CDD

[TPS\_ECUC\_02080] "LTAffectsPB" affection

[\[constr\\_5509\]](#page-34-7) Value of [postBuildVariantMultiplicity](#page-49-0) if [postBuildVariantSupport](#page-33-2) is

[\[constr\\_5510\]](#page-34-8) Value of [postBuildVariantValue](#page-49-2) if [postBuildVariantSupport](#page-33-2) is set to

[\[constr\\_5512\]](#page-82-2) postBuildVariantValue attribute of [symbolicNameValue](#page-59-1) parameters

[\[constr\\_5521\]](#page-82-4) [multiplicityConfigClass](#page-49-3) attribute of [symbolicNameValue](#page-59-1) parameters [\[constr\\_5522\]](#page-82-5) postBuildVariantMultiplicity attribute of [symbolicNameValue](#page-59-1) parame-

**Table D.24: Added Constraints in 4.2.1**

[\[constr\\_5502\]](#page-127-4) Introduction of new [EcucParameterValue](#page-125-1)s of type [EcucFunctionNameDef](#page-68-3) at

**Table D.25: Changed Constraints in 4.2.1**

[constr\_5501] [EcucParameterValue](#page-125-1)s and [EcucAbstractReferenceValue](#page-131-1)s in [EcucCon-](#page-120-3)

**Table D.26: Deleted Constraints in 4.2.1**

[\[TPS\\_ECUC\\_08054\]](#page-124-4) Semantic of an optional parameter that is not present in the ECU Configura-

**Table D.27: Added Traceables in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[tainerValue](#page-120-3)s that exist in multiple configuration sets [constr\_5503] [symbolicNameValue](#page-59-1) parameters in post-build configuration sets

<span id="page-259-2"></span>**D.8 Change History between AUTOSAR R4.2.2 against R4.2.1**

[\[constr\\_5520\]](#page-82-3) [valueConfigClass](#page-50-0) attribute of [symbolicNameValue](#page-59-1) parameters

[\[constr\\_5514\]](#page-52-5) Applicability of the [multiplicityConfigClass](#page-49-3) attribute

[\[constr\\_5523\]](#page-55-2) Allowed [configClass](#page-52-0)es for paired [configVariant](#page-52-1)s

[\[constr\\_3092\]](#page-55-0) Usage of [configVariant](#page-52-1) and [configClass](#page-52-0) attributes [\[constr\\_5500\]](#page-38-3) Applicability of the [multiplicityConfigClass](#page-37-3) attribute

[\[constr\\_5504\]](#page-38-4) Removing an instance of the [EcucContainerDef](#page-37-0) at post-build time

set to false

false

ters

<span id="page-259-0"></span>**D.7.5 Changed Constraints in 4.2.1**

[\[constr\\_3091\]](#page-52-2) Multiplicity of [valueConfigClass](#page-50-0)

post-build time

<span id="page-259-1"></span>**D.7.6 Deleted Constraints in 4.2.1**

<span id="page-259-3"></span>**D.8.1 Added Traceables in 4.2.2**

<span id="page-259-4"></span>**D.8.2 Changed Traceables in 4.2.2**

**Id Heading**

260 of 292

[\[TPS\\_ECUC\\_08053\]](#page-28-2) AUTOSAR release version in VSMD

tion Value description

**Id Heading**

**Id Heading**

**Id Heading**

[\[TPS\\_ECUC\\_01001\]](#page-220-0) [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) of modules in the VSMD

[\[TPS\\_ECUC\\_02108\]](#page-137-0) Rule for the creation of #define symbols in the header file for parameters

[\[TPS\\_ECUC\\_03027\]](#page-132-0) [EcucReferenceValue](#page-132-1) provides the mechanism to reference model ele-

[\[TPS\\_ECUC\\_03033\]](#page-134-1) [EcucInstanceReferenceValue](#page-135-1) provides the mechanism to reference an

[\[TPS\\_ECUC\\_03034\]](#page-125-3) Each parameter in an ECU Configuration Value description shall have a

[\[TPS\\_ECUC\\_06008\]](#page-223-1) [lowerMultiplicity](#page-47-1) and [upperMultiplicity](#page-47-0) of elements in the VSMD

**Table D.28: Changed Traceables in 4.2.2**

[\[constr\\_3200\]](#page-48-3) Restriction on values of [EcucDefinitionElement](#page-46-2).[relatedTraceItem](#page-47-4) in the

[\[constr\\_3217\]](#page-136-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table D.29: Added Constraints in 4.2.2**

[\[constr\\_5507\]](#page-34-6) Value of [EcucContainerDef](#page-37-0).[postBuildVariantMultiplicity](#page-37-1) if [post-](#page-33-2)

[\[constr\\_5509\]](#page-34-7) Value of [postBuildVariantMultiplicity](#page-49-0) if [postBuildVariantSupport](#page-33-2) is

[\[constr\\_5510\]](#page-34-8) Value of [postBuildVariantValue](#page-49-2) if [postBuildVariantSupport](#page-33-2) is set to

**Table D.30: Changed Constraints in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[constr\\_5505\]](#page-93-6) Configuration class of the elements of the [EcucQueryExpression](#page-92-1) [\[constr\\_5506\]](#page-39-3) Applicability of [postBuildVariantMultiplicity](#page-37-1) attribute

[BuildVariantSupport](#page-33-2) is set to false

with the [symbolicNameValue](#page-59-1) set to TRUE

[\[TPS\\_ECUC\\_02072\]](#page-62-2) Signed [EcucIntegerParamDef](#page-63-2) value range

ments that are [Referrable](#page-284-0)

instance of a prototype

value

<span id="page-260-0"></span>**D.8.3 Deleted Traceables in 4.2.2**

<span id="page-260-1"></span>**D.8.4 Added Constraints in 4.2.2**

VSMD

defined

<span id="page-260-2"></span>**D.8.5 Changed Constraints in 4.2.2**

[\[constr\\_3022\]](#page-35-3) [EcucModuleDef](#page-33-0) category restriction [\[constr\\_3023\]](#page-191-2) Usage of [apiServicePrefix](#page-33-5)

set to false

false

<span id="page-260-3"></span>**D.8.6 Deleted Constraints in 4.2.2**

**Id Heading**

**Id Heading**

none

none

261 of 292

<span id="page-261-0"></span>**D.9 Change History between AUTOSAR R4.3.0 against R4.2.2**

[\[TPS\\_ECUC\\_02147\]](#page-112-1) Introducing new post build variants at post build configuration time

[\[TPS\\_ECUC\\_06083\]](#page-65-5) Attribute [EcucFloatParamDef](#page-64-3).[min](#page-65-0).[intervalType](#page-278-1) is not defined [\[TPS\\_ECUC\\_06084\]](#page-65-6) Attribute [EcucFloatParamDef](#page-64-3).[max](#page-65-1).[intervalType](#page-278-1) is not defined

[\[TPS\\_ECUC\\_06086\]](#page-180-2) Relevance of the order of [MetaDataItem](#page-179-0)s of an [MetaDataType](#page-178-0)

[\[TPS\\_ECUC\\_06082\]](#page-65-4) Definition of interval type for [EcucFloatParamDef](#page-64-3).[min](#page-65-0) and [EcucFloat-](#page-64-3)

**Table D.31: Added Traceables in 4.3.0**

[\[TPS\\_ECUC\\_08042\]](#page-224-4) The value of the [EcucModuleDef](#page-33-0).[postBuildVariantSupport](#page-33-2) attribute in the VSMD in case it is set to true in the StMD

**Table D.32: Changed Traceables in 4.3.0**

[\[constr\\_3228\]](#page-81-5) [EcucSymbolicNameReferenceDef](#page-82-0) presupposes [requiresSymbolic-](#page-74-5)

[\[constr\\_3233\]](#page-57-5) [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [valueConfig-](#page-50-0)[Class](#page-50-0) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0) [\[constr\\_3234\]](#page-58-1) [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [multiplicity-](#page-49-3)[ConfigClass](#page-49-3) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0) [\[constr\\_3235\]](#page-39-1) [EcucModuleDef](#page-33-0) that relies on [EcucContainerDef](#page-37-0)s with [multiplicityCon](#page-49-3)[figClass](#page-49-3) set to [Link](#page-54-2)/[PostBuild](#page-54-3) of another [EcucModuleDef](#page-33-0) [\[constr\\_3236\]](#page-57-3) [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [postBuildVari-](#page-49-2)

[\[constr\\_3237\]](#page-57-4) [EcucModuleDef](#page-33-0) that relies on [EcucCommonAttributes](#page-49-1) with [postBuildVari](#page-49-0)[antMultiplicity](#page-49-0) set to true of another [EcucModuleDef](#page-33-0) [\[constr\\_3238\]](#page-39-2) [EcucModuleDef](#page-33-0) that relies on [EcucContainerDef](#page-37-0) with [postBuildVariant-](#page-37-1)

[\[constr\\_3307\]](#page-169-2) ShortNames of [PredefinedVariant](#page-284-1)s referenced by [EcucPostBuildVari-](#page-169-1)

**Table D.33: Added Constraints in 4.3.0**

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

— AUTOSAR CONFIDENTIAL —

[antValue](#page-49-2) set to true of another [EcucModuleDef](#page-33-0)

[Multiplicity](#page-37-1) set to true of another [EcucModuleDef](#page-33-0)

[\[TPS\\_ECUC\\_02145\]](#page-81-3) Attribute [requiresSymbolicNameValue](#page-74-5) [\[TPS\\_ECUC\\_02146\]](#page-81-4) Symbolic Name Reference properties

[ParamDef](#page-64-3).[max](#page-65-1)

[\[TPS\\_ECUC\\_06085\]](#page-180-1) Ordering of [MetaDataItem](#page-179-0)s of an [MetaDataType](#page-178-0)

<span id="page-261-1"></span>**D.9.1 Added Traceables in 4.3.0**

<span id="page-261-2"></span>**D.9.2 Changed Traceables in 4.3.0**

<span id="page-261-3"></span>**D.9.3 Deleted Traceables in 4.3.0**

<span id="page-261-4"></span>**D.9.4 Added Constraints in 4.3.0**

[antRef](#page-169-1)s

[NameValue](#page-74-5) set to true

**Id Heading**

none

262 of 292

**Id Heading**

**Id Heading**

<span id="page-262-0"></span>**D.9.5 Changed Constraints in 4.3.0**

defined

<span id="page-262-1"></span>**D.9.6 Deleted Constraints in 4.3.0**

<span id="page-262-3"></span>**D.10.1 Added Traceables in 4.3.1**

<span id="page-262-4"></span>**D.10.2 Changed Traceables in 4.3.1**

<span id="page-262-5"></span>**D.10.3 Deleted Traceables in 4.3.1**

<span id="page-262-6"></span>**D.10.4 Added Constraints in 4.3.1**

<span id="page-262-7"></span>**D.10.5 Changed Constraints in 4.3.1**

**Number Heading**

**Number Heading**

[\[constr\\_3217\]](#page-136-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table D.34: Changed Constraints in 4.3.0**

<span id="page-262-2"></span>**D.10 Change History between AUTOSAR R4.3.0 against R4.3.1**

**Table D.35: Added Traceables in 4.3.1**

**Table D.36: Changed Traceables in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06087\]](#page-64-0) INF and -INF allowed as defaultValue in EcucFloatParamDef

[\[TPS\\_ECUC\\_06074\]](#page-139-0) Invalid configuration due to symbolic name values

**Id Heading**

none

none

none

none

263 of 292

<span id="page-263-0"></span>**D.10.6 Deleted Constraints in 4.3.1**

none

264 of 292

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

<span id="page-264-0"></span>**E Mentioned Class Tables**

[Element,](#page-281-0) [Referrable](#page-284-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

*Class* **ARPackage**

<span id="page-264-4"></span>element [PackageableEle](#page-281-0) [ment](#page-281-0)

265 of 292

ARElements.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Packageable](#page-281-0)

<span id="page-264-1"></span>**Table E.1: ARElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* AUTOSAR package, allowing to create top level packages to structure the contained

This is an extended version of MSR's SW-SYSTEM.

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement, [Identifiable,](#page-275-0)

<span id="page-264-3"></span>arPackage [ARPackage](#page-264-1) \* aggr This represents a sub package within an

ARPackages are open sets. This means that in a file based description system multiple files can be used to partially describe the contents of a package.

package hierarchy.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

\* aggr Elements that are part of this package

xml.sequenceOffset=20

ARPackage, thus allowing for an unlimited

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

vh.latestBindingTime=blueprintDerivationTime

directly in the scope of describing specific meta-model semantics.

<span id="page-264-2"></span>element (except for packages of course).

This is the basis for all relative references within the package. The base needs to be selected according to the base attribute within the

ReferenceBase \* aggr This denotes the reference bases for the package.

references.

<span id="page-265-0"></span>**Table E.2: ARPackage**

element. This administration information is to be treated as meta-data such as revision id or state of the file. There are basically four kinds of meta-data

• Revision information covering e.g. revision number, state, release date,

[DocRevision](#page-271-0) \* aggr This allows to denote information about the

language LEnum 0..1 attr This attribute specifies the master language of the

— AUTOSAR CONFIDENTIAL —

changes. Note that this information can be given in general as well as related

current revision of the object. Note that

logged here. The entries shall be sorted

current version is denoted first.

information about previous revisions can also be

descendant by date in order to reflect the history. Therefore the most recent entry representing the

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=50; xml.type Element=false; xml.typeWrapperElement=false

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

are derived from. In particular in case of inconsistencies, the information in the master

language is priority.

**Tags:** xml.sequenceOffset=20

*Note* AdminData represents the ability to express administrative information for an

• The language and/or used languages.

• Document meta-data specific for a company

to a particular company.

*Attribute Type Mul. Kind Note*

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

<span id="page-265-1"></span>referenceB

*Class* **AdminData**

*Base* ARObject

docRevisio n (ordered)

266 of 292

*Package* M2::MSR::AsamHdo::AdminData

ase

not represented by the standard model. It can be

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=60; xml.type Element=false; xml.typeWrapperElement=false

provided in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlainText. The content of each entry can be used for illustration of the language. The used language itself depends on

utilized to keep e.g. tool specific data.

0..1 aggr This property specifies the languages which are

the language attribute in the entry.

**Tags:** xml.sequenceOffset=30

sdg Sdg \* aggr This property allows to keep special data which is

<span id="page-266-0"></span>**Table E.3: AdminData**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstance

generic form of an instance ref. Refer to the superclass notes for more details.

begins.

<span id="page-266-1"></span>**Table E.4: AnyInstanceRef**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in

**Table E.5: AssemblySwConnector**

— AUTOSAR CONFIDENTIAL —

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Stereotypes:** atpDerived

AtpFeature \* ref This is one step in the navigation path specified by the instance ref.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most

base AtpClassifier 1 ref This is the base from which navigation path

target AtpFeature 1 ref This is the target of the instance ref.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

the context of a CompositionSwComponentType.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable,](#page-284-0) [SwConnector](#page-286-1)

usedLangu ages

contextEle ment

267 of 292

MultiLanguageP

lainText

*Class* **AnyInstanceRef**

Ref

*Base* ARObject,AtpInstanceRef

*Class* **AssemblySwConnector**

provider AbstractProvide

requester AbstractRequire

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

dPortPrototype

dPortPrototype

*Class* **BswImplementation**

arRelease Version

<span id="page-267-1"></span>preconfigur edConfigur ation

<span id="page-267-2"></span>recommen dedConfig uration

268 of 292

*Attribute Type Mul. Kind Note*

RevisionLabelSt

[EcucModuleCo](#page-110-0) [nfigurationValue](#page-110-0)

[EcucModuleCo](#page-110-0) [nfigurationValue](#page-110-0)

ring

behavior BswInternalBeh avior

[s](#page-110-0)

[s](#page-110-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation *Note* Contains the implementation specific information in addition to the generic

**Tags:** atp.recommendedPackage=BswImplementations *Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) Implementation, [MultilanguageReferrable,](#page-279-0) [PackageableElement,](#page-281-0) [Referrable](#page-284-0)

different BswImplementations referring to the same BswBehavior.

<span id="page-267-0"></span>specification (BswModuleDescription and BswBehavior). It is possible to have several

1 attr Version of the AUTOSAR Release on which this

defined by AUTOSAR.

1 ref The behavior of this implementation.

BswBehavior

\* ref Reference to the set of preconfigured (i.e. fixed)

several modules, more than one

implementation is based. The numbering contains three levels (major, minor, revision) which are

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation.

If the BswImplementation represents a cluster of

EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at

configuration values for this module or module

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

most one such element can be referred.

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

cluster.

— AUTOSAR CONFIDENTIAL —

• since ARElement cannot be splitted, but we want supply the implementation later, the BswImplementation is not aggregated in

several times on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation

specific API name is generated as follows:

<vendorApiInfix>\_<API name from SWS>.

implementer is 123 and the implementer chose a

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for

• the vendor specific EcucModuleDef used in this BswImplementation if it represents a

BswImplementation if it represents a cluster

• several EcucModuleDefs used in this

• one or no EcucModuleDefs used in this BswImplementation if it represents a library

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Tags:** xml.roleWrapperElement=true

E.g. assuming that the vendorId of the

modules with upper multiplicity =1.

See also SWS\_BSW\_00102.

single module

of modules

<span id="page-268-0"></span>**Table E.6: BswImplementation**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.xsd.customType=C-IDENTIFIER; xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*;

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* This datatype represents a string, that follows the rules of C-identifiers.

[EcucModuleDef](#page-33-0) \* ref Reference to

vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS will translate to

<ModuleName>\_<vendorId>\_

Can\_123\_v11r456\_Write.

[Identifier](#page-277-0) 0..1 attr In driver modules which can be instantiated

vendorApiI

<span id="page-268-1"></span>vendorSpe cificModule

*Primitive* **CIdentifier**

269 of 292

Types

xml.xsd.type=string

*Attribute Datatype Mul. Kind Note*

Def

nfix

used to define the value of the identifier if the CIdentifier in question is part of a blueprint.

String 0..1 attr This attribute represents a pattern which shall be

**Table E.7: CIdentifier**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn

SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical structures of

CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [PackageableElement,](#page-281-0)

RTE.

\* aggr The instantiated components that are part of this composition. The aggregation of

aware: if the conditional existence of

SwComponentPrototype is subject to variability with the purpose to support the conditional

SwComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by the

existence of a SwComponentPrototype. Please be

The aggregation is marked as atpSplitable in order to allow the addition of service components to the

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier for filling the internal structure.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ECU extract during the ECU integration.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

are typed by SwComponentTypes) as well as SwConnectors for primarily connecting

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base* [ARElement,](#page-264-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

software-components can be created.

[Referrable,](#page-284-0) SwComponentType *Attribute Type Mul. Kind Note*

component [SwComponentP](#page-285-1) [rototype](#page-285-1)

270 of 292

For more details refer to TPS\_StandardizationTemplate.

<span id="page-269-0"></span>**Tags:** xml.attribute=true

namePatte

*Class* **CompositionSwComponentType**

rn

establish a connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType. Details are

The aggregation of SwConnectors is subject to variability with the purpose to support variant data

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with

ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

AssemblySwConnectors between ApplicationSwComponentTypes and

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

not impacting compatibility.

**Stereotypes:** atpSplitable

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=dataTypeMapping

\* ref Reference to the ConstantSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the used ApplicationDataTypes in

be applied for initValues of PPortComSpecs and

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the

ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponentTypes.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Tags:** atp.Splitkey=constantValueMapping

refined by subclasses.

connector [SwConnector](#page-286-1) \* aggr SwConnectors have the principal ability to

constantVa lueMappin

dataTypeM apping

271 of 292

ConstantSpecifi cationMappingS

DataTypeMappi

et

ngSet

g

flow.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

\* aggr This allows to define instantiation specific

instance specific scheduling.

in question was released

**Tags:** xml.sequenceOffset=80

document or document fragment.

0..1 attr This attribute represents the version number of the

0..1 attr This attribute represents the version number of the first predecessor of the object.

0..1 attr This attribute represents the version number of the second predecessor of the object.

> This attribute is used if the object is the result of a merge process in which two branches are merged

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

in to one new revision.

**Tags:** xml.sequenceOffset=60

organization who issued the current revision of the

modification in comparison to its predecessor.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=100; xml.type Element=false; xml.typeWrapperElement=false

Point.shortLabel

<span id="page-271-0"></span>**Table E.8: CompositionSwComponentType**

*Note* This meta-class represents the ability to maintain information which relates to revision

date DateTime 1 attr This specifies the date and time, when the object

Modification \* aggr This property represents one particular

object.

— AUTOSAR CONFIDENTIAL —

<span id="page-271-2"></span>issuedBy String 0..1 attr This is the name of an individual or an

properties for RTE Events, in particular for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel, variation

vh.latestBindingTime=codeGenerationTime

instantiatio nRTEEven tProps

InstantiationRT EEventProps

*Package* M2::MSR::AsamHdo::AdminData

management of documents or objects.

**Tags:** xml.sequenceOffset=20

*Attribute Type Mul. Kind Note*

RevisionLabelSt

RevisionLabelSt

RevisionLabelSt

ring

ring

ring

*Class* **DocRevision**

*Base* ARObject

modificatio

<span id="page-271-1"></span>revisionLa

revisionLa belP1

revisionLa belP2

272 of 292

bel

n

the current file according to the configuration management plan. It is a NameToken until

possible states are standardized.

\* aggr This is the context of the particular documentation.

0..1 aggr This is the content of the documentation related to

**Tags:** xml.sequenceOffset=200

the specified contexts.

**Tags:** xml.sequenceOffset=50

state NameToken 0..1 attr The attribute state represents the current state of

<span id="page-272-0"></span>**Table E.9: DocRevision**

*Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

**Table E.10: Documentation**

*Note* Possible configuration classes for the AUTOSAR configuration parameters.

Link Link Time: parts of configuration are delivered from another object code file

PostBuild PostBuildTime: after compilation a configuration parameter can be changed.

PreCompile PreCompile Time: after compilation a configuration parameter can not be changed

**Table E.11: EcucConfigurationClassEnum**

— AUTOSAR CONFIDENTIAL —

PublishedInformation is used to specify the fact that certain information is fixed

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

documentation. Standalone means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects and instances.

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1 *Note* This meta-class represents the ability to handle a so called standalone

**Tags:** atp.recommendedPackage=Documentations

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

even before the pre-compile stage.

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

PredefinedChap

*Enumeration* **EcucConfigurationClassEnum**

any more.

*Class* **Documentation**

context Documentation Context

ter

*Literal Description*

documenta tionConten

Published Information

273 of 292

t

*Enumeration* **EcucConfigurationVariantEnum**

*Literal Description*

*Class* **Frame (abstract)**

Preconfigured Configuration

Recommended Configuration

VariantLink Time

VariantPost Build

VariantPre Compile

frameLeng

pduToFra meMappin

274 of 292

th

g

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

Recommended configuration for a module.

LinkTime and PostBuild configuration parameters.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=6

pure Layout of a frame sent on a channel.

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

PduToFrameMa

pping

configuration parameters.

LinkTime configuration parameters.

*Note* Specifies the possible Configuration Variants used for AUTOSAR BSW Modules.

Preconfigured (i.e. fixed) configuration which cannot be changed.

Specifies that the BSW Module implementation may use PreCompileTime and

Specifies that the BSW Module implementation may use PreCompileTime,

Specifies that the BSW Module implementation uses only PreCompileTime

<span id="page-273-0"></span>**Table E.12: EcucConfigurationVariantEnum**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* Data frame which is sent over a communication medium. This element describes the

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

Integer 1 attr The used length (in bytes) of the referencing

variable.

**Table E.13: Frame**

— AUTOSAR CONFIDENTIAL —

(e.g. FlexRay).

\* aggr A frames layout as a sequence of Pdus.

**Stereotypes:** atpVariation

frame. Should not be confused with a static byte length reserved for each frame by some platforms

The frameLength of zero bytes is allowed.

atpVariation: The content of a frame can be

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Tags:** vh.latestBindingTime=postBuild

*Class* **FrameTriggering (abstract)**

pduTrigger

hwElement Connectio

275 of 292

n

*Class* **HwElement**

ing

channel, on which it is sent.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

**Tags:** atp.recommendedPackage=HwElements

defined in HwCategory.

*Attribute Type Mul. Kind Note*

HwElementCon

nector

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* The FrameTriggering describes the instance of a frame sent on a channel and defines

frame [Frame](#page-273-0) 1 ref One frame can be triggered several times, e.g. on

framePort FramePort \* ref References to the FramePort on every ECU of the

cluster the fan-out/in is handled by the Bus interface.

*Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

<span id="page-274-1"></span>the manner of triggering (timing information) and identification of a frame on the

For the same frame, if FrameTriggerings exist on more than one channel of the same

completely defined.

**Stereotypes:** atpVariation

\* aggr This represents one particular connection between two hardware elements.

**Stereotypes:** atpVariation

xml.sequenceOffset=110

**Tags:** vh.latestBindingTime=systemDesignTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

[PduTriggering](#page-282-0) \* ref This reference provides the relationship to the

XCP Pdus.

<span id="page-274-0"></span>**Table E.14: FrameTriggering**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of hardware are distinguished by the category. This category determines the applicable attributes. The possible categories and attributes are

*Base* [ARElement,](#page-264-2) ARObject, CollectableElement, HwDescriptionEntity, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [PackageableElement,](#page-281-0) [Referrable](#page-284-0)

— AUTOSAR CONFIDENTIAL —

different channels. If a frame has no frame

triggering, it won't be sent at all. A frame triggering has assigned exactly one frame, which it triggers.

system which sends and/or receives the frame.

References for both the sender and the receiver side shall be included when the system is

PduTriggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be defined for NmPdus and

**Tags:** vh.latestBindingTime=postBuild

connection facilities of a hardware element. Note that hardware element has no pins but only

**Tags:** vh.latestBindingTime=systemDesignTime

hw elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is

**Tags:** vh.latestBindingTime=systemDesignTime

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

applicability of constraints.

identifiable object.

not supported (at any hierarchy level).

HwPinGroup \* aggr This aggregation is used to describe the

<span id="page-275-0"></span>**Table E.15: HwElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

> borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

pingroups.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-275-2"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData [AdminData](#page-265-0) 0..1 aggr This represents the administrative data for the

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=90

[HwElement](#page-274-0) \* ref This association is used to establish hierarchies of

hwPinGrou

nestedEle ment

*Class* **Identifiable (abstract)**

<span id="page-275-1"></span>desc MultiLanguage

276 of 292

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

p

defining a model element (e.g. the ECU

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

**Table E.16: Identifiable**

— AUTOSAR CONFIDENTIAL —

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

annotation Annotation \* aggr Possibility to provide additional notes while

<span id="page-276-1"></span>uuid String 0..1 attr The purpose of this attribute is to provide a

<span id="page-276-0"></span>introductio

277 of 292

Documentation

Block

n

notes.

*Primitive* **Identifier**

namePatte

dynamicAr raySizePro

subElemen t (ordered)

symbolPro

278 of 292

ps

file

rn

<span id="page-277-0"></span>Types

*Attribute Datatype Mul. Kind Note*

*Class* **ImplementationDataType**

correspond to a typedef in C-code.

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

Implementation DataTypeEleme

nt

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical programming languages define for their Identifiers.

This datatype represents a string, that can be used as a c-Identifier.

**Tags:** xml.xsd.customType=IDENTIFIER; xml.xsd.maxLength=128;

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*; xml.xsd.type=string

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* [ARElement,](#page-264-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-277-1"></span>**Table E.17: Identifier**

AutosarDataType, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

String 0..1 attr Specifies the profile which the array will follow in

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

String 0..1 attr This attribute represents a pattern which shall be

For more details refer to TPS\_StandardizationTemplate.

**Tags:** xml.attribute=true

used to define the value of the identifier if the identifier in question is part of a blueprint.

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

\* aggr Specifies an element of an array, struct, or union

AUTOSAR toolchain is supposed to trigger data

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-278-2"></span>**Table E.18: ImplementationDataType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

**Table E.19: IntervalTypeEnum**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

E]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN; xml.xsd.type=string

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariationPoint but has the additional attribute intervalType.

> **Tags:** xml.xsd.customType=LIMIT-VALUE; xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9][0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([e

> > **Table E.20: Limit**

*Note* This meta-class represents the ability to express a formula in a documentation. The

available, they need to be consistent. The rendering system can use the

— AUTOSAR CONFIDENTIAL —

<span id="page-278-5"></span>formula can be expressed by various means. If more than one representation is

0..1 attr This specifies the type of the interval. If the

**Tags:** xml.attribute=true

as "CLOSED".

attribute is missing the interval shall be considered

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

type definitions.

typeEmitte

*Enumeration* **IntervalTypeEnum**

*Literal Description*

*Primitive* **Limit**

<span id="page-278-1"></span>intervalTyp

279 of 292

e

<span id="page-278-0"></span>Types

[m](#page-278-2)

*Class* **MlFormula**

Types

*Note* This enumerator specifies the type of an interval.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

*Attribute Datatype Mul. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::Formula

representation which is most appropriate. *Base* ARObject, DocumentViewSelectable, Paginateable

*Attribute Type Mul. Kind Note*

[IntervalTypeEnu](#page-278-2)

<span id="page-278-3"></span>closed The area is limited by the value given. The value itself is included.

<span id="page-278-4"></span>open The area is limited by the value given. The value itself is not included.

r

Caption 0..1 aggr This element specifies the identification or

lGraphic LGraphic \* aggr This represents a formula as an embedded figure.

heading of a formula.

math-processor.

**Tags:** xml.sequenceOffset=20

0..1 aggr this rpresents the semantic and mathematical

**Tags:** xml.sequenceOffset=80

0..1 aggr this is the TeX representation of TeX formula. A

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

0..1 aggr This specifies the long name of the object. Long

name is targeted to human readers and acts like a

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

0..1 aggr this represents a formula using only text and

xml.sequenceOffset=30

LaTeX processor.

approprate.

namespace borders). They also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In

headline.

**Table E.22: MultilanguageReferrable**

— AUTOSAR CONFIDENTIAL —

<span id="page-279-0"></span>**Table E.21: MlFormula**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to

particular it does not contain other Referrables.

descriptions which are processed by a

**Tags:** xml.roleWrapperElement=false;

TeX formula can be processed by a TeX or a

white-space. It can be used to denote the formula in a kind of pseudo code or whatever appears

formulaCa ption

genericMat

MultiLanguageP

lainText

texMath MultiLanguageP lainText

verbatim MultiLanguageV erbatim

*Class* **MultilanguageReferrable (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-284-0)

ongName

<span id="page-279-1"></span>longName MultilanguageL

280 of 292

h

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* This is a Pdu of the Transport Layer. The main purpose of the TP Layer is to segment

*Base* ARObject, CollectableElement, FibexElement, IPdu, [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

**Table E.23: NPdu**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

\* aggr This optional aggregation is used to describe

NmPdu does not aggregate any

or Nid are used.

Boolean 0..1 attr Defines if the Pdu contains NM Vote information.

Integer 0..1 attr AUTOSAR COM is filling not used areas of an Pdu

true.

**Table E.24: NmPdu**

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr Defines if the Pdu contains NM Data. If the

NmUserData that is transmitted in the NmPdu. The counting of the startPosition starts at the beginning of the NmPdu regardless whether Cbv

ISignalToIPduMappings it still may contain

nmDataInformation attribute shall be ignored.

with this bit-pattern. This attribute can only be used if the nmDataInformation attribute is set to

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

ISignalToIPduMapping exists then the

UserData that is set via Nm\_SetUserData(). If the

*Class* **NPdu**

*Class* **NmPdu**

iSignalToI PduMappi

nmDataInf ormation

nmVoteInf ormation

unusedBit Pattern

281 of 292

ng

*Note* Network Management Pdu

ISignalToIPduM

apping

<span id="page-280-1"></span>and reassemble IPdus.

*Attribute Type Mul. Kind Note* – – – – –

**Tags:** atp.recommendedPackage=Pdus

<span id="page-280-0"></span>**Tags:** atp.recommendedPackage=Pdus

[PackageableElement,](#page-281-0) [Pdu,](#page-281-2) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

[Referrable,](#page-279-0) [PackageableElement,](#page-281-0) [Pdu,](#page-281-2) [Referrable](#page-284-0)

*Class* **atpMixedString NumericalValueVariationPoint**

Expression, SwSystemconstDependentFormula

*Attribute Type Mul. Kind Note* – – – – –

*Class* **PackageableElement (abstract)**

*Class* **Pdu (abstract)**

282 of 292

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-281-2"></span>[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

Points

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariation

*Note* This class represents an attribute value variation point for Numerical attributes.

Note that this class might be used in the extended meta-model only. *Base* ARObject, AbstractNumericalVariationPoint, AttributeValueVariationPoint, Formula

<span id="page-281-1"></span><span id="page-281-0"></span>**Table E.25: NumericalValueVariationPoint**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base* ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

**Table E.26: PackageableElement**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

length Integer 0..1 attr Pdu length in bytes. In case of dynamic length

**Table E.27: Pdu**

— AUTOSAR CONFIDENTIAL —

IPdus (containing a dynamical length signal), this value indicates the maximum data length. It should be noted that in former AUTOSAR

releases (Rel 2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1)

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

this parameter was defined in bits.

The Pdu length of zero bytes is allowed.

*Note* Collection of all Pdus that can be routed through a bus interface.

is defined. One I-Pdu can be triggered on different channels (PduR fan-out). The Pdu routing by the PduR is only allowed for subclasses of IPdu.

Nevertheless is the reference to the Pdu element necessary since the PduTriggering element is also

system which sends and/or receives the I-PDU.

References for both the sender and the receiver side shall be included when the system is

ISignalTriggerings that are implemented by the PduTriggering. The reference is optional since no ISignalTriggering can be defined for DCM and

TriggerIPduSendConditions evaluate to true (AND associated) the Com\_TriggerIPDUSend API shall

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

used to specify the sending and receiving

connections to EcuPorts.

completely defined.

Multiplexed Pdus.

be called.

**Table E.28: PduTriggering**

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpVariation

API call. Only if all defined

**Tags:** vh.latestBindingTime=postBuild

\* aggr Defines the trigger for the Com\_TriggerIPDUSend

\* ref This reference provides the relationship to the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* The PduTriggering describes on which channel the IPdu is transmitted. The Pdu routing by the PduR is only allowed for subclasses of IPdu.

<span id="page-282-0"></span>Depending on its relation to entities such channels and clusters it can be

iPdu [Pdu](#page-281-2) 1 ref Reference to the Pdu for which the PduTriggering

iPduPort IPduPort \* ref References to the IPduPort on every ECU of the

unambiguously deduced whether a fan-out is handled by the Pdu router or the Bus

If the fan-out is specified between different clusters it shall be handled by the Pdu Router. If the fan-out is specified between different channels of the same cluster it

*Class* **PduTriggering**

iSignalTrig gering

triggerIPdu SendCondi

tion

283 of 292

Interface.

shall be handled by the Bus Interface.

*Attribute Type Mul. Kind Note*

ISignalTriggerin

TriggerIPduSen dCondition

g

*Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Class* **PostBuildVariantCondition**

*Base* ARObject

matchingC riterion

compuMet hod

284 of 292

*Base* ARObject

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

shall all match to bind the variation point.

*Attribute Type Mul. Kind Note*

[PostBuildVarian](#page-283-1) [tCriterion](#page-283-1)

*Class* **PostBuildVariantCriterion**

In other words binding can be represented by

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

[Referrable,](#page-279-0) [PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mul. Kind Note*

*Class* **PostBuildVariantCriterionValue**

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

(criterion1 == value1) && (condition2 == value2) ...

*Note* This class specifies the value which must be assigned to a particular variant criterion

value Integer 1 attr This is the particular value of the post-build variant

**Table E.29: PostBuildVariantCondition**

*Base* [ARElement,](#page-264-2) ARObject, AtpDefinition, CollectableElement, [Identifiable,](#page-275-0) [Multilanguage](#page-279-0)

**Table E.30: PostBuildVariantCriterion**

criterion in order to bind the variation point. If multiple criterion/value pairs are

the value is set like it is.

**Tags:** xml.sequenceOffset=30

*Note* This class specifies a the value which must be assigned to a particular variant

specified, they all must must match to bind the variation point.

annotation Annotation \* aggr This provides the ability to add information why

— AUTOSAR CONFIDENTIAL —

CompuMethod 1 ref The compuMethod specifies the possible values

criterion.

<span id="page-283-0"></span>in order to bind the variation point. If multiple criterion/value pairs are specified, they

1 ref This is the criterion which needs to match the value in order to make the

**Stereotypes:** atpVariation

PostbuildVariantCondition to be true.

<span id="page-283-1"></span>**Tags:** vh.latestBindingTime=preCompileTime

<span id="page-283-2"></span>for the variant criterion serving as an enumerator.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

value Integer 1 attr This is the particular value of the post-build variant

<span id="page-284-1"></span>**Table E.31: PostBuildVariantCriterionValue**

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and post-build variant criterion values aggregated within all

*Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

<span id="page-284-0"></span>**Table E.32: PredefinedVariant**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

— AUTOSAR CONFIDENTIAL —

*Note* Instances of this class can be referred to by their identifier (while adhering to

referenced system constant value sets and post build variant criterion value sets plus

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:** atp.recommendedPackage=PredefinedVariants

the value sets of the included variants.

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

[PredefinedVaria](#page-284-1)

PostBuildVarian tCriterionValueS

[SwSystemconst](#page-286-0) [antValueSet](#page-286-0)

namespace borders).

*Attribute Type Mul. Kind Note*

*Class* **Referrable (abstract)**

*Base* ARObject

[nt](#page-284-1)

et

variantCrit erion

includedVa riant

postBuildV ariantCriter ionValueS

swSystem constantVa lueSet

285 of 292

et

[PostBuildVarian](#page-283-1) [tCriterion](#page-283-1)

*Class* **PredefinedVariant**

criterion.

**Stereotypes:** atpVariation

1 ref This association selects the variant criterion whose value is specified.

**Tags:** xml.sequenceOffset=10

\* ref The associated variants are considered part of

\* ref This is the postBuildVariantCriterionValueSet

\* ref This ist the set of Systemconstant Values

of the referencing PredefinedVariant. Nevertheless the included variants might be included in several predefined variants.

contributing to the predefinded variant.

contributing to the predefined variant.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

this PredefinedVariant. This means the settings of the included variants are included in the settings

xml.sequenceOffset=20

**Tags:** vh.latestBindingTime=preCompileTime

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

<span id="page-285-0"></span>shortName [Identifier](#page-277-0) 1 attr This specifies an identifying shortName for the

<span id="page-285-3"></span>**Table E.33: Referrable**

*Note* This expresses the abstract needs that a Software Component or Basic Software

Module has on the configuration of an AUTOSAR Service to which it will be

<span id="page-285-2"></span>**Table E.34: ServiceNeeds**

Instances of this class are only to be created in ECU Configuration phase for the

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

connected. "Abstract needs" means that the model abstracts from the Configuration

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Parameters of the underlying Basic Software. *Base* ARObject, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

[PackageableElement,](#page-281-0) [Referrable,](#page-284-0) SwComponentType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

*Note* Role of a software component within a composition.

specific purpose of the service configuration.

*Note* ServiceSwComponentType is used for configuring services for a given ECU.

*Base* [ARElement,](#page-264-2) ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

<span id="page-285-1"></span>**Table E.35: ServiceSwComponentType**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Class* **SwComponentPrototype**

[Referrable](#page-284-0)

286 of 292

*Class* **ServiceSwComponentType**

shortName Fragment

ShortNameFrag

*Class* **ServiceNeeds (abstract)**

ment

reference.

1 tref Type of the instance.

<span id="page-286-1"></span>**Table E.36: SwComponentPrototype**

*Note* The base class for connectors between ports. Connectors have to be identifiable to

<span id="page-286-0"></span>**Table E.37: SwConnector**

*Note* This meta-class represents the ability to specify a set of system constant values.

**Tags:** atp.recommendedPackage=SwSystemconstantValueSets *Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

**Table E.38: SwSystemconstantValueSet**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

[MultilanguageReferrable,](#page-279-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

*Class* **SwSystemconstantValueSet**

SwSystemconst

Value

allow references from the system constraint template. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-275-0)

**Stereotypes:** isOfType

0..1 ref Reference to a PortInterfaceMapping specifying

\* aggr This is one particular value of a system constant.

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

the ConnectorPrototype.

the mapping of unequal named PortInterface elements of the two different PortInterfaces typing the two PortPrototypes which are referenced by

type SwComponentT ype

mapping PortInterfaceMa pping

swSystem constantVa

lue

287 of 292

*Class* **SwConnector (abstract)**

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

"speed".

*Class* **UserDefinedPdu**

288 of 292

maintained by the physical dimension.

**Tags:** atp.recommendedPackage=Pdus

[PackageableElement,](#page-281-0) [Pdu,](#page-281-2) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

[PackageableElement,](#page-281-0) [Referrable](#page-284-0)

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=UnitGroups

*Note* This meta-class represents the ability to specify a logical grouping of units.The

<span id="page-287-0"></span>category denotes the unit system that the referenced units are associated to.

defined as well as specific unit systems for certain application domains.

*Base* [ARElement,](#page-264-2) ARObject, CollectableElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

<span id="page-287-1"></span>**Table E.39: UnitGroup**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* UserDefinedPdu allows to describe PDU-based communication over Complex

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-275-0) [MultilanguageReferrable,](#page-279-0)

cddType String 0..1 attr This attribute defines the CDD that transmits or

**Table E.40: UserDefinedPdu**

— AUTOSAR CONFIDENTIAL —

this Pdu element shall be used to describe the communication.

unit Unit \* ref This represents one particular unit in the

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and

MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group named

Note that the UnitGroup does not ensure the physical compliance of the units. This is

UnitGroup.

Drivers. If a new BSW module is added above the BusIf (e.g. a new Nm module) then

between them.

**Tags:** xml.sequenceOffset=20

receives the UserDefinedIPdu. If several CDDs are defined this attribute is used to distinguish

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

*Class* **VariationPoint**

*Base* ARObject

blueprintC ondition

formalBlue printCondit

postBuildV ariantCond ition

swSyscon

289 of 292

d

ion

desc MultiLanguage

aph

Block

a

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mul. Kind Note*

OverviewParagr

Documentation

BlueprintFormul

[PostBuildVarian](#page-283-0) [tCondition](#page-283-0)

ConditionByFor

mula

to true and each postBuildVariantCriterion is fulfilled.

*Note* This meta-class represents the ability to express a "structural variation point". The

<span id="page-288-0"></span>container of the variation point is part of the selected variant if swSyscond evaluates

variation point.

0..1 aggr This allows to describe shortly the purpose of the

0..1 aggr This represents a description that documents how

the variation point shall be resolved when deriving

Note that variationPoints are not allowed within a

blueprintCondition. It is recommanded only to use

which all shall be fulfilled in order to (postbuild)

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an identifier, an URL or a

point to support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with the same

VariationPoint. Note that the mulitplicity is 0..1 in

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

order to support pure postBuild variants.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=28

0..1 aggr This denotes a formal blueprintCondition. This shall be not in contradiction with

**Tags:** xml.sequenceOffset=29

\* aggr This is the set of post build variant conditions

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

0..1 aggr This condition acts as Binding Function for the

**Tags:** xml.sequenceOffset=30

bind the variation point.

specific classifier.

ShortName.

objects from the blueprint.

blueprintCondition.

one of the two.

sdg Sdg 0..1 aggr An optional special data group is attached to every

shortLabel [Identifier](#page-277-0) 0..1 attr This provides a name to the particular variation

**Table E.41: VariationPoint**

— AUTOSAR CONFIDENTIAL —

that element, white space should be preserved by applications. It is defined according to xml:space

**Tags:** atp.Status=shallBecomeMandatory xml.attribute=true; xml.attributeRef=true; xml.name=space; xml.nsPrefix=xml

*Primitive* **VerbatimString**

290 of 292

<span id="page-289-0"></span>Types

Space=preserve

*Attribute Datatype Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in

**Table E.42: VerbatimString**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

**Tags:** xml.xsd.customType=VERBATIM-STRING; xml.xsd.type=string; xml.xsd.white

as declared by W3C.

*Note* This primitive represents a string in which white-space needs to be preserved.

<span id="page-290-0"></span>**F Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[7\]](#page-12-6).

291 of 292

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [F.1](#page-290-1) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[ARPackage](#page-264-1).[arPackage](#page-264-3) shortName, variationPoint.shortLabel [ARPackage](#page-264-1).[element](#page-264-4) shortName, variationPoint.shortLabel

[EcucContainerValue](#page-120-3).[parameterValue](#page-120-6) definition, variationPoint.shortLabel [EcucContainerValue](#page-120-3).[referenceValue](#page-120-7) definition, variationPoint.shortLabel [EcucContainerValue](#page-120-3).[subContainer](#page-120-5) definition, shortName, variationPoint.

[EcucModuleConfigurationValues](#page-110-0).[container](#page-110-1) definition, shortName, variationPoint.

**Table F.1: Usage of splitable elements**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration

shortLabel

shortLabel

and the applicable value of the tagged value atp.Splitkey.

<span id="page-290-1"></span>**Name of splitable element Splitkey**

[ARPackage](#page-264-1).[referenceBase](#page-265-1) shortLabel [EcucChoiceContainerDef](#page-42-1).[choice](#page-42-2) shortName

[EcucEnumerationParamDef](#page-69-2).[literal](#page-69-4) shortName

[EcucModuleDef](#page-33-0).[container](#page-33-1) shortName [EcucParamConfContainerDef](#page-40-1).[parameter](#page-40-2) shortName [EcucParamConfContainerDef](#page-40-1).[reference](#page-40-3) shortName [EcucParamConfContainerDef](#page-40-1).[subContainer](#page-40-0) shortName

<span id="page-291-0"></span>**G Variation Points in the Scope of this Document**

the applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[7\]](#page-12-6).

in the scope of this document.

292 of 292

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [G.1](#page-291-1) consists of the identification of the model element itself and

For more information about the concept of variation points and how model elements

[ARPackage](#page-264-1).[arPackage](#page-264-3) blueprintDerivationTime

<span id="page-291-1"></span>**Variation Point Latest Binding Time**

[ARPackage](#page-264-1).[element](#page-264-4) systemDesignTime [EcucAbstractStringParamDef](#page-66-2) codeGenerationTime [EcucBooleanParamDef](#page-61-4).[defaultValue](#page-61-5) codeGenerationTime

[EcucDefinitionElement](#page-46-2).[lowerMultiplicity](#page-47-1) codeGenerationTime [EcucDefinitionElement](#page-46-2).[upperMultiplicity](#page-47-0) codeGenerationTime [EcucDefinitionElement](#page-46-2).[upperMultiplicityInfinite](#page-47-2) codeGenerationTime [EcucFloatParamDef](#page-64-3).[defaultValue](#page-65-2) codeGenerationTime [EcucFloatParamDef](#page-64-3).[max](#page-65-1) codeGenerationTime [EcucFloatParamDef](#page-64-3).[min](#page-65-0) codeGenerationTime [EcucFunctionNameDef](#page-68-3) codeGenerationTime [EcucIntegerParamDef](#page-63-2).[defaultValue](#page-63-5) codeGenerationTime [EcucIntegerParamDef](#page-63-2).[max](#page-63-4) codeGenerationTime [EcucIntegerParamDef](#page-63-2).[min](#page-63-3) codeGenerationTime [EcucLinkerSymbolDef](#page-68-1) codeGenerationTime

[EcucContainerValue](#page-120-3).[parameterValue](#page-120-6) postBuild [EcucContainerValue](#page-120-3).[referenceValue](#page-120-7) postBuild [EcucContainerValue](#page-120-3).[subContainer](#page-120-5) postBuild

[EcucModuleConfigurationValues](#page-110-0).[container](#page-110-1) postBuild

[EcucMultilineStringParamDef](#page-67-4) codeGenerationTime [EcucNumericalParamValue](#page-128-1).[value](#page-129-4) preCompileTime [EcucStringParamDef](#page-67-5) codeGenerationTime [EcucValueCollection](#page-108-3).[ecucValue](#page-108-4) preCompileTime SwDataDefProps codeGenerationTime SwDataDefProps.swValueBlockSize preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime

**Table G.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 087: AUTOSAR\_TPS\_ECUConfiguration