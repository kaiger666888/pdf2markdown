**Document Title** Specification of ECU

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Document Identification No** 87

Configuration

**Document Change History**

• Added EcucPartitionId and

Router module

IEEE1722Tp

change history

Xfrm module defintions

model is expressed

EcucPartitionCoreRef to Ecuc module

Drivers, which interact with the L-Sdu

• Added configuration for Complex

• Added Pdu Meta-Data used for

• Changes in specification items and constraints: for details please see the

• Clarified usage of apiServicePrefix for

• Added origin flag to EcucContainerDef

• Improved description how optionality of containers, parameters and references in the Ecuc Parameter Definition UML

• Clarified semantic of multiple aggregated container trees that include references

• Extend [EcucParameterDef](#page-56-0)s with [symbolicNameValue](#page-56-1) to support [PublishedInformation](#page-51-0).

[EcucAbstractReferenceDef](#page-70-1).

• Added [withAuto](#page-70-0) support to

• Introduced CddModuleId parameter

• Removed "Rules for Configuration

• Changed all lower multiplicities in the Ecuc meta-model to 0 and introduced constraints that define at which time which model elements need to be available. For details please refer to the

• Updated specification to avoid usage of

• Specification of the format of the

• Added support for Bsw Multicore Distribution in Ecuc module

• Changed Document Status from Final to

EcucSymbolicNameReferenceDef

• Introduced postBuildVariantsUsed flag to improve the configuration of postBuild

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Editors" chapter

term MUST.

published

• Removed

variants

ChangeDocumentation.

destinationType of an EcucForeignReferenceDef

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Improved description of Post-build

• Introduction of Uri References

refer to the BWCStatement

• Various fixes and clarifications

• Support unidirectional CDD

• Adapted range of parameter

• Added "origin" attribute to the

• Harmonization with TR\_Methodology

• Adapted CDD configuration to allow the configuration of the CDD interface type

• Adapted the upper limit of PduLength

EcucChoiceReferenceDef.destination

and EcucSymbolicNameRefer-

enceDef.destination with

communication

MetaDataLength

EcucContainerDef

(IF/TP)

parameter

• Stereotyped

atpUriDef

5

3 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

• Minor corrections / clarifications / editorial changes; For details please

• Improved Post-build loadable approach

4

variants

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Description of the variant handling

configuration containers

• Made the CDD configuration postBuildConfigurable

• Updated sorting criteria for EcucContainerValues

• Clarified the production error

interaction

configuration

EcucModuleDef

• Added

ticks

module

5

4 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Partition

approach to cope with PreCompile, Link and Post-Build Configuration parameters as alternative to the usage of multiple

• Extended CDD configuration with SoAd

• The destination of EcucReferenceDef and EcucChoiceReferenceDef is changed to EcucContainerDef

• Extended the Ecu Query Language to describe configuration validity rules

EcucPartitionBswModuleExecution and EcucPartitionBswModuleDistinguished-

• Updated section about the conversion of time parameters of main functions to

• Added EcucCoreDefinition to Ecuc

• Added apiServicePrefix attribute to

4

2013-03-15 4.1.1 AUTOSAR

Administration

• ecuc\_sws\_5001 removed.

and destinationContext.

• Added annotation to

to deprecated

references

requirements

and EcucReferences

• Clarified scope of parameters.

• Clarified postBuildChangeable and multipleConfigurationContainer.

EcucAbstractReferenceValue.

• Updated semantics of definitionRef and introduced the term "pure VSMD"

• Set configuration class affection support

• Support for ordering of EcucParameters

• Reworked CDD configuration to reflect the direction of the communication

• Clarified usage of symbolic name

• Updated "refvalue" function

• Added requirement sws6045

parameter from bits to bytes

• Added attribute "origin" to EcucEnumerationParamDef

• Removed restriction on

• Updated description of

ModuleDef

5

5 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

• Changed specification of PduLength

• Added "Template Glossary" to Appendix

• Added "Rules for navigating in Ecu Configuration Artifacts" chapter

hex-representation of integers

refinedModuleDef within class

5

• Clarification of PostBuildSelectable, PostBuildLoadable in VSMD

• Clarified modeling of destinationType

4

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

Administration

Administration

4 • Changed calculation language key

• Changed structure of EcucQuery and

• Added section on Communication

EcucMemoryMappingCollection

• Implemented Calculation Formula

• Implemented Variant Handling concept

• Removed "annotation" from "EcucContainerValue"

• Reworked Parameter Value

Methodology chapter

Definition elements

• Reworked Service Component

• Updated rules for deriving VSMD from

• Implemented Documentation support

• Implemented support for existence dependence of ECUC Parameter

• Added "Clock Tree Configuration"

• Added reference from Container to

• Removed reference from Container to

• Added "CDD module" chapter

• Fixed foreign reference to PduToFrameMapping

ParamConfContainerDef.

words to lower case

EcucQueryExpression

• Removed section on

Channel ID

concept

StMD

concept

chapter

ContainerDef.

representation

4

2009-12-18 4.0.1 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Administration

Administration

Administration

5

6 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

• Changed representation of a ChoiceContainerDef in an ECU Configuration Description

• Moved sections from "ECU

• Updated interaction of ECU

Description

Specification

information

Services)

added

Administration • Initial Release

7 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

calculationFormula

Configuration with BSW Module

• Correction of "InstanceParamRef" definition in ECU Configuration

• Refined the available character set of

• Added clarification about the usage of

• Document meta information extended

ADMIN-DATA to track version

• Small layout adaptations made

• Methodology chapter revised (incl. introduction of support for AUTOSAR

affection, LinkerSymbolDef and LinkerSymbolValue to the metamodel

EcuSwComposition, configuration class

• Support for multiple configuration sets

• "Advice for users" revised

• Legal disclaimer revised

• Added EcucElement,

• Legal disclaimer revised

• Added specification items which define what is allowed when creating a Vendor Specific Module Definition (VSMD)

Configuration Parameter Definition" into the "Specification of ECU Configuration" (COM-Stack Configuration Patterns)

4

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

8 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-14-0) 15

[2 Configuration Metamodel](#page-19-0) 20

[1.1 Document Conventions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[2.1 Introduction](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.2 ECU Configuration Template Structure](#page-19-2) . . . . . . . . . . . . . . . . . . 20 [2.3 ECU Configuration Parameter Definition Metamodel](#page-23-0) . . . . . . . . . . 24 [2.3.1 ECU Configuration Parameter Definition top-level structure](#page-23-1) . 24 [2.3.1.1 Usage of the Admin Data](#page-25-0) . . . . . . . . . . . . . . . 26 [2.3.1.2 Life Cycle definition](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [2.3.1.3 Documentation Support](#page-28-0) . . . . . . . . . . . . . . . . 29 [2.3.2 ECU Configuration Module Definition](#page-31-0) . . . . . . . . . . . . . 32 [2.3.3 Container Definition](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [2.3.3.1 Choice Container Definition](#page-39-0) . . . . . . . . . . . . . . 40 [2.3.4 Common Configuration Elements](#page-42-0) . . . . . . . . . . . . . . . 43 [2.3.4.1 Variant Handling](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [2.3.4.2 Configuration Multiplicity](#page-43-1) . . . . . . . . . . . . . . . . 44 [2.3.4.3 Common Configuration Attributes](#page-46-0) . . . . . . . . . . . 47 [2.3.5 Parameter Definition](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [2.3.5.1 Boolean Type](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58 [2.3.5.2 Integer Type](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [2.3.5.3 Float Type](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [2.3.5.4 String Parameter](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [2.3.5.5 Linker Symbol Parameter](#page-63-0) . . . . . . . . . . . . . . . 64 [2.3.5.6 Function Name Parameter](#page-64-0) . . . . . . . . . . . . . . . 65 [2.3.5.7 Enumeration Parameter](#page-65-0) . . . . . . . . . . . . . . . . 66 [2.3.5.8 Enumeration Literal Definition](#page-66-0) . . . . . . . . . . . . . 67 [2.3.5.9 AddInfo](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . 68 [2.3.6 References in Parameter Definition](#page-68-0) . . . . . . . . . . . . . . 69 [2.3.6.1 Reference](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [2.3.6.2 Choice Reference](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [2.3.6.3 Foreign Reference](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [2.3.6.4 Instance Reference](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [2.3.6.5 Symbolic Name Reference](#page-78-0) . . . . . . . . . . . . . . 79 [2.3.6.6 Uri Reference](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [2.3.7 Derived Parameter Specification](#page-85-0) . . . . . . . . . . . . . . . . 86 [2.3.7.1 Derived Parameter Calculation Formula](#page-87-0) . . . . . . . 88

[2.3.7.2 Restrictions on Configuration Class of Derived Pa-](#page-97-0)

[2.3.8 Existence dependence of ECUC Parameter Definition elements](#page-97-1) 98 [2.3.9 Validation conditions](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102

[2.3.10 Multiple aggregation of full container trees that include refer-](#page-102-0)

[2.4 ECU Configuration Value Metamodel](#page-106-0) . . . . . . . . . . . . . . . . . . . 107

9 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[rameters](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . 98

[ences](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

**Contents**

[2.4.1 ECU Configuration Value Top-Level Structure](#page-106-1) . . . . . . . . . 107 [2.4.2 Module Configurations](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [2.4.2.1 Splitable ModuleConfiguration](#page-113-0) . . . . . . . . . . . . 114 [2.4.3 Parameter Container Description](#page-116-0) . . . . . . . . . . . . . . . . 117 [2.4.3.1 Choice Containers](#page-120-0) . . . . . . . . . . . . . . . . . . . 121 [2.4.4 Parameter Values](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [2.4.4.1 Textual Parameter Value](#page-125-0) . . . . . . . . . . . . . . . . 126 [2.4.4.2 Numerical Parameter Value](#page-127-0) . . . . . . . . . . . . . . 128 [2.4.4.3 AddInfo Parameter Value](#page-128-0) . . . . . . . . . . . . . . . 129 [2.4.5 References in the ECU Configuration Metamodel](#page-129-0) . . . . . . 130 [2.4.5.1 Instance Reference Values](#page-133-0) . . . . . . . . . . . . . . 134 [2.4.5.2 Representation of Symbolic Names](#page-134-0) . . . . . . . . . . 135

[2.4.5.3 Rules for references in the ECUC Parameter Value](#page-141-0)

[2.4.6 Derived Parameters in an ECU Configuration Description](#page-142-0) . . 143

[2.4.7.1 Example of ECU configuration using](#page-144-0) Variant

2.4.7 Using Variant Handling [to Cope with Several Binding](#page-143-0)

[3 ECU Configuration Parameter Definition SWS implications](#page-152-0) 153

10 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[3.1 Formalization aspects](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [3.1.1 ECU Configuration Parameter Definition table](#page-153-0) . . . . . . . . 154 [3.2 AUTOSAR Stack Overview](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [3.3 Virtual Module EcuC](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [3.3.1 Hardware description](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . 162 [3.3.2 Definition of Partitions](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . 164 [3.3.3 PostBuild Variants](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . 170 [3.3.4 Variation Resolver Description](#page-170-0) . . . . . . . . . . . . . . . . . 171 [3.3.5 UnitGroup Assignment](#page-172-0) . . . . . . . . . . . . . . . . . . . . . 173 [3.3.6 Definition of Pdus](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . 174 [3.3.7 Pdu Meta-Data](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [3.4 COM-Stack configuration](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [3.4.1 Handle IDs](#page-186-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [3.4.1.1 Handle ID concept](#page-186-2) . . . . . . . . . . . . . . . . . . . 187 [3.4.1.2 Definition of Handle IDs](#page-187-0) . . . . . . . . . . . . . . . . 188 [3.4.1.3 Agreement on Handle IDs](#page-189-0) . . . . . . . . . . . . . . . 190 [3.4.1.4 Handle IDs with symbolic names](#page-190-0) . . . . . . . . . . . 191 [3.4.2 Configuration examples for the Pdu Router](#page-191-0) . . . . . . . . . . 192 [3.4.2.1 Tx from Com to CanIf](#page-192-0) . . . . . . . . . . . . . . . . . 193 [3.4.2.2 Rx from CanIf to Com](#page-193-0) . . . . . . . . . . . . . . . . . 194 [3.4.2.3 Gateway from CanIf to FrIf](#page-194-0) . . . . . . . . . . . . . . . 195 [3.4.3 Communication Channel IDs](#page-194-1) . . . . . . . . . . . . . . . . . . 195 [3.5 CDD module](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 196 [3.5.1 Pdu Router](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [3.5.2 L-Sdu Router](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 207

[description](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . 142

[Handling](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . 145

Times in the [ECU Configuration Value Description](#page-143-0) 144

[3.5.3 COM Interface modules](#page-211-0) . . . . . . . . . . . . . . . . . . . . . 212 [3.5.4 Communication Manager](#page-213-0) . . . . . . . . . . . . . . . . . . . . 214 [3.5.5 Generic Network Management](#page-214-0) . . . . . . . . . . . . . . . . . 215 [3.5.6 Socket Adaptor](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 216 [3.5.7 J1939Rm](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220 [3.5.8 Global Time Synchronization](#page-220-0) . . . . . . . . . . . . . . . . . . 221 [3.6 EcuM configuration to initialize post-build capable BSW Modules](#page-223-0) . . . 224 [3.7 Optional reporting of Production Errors and Extended Production Errors](#page-224-0) 225 [3.8 Converting time parameters of main functions to ticks](#page-224-1) . . . . . . . . . . 225 [3.9 Clock Tree Configuration](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 226

[4 Rules to follow in different configuration activities](#page-228-0) 229

[4.2 Rules for building the Base ECU configuration](#page-241-0) . . . . . . . . . . . . . . 242 [4.3 Rules for navigating in Ecu Configuration Artifacts](#page-243-0) . . . . . . . . . . . . 244 [4.4 Post-build Time Consistency](#page-243-1) . . . . . . . . . . . . . . . . . . . . . . . . 244

[A Reference Material](#page-245-0) 246

[B Possible Implementations for the Configuration Steps](#page-248-0) 249

[C AUTOSAR Service Components](#page-253-0) 254

[D Glossary](#page-255-0) 256

[E Change History](#page-259-0) 260

11 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[E.1 Change History between AUTOSAR R4.0.1 against R3.1.5](#page-259-1) . . . . . . . 260 [E.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0](#page-259-2) 260 [E.1.2 Deleted SWS Items](#page-259-3) . . . . . . . . . . . . . . . . . . . . . . . 260 [E.1.3 Changed SWS Items](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . 261 [E.1.4 Added SWS Items](#page-260-1) . . . . . . . . . . . . . . . . . . . . . . . . 261 [E.2 Change History between AUTOSAR R4.0.2 against R4.0.1](#page-262-0) . . . . . . . 263 [E.2.1 Changed SWS Items](#page-262-1) . . . . . . . . . . . . . . . . . . . . . . 263 [E.2.2 Added SWS Items](#page-262-2) . . . . . . . . . . . . . . . . . . . . . . . . 263 [E.3 Change History between AUTOSAR R4.0.3 against R4.0.2](#page-262-3) . . . . . . . 263 [E.3.1 Deleted SWS Items](#page-262-4) . . . . . . . . . . . . . . . . . . . . . . . 263 [E.3.2 Changed SWS Items](#page-263-0) . . . . . . . . . . . . . . . . . . . . . . 264

[B.1 Alternative Approaches](#page-248-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 249 [B.1.1 Alternative Configuration Editor Approaches](#page-248-2) . . . . . . . . . 249 [B.1.1.1 Custom Editors \(Informative\)](#page-249-0) . . . . . . . . . . . . . 250 [B.1.1.2 Generic Tools \(Informative\)](#page-250-0) . . . . . . . . . . . . . . 251 [B.1.1.3 Tools Framework \(Informative\)](#page-251-0) . . . . . . . . . . . . 252 [B.1.2 Alternative Generation Approaches](#page-251-1) . . . . . . . . . . . . . . 252

[A.1 Abbreviations](#page-245-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 246 [A.2 Imposition Times of Constraints](#page-245-2) . . . . . . . . . . . . . . . . . . . . . . 246 [A.3 Requirements Tracing](#page-245-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 246

[definitions](#page-228-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 229

[4.1 Deriving vendor specific module definitions from standardized module](#page-228-1)

[E.3.3 Added SWS Items](#page-263-1) . . . . . . . . . . . . . . . . . . . . . . . . 264 [E.3.4 Added Constraints](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . . 265 [E.4 Change History between AUTOSAR R4.1.1 against R4.0.3](#page-264-1) . . . . . . . 265 [E.4.1 Deleted SWS Items](#page-264-2) . . . . . . . . . . . . . . . . . . . . . . . 265 [E.4.2 Changed SWS Items](#page-264-3) . . . . . . . . . . . . . . . . . . . . . . 265 [E.4.3 Added SWS Items](#page-265-0) . . . . . . . . . . . . . . . . . . . . . . . . 266 [E.4.4 Added Constraints](#page-265-1) . . . . . . . . . . . . . . . . . . . . . . . . 266 [E.5 Change History between AUTOSAR R4.1.2 against R4.1.1](#page-266-0) . . . . . . . 267 [E.5.1 Deleted SWS Items](#page-266-1) . . . . . . . . . . . . . . . . . . . . . . . 267 [E.5.2 Changed SWS Items](#page-266-2) . . . . . . . . . . . . . . . . . . . . . . 267 [E.5.3 Added SWS Items](#page-266-3) . . . . . . . . . . . . . . . . . . . . . . . . 267 [E.6 Change History between AUTOSAR R4.1.3 against R4.1.2](#page-267-0) . . . . . . . 268 [E.6.1 Deleted SWS Items](#page-267-1) . . . . . . . . . . . . . . . . . . . . . . . 268 [E.6.2 Changed SWS Items](#page-267-2) . . . . . . . . . . . . . . . . . . . . . . 268 [E.6.3 Added SWS Items](#page-267-3) . . . . . . . . . . . . . . . . . . . . . . . . 268 [E.6.4 Added Constraints](#page-267-4) . . . . . . . . . . . . . . . . . . . . . . . . 268 [E.7 Change History between AUTOSAR R4.2.1 against R4.1.3](#page-267-5) . . . . . . . 268 [E.7.1 Added Specification Items in 4.2.1](#page-267-6) . . . . . . . . . . . . . . . 268 [E.7.2 Changed Specification Items in 4.2.1](#page-269-0) . . . . . . . . . . . . . 270 [E.7.3 Deleted Specification Items in 4.2.1](#page-270-0) . . . . . . . . . . . . . . 271 [E.7.4 Added Constraints in 4.2.1](#page-271-0) . . . . . . . . . . . . . . . . . . . 272 [E.7.5 Changed Constraints in 4.2.1](#page-271-1) . . . . . . . . . . . . . . . . . . 272 [E.7.6 Deleted Constraints in 4.2.1](#page-271-2) . . . . . . . . . . . . . . . . . . 272 [E.8 Change History between AUTOSAR R4.2.2 against R4.2.1](#page-272-0) . . . . . . . 273 [E.8.1 Added Specification Items in 4.2.2](#page-272-1) . . . . . . . . . . . . . . . 273 [E.8.2 Changed Specification Items in 4.2.2](#page-272-2) . . . . . . . . . . . . . 273 [E.8.3 Deleted Specification Items in 4.2.2](#page-272-3) . . . . . . . . . . . . . . 273 [E.8.4 Added Constraints in 4.2.2](#page-272-4) . . . . . . . . . . . . . . . . . . . 273 [E.8.5 Changed Constraints in 4.2.2](#page-273-0) . . . . . . . . . . . . . . . . . . 274 [E.8.6 Deleted Constraints in 4.2.2](#page-273-1) . . . . . . . . . . . . . . . . . . 274 [E.9 Change History between AUTOSAR R4.3.0 against R4.2.2](#page-273-2) . . . . . . . 274 [E.9.1 Added Specification Items in 4.3.0](#page-273-3) . . . . . . . . . . . . . . . 274 [E.9.2 Changed Specification Items in 4.3.0](#page-273-4) . . . . . . . . . . . . . 274 [E.9.3 Deleted Specification Items in 4.3.0](#page-273-5) . . . . . . . . . . . . . . 274 [E.9.4 Added Constraints in 4.3.0](#page-274-0) . . . . . . . . . . . . . . . . . . . 275 [E.9.5 Changed Constraints in 4.3.0](#page-274-1) . . . . . . . . . . . . . . . . . . 275 [E.9.6 Deleted Constraints in 4.3.0](#page-274-2) . . . . . . . . . . . . . . . . . . 275 [E.10 Change History between AUTOSAR R4.3.0 against R4.3.1](#page-274-3) . . . . . . . 275 [E.10.1 Added Specification Items in 4.3.1](#page-274-4) . . . . . . . . . . . . . . . 275 [E.10.2 Changed Specification Items in 4.3.1](#page-275-0) . . . . . . . . . . . . . 276 [E.10.3 Deleted Specification Items in 4.3.1](#page-275-1) . . . . . . . . . . . . . . 276 [E.10.4 Added Constraints in 4.3.1](#page-275-2) . . . . . . . . . . . . . . . . . . . 276 [E.10.5 Changed Constraints in 4.3.1](#page-275-3) . . . . . . . . . . . . . . . . . . 276 [E.10.6 Deleted Constraints in 4.3.1](#page-275-4) . . . . . . . . . . . . . . . . . . 276 [E.11 Change History between AUTOSAR R4.3.1 against R4.4.0](#page-275-5) . . . . . . . 276 [E.11.1 Added Specification Items in 4.4.0](#page-275-6) . . . . . . . . . . . . . . . 276

12 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[E.11.2 Changed Specification Items in 4.4.0](#page-276-0) . . . . . . . . . . . . . 277 [E.11.3 Deleted Specification Items in 4.4.0](#page-276-1) . . . . . . . . . . . . . . 277 [E.11.4 Added Constraints in 4.4.0](#page-276-2) . . . . . . . . . . . . . . . . . . . 277 [E.11.5 Changed Constraints in 4.4.0](#page-276-3) . . . . . . . . . . . . . . . . . . 277 [E.11.6 Deleted Constraints in 4.4.0](#page-277-0) . . . . . . . . . . . . . . . . . . 278 [E.12 Change History between AUTOSAR R4.4.0 against R19-11](#page-277-1) . . . . . . 278 [E.12.1 Added Specification Items in 19-11](#page-277-2) . . . . . . . . . . . . . . 278 [E.12.2 Changed Specification Items in 19-11](#page-277-3) . . . . . . . . . . . . . 278 [E.12.3 Deleted Specification Items in 19-11](#page-278-0) . . . . . . . . . . . . . . 279 [E.12.4 Added Constraints in 19-11](#page-278-1) . . . . . . . . . . . . . . . . . . . 279 [E.12.5 Changed Constraints in 19-11](#page-278-2) . . . . . . . . . . . . . . . . . 279 [E.12.6 Deleted Constraints in 19-11](#page-278-3) . . . . . . . . . . . . . . . . . . 279 [E.13 Change History between AUTOSAR R19-11 against R20-11](#page-278-4) . . . . . . 279 [E.13.1 Added Specification Items in R20-11](#page-278-5) . . . . . . . . . . . . . . 279 [E.13.2 Changed Specification Items in R20-11](#page-278-6) . . . . . . . . . . . . 279 [E.13.3 Deleted Specification Items in R20-11](#page-279-0) . . . . . . . . . . . . . 280 [E.13.4 Added Constraints in R20-11](#page-279-1) . . . . . . . . . . . . . . . . . . 280 [E.13.5 Changed Constraints in R20-11](#page-280-0) . . . . . . . . . . . . . . . . 281 [E.13.6 Deleted Constraints in R20-11](#page-280-1) . . . . . . . . . . . . . . . . . 281 [E.14 Change History between AUTOSAR R20-11 against R21-11](#page-280-2) . . . . . . 281 [E.14.1 Added Specification Items in R21-11](#page-280-3) . . . . . . . . . . . . . . 281 [E.14.2 Changed Specification Items in R21-11](#page-280-4) . . . . . . . . . . . . 281 [E.14.3 Deleted Specification Items in R21-11](#page-281-0) . . . . . . . . . . . . . 282 [E.14.4 Added Constraints in R21-11](#page-281-1) . . . . . . . . . . . . . . . . . . 282 [E.14.5 Changed Constraints in R21-11](#page-281-2) . . . . . . . . . . . . . . . . 282 [E.14.6 Deleted Constraints in R21-11](#page-281-3) . . . . . . . . . . . . . . . . . 282 [E.15 Change History between AUTOSAR R21-11 against R22-11](#page-281-4) . . . . . . 282 [E.15.1 Added Specification Items in R22-11](#page-281-5) . . . . . . . . . . . . . . 282 [E.15.2 Changed Specification Items in R22-11](#page-282-0) . . . . . . . . . . . . 283 [E.15.3 Deleted Specification Items in R22-11](#page-282-1) . . . . . . . . . . . . . 283 [E.15.4 Added Constraints in R22-11](#page-282-2) . . . . . . . . . . . . . . . . . . 283 [E.15.5 Changed Constraints in R22-11](#page-282-3) . . . . . . . . . . . . . . . . 283 [E.15.6 Deleted Constraints in R22-11](#page-283-0) . . . . . . . . . . . . . . . . . 284 [E.16 Change History between AUTOSAR R22-11 against R23-11](#page-283-1) . . . . . . 284 [E.16.1 Added Specification Items in R23-11](#page-283-2) . . . . . . . . . . . . . . 284 [E.16.2 Changed Specification Items in R23-11](#page-283-3) . . . . . . . . . . . . 284 [E.16.3 Deleted Specification Items in R23-11](#page-283-4) . . . . . . . . . . . . . 284 [E.16.4 Added Constraints in R23-11](#page-284-0) . . . . . . . . . . . . . . . . . . 285 [E.16.5 Changed Constraints in R23-11](#page-284-1) . . . . . . . . . . . . . . . . 285 [E.16.6 Deleted Constraints in R23-11](#page-284-2) . . . . . . . . . . . . . . . . . 285

[F Mentioned Class Tables](#page-285-0) 286

[G Splitable Elements in the Scope of this Document](#page-316-0) 317

[H Variation Points in the Scope of this Document](#page-317-0) 318

13 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**References**

<span id="page-13-6"></span>[6] Glossary

<span id="page-13-7"></span>[8] Meta Model

<span id="page-13-0"></span>[1] System Template

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-13-4"></span>[5] AUTOSAR XML Schema Production Rules

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-13-5"></span>[7] Specification of ECU Configuration Parameters (XML) AUTOSAR\_CP\_MOD\_ECUConfigurationParameters

<span id="page-13-8"></span>[9] IEEE standard for radix-independent floating-point arithmetic

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-13-14"></span>[15] Software Process Engineering Meta-Model Specification

14 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-13-1"></span>[2] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

(ANSI/IEEE Std 854-1987)

<span id="page-13-10"></span>[11] Software Component Template

<span id="page-13-11"></span>[12] List of Basic Software Modules

<span id="page-13-12"></span>[13] Layered Software Architecture

<span id="page-13-13"></span>[14] Requirements on ECU Configuration

<span id="page-13-9"></span>[10] Meta Model-generated XML Schema

AUTOSAR\_FO\_MMOD\_XMLSchema

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_RS\_ECUConfiguration

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-13-2"></span>[3] Standardization Template

<span id="page-13-3"></span>[4] Generic Structure Template

According to the AUTOSAR Methodology (see figure [1.1\)](#page-15-0) the configuration process is a major part of the ECU software integration that is represented by the activity Inter-

The configuration process of an ECU starts with the splitting of the System Description into several descriptions, whereas each contains all information about one single ECU. In figure [1.1](#page-15-0) the artifact System Description is hidden in the activity Develop System. The creation of an Ecu Extract is described in detail in the System Tem-

The Ecu Extract and the BSW Module Delivered Bundle are the inputs for the ECU configuration step. This is also visible in figure [1.2](#page-16-0) where the ECU configuration is described by the activities Prepare ECU Configuration and Configure BSW

A detailed description about this activities is given in the AUTOSAR Methodology [\[2\]](#page-13-1),

15 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-14-0"></span>**1 Introduction**

plate specification [\[1\]](#page-13-0).

and RTE.

chapter 2.7.

grate Software for ECU.

VFB AUTOSAR Standard Package

-

«input»

1..\*

0..\*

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

«output»

«input»

«output» 1..\*

1..\*

1

«input»

<span id="page-15-0"></span>ECU Software Delivered

**Figure 1.1: AUTOSAR Methodology Overview (from [\[2\]](#page-13-1))**

Within the ECU Configuration process each single module of the AUTOSAR Architecture can be configured for the special needs of this ECU. Because of a quite complex AUTOSAR Architecture, modules and interdependencies between the modules, tool-

16 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

1

«output»

support is required: AUTOSAR ECU Configuration Editor(s).

-

1

System Constraint Description

Develop System

«output»

«input»

0..1 «input»

0..1

Transformer Design Bundle

«output»

0..\*

BSW Standard Package

Develop Basic Software

1..\*

«input»

0..\*

BSW Module Delivered Bundle

«output»

«input»

1..\*

«input»

-

«output» 1

1

«input»

«input»

1..\*

Overall VFB System

0..1

1..\*

0..\* «input»

Abstract System Description

> --

Develop Application Software

 

Delivered Atomic Software Components

1..\*

1..\*

«output»

Develop a VFB System Description

AUTOSAR CP R23-11

Generate BSW and RTE

«output»

«output»

«output»

<span id="page-16-0"></span>Configure BSW and RTE

**Figure 1.2: Ecu Configuration Overview (from [\[2\]](#page-13-1))**

The tool strategy and tooling details for the ECU Configuration are out of scope of this specification. Nevertheless tools need the knowledge about ECU Configuration Parameters and their constraints such as configuration class, value range, multiplicities etc. This description is the input for the tools. The description of configuration parameters is called ECU Configuration Parameter Definition and described in detail in this

To make sure, that all tools are using the same output-format within the configured values of the parameters, the ECU Configuration Value description is also part of this specification and described in detail later on (chapter [2.4\)](#page-106-0). The ECU Configuration Value description may be on one hand the input format for other configuration tools (within a tool-chain of several configuration editors) and on the other hand it is the basis of generators. The configured parameters are generated into ECU executables. This is the last step of the configuration process and again out of scope of this specification.

17 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

«inoutput» 1

1 «input»

ECU Configuration Values

1

ECU Extract Prepare ECU

1..\* «input»

specification (chapter [2.3\)](#page-23-0).

«input» 1

BSW Module Delivered Bundle Configuration

«output»

AUTOSAR CP R23-11

BSW Module Configuration Data Source Code

BSW Module Configuration Header File

1

1

1

RTE Source Code

<span id="page-17-0"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

tool.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-303-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-303-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-286-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

18 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

The headers in the table have the following meaning:

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[3\]](#page-13-2)).

ventions of the standard.

Traceability ([\[3\]](#page-13-2)).

guish between class attributes and owned association ends.

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

19 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-19-0"></span>**2 Configuration Metamodel**

ECU Configuration Parameters at a later point in time.

• ECU Configuration Parameter Definition

<span id="page-19-2"></span>**2.2 ECU Configuration Template Structure**

relationship between the two file types is shown in figure [2.1.](#page-20-0)

• ECU Configuration Values

following sections.

the actual description.

AUTOSAR exchange formats are specified using a metamodel based approach. The metamodel for the configuration of ECU artifacts uses an universal description language so that it is possible to specify different kinds of configuration aspects. This is important as it is possible to describe AUTOSAR-standardized and vendor-specific ECU Configuration Parameters with the same set of language elements. This eases the development of tools and introduces the possibility to standardize vendor-specific

In general the configuration language uses containers and actual parameters. Containers are used to group corresponding parameters. Parameters hold the relevant values that configure the specific parts of an ECU. Due to the flexibility that has to be achieved by the configuration language the configuration description is divided into two parts:

A detailed description of these two parts and their relationships is presented in the

In this section the relationships between the different AUTOSAR templates involved in the ECU Configuration are introduced. A template is defining the structure and possible content of an actual description. The concept is open to be implemented in several possible ways, in AUTOSAR XML files have been chosen to be used for the exchange formats. If XML files are used there is no conceptual limit in the number of files making up the description. All the contributing files are virtually merged to build

The goal of the ECU Configuration Value Template is to specify an exchange format for the ECU Configuration Values of one ECU. The actual output of ECU Configuration editors is stored in the ECU Configuration Value description, which might be one or several XML files. But the ECU Configuration editors need to know how the content of an ECU Configuration Values should be structured (which parameters are available in which container) and what kind of restrictions are to be respected (e.g. the ECU Configuration Parameter is an integer value in the range between 0 and 255). This is specified in the ECU Configuration Parameter Definition which is also an XML file. The

20 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-19-1"></span>**2.1 Introduction**

XML **ECU Configuration Value description**

Internal

the tool[1](#page-20-1)

.

automatically generated out of the model.

• Autosar Top level structure,

• Variant Handling

• Documentation

in the tool

the Generic Structure Template [\[4\]](#page-13-3).c*[\(RS\\_ECUC\\_00065\)](#page-246-0)*

• Commonly used metaclasses and primitives

duction Rules [\[5\]](#page-13-4).c*[\(RS\\_ECUC\\_00049,](#page-246-1) [RS\\_ECUC\\_00066\)](#page-246-2)*

*Relationship between Models, Schema and XML-Files*

XML **ECU Configuration Parameter Definition**

> ECU Configuration **Editor(s)**

<span id="page-20-0"></span>**Figure 2.1: Parameter Definition and ECU Configuration Value files**

For the ECU Configuration editors there are basically two possible approaches how to implement these definitions. Either the ECU Configuration Parameter Definition is read and interpreted directly from the XML file or the defined structures are hard-coded into

For the development of the ECU Configuration Parameter Definition and the ECU Configuration Value description a model-based approach has been chosen which already

The main approach is to use a subset of UML to graphically model the desired entities and their relationships. Then, in a generation step, the actual XML formats are

<span id="page-20-3"></span>**[TPS\_ECUC\_02000] Modeling of ECU Configuration Value and ECU Configuration Parameter Definition metamodels** d The modeling of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels is done according to

Please note that the Generic Structure Template [\[4\]](#page-13-3) contains some fundamental infras-

<span id="page-20-2"></span>**[TPS\_ECUC\_02001] Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions** d The transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions is done according to the XML Schema Pro-

Because of these transformation rules there is a given discrepancy between the UML model and the generated XML-Schema names. This also affects this document. The

<span id="page-20-1"></span><sup>1</sup>The advantage of using the interpreter is that changes on the ECU Configuration Parameter Definition are directly available in the tool. But the hard-coded approach allows for more custom user support

21 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

tructure meta-classes and common patterns and provides details about:

has been used during the development of other AUTOSAR template formats.

major descriptions will be based on the UML model notations (figures and tables), although the corresponding XML notation might be given for reference purposes.

In this section the application of the modeling approach for the ECU Configuration is

AUTOSAR uses the UML metamodel (M2-level) to describe the classes and objects that may be used in an AUTOSAR-compliant system. These metamodel elements may be used in an application model (M1-level) to describe the content of a real vehicle. ECU Configuration is a part of the AUTOSAR standard so the elements of ECU Configuration Description shall be described in the UML metamodel at M2-level. The (M2) metamodel has therefore been populated with UML descriptions from which ECU

With M2 definitions in place, it is possible to create AUTOSAR-conforming models of real application ECU Configuration Parameters (an ECU Configuration Parameter Definition Model) at M1-level. Certain aspects of real application configurations are already defined: BSW Modules have standard interfaces and configuration requirements. These 'real' configuration parameters have therefore already been modeled at M1-level for each defined BSW Module. These are described in detail in the SWS

XML has been chosen as the technology that will be used by AUTOSAR-compliant tools in order to define and share information during an AUTOSAR-compliant system development. It shall therefore be possible to transform the UML Configuration Parameter Definition Model (M1-level) into an XML Configuration Parameter Definition so that it may be used by ECU Configuration tools. This is the way that the tool gets a definition of exactly which ECU Configuration Parameters are available and how they may be configured. The XML Schema Production Rules [\[5\]](#page-13-4) describes how the UML metamodel (M2-level) may be transformed into a schema that describes the format of

This same formalization is also true for the ECU Configuration Parameter Definition Metamodel elements on M2-level: the XML Schema Production Rules dictate how ECU Configuration Parameter Definition elements will generate a schema to hold ECU Configuration Parameter Model (M1-level) elements in an XML ECU Configuration Pa-

ECU Configuration editors allow a system designer to set ECU Configuration Parameter Values for their particular application. The actual values are then stored in an ECU Configuration Value description that conforms to the template described in the UML.

An ECU Configuration Value description is an XML file that conforms to an AUTOSAR schema called an ECU Configuration Value Template. The template in turn is an AUTOSAR standard defined by placing ECU Configuration Value Template elements into the UML Meta-Model (M2-level) such that the schema (the ECU Configuration

There are three different parts involved in the development of the ECU Configuration: UML models, Schema and XML content files. The overview is shown in figure [2.2.](#page-22-0)

22 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

rameter Definition, that can then be interpreted by ECU Configuration tools.

Value Template) can be generated (using the Formalization Guide rules).

described.

documents.

XML to contain model elements.

Configuration Parameter models may be built.

Schema **ECU Configuration Value Template**

XML **ECU Configuration Value description**

conforms to

Internal

UML classes **ECU Configuration Parameter Definition Metamodel**

UML objects **ECU Configuration Parameter Definition Model**

conforms to

nitions are also possible.

form to this schema as well.

formalization strategy defined in [\[5\]](#page-13-4).

XML-Schema.

*Relationship between Models, Schema and XML-Files*

gen.

(which is done on M2 level of metamodeling).

Metamodel specified in UML class diagrams as well.

Schema **ECU Configuration Parameter Definition Template**

XML **ECU Configuration Parameter Definition**

conforms to

ECU Configuration **Editor(s)**

<span id="page-22-0"></span>**Figure 2.2: Relationship between UML models and XML files**

The following section describes one way to define ECU Configuration Parameter definitions. Other ways of defining and maintaining of ECU Configuration Parameter defi-

The ECU Configuration Parameter Definition Model is used to specify the ECU Configuration Parameter Definition. This is done using object diagrams (this is the M1 level of metamodeling) with special semantics defined in section [2.3.](#page-23-0) What kind of UML elements are allowed in the ECU Configuration Parameter Definition Model is defined in the ECU Configuration Parameter Definition Metamodel which is conforming to the Generic Structure Template [\[4\]](#page-13-3). The definition is done using UML class diagrams

and the generated ECU Configuration Parameter Definition XML file has to conform to this schema. Vendor-specific ECU Configuration Parameter Definitions need to con-

The ECU Configuration Value XML file needs to conform to the ECU Configuration Value Template schema which itself is generated out of the ECU Configuration Value

In the next section the ECU Configuration Parameter Definition Metamodel and its application toward the ECU Configuration Parameter Definition Model is described.

In the following figures and tables the names from the UML model are shown. In the generated XML-Schema the names may differ based on the XML Schema Production Rules [\[5\]](#page-13-4). For instance, the attribute shortName will become SHORT-NAME in the

<span id="page-22-1"></span><sup>2</sup>Whether a DTD or an XML-Schema is used is not relevant for this explanation and is left to the

23 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Out of the ECU Configuration Parameter Definition Metamodel a schema [2](#page-22-1)

gen. gen.

AUTOSAR CP R23-11

UML classes **ECU Configuration Value Metamodel**

is generated

AtpBlueprint AtpBlueprintable EcucDefinitionElement

EcucDefinitionElement

«atpSplitable» +container 0..\*

EcucModuleDef

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+refinedModuleDef 0..1

+ origin: String [0..1]

EcucContainerDef

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

<span id="page-23-3"></span>**Figure 2.3: ECU Configuration Parameter Definition top-level structure**

<span id="page-23-4"></span>**[TPS\_ECUC\_02002] Generic structure of all AUTOSAR templates** d The generic structure of all AUTOSAR templates is described in detail in the AUTOSAR Generic

<span id="page-23-5"></span>**[TPS\_ECUC\_02130] Standardized Module Definition package structure** d The Standardized Module Definition (StMD) as delivered by AUTOSAR [\[7\]](#page-13-5) shall be pro-

<span id="page-23-6"></span>**[TPS\_ECUC\_06070] Sorting of Ecu Configuration Parameter Definitions** d Ecu

<span id="page-23-2"></span><sup>3</sup>A Software Module might be Basic Software, RTE, Application Software Component or Complex Driver; see AUTOSAR Glossary [\[6\]](#page-13-6). The approach of Ecu configuration may be applied to nonstandardized AUTOSAR Software modules (Application Software Component or Complex Driver) using

24 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-23-0"></span>**2.3 ECU Configuration Parameter Definition Metamodel**

<span id="page-23-1"></span>**2.3.1 ECU Configuration Parameter Definition top-level structure**

AtpBlueprint AtpBlueprintable EcucDefinitionCollection

vided inside the package structure */AUTOSAR/EcucDefs/*.c*()*

Configuration Parameter Definitions shall be sorted alphabetically.c*()*

+module 0..\*

«atpUriDef»

structure please refer to chapter [2.4.1.](#page-106-1)

Structure Template [\[4\]](#page-13-3).c*()*

the Vendor Specific Module Definition.

The two major building blocks for the specification of ECU Configuration Parameter Definitions are containers and parameters/references. With the ability to establish relationships between containers and parameters and the means to specify references, the definition of parameters has enough power for the needs of the ECU Configuration.

The definition of each Software Module's[3](#page-23-2) configuration has at the top level the structure shown in figure [2.3.](#page-23-3) For an overview of the complete ECU Configuration top level

> PackageableElement ARElement

<span id="page-24-2"></span>**[TPS\_ECUC\_02003] [EcucDefinitionCollection](#page-24-0) class** d First ECU Configuration specific class is the [EcucDefinitionCollection](#page-24-0) which inherits from [AREle](#page-285-1)[ment](#page-285-1). Through this inheritance the [EcucDefinitionCollection](#page-24-0) can be part of an AUTOSAR [ARPackage](#page-285-2) and thus part of an AUTOSAR description.c*[\(RS\\_ECUC\\_-](#page-246-3)*

<span id="page-24-4"></span>**[TPS\_ECUC\_02149] Existence of [EcucDefinitionCollection](#page-24-0).[module](#page-24-1)** d An [EcucDefinitionCollection](#page-24-0) without any references to [EcucModuleDef](#page-31-1) has no effect on the Ecu configuration and should not occur **when the ECU Configuration**

<span id="page-24-3"></span>**[TPS\_ECUC\_02065] [EcucModuleDef](#page-31-1) class** d The ECU Configuration Parameter Definition of one module is called [EcucModuleDef](#page-31-1) and inherits from [ARElement](#page-285-1).c

[ARElement](#page-285-1) itself inherits from [PackageableElement](#page-301-0), [Identifiable](#page-295-0) and [Re](#page-304-0)[ferrable](#page-304-0) which has two consequences: First, each [Referrable](#page-304-0) has to have a machine readable [shortName](#page-305-0). Second, the [Identifiable](#page-295-0) introduces the concept of a namespace for the contained [Identifiable](#page-295-0) objects, so those objects need to have unique [shortName](#page-305-0)s in the scope of that namespace. For additional information about the consequences of being a [Referrable](#page-304-0) and [Identifiable](#page-295-0) and the additional

**[TPS\_ECUC\_02004][EcucDefinitionCollection](#page-24-0) collects all references to individual module configuration definitions** d The use-case of the [EcucDefinition-](#page-24-0)[Collection](#page-24-0) class is to collect all references to individual module configuration definitions of the AUTOSAR ECU Configuration. Therefore the [EcucDefinitionCollec](#page-24-0)[tion](#page-24-0) specifies a reference relationship to the definition of several Software Modules in

Please note that it is allowed to have several [EcucDefinitionCollection](#page-24-0)s to collect the [EcucModuleDef](#page-31-1)s based on various criteria e.g. modules from different ven-

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within the AUTOSAR

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

**Table 2.1: EcucDefinitionCollection**

25 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

software modules.

<span id="page-24-1"></span>module [EcucModuleDef](#page-31-1) \* ref References to the module definitions of individual

**Tags:** atp.recommendedPackage=EcucDefinitionCollections

attributes please refer to the AUTOSAR Generic Structure Template [\[4\]](#page-13-3).

*[00032\)](#page-246-3)*

*[\(RS\\_ECUC\\_00050\)](#page-246-4)*

the [module](#page-24-1) attribute.c*()*

*Class* **EcucDefinitionCollection**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

<span id="page-24-0"></span>templates structure.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*[Referrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

dors.

**Parameter definition is complete**.c*()*

<span id="page-25-0"></span>**2.3.1.1 Usage of the Admin Data**

module definition.

<span id="page-25-1"></span>information.

**Example 2.1**

**<ADMIN-DATA>**

**</ADMIN-DATA>**

c*()*

**<DOC-REVISIONS> <DOC-REVISION>**

**</DOC-REVISION> </DOC-REVISIONS>**

[AdminData](#page-287-0) is an attribute of [Identifiable](#page-295-0) [\[4\]](#page-13-3) and can be used to set administrative information for an element (e.g. version information). Such administrative information can be set for the whole ECU Configuration Parameter Definition XML file and for each

<span id="page-25-2"></span>**[TPS\_ECUC\_06004] [AdminData](#page-287-0) field in ECU Configuration Parameter Definition XML file** d An [AdminData](#page-287-0) field is required at the beginning of every ECU Configuration Parameter Definition XML file (regardless whether it is the StMD or the VSMD file) to

Example [2.1](#page-25-1) shows how [AdminData](#page-287-0) can be used for the whole ECU Configuration Parameter Definition file. For the files provided by AUTOSAR the [AdminData](#page-287-0) shall be filled out with the AUTOSAR release information (Release and Revision number). For the files provided by Vendor the [AdminData](#page-287-0) shall be filled out with the Vendor release

**[TPS\_ECUC\_06005] Usage of [AdminData](#page-287-0) on [EcucModuleDef](#page-31-1) is mandatory** dFor each module definition, the revision of the StMD shall be provided. For the VSMD the AUTOSAR release version and the vendor's own version information shall be provided.

<span id="page-25-3"></span>**[TPS\_ECUC\_08053] AUTOSAR release version in VSMD** dIn the VSMD the

• [DocRevision](#page-292-0).[revisionLabel](#page-293-0) shall be set to the AUTOSAR release number.

26 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

allow the setting of [AdminData](#page-287-0) for the whole XML File.c*()*

**<!--optional\_file\_revision-->**

**<REVISION-LABEL>**4.1.0**</REVISION-LABEL> <!--AUTOSAR\_or\_VendorShortName--> <ISSUED-BY>**AUTOSAR**</ISSUED-BY> <!--optional\_file\_date--> <DATE>**2014-10-31**</DATE>**

The usage of [AdminData](#page-287-0) on [EcucModuleDef](#page-31-1) is mandatory.c*()*

AUTOSAR release version shall be provided in following format:

• [DocRevision](#page-292-0).[issuedBy](#page-293-1) shall be set to AUTOSAR.

Example [2.2](#page-26-1) shows that there are possibilities to specify several elements for the [AdminData](#page-287-0). The initial one would be provided by AUTOSAR, the additional one is the

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

<span id="page-26-1"></span>vendor's information which is based on the AUTOSAR one.

**<REVISION-LABEL>**4.2.1**</REVISION-LABEL>**

**<REVISION-LABEL>**15.3.0**</REVISION-LABEL>**

**<DATE>**2007-06-21T09:30:00+01:00**</DATE>**

the following tagged value pairs can be used (see example [2.3\)](#page-26-2):

**<REVISION-LABEL-P-1>**2.1.1**</REVISION-LABEL-P-1>**

AUTOSAR provides support for life cycle handling, defined in the Generic Structure Template [\[4\]](#page-13-3). A standardized usage of this approach is defined in the Standardization

For the definition of ECU Configuration Parameters there is support in the MetaModel to annotate the life cycle state of each [EcucDefinitionElement](#page-44-0). For the annotation

27 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<ISSUED-BY>**AUTOSAR**</ISSUED-BY>**

**<ISSUED-BY>**VendorX**</ISSUED-BY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DATE>**2014-10-31**</DATE>**

**<!--predecessor -->**

**Example 2.2**

**<DESC>**

**</DESC> <ADMIN-DATA>**

**<ECUC-MODULE-DEF>**

**<DOC-REVISIONS> <DOC-REVISION>**

> **</DOC-REVISION> <DOC-REVISION>**

**</DOC-REVISION> </DOC-REVISIONS>**

<span id="page-26-0"></span>**2.3.1.2 Life Cycle definition**

**</ADMIN-DATA>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

Template [\[3\]](#page-13-2).

<span id="page-26-2"></span>**Example 2.3**

• atp.Status

• atp.StatusComment

• atp.StatusRevisionBegin

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<LIFE-CYCLE-INFO-SET>**

**LC-STATE-REF> <DEFAULT-PERIOD-BEGIN>**

**</DEFAULT-PERIOD-BEGIN> <LIFE-CYCLE-INFOS> <LIFE-CYCLE-INFO>**

**OBJECT-REF>**

**-STATE-REF> <PERIOD-BEGIN>**

**<USE-INSTEAD-REFS>**

**</USE-INSTEAD-REFS> </LIFE-CYCLE-INFO> </LIFE-CYCLE-INFOS>**

**</LIFE-CYCLE-INFO-SET>**

**</PERIOD-BEGIN>**

**<REMARK> <P>**

**</P> </REMARK>**

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<DEFAULT-LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GenDef/

**<LC-STATE-REF DEST=**"LIFE-CYCLE-STATE"**>**/AUTOSAR/GenDef/

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<L-1 L=**"EN"**>**obsolete since R4.1.1**</L-1>**

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToFrameTriggeringRef**</USE-INSTEAD-REF>**

EcuC/EcucConfigSet/EcucPduCollection/Pdu/ SysTPduToPduTriggeringRef**</USE-INSTEAD-REF>**

are allowed to have the atp.Status set according to [\[TPS\\_ECUC\\_06091\]](#page-28-1).

[\[TPS\\_ECUC\\_06091\]](#page-28-1) is only valid for the StMD and not for the VSMD.

**<USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF DEST=**"LIFE-CYCLE-STATE-DEFINITION-GROUP"**>**/AUTOSAR/GenDef/LifeCycleStateDefinitionGroups/ AutosarLifeCycleStates**</USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF>**

If a [EcucParamConfContainerDef](#page-38-0) in the StMD has the atp.Status set to a value then the included aggregation of [parameter](#page-38-1)s, [reference](#page-38-2)s and [subContainer](#page-38-3)s

There "1" means allowed and "0" means not allowed combination. Please note that the

28 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/valid**</DEFAULT-**

**<LC-OBJECT-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/EcuC/ EcucConfigSet/EcucPduCollection/Pdu/SysTPduToFrameMappingRef**</LC-**

LifeCycleStateDefinitionGroups/AutosarLifeCycleStates/obsolete**</LC**

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

**<USE-INSTEAD-REF DEST=**"ECUC-DEFINITION-ELEMENT"**>**/AUTOSAR/EcucDefs/

Status of included aggregation

Status of reference target

<span id="page-28-1"></span>**[TPS\_ECUC\_06091] Matrix of allowed status value combinations of EcucParam-ConfContainerDef and aggregations of EcucParameterDef/EcucAbstractRefer-**

Status of EcucParamConfContainerDef draft valid obsolete removed

If a [EcucAbstractReferenceDef](#page-70-1) in the StMD has the atp.Status set to a value then the target of this reference is allowed to have the atp.Status set according to

<span id="page-28-2"></span>**[TPS\_ECUC\_06092] Matrix of allowed status value combinations of referenced**

Status of EcucAbstractReferenceDef draft valid obsolete removed

Please note that in the current StMD only the atp.Status values "valid", "obsolete" and

AUTOSAR provides support for integrated and well-structured documentation. More details about the AUTOSAR Documentation Support concept can be found in the

• a single paragraph can be inserted in any [Identifiable](#page-295-0) element using the

• a documentation block is available in any [Identifiable](#page-295-0) element as [intro](#page-297-1)[duction](#page-297-1). This type of documentation is typically used to capture a short intro-

• a standalone documentation structured into multiple chapters is also offered in AUTOSAR. It is provided as [Documentation](#page-293-2) which is an [ARElement](#page-285-1) of its own

29 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

duction about the role of an element or respectively how it is built.

draft 1 1 0 0 valid 0 1 0 0 obsolete 1 1 1 0 removed 1 1 1 1

draft 1 0 1 1 valid 1 1 1 1 obsolete 0 0 1 1 removed 0 0 0 1

**enceDef/EcucContainerDef in the StMD** d

**targets of a [EcucAbstractReferenceDef](#page-70-1)** d

c*()*

c*()*

"draft" are used.

<span id="page-28-0"></span>**2.3.1.3 Documentation Support**

[desc](#page-297-0) element.

AUTOSAR Generic Structure Template [\[4\]](#page-13-3).

The documentation can be specified within in the following levels:

rights allowing for a reference to the documents context.

[\[TPS\\_ECUC\\_06092\]](#page-28-2).

With the introduction of this concept the container and parameter notes in the ECU Configuration Parameter Definition XML file are split into a [desc](#page-297-0) and an [introduc](#page-297-1)[tion](#page-297-1) field. The [desc](#page-297-0) field contains a brief description about the element and the [introduction](#page-297-1) field contains the documentation about how the element is built and

In the ECU Configuration Parameter Definition XML file of the current AUTOSAR Release the proper usage of the [desc](#page-297-0) and the [introduction](#page-297-1) fields is not guaranteed. Therefore the content of the [desc](#page-297-0) and [introduction](#page-297-1) shall be read as one cohesive

> **<L-2 L=**"EN"**>**This container contains the Driver configuration ( parameters) depending on grouping of channels**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

Example [2.5](#page-29-1) shows the usage of the [Documentation](#page-293-2) element to describe elements like chapters, lists, tables and figures. For details on this description means please

**<IDENTIFIABLE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/Adc**</IDENTIFIABLE-**

30 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<L-1 L=**"EN"**>**This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They shall be added in the Vendor Specific Module Definition.**<**

<span id="page-29-0"></span>Example [2.4](#page-29-0) shows the split of the [desc](#page-297-0) and [introduction](#page-297-1).

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

<span id="page-29-1"></span>refer to the AUTOSAR Generic Structure Template [\[4\]](#page-13-3).

**<SHORT-NAME>**AUTOSAR\_Adc**</SHORT-NAME>**

used.

note.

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

**<INTRODUCTION>**

**/L-1>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**Adc\_AddInfo**</SHORT-NAME>**

**<DOCUMENTATION-CONTEXT>**

**</DOCUMENTATION-CONTEXT>**

**REF>**

**</INTRODUCTION>**

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**AdcHwUnit**</SHORT-NAME>**

**<DOCUMENTATION-CONTENT>**

**</P> <LIST> <ITEM>**

> **</ITEM> <ITEM>**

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

**</ROW> <ROW>**

**</ROW> </TBODY> </TGROUP> </TABLE> </CHAPTER>**

**</DOCUMENTATION-CONTENT>**

**</DOCUMENTATION>**

**</ROW> </THEAD> <TBODY> <ROW>**

**<SHORT-NAME>**Introduction**</SHORT-NAME>**

**<P><L-1 L=**"EN"**>**The ADC module initializes and controls the internal Analogue Digital Converter Unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source for a conversion.**</L-1></P>**

**<P><L-1 L=**"EN"**>**The consistency of the group channel results can be

**<P><L-1 L=**"EN"**>**Using group notification mechanism**</L-1></P>**

**<P><L-1 L=**"EN"**>**column1**</L-1></P>**

**<P><L-1 L=**"EN"**>**column2**</L-1></P>**

**<P><L-1 L=**"EN"**>**element11**</L-1></P>**

**<P><L-1 L=**"EN"**>**element12**</L-1></P>**

**<P><L-1 L=**"EN"**>**element21**</L-1></P>**

**<P><L-1 L=**"EN"**>**element22**</L-1></P>**

31 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

obtained with the following methods on the application side:**</L-1>**

**<P><L-1 L=**"EN"**>**Polling via API function Adc\_GetGroupStatus**</L-1><**

**<CHAPTER>**

<span id="page-31-0"></span>**2.3.2 ECU Configuration Module Definition**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

<span id="page-31-1"></span>as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

<span id="page-31-6"></span>[EcucConfiguration](#page-51-1) [VariantEnum](#page-51-1)

Software Components and generic ECU Configuration.

its enclosing [ARPackage](#page-285-2).c*()*

*[\(RS\\_ECUC\\_00015\)](#page-246-5)*

<span id="page-31-4"></span>postBuildVariant Support

refinedModule

supported ConfigVariant

<span id="page-31-5"></span>Def

*Class* **EcucModuleDef**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

the ECU Configuration Parameters of one Software Module[4](#page-31-2)

**[TPS\_ECUC\_02005] [EcucModuleDef](#page-31-1) class** d The class [EcucModuleDef](#page-31-1) is defining

[ARElement](#page-285-1), so each individual [EcucModuleDef](#page-31-1) needs to have a unique name within

<span id="page-31-8"></span>**[TPS\_ECUC\_02059] Number of instances of a BSW module in the ECU Configuration Value description** d The [EcucModuleDef](#page-31-1) is using the [EcucDefinitionEle](#page-44-0)[ment](#page-44-0) attributes to specify how many instances of that specific module are allowed in the ECU Configuration Value description (see [\[TPS\\_ECUC\\_02008\]](#page-43-2) for more details).c

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix [CIdentifier](#page-290-0) 0..1 attr For modules where several instances of the VSMD can

<span id="page-31-3"></span>container [EcucContainerDef](#page-35-0) \* aggr Aggregates the top-level container definitions of this

<span id="page-31-7"></span>*[DefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

be defined the apiServicePrefix defines the API namespace of the derived instances, e.g. Cdd, Xfrm

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

(ComXf, SomeIpXf, E2EXf).

specific module definition. **Stereotypes:** atpSplitable

**Stereotypes:** atpUriDef

atp.Splitkey=container.shortName xml.sequenceOffset=11

**Tags:**

[EcucModuleDef](#page-31-1) 0..1 ref Optional reference from the Vendor Specific Module

**Table 2.2: EcucModuleDef**

<span id="page-31-2"></span><sup>4</sup>A Software Module is not restricted to the BSW Modules but also includes the RTE, Application

32 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Boolean 0..1 attr Indicates if a module supports different post-build variants

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *[Ecuc](#page-44-0)*

AUTOSAR CP R23-11

. It is inheriting from

**[TPS\_ECUC\_02094] [EcucModuleDef](#page-31-1) is able to aggregate container definitions** d The [EcucModuleDef](#page-31-1) aggregates container definitions ([EcucModuleDef](#page-31-1)) with the role name [container](#page-31-3) which may hold other container definitions, parameter defini-

<span id="page-32-7"></span>**[TPS\_ECUC\_02150] Existence of [EcucModuleDef](#page-31-1).[container](#page-31-3)** d An [EcucMod](#page-31-1)[uleDef](#page-31-1) without any [EcucContainerDef](#page-35-0) has no effect on the Ecu configuration and should not occur **when the ECU Configuration Parameter definition is complete**.c

<span id="page-32-3"></span>**[TPS\_ECUC\_08012] Module support for post-build variants** dThe [postBuild-](#page-31-4)[VariantSupport](#page-31-4) attribute of the [EcucModuleDef](#page-31-1) specifies if this [EcucModuleDef](#page-31-1)

<span id="page-32-4"></span>**[constr\_5507] Value of [EcucContainerDef](#page-35-0).[postBuildVariantMultiplicity](#page-36-0) if [postBuildVariantSupport](#page-31-4) is set to false** dIf [postBuildVariantSupport](#page-31-4) is set to false, every [EcucContainerDef](#page-35-0) in this [EcucModuleDef](#page-31-1) with [upperMul](#page-45-0)[tiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1) shall have its [postBuildVariant-](#page-36-0)

<span id="page-32-5"></span>**[constr\_5509] Value of [postBuildVariantMultiplicity](#page-47-0) if [postBuildVari](#page-31-4)[antSupport](#page-31-4) is set to false** dIf [postBuildVariantSupport](#page-31-4) is set to false, every [EcucCommonAttributes](#page-47-1) in this [EcucModuleDef](#page-31-1) with [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1) shall have its [postBuildVariantMultiplic-](#page-47-0)

<span id="page-32-6"></span>**[constr\_5510] Value of [postBuildVariantValue](#page-47-2) if [postBuildVariantSup](#page-31-4)[port](#page-31-4) is set to false** dIf [postBuildVariantSupport](#page-31-4) is set to false, every [Ecuc-](#page-47-1)[CommonAttributes](#page-47-1) in this [EcucModuleDef](#page-31-1) shall have its [postBuildVariant-](#page-47-2)

<span id="page-32-1"></span>**[TPS\_ECUC\_02095] VSMD refines the StMD** d The reference [re](#page-31-5)[finedModuleDef](#page-31-5) from an [EcucModuleDef](#page-31-1) with the [category](#page-297-2) *VEN-DOR\_SPECIFIC\_MODULE\_DEFINITION* to an [EcucModuleDef](#page-31-1) with the [category](#page-297-2) *STANDARDIZED\_MODULE\_DEFINITION* specifies that the source [EcucModuleDef](#page-31-1) is the *Vendor Specific Module Definition* which refines the referenced Standardized

<span id="page-32-2"></span>**[TPS\_ECUC\_06076] Use cases where the reference [refinedModuleDef](#page-31-5) is mandatory** dThe [refinedModuleDef](#page-31-5) reference is mandatory if the [Ecuc-](#page-31-1)[ModuleDef](#page-31-1) with the [category](#page-297-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* actually refines the [EcucModuleDef](#page-31-1) with the [category](#page-297-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of Com

BSW module refines Standardized Module Definition of Com BSW module).c*()*

<span id="page-32-0"></span><sup>5</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

33 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

supports different variation points bound at post-build time (post-build variants)[5](#page-32-0)

tions and reference definitions.c*()*

means yes, false means no.c*()*

[ity](#page-47-0) attribute set to false.c*()*

[Value](#page-47-2) attribute set to false.c*()*

[EcucModuleDef](#page-31-1).c*()*

[Multiplicity](#page-36-0) attribute set to false.c*()*

*()*

AUTOSAR CP R23-11

. true

<span id="page-33-4"></span>**[TPS\_ECUC\_06077] Use cases where the reference [refinedModuleDef](#page-31-5) is optional** dThe [refinedModuleDef](#page-31-5) reference is not necessary if the [Ecuc-](#page-31-1)[ModuleDef](#page-31-1) with the [category](#page-297-2) *VENDOR\_SPECIFIC\_MODULE\_DEFINITION* does not actually refines any [EcucModuleDef](#page-31-1)s with the [category](#page-297-2) *STANDARD-IZED\_MODULE\_DEFINITION* (e.g. Vendor Specific Module Definition of CDD which

<span id="page-33-2"></span>**[TPS\_ECUC\_06044] [refinedModuleDef](#page-31-5) reference in the StMD** d The reference [refinedModuleDef](#page-31-5) from an [EcucModuleDef](#page-31-1) with the category *STANDARD-*

STANDARDIZED\_MODULE\_DEFINITION The [EcucModuleDef](#page-31-1) class is used to describe the Standardized Module Definition (StMD) VENDOR\_SPECIFIC\_MODULE\_DEFINITION The [EcucModuleDef](#page-31-1) class is used to describe Vendor Specific Module

The [category](#page-297-2) attribute shall be used to clearly distinguish between the different roles of the

<span id="page-33-3"></span>**[constr\_3022] [EcucModuleDef](#page-31-1) category restriction** dThe category definition shall

**[TPS\_ECUC\_02096] Supported configuration variants in a BSW module** d The [EcucModuleDef](#page-31-1) specifies which configuration variants are supported by this software modules configuration using the element [supportedConfigVariant](#page-31-6). For each con-

For a detailed description how the configuration variants are related to the configuration

In figure [2.4](#page-33-0) an example of the top-level structure is provided and in the example [2.6](#page-34-1) the corresponding ECU Configuration Parameter Definition XML file extract is shown. In the example XML also the overall XML structure of AUTOSAR descriptions is shown. The corresponding ECU Configuration Value description XML file extract is shown in

> <span id="page-33-0"></span>AUTOSARParameterDefinition: EcucDefinitionCollection

**Figure 2.4: ECU Configuration Definition example**

34 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Definition

does not contribute to the ComStack configuration).c*()*

*IZED\_MODULE\_DEFINITION* shall not be used.c*()*

*category Meaning*

be restricted to exactly the two defined ones:

classes please refer to section [2.3.4.3.2.](#page-49-0)

• VENDOR\_SPECIFIC\_MODULE\_DEFINITION

figuration variant that is supported one entry shall be provided.c*()*

• STANDARDIZED\_MODULE\_DEFINITION

[EcucModuleDef](#page-31-1) class.

c*()*

c*()*

example [2.28.](#page-112-0)

<span id="page-33-1"></span>**[TPS\_ECUC\_06043] [EcucModuleDef](#page-31-1) class categories** d

<span id="page-34-1"></span>**Example 2.6**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**EcucDefs**</SHORT-NAME>**

**<ECUC-DEFINITION-COLLECTION>**

**MODULE-REF>**

**</ECUC-DEFINITION-COLLECTION>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

**</SUPPORTED-CONFIG-VARIANTS>**

**-VARIANT>**

**<CONTAINERS> <!-- ... --> </CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-34-0"></span>**2.3.3 Container Definition**

is introduced.

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<MODULE-REFS>**

**</MODULE-REFS>**

**<ECUC-MODULE-DEF>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**AUTOSARParameterDefinition**</SHORT-NAME>**

**<!-- Further references to module definitions -->**

**<MODULE-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</**

**<L-2 L=**"EN"**>**Configuration Parameter Definition of the RTE**</L-2>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG**

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

In the next sections the structure of containers, individual parameters and references

There are two specializations of a container definition. The abstract class [EcucCon-](#page-35-0)

35 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[tainerDef](#page-35-0) is used to gather the common features (see figure [2.5\)](#page-35-1).

MultilanguageReferrable Traceable

+trace 0..\*

EcucAbstractConfigurationClass + configClass: EcucConfigurationClassEnum [0..1] + configVariant: EcucConfigurationVariantEnum [0..1]

EcucMultiplicityConfigurationClass

EcucParamConfContainerDef

**Figure 2.5: Class diagram for parameter container definition**

*Base ARObject*, *AtpDefinition*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.container,](#page-82-1) [EcucModuleDef](#page-31-1)[.container,](#page-31-3) [EcucParamConfContainerDef](#page-38-0)[.sub](#page-38-3)

destinationUri [EcucDestinationUriDef](#page-81-0) \* ref Several destinationUris can be defined for an Ecuc

origin String 0..1 attr This attribute specifies whether this configuration

5

36 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Defs.

**Stereotypes:** atpUriDef

**Tags:** xml.name

whether it is vendor-specific.

\* aggr Specifies which MultiplicityConfigurationClass this

+subContainer 0..\*

«atpSplitable»

AtpDefinition Identifiable

> «atpUriDef» +relatedTraceItem

0..1

+multiplicityConfigClass

«atpSplitable» +parameter 0..\*

«atpSplitable»

ContainerDef. With such destinationUris an Ecuc ContainerDef is applicable for several EcucUriReference

has the Category STANDARDIZED\_MODULE\_ DEFINITION. If the category attribute of the EcucModule

Def is set to VENDOR\_SPECIFIC\_MODULE\_ DEFINITION and if the upperMultiplicity is greater than the lowerMultiplicity then this aggregation is mandatory.

Plural=MULTIPLICITY-CONFIG-CLASSES

container is an AUTOSAR standardized container or

container is available for which ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef

+reference 0..\*

0..\*

EcucContainerDef

EcucDefinitionElement + scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

*Note* Base class used to gather common attributes of configuration container definitions.

+ origin: String [0..1]

<span id="page-35-1"></span><span id="page-35-0"></span>«atpSplitable»

*Class EcucContainerDef* (abstract)

<span id="page-35-3"></span>[Container](#page-38-3)

<span id="page-35-2"></span>[EcucMultiplicity](#page-51-2) [ConfigurationClass](#page-51-2)

+choice 0..\*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* [EcucChoiceContainerDef,](#page-40-0) [EcucParamConfContainerDef](#page-38-0)

*Attribute Type Mult. Kind Note*

«atpVariation»

EcucChoiceContainerDef

multiplicity ConfigClass

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

AUTOSAR CP R23-11

EcucCommonAttributes

EcucCommonAttributes EcucAbstractReferenceDef + withAuto: Boolean [0..1]

EcucParameterDef + symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE

means yes, FALSE means no.

definition shall be provided with an index.

4

**Table 2.3: EcucContainerDef**

**[TPS\_ECUC\_02044] Number of instances of a [EcucContainerDef](#page-35-0) in the ECU Configuration Value description** d Each [EcucContainerDef](#page-35-0) also has the features of [EcucDefinitionElement](#page-44-0) which enables to specify for each [EcucContain](#page-35-0)[erDef](#page-35-0) how often it is allowed to occur in the ECU Configuration Value description

<span id="page-36-1"></span>**[TPS\_ECUC\_08000] Different number of [EcucContainerDef](#page-35-0) instances in different configuration times** dThe assignment of [configClass](#page-50-0)es to [configVari](#page-50-1)[ant](#page-50-1)s of the [EcucContainerDef](#page-35-0).[multiplicityConfigClass](#page-35-2) specifies when (i.e. [PreCompile](#page-51-3) time, [Link](#page-51-4) time, [PostBuild](#page-51-5) time) the number of instances of this [EcucContainerDef](#page-35-0) at latest may change for each implementation variant of the [EcucModuleDef](#page-31-1) (i.e. [VariantPreCompile](#page-52-0), [VariantLinkTime](#page-52-1), [VariantPost-](#page-52-2)

For example if a [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) of one container equals [PostBuild](#page-51-5) for [multiplicityConfigClass](#page-35-2).[configVariant](#page-50-1) [Variant-](#page-52-2)[PostBuild](#page-52-2), this means that the number of instances of this container at latest may change at post-build time (i.e. updated post-build configurations may contain different

The assignment of [configClass](#page-50-0)es to [configVariant](#page-50-1)s is described in Section

<span id="page-36-3"></span>**[constr\_5500] Applicability of the [multiplicityConfigClass](#page-35-2) attribute** dThe [multiplicityConfigClass](#page-35-2) attribute is applicable only to [EcucContainerDef](#page-35-0)s

<span id="page-36-4"></span>**[constr\_5504] Removing an instance of the [EcucContainerDef](#page-35-0) at post-build time** dOnly instances of [EcucContainerDef](#page-35-0)s with [multiplicityConfigClass](#page-35-2)[.](#page-50-0) [configClass](#page-50-0) set to [PostBuild](#page-51-5) in the [multiplicityConfigClass](#page-35-2).[config-](#page-50-1)[Variant](#page-50-1) [VariantPostBuild](#page-52-2) which are not referenced or are exclusively referenced by [EcucAbstractReferenceDef](#page-70-1)s with [valueConfigClass](#page-48-0).[configClass](#page-50-0) set to [PostBuild](#page-51-5) in the [valueConfigClass](#page-48-0).[configVariant](#page-50-1) [VariantPostBuild](#page-52-2) and have been introduced at post-build time (not part of the initial configuration before post-

<span id="page-36-2"></span>**[TPS\_ECUC\_08003] Usage of [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) attribute is independent of its aggregated [subContainer](#page-38-3)s** dAn [EcucContain](#page-35-0)[erDef](#page-35-0) may have the attribute [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) set to

37 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

which have [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1).c*()*

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

<span id="page-36-0"></span>Boolean 0..1 attr Indicates if a container may have different number of

*Class EcucContainerDef* (abstract)

later on (see [\[TPS\\_ECUC\\_02008\]](#page-43-2) for more details).c*()*

number of instances of this container, e.g. ComIPdu).

build updates) can be removed at post-build time.c*()*

postBuildVariant Multiplicity

[Build](#page-52-2)).c*()*

[2.3.4.3.2.](#page-49-0)

. true means yes, false means

[PostBuild](#page-51-5) in the [multiplicityConfigClass](#page-35-2).[configVariant](#page-50-1) [VariantPost-](#page-52-2)[Build](#page-52-2) even if one or more of its aggregated [EcucContainerDef](#page-35-0)s in the role [sub-](#page-38-3)[Container](#page-38-3) have the attribute [multiplicityConfigClass](#page-47-3).[configClass](#page-50-0) set to [PreCompile](#page-51-3) or [Link](#page-51-4) in the [valueConfigClass](#page-48-0).[configVariant](#page-50-1) [VariantPost-](#page-52-2)

If a container "A" has the attribute [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) set to [PostBuild](#page-51-5) and its sub-container "B" set to [Link](#page-51-4), it is not possible to add a new instance "b2" of sub-container "B" to the existing container instance "a1" of "A" in postbuild time. However, it is allowed to add a new instance "a2" of the container "A"

<span id="page-37-3"></span>**[TPS\_ECUC\_08013] Different number of [EcucContainerDef](#page-35-0) instances in different post-build variants** dThe [postBuildVariantMultiplicity](#page-36-0) attribute of the [EcucContainerDef](#page-35-0) specifies if a different number of instances of this [EcucCon-](#page-35-0)

<span id="page-37-2"></span>**[constr\_5506] Applicability of [postBuildVariantMultiplicity](#page-36-0) attribute** dThe [postBuildVariantMultiplicity](#page-36-0) attribute of [EcucContainerDef](#page-35-0) is applicable only to [EcucContainerDef](#page-35-0)s which have [upperMultiplicity](#page-45-0) greater than [low-](#page-44-1)

<span id="page-37-4"></span>**[TPS\_ECUC\_08014] Usage of [postBuildVariantMultiplicity](#page-36-0) attribute is independent of aggregated [subContainer](#page-38-3)s** dAn [EcucContainerDef](#page-35-0) may have the attribute [postBuildVariantMultiplicity](#page-36-0) set to true even if one or more of its aggregated [EcucContainerDef](#page-35-0)s in the role [subContainer](#page-38-3) have the attribute

If container "A" has [postBuildVariantMultiplicity](#page-36-0) attribute set to true and its sub-container "B" set to false, it is not possible to have a different number of instances of "B" in the same instance of "A" in different post-build variants. However it is allowed to have a different number of instances of container "A" where new instances may have

<span id="page-37-1"></span>**[constr\_3235] [EcucModuleDef](#page-31-1) that relies on [EcucContainerDef](#page-35-0)s with [mul](#page-47-3)[tiplicityConfigClass](#page-47-3) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1)** dIf one [EcucModuleDef](#page-31-1) relies on the [EcucContainerDef](#page-35-0)s with [multiplicityCon](#page-47-3)[figClass](#page-47-3).[configClass](#page-50-0) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1), the number of instances of these [EcucContainerDef](#page-35-0)s can only be changed at [Link](#page-51-4)[/](#page-51-5) [PostBuild](#page-51-5) time if the corresponding [EcucModuleConfigurationValues](#page-109-0) of the using [EcucModuleDef](#page-31-1) has the [implementationConfigVariant](#page-110-0) set to [Vari-](#page-52-1)

Note: [\[constr\\_3235\]](#page-37-1) shall be checked by the using module, i.e., the module that is not post-build capable shall assure that the number of the post-build container instances

<span id="page-37-0"></span><sup>6</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

38 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

together with a new instance "b2" of its sub-container "B".

[tainerDef](#page-35-0) may exist in different post-build variants[6](#page-37-0)

[postBuildVariantMultiplicity](#page-36-0) set to false.c*()*

arbitrary number of instances of container "B".

[antLinkTime](#page-52-1)/[VariantPostBuild](#page-52-2), respectively.c*()*

used from other modules is not changed.

[Build](#page-52-2).c*()*

no.c*()*

[erMultiplicity](#page-44-1).c*()*

<span id="page-38-4"></span>**[constr\_3238] [EcucModuleDef](#page-31-1) that relies on [EcucContainerDef](#page-35-0) with [post-](#page-36-0)[BuildVariantMultiplicity](#page-36-0) set to true of another [EcucModuleDef](#page-31-1)** dIf one [EcucModuleDef](#page-31-1) relies on the [EcucContainerDef](#page-35-0)s with [postBuildVariantMul](#page-36-0)[tiplicity](#page-36-0) set to true of another [EcucModuleDef](#page-31-1), the number of instances of these [EcucContainerDef](#page-35-0)s can can only differ in different post-build variants if the imple-

Note: [\[constr\\_3238\]](#page-38-4) shall be checked by the using module, i.e., the module that does not support post-build variation shall assure that the number of post-build variable con-

**[TPS\_ECUC\_02007] [EcucParamConfContainerDef](#page-38-0) class** d A [EcucParamConf-](#page-38-0)[ContainerDef](#page-38-0) is the main container class definition and can contain other containers,

*Note* Used to define configuration containers that can hierarchically contain other containers and/or parameter

*Aggregated by* [EcucChoiceContainerDef](#page-40-0)[.choice,](#page-40-1) [EcucDestinationUriPolicy.](#page-82-0)[container,](#page-82-1) [EcucModuleDef](#page-31-1)[.container,](#page-31-3) [Ecuc](#page-38-0)

ContainerDef.

ContainerDef.

ContainerDef.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=parameter.shortName

**Tags:** atp.Splitkey=reference.shortName

**Tags:** atp.Splitkey=subContainer.shortName

\* aggr The references defined within the EcucParamConf

<span id="page-38-1"></span>parameter [EcucParameterDef](#page-56-0) \* aggr The parameters defined within the EcucParamConf

<span id="page-38-3"></span>subContainer [EcucContainerDef](#page-35-0) \* aggr The containers defined within the EcucParamConf

**Table 2.4: EcucParamConfContainerDef**

One example of a [EcucContainerDef](#page-35-0) and its embedding in the ECU Configuration Parameter Definition is shown in figure [2.6.](#page-38-5) One [EcucModuleDef](#page-31-1) Rte is specified being part of the [EcucDefinitionCollection](#page-24-0). Two containers of type [EcucParam-](#page-38-0)

When specifying the containment relationship between the [EcucModuleDef](#page-31-1) and containers the role name [container](#page-31-3) is used. When specifying the containment relationship between two containers an aggregation with the role name [subContainer](#page-38-3) at the

> AUTOSARParameterDefinition: EcucDefinitionCollection

<span id="page-38-5"></span>**Figure 2.6: Example of an object diagram for container definition**

39 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ConfContainerDef](#page-38-0) are specified as part of the module definition.

*Base ARObject*, *AtpDefinition*, *[EcucContainerDef](#page-35-0)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

mentation of the using [EcucModuleDef](#page-31-1) supports post-build variations.c*()*

tainer instances used from other modules is the same in all variants.

configuration parameters and references.c*()*

*[Referrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[ParamConfContainerDef.](#page-38-0)[subContainer](#page-38-3) *Attribute Type Mult. Kind Note*

*Class* **EcucParamConfContainerDef**

<span id="page-38-0"></span>definitions.

<span id="page-38-2"></span>reference [EcucAbstractReference](#page-70-1) [Def](#page-70-1)

contained container is used.

. The corresponding ECU Configuration

In the XML outtake in example [2.7](#page-39-1) only the relevant part from figure [2.6](#page-38-5) is shown, not

**<POST-BUILD-VARIANT-SUPPORT>**false**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

**[TPS\_ECUC\_02011] [EcucChoiceContainerDef](#page-40-0) class** d The [EcucChoiceCon](#page-40-0)[tainerDef](#page-40-0) can be used to specify that certain containers might occur exclusively in the ECU Configuration Value description. In the ECU Configuration Parameter Definition the potential containers are specified as part of the [EcucChoiceContainerDef](#page-40-0)

<span id="page-39-2"></span><sup>7</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper multiplicity is shown as *upperMultiplicity = \** resulting in <*UPPER-MULTIPLICITY-*

40 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

including the [EcucDefinitionCollection](#page-24-0)[7](#page-39-2)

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

**MULTIPLICITY>**

<span id="page-39-0"></span>**2.3.3.1 Choice Container Definition**

*INFINITE*>*true*<*/UPPER-MULTIPLICITY-INFINITE*>

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**Example 2.7**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

<span id="page-39-1"></span>Value description XML file extract is shown in example [2.32.](#page-119-0)

and the constraint is that in the actual ECU Configuration Value description only some

*Note* Used to define configuration containers that provide a choice between several EcucParamConfContainer

**Table 2.5: EcucChoiceContainerDef**

<span id="page-40-4"></span>**[TPS\_ECUC\_02067] Multiplicity of the** *to be chosen* **containers** d The multiplicity of the *to be chosen* containers shall always be 0..1, indicating that each time a choice is performed you can only choose exactly one of these *to be chosen* containers at a

<span id="page-40-3"></span>**[TPS\_ECUC\_02012] Allowed choice of available** *to be chosen* **containers in the ECU Configuration Value description** d Each time a choice can be performed, the user is free to choose one of the available *to be chosen* containers. The [upperMul](#page-45-0)[tiplicity](#page-45-0) of the [EcucChoiceContainerDef](#page-40-0) specifies how many instances on the

An example of the usage of a [EcucChoiceContainerDef](#page-40-0) is shown in figure [2.7](#page-40-2) and the XML definition is shown in example [2.8.](#page-41-0) The corresponding ECU Configuration

ComGwMapping: EcucParamConfContainerDef

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-40-2"></span>**Figure 2.7: Example of an object diagram for two choice container definitions**

41 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+choice +choice

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

ComGwSource: EcucChoiceContainerDef

+subContainer

ComGwSourceDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

*Base ARObject*, *AtpDefinition*, *[EcucContainerDef](#page-35-0)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.container,](#page-82-1) [EcucModuleDef](#page-31-1)[.container,](#page-31-3) [EcucParamConfContainerDef](#page-38-0)[.sub](#page-38-3)

<span id="page-40-0"></span>Def. But in the actual ECU Configuration Values only one instance from the choice list will be present.

\* aggr The choices available in a EcucChoiceContainerDef.

**Tags:** atp.Splitkey=choice.shortName

**Stereotypes:** atpSplitable

of those specified containers will actually be present.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*[Referrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Class* **EcucChoiceContainerDef**

[Container](#page-38-3)

[ContainerDef](#page-38-0)

<span id="page-40-1"></span>choice [EcucParamConf](#page-38-0)

values side shall be allowed.c*()*

Value description is shown in example [2.33.](#page-120-1)

time.c*()*

The example shows two use-cases of [EcucChoiceContainerDef](#page-40-0) with different mul-

The [EcucChoiceContainerDef](#page-40-0) ComGwSource is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-45-0) of ComGwSource = 1 there can only be one choice taken.

The [EcucChoiceContainerDef](#page-40-0) ComGwDestination is defined to be able to hold one of the two given containers later in the ECU Configuration Value description. Since the [upperMultiplicity](#page-45-0) of ComGwDestination = \* several choices can

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

tiplicities of the [EcucChoiceContainerDef](#page-40-0).

<span id="page-41-0"></span>be taken.

**Example 2.8**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**LINK**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComGwSource**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ComGwSignal**</SHORT-NAME>**

**<SHORT-NAME>**ComGwSourceDescription**</SHORT-NAME>**

42 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-CHOICE-CONTAINER-DEF>**

**<!-- ... -->**

**<!-- ... -->**

**MULTIPLICITY> <SUB-CONTAINERS>**

**<CHOICES>**

**</CHOICES>**

**</ECUC-CHOICE-CONTAINER-DEF> <ECUC-CHOICE-CONTAINER-DEF>**

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**MULTIPLICITY>**

**<!-- ... -->**

**<!-- ... -->**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-CHOICE-CONTAINER-DEF>**

specified in more detail in an actual definition file.

<span id="page-42-0"></span>**2.3.4 Common Configuration Elements**

which are described in this section.

**<CHOICES>**

**</CHOICES>**

**</SUB-CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**<SHORT-NAME>**ComGwDestination**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**LINK**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**POST-BUILD**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <ECUC-MULTIPLICITY-CONFIGURATION-CLASS> <CONFIG-CLASS>**PRE-COMPILE**</CONFIG-CLASS>**

**</ECUC-MULTIPLICITY-CONFIGURATION-CLASS>**

**<SHORT-NAME>**ComGwSignal**</SHORT-NAME>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<CONFIG-VARIANT>**VARIANT-LINK-TIME**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<SHORT-NAME>**ComGwDestinationDescription**</SHORT-NAME>**

The containers from the example, which the choice is from, will of course have to be

Configuration Containers, Parameters and References have some common attributes

43 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Variant Handling has been introduced to AUTOSAR in a generic way. The major specification can be found in the AUTOSAR Generic Structure Template [\[4\]](#page-13-3). Every element which is subject to variability shall have the stereotype <<atpVariation>> set.

Variant Handling is used in both areas of ECU Configuration, the ECU Configuration Parameter Definition and ECU Configuration Value description. In this specification the semantics of variant handling are specified at the actual location where they occur

<span id="page-43-2"></span>**[TPS\_ECUC\_02008] Number of occurrences of containers, parameters and references in the ECU Configuration Value description** d To be able to specify how often a specific configuration element (container, parameter or reference) may occur in the ECU Configuration Value description the class [EcucDefinitionElement](#page-44-0) is introduced. With the two attributes [lowerMultiplicity](#page-44-1) and [upperMultiplic](#page-45-0)[ity](#page-45-0) the minimum and maximum occurrence of the configuration element is specified.c

<span id="page-43-6"></span>**[TPS\_ECUC\_06016] Countably infinite number of containers, parameters and references in the ECU Configuration Value description** dTo express a countable infinite number of occurrences of this element the [upperMultiplicityInfinite](#page-45-1)

<span id="page-43-7"></span>**[constr\_5325] Existence of [upperMultiplicityInfinite](#page-45-1) and [upperMulti](#page-45-0)[plicity](#page-45-0) is mutually exclusive** dThe existence of the elements [upperMultiplic-](#page-45-1)

<span id="page-43-5"></span>**[TPS\_ECUC\_02110] Variable lower and upper multiplicity in ECU Configuration Parameter definition** d The attributes [lowerMultiplicity](#page-44-1), [upperMultiplicity](#page-45-0) and [upperMultiplicityInfinite](#page-45-1) are subject to variant handling. The values can

In this specification the literals n and m are used to represent some natural number in order to allow the definition of relations between the [lowerMultiplicity](#page-44-1) and the

<span id="page-43-4"></span>**[TPS\_ECUC\_02009] Expression of optionality of containers, parameters and references in the Ecuc Parameter Definition UML model** dIf there is no multiplicity defined for an element in the Ecuc Parameter Definition UML model ([\[8\]](#page-13-7) - AUTOSAR\_MMOD\_MetaModel), then the element will be generated as mandatory in the Ecu Parameter Definition ARXML file ([\[7\]](#page-13-5) - Specification of ECU Configuration Pa-

<span id="page-43-3"></span><sup>8</sup>Note that in the figures of ECU Configuration Parameter Definition modeled in UML the infinite upper

44 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ityInfinite](#page-45-1) and [upperMultiplicity](#page-45-0) shall be mutually exclusive.c*()*

be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00082\)](#page-246-8)*

[8](#page-43-3)

c*[\(RS\\_ECUC\\_00082\)](#page-246-8)*

<span id="page-43-0"></span>**2.3.4.1 Variant Handling**

<span id="page-43-1"></span>**2.3.4.2 Configuration Multiplicity**

*[\(RS\\_ECUC\\_00015,](#page-246-5) [RS\\_ECUC\\_00055,](#page-246-6) [RS\\_ECUC\\_00070\)](#page-246-7)*

element shall exist and shall be set to true.

[upperMultiplicity](#page-45-0).

multiplicity is shown as *upperMultiplicity = \**

rameters):

individually.

• [lowerMultiplicity](#page-44-1) = 1

• [upperMultiplicity](#page-45-0) = 1.

as mandatory.

0'.c*[\(RS\\_ECUC\\_00055,](#page-246-6) [RS\\_ECUC\\_00070\)](#page-246-7)*

that individual elements do have a special semantics.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses [EcucCommonAttributes](#page-47-1)*, *[EcucContainerDef](#page-35-0)*, [EcucModuleDef](#page-31-1)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpDefinition*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

'1'. Otherwise both attributes are shown.c*()*

*Class EcucDefinitionElement* (abstract)

specified element.

[Specification](#page-99-0)

<span id="page-44-1"></span>[EcucValidation](#page-102-1) [Condition](#page-102-1)

<span id="page-44-2"></span>ecucCond [EcucCondition](#page-99-0)

<span id="page-44-3"></span>ecucValidation Cond

To express an optional element in the Ecuc Parameter Definiton model ([\[8\]](#page-13-7) - AUTOSAR\_MMOD\_MetaModel) the [lowerMultiplicity](#page-44-1) has to be set explicitly to '

As Ecuc Parameter definition UML model figures can be quite large and consume a lot of graphical space, some space can be saved by omitting the [lowerMulti](#page-44-1)[plicity](#page-44-1) and [upperMultiplicity](#page-45-0) respectively [upperMultiplicityInfinite](#page-45-1). In the generated Ecu Parameter Definition ARXML file these multiplicities are defined

Configuration Parameter and Reference definitions with an [upperMultiplicity](#page-45-0) > 1 have to be considered with care, since it is not possible to reference to individual parameters. So such multiple occurrences of a parameter in the Value description will just be mere collections, it is neither guaranteed that the order will be preserved nor

**[TPS\_ECUC\_02010] Multiplicity attributes in ECU Configuration Parameter Model diagrams** d In the specification object diagrams (ECU Configuration Parameter Model) the multiplicity attributes may be omitted if both values are equal to the default value of

*Note* Common class used to express the commonalities of configuration parameters, references and

lowerMultiplicity PositiveInteger 0..1 attr The lower multiplicity of the specified element.

<span id="page-44-0"></span>containers. If not stated otherwise the default multiplicity is exactly one mandatory occurrence of the

0: optional

**Tags:**

5

45 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

0..1 aggr If it evaluates to true the Ecu Parameter definition shall be processed as specified. Otherwise the parameter

evaluate to true in order to indicate a valid validation

\* aggr Collection of validation conditions which all need to

condition of the EcucDefinitionElement.

definition shall be ignored. **Tags:** xml.sequenceOffset=100

1: at least one occurrence n: at least n occurrences

xml.sequenceOffset=110

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-246-8) **Stereotypes:** atpVariation

vh.latestBindingTime=codeGenerationTime

compatible identifier of the element (EcucId).

If upperMultiplicity is set than upperMultiplicityInfinite shall

If upperMultiplicityInfinite is set than upperMultiplicity shall

**Stereotypes:** atpUriDef **Tags:** xml.sequenceOffset=-10

**Tags:** xml.sequenceOffset=150

0: no occurrence (used for VSMD)

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-246-8) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00082\]](#page-246-8) **Stereotypes:** atpVariation

vh.latestBindingTime=codeGenerationTime

element this attribute has to be set to true.

vh.latestBindingTime=codeGenerationTime

1: at most one occurrence m: at most m occurrences

xml.sequenceOffset=120

xml.sequenceOffset=130

not be used.

**Tags:**

Boolean 0..1 attr To express an infinite number of occurrences of this

**Tags:**

<span id="page-45-2"></span>**Table 2.6: EcucDefinitionElement**

**Table 2.7: EcucScopeEnum**

The reference [EcucDefinitionElement](#page-44-0).[relatedTraceItem](#page-45-4) is used to provide the Specification ID of the respective [EcucDefinitionElement](#page-44-0) in the StMD. Please note that the same Specification ID can occur several times in the StMD because the same [EcucDefinitionElement](#page-44-0) can be part of several [EcucParamConfContain-](#page-38-0)

[EcucDefinitionElement](#page-44-0).[relatedTraceItem](#page-45-4) can be used in the VSMD but the

46 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

not be used.

4

<span id="page-45-3"></span>scope [EcucScopeEnum](#page-45-2) 0..1 attr Specifies the scope of this configuration element.

<span id="page-45-0"></span>upperMultiplicity PositiveInteger 0..1 attr The upper multiplicity of the specified element.

Traceable 0..1 ref This contains a sloppy reference to the Autosar

*Class EcucDefinitionElement* (abstract)

<span id="page-45-4"></span>relatedTrace Item

<span id="page-45-1"></span>upperMultiplicity Infinite

*Enumeration* **EcucScopeEnum**

*Literal Description*

[erDef](#page-38-0)s.

*Aggregated by [EcucDefinitionElement](#page-44-0)*[.scope](#page-45-3)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* Possible scope settings for a configuration element.

<span id="page-45-5"></span>**Tags:** atp.EnumerationLiteralIndex=0 local An element is only be applicable for the module it is defined in. **Tags:** atp.EnumerationLiteralIndex=1

value shall not conflict with the AUTOSAR defined namespace.

ECU An element may be shared with other modules.

EcucValueConfigurationClass

+multiplicityConfigClass

«atpUriDef»

+relatedTraceItem

+valueConfigClass

0..\*

0..1

0..\*

MultilanguageReferrable Traceable

+trace 0..\*

EcucAbstractConfigurationClass + configClass: EcucConfigurationClassEnum [0..1] + configVariant: EcucConfigurationVariantEnum [0..1]

EcucMultiplicityConfigurationClass

<span id="page-46-3"></span>**[constr\_3200] Restriction on values of [EcucDefinitionElement](#page-44-0).[related-](#page-45-4)[TraceItem](#page-45-4) in the VSMD** dThe value of [EcucDefinitionElement](#page-44-0).[relatedTra-](#page-45-4)

The values of [EcucDefinitionElement](#page-44-0).[relatedTraceItem](#page-45-4) starting with

<span id="page-46-2"></span>**[constr\_3509] Applicability of [scope](#page-45-3) attribute** dThe usage of the attribute [scope](#page-45-3) is prohibited for [EcucModuleDef](#page-31-1) and for sub-classes of [EcucContainerDef](#page-35-0) (i.e.

Several attributes are available on both, parameters and references. These common

AtpDefinition Identifiable

<span id="page-46-1"></span>EcucParameterDef + symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

fined **when the ECU Configuration Parameter definition is complete**.c*()*

**ECU Configuration Parameter definition is complete**.c*()*

**Figure 2.8: Common Attributes for parameters and references**

<span id="page-46-4"></span>**[constr\_3570] [EcucDefinitionElement](#page-44-0).[lowerMultiplicity](#page-44-1) always required** dThe attribute [EcucDefinitionElement](#page-44-0).[lowerMultiplicity](#page-44-1) shall always be de-

<span id="page-46-5"></span>**[constr\_5342] [EcucDefinitionElement](#page-44-0).[upperMultiplicity](#page-45-0) or [EcucDefini](#page-44-0)[tionElement](#page-44-0).[upperMultiplicityInfinite](#page-45-1) always required** dExactly one of the attributes [EcucDefinitionElement](#page-44-0).[upperMultiplicity](#page-45-0) or [EcucDefini](#page-44-0)[tionElement](#page-44-0).[upperMultiplicityInfinite](#page-45-1) shall always be defined **when the**

47 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucCommonAttributes

EcucDefinitionElement + scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

+ postBuildVariantMultiplicity: Boolean [0..1] + postBuildVariantValue: Boolean [0..1] + requiresIndex: Boolean [0..1]

+ origin: String [0..1]

«atpVariation»

[EcucChoiceContainerDef](#page-40-0) and [EcucParamConfContainerDef](#page-38-0)).c*()*

[ceItem](#page-45-4) in the VSMD shall never start with 'ECUC\_'.c*()*

'ECUC\_' are reserved for AUTOSAR standardization.

For examples please refer to figure [2.6](#page-38-5) and example [2.7](#page-39-1)

<span id="page-46-0"></span>**2.3.4.3 Common Configuration Attributes**

attributes are shown in figure [2.8.](#page-46-1)

EcucAbstractReferenceDef + withAuto: Boolean [0..1]

«enumeration» EcucConfigurationClassEnum PublishedInformation PreCompile Link PostBuild

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

<span id="page-47-6"></span>**[constr\_3571] [EcucCommonAttributes](#page-47-1).[origin](#page-47-4) always required** dThe attribute [EcucCommonAttributes](#page-47-1).[origin](#page-47-4) shall always be defined **when the ECU Configu-**

<span id="page-47-7"></span>**[constr\_3572] [EcucParameterDef](#page-56-0).[symbolicNameValue](#page-56-1) always required** dThe attribute [EcucParameterDef](#page-56-0).[symbolicNameValue](#page-56-1) shall always be defined **when**

<span id="page-47-8"></span>**[constr\_3573] [EcucAbstractConfigurationClass](#page-50-2).[configClass](#page-50-0) always required** dThe attribute [EcucAbstractConfigurationClass](#page-50-2).[configClass](#page-50-0) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

<span id="page-47-9"></span>**[constr\_3574] [EcucAbstractConfigurationClass](#page-50-2).[configVariant](#page-50-1) always required** dThe attribute [EcucAbstractConfigurationClass](#page-50-2).[configVariant](#page-50-1) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

*Base ARObject*, *AtpDefinition*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-47-4"></span>origin String 0..1 attr String specifying if this configuration parameter is an

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

5

48 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-47-1"></span>\* aggr Specifies in which MultiplicityConfigurationClass this

aggregation is mandatory.

**Tags:** xml.name

<span id="page-47-0"></span>Boolean 0..1 attr Indicates if a parameter or a reference may have different

<span id="page-47-5"></span>Boolean 0..1 attr Indicates if a parameter or a reference may have different

yes, FALSE means no.

parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef has the Category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION, then this

Plural=MULTIPLICITY-CONFIG-CLASSES

parameter is hardware- or vendor-specific.

sets). TRUE means yes, FALSE means no.

definition shall be provided with an index.

AUTOSAR standardized configuration parameter or if the

value in different post-build variants (previously known as post-build selectable configuration sets). TRUE means

number of instances in different post-build variants (previously known as post-build selectable configuration

**ration Parameter definition is complete**.c*()*

*Class EcucCommonAttributes* (abstract)

<span id="page-47-3"></span>[EcucMultiplicity](#page-51-2) [ConfigurationClass](#page-51-2)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses [EcucAbstractReferenceDef](#page-70-1)*, *[EcucParameterDef](#page-56-0) Attribute Type Mult. Kind Note*

*Note* Attributes used by Configuration Parameters as well as References.

*()*

*()*

multiplicity ConfigClass

postBuildVariant Multiplicity

postBuildVariant

<span id="page-47-2"></span>Value

**the ECU Configuration Parameter definition is complete**.c*()*

4

**Table 2.8: EcucCommonAttributes**

<span id="page-48-2"></span>**[constr\_5365] Origin information in parameter and reference definitions** dEach instance of the subclass of [EcucCommonAttributes](#page-47-1) or [EcucContainerDef](#page-35-0) shall

• 'AUTOSAR\_ECUC' - in case that the parameter definition is standardized by

• vendor specific value - in case that the parameter definition is vendor specific. For vendor specific origins no rules are defined by AUTOSAR and the vendor is

In example [2.9](#page-48-1) two parameters are defined, one which belongs to the AUTOSAR standard and one which is introduced by the module vendor in a specific version of his own

49 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

provide a value for the [origin](#page-47-4) attribute and this attribute shall be either:

free to choose the value (e.g. 'VendorXYZ\_v1.3').

**<SHORT-NAME>**VendorExtensionEnabled**</SHORT-NAME>**

\* aggr Specifies in which ValueConfigurationClass this

aggregation is mandatory.

parameter or reference is available in a particular ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef has the Category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION, then this

**Tags:** xml.namePlural=VALUE-CONFIG-CLASSES

*Class EcucCommonAttributes* (abstract)

[Class](#page-51-6)

**2.3.4.3.1 Parameter Origin**

AUTOSAR

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF> <ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-BOOLEAN-PARAM-DEF>**

ECU Configuration tools.

**<SHORT-NAME>**ClockRate**</SHORT-NAME> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ORIGIN>**VendorXYZ\_v1.3**</ORIGIN>**

<span id="page-48-1"></span>c*()*

**Example 2.9**

[EcucValueConfiguration](#page-51-6)

<span id="page-48-0"></span>valueConfig Class

<span id="page-49-0"></span>**2.3.4.3.2 Value and Multiplicity Configuration Classes**

*[RS\\_ECUC\\_00046\)](#page-246-10)*

*[ECUC\\_00047\)](#page-246-11)*

*[ECUC\\_00008\)](#page-246-13)*

all configuration variants.c*()*

[antLinkTime](#page-52-1)c*()*

[antPostBuild](#page-52-2)c*()*

9

used.

LINK, POST-BUILD.

TIME, VARIANT-POST-BUILD.

[VariantPreCompile](#page-52-0)c*()*

[lishedInformation](#page-51-0)c*()*

mation is fixed even before the pre-compile stage.

Supported configuration classes in the StMD and the VSMD are[9](#page-49-1)

<span id="page-49-6"></span>**[TPS\_ECUC\_02016] Configuration class of parameter and reference definitions** d

• **[TPS\_ECUC\_02070] Configuration class "PubilishedInformation"** d [Pub-](#page-51-0)

<span id="page-49-7"></span>• **[TPS\_ECUC\_02017] Configuration class "PreCompile"** d [PreCompile](#page-51-3)c*[\(RS\\_-](#page-246-11)*

<span id="page-49-8"></span>• **[TPS\_ECUC\_02018] Configuration class "Link"** d [Link](#page-51-4)c*[\(RS\\_ECUC\\_00048\)](#page-246-12)*

<span id="page-49-5"></span>• **[TPS\_ECUC\_02019] Configuration class "PostBuild"** d [PostBuild](#page-51-5)[10](#page-49-2)c*[\(RS\\_-](#page-246-13)*

The element [PublishedInformation](#page-51-0) is used to specify the fact that certain infor-

<span id="page-49-4"></span>**[TPS\_ECUC\_02071] Usage of [PublishedInformation](#page-51-0) configuration class** d If [PublishedInformation](#page-51-0) is selected as configuration class it has to be the same for

<span id="page-49-11"></span>**[TPS\_ECUC\_02097] Supported configuration variants in the StMD and the VSMD**

<span id="page-49-12"></span>• **[TPS\_ECUC\_02098] StMD Configuration variant "VariantPreCompile"** d

<span id="page-49-13"></span>• **[TPS\_ECUC\_02099] StMD Configuration variant "VariantLinkTime"** d [Vari-](#page-52-1)

<span id="page-49-14"></span>• **[TPS\_ECUC\_02100] StMD Configuration variant "VariantPostBuild"** d [Vari-](#page-52-2)

<span id="page-49-9"></span>**[TPS\_ECUC\_08034] Different values of [EcucCommonAttributes](#page-47-1)s instances in different configuration times** dThe assignment of [configClass](#page-50-0)es to [configVari](#page-50-1)[ant](#page-50-1)s of the [valueConfigClass](#page-48-0) specifies when (i.e. [PreCompile](#page-51-3) time, [Link](#page-51-4) time, [PostBuild](#page-51-5) time) the value of this [EcucCommonAttributes](#page-47-1) instances at latest may change for each [implementationConfigVariant](#page-110-0) of the [EcucModuleDef](#page-31-1) (i.e.

<span id="page-49-10"></span>**[TPS\_ECUC\_08035] Different number of instances of [EcucCommonAttributes](#page-47-1)s in different configuration times** dThe assignment of [configClass](#page-50-0)es to [config-](#page-50-1)[Variant](#page-50-1)s of the [multiplicityConfigClass](#page-47-3) specifies when (i.e. [PreCompile](#page-51-3)

<span id="page-49-1"></span>In the XML-Schema the values are represented as PUBLISHED-INFORMATION, PRE-COMPILE,

<span id="page-49-2"></span><sup>10</sup>The configuration classes PostBuildLoadable and PostBuildSelectable are no longer

<span id="page-49-3"></span><sup>11</sup>In the XML-Schema the values are represented as VARIANT-PRE-COMPILE, VARIANT-LINK-

50 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

d The supported configuration variants in the StMD and the VSMD are[11](#page-49-3):c*()*

[VariantPreCompile](#page-52-0), [VariantLinkTime](#page-52-1), [VariantPostBuild](#page-52-2)).c*()*

AUTOSAR CP R23-11

:c*[\(RS\\_ECUC\\_00012,](#page-246-9)*

time, [Link](#page-51-4) time, [PostBuild](#page-51-5) time) the number of instances of this [EcucCommonAt](#page-47-1)[tributes](#page-47-1) at latest may change for each [implementationConfigVariant](#page-110-0) of the [EcucModuleDef](#page-31-1) (i.e. [VariantPreCompile](#page-52-0), [VariantLinkTime](#page-52-1), [VariantPost-](#page-52-2)

For example if a [multiplicityConfigClass](#page-47-3).[configClass](#page-50-0) of one parameter equals [PostBuild](#page-51-5) for the [multiplicityConfigClass](#page-47-3).[configVariant](#page-50-1) [Vari](#page-52-2)[antPostBuild](#page-52-2), this means that the number of instances of this parameter at latest may change at post-build time (i.e. updated post-build configurations may contain dif-

<span id="page-50-5"></span>**[constr\_5514] Applicability of the [multiplicityConfigClass](#page-47-3) attribute** dThe [multiplicityConfigClass](#page-47-3) attribute is applicable only to [EcucCommonAt](#page-47-1)[tributes](#page-47-1) which have [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1).c

<span id="page-50-3"></span>**[constr\_3091] Multiplicity of [valueConfigClass](#page-48-0)** dThe multiplicity of the attribute

<span id="page-50-4"></span>**[constr\_5015] Multiplicity of [multiplicityConfigClass](#page-47-3)** dThe multiplicity of the attribute [EcucCommonAttributes](#page-47-1).[multiplicityConfigClass](#page-47-3) shall not exceed

[\[constr\\_3091\]](#page-50-3) and [\[constr\\_5015\]](#page-50-4) mean that the implementer of the module does not have complete freedom how the configuration classes are chosen for each individual

The mapping of the [EcucConfigurationVariantEnum](#page-51-1) to the [EcucConfigura](#page-51-7)[tionClassEnum](#page-51-7) is done using the [EcucValueConfigurationClass](#page-51-6) and [Ecuc-](#page-51-2)[MultiplicityConfigurationClass](#page-51-2) inherited from the [EcucAbstractConfig-](#page-50-2)

*Note* Specifies the ValueConfigurationClass of a parameter/reference or the MultiplicityConfigurationClass of a parameter/reference or a container for each ConfigurationVariant of the EcucModuleDef.

**Table 2.9: EcucAbstractConfigurationClass**

51 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-50-2"></span>0..1 attr Specifies the ConfigurationClass for the given ConfigurationVariant.

is specified for.

0..1 attr Specifies the ConfigurationVariant the ConfigurationClass

ferent number of instances of this parameter, e.g. ComIPduHandleId).

[EcucCommonAttributes](#page-47-1).[valueConfigClass](#page-48-0) shall not exceed 3.c*()*

configuration parameter but needs to select one of the specified variants.

[Build](#page-52-2)).c*()*

*()*

3.c*()*

[urationClass](#page-50-2):

*Base ARObject*

<span id="page-50-0"></span>configClass [EcucConfigurationClass](#page-51-7) [Enum](#page-51-7)

<span id="page-50-1"></span>[VariantEnum](#page-51-1)

configVariant [EcucConfiguration](#page-51-1)

*Class EcucAbstractConfigurationClass* (abstract)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* [EcucMultiplicityConfigurationClass,](#page-51-2) [EcucValueConfigurationClass](#page-51-6)

*Class* **EcucValueConfigurationClass**

EcucModuleDef. *Base ARObject*, *[EcucAbstractConfigurationClass](#page-50-2) Aggregated by [EcucCommonAttributes](#page-47-1)*[.valueConfigClass](#page-48-0)

*Class* **EcucMultiplicityConfigurationClass**

*Base ARObject*, *[EcucAbstractConfigurationClass](#page-50-2)*

*Enumeration* **EcucConfigurationClassEnum**

*Literal Description*

*Literal Description*

<span id="page-51-0"></span>Published Information

Preconfigured Configuration

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.EnumerationLiteralIndex=0

*Aggregated by [EcucAbstractConfigurationClass](#page-50-2)*[.configClass](#page-50-0)

pre-compile stage.

*Enumeration* **EcucConfigurationVariantEnum**

*Note* Possible configuration classes for the AUTOSAR configuration parameters.

<span id="page-51-4"></span>Link Link Time: parts of configuration are delivered from another object code file

<span id="page-51-5"></span>PostBuild PostBuildTime: after compilation a configuration parameter can be changed.

*Note* Specifies the possible Configuration Variants used for AUTOSAR BSW Modules.

[ConfigVariant,](#page-110-0) [EcucModuleDef.](#page-31-1)[supportedConfigVariant](#page-31-6)

<span id="page-51-3"></span>PreCompile PreCompile Time: after compilation a configuration parameter can not be changed any more.

<span id="page-51-1"></span>**Table 2.12: EcucConfigurationClassEnum**

*Aggregated by [EcucAbstractConfigurationClass](#page-50-2)*[.configVariant,](#page-50-1) [EcucModuleConfigurationValues](#page-109-0)[.implementation](#page-110-0)

5

52 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Preconfigured (i.e. fixed) configuration which cannot be changed.

PublishedInformation is used to specify the fact that certain information is fixed even before the

ConfigurationVariant of the EcucModuleDef.

*Note* Specifies the ValueConfigurationClass of a parameter/reference for each ConfigurationVariant of the

<span id="page-51-6"></span><span id="page-51-2"></span>**Table 2.10: EcucValueConfigurationClass**

<span id="page-51-7"></span>**Table 2.11: EcucMultiplicityConfigurationClass**

*Note* Specifies the MultiplicityConfigurationClass of a parameter/reference or a container for each

*Aggregated by [EcucCommonAttributes](#page-47-1)*[.multiplicityConfigClass,](#page-47-3) *[EcucContainerDef](#page-35-0)*[.multiplicityConfigClass](#page-35-2)

4

VariantLinkTime Specifies that the BSW Module implementation may use PreCompileTime and LinkTime configuration

VariantPostBuild Specifies that the BSW Module implementation may use PreCompileTime, LinkTime and PostBuild

VariantPreCompile Specifies that the BSW Module implementation uses only PreCompileTime configuration parameters.

**Table 2.13: EcucConfigurationVariantEnum**

<span id="page-52-5"></span>**[TPS\_ECUC\_02101] [EcucAbstractConfigurationClass](#page-50-2) usage** d For each [EcucConfigurationVariantEnum](#page-51-1) the [EcucModuleDef](#page-31-1) supports, there shall be one [EcucAbstractConfigurationClass](#page-50-2) element ([EcucValueConfigura](#page-51-6)[tionClass](#page-51-6) or [EcucMultiplicityConfigurationClass](#page-51-2) depending on the con-

The supported configuration variants of the module are described in section [2.3.2.](#page-31-0)

[tiplicityConfigurationClass](#page-51-2) depending on the context).c*()*

<span id="page-52-4"></span>**[constr\_3092] Usage of [configVariant](#page-50-1) and [configClass](#page-50-0) attributes** d[config-](#page-50-1)[Variant](#page-50-1) and [configClass](#page-50-0) shall always exist as a pair for each existing [EcucAb](#page-50-2)[stractConfigurationClass](#page-50-2) ([EcucValueConfigurationClass](#page-51-6) or [EcucMul-](#page-51-2)

<span id="page-52-7"></span>**[constr\_5523] Allowed [configClass](#page-50-0)es for paired [configVariant](#page-50-1)s** d[Pub](#page-51-0)[lishedInformation](#page-51-0) [configClass](#page-50-0) is supported by all [configVariant](#page-50-1)s where [\[TPS\\_ECUC\\_02071\]](#page-49-4) applies. Additionally, [VariantPreCompile](#page-52-0) [configVariant](#page-50-1) supports [PreCompile](#page-51-3) [configClass](#page-50-0), [VariantLinkTime](#page-52-1) [configVariant](#page-50-1) supports [PreCompile](#page-51-3) and [Link](#page-51-4) [configClass](#page-50-0)es, and [VariantPostBuild](#page-52-2) [config-](#page-50-1)

<span id="page-52-6"></span>**[TPS\_ECUC\_02102] Configuration class selection for parameters and references for supported configuration variants** d Every [EcucAbstractConfigura](#page-50-2)[tionClass](#page-50-2) specifies which [EcucConfigurationClassEnum](#page-51-7) this parameter or reference shall be implemented for the [EcucConfigurationVariantEnum](#page-51-1) the [Ecuc-](#page-31-1)

The example [2.10](#page-52-3) shows how the [EcucValueConfigurationClass](#page-51-6) and the the [EcucMultiplicityConfigurationClass](#page-51-2) is provided in XML for three configuration variants of one module. The integer configuration parameter SignalSize shall be implemented as a PRE-COMPILE parameter for the configuration variants VARIANT-PRE-COMPILE and VARIANT-LINK-TIME. It shall be POST-BUILD for the configura-

53 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[Variant](#page-50-1) supports [PreCompile](#page-51-3), [Link](#page-51-4) and [PostBuild](#page-51-5) [configClass](#page-50-0)es.c*()*

*Enumeration* **EcucConfigurationVariantEnum**

<span id="page-52-1"></span>parameters.

Recommended configuration for a module. **Tags:** atp.EnumerationLiteralIndex=1

<span id="page-52-2"></span>**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-52-0"></span>**Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=6

configuration parameters.

Recommended Configuration

text).c*()*

[ModuleDef](#page-31-1) supports.c*()*

**Example 2.10**

<span id="page-52-3"></span>tion variant VARIANT-POST-BUILD.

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

<span id="page-53-2"></span>**[TPS\_ECUC\_08016] Different values of [EcucCommonAttributes](#page-47-1)s instances in different post-build variants** dThe [postBuildVariantValue](#page-47-2) attribute of [Ecuc-](#page-47-1)[CommonAttributes](#page-47-1) specifies if a different value of this [EcucCommonAttributes](#page-47-1)

<span id="page-53-1"></span>**[TPS\_ECUC\_08015] Different number of [EcucCommonAttributes](#page-47-1)s instances in different post-build variants** dThe [postBuildVariantMultiplicity](#page-47-0) attribute of [EcucCommonAttributes](#page-47-1) specifies if a different number of instances of this [Ecuc-](#page-47-1)

<span id="page-53-0"></span><sup>12</sup>Note that post-build variants were previously known as post-build selectable configuration sets.

54 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

may exist in different post-build variants. true means yes, false means no.c*()*

[CommonAttributes](#page-47-1) may exist in different post-build variants[12](#page-53-0)

**<MULTIPLICITY-CONFIG-CLASSES>**

**</MULTIPLICITY-CONFIG-CLASSES>**

**<ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS> <ECUC-VALUE-CONFIGURATION-CLASS>**

**</ECUC-VALUE-CONFIGURATION-CLASS>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES> </ECUC-INTEGER-PARAM-DEF>**

file [\[7\]](#page-13-5).

false means no.c*()*

AUTOSAR CP R23-11

. true means yes,

<span id="page-54-5"></span>**[constr\_5508] Applicability of [postBuildVariantMultiplicity](#page-47-0) attribute** dThe [postBuildVariantMultiplicity](#page-47-0) attribute is applicable only to [EcucCommonAt](#page-47-1)[tributes](#page-47-1) which have [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1).c

The example [2.10](#page-52-3) above shows how the [postBuildVariantValue](#page-47-2) and the [post-](#page-47-0)[BuildVariantMultiplicity](#page-47-0) is provided in the XML file. The integer configuration

<span id="page-54-1"></span>**[constr\_3236] [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [postBuildVariantValue](#page-47-2) set to true of another [EcucModuleDef](#page-31-1)** dIf one [Ecuc-](#page-31-1)[ModuleDef](#page-31-1) relies on the [EcucCommonAttributes](#page-47-1) (parameters and references) with [postBuildVariantValue](#page-47-2) set to true of another [EcucModuleDef](#page-31-1), the values of these [EcucCommonAttributes](#page-47-1) can only differ in different post-build variants if the

<span id="page-54-2"></span>**[constr\_3237] [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [postBuildVariantMultiplicity](#page-47-0) set to true of another [EcucModuleDef](#page-31-1)** dIf one [EcucModuleDef](#page-31-1) relies on the [EcucCommonAttributes](#page-47-1) (parameters and references) with [postBuildVariantMultiplicity](#page-47-0) set to true of another [EcucMod](#page-31-1)[uleDef](#page-31-1), the number of instances of these [EcucCommonAttributes](#page-47-1) can only differ in different post-build variants if the implementation of the using [EcucModuleDef](#page-31-1) sup-

Note: [\[constr\\_3236\]](#page-54-1) and [\[constr\\_3237\]](#page-54-2) shall be checked by the using module, e.g., the module that does not support post-build variation shall assure that the value of the post-build variable parameters used from other modules is the same in all variants.

**[TPS\_ECUC\_02013] Definition of parameters within a [EcucParamConfContain](#page-38-0)[erDef](#page-38-0)** d Parameters are defined within a [EcucParamConfContainerDef](#page-38-0) using an

<span id="page-54-4"></span>**[TPS\_ECUC\_02014] Parameter types** d The possible parameter types are specified using one of the specialized classes derived from [EcucParameterDef](#page-56-0). The [Ecuc-](#page-56-0)[ParameterDef](#page-56-0) does inherit from [Identifiable](#page-295-0), [EcucCommonAttributes](#page-47-1) and

<span id="page-54-3"></span>**[constr\_3233] [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [val](#page-48-0)[ueConfigClass](#page-48-0) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1)** dIf one [EcucModuleDef](#page-31-1) relies on the [EcucCommonAttributes](#page-47-1) (parameters and references) with [valueConfigClass](#page-48-0).[configClass](#page-50-0) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1), the values of these [EcucCommonAttributes](#page-47-1) can only be changed

55 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

aggregation with the role name [parameter](#page-38-1) at the parameter side.c*()*

The available parameter types are shown in figure [2.9.](#page-55-0)

implementation of the using [EcucModuleDef](#page-31-1) supports post-build variations.c*()*

parameter SignalSize shall be implemented with both values true.

*()*

ports post-build variations.c*()*

<span id="page-54-0"></span>**2.3.5 Parameter Definition**

[EcucDefinitionElement](#page-44-0).c*()*

at [Link](#page-51-4)/[PostBuild](#page-51-5) time if the corresponding [EcucModuleConfigurationVal](#page-109-0)[ues](#page-109-0) of the using [EcucModuleDef](#page-31-1) has the [implementationConfigVariant](#page-110-0) set

<span id="page-55-1"></span>**[constr\_3234] [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [mul](#page-47-3)[tiplicityConfigClass](#page-47-3) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1)** dIf one [EcucModuleDef](#page-31-1) relies on the [EcucCommonAttributes](#page-47-1) (parameters and references) with [multiplicityConfigClass](#page-47-3).[configClass](#page-50-0) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1), the number of instances of these [EcucCommonAt](#page-47-1)[tributes](#page-47-1) can only be changed at [Link](#page-51-4)/[PostBuild](#page-51-5) time if the corresponding [Ecuc-](#page-109-0)[ModuleConfigurationValues](#page-109-0) of the using [EcucModuleDef](#page-31-1) has the [implemen](#page-110-0)[tationConfigVariant](#page-110-0) set to [VariantLinkTime](#page-52-1)/[VariantPostBuild](#page-52-2), respec-

Note: [\[constr\\_3233\]](#page-54-3) and [\[constr\\_3234\]](#page-55-1) shall be checked by the using module, e.g., the module that is not post-build capable shall assure that the value of the post-build

EcucEnumerationParamDef

EcucLinkerSymbolDef

EcucCommonAttributes

EcucParameterDef

«atpVariation» EcucAbstractStringParamDef + defaultValue: VerbatimString [0..1] + maxLength: PositiveInteger [0..1] + minLength: PositiveInteger [0..1] + regularExpression: RegularExpression [0..1]

+ symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

EcucAddInfoParamDef

<span id="page-55-0"></span>EcucStringParamDef EcucFunctionNameDef

**Figure 2.9: Class diagram for parameter definition**

<span id="page-55-2"></span>**[constr\_3575] [EcucEnumerationLiteralDef](#page-66-1).[origin](#page-66-2) always required** dThe attribute [EcucEnumerationLiteralDef](#page-66-1).[origin](#page-66-2) shall always be defined **when the**

56 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucMultilineStringParamDef

to [VariantLinkTime](#page-52-1)/[VariantPostBuild](#page-52-2), respectively.c*()*

parameters used from other modules is not changed.

EcucContainerDef

EcucFloatParamDef «atpVariation» + defaultValue: Float [0..1] + max: Limit [0..1] + min: Limit [0..1]

**ECU Configuration Parameter definition is complete**.c*()*

«atpSplitable» +parameter 0..\*

EcucIntegerParamDef

+ defaultValue: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1]

«primitive» VerbatimString + blueprintValue: String [0..1] + xmlSpace: XmlSpaceEnum [0..1] tags xml.xsd.customType = VERBATIM-STRING

«atpVariation»

xml.xsd.type = string xml.xsd.whiteSpace = preserve

EcucParamConfContainerDef

EcucBooleanParamDef

«atpVariation» + defaultValue: Boolean [0..1]A

tively.c*()*

AUTOSAR CP R23-11

Identifiable

+literal 0..\*

«primitive» RegularExpression

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

EcucEnumerationLiteralDef + origin: String [0..1]

«atpSplitable»

+defaultValue 0..1

0..1 aggr A derivation of a Configuration Parameter value can be

specify this parameter value as "AUTO".

computational rules.

Boolean 0..1 attr Specifies that this parameter's value is used, together

values.

specified by an informal Calculation Formula or by a formal language that can be used to specify the

with the aggregating container, to derive a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc specification for more details.

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective parameter to "true".

> EepJobEndNotification: EcucFunctionNameDef defaultValue = Eep\_JobEndNotification

RtePimInitialisationSymbol: EcucLinkerSymbolDef defaultValue = MyPimInitValuesLightMaster

DiagnosticTesterMessage: EcucAddInfoParamDef

If withAuto is not present the default is "false".

*Class EcucParameterDef* (abstract)

<span id="page-56-0"></span>subclasses.

[Specification](#page-86-0)

<span id="page-56-4"></span>derivation [EcucDerivation](#page-86-0)

RTE\_DEV\_ERROR\_DETECT: EcucBooleanParamDef defaultValue = false

> CompatibilityMode: EcucEnumerationLiteralDef

<span id="page-56-1"></span>symbolicName Value

*[Referrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

[Def,](#page-65-1) [EcucFloatParamDef,](#page-60-0) [EcucIntegerParamDef](#page-59-1)

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter types defined as

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

*Subclasses [EcucAbstractStringParamDef](#page-62-1)*, [EcucAddInfoParamDef,](#page-67-1) [EcucBooleanParamDef,](#page-57-1) [EcucEnumerationParam](#page-65-1)

<span id="page-56-2"></span>withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

**Table 2.14: EcucParameterDef**

The use-case for the attribute [symbolicNameValue](#page-56-1) is described in section [2.3.6.5.](#page-78-0)

In the next sections the different parameter types will be described in detail. The ex-

**Figure 2.10: Example of parameter definitions using different types**

57 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

SchedulingPeriod: EcucFloatParamDef defaultValue = 0.01 max = 10 min = 0

The use-case for the attribute [withAuto](#page-56-2) is described in section [3.4.1.](#page-186-1)

amples for the individual parameters are taken from figure [2.10.](#page-56-3)

PositionInTask: EcucIntegerParamDef defaultValue = 0 max = 255 min = 0

<span id="page-56-3"></span>VendorMode: EcucEnumerationLiteralDef

RteGenerationMode: EcucEnumerationParamDef defaultValue = CompatibilityMode

+literal +literal

**[TPS\_ECUC\_02026] [EcucBooleanParamDef](#page-57-1) properties** d With the [EcucBoolean-](#page-57-1)[ParamDef](#page-57-1) parameter a 'true' or 'false' parameter can be specified. The only additional attribute is the [defaultValue](#page-57-2) which may be specified while defining the pa-

<span id="page-57-3"></span>**[TPS\_ECUC\_02127] Possible values for [EcucBooleanParamDef](#page-57-1) parameters** d The alternative representation of 'true' and 'false' are '1' and '0' which allows the usage of a numerical representation of the value in order to be computed in the variant

This parameter can also be used for other 'boolean'-type configuration parameters with

even if the ECU Configuration Values are restricted as described in

Please note that the representation of an boolean parameter value or an attribute which supports atpVariation as true / false already requires the processing of the

On the ECU Configuration Value description side boolean parameter values are represented as [EcucNumericalParamValue](#page-127-1)s (see chapter [2.4.4.2\)](#page-127-0). The attribute "value" in the [EcucNumericalParamValue](#page-127-1) supports atpVariation and therefore the BooleanLiteral true /false is supported by the formula language as well. Please note

<span id="page-57-4"></span>**[TPS\_ECUC\_02111] Variable default value in [EcucBooleanParamDef](#page-57-1)** d The attribute [defaultValue](#page-57-2) of [EcucBooleanParamDef](#page-57-1) is subject to variant handling. The value can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-246-14)*

<span id="page-57-0"></span>**2.3.5.1 Boolean Type**

rameter.c*()*

handling.c*()*

the semantic of:

• 1 / 0

• ON / OFF

[\[TPS\\_ECUC\\_02127\]](#page-57-3).

• ENABLE / DISABLE

*Class* **EcucBooleanParamDef**

BooleanLiteral true /false by the formula processor.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

that true evaluates to 1 and false to 0 (see [\[4\]](#page-13-3) for more details).

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

<span id="page-57-1"></span>*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

<span id="page-57-2"></span>defaultValue Boolean 0..1 attr Default value of the boolean configuration parameter.

**Table 2.15: EcucBooleanParamDef**

58 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-246-14) **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

Example [2.11](#page-58-1) shows the ECUC Parameter definition XML file. The corresponding

**[TPS\_ECUC\_02027] [EcucIntegerParamDef](#page-59-1) properties** d With the [EcucInte](#page-59-1)[gerParamDef](#page-59-1) parameter a signed/unsigned whole number can be specified. With the additional attributes [min](#page-59-2) and [max](#page-59-3) the range of this parameters values in the ECU Configuration Value description can be limited[13](#page-58-2). Also the [defaultValue](#page-59-4) can be

<span id="page-58-3"></span>**[TPS\_ECUC\_02114] Variable default value in [EcucIntegerParamDef](#page-59-1)** d The attribute [defaultValue](#page-59-4) of [EcucIntegerParamDef](#page-59-1) is subject to variant handling. The value can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-246-14)*

<span id="page-58-4"></span>**[TPS\_ECUC\_02116] Variable min, max values in [EcucIntegerParamDef](#page-59-1)** d The attributes [min](#page-59-2) and [max](#page-59-3) of [EcucIntegerParamDef](#page-59-1) are subject to variant handling. The values can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_-](#page-247-0)*

The value range of the [EcucIntegerParamDef](#page-59-1) has two use-cases, signed and un-

<span id="page-58-6"></span>**[TPS\_ECUC\_02072] Signed [EcucIntegerParamDef](#page-59-1) value range** dIf a signed value is represented the [min](#page-59-2) value can be down to -9223372036854775808 and the [max](#page-59-3)

**[TPS\_ECUC\_02073] Unsigned [EcucIntegerParamDef](#page-59-1) value range** d If an unsigned value is represented the [min](#page-59-2) value can be down to 0 and the [max](#page-59-3) value can be

<span id="page-58-5"></span>**[TPS\_ECUC\_06032] Min and max values in [EcucIntegerParamDef](#page-59-1)** d The [max](#page-59-3) value shall be equal or bigger than the [min](#page-59-2) value and the [min](#page-59-2) value shall be equal or

**[TPS\_ECUC\_02074] +/- sign in the [EcucNumericalParamValue](#page-127-1) is optional** dIf the optional +/- sign in the [EcucNumericalParamValue](#page-127-1) is omitted, "+" is assumed.c*()*

<span id="page-58-2"></span><sup>13</sup>The [min](#page-59-2) and [max](#page-59-3) values are defined optional, however in the 'Vendor Specific Module Definition'

59 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

up to 18446744073709551615 (in hex 0xFFFFFFFFFFFFFFFF).c*()*

signed, which both have to fit in a 64-bit number space.

value can be up to 9223372036854775807.c*()*

less than the [max](#page-59-3) value.c*()*

these values are mandatory.

<span id="page-58-1"></span>ECUC Value description XML file extract is shown in example [2.37.](#page-127-2)

**Example 2.11**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

<span id="page-58-0"></span>**2.3.5.2 Integer Type**

specified.c*()*

*[00084\)](#page-247-0)*

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

<span id="page-59-7"></span>**[TPS\_ECUC\_03040] The value of an [EcucNumericalParamValue](#page-127-1) shall be unambiguously an integer value** dThe value of an [EcucNumericalParamValue](#page-127-1) shall be specified such that it is unambiguously an integer value. In particular the result of the

[NumericalValueVariationPoint](#page-301-1) shall yield an integer, not a float.c*()*

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

<span id="page-59-4"></span>defaultValue UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

<span id="page-59-3"></span>max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

<span id="page-59-2"></span>min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-59-5"></span>ECUC Value description XML file extract is shown in example [2.38.](#page-127-3)

**Table 2.16: EcucIntegerParamDef**

Example [2.12](#page-59-5) shows the ECUC Parameter definition XML file. The corresponding

**[TPS\_ECUC\_02028] [EcucFloatParamDef](#page-60-0) properties** d To be able to specify parameters with floating number values the [EcucFloatParamDef](#page-60-0) can be used. The

<span id="page-59-6"></span><sup>14</sup>The [min](#page-61-0) and [max](#page-60-1) values are defined optional, however in the 'Vendor Specific Module Definition'

60 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

additional attributes [min](#page-61-0), [max](#page-60-1) and [defaultValue](#page-60-2) can be specified as well[14](#page-59-6)

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-246-14) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-247-0) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-247-0) **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

.c*()*

*Class* **EcucIntegerParamDef**

**Example 2.12**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**<MAX>**255**</MAX> <MIN>**0**</MIN>**

<span id="page-59-0"></span>**2.3.5.3 Float Type**

these values are mandatory.

**<SHORT-NAME>**PositionInTask**</SHORT-NAME>**

**<DEFAULT-VALUE>**0**</DEFAULT-VALUE>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-59-1"></span>*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*Note* Configuration parameter type for Integer.

<span id="page-60-4"></span>**[TPS\_ECUC\_02115] Variable default value in [EcucFloatParamDef](#page-60-0)** d The attribute [defaultValue](#page-60-2) of [EcucFloatParamDef](#page-60-0) is subject to variant handling. The value

<span id="page-60-5"></span>**[TPS\_ECUC\_02117] Variable min, max values in [EcucFloatParamDef](#page-60-0)** d The attributes [min](#page-61-0) and [max](#page-60-1) of [EcucFloatParamDef](#page-60-0) are subject to variant handling. The values can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00084\)](#page-247-0)*

<span id="page-60-6"></span>**[TPS\_ECUC\_06033] Min and max values in [EcucFloatParamDef](#page-60-0)** d The [max](#page-60-1) value shall be equal or bigger than the [min](#page-61-0) value and the [min](#page-61-0) value shall be equal or less

<span id="page-60-7"></span>**[TPS\_ECUC\_06034] Special float values** d The notation of the special float values

<span id="page-60-3"></span>**[TPS\_ECUC\_06087] INF and -INF allowed as defaultValue in EcucFloatParamDef** dThe special float values INF and -INF are allowed to be specified as [defaultValue](#page-60-2)

**[TPS\_ECUC\_02075] Representation of [EcucFloatParamDef](#page-60-0)s** d For the representation the IEEE double-precision 64-bit floating point of the *IEEE 754-*

Float values that exist on a target ECU which does not support 64 bit have to be converted to the nearest approximation of the value in float 32 for the target. In AUTOSAR

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

<span id="page-60-2"></span>defaultValue Float 0..1 attr Default value of the float configuration parameter.

<span id="page-60-1"></span>max [Limit](#page-299-0) 0..1 attr Max value allowed for the parameter defined.

5

61 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-246-14) **Stereotypes:** atpVariation

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-247-0) **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

"Not a Number" and positive/negative "infinity" shall be:

of [EcucFloatParamDef](#page-60-0)c*[\(RS\\_ECUC\\_00050\)](#page-246-4)*

XML the value shall be kept in 64 bit representation.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-60-0"></span>*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*Note* Configuration parameter type for Float.

*1985* standard [\[9\]](#page-13-8) is used.c*()*

*Class* **EcucFloatParamDef**

can be computed using the variant handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-246-14)*

than the [max](#page-60-1) value.c*()*

• NaN

• INF

• -INF

c*()*

atpVariation: [\[RS\\_ECUC\\_00084\]](#page-247-0) **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

4

**Table 2.17: EcucFloatParamDef**

<span id="page-61-1"></span>**[TPS\_ECUC\_06082] Definition of interval type for [EcucFloatParamDef](#page-60-0).[min](#page-61-0) and [EcucFloatParamDef](#page-60-0).[max](#page-60-1)** dThe attributes [EcucFloatParamDef](#page-60-0).[min](#page-61-0) and [EcucFloatParamDef](#page-60-0).[max](#page-60-1) are used to define the usable interval of the respective [EcucFloatParamDef](#page-60-0). The interval itself may on both ends be defined as either

• closed: the provided value is included in the interval. This is expressed by setting the attribute [min](#page-61-0).[intervalType](#page-299-1) resp. [max](#page-60-1).[intervalType](#page-299-1) to [Interval-](#page-299-2)

figuration Specifications") by **prepending** the interval with "["

figuration Specifications") by **appending** the interval with "]"

ration Specifications") by **prepending** the interval with "]"

ration Specifications") by **appending** the interval with "["

[Type](#page-299-1) = [open](#page-299-4)) means the range shall be (>0 and <1).

implicitly assumed for [EcucFloatParamDef](#page-60-0).[min](#page-61-0).c*()*

implicitly assumed for [EcucFloatParamDef](#page-60-0).[max](#page-60-1).c*()*

[valType](#page-299-1) = [closed](#page-299-3)) means the range shall be (>=0 and <= 1).

• open: the provided value in not included in the interval. This is expressed by setting the attribute [min](#page-61-0).[intervalType](#page-299-1) resp. [max](#page-60-1).[intervalType](#page-299-1) to [Inter-](#page-299-2)

**–** [min](#page-61-0).[intervalType](#page-299-1) = [closed](#page-299-3) is represented in an SWS (chapter: "Con-

**–** [max](#page-60-1).[intervalType](#page-299-1) = [closed](#page-299-3) is represented in an SWS (chapter: "Con-

**–** Example: Range: [0,1] = ([min](#page-61-0).[intervalType](#page-299-1) = [closed](#page-299-3) / [max](#page-60-1).[inter-](#page-299-1)

**–** [min](#page-61-0).[intervalType](#page-299-1) = [open](#page-299-4) is represented in an SWS (chapter: "Configu-

**–** [max](#page-60-1).[intervalType](#page-299-1) = [open](#page-299-4) is represented in an SWS (chapter: "Configu-

**–** Example: Range: ]0,1[ = ([min](#page-61-0).[intervalType](#page-299-1) = [open](#page-299-4) / [max](#page-60-1).[interval-](#page-299-1)

<span id="page-61-2"></span>**[TPS\_ECUC\_06083] Attribute [EcucFloatParamDef](#page-60-0).[min](#page-61-0).[intervalType](#page-299-1) is not defined** dIf the attribute [min](#page-61-0).[intervalType](#page-299-1) is not defined then a closed interval is

<span id="page-61-3"></span>**[TPS\_ECUC\_06084] Attribute [EcucFloatParamDef](#page-60-0).[max](#page-60-1).[intervalType](#page-299-1) is not defined** dIf the attribute [max](#page-60-1).[intervalType](#page-299-1) is not defined then a closed interval is

62 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-61-0"></span>min [Limit](#page-299-0) 0..1 attr Min value allowed for the parameter defined.

*Class* **EcucFloatParamDef**

[TypeEnum](#page-299-2).[closed](#page-299-3).

[valTypeEnum](#page-299-2).[open](#page-299-4).

c*()*

Example [2.13](#page-62-2) shows the ECUC Parameter definition XML file. The corresponding

<span id="page-62-5"></span>**[TPS\_ECUC\_02029] Subclasses of [EcucAbstractStringParamDef](#page-62-1)** d The subclasses of the class [EcucAbstractStringParamDef](#page-62-1) provide means to specify strings in the ECUC Value description. Additionally an optional [defaultValue](#page-62-3) can

<span id="page-62-4"></span>**[TPS\_ECUC\_02112] Variable default value in [EcucAbstractStringParamDef](#page-62-1)** d The attribute [defaultValue](#page-62-3) of [EcucAbstractStringParamDef](#page-62-1) and its subclasses is subject to variant handling. The value can be computed using the variant

<span id="page-62-6"></span>**[TPS\_ECUC\_06035] Regular expression** d The regular expression is provided ac-

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef,

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

*Subclasses* [EcucFunctionNameDef,](#page-64-1) [EcucLinkerSymbolDef,](#page-64-2) [EcucMultilineStringParamDef,](#page-63-1) [EcucStringParamDef](#page-63-2)

<span id="page-62-3"></span>defaultValue [VerbatimString](#page-315-0) 0..1 attr Default value of the string configuration parameter.

**Table 2.18: EcucAbstractStringParamDef**

63 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

RegularExpression 0..1 attr This represents the regular expression which shall be

used to validate the string parameter value.

<span id="page-62-2"></span>ECUC Value description XML file extract is shown in example [2.39.](#page-128-1)

**<SHORT-NAME>**SchedulingPeriod**</SHORT-NAME>**

**Example 2.13**

**<ECUC-FLOAT-PARAM-DEF>**

**</ECUC-FLOAT-PARAM-DEF>**

<span id="page-62-0"></span>**2.3.5.4 String Parameter**

be provided.c*()*

regular Expression

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN> <DEFAULT-VALUE>**NaN**</DEFAULT-VALUE> <MAX INTERVAL-TYPE=**"CLOSED"**>**80**</MAX> <MIN INTERVAL-TYPE=**"OPEN"**>**0**</MIN>**

handling mechanism.c*[\(RS\\_ECUC\\_00083\)](#page-246-14)*

cording to the Generic Structure Template [\[4\]](#page-13-3).c*()*

*Class* <<atpVariation>> *EcucAbstractStringParamDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [\[RS\\_ECUC\\_00083\]](#page-246-14)

*Attribute Type Mult. Kind Note*

<span id="page-62-1"></span>FunctionNameDef and MultilineStringParamDefs.

**Tags:** vh.latestBindingTime=codeGenerationTime

*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

*Class* <<atpVariation>> **EcucStringParamDef**

*Note* Configuration parameter type for String.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Class* <<atpVariation>> **EcucMultilineStringParamDef** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

software and are not subject to configuration.c*()*

<span id="page-63-0"></span>**2.3.5.5 Linker Symbol Parameter**

characters:

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-62-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

<span id="page-63-2"></span><span id="page-63-1"></span>**Table 2.19: EcucStringParamDef**

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-62-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

**Table 2.20: EcucMultilineStringParamDef**

<span id="page-63-5"></span>**[TPS\_ECUC\_06006] [EcucLinkerSymbolDef](#page-64-2) properties** d When a parameter represents a linker symbol in the configured software the [EcucLinkerSymbolDef](#page-64-2) shall be used. The actual values of the symbol defined will be specified by the implementing

<span id="page-63-3"></span>**[TPS\_ECUC\_02030] Programming language identifier limitations** d The restriction on the [defaultValue](#page-62-3) and the value of a [EcucLinkerSymbolDef](#page-64-2) and its subclass are the common programming language identifier limitations: start with a letter or a special character (sc) followed by upper- and lower-case letters, digits and special

<span id="page-63-4"></span>**[TPS\_ECUC\_02031] Restriction on the length of [EcucLinkerSymbolDef](#page-64-2) values and defaultValue** d The restriction on the length of the default value and the value of

The [EcucLinkerSymbolDef](#page-64-2) in fact represents the C-compiler symbol which later is translated into a linker symbol. With this element the usage of the external declara-

64 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

The class [EcucLinkerSymbolDef](#page-64-2) does not introduce any additional attributes.

identifier := (letter | sc) ( letter | digit | sc )\*

where letter is [a-z] or [A-Z], sc is ( \_ | . | \$ | % ) and digit is [0-9].c*()*

a [EcucLinkerSymbolDef](#page-64-2) is set to 255 characters.c*()*

tion of symbols (e.g. variables, constants) is possible.

*[EcucParameterDef](#page-56-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*Note* Configuration parameter type for multiline Strings (including "carriage return").

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*[EcucParameterDef](#page-56-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Class* <<atpVariation>> **EcucLinkerSymbolDef**

variables and constants.

**Example 2.14**

**Example 2.15**

**<ECUC-LINKER-SYMBOL-DEF>**

**</ECUC-LINKER-SYMBOL-DEF>**

**<ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

**</ECUC-LINKER-SYMBOL-DEF-VARIANTS>**

*Class* <<atpVariation>> **EcucFunctionNameDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-64-0"></span>**2.3.5.6 Function Name Parameter**

**<ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

**</ECUC-LINKER-SYMBOL-DEF-CONDITIONAL>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

*Note* Configuration parameter type for Linker Symbol Names like those used to specify memory locations of

*[EcucParameterDef](#page-56-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

<span id="page-64-3"></span>ECUC Value description XML file extract is shown in example [2.34.](#page-126-0)

[FunctionNameDef](#page-64-1) does not introduce any additional attributes.c*()*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

<span id="page-64-4"></span>ECUC Value description XML file extract is shown in example [2.35.](#page-126-1)

**<SHORT-NAME>**RtePimInitializationSymbol**</SHORT-NAME>**

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-62-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

<span id="page-64-2"></span>**Table 2.21: EcucLinkerSymbolDef**

Example [2.14](#page-64-3) shows the ECUC Parameter definition XML file. The corresponding

**<DEFAULT-VALUE>**MyPimInitValuesLightMaster**</DEFAULT-VALUE>**

<span id="page-64-5"></span>**[TPS\_ECUC\_02033] [EcucFunctionNameDef](#page-64-1) properties** d When a parameter represents a function name in the configured software the [EcucFunctionNameDef](#page-64-1) shall be used. With this feature functions (like callbacks) can be specified. The class [Ecuc-](#page-64-1)

*Note* Configuration parameter type for Function Names like those used to specify callback functions.

*[EcucParameterDef](#page-56-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Base ARObject*, *AtpDefinition*, *[EcucAbstractStringParamDef](#page-62-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

<span id="page-64-1"></span>**Table 2.22: EcucFunctionNameDef**

Example [2.15](#page-64-4) shows the ECUC Parameter definition XML file. The corresponding

65 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

This string needs to be one of the literals specified for this

enumeration parameter. This aggregation is optional if the

surrounding EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

**<ECUC-FUNCTION-NAME-DEF>**

**</ECUC-FUNCTION-NAME-DEF>**

<span id="page-65-0"></span>**2.3.5.7 Enumeration Parameter**

*Class* **EcucEnumerationParamDef**

<span id="page-65-3"></span>literal [EcucEnumerationLiteral](#page-66-1) [Def](#page-66-1)

ported.

the [defaultValue](#page-65-2) for the enumeration.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-65-1"></span>*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

*Note* Configuration parameter type for Enumeration.

*Attribute Type Mult. Kind Note*

**<SHORT-NAME>**EepJobEndNotification**</SHORT-NAME>**

**<DEFAULT-VALUE>**Eep\_JobEndNotification**</DEFAULT-VALUE>**

[a-zA-Z\_][a-zA-Z0-9\_]\* defined in the context of the [CIdentifier](#page-290-0).c*()*

<span id="page-65-4"></span>**[TPS\_ECUC\_06075] [EcucFunctionNameDef](#page-64-1) shall represent a valid C Identifier** dThe defaultValue and the value of a [EcucFunctionNameDef](#page-64-1) shall follow the pattern

**[TPS\_ECUC\_02034] [EcucEnumerationParamDef](#page-65-1) properties** d When the parameter can be one choice of several possibilities the [EcucEnumerationParamDef](#page-65-1) shall be used. It defines the parameter that will hold the actual value and may also define

The specification of variable default value for the enumeration is currently not sup-

<span id="page-65-2"></span>defaultValue [Identifier](#page-298-0) 0..1 attr Default value of the enumeration configuration parameter.

**Table 2.23: EcucEnumerationParamDef**

66 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

enumeration.

\* aggr Aggregation on the literals used to define this

aggregation is mandatory. **Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=literal.shortName

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

**<ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**</ECUC-FUNCTION-NAME-DEF-CONDITIONAL>**

**<ECUC-FUNCTION-NAME-DEF-VARIANTS>**

**</ECUC-FUNCTION-NAME-DEF-VARIANTS>**

<span id="page-66-0"></span>**2.3.5.8 Enumeration Literal Definition**

able choice there needs to be one [literal](#page-65-3) defined.c*()*

[Identifiable](#page-295-0) is used to define the [literal](#page-65-3)s.c*()*

[literal](#page-65-3) at the side of the [EcucEnumerationLiteralDef](#page-66-1).

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* Configuration parameter type for enumeration literals definition. *Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

[Identifier](#page-298-0).c*()*

users.

3').c*()*

*Class* **EcucEnumerationLiteralDef**

*Aggregated by* [EcucEnumerationParamDef.](#page-65-1)[literal](#page-65-3)

[Specification](#page-99-0)

<span id="page-66-3"></span>ecucCond [EcucCondition](#page-99-0)

**[TPS\_ECUC\_02035] Available choices of [EcucEnumerationParamDef](#page-65-1)s are defined by aggregated [literal](#page-65-3)s** d To provide the available choices for the [EcucEnu](#page-65-1)[merationParamDef](#page-65-1) the [EcucEnumerationLiteralDef](#page-66-1) is used. For each avail-

**[TPS\_ECUC\_02036] The shortName of an [EcucEnumerationLiteralDef](#page-66-1) is used to define the literal** d For the text used to define the [EcucEnumerationLit](#page-66-1)[eralDef](#page-66-1) no additional attribute is needed because the [shortName](#page-305-0) inherited from

**[TPS\_ECUC\_02054] Allowed literal strings** d For the allowed string in [shortName](#page-305-0) the restrictions apply as defined in the Generic Structure Template [\[4\]](#page-13-3), in the primitive

This basically restricts the [shortName](#page-305-0) to only containing the characters [a-zA-Z][a-zA-Z0-9\_] and have a maximum length of 128 characters. If a more human readable text shall be provided the [longName](#page-300-1) can be used which has much more freedom. This requires that configuration tools will show the optional [longName](#page-300-1) to the

The relationship between the [EcucEnumerationParamDef](#page-65-1) and the available [Ecu](#page-66-1)[cEnumerationLiteralDef](#page-66-1) is established using aggregations with the role name

<span id="page-66-4"></span>**[TPS\_ECUC\_02131] Origin information in literal definitions** d Each [EcucEnumer](#page-66-1)[ationLiteralDef](#page-66-1) has to provide information on its [origin](#page-47-4), which contains a string describing if the parameter is defined in the AUTOSAR standard ('AUTOSAR\_ECUC') or if the parameter is defined as a vendor specific parameter (e.g. 'VendorXYZ\_v1.-

<span id="page-66-2"></span>origin String 0..1 attr String specifying if this literal is an AUTOSAR

ECUC Value description XML file extract is shown in example [2.36.](#page-126-2)

**Table 2.24: EcucEnumerationLiteralDef**

Example [2.16](#page-67-2) shows the ECUC Parameter definition XML file. The corresponding

67 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-66-1"></span>0..1 aggr If it evaluates to true the literal definition shall be

shall be ignored.

processed as specified. Otherwise the literal definition

standardized literal or if the literal is vendor-specific.

<span id="page-67-2"></span>**Example 2.16**

**<LITERALS>**

**<ECUC-ENUMERATION-PARAM-DEF>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**</ECUC-ENUMERATION-PARAM-DEF>**

*Class* **EcucAddInfoParamDef**

**</LITERALS>**

<span id="page-67-0"></span>**2.3.5.9 AddInfo**

**Example 2.17**

**<ECUC-ADD-INFO-PARAM-DEF>**

**</ECUC-ADD-INFO-PARAM-DEF>**

**<SHORT-NAME>**RteGenerationMode**</SHORT-NAME>**

**<SHORT-NAME>**VendorMode**</SHORT-NAME>**

found in the AUTOSAR Generic Structure Template [\[4\]](#page-13-3).c*()*

*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.parameter,](#page-82-2) [EcucParamConfContainerDef.](#page-38-0)[parameter](#page-38-1)

<span id="page-67-3"></span>ECUC Value description XML file extract is shown in example [2.40.](#page-128-2)

**<SHORT-NAME>**DiagnosticTesterMessage**</SHORT-NAME>**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-67-1"></span>Parameter Description.

**<SHORT-NAME>**CompatibilityMode**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Generate in Vendor Mode**</L-4>**

**<L-4 L=**"EN"**>**Generate in Compatibility Mode**</L-4>**

<span id="page-67-4"></span>**[TPS\_ECUC\_02118] [EcucAddInfoParamDef](#page-67-1) properties** d The parameter [Ecu](#page-67-1)[cAddInfoParamDef](#page-67-1) is used to specify the need for formated text in the ECU Configuration Value description. The specification of the details on formated text can be

*Note* Configuration Parameter Definition for the specification of formatted text in the ECU Configuration

**Table 2.25: EcucAddInfoParamDef**

Example [2.17](#page-67-3) shows the ECUC Parameter definition XML file. The corresponding

68 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[EcucParameterDef](#page-56-0)*,

**<ECUC-ENUMERATION-LITERAL-DEF>**

**</ECUC-ENUMERATION-LITERAL-DEF> <ECUC-ENUMERATION-LITERAL-DEF>**

**</ECUC-ENUMERATION-LITERAL-DEF>**

<span id="page-68-0"></span>**2.3.6 References in Parameter Definition**

description (see section [2.3.6.1\)](#page-71-0).

ters referring to other entities.

section [2.3.6.4\)](#page-75-0).

[2.3.6.6\)](#page-80-0).

There are five kinds of references available for the definition of configuration parame-

• Reference to other configuration containers within the ECU Configuration Value

• A choice in the referenced configuration container can be specified and the ECU Configuration Value description has the freedom (with restrictions) to choose to

• Entities outside the ECU Configuration Value description can be referenced when they have been specified in a different AUTOSAR Template (see section [2.3.6.3\)](#page-74-0).

• Entities outside the ECU Configuration Value description can be referenced using the instanceRef semantics defined in the Generic Structure Template [\[4\]](#page-13-3) (see

• Reference to a destination that is specified via destinationUri (see section

69 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

which target type the reference is pointing to (see section [2.3.6.2\)](#page-73-0).

The metamodel of those references is shown in figure [2.11.](#page-69-0)

EcucForeignReferenceDef + destinationType: String [0..1]

EcucReferenceDef

«atpUriDef»

«atpUriDef» +destinationUri 0..\*

**Figure 2.11: Class diagram for parameter references**

<span id="page-69-1"></span>**[constr\_3576] [EcucInstanceReferenceDef](#page-76-0).[destinationContext](#page-76-1) always required** dThe attribute [EcucInstanceReferenceDef](#page-76-0).[destinationContext](#page-76-1) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

<span id="page-69-2"></span>**[constr\_3577] [EcucInstanceReferenceDef](#page-76-0).[destinationType](#page-76-2) always required** dThe attribute [EcucInstanceReferenceDef](#page-76-0).[destinationType](#page-76-2) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

<span id="page-69-3"></span>**[constr\_3578] [EcucForeignReferenceDef](#page-74-1).[destinationType](#page-74-2) always required** dThe attribute [EcucForeignReferenceDef](#page-74-1).[destinationType](#page-74-2) shall always be de-

70 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

fined **when the ECU Configuration Parameter definition is complete**.c*()*

EcucDefinitionElement

+destination 0..1

EcucChoiceContainerDef

<span id="page-69-0"></span>«atpSplitable» +choice 0..\*

EcucContainerDef

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue: Boolean [0..1]

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucChoiceReferenceDef

+ origin: String [0..1]

«atpUriDef» +destination 0..\*

EcucParamConfContainerDef

«atpSplitable»

+subContainer 0..\*

+ withAuto: Boolean [0..1]

+reference 0..\*

«atpSplitable»

*()*

*()*

EcucInstanceReferenceDef + destinationContext: String [0..1] + destinationType: String [0..1]

EcucUriReferenceDef

«atpUriDef»

+destinationUriDef 0..\*

+destinationUri 0..1

EcucAbstractExternalReferenceDef

Identifiable EcucDestinationUriDef

ARElement AtpBlueprint AtpBlueprintable EcucDestinationUriDefSet

EcucAbstractReferenceDef

AUTOSAR CP R23-11

EcucCommonAttributes

<span id="page-70-3"></span>**[constr\_3579] [EcucReferenceDef](#page-72-0).[destination](#page-72-1) always required** dThe attribute [EcucReferenceDef](#page-72-0).[destination](#page-72-1) shall always be defined **when the ECU Config-**

<span id="page-70-4"></span>**[constr\_3580] [EcucUriReferenceDef](#page-80-1).[destinationUri](#page-80-2) always required** dThe attribute [EcucUriReferenceDef](#page-80-1).[destinationUri](#page-80-2) shall always be defined **when**

<span id="page-70-5"></span>**[constr\_3581] [EcucDestinationUriDefSet](#page-81-1).[destinationUriDef](#page-81-2) always required** dThe attribute [EcucDestinationUriDefSet](#page-81-1).[destinationUriDef](#page-81-2) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

**[TPS\_ECUC\_02037] [EcucAbstractReferenceDef](#page-70-1) properties** d The abstract class [EcucAbstractReferenceDef](#page-70-1) is used to specify the common parts of all reference definitions. [EcucAbstractReferenceDef](#page-70-1) is an [Identifiable](#page-295-0) so it is mandatory to give each reference definition a name. Also [EcucAbstractReferenceDef](#page-70-1) is inheriting from [EcucDefinitionElement](#page-44-0) so for each reference definition it can be specified how many such references might be present in the same configuration con-

*Base ARObject*, *AtpDefinition*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

<span id="page-70-0"></span>withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

**Table 2.26: EcucAbstractReferenceDef**

*Note* Common abstract class to gather attributes for internal references (where the destination is located in the

<span id="page-70-2"></span>5

71 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

values.

specify this reference value as "AUTO".

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective reference to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective reference to "true".

If withAuto is not present the default is "false".

**uration Parameter definition is complete**.c*()*

*()*

**the ECU Configuration Parameter definition is complete**.c*()*

tainer later in the ECU Configuration Value description.c*()*

*Note* Common class to gather the attributes for the definition of references.

*Subclasses [EcucAbstractExternalReferenceDef](#page-71-1)*, *[EcucAbstractInternalReferenceDef](#page-70-2) Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class EcucAbstractInternalReferenceDef* (abstract)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

Ecu Configuration Description).

*Class EcucAbstractReferenceDef* (abstract)

<span id="page-70-1"></span>*[Referrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-71-1"></span>reference is done using a Symbolic Name defined by the referenced container according to TPS\_ECUC\_02108.

4

*Base ARObject*, *AtpDefinition*, *[EcucAbstractReferenceDef](#page-70-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

**Table 2.27: EcucAbstractInternalReferenceDef**

*Note* Common abstract class to gather attributes for external references (where the destination is not located in the ECU Configuration Description but in an another AUTOSAR Template). *Base ARObject*, *AtpDefinition*, *[EcucAbstractReferenceDef](#page-70-1)*, *[EcucCommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*,

**Table 2.28: EcucAbstractExternalReferenceDef**

<span id="page-71-3"></span>**[TPS\_ECUC\_02039] References between containers are established with the [EcucReferenceDef](#page-72-0)** d The [EcucReferenceDef](#page-72-0) is used to establish references from one [EcucParamConfContainerDef](#page-38-0) to one other specific [EcucParamConf-](#page-38-0)[ContainerDef](#page-38-0) or [EcucChoiceContainerDef](#page-40-0) within the same ECU Configuration Value description. For this purpose an object representing the reference has to be

**[TPS\_ECUC\_02038] Destination of [EcucReferenceDef](#page-72-0) and [EcucChoiceRefer](#page-73-1)[enceDef](#page-73-1)s is the [EcucContainerDef](#page-35-0)** d The [destination](#page-72-1) for the [EcucRefer](#page-72-0)[enceDef](#page-72-0) and the [EcucChoiceReferenceDef](#page-73-1) is both the [EcucContainerDef](#page-35-0). So it is not possible to reference to a specific [EcucParameterDef](#page-56-0), [EcucReferenceDef](#page-72-0)

The reason is that there is no use-case where a direct reference to a parameter would

72 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Boolean 0..1 attr If this attribute is set to true the implementation of the

*Class EcucAbstractInternalReferenceDef* (abstract)

*Attribute Type Mult. Kind Note*

*Class EcucAbstractExternalReferenceDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-71-2"></span>requires SymbolicName Value

<span id="page-71-0"></span>**2.3.6.1 Reference**

used.c*[\(RS\\_ECUC\\_00072\)](#page-246-15)*

or [EcucModuleDef](#page-31-1).c*()*

be needed.

*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0) Subclasses* [EcucChoiceReferenceDef,](#page-73-1) [EcucReferenceDef,](#page-72-0) [EcucUriReferenceDef](#page-80-1) *Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

*Subclasses* [EcucForeignReferenceDef,](#page-74-1) [EcucInstanceReferenceDef](#page-76-0)

*Attribute Type Mult. Kind Note* – – – – –

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

*Class* **EcucReferenceDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

sidered for references.

<span id="page-72-3"></span>**Example 2.18**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

*Note* Specify references within the ECU Configuration Description between parameter containers.

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-70-2)*, *[EcucAbstractReferenceDef](#page-70-1)*, *[EcucCommon](#page-47-1) [Attributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-72-1"></span>destination [EcucContainerDef](#page-35-0) 0..1 ref Exactly one reference to a parameter container is allowed

<span id="page-72-0"></span>**Table 2.29: EcucReferenceDef**

The role name at the [EcucReferenceDef](#page-72-0) has to be [reference](#page-38-2) and the role name at the referenced container has to be [destination](#page-72-1) (see figure [2.12](#page-72-2) for an example).

> OsAppScheduleTableRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 2.12: Example of an object diagram for a reference**

In the example in figure [2.12](#page-72-2) the 'OsApplication' is defined to contain references to the 'OsScheduleTable'. The references are called 'OsAppScheduleTableRef' and there can be several such references in the actual ECU Configuration Value description document. For the multiplicity of references the multiplicity definition on the [EcucRef](#page-72-0)[erenceDef](#page-72-0) are relevant (in the example the [lowerMultiplicity](#page-44-1) is '0' and the [upperMultiplicity](#page-45-0) is '\*'). The multiplicity of the referenced container is not con-

In the ECU Configuration Parameter Definition XML file the [destination](#page-72-1) has to be identified unambiguously because the names of configuration parameters are not required to be unique throughout the whole ECU Configuration Parameter Definition. So there might be a parameter defined in the CAN-Driver with the same name as one parameter defined in the ADC-Driver. For this reason the containment hierarchy of the referenced configuration parameter has to be denoted in the definition XML file, as shown in example [2.18.](#page-72-3) In this example the referenced parameter will be found in the definition of the Os module directly in the AUTOSARParameterDefinition. The corresponding ECUC Value description XML file extract is shown in example [2.41.](#page-132-0)

**<SHORT-NAME>**OsAppScheduleTableRef**</SHORT-NAME>**

EcucDefs/Os/OsScheduleTable**</DESTINATION-REF>**

73 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

<span id="page-72-2"></span>+destination +reference

as destination.

**Stereotypes:** atpUriDef

<span id="page-73-4"></span>**[TPS\_ECUC\_02040] [EcucChoiceReferenceDef](#page-73-1) properties** d With the [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1) it is possible to define one reference where the destination is specified to be one of several possible kinds. To be able to define such a choice an object of the class [EcucChoiceReferenceDef](#page-73-1) has to be aggregated in a container with the role name [reference](#page-38-2) at the [EcucChoiceReferenceDef](#page-73-1) object. The [des](#page-73-2)[tination](#page-73-2)s of a [EcucChoiceReferenceDef](#page-73-1) may be [EcucParamConfContain-](#page-38-0)

*Note* Specify alternative references where in the ECU Configuration description only one of the specified

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-70-2)*, *[EcucAbstractReferenceDef](#page-70-1)*, *[EcucCommon](#page-47-1) [Attributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-73-2"></span>destination [EcucContainerDef](#page-35-0) \* ref All the possible parameter containers for the reference

**Table 2.30: EcucChoiceReferenceDef**

All the available choices are connected via associations with the role name [destina-](#page-73-2)

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PortPinMode: EcucChoiceReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference

<span id="page-73-3"></span>+destination +destination +destination

AdcChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 2.13: Example of an object diagram for a choice reference**

In this example an actual instance of the 'PortPinMode' container can reference one of the three defined containers. Once again the multiplicity is defined by the [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1) (here the default '1' for lower and upper) and the multiplicities

74 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

of the referenced containers are not relevant for choice references.

are specified.

**Stereotypes:** atpUriDef

SpiCsDirect: EcucParamConfContainerDef

<span id="page-73-0"></span>**2.3.6.2 Choice Reference**

[erDef](#page-38-0) and [EcucChoiceContainerDef](#page-40-0).c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

<span id="page-73-1"></span>references will actually be used.

*Attribute Type Mult. Kind Note*

CanDrvCanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

[tion](#page-73-2) at the referenced object (see example in figure [2.13\)](#page-73-3).

*Class* **EcucChoiceReferenceDef**

Also the destination needs to be defined unambiguously in the ECU Configuration Parameter Definition XML file like shown in example [2.19.](#page-74-3) The corresponding ECUC

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs

In the ECU Configuration Value description the actual choice will be taken and there

.

<span id="page-74-5"></span>**[TPS\_ECUC\_02041] [EcucForeignReferenceDef](#page-74-1) properties** d To be able to reference to descriptions of other AUTOSAR templates the parameter definition [EcucFor](#page-74-1)[eignReferenceDef](#page-74-1) is used. With the attribute [destinationType](#page-74-2) the type of the

*Note* Specify a reference to an XML description of an entity described in another AUTOSAR template. *Base ARObject*, *AtpDefinition*, *[EcucAbstractExternalReferenceDef](#page-71-1)*, *[EcucAbstractReferenceDef](#page-70-1)*, *[Ecuc](#page-47-1)*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

has to be set to more than 1, even for the [EcucChoiceReferenceDef](#page-73-1).

<span id="page-74-2"></span><span id="page-74-1"></span>*[CommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

this reference is allowed to point to.

destinationType String 0..1 attr The type in the AUTOSAR Metamodel to which instance

**Table 2.31: EcucForeignReferenceDef**

<span id="page-74-6"></span>**[TPS\_ECUC\_02042] Specification of the [destinationType](#page-74-2) in a [EcucForeign-](#page-74-1)[ReferenceDef](#page-74-1)** d Since the AUTOSAR Schema generator rules require the class

<span id="page-74-4"></span><sup>15</sup>The [EcucDefinitionElement](#page-44-0) is used to specify the possible occurrences of each reference later in the ECU Configuration Description. The [EcucChoiceReferenceDef](#page-73-1) specifies multiple possible destinations for one reference but later in the ECU Configuration Value description there can only be exactly one destination described. So the freedom of multiple destinations is only available on the definition of references, if several containers need to be referenced the [EcucDefinitionElement](#page-44-0)

75 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-74-3"></span>Value description XML file extract is shown in example [2.42.](#page-132-1)

/Can/CanConfigSet**</DESTINATION-REF>**

/Adc/AdcConfigSet**</DESTINATION-REF>**

/Spi/SpiCsDirect**</DESTINATION-REF>**

**Example 2.19**

**<ECUC-CHOICE-REFERENCE-DEF>**

**<DESTINATION-REFS>**

**</DESTINATION-REFS> </ECUC-CHOICE-REFERENCE-DEF>**

<span id="page-74-0"></span>**2.3.6.3 Foreign Reference**

**<SHORT-NAME>**PortPinMode**</SHORT-NAME>**

will be only one reference destination left[15](#page-74-4)

referenced entity has to be specified.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* **EcucForeignReferenceDef**

System template

CoreCommunication::Frame + frameLength: Integer [0..1]

FibexElement

names of all [Referrable](#page-304-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name of the refer-

<span id="page-75-5"></span>**[TPS\_ECUC\_06088] Specification of the [destinationType](#page-74-2) format in a [Ecuc-](#page-74-1)[ForeignReferenceDef](#page-74-1)** dThe string entered as [destinationType](#page-74-2) shall have the name of a M2 class defined in the metamodel [\[8\]](#page-13-7) under 'M2:: AUTOSAR Templates' as it is represented in the XML-Schema [\[10\]](#page-13-9) and the referenced class needs to be derived (directly or indirectly) from [Referrable](#page-304-0). In the generated Parameter Definition XML

> SystemFrame: EcucForeignReferenceDef destinationType = FRAME

**Figure 2.14: Example of an object diagram for a foreign reference**

In the example in figure [2.14](#page-75-2) the reference is defined to be pointing to a description of a [Frame](#page-294-0). The [Frame](#page-294-0) is defined in the System Template metamodel [\[1\]](#page-13-0) and is derived from [Identifiable](#page-295-0) (which is a subclass of [Referrable](#page-304-0)). The corresponding ECUC

**[TPS\_ECUC\_02060][EcucInstanceReferenceDef](#page-76-0) properties** d To be able to reference to descriptions of other AUTOSAR templates with the instanceRef semantics[16](#page-75-3) the parameter definition [EcucInstanceReferenceDef](#page-76-0) is used. With the attribute [destinationType](#page-76-2) the type of the referenced entity has to be specified. With the

<span id="page-75-4"></span>**[TPS\_ECUC\_02082] Specification of the [destinationType](#page-76-2) in a [EcucIn](#page-76-0)[stanceReferenceDef](#page-76-0)** d The string entered as [destinationType](#page-76-2) shall have the name of a M2 class defined in the metamodel [\[8\]](#page-13-7) under 'M2::AUTOSAR Templates' as it is represented in the XML-Schema [\[10\]](#page-13-9) and the referenced class needs to be derived (directly or indirectly) from [Referrable](#page-304-0). In the generated Parameter Definition XML

<span id="page-75-3"></span><sup>16</sup>For a detailed description of the instanceRef concept please refer to the Generic Structure Tem-

76 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

attribute [destinationContext](#page-76-1) the context expression has to be specified.c*()*

enced class in the [destinationType](#page-74-2), as shown in example [2.20.](#page-75-1)c*()*

file [\[7\]](#page-13-5) the XML-Schema name shall be used.c*()*

<span id="page-75-2"></span>+reference

<span id="page-75-1"></span>Value description XML file extract is shown in example [2.43.](#page-132-2)

FrameMapping: EcucParamConfContainerDef

**<ECUC-FOREIGN-REFERENCE-DEF>**

**</ECUC-FOREIGN-REFERENCE-DEF>**

<span id="page-75-0"></span>**2.3.6.4 Instance Reference**

**<SHORT-NAME>**SystemFrame**</SHORT-NAME>**

file [\[7\]](#page-13-5) the XML-Schema name shall be used.c*()*

**<DESTINATION-TYPE>**FRAME**</DESTINATION-TYPE>**

**Example 2.20**

plate [\[4\]](#page-13-3)

<span id="page-76-3"></span>**[TPS\_ECUC\_02083] Specification of the [destinationContext](#page-76-1) in a [EcucIn](#page-76-0)[stanceReferenceDef](#page-76-0)** d The string entered as [destinationContext](#page-76-1) shall be an ordered list of M2 class names defined in the metamodel [\[8\]](#page-13-7) under 'M2::AUTOSAR Templates' as it is represented in the XML schema [\[10\]](#page-13-9) separated by the SPACE character. Additionally the '\*' character can be used to indicate none or multiple occurrence

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

*Note* Specify a reference to an XML description of an entity described in another AUTOSAR template using

destinationType String 0..1 attr The type in the AUTOSAR Metamodel to which' instance

**Table 2.32: EcucInstanceReferenceDef**

<span id="page-76-4"></span>**[TPS\_ECUC\_02061] Specification of the destinationType in a EcucInstanceReferenceDef** d Since the AUTOSAR Schema generator rules require the class names of all [Referrable](#page-304-0)s to be unique within the AUTOSAR 'M2:: AUTOSAR Templates' metamodel, it is sufficient to provide only the actual class name of the referenced class

77 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*[CommonAttributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-76-2"></span>String 0..1 attr The context in the AUTOSAR Metamodel to which' this

reference is allowed to point to.

this reference is allowed to point to.

*Base ARObject*, *AtpDefinition*, *[EcucAbstractExternalReferenceDef](#page-71-1)*, *[EcucAbstractReferenceDef](#page-70-1)*, *[Ecuc](#page-47-1)*

of the M2 class BEFORE the '\*' character.c*()*

*Class* **EcucInstanceReferenceDef**

DATA-PROTOTYPE\*

<span id="page-76-1"></span>destination Context

Examples of [destinationContext](#page-76-1) expressions are:

SW-COMPONENT-PROTOTYPE R-PORT-PROTOTYPE

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-76-0"></span>the INSTANCE REFERENCE semantics.

in the [destinationType](#page-76-2), as shown in example [2.21.](#page-77-0)c*()*

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

RPortPrototype

«isOfType»

requiredInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

0..1 {redefines atpType}

VariableDataPrototoypeRef: EcucInstanceReferenceDef

VariableDataPrototype

destinationContext = SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE

destinationType = VARIABLE-DATA-PROTOTYPE

SenderReceiverInterface AutosarDataPrototype

dataElement 0..\*

**Figure 2.15: Example of an object diagram for an instance reference**

In the example in figure [2.15](#page-77-1) the reference is defined to be pointing to a description of a 'VARIABLE-DATA-PROTOTYPE'. The 'VARIABLE-DATA-PROTOTYPE' is defined in the Software Component Template metamodel [\[11\]](#page-13-10) and is derived from [Identi](#page-295-0)[fiable](#page-295-0) (which is a subclass of [Referrable](#page-304-0)). Via the [destinationContext](#page-76-1) it is specified that each 'VARIABLE-DATA-PROTOTYPE' exists in the context of a 'PORT-PROTOTYPE', which itself is in the context of the 'SW-COMPONENT-PROTOTYPE'. The corresponding ECUC Value description XML file extract is shown in example [2.44.](#page-134-1)

78 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Software Component Template

SwComponentType

«atpVariation,atpSplitable» port 0..\*

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype PortPrototype

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PRPortPrototype

«isOfType»

0..1

{redefines atpType}

providedRequiredInterface

PortInterface

AtpPrototype SwComponentPrototype

«isOfType»

type 0..1 {redefines atpType}

PPortPrototype

0..1 {redefines atpType}

«isOfType»

providedInterface

«atpVariation» isService: Boolean [0..1]

serviceKind: ServiceProviderEnum [0..1]

DataInterface

reference

<span id="page-77-1"></span>SenderReceiverMapping: EcucParamConfContainerDef

<span id="page-77-0"></span>**Example 2.21**

**<ECUC-INSTANCE-REFERENCE-DEF>**

**</ECUC-INSTANCE-REFERENCE-DEF>**

<span id="page-78-0"></span>**2.3.6.5 Symbolic Name Reference**

**CONTEXT>**

tion [2.4.5\)](#page-129-0).

symbolic name.c*()*

[ity](#page-47-0) set to false.c*()*

false.

[icNameValue](#page-56-1) set to true.c*()*

**<SHORT-NAME>**VariableDataPrototypeRef**</SHORT-NAME>**

**<DESTINATION-TYPE>**VARIABLE-DATA-PROTOTYPE**</DESTINATION-TYPE>**

**<DESTINATION-CONTEXT>**SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE**</DESTINATION-**

Although the ECU Configuration Parameter Definition of the [EcucForeignRefer](#page-74-1)[enceDef](#page-74-1) and [EcucInstanceReferenceDef](#page-76-0) are similar there is a difference how those references are represented in the ECU Configuration Value description (see sec-

<span id="page-78-5"></span>**[TPS\_ECUC\_02146] Symbolic Name Reference properties** dAn [EcucAbstract-](#page-70-2)[InternalReferenceDef](#page-70-2) with the attribute [requiresSymbolicNameValue](#page-71-2) set to true is used to establish the relationship between the user of a symbolic name and the provider of a symbolic name. The object defining the [EcucAbstractInternal-](#page-70-2)[ReferenceDef](#page-70-2) is the user and the destination of the reference is the provider of the

<span id="page-78-6"></span>**[TPS\_ECUC\_02063] Parameters with [symbolicNameValue](#page-56-1) = true** d If the attribute [symbolicNameValue](#page-56-1) of a configuration parameter (see [\[TPS\\_ECUC\\_02014\]](#page-54-4)) is set to true this configuration parameter contributes to the value of the symbolic name. Only one configuration parameter within a container may have the attribute [symbol-](#page-56-1)

If the attribute [symbolicNameValue](#page-56-1) is not present it shall be assumed to be set to

<span id="page-78-2"></span>**[constr\_5520] [valueConfigClass](#page-48-0) attribute of [symbolicNameValue](#page-56-1) parameters** dThe values of [EcucParameterDef](#page-56-0)s with [symbolicNameValue](#page-56-1) attribute set to true shall have their [valueConfigClass](#page-48-0).[configClass](#page-50-0) set to [PreCompile](#page-51-3) or

<span id="page-78-3"></span>**[constr\_5521][multiplicityConfigClass](#page-47-3) attribute of [symbolicNameValue](#page-56-1) parameters** dThe values of [EcucParameterDef](#page-56-0)s with [symbolicNameValue](#page-56-1) attribute set to true shall have their [multiplicityConfigClass](#page-47-3).[configClass](#page-50-0) set to [Pre-](#page-51-3)

<span id="page-78-1"></span>**[constr\_5512] [postBuildVariantValue](#page-47-2) attribute of [symbolicNameValue](#page-56-1) parameters** dThe values of [EcucParameterDef](#page-56-0)s with [symbolicNameValue](#page-56-1) attribute

<span id="page-78-4"></span>**[constr\_5522] [postBuildVariantMultiplicity](#page-47-0) attribute of [symbolic-](#page-56-1)[NameValue](#page-56-1) parameters** dThe values of [EcucParameterDef](#page-56-0)s with [symbolic-](#page-56-1)[NameValue](#page-56-1) attribute set to true shall have their [postBuildVariantMultiplic-](#page-47-0)

79 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[PublishedInformation](#page-51-0) for all [valueConfigClass](#page-48-0).[configVariant](#page-50-1)s.c*()*

[Compile](#page-51-3) for all [multiplicityConfigClass](#page-47-3).[configVariant](#page-50-1)s.c*()*

set to true shall have their [postBuildVariantValue](#page-47-2) set to false.c*()*

CORTST\_E\_CORE\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> DemEventId: EcucIntegerParamDef max = 65535 min = 1

+parameter

symbolicNameValue = true

In the example definition shown in figure [2.16](#page-79-0) the CorTst module can contain a CorTstDemEventParameterRefs. Those errors need to be defined in the Dem module. And only the Dem module is able to define actual numbers associated with these errors when all errors have been specified and collected in the Dem module. Those associated values can be stored in the DemEventId parameter which belongs to each

For an example how this is used in the ECU Configuration Value description refer to section [2.4.5.2.](#page-134-0) The corresponding ECUC Value description XML file extract is shown

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

**<REQUIRES-SYMBOLIC-NAME-VALUE>**true**</REQUIRES-SYMBOLIC-NAME-VALUE> <DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Dem/DemEventParameter**</DESTINATION-REF>**

80 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+destination

**Figure 2.16: Example of an object diagram for a Symbolic Name Reference**

CorTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**<SHORT-NAME>**CorTstDemEventParameterRefs**</SHORT-NAME>**

**<SHORT-NAME>**CORTST\_E\_CORE\_FAILURE**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

+container +reference

DemEventParameter.

CorTst: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Dem: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-79-1"></span>**Example 2.22**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

<span id="page-79-0"></span>DemConfigSet: EcucParamConfContainerDef

**<SHORT-NAME>**CorTst**</SHORT-NAME>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**<SHORT-NAME>**Dem**</SHORT-NAME>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

in example [2.45.](#page-135-0)

**<SHORT-NAME>**DemEventParameter**</SHORT-NAME> <LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**DemEventId**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY> <SYMBOLIC-NAME-VALUE>**true**</SYMBOLIC-NAME-VALUE>**

**<PARAMETERS>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

<span id="page-80-0"></span>**2.3.6.6 Uri Reference**

*Class* **EcucUriReferenceDef**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

<span id="page-80-3"></span>**[TPS\_ECUC\_06078] [EcucUriReferenceDef](#page-80-1) properties** dWith the [EcucUriRef](#page-80-1)[erenceDef](#page-80-1) it is possible to define one reference where the destination is specified via a [destinationUri](#page-35-3). Any [EcucContainerDef](#page-35-0) with an identical [destinationUri](#page-35-3) defines a valid reference target. The destination of an [EcucUriReferenceDef](#page-80-1) may

Please note that an [EcucContainerDef](#page-35-0) can define several [destinationUri](#page-35-3)s and therefore be applicable for several [EcucUriReferenceDef](#page-80-1)s. With the [EcucUriRef](#page-80-1)[erenceDef](#page-80-1) it is possible to define a reference to containers in different modules inde-

*Note* Definition of reference with a destination that is specified via a destinationUri. With such a reference it is

*Base ARObject*, *AtpDefinition*, *[EcucAbstractInternalReferenceDef](#page-70-2)*, *[EcucAbstractReferenceDef](#page-70-1)*, *[EcucCommon](#page-47-1) [Attributes](#page-47-1)*, *[EcucDefinitionElement](#page-44-0)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

**Table 2.33: EcucUriReferenceDef**

81 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-80-2"></span>destinationUri [EcucDestinationUriDef](#page-81-0) 0..1 ref Any EcucContainerDef with a destinationUri that is

<span id="page-80-1"></span>possible to define a reference to a EcucContainerDef in a different module independent from the

defines a valid target. **Stereotypes:** atpUriDef

identical to the destinationUri that is referenced here

be a [EcucParamConfContainerDef](#page-38-0) or a [EcucChoiceContainerDef](#page-40-0).c*()*

pendent from the concrete definition of the target container.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

concrete definition of the target container.

*Aggregated by* [EcucDestinationUriPolicy](#page-82-0)[.reference,](#page-82-3) [EcucParamConfContainerDef.](#page-38-0)[reference](#page-38-2)

*Class* **EcucDestinationUriDefSet**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **EcucDestinationUriDef**

[Policy](#page-82-0)

destinationUri

<span id="page-81-3"></span>destinationUri Policy

<span id="page-81-2"></span>Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate *Note* This class represents a list of EcucDestinationUriDefs.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by* [EcucDestinationUriDefSet](#page-81-1)[.destinationUriDef](#page-81-2) *Attribute Type Mult. Kind Note*

[EcucDestinationUri](#page-82-0)

Identifiable

0..1+destinationUriPolicy

EcucDestinationUriDef

«enumeration» EcucDestinationUriNestingContractEnum

 targetContainer leafOfTargetContainer vertexOfTargetContainer

*Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

[reference](#page-82-3)s the referenced [EcucContainerDef](#page-35-0) shall own.

EcucDestinationUriPolicy + destinationUriNestingContract: EcucDestinationUriNestingContractEnum [0..1]

+destinationUri 0..\*

*[Referrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

<span id="page-81-1"></span>**Tags:** atp.recommendedPackage=EcucDestinationUriDefSets

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[Multilanguage](#page-300-0)*

[EcucDestinationUriDef](#page-81-0) \* aggr This is one particular EcucDestinationUriDef.

0..1 aggr Description of the targeted EcucContainerDef.

<span id="page-81-0"></span>**Table 2.34: EcucDestinationUriDefSet**

**Table 2.35: EcucDestinationUriDef**

In order to define the expected content of the referenced [EcucContainerDef](#page-35-0) the [EcucDestinationUriPolicy](#page-82-0) qualifies which [container](#page-82-1)s, [parameter](#page-82-2)s and / or

«atpUriDef»

**Figure 2.17: EcucDestinationUriDef details**

82 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Note* Description of an EcucDestinationUriDef that is used as target of EcucUriReferenceDefs.

AUTOSAR CP R23-11

EcucDefinitionElement

EcucContainerDef

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucParameterDef + symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1] EcucCommonAttributes EcucAbstractReferenceDef + withAuto: Boolean [0..1]

EcucCommonAttributes

+ origin: String [0..1]

+parameter 0..\*

+reference 0..\*

+container 0..\*

<span id="page-82-0"></span>destinationUriNestingPolicy is set to targetContainer. In all other cases the subContainers of the target container

<span id="page-82-10"></span>**[constr\_3582] [EcucDestinationUriDef](#page-81-0).[destinationUriPolicy](#page-81-3) always required** dThe attribute [EcucDestinationUriDef](#page-81-0).[destinationUriPolicy](#page-81-3) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

<span id="page-82-11"></span>**[constr\_3583] [EcucDestinationUriPolicy](#page-82-0).[destinationUriNestingCon](#page-82-4)[tract](#page-82-4) always required** dThe attribute [EcucDestinationUriPolicy](#page-82-0).[destina](#page-82-4)[tionUriNestingContract](#page-82-4) shall always be defined **when the ECU Configuration**

*Note* The EcucDestinationUriPolicy describes the EcucContainerDef that will be targeted by EcucUriReference Defs. The type of the description is dependent of the destinationUriNestingContract attribute.

are defined here.

container.

<span id="page-82-5"></span>container.

EcucDestinationUriPolicy describes elements (subContainers, Parameters, References) that are

EcucDestinationUriPolicy describes elements (subContainers, Parameters, References) of the target

0..1 attr This attribute defines how the referenced target Ecuc ContainerDef is described.

\* aggr Description of references that are contained in the target

<span id="page-82-1"></span>container [EcucContainerDef](#page-35-0) \* aggr Description of the targetContainer in case that the

<span id="page-82-2"></span>parameter [EcucParameterDef](#page-56-0) \* aggr Description of parameters that are contained in the target

**Table 2.36: EcucDestinationUriPolicy**

*Note* EcucDestinationUriNestingContractEnum is used to determine what is qualified by the Ecuc

container which can be defined in arbitrary nested subContainer structure.

**Table 2.37: EcucDestinationUriNestingContractEnum**

<span id="page-82-9"></span>**[constr\_3119] Necessary content of [EcucDestinationUriDef](#page-81-0)s that are referenced by an [EcucContainerDef](#page-35-0)** dThe [EcucDestinationUriDef](#page-81-0) that is referenced by the [EcucContainerDef](#page-35-0) in the role [destinationUri](#page-35-3) shall define at least [t](#page-82-0)he analogous set of [container](#page-82-1)s, [parameter](#page-82-2)s and [reference](#page-82-3)s defined by the

83 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

targetContainer EcucDestinationUriPolicy describes the target container of EcucUriReferenceDef.

*()*

**Parameter definition is complete**.c*()*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by* [EcucDestinationUriDef](#page-81-0)[.destinationUriPolicy](#page-81-3)

<span id="page-82-4"></span>[EcucDestinationUri](#page-82-5) [NestingContractEnum](#page-82-5)

*Enumeration* **EcucDestinationUriNestingContractEnum**

DestinationUriPolicy.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by* [EcucDestinationUriPolicy.](#page-82-0)[destinationUriNestingContract](#page-82-4)

directly owned by the target container. **Tags:** atp.EnumerationLiteralIndex=0

<span id="page-82-6"></span>**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-82-3"></span>reference [EcucAbstractReference](#page-70-1) [Def](#page-70-1)

*Literal Description*

*Attribute Type Mult. Kind Note*

*Class* **EcucDestinationUriPolicy**

*Base ARObject*

destinationUri NestingContract

<span id="page-82-7"></span>leafOfTarget Container

<span id="page-82-8"></span>vertexOfTarget Container

[EcucDestinationUriPolicy](#page-82-0) of the [EcucDestinationUriDef](#page-81-0) that is referenced

Dependent from the attribute [destinationUriNestingContract](#page-82-4) the [EcucDes-](#page-82-0)

• [container](#page-82-1)s, [parameter](#page-82-2)s and [reference](#page-82-3)s being leafs of the referenced

• [container](#page-82-1)s, [parameter](#page-82-2)s and [reference](#page-82-3)s defined in an arbitrary nested sub-

<span id="page-83-0"></span>**[TPS\_ECUC\_06079] [destinationUriNestingContract](#page-82-4) is set to [targetCon](#page-82-6)[tainer](#page-82-6)** dWhen the [destinationUriNestingContract](#page-82-4) is set to [targetCon](#page-82-6)[tainer](#page-82-6) the [EcucContainerDef](#page-35-0) in the role [container](#page-82-1) qualifies as the target container of [EcucUriReferenceDef](#page-80-1). The according [EcucContainerDef](#page-35-0) shall have the identical [shortName](#page-305-0) and at least the defined subContainers, references and pa-

<span id="page-83-3"></span>**[constr\_3120] Applicable attributes when [destinationUriNestingContract](#page-82-4) is set to [targetContainer](#page-82-6)** dIf the [destinationUriNestingContract](#page-82-4) is set to [targetContainer](#page-82-6) the attributes [parameter](#page-82-2) and [reference](#page-82-3) shall not exist.c*()*

<span id="page-83-1"></span>**[TPS\_ECUC\_06080] [destinationUriNestingContract](#page-82-4) is set to [leafOfTar](#page-82-7)[getContainer](#page-82-7)** dWhen the [destinationUriNestingContract](#page-82-4) is set to [leafOf-](#page-82-7)[TargetContainer](#page-82-7) the attributes [container](#page-82-1)s, [parameter](#page-82-2)s and [reference](#page-82-3)s qualify directly owned elements of the target container. In this case the according [Ecuc-](#page-35-0)[ContainerDef](#page-35-0) shall have at least the defined subContainers, references and param-

This is in particular useful to define parameters or references owned by the target container without further specification of the target container (e.g. type of container or

<span id="page-83-2"></span>**[TPS\_ECUC\_06081] [destinationUriNestingContract](#page-82-4) is set to [vertexOf-](#page-82-8)[TargetContainer](#page-82-8)** dWhen the [destinationUriNestingContract](#page-82-4) is set to [ver](#page-82-8)[texOfTargetContainer](#page-82-8) the attributes [container](#page-82-1)s, [parameter](#page-82-2)s and [refer](#page-82-3)[ence](#page-82-3)s qualify elements of the target container which can be defined in arbitrary nested subContainer structure. In this case the according [EcucContainerDef](#page-35-0) or any sub-Container shall have at least the defined subContainers, references and parameters

The following example shows the definition of the destinationUri "/Example/UriSetA/Uri1". The [EcucDestinationUriPolicy](#page-82-0) qualifies the targetContainer with the shortName "UriReferableContainer" and one parameter "InterestingParam1" of type [EcucIntegerParamDef](#page-59-1). The module "UriTarget" defines a fitting container and the

84 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

by the [EcucUriReferenceDef](#page-80-1) that targets the [EcucContainerDef](#page-35-0).c*()*

Container structure below the referenced [EcucContainerDef](#page-35-0)

rameters with the given attributes (e.g [shortName](#page-305-0), range and multiplicity).c*()*

eters with the given attributes (e.g shortName, range and multiplicity).c*()*

with the given attributes (e.g shortName, range and multiplicity).c*()*

module "UriRef" defines an according [EcucUriReferenceDef](#page-80-1).

[tinationUriPolicy](#page-82-0) can qualify either

[EcucContainerDef](#page-35-0)

shortName)

• the referenced [EcucContainerDef](#page-35-0)

**Example 2.23**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**EcucModuleDefs**</SHORT-NAME>**

**<DESTINATION-URI-REFS>**

**</DESTINATION-URI-REFS>**

**<MAX>**255**</MAX> <MIN>**1**</MIN>**

**<SHORT-NAME>**UriRef**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-URI-REFERENCE-DEF>**

**</ECUC-URI-REFERENCE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**Container1**</SHORT-NAME>**

**DESTINATION-URI-REF>**

**<SHORT-NAME>**EcucDestinationUriDefSet**</SHORT-NAME>**

**<SHORT-NAME>**UriRef\_Uri1**</SHORT-NAME>**

**<DESTINATION-URI-REF DEST=**"ECUC-DESTINATION-URI-DEF"**>** /Example/EcucDestinationUriDefSet/UriSetA/Uri1**</**

**<PARAMETERS>**

**</PARAMETERS>**

**<REFERENCES>**

**</REFERENCES>**

**<ECUC-DESTINATION-URI-DEF-SET>**

**<DESTINATION-URI-DEFS>**

**<SHORT-NAME>**UriSetA**</SHORT-NAME>**

**<SHORT-NAME>**Uri1**</SHORT-NAME> <DESTINATION-URI-POLICY>**

85 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<ECUC-DESTINATION-URI-DEF>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<SHORT-NAME>**UriTarget**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**DESTINATION-URI-REF>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**UriReferableContainer**</SHORT-NAME>**

**<SHORT-NAME>**InterestingParam1**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DESTINATION-URI-REF DEST=**"ECUC-DESTINATION-URI-DEF"**>**/ Example/EcucDestinationUriDefSet/UriSetA/Uri1**</**

**<CONTAINERS>**

**<PARAMETERS>**

**</PARAMETERS>**

**</DESTINATION-URI-POLICY> </ECUC-DESTINATION-URI-DEF>**

**</CONTAINERS>**

**</DESTINATION-URI-DEFS> </ECUC-DESTINATION-URI-DEF-SET>**

tion parameters are called Derived Configuration Parameters.

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-85-0"></span>**2.3.7 Derived Parameter Specification**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

The parameter definitions introduced in the previous sections are meant to define configuration parameter types regardless how the actual values will be captured. But since the ECU Configuration is dependent on lots of other input information many values for the configuration of the BSW and the RTE can be taken over or calculated from other values already available in the description (e.g. the System Extract or the Software-Component description) or other sections of the ECU Configuration. Such configura-

86 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**DESTINATION-URI-NESTING-CONTRACT>**

**<MAX>**255**</MAX> <MIN>**1**</MIN>**

**<SHORT-NAME>**UriReferableContainer**</SHORT-NAME>**

**<DESTINATION-URI-NESTING-CONTRACT>**TARGET-CONTAINER**</**

**<SHORT-NAME>**InterestingParam1**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

FormulaExpression

EcucDefinitionElement

+ scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

0..1 aggr Definition of the formula used to calculate the value of the

value of the configuration element.

configuration element.

«atpVariation»

MlFormula

«atpMixedString» EcucParameterDerivationFormula

EcucQueryExpression AtpDefinition

0..1

• elements (attributes/classes) defined in other AUTOSAR templates such as System template and SW

0..1

<span id="page-86-3"></span>«atpUriDef» +configElementDefLocal

<span id="page-86-0"></span>**Figure 2.18: Definition of Derived Parameters**

<span id="page-86-5"></span>**[constr\_3584] [EcucQuery](#page-88-0).[ecucQueryExpression](#page-88-1) always required** dThe attribute [EcucQuery](#page-88-0).[ecucQueryExpression](#page-88-1) shall always be defined **when the ECU Con-**

«atpUriDef» +configElementDefGlobal

+calculationFormula

+informalFormula

0..1

0..1

EcucContainerDef

EcucCommonAttributes

+ecucQuery 0..1 {subsets atpReference}

{subsets atpStringReference}

+ecucQueryString 0..1

EcucParamConfContainerDef

EcucParameterDef

«atpSplitable» +parameter 0..\*

EcucDerivationSpecification

+derivation 0..1

«atpMixedString»

**figuration Parameter definition is complete**.c*()*

• other parameter values

component template

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Allows to define configuration items that are calculated based on the value of

ecucQuery [EcucQuery](#page-88-0) \* aggr Query to the ECU Configuration Description.

informalFormula [MlFormula](#page-300-2) 0..1 aggr Informal description of the derivation used to calculate the

**Table 2.38: EcucDerivationSpecification**

87 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Class* **EcucDerivationSpecification**

*Aggregated by [EcucParameterDef](#page-56-0)*[.derivation](#page-56-4)

<span id="page-86-4"></span><span id="page-86-1"></span>[EcucParameter](#page-87-1) [DerivationFormula](#page-87-1)

*Base ARObject*

<span id="page-86-2"></span>calculation Formula

+ecucQueryExpression 0..1

EcucQuery

+ecucQuery 0..\*

Identifiable

+ symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

AUTOSAR CP R23-11

Paginateable

Identifiable

<span id="page-87-2"></span>**[TPS\_ECUC\_02047] Derivation of parameter values** d For each [EcucParameter-](#page-56-0)[Def](#page-56-0) it can be specified how the parameter value will be computed. This is captured in

<span id="page-87-4"></span>**[TPS\_ECUC\_02129] Informal description of the derivation** d For all [EcucParame](#page-56-0)[terDef](#page-56-0) types an informal description of the derivation can be specified in the element

<span id="page-87-3"></span>**[TPS\_ECUC\_02128] Formal description of the derivation** d For the [EcucParame-](#page-56-0)

a formal [calculationFormula](#page-86-2) can be specified in the element [EcucParameter-](#page-87-1)

Note: The application of the formal calculation formula to the above mentioned types

A derivation of a Configuration Parameter value can be specified by an informal Calculation Formula or by a formal language that can be used to specify the computational rules (see figure [2.18\)](#page-86-3). The formal language is defined in the Generic Structure Template [\[4\]](#page-13-3). With this formal language it is possible to express dependencies between parameters and e.g. to calculate a value of one parameter based on other parameter

*Note* This formula is intended to specify how an ecu parameter can be derived from other information in the

ecucQuery [EcucQuery](#page-88-0) 0..1 ref This is one particular EcucQuery used in the calculation

**Table 2.39: EcucParameterDerivationFormula**

The informal Calculation Formula ([MlFormula](#page-300-2)) can be used for the same purpose. But here, the rules how the derived values are computed are not defined. Different representations can be used to specify such an informal computational rule. More

88 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-87-1"></span>formula.

[EcucQuery](#page-88-0) 0..1 ref This indicates that the referenced query shall return a string.

is due to the fact that the result of the calculation formula is numerical.

the element [EcucDerivationSpecification](#page-86-0).c*()*

<span id="page-87-0"></span>**2.3.7.1 Derived Parameter Calculation Formula**

*Class* <<atpMixedString>> **EcucParameterDerivationFormula** *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

Autosar Templates.

*Aggregated by* [EcucDerivationSpecification.](#page-86-0)[calculationFormula](#page-86-2) *Attribute Type Mult. Kind Note*

*Base ARObject*, *FormulaExpression*

[informalFormula](#page-86-1).c*()*

• [EcucBooleanParamDef](#page-57-1)

• [EcucIntegerParamDef](#page-59-1)

• [EcucFloatParamDef](#page-60-0)

[DerivationFormula](#page-87-1).c*()*

[terDef](#page-56-0) types

values.

ecucQuery String

details can be found in MSRSW. Although the [MlFormula](#page-300-2) is informal there can be

To derive Configuration Parameter values with the formal calculation formula one or several [EcucQuery](#page-88-0)s can be defined. An [EcucQuery](#page-88-0) is [Identifiable](#page-295-0) and aggregates one [EcucQueryExpression](#page-88-2). The [EcucQueryExpression](#page-88-2) defines a query to the ECU Configuration Value description and outputs the result as a numerical value. Four functions are currently supported by the [EcucQueryExpression](#page-88-2): *count*, *value*, *deref* and *refvalue*. Due the atpMixedString nature of the [EcucQueryExpres](#page-88-2)[sion](#page-88-2) several function keywords mixed with several local and global references[17](#page-88-3) can

*Aggregated by* [EcucConditionSpecification](#page-99-0)[.ecucQuery,](#page-99-1) [EcucDerivationSpecification.](#page-86-0)[ecucQuery,](#page-86-4) [EcucValidation](#page-102-1)

**Table 2.40: EcucQuery**

*Note* Defines a query expression to the ECUC Description and output the result as an numerical value. Due to the "mixedString" nature of the formula there can be several EcuQueryExpressions used.

5

89 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-88-1"></span>[EcucQueryExpression](#page-88-2) 0..1 aggr This is the EcucQuery used in the calculation formula or

[EcucDefinitionElement](#page-44-0) 0..1 ref The EcucQueryExpression points to an EcucDefinition

Expression.

**Stereotypes:** atpUriDef

Element that is used to find an element in the Ecuc Description. In order to find the right element in the Ecuc Description a search is necessary. If the complete Ecuc Description needs to be searched this global reference shall be used. Due to the "mixedString" nature of the EcucQueryExpression several references to Ecuc DefintionElements can be used in one EcucQuery

<span id="page-88-2"></span>the condition formula.

some programming language syntax and semantics interpreted.

be defined within an [EcucQueryExpression](#page-88-2).

*Note* Defines a query to the ECUC Description.

<span id="page-88-0"></span>[Condition.](#page-102-1)[ecucQuery](#page-102-2)

*Class* <<atpMixedString>> **EcucQueryExpression**

*Aggregated by* [EcucQuery.](#page-88-0)[ecucQueryExpression](#page-88-1)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

<span id="page-88-3"></span><sup>17</sup>[configElementDefLocal](#page-89-0), [configElementDefGlobal](#page-88-4)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Class* **EcucQuery**

*Base ARObject*

<span id="page-88-4"></span>configElement DefGlobal

ecucQuery Expression

Element that is used to find an element in the Ecuc Description. In order to find the right element in the Ecuc Description a search is necessary. If the search is executed inside of the same module that contains the EcucQuery this local reference shall be used. Due to the "mixedString" nature of the EcucQueryExpression several references to EcucDefintionElements can be used in one

4

**Table 2.41: EcucQueryExpression**

<span id="page-89-6"></span>**[constr\_5505] Configuration class of the elements of the [EcucQueryExpression](#page-88-2)** dThe elements of the [EcucQueryExpression](#page-88-2) involved in one calculation formula shall have lower or equal configuration class (where [PreCompile](#page-51-3) configuration class is considered to be the lowest and [PostBuild](#page-51-5) the highest) with respect to the context element in which the calculation is performed (e.g. a [Link](#page-51-4) configuration parameter

<span id="page-89-1"></span>**[TPS\_ECUC\_06018] Input and Output of the** *refvalue* **function** dThe *refvalue* function is provided with a [EcucDefinitionElement](#page-44-0) and delivers a set of elements from the ECU Configuration Value description which share the definition role of the pro-

<span id="page-89-2"></span>**[TPS\_ECUC\_06019] Output of the refvalue function if the EcucDefinitionElement points to a not existing element in the ECU Configuration Parameter Definition** dThe *refvalue* function shall result in an error if the [EcucDefinitionElement](#page-44-0) points

<span id="page-89-3"></span>**[TPS\_ECUC\_06020] Output of the refvalue function if no element in the ECU Configuration Value description is found** dThe *refvalue* function shall return an empty set if the [EcucDefinitionElement](#page-44-0) points to an existing element in the ECU Configuration Parameter Definition but no element in the ECU Configuration Value description

<span id="page-89-4"></span>**[TPS\_ECUC\_06021] Input and Output of the** *deref* **function** dThe *deref* function

1. result of another *deref* function or *refvalue* function, which is an element set

and returns the member of the first parameter that is denoted by the second parame-

<span id="page-89-5"></span>**[TPS\_ECUC\_06022] Output of the** *deref* **function in case the first input parameter is a reference** dIn case the member of the first parameter is a reference the *deref*

90 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

can not calculate its value based on a [PostBuild](#page-51-5) parameters value).c*()*

to a not existing element in the ECU Configuration Parameter Definition.c*()*

[EcucDefinitionElement](#page-44-0) 0..1 ref The EcucQueryExpression points to an EcucDefinition

EcucQueryExpression. **Stereotypes:** atpUriDef

*Class* <<atpMixedString>> **EcucQueryExpression**

vided [EcucDefinitionElement](#page-44-0).c*()*

2. reference to a member of the first parameter

function returns the referenced element as a set.c*()*

has been found.c*()*

takes two parameters

ter.c*()*

<span id="page-89-0"></span>configElement DefLocal

<span id="page-90-3"></span>**[TPS\_ECUC\_06023] Cases where the** *deref* **function reports an error** dThe *deref*

• second parameter points to a not existing element in the ECU Configuration Pa-

<span id="page-90-4"></span>**[TPS\_ECUC\_06024] Input of the** *value* **function** dThe *value* function takes the result

<span id="page-90-5"></span>**[TPS\_ECUC\_06025] Output of the** *value* **function** dThe *value* function returns the

<span id="page-90-6"></span>**[TPS\_ECUC\_06026] Cases where the** *value* **function reports an error** dThe *value*

• the parameter's single element does not have a value (e.g. is a container)

result of a *deref* function or *refvalue* function, which is an element set.c*()*

<span id="page-90-7"></span>**[TPS\_ECUC\_06057] Input of the** *strValue* **function** dThe *strValue* function takes the

<span id="page-90-8"></span>**[TPS\_ECUC\_06058] Output of the** *strValue* **function** dThe *strValue* function returns

<span id="page-90-9"></span>**[TPS\_ECUC\_06059] Cases where the** *strValue* **function reports an error** dThe *str-*

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-90-0"></span><sup>18</sup>The *deref* function shall only be applied to element sets which are guaranteed to contain only up to

<span id="page-90-1"></span><sup>19</sup>The *value* function shall only be applied to element sets which are guaranteed to contain only up to

<span id="page-90-2"></span><sup>20</sup>The *strValue* function shall only be applied to element sets which are guaranteed to contain only up

91 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

function shall result in an error if

c*()*

c*()*

c*()*

1 element.

1 element.

to 1 element.

• the first parameter is an empty set

parameter's value as numerical value.c*()*

• the parameter is an empty set

function shall result in an error if

the parameter's value as string.c*()*

*Value* function shall result in an error if

• the parameter is an empty set

• the first parameter is a set with more than 1 elements[18](#page-90-0)

of a *deref* function or *refvalue* function, which is an element set.c*()*

rameter Definition or to the AUTOSAR Schema.

• the parameter is a set with more than 1 elements[19](#page-90-1)

• the parameter is a set with more than 1 elements[20](#page-90-2)

• the first parameter contains one element which is a value (e.g. 5)

<span id="page-91-3"></span>**[TPS\_ECUC\_06060] Input of the** *valueAt* **function** dThe *valueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a zero-based

<span id="page-91-4"></span>**[TPS\_ECUC\_06061] Output of the** *valueAt* **function** dThe *valueAt* function returns the value of the parameter as numerical value at the position according to the sorting

<span id="page-91-5"></span>**[TPS\_ECUC\_06062] Cases where the** *valueAt* **function reports an error** dThe *val-*

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-91-6"></span>**[TPS\_ECUC\_06063] Input of the** *strValueAt* **function** dThe *strValueAt* function takes the result of a *deref* function or *refvalue* function, which is an element set and a zero-

<span id="page-91-7"></span>**[TPS\_ECUC\_06064] Output of the** *strValueAt* **function** dThe *strValueAt* function returns the value of the parameter as string at the position according to the sorting

<span id="page-91-8"></span>**[TPS\_ECUC\_06065] Cases where the** *strValueAt* **function reports an error** dThe

• the parameter's single element does not have a value (e.g. is a container)

<span id="page-91-0"></span>**[TPS\_ECUC\_06027] Input of the** *count* **function** dThe *count* function gets the result

<span id="page-91-1"></span>**[TPS\_ECUC\_06028] Output of the** *count* **function** dThe *count* function returns the

<span id="page-91-2"></span>**[TPS\_ECUC\_06029] Output of the** *count* **function in case the input parameter set**

In order to find the referenced element in the ECUC Value description the reference to the [EcucDefinitionElement](#page-44-0) needs to be traced. If the complete ECUC Value description needs to be searched a global reference ([configElementDefGlobal](#page-88-4))

92 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**is empty** dThe *count* function returns zero if the input parameter set is empty.c*()*

position argument.c*()*

c*()*

c*()*

criteria defined in section xxxc*()*

based position argument.c*()*

criteria defined in section x.x.x.c*()*

• the parameter is an empty set

• the position is larger than the count-1

*ueAt* function function shall result in an error if

• the position is larger than the count-1

*strValueAt* function function shall result in an error if

• the parameter is a set with more than 1 elements

of the *deref* or *refvalue* function as input parameter.c*()*

number of elements in the input parameter set.c*()*

• the parameter is a set with more than 1 elements

• the parameter is an empty set

shall be used. If the search is executed inside of the same module a local reference [\(](#page-89-0)

stringValueAtExpr : 'strValueAt('(derefExpr | refValueExpr) ',' index ')'

refString '</CONFIG-ELEMENT-DEF-LOCAL-REF>';

refString '</CONFIG-ELEMENT-DEF-GLOBAL-REF>';

ComConfig: EcucParamConfContainerDef

ComGwDestination: EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

ComGwSignalRef: ComSignal: EcucParamConfContainerDef

+destination

**Figure 2.19: Calculation Formula Example**

93 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

checkConsistency: EcucBooleanParamDef

> ComBitSize: EcucIntegerParamDef

+parameter

Figure [2.19](#page-92-0) shows a COM Gateway example where the CheckConsistency boolean parameter is calculated. This parameter checks the length of the Source Signal and compares it with the length of the Destination Signal. If the length of both signals is equal this parameter is set to true, otherwise to false. An XML extract from an ECUC

ecuQueryExpr : (valueExpr|stringValueExpr|valueAtExpr|stringValueAtExpr|countExpr);

The following section shows the [EcucQueryExpression](#page-88-2) syntax:

stringValueExpr : 'strValue('(derefExpr | refValueExpr) ')'; valueAtExpr : 'valueAt('(derefExpr | refValueExpr) ',' index ')'

derefExpr : 'deref('(derefExpr| refValueExpr) ',' refString ')';

globalRef : '<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST="' NCName\* '">'

localRef : '<CONFIG-ELEMENT-DEF-LOCAL-REF DEST="' NCName\* '">'

valueExpr : 'value('(derefExpr | refValueExpr) ')';

countExpr : 'count('(derefExpr | refValueExpr) ')';

NCName : (Letter) (Letter | ('0'..'9') | '\_')\*;

Parameter Definition file is is shown in example [2.24.](#page-93-0)

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

ComGwSource: EcucChoiceContainerDef

+subContainer

ComGwMapping: EcucParamConfContainerDef

ComGwSignal: EcucParamConfContainerDef

+choice +choice

<span id="page-92-0"></span>EcucReferenceDef

+reference

[configElementDefLocal](#page-89-0)) is sufficient.

refValueExpr : 'refvalue(' refExpr ')';

refExpr : (localRef | globalRef);

refString : '/'NCName('/'NCName)\*; index: '0' | ('1'..'9')('0'..'9')\*;

To determine the parameter value the [EcucDerivationSpecification](#page-86-0) within the

The first [EcucQuery](#page-88-0) "getSourceSignalLength" contains a [EcucQueryExpression](#page-88-2) with a local reference to the ComGwSignalRef element. To get the signal length from the referenced ComGwSignal two *deref* functions are used. The first *deref* function takes the reference to the ComGwSignalRef element as input and returns the ComGwSignal that is searched by the second input parameter. The second *deref* function takes the ComGwSignal as the first input parameter and the reference to the searched ECUC parameter within the ComGwSignal as the second input parameter and returns the ComBitSize parameter. The value of the ComBitSize parameter is provided by

To find the right source signal in the ECUC Value description the biggest common prefix from the local reference and from the CheckConsistency parameter path is used as entry point to the ECUC Value description. In this example the biggest common prefix

The second [EcucQuery](#page-88-0) "getDestinationSignalLength" provides the ComBitSize Pa-

The CalculationFormula compares both values and determines the value for the CheckConsistency parameter. The corresponding ECUC Value description XML file

is the following path: /AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/.

rameter Value of the destination Signal accordingly.

<span id="page-93-0"></span>extract is shown in example [2.24.](#page-93-0)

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

**<ECUC-QUERYS> <ECUC-QUERY>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME>**

**<SHORT-NAME>**CheckConsistency**</SHORT-NAME>**

(**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**/AUTOSAR/Com/ComConfig/ComGwMapping/

ComGwMapping/CheckConsistency/

94 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**/AUTOSAR/Com/ComConfig/

getDestinationSignalLength**</ECUC-QUERY-REF>**)

**<SHORT-NAME>**getSourceSignalLength**</SHORT-NAME>**

CheckConsistency/getSourceSignalLength**</ECUC-QUERY-REF>** ==

**<ECUC-QUERY-EXPRESSION>**

CheckConsistency parameter aggregates two EcucQueries.

the *value* function.

**Example 2.24**

value( deref( deref(

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/ComGwSignal/

The next example [2.25](#page-94-0) shows the usage of the *count* operation. Within the COM module an Integer Parameter countNoOfCanDrv is introduced which counts the available

> **<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**/AUTOSAR/Com/ComConfig/ numberOfCanDrivers/countNoOfCanDrv**</ECUC-QUERY-REF>**

95 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-94-0"></span>CanDrv modules. To cover all CanDrv modules a global reference is used.

**<SHORT-NAME>**numberOfCanDrivers**</SHORT-NAME>**

AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/ComGwSignal

**<SHORT-NAME>**getDestinationSignalLength**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

**</ECUC-QUERY-EXPRESSION>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

ComGwSignalRef**</CONFIG-ELEMENT-DEF-LOCAL-REF>**),

**</ECUC-QUERY> <ECUC-QUERY>**

/ComGwSignalRef**</CONFIG-ELEMENT-DEF-LOCAL-REF>**),

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-BOOLEAN-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

ComGwSignalRef),

ComGwSignalRef),

**</PARAMETERS>**

**<SHORT-NAME>**Com**</SHORT-NAME>**

**<DERIVATION>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-INTEGER-PARAM-DEF>**

**<ECUC-QUERYS>**

**<SHORT-NAME>**ComConfig**</SHORT-NAME>**

**<CALCULATION-FORMULA>**

**</CALCULATION-FORMULA>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

**Example 2.25**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<PARAMETERS>**

/ComBitSize)

)

/ComBitSize)

)

value( deref( deref(

System Description Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

Identifiable

SystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

**<ECUC-QUERY>**

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</PARAMETERS>**

ComConfig: EcucParamConfContainerDef

ComGwMapping: EcucParamConfContainerDef

ComGwDestination: EcucChoiceContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+choice

ComGwSignal: EcucParamConfContainerDef ComGwSignalRef:

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer +subContainer

ComGwSource: EcucChoiceContainerDef

+choice

**</CONTAINERS> </ECUC-MODULE-DEF>**

count(

)

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

EcucDefs/Can**</CONFIG-ELEMENT-DEF-GLOBAL-REF>**)

**<SHORT-NAME>**countNoOfCanDrv**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-GLOBAL-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/

A third example [2.20](#page-95-0) shows a reference into the System Description. The referenced ComSignal contains a ForeignReference into the System Template (SystemTemplateSystemSignalRef). The searched startPosition attribute is defined in the Sys-

To get the value of this attribute three *deref* functions are used. The first *deref* function provides the ComSignal. The second *deref* function provides the ISignalToPduMapping element of the System Description and the third *deref* function returns the startPosition attribute of the ISignalToPduMapping element. The attribute

> ComSignal: EcucParamConfContainerDef

+reference

+destination

+reference

EcucReferenceDef

<span id="page-95-0"></span>**Figure 2.20: Calculation Formula Example**

96 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

tem Template and describes a bitposition of a SystemSignal within a PDU.

value is provided by the *value* function and is used in the calculation formula.

**Example 2.26**

value( deref( deref( deref(

)

ComGwSignalRef),

/startPosition)

**</CONTAINERS> </ECUC-MODULE-DEF>**

/SystemTemplateSystemSignalRef), /SystemTemplateSystemSignalRef),

**</PARAMETERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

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

**</ECUC-QUERY> </ECUC-QUERYS> </DERIVATION>**

**</ECUC-INTEGER-PARAM-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-QUERY-EXPRESSION>**

**<SHORT-NAME>**ComGwMapping**</SHORT-NAME>**

**<SHORT-NAME>**startPositionBits**</SHORT-NAME>**

ComGwMapping/startPositionBits/

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

97 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

/AUTOSAR/EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/ComGwSignal/

**</ECUC-QUERY-EXPRESSION>**

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**/AUTOSAR/Com/ComConfig/

**<SHORT-NAME>**getSourceSignalStartPosition**</SHORT-NAME>**

getSourceSignalStartPosition**</ECUC-QUERY-REF>**\* 8

<span id="page-97-0"></span>**2.3.7.2 Restrictions on Configuration Class of Derived Parameters**

Configuration Value description then certain rules have to be applied:

of configuration class a derived parameter might be.

*()*

can be bound at any time.c*()*

at either Link or PostBuild time.c*()*

shall be bound at PostBuild time.c*()*

parameters are ignored.

Derived Parameters have to be defined similar to plain configuration parameters which means that also the configuration class has to be specified in the actual implementation of the configuration. But since derived parameters do depend on other information there are certain restrictions applicable which reduce the degree of freedom what kind

If the derived parameter is derived from other Configuration Parameters in the ECU

pile, then the derived parameter can be of any configuration class.c*()*

<span id="page-97-7"></span>• **[TPS\_ECUC\_02058] Derivation of information from PreCompile parameters** d If the derived parameter uses information from parameters defined as PreCom-

<span id="page-97-5"></span>• **[TPS\_ECUC\_02056] Derivation of information from Link parameters** d If the derived parameter uses information from parameters defined as Link, then the derived parameter shall be of either Link or PostBuild configuration class.c*()*

<span id="page-97-6"></span>• **[TPS\_ECUC\_02057] Derivation of information from PostBuild parameters** d If the derived parameter uses information from parameters defined as Post-Build, then the derived parameter shall be of PostBuild configuration class.c

<span id="page-97-2"></span>• **[TPS\_ECUC\_08017] Derivation of information from parameter values bound at PreCompile time** d If the derived parameter uses information from parameter values which are bound at PreCompile time, then the derived parameter value

<span id="page-97-3"></span>• **[TPS\_ECUC\_08018] Derivation of information from parameter values bound at Link time** d If the derived parameter uses information from parameter values which are bound at Link time, then the derived parameter value shall be bound

<span id="page-97-4"></span>• **[TPS\_ECUC\_08019] Derivation of information from parameter values bound at PostBuild time** d If the derived parameter uses information from parameter values which are bound at PostBuild time, then the derived parameter value

ECUC Parameter Values can be calculated from other parameter values that are available in other sections of the ECU Configuration. Such derived configuration parameters are described in detail in chapter [2.3.7.](#page-85-0) But also the existence of a ECUC Container, Parameter and Reference definition elements can depend on the setting of ECUC Parameter Values. Such it is for example possible to define parameters that are only considered if a specific switch parameter is set to a certain value. Otherwise these

98 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-97-1"></span>**2.3.8 Existence dependence of ECUC Parameter Definition elements**

«atpMixedString» EcucQueryExpression

+ecucQueryExpression 0..1

EcucQuery

+ecucQueryString 0..1

FormulaExpression EcucConditionFormula

**when the ECU Configuration Parameter definition is complete**.c*()*

purpose. But here, the rules how the condition is evaluated are not defined.

[QueryExpression](#page-88-2) syntax is described in chapter [2.3.7.1.](#page-87-0)

**Figure 2.21: Existence dependence of parameter definitions and literal definitions**

<span id="page-98-0"></span>**[constr\_3585] [EcucConditionFormula](#page-99-2).[ecucQuery](#page-99-3) always required** dThe attribute [EcucConditionFormula](#page-99-2).[ecucQuery](#page-99-3) shall always be defined **when the ECU**

<span id="page-98-1"></span>**[constr\_3586] [EcucConditionFormula](#page-99-2).[ecucQueryString](#page-99-4) always required** dThe attribute [EcucConditionFormula](#page-99-2).[ecucQueryString](#page-99-4) shall always be defined

To allow the description of such existence dependencies the [EcucDefinitionEle](#page-44-0)[ment](#page-44-0) and the [EcucEnumerationLiteralDef](#page-66-1) aggregate the [EcucCondition-](#page-99-0)[Specification](#page-99-0). The [EcucConditionSpecification](#page-99-0) aggregates an [Ecuc-](#page-99-2)[ConditionFormula](#page-99-2) or a informal Calculation Formula ([MlFormula](#page-300-2)). If the [Ecuc-](#page-99-2)[ConditionFormula](#page-99-2) evaluates to true the parameter definition/literal definition shall be processed as specified. Otherwise the parameter definition/literal definition shall be ignored. The informal Calculation Formula ([MlFormula](#page-300-2)) can be used for the same

An [EcucQuery](#page-88-0) to the ECU Configuration Value Description serves as an argument for the [EcucConditionFormula](#page-99-2). Due the atpMixedString nature of the [Ecuc-](#page-99-2)[ConditionFormula](#page-99-2) several EcucQueries can be defined within an [EcucCondi-](#page-99-2)

An [EcucQuery](#page-88-0) is [Identifiable](#page-295-0) and aggregates one [EcucQueryExpression](#page-88-2). The [EcucQueryExpression](#page-88-2) outputs the result as a numerical value. The [Ecuc-](#page-88-2)

99 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucDefinitionElement + scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

+ecucCond 0..1

«atpVariation»

Identifiable

EcucConditionSpecification

+informalFormula 0..1 +conditionFormula 0..1

**Configuration Parameter definition is complete**.c*()*

EcucEnumerationLiteralDef

Paginateable

MlFormula

[tionFormula](#page-99-2).

+ecucCond 0..1

+ origin: String [0..1]

AtpDefinition Identifiable

> «atpUriDef» +configElementDefGlobal

> > +ecucQuery 0..\*

+ecucQuery 0..1

{subsets atpReference}

«atpUriDef» +configElementDefLocal

0..1

0..1

AUTOSAR CP R23-11

Identifiable

{subsets atpStringReference}

*Class* **EcucConditionSpecification**

*Base ARObject*

<span id="page-99-5"></span>condition Formula

<span id="page-99-4"></span>ecucQuery String

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **EcucConditionFormula**

*Base ARObject*, *FormulaExpression*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

possible usage of the condition formula is shown.

CanIfPrivateCfg: EcucParamConfContainerDef

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

*Note* Allows to define existence dependencies based on the value of parameter values.

ecucQuery [EcucQuery](#page-88-0) \* aggr Query to the ECU Configuration Description.

informalFormula [MlFormula](#page-300-2) 0..1 aggr Informal description of the condition used to to define

**Table 2.42: EcucConditionSpecification**

*Note* This formula shall yield a boolean expression depending on ecuc queries. Note that the EcucCondition Formula is a mixed string. Therefore, the properties have the upper multiplicity 1.

ecucQuery [EcucQuery](#page-88-0) 0..1 ref The EcucQuery serves as a argument for the formula.

**Table 2.43: EcucConditionFormula**

In the following example in figure [2.22](#page-99-6) – taken from the Can Interface module – a

<span id="page-99-6"></span>+subContainer

**Figure 2.22: Example for condition formula**

The container CanIfPrivateCfg contains 2 parameters and one sub container. The use case is to make the existance of the container CanIfTTGeneral dependent on the value configured in the parameter CanIfSupportTTCAN. If the value of CanIf-SupportTTCAN is set to true the container CanIfTTGeneral and its content shall

100 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+parameter

+parameter

<span id="page-99-3"></span>[EcucQuery](#page-88-0) 0..1 ref This indicates that the referenced query shall return a string.

> CanIfSupportTTCAN: EcucBooleanParamDef defaultValue = FALSE

CanIfPrivateDataLengthCheck: EcucBooleanParamDef defaultValue = True

CanIfTTGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

*Aggregated by* [EcucConditionSpecification](#page-99-0)[.conditionFormula,](#page-99-5) [EcucValidationCondition.](#page-102-1)[validationFormula](#page-102-3)

<span id="page-99-7"></span><span id="page-99-1"></span>[EcucConditionFormula](#page-99-2) 0..1 aggr Definition of the formula used to define existence

<span id="page-99-0"></span>dependencies.

<span id="page-99-2"></span>existence dependencies.

*Aggregated by [EcucDefinitionElement](#page-44-0)*[.ecucCond,](#page-44-2) [EcucEnumerationLiteralDef.](#page-66-1)[ecucCond](#page-66-3)

be available for configuration. If the value of CanIfSupportTTCAN is set to false

<span id="page-100-0"></span>the container CanIfTTGeneral shall not be considered for configuration.

**<SHORT-NAME>**CanIfPrivateDlcCheck**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfSupportTTCAN**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DEFAULT-VALUE>**false**</DEFAULT-VALUE>**

**<SHORT-NAME>**CanIfTTGeneral**</SHORT-NAME>**

**<ECUC-QUERY-EXPRESSION>**

**</ECUC-QUERY-EXPRESSION>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-QUERY-REF DEST=**"ECUC-QUERY"**>**/AUTOSAR/CanIf/

**<SHORT-NAME>**GetTTCanEnabled**</SHORT-NAME>**

refvalue(**<CONFIG-ELEMENT-DEF-LOCAL-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN**</CONFIG-**

101 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CanIfPrivateCfg/CanIfTTGeneral/GetTTCanEnabled**</ECUC-QUERY**

**Example 2.27**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<PARAMETERS>**

**</PARAMETERS> <SUB-CONTAINERS>**

value(

)

**<ECUC-COND>**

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

**</ECUC-QUERY> </ECUC-QUERYS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<!-- ... -->**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**CanIfPrivateCfg**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**</SUB-CONTAINERS>**

with the name GetTTCanEnabled.

processed by the condition formula.

<span id="page-101-0"></span>**2.3.9 Validation conditions**

which matches the definition

**</CONTAINERS> </ECUC-MODULE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

in the local context using the refvalue function.

gated by any subclass of [EcucDefinitionElement](#page-44-0).

The condition formula is part of the CanIfTTGeneral container definition (see example [2.27\)](#page-100-0). The formula itself is pretty simple, it just returns the value of the [EcucQuery](#page-88-0)

The [EcucQuery](#page-88-0) looks for an element in the ECU Configuration Value description

The [EcucQuery](#page-88-0) then takes the value of the element and returns. Since the element is of boolean type the result of the [EcucQuery](#page-88-0) is already a boolean value which can be

In order to describe validity constrains on a configuration element the [ecucValida](#page-44-3)[tionCond](#page-44-3) can define a set of [EcucValidationCondition](#page-102-1)s which can be aggre-

<span id="page-101-1"></span>**[TPS\_ECUC\_02135] Validation of [EcucValidationCondition](#page-102-1)** dAn [EcucVali](#page-102-1)[dationCondition](#page-102-1) of an [EcucDefinitionElement](#page-44-0) is considered *valid* if the [val-](#page-102-3)

<span id="page-101-2"></span>**[TPS\_ECUC\_02136] Validation of multiple [EcucValidationCondition](#page-102-1)s** dA configuration of an [EcucDefinitionElement](#page-44-0) is considered *valid* if all of the defined

102 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[idationFormula](#page-102-3) of that [EcucValidationCondition](#page-102-1) evaluates to true.c*()*

[ecucValidationCond](#page-44-3)s of that [EcucDefinitionElement](#page-44-0) are *valid*.c*()*

(/AUTOSAR/EcucDefs/CanIf/CanIfPrivateCfg/CanIfSupportTTCAN)

«atpMixedString» EcucQueryExpression

+ecucQueryExpression 0..1

Identifiable

EcucQuery

Identifiable

+ecucQuery 0..\*

+ecucQueryString 0..1 {subsets atpStringReference}

<span id="page-102-1"></span>**Figure 2.23: Validation condition**

<span id="page-102-5"></span>**[constr\_3587] [EcucValidationCondition](#page-102-1).[validationFormula](#page-102-3) always required** dThe attribute [EcucValidationCondition](#page-102-1).[validationFormula](#page-102-3) shall always be defined **when the ECU Configuration Parameter definition is complete**.c

+ecucQuery 0..1 {subsets atpReference}

«atpUriDef»

«atpUriDef»

+configElementDefGlobal

+configElementDefLocal

FormulaExpression EcucConditionFormula

+validationFormula 0..1

EcucValidationCondition

AtpDefinition Identifiable

0..1

0..1

EcucDefinitionElement + scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

+ecucValidationCond 0..\*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by [EcucDefinitionElement](#page-44-0)*[.ecucValidationCond](#page-44-3)

rules apply that are described in the following:

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Note* Validation condition to perform a formula calculation based on EcucQueries.

ecucQuery [EcucQuery](#page-88-0) \* aggr Query to the ECU Configuration Description.

<span id="page-102-0"></span>**2.3.10 Multiple aggregation of full container trees that include references**

<span id="page-102-2"></span>[EcucConditionFormula](#page-99-2) 0..1 aggr Definition of the formula used to define validation condition.

**Table 2.44: EcucValidationCondition**

The ECU Configuration Parameter Definitions UML model may define an [EcucCon](#page-35-0)[tainerDef](#page-35-0) that is aggregated by different [EcucParamConfContainerDef](#page-38-0)s in the role [subContainer](#page-38-3). In case that the [subContainer](#page-38-3) contains references then some

<span id="page-102-4"></span>**[TPS\_ECUC\_06089] Multiple aggregation of container trees that include references to other [subContainer](#page-38-3)s in the same aggregated container tree** dIn case an

103 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

«atpVariation»

*Class* **EcucValidationCondition**

*()*

<span id="page-102-3"></span>validation Formula

ContainerA2Ref: EcucReferenceDef

[EcucParamConfContainerDef](#page-38-0) is aggregated by different [EcucParamConfCon](#page-38-0)[tainerDef](#page-38-0)s in the role [subContainer](#page-38-3) and this aggregated [subContainer](#page-38-3) has an [EcucReferenceDef](#page-72-0) to another [subContainer](#page-38-3) located in the same aggregated [EcucParamConfContainerDef](#page-38-0) structure, then the DESTINATION-REF (in the generated ECU Configuration Parameter Definition XML file) of the [EcucReferenceDef](#page-72-0) shall include the [shortName](#page-305-0) path back to the aggregating [EcucParamConfCon-](#page-38-0)

The following example explains [\[TPS\\_ECUC\\_06089\]](#page-102-4): ContainerB and ContainerC are aggregating the same SubContainerA in the ECU Configuration Parameter Definitions

> ContainerC: EcucParamConfContainerDef

ContainerA1: EcucParamConfContainerDef

+subContainer +reference

ContainerA2: EcucParamConfContainerDef

**Figure 2.24: Example for multiple aggregation of container trees**

The resulting AUTOSAR\_MOD\_ECUConfigurationParameters.arxml will be defined as follows (simplified). Please note that the PATH of the DESTINATION-REF is different

+destination

ContainerA: EcucParamConfContainerDef

+subContainer +subContainer

+subContainer

[tainerDef](#page-38-0) in the PATH of the DESTINATION-REF.c*()*

ContainerB: EcucParamConfContainerDef

in both ContainerB and ContainerC.

**<SUB-CONTAINERS>**

**<REFERENCES>**

**<SUB-CONTAINERS>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**ContainerB**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ContainerA**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ContainerA1**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

104 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<CONTAINERS>**

UML model:

**<SHORT-NAME>**ContainerA2Ref**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

ContainerA2**</DESTINATION-REF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/ExampleModule/ContainerB/ContainerA/

**<SCOPE>**LOCAL**</SCOPE>**

**</ECUC-REFERENCE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ContainerA**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<ECUC-REFERENCE-DEF>**

**</ECUC-REFERENCE-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**ContainerA2**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ContainerA1**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ContainerA2Ref**</SHORT-NAME> <LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

ContainerA2**</DESTINATION-REF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

105 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/ExampleModule/ContainerC/ContainerA/

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**ContainerC**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**ContainerA2**</SHORT-NAME>**

**</REFERENCES>**

**</SUB-CONTAINERS>**

**<SUB-CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**</SUB-CONTAINERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</SUB-CONTAINERS>**

**<SUB-CONTAINERS>**

**Listing 2.1: Example for multiple aggregation of container trees in ECU Configuration**

<span id="page-105-0"></span>**[constr\_5345] Restriction for a reference destination in case of multiple aggregated [EcucParamConfContainerDef](#page-38-0)s** dAn [EcucReferenceDef](#page-72-0) or [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1) is not allowed to reference an [EcucParamConfContain-](#page-38-0)

• this [EcucParamConfContainerDef](#page-38-0) is aggregated by several [EcucParam-](#page-38-0)

• the [EcucParamConfContainerDef](#page-38-0) structures in which the referenced [Ecuc-](#page-38-0)[ParamConfContainerDef](#page-38-0) is aggregated are different compared to the [Ecuc-](#page-38-0)[ParamConfContainerDef](#page-38-0) structure in which the [EcucReferenceDef](#page-72-0) or

106 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ConfContainerDef](#page-38-0)s as [subContainer](#page-38-3) and

[EcucChoiceReferenceDef](#page-73-1) is located in.

**</CONTAINERS>**

c*()*

**Definition ARXML file**

[erDef](#page-38-0) as destination if

<span id="page-106-0"></span>**2.4 ECU Configuration Value Metamodel**

<span id="page-106-1"></span>**2.4.1 ECU Configuration Value Top-Level Structure**

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

ARElement AtpBlueprint AtpBlueprintable

EcucDefinitionCollection

+module 0..\*

EcucModuleDef

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

EcucContainerDef

«atpSplitable» +container 0..\*

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

EcucDefinitionElement

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

+ origin: String [0..1]

description.

each other.

As mentioned in section [2.2](#page-19-2) the ECU Configuration Definition metamodel provides the means to declare the parameters and their permitted occurrences within a configuration file. This section will specify the complement to that ECU Configuration Parameter Definition on the actual Value description side, namely the ECU Configuration Value

The following sections will depict the ECU Configuration Value metamodel. Sections [2.4.1](#page-106-1) and [2.4.2](#page-108-0) will introduce the top-level structure of a configuration Value description and the module configurations, whereas the sections [2.4.3,](#page-116-0) [2.4.4](#page-122-0) and [2.4.5](#page-129-0) will

The top-level entry point to an AUTOSAR ECU Configuration Value description is the [EcucValueCollection](#page-107-0) (see figure [2.25\)](#page-106-2). Because of the inheritance from [AREle](#page-285-1)[ment](#page-285-1) the [EcucValueCollection](#page-107-0) can be part of an AUTOSAR description like its counterpart the [EcucDefinitionCollection](#page-24-0) does. Please note that the [Ecuc-](#page-107-0)[ValueCollection](#page-107-0) and the [EcucDefinitionCollection](#page-24-0) are independent from

> ARElement EcucValueCollection

«atpVariation,atpSplitable» +ecucValue 0..\*

> EcucIndexableValue Identifiable

«atpVariation,atpSplitable» +container 0..\*

+ecuExtract 0..1

+ ecucDefEdition: RevisionLabelString [0..1]

+ postBuildVariantUsed: Boolean [0..1]

EcucContainerValue

«enumeration» EcucConfigurationVariantEnum PreconfiguredConfiguration RecommendedConfiguration VariantPreCompile VariantLinkTime VariantPostBuild

<span id="page-106-2"></span>**Figure 2.25: ECU Configuration Value Top-Level Structure**

107 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 0..1

+definition 0..1

describe the means to file and structure the actual configuration values.

AUTOSAR CP R23-11

ARElement AtpStructureElement UploadableDesignElement

ARElement

Implementation

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString [0..1]

EcucModuleConfigurationValues

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+subContainer 0..\*

BswImplementation + arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

«atpVariation,atpSplitable»

+moduleDescription 0..1

<span id="page-107-3"></span>**[TPS\_ECUC\_02151] Existence of [EcucValueCollection](#page-107-0).[ecucValue](#page-107-1)** d An [Ecuc-](#page-107-0)[ValueCollection](#page-107-0) without any [EcucModuleConfigurationValues](#page-109-0) has no effect

<span id="page-107-5"></span>**[constr\_3588] [EcucValueCollection](#page-107-0).[ecuExtract](#page-107-2) always required** dThe attribute [EcucValueCollection](#page-107-0).[ecuExtract](#page-107-2) shall always be defined **at code gen-**

<span id="page-107-6"></span>**[constr\_3589] [EcucModuleConfigurationValues](#page-109-0).[ecucDefEdition](#page-110-1) always required** dThe attribute [EcucModuleConfigurationValues](#page-109-0).[ecucDefEdition](#page-110-1) shall

<span id="page-107-7"></span>**[constr\_3590] [EcucModuleConfigurationValues](#page-109-0).[implementationConfig-](#page-110-0)[Variant](#page-110-0) always required** dThe attribute [EcucModuleConfigurationValues](#page-109-0).[im](#page-110-0)[plementationConfigVariant](#page-110-0) shall always be defined **at code generation time**.c

<span id="page-107-8"></span>**[constr\_3591] [EcucModuleConfigurationValues](#page-109-0).[definition](#page-110-2) always required** dThe attribute [EcucModuleConfigurationValues](#page-109-0).[definition](#page-110-2) shall al-

<span id="page-107-4"></span>**[TPS\_ECUC\_02152] [EcucModuleConfigurationValues](#page-109-0).[container](#page-110-3)** d An [Ecuc-](#page-109-0)[ModuleConfigurationValues](#page-109-0) without any [EcucContainerValue](#page-118-0) has no effect

A valid [EcucValueCollection](#page-107-0) needs to reference the System description (provided as an ecuExtract) [\[1\]](#page-13-0) that specifies the environment in which the configured ECU operates. Additionally it references all Software Module configurations (see section [2.4.2\)](#page-108-0) that are part of this ECU Configuration. It shall be noted that several [EcucVal-](#page-107-0)

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

**Tags:**

<span id="page-107-2"></span>ecuExtract System 0..1 ref Represents the extract of the System Configuration that is

**Table 2.45: EcucValueCollection**

108 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [\[RS\\_ECUC\\_00079\]](#page-246-16) **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Configuration Description.

relevant for the ECU configured with that ECU

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

on the Ecu configuration and should not occur **at code generation time**.c*()*

[ueCollection](#page-107-0)s are allowed in the context of one ecuExtract.

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

<span id="page-107-0"></span>*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

[ConfigurationValues](#page-109-0)

on the Ecu configuration and should not occur **at code generation time**.c*()*

**eration time**.c*()*

*()*

always be defined **at code generation time**.c*()*

ways be defined **at code generation time**.c*()*

*Class* **EcucValueCollection**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

<span id="page-107-1"></span>ecucValue [EcucModule](#page-109-0)

<span id="page-108-2"></span>**[TPS\_ECUC\_02141] Variable reference [EcucValueCollection](#page-107-0).[ecucValue](#page-107-1)** d The reference [EcucValueCollection](#page-107-0).[ecucValue](#page-107-1) is subject to variant handling. The existence can be evaluated using the variant handling mechanism.c*[\(RS\\_ECUC\\_-](#page-246-16)*

**[TPS\_ECUC\_03016] [EcucModuleConfigurationValues](#page-109-0) properties** d The [Ecuc-](#page-109-0)[ModuleConfigurationValues](#page-109-0) subsumes all configuration objects that belong to one managed Software Module, namely Application Software Components, BSW mod-

**[TPS\_ECUC\_02089] The content of [EcucModuleConfigurationValues](#page-109-0) is splitable among several XML-Files** d The [EcucModuleConfigurationValues](#page-109-0) aggregates the [EcucContainerValue](#page-118-0) with the role [container](#page-110-3) and the stereotype atpSplitable which allows the content of a [EcucModuleConfigurationVa-](#page-109-0)

<span id="page-108-1"></span>**[TPS\_ECUC\_02119] Variable existence of container on value side** d The aggregated [container](#page-110-3) is subject to variant handling. The existence can be evaluated using

**[TPS\_ECUC\_03017] [EcucModuleConfigurationValues](#page-109-0) reference to [BswIm](#page-289-0)[plementation](#page-289-0)** d If the [EcucModuleConfigurationValues](#page-109-0) holds the configuration values of a BSW module, a reference to the according [BswImplementation](#page-289-0)

The reference is established to the [BswImplementation](#page-289-0) because this is the most

**[TPS\_ECUC\_03035] Assignment of [EcucModuleConfigurationValues](#page-109-0) to an [EcucModuleDef](#page-31-1)** d The reference [definition](#page-110-2) assigns the [EcucModuleConfigu-](#page-109-0)

<span id="page-108-3"></span>**[TPS\_ECUC\_06066] Order of Container-, Parameter- and Reference-Values** d Container-, Parameter- and Reference-Values shall be ordered according to the [shortName](#page-305-0) of the parameter definition (which is the last chunk of DEFINITION-REF).c

<span id="page-108-4"></span>**[TPS\_ECUC\_06067]Sorting criteria for Containers on the Values side** d Containers on the Values side which have the same parameter definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-1). Containers without an [index](#page-109-1) are to be sorted after the containers with [index](#page-109-1). Secondary sorting criterion is

<span id="page-108-5"></span>**[TPS\_ECUC\_06068] Sorting criteria for References on the Values side** d References on the Values side which have the same definition shall be sorted according to

109 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[rationValues](#page-109-0) to the according [EcucModuleDef](#page-31-1) it is depending on.c*()*

ules, RTE and generic ECU Configuration artifacts (e.g. memory maps).c*()*

*[00079\)](#page-246-16)*

<span id="page-108-0"></span>**2.4.2 Module Configurations**

shall be provided.c*()*

*()*

[lues](#page-109-0) to be split among several XML-Files.c*()*

the variant handling mechanism.c*[\(RS\\_ECUC\\_00078\)](#page-246-17)*

detailed information available for the configuration.

the [shortName](#page-305-0) of the [EcucContainerValue](#page-118-0).c*()*

the following criteria: primary sorting criterion is the [index](#page-109-1). Values without an [in](#page-109-1)[dex](#page-109-1) are to be sorted after the values with [index](#page-109-1). Secondary sorting criterion is the

<span id="page-109-3"></span>**[TPS\_ECUC\_06069] Sorting criteria for Parameters on the Values side** d Parameters on the Values side which have the same definition shall be sorted according to the following criteria: primary sorting criterion is the [index](#page-109-1). Parameter values without an index shall be sorted based on parameter values: secondary sorting criterion is the

The [index](#page-109-1) is defined in the [EcucIndexableValue](#page-109-2) class. [EcucParameterValue](#page-123-0)

<span id="page-109-1"></span>index PositiveInteger 0..1 attr Used to support the specification of ordering of parameter

<span id="page-109-2"></span>**Table 2.46: EcucIndexableValue**

<span id="page-109-4"></span>**[TPS\_ECUC\_06072] Container-, Parameter-, and Reference-Values with [re](#page-47-5)[quiresIndex](#page-47-5) set to true** d Container-, Parameter-, and Reference-Values which have

**[TPS\_ECUC\_03031] [EcucModuleDef](#page-31-1) includes standardized and vendor-specific parameter definitions** d The [EcucModuleDef](#page-31-1), to which the [EcucModuleConfig](#page-109-0)[urationValues](#page-109-0) is associated to, is specified by the implementor of the according Software Module. Therefore the [EcucModuleDef](#page-31-1) includes standardized as well as

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

5

110 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess

the [requiresIndex](#page-47-5) set to true in their definition shall provide an [index](#page-109-1).c*()*

values.

**Tags:** xml.sequenceOffset=-5

and [EcucAbstractReferenceValue](#page-130-0) inherit from [EcucIndexableValue](#page-109-2).

reference value (Base + reference).c*()*

*Class EcucIndexableValue* (abstract)

vendor-specific parameter definitions.c*()*

*Class* **EcucModuleConfigurationValues**

<span id="page-109-0"></span>Infrastructure.

roles:

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Used to support the specification of ordering of parameter values.

*Subclasses [EcucAbstractReferenceValue](#page-130-0)*, [EcucContainerValue,](#page-118-0) *[EcucParameterValue](#page-123-0)*

parameter value.c*()*

*Base ARObject*

4

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

<span id="page-110-3"></span>container [EcucContainerValue](#page-118-0) \* aggr Aggregates all containers that belong to this module

<span id="page-110-2"></span>definition [EcucModuleDef](#page-31-1) 0..1 ref Reference to the definition of this EcucModule

<span id="page-110-1"></span>ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

configuration.

Point.shortLabel

**Tags:**

based on.

[BswImplementation](#page-289-0) 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

**Table 2.47: EcucModuleConfigurationValues**

Figure [2.26](#page-111-0) depicts the different associations between the [EcucModuleConfigu](#page-109-0)[rationValues](#page-109-0) and the Basic Software Module Description. The [BswIm](#page-289-0)[plementation](#page-289-0) may specify a vendor specific pre-configured configuration Value description ([preconfiguredConfiguration](#page-289-1)) that includes the configuration values already assigned by the implementor of the Software Module and a vendor specific recommended configuration Value description ([recommendedConfiguration](#page-289-2)) that

111 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-246-17) **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:** xml.sequenceOffset=-10

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

atp.Splitkey=container.shortName, container.variation

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

*Class* **EcucModuleConfigurationValues**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

implementation ConfigVariant

postBuildVariant

<span id="page-110-4"></span>Used

module Description *[Element](#page-301-0)*, *[Referrable](#page-304-0)*

<span id="page-110-0"></span>[EcucConfiguration](#page-51-1) [VariantEnum](#page-51-1)

can be used to initialize configuration editors.

*Attribute Type Mult. Kind Note*

ARElement AtpStructureElement UploadableDesignElement

EcucModuleConfigurationValues

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

ECU Configuration Parameter Definition ECU Configuration Parameter Values

ARElement AtpBlueprint AtpBlueprintable

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

<span id="page-111-0"></span>+ arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

+definition 0..1

+moduleDescription 0..1

**Figure 2.26: Dependencies of ModuleConfigurations**

**[TPS\_ECUC\_02103] Configuration variant of [EcucModuleConfigurationVal](#page-109-0)[ues](#page-109-0)** d The [implementationConfigVariant](#page-110-0) specifies which configuration variant has been chosen for this [EcucModuleConfigurationValues](#page-109-0). The choice is taken from the [supportedConfigVariant](#page-31-6) elements specified in the [EcucModuleDef](#page-31-1) associated to this [EcucModuleConfigurationValues](#page-109-0). The values [preconfig](#page-289-1)[uredConfiguration](#page-289-1) and [recommendedConfiguration](#page-289-2) are for documentation

The element [supportedConfigVariant](#page-31-6) is described in section [2.3.2](#page-31-0) and section

<span id="page-111-1"></span>**[TPS\_ECUC\_02147] Introducing new post build variants at post build configuration time** dIn order to indicate that post build variants are intended to be added at post build configuration time in a specific module implementation, [postBuildVari-](#page-110-4)

<span id="page-111-2"></span>**[constr\_3449] Impact of [postBuildVariantUsed](#page-110-4) value set to FALSE** dIf the value of the [EcucModuleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) is set to FALSE or if it is not defined, it is not possible to add a post-build variant at post-build

<span id="page-111-3"></span>**[constr\_3450] [postBuildVariantUsed](#page-110-4) value in case of post build [Variation-](#page-314-0)[Point](#page-314-0)s** dIf the configuration values of a BSW module contain at least one post build

112 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[antUsed](#page-110-4) of the [EcucModuleConfigurationValues](#page-109-0) shall be set to TRUE.c*()*

EcucDefinitionCollection

EcucModuleDef

0..1 +module 0..\*

purposes and cannot be used for code generation.c*()*

«atpUriDef»

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

+refinedModuleDef

[2.3.4.3.2.](#page-49-0)

configuration time.c*()*

ARElement

+ ecucDefEdition: RevisionLabelString [0..1]

+preconfiguredConfiguration 0..\*

+ postBuildVariantUsed: Boolean [0..1]

«atpVariation,atpSplitable» +ecucValue 0..\*

BswImplementation

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString [0..1]

EcucValueCollection

+ecuExtract 0..1

AUTOSAR CP R23-11

ARElement

Implementation

+recommendedConfiguration 0..\*

[VariationPoint](#page-314-0), the value of the [postBuildVariantUsed](#page-110-4) for the [EcucModule-](#page-109-0)

<span id="page-112-1"></span>**[constr\_3451] [EcucModuleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) value setting restriction in case [postBuildVariantSupport](#page-31-4) is set to TRUE** dIf [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to TRUE, then [EcucModule-](#page-109-0)[ConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) can be either TRUE or FALSE.c

<span id="page-112-2"></span>**[constr\_3452] [EcucModuleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) value setting restriction in case [postBuildVariantSupport](#page-31-4) is set to FALSE** dIf [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to FALSE, then [EcucMod-](#page-109-0)

To illustrate the structure of an ECU Configuration Value description example [2.28](#page-112-0) depicts the top-level structure of an ECU Configuration Value description XML file that conforms to the ECU Configuration Definition XML file that was presented in example [2.6.](#page-34-1) Please note that it is allowed to have an arbitrary number of packages before a

The only [supportedConfigVariant](#page-31-6) of example [2.6](#page-34-1) is taken for the [implementa-](#page-110-0)

[uleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) shall be FALSE.c*()*

module package definition (e.g. /AUTOSAR/Ecuc\_VendorX/CanIf/...).

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/some\_package/some\_path/

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</IMPLEMENTATION-**

some\_path/theUsed\_Rte\_BSWModuleImplementation**</MODULE-DESCRIPTION-**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/

113 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CONFIGURATION-VALUES"**>**/ECUC1/theRteConfig**</ECUC-MODULE-**

[ConfigurationValues](#page-109-0) shall be set to TRUE.c*()*

<span id="page-112-0"></span>[tionConfigVariant](#page-110-0) element.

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

**</ECUC-VALUE-COLLECTION>**

**DEFINITION-REF>**

**CONFIG-VARIANT>**

**<ECUC-CONTAINER-VALUE>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**Example 2.28 <AR-PACKAGE>**

**<ELEMENTS>**

*()*

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

In the document *Generic Structure Template* [\[4\]](#page-13-3) it is specified that the elements of an aggregation are allowed to be split over several XML files if the relationship is marked

The stereotype atpSplitable has been introduced to support the delivery of *one* module's [EcucModuleConfigurationValues](#page-109-0) in *several* XML files, see also

Each splitable property (attribute, aggregation, reference) need to be uniquely identifiable. This happens usually by [shortName](#page-305-0). The DEFINITION-REF can also be used. For example, the [EcucParameterValue](#page-123-0)s of an [EcucContainerValue](#page-118-0) are allowed to be split over several XML files. Each [EcucParameterValue](#page-123-0) is uniquely identifiable via the reference to the [EcucParameterDef](#page-56-0). More details can be found in the

In Example [2.29](#page-114-0) a simple definition of a module's configuration parameters is shown. It just consists of one container which has two parameters, one parameter defined to be PRE-COMPILE time configurable and the other parameter is POST-BUILD time configurable with respect to both their value and multiplicity. The values and the multiplicities for these parameters are defined in different process steps and therefore two XML files

In example [2.30](#page-115-0) the value for the PRE-COMPILE time parameter ComSignalLength is specified, while in example [2.31](#page-115-1) the POST-BUILD parameter's ComSignalInit-

The XML structure in both EcucModuleConfigurationValues XML files is equivalent with respect to the packages and containers. In both XML files a container with the name theSignal is defined. It is up to the configuration tool to *merge* the content of these two files into one model. Also is the number of possible XML files not limited, so it would be possible (although probably not reasonable) to put each parameter value into

114 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Autosar Methodology [\[2\]](#page-13-1) chapter 2.7.8.3 and 2.7.8.4 for use-cases.

**<SUB-CONTAINERS> <!-- ... --> </SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-113-0"></span>**2.4.2.1 Splitable ModuleConfiguration**

with the stereotype atpSplitable.

Generic Structure Template [\[4\]](#page-13-3).

can be used to describe both values.

Value value is given.

one XML file.

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-114-0"></span>**Example 2.29**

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

115 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-POST-BUILD**</SUPPORTED-CONFIG-VARIANT>**

**</PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

<span id="page-115-0"></span>**Example 2.30**

**REF>**

**VARIANT>**

**<CONTAINERS>**

**</CONTAINERS>**

<span id="page-115-1"></span>**Example 2.31**

**REF>**

**VARIANT>**

**<CONTAINERS>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

**<SHORT-NAME>**theComConfig**</SHORT-NAME>**

**<SHORT-NAME>**theSignal**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**2**</VALUE>**

EcucDefs/Com/ComSignal**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-POST-BUILD**</IMPLEMENTATION-CONFIG-**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/some\_path /theUsed\_Com\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Com/ComSignal/ComSignalLength**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-POST-BUILD**</IMPLEMENTATION-CONFIG-**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/some\_path /theUsed\_Com\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Com/ComSignal/ComSignalInitValue**</DEFINITION-REF>**

116 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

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

Identifiable EcucContainerValue

«atpVariation,atpSplitable» +subContainer 0..\*

EcucParameterValue + isAutoValue: Boolean [0..1]

+parameterValue 0..\*

«atpVariation,atpSplitable»

EcucIndexableValue + index: PositiveInteger [0..1]

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-116-0"></span>**2.4.3 Parameter Container Description**

as well as a [EcucParameterValue](#page-123-0) and a ParameterType.

EcucContainerDef

+ origin: String [0..1]

EcucChoiceContainerDef

**time**.c*()*

**time**.c*()*

*()*

+ postBuildVariantMultiplicity: Boolean [0..1] + requiresIndex: Boolean [0..1]

> «atpSplitable» +choice 0..\*

> > <span id="page-116-1"></span>EcucCommonAttributes

«atpSplitable» +parameter 0..\*

> +definition 0..1

**Figure 2.27: Parameter container Value description**

<span id="page-116-2"></span>**[constr\_3592] [EcucContainerValue](#page-118-0).[definition](#page-118-1) always required** dThe attribute [EcucContainerValue](#page-118-0).[definition](#page-118-1) shall always be defined **at code generation**

<span id="page-116-3"></span>**[constr\_3593] [EcucParameterValue](#page-123-0).[definition](#page-124-0) always required** dThe attribute [EcucParameterValue](#page-123-0).[definition](#page-124-0) shall always be defined **at code generation**

**[TPS\_ECUC\_03012] [EcucContainerValue](#page-118-0) defines a namespace for all included containers, parameters and references** d The [EcucContainerValue](#page-118-0) inherits from [Identifiable](#page-295-0) defining a namespace for all [EcucContainerValue](#page-118-0), [EcucParame](#page-123-0)[terValue](#page-123-0) and [EcucReferenceValue](#page-131-0) that belong to that [EcucContainerValue](#page-118-0).c

117 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucParamConfContainerDef

EcucDefinitionElement

«atpSplitable» +subContainer 0..\*

EcucParameterDef + symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

Symmetrically to the parameter container definition (see section [2.3.3\)](#page-34-0) the parameter container description is specified to group other containers, parameter values and references. Figure [2.27](#page-116-1) depicts the general structure of the configuration container Value description and its association to the configuration definition. The dependencies reflect the direct relationship between a [EcucContainerValue](#page-118-0) and a [EcucContainerDef](#page-35-0)

ECU Configuration Parameter Definition ECU Configuration Parameter Values

+definition 0..1

**</CONTAINERS>**

<span id="page-117-2"></span>**[TPS\_ECUC\_08043] The number of [EcucContainerValue](#page-118-0) instances in postbuild time updated ECU configurations** dECU configuration tools shall check that the number of [EcucContainerValue](#page-118-0) instances of [EcucContainerDef](#page-35-0)s with [Pre-](#page-51-3)[Compile](#page-51-3) or [Link](#page-51-4) [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) in the [Variant-](#page-52-2)[PostBuild](#page-52-2) [multiplicityConfigClass](#page-35-2).[configVariant](#page-50-1) within identical [Ecuc-](#page-118-0)[ContainerValue](#page-118-0)s or [EcucModuleConfigurationValues](#page-109-0)s (the qualified [short-](#page-305-0)[Name](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0)

<span id="page-117-3"></span>**[TPS\_ECUC\_08044] The number of [EcucContainerValue](#page-118-0) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucContainerValue](#page-118-0) instances of [EcucContainerDef](#page-35-0)s with [postBuildVari](#page-36-0)[antMultiplicity](#page-36-0) set to false within identical [EcucContainerValue](#page-118-0)s or [Ecuc-](#page-109-0)[ModuleConfigurationValues](#page-109-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0) is the same) is the same in

**[TPS\_ECUC\_03019] [EcucContainerValue](#page-118-0) [definition](#page-118-1) reference** d The reference [definition](#page-118-1) assigns the [EcucContainerValue](#page-118-0) to the according [EcucCon-](#page-35-0)

If the configuration Value description would be provided without an according configuration definition an editor could not reconstruct what kind of [EcucContainerDef](#page-35-0) a

<span id="page-117-1"></span>**[TPS\_ECUC\_03011] [EcucContainerDef](#page-35-0)s with [lowerMultiplicity](#page-44-1)** < **1 and the effect on the corresponding [EcucContainerValue](#page-118-0)s** d If a [EcucContainerDef](#page-35-0) has specified a [lowerMultiplicity](#page-44-1) < 1 the corresponding [EcucContainerValue](#page-118-0) may be omitted in the ECU Configuration Value description because of being treated

118 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

is the same) is the same in ECU configurations updated at post-build time.c*()*

all variation points bound at post-build time.c*()*

[tainerDef](#page-35-0)[21](#page-117-0) it is depending on.c*()*

as optional.c*[\(RS\\_ECUC\\_00055\)](#page-246-6)*

[EcucContainerValue](#page-118-0) is based upon.

<span id="page-117-0"></span><sup>21</sup>including all [EcucContainerDef](#page-35-0)'s decendants

*Class* **EcucContainerValue**

<span id="page-118-4"></span>referenceValue [EcucAbstractReference](#page-130-0) [Value](#page-130-0)

mechanism.c*[\(RS\\_ECUC\\_00078\)](#page-246-17)*

handling mechanism.c*[\(RS\\_ECUC\\_00079\)](#page-246-16)*

handling mechanism.c*[\(RS\\_ECUC\\_00079\)](#page-246-16)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base ARObject*, *[EcucIndexableValue](#page-109-2)*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0) Aggregated by* [EcucContainerValue.](#page-118-0)[subContainer,](#page-118-2) [EcucModuleConfigurationValues.](#page-109-0)[container](#page-110-3)

<span id="page-118-1"></span>definition [EcucContainerDef](#page-35-0) 0..1 ref Reference to the definition of this Container in the ECU

<span id="page-118-3"></span>parameterValue [EcucParameterValue](#page-123-0) \* aggr Aggregates all ECU Configuration Values within this

<span id="page-118-2"></span>subContainer [EcucContainerValue](#page-118-0) \* aggr Aggregates all sub-containers within this container.

**Table 2.48: EcucContainerValue**

<span id="page-118-5"></span>**[TPS\_ECUC\_02120] Variable [subContainer](#page-118-2)s** d The aggregated [subContainer](#page-118-2) is subject to variant handling. The existence can be evaluated using the variant handling

<span id="page-118-6"></span>**[TPS\_ECUC\_02121] Variable [parameterValue](#page-118-3)s** d The aggregated [parameter-](#page-118-3)[Value](#page-118-3) is subject to variant handling. The existence can be evaluated using the variant

<span id="page-118-7"></span>**[TPS\_ECUC\_02122] Variable [referenceValue](#page-118-4)s** d The aggregated [reference-](#page-118-4)[Value](#page-118-4) is subject to variant handling. The existence can be evaluated using the variant

In example [2.32](#page-119-0) a snippet of an ECU Configuration Value description XML file is shown that conforms to the ECU Configuration Parameter Definition described in example [2.7.](#page-39-1) The container RteGeneration is specified to have an [upperMultiplicity](#page-45-0) of 1, so there can only be one [EcucContainerValue](#page-118-0) representation. The container

119 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Container.

Point.shortLabel

Point.shortLabel

**Tags:**

**Tags:**

**Tags:**

<span id="page-118-0"></span>Configuration Parameter Definition. **Tags:** xml.sequenceOffset=-10

atpVariation: [\[RS\\_ECUC\\_00079\]](#page-246-16) **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

atpVariation: [\[RS\\_ECUC\\_00078\]](#page-246-17) **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subContainer.shortName, sub Container.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container. atpVariation: [\[RS\\_ECUC\\_00079\]](#page-246-16) **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=parameterValue, parameterValue.variation

atp.Splitkey=referenceValue, referenceValue.variation

SwComponentInstance has an [upperMultiplicity](#page-45-0) of \*, so there can be several

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Rte**</DEFINITION-**

**<IMPLEMENTATION-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</IMPLEMENTATION-CONFIG**

**<MODULE-DESCRIPTION-REF DEST=**"BSW-IMPLEMENTATION"**>**/some\_package/some\_path /theUsed\_Rte\_BSWModuleImplementation**</MODULE-DESCRIPTION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Rte/RteSwComponentInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Rte/RteSwComponentInstance**</DEFINITION-REF>**

120 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucDefs/Rte/RteGeneration**</DEFINITION-REF>**

<span id="page-119-0"></span>representations of this [EcucContainerValue](#page-118-0).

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

**Example 2.32**

**REF>**

**<CONTAINERS>**

**-VARIANT>**

**[TPS\_ECUC\_03020] [EcucChoiceContainerDef](#page-40-0) on the value side** d In the ECU Configuration Parameter Definition the container choices are specified as part of the [EcucChoiceContainerDef](#page-40-0). On the Value side a [EcucChoiceContainerDef](#page-40-0) is treated as a usual container, though it depends on the [upperMultiplicity](#page-45-0) of the [EcucChoiceContainerDef](#page-40-0) how often the choice can be taken. Which choice has been taken is defined by the <DEFINITION-REF> of the <SUB-CONTAINER>.c*()*

Example [2.33](#page-120-1) depicts the notation of a filled out [EcucChoiceContainerDef](#page-40-0) as de-

For the myGwSource001 only one choice is possible, in this case the ComGwSignal

For the second part (ComGwDestination) three choices have been taken, myGwDestination021 has chosen ComGwSignal, then myGwDestination022 has chosen ComGwDestinationDescription and then myGwDestination023 has cho-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Com**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComConfig/ComGwMapping**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination**</**

121 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<SHORT-NAME>**myGwSource001\_1**</SHORT-NAME>**

ComGwSignal**</DEFINITION-REF>**

**<SHORT-NAME>**myGwDestination021**</SHORT-NAME>**

EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComConfig/ComGwMapping/ComGwSource/

<span id="page-120-0"></span>**2.4.3.1 Choice Containers**

scribed in example [2.8.](#page-41-0)

<span id="page-120-1"></span>sen another ComGwSignal again.

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**REF> <SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**myChoiceExample**</SHORT-NAME>**

**<SHORT-NAME>**ComGwMapping001**</SHORT-NAME>**

**<SHORT-NAME>**myGwSource001**</SHORT-NAME>**

has been selected.

**Example 2.33**

**REF> <CONTAINERS>**

**<SHORT-NAME>**myGwDestination021a**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination**</**

ComGwDestinationDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination**</**

**<SHORT-NAME>**myGwDestination023a**</SHORT-NAME>**

122 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<SHORT-NAME>**myGwDestination022a**</SHORT-NAME>**

ComGwSignal**</DEFINITION-REF>**

**<SHORT-NAME>**myGwDestination022**</SHORT-NAME>**

**<SHORT-NAME>**myGwDestination023**</SHORT-NAME>**

ComGwSignal**</DEFINITION-REF>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<!--...-->**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

**</ECUC-CONTAINER-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Com/ComConfig/ComGwMapping/ComGwDestination/

In the ECU Configuration Parameter Definition exist individual elements for the different types of parameters (e.g. Boolean, Integer, String, see section [2.3.5\)](#page-54-0). On the ECU Configuration Value description side this distinction is no longer needed, because every parameter value element references the corresponding definition element and

However there is a different distinction for the parameter values based on the variant handling implementation (see section [2.3.4.1\)](#page-43-0) and the documentation support (see

**[TPS\_ECUC\_03006] [EcucParameterValue](#page-123-0) is the base class for all parameter values** dAll metamodel classes specifying parameter values are derived from [Ecuc-](#page-123-0)

> EcucParameterValue + isAutoValue: Boolean [0..1]

**Figure 2.28: Parameter description**

<span id="page-122-2"></span>**[constr\_3594] [EcucNumericalParamValue](#page-127-1).[value](#page-127-4) always required** dThe attribute [EcucNumericalParamValue](#page-127-1).[value](#page-127-4) shall always be defined **at code generation**

<span id="page-122-3"></span>**[constr\_3595] [EcucTextualParamValue](#page-126-3).[value](#page-126-4) always required** dThe attribute [EcucTextualParamValue](#page-126-3).[value](#page-126-4) shall always be defined **at code generation**

<span id="page-122-4"></span>**[constr\_3596] [EcucAddInfoParamValue](#page-128-3).[value](#page-128-4) always required** dThe attribute [EcucAddInfoParamValue](#page-128-3).[value](#page-128-4) shall always be defined **at code generation**

<span id="page-122-1"></span>**[TPS\_ECUC\_03007] Attribute value stores the configuration value in XML-based description** dAll inheriting metamodel classes representing an ECU Configuration

123 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucTextualParamValue + value: VerbatimString [0..1]

0..\*

«atpVariation,atpSplitable»

+parameterValue

ECU Configuration Parameter Definition ECU Configuration Parameter Values

EcucIndexableValue + index: PositiveInteger [0..1]

EcucNumericalParamValue «atpVariation» + value: Numerical [0..1]

<span id="page-122-0"></span>**2.4.4 Parameter Values**

therefore has its type bound.

section [2.3.5.9\)](#page-67-0).

[ParameterValue](#page-123-0).c*()*

EcucCommonAttributes

+definition 0..1

EcucParameterDef + symbolicNameValue: Boolean [0..1] + withAuto: Boolean [0..1]

**time**.c*()*

**time**.c*()*

**time**.c*()*

AUTOSAR CP R23-11

Identifiable

«atpVariation,atpSplitable»

EcucContainerValue

+subContainer 0..\*

EcucAddInfoParamValue

«atpMixed» DocumentationBlock

+value 0..1

Value specify an attribute value that stores the configuration value in XML-based

**[TPS\_ECUC\_03038] Assignment of an [EcucParameterValue](#page-123-0) to the corresponding [EcucParameterDef](#page-56-0)** dThe reference [definition](#page-124-0) assigns the [EcucParame](#page-123-0)[terValue](#page-123-0)[22](#page-123-1) to the according [EcucParameterDef](#page-56-0) it is providing the value for.c*()*

**[TPS\_ECUC\_03009] A defaultValue that is specified in the ECU Configuration Parameter Definition may be used as the initial value in the ECU Configuration Value description** dIf a defaultValue is specified in the ECU Configuration Parameter Definition that given value can be used as the initial value of the according [EcucParameterValue](#page-123-0) for the ECU Configuration Value description as explained by

<span id="page-123-4"></span>**[TPS\_ECUC\_08054] Semantic of an optional parameter that is not present in the ECU Configuration Value description** dThe semantic of an optional parameter that is not present in the ECU Configuration Value description is that there is no parameter

<span id="page-123-3"></span>**[TPS\_ECUC\_03034] Each parameter in an ECU Configuration Value description shall have a value** dIn a well-formed and completed ECU Configuration Value description each provided parameter needs to have a value specified even if it is just

For further rules how a value can be provided if no defaultValue is specified in the

<span id="page-123-2"></span>**[TPS\_ECUC\_03010] Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description** dIf an ECU Configuration Parameter has specified a [lowerMultiplicity](#page-44-1) < 1 an ECU Configuration Value may be left out in the ECU Configuration Value description

annotation Annotation \* aggr Possibility to provide additional notes while defining the

5

124 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-123-0"></span>ECU Configuration Parameter Values. These are not intended as documentation but are mere design notes.

**Tags:** xml.sequenceOffset=10

value available, even if the ECU Parameter Definition provides a default value.c*()*

copied from the defaultValue of the ECU Configuration Definition.c*()*

ECU Configuration Definition see section [4.2.](#page-241-0)

*Class EcucParameterValue* (abstract)

*Base ARObject*, *[EcucIndexableValue](#page-109-2)*

<span id="page-123-1"></span><sup>22</sup>and all its sub-classes

*Aggregated by* [EcucContainerValue.](#page-118-0)[parameterValue](#page-118-3)

because of being treated as optional.c*[\(RS\\_ECUC\\_00055\)](#page-246-6)*

*Subclasses* [EcucAddInfoParamValue,](#page-128-3) [EcucNumericalParamValue,](#page-127-1) [EcucTextualParamValue](#page-126-3)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

*Attribute Type Mult. Kind Note*

description.c*()*

[\[TPS\\_ECUC\\_01019\]](#page-242-0).c*()*

subclasses in the ECU Configuration Parameter

isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If isAutoValue is not present the default is "false".

**Tags:** xml.sequenceOffset=-10

**Tags:** xml.sequenceOffset=20

4

<span id="page-124-0"></span>definition [EcucParameterDef](#page-56-0) 0..1 ref Reference to the definition of this EcucParameterValue

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

**Table 2.49: EcucParameterValue**

<span id="page-124-1"></span>**[TPS\_ECUC\_08045] The value of [EcucParameterValue](#page-123-0) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the value of [EcucParameterValue](#page-123-0) instances of [EcucParameterDef](#page-56-0)s with [PreCompile](#page-51-3) or [Link](#page-51-4) [valueConfigClass](#page-48-0).[configClass](#page-50-0) in the [VariantPostBuild](#page-52-2) [valueCon](#page-48-0)[figClass](#page-48-0).[configVariant](#page-50-1) within identical [EcucContainerValue](#page-118-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigura](#page-109-0)[tionValues](#page-109-0) is the same) is the same in ECU configurations updated at post-build

<span id="page-124-2"></span>**[TPS\_ECUC\_08046] The value of [EcucParameterValue](#page-123-0) instances in different post-build variants** dECU configuration tools shall check that the value of [Ecuc-](#page-123-0)[ParameterValue](#page-123-0) instances of [EcucParameterDef](#page-56-0)s with [postBuildVariant-](#page-47-2)[Value](#page-47-2) set to false within identical [EcucContainerValue](#page-118-0)s (the qualified [short-](#page-305-0)[Name](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0)

<span id="page-124-3"></span>**[TPS\_ECUC\_08047] The number of [EcucParameterValue](#page-123-0) instances in postbuild time updated ECU configurations** dECU configuration tools shall check that the number of [EcucParameterValue](#page-123-0) instances of [EcucParameterDef](#page-56-0)s with [Pre-](#page-51-3)[Compile](#page-51-3) or [Link](#page-51-4) [multiplicityConfigClass](#page-47-3).[configClass](#page-50-0) in the [Variant-](#page-52-2)[PostBuild](#page-52-2) [multiplicityConfigClass](#page-47-3).[configVariant](#page-50-1) within identical [Ecuc-](#page-118-0)[ContainerValue](#page-118-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0) is the same) is the same in ECU configu-

<span id="page-124-4"></span>**[TPS\_ECUC\_08048] The number of [EcucParameterValue](#page-123-0) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucParameterValue](#page-123-0) instances of [EcucParameterDef](#page-56-0)s with [postBuildVari](#page-47-0)[antMultiplicity](#page-47-0) set to false within identical [EcucParameterValue](#page-123-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigura](#page-109-0)[tionValues](#page-109-0) is the same) is the same in all variation points bound at post-build time.c

125 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

is the same) is the same in all variation points bound at post-build time.c*()*

Definition.

values.

*Class EcucParameterValue* (abstract)

rations updated at post-build time.c*()*

time.c*()*

*()*

<span id="page-125-1"></span>**[TPS\_ECUC\_08002] Introduction of new [EcucParamConfContainerDef](#page-38-0) instances in updated post-build configuration** dIf a new [EcucParamConfCon](#page-38-0)[tainerDef](#page-38-0) instance is introduced according to the [\[TPS\\_ECUC\\_08000\]](#page-36-1) in an updated post-build configuration, each [EcucParameterValue](#page-123-0) and [EcucReference-](#page-131-0)[Value](#page-131-0) within that [EcucParamConfContainerDef](#page-38-0) instance and its aggregated [EcucParamConfContainerDef](#page-38-0)s instanced in the role [subContainer](#page-38-3) may be assigned a new value and have arbitrary number of instances (if [upperMultiplicity](#page-45-0) is greater than [lowerMultiplicity](#page-44-1)) regardless of its [valueConfigClass](#page-48-0) and [multiplicityConfigClass](#page-47-3) ([PreCompile](#page-51-3), [Link](#page-51-4) or [PostBuild](#page-51-5)), respectively.c*()*

Example: HandleId value of an existing ComIPdu shall not be changed at post-build time as it is link-time configurable. However if a new ComIPdu instance is introduced at post-build time, it shall receive a new HandleId value. This basically means that [val](#page-48-0)[ueConfigClass](#page-48-0) and [multiplicityConfigClass](#page-47-3) are applicable only to parameters and references in container instances which already exist in the initial configuration

<span id="page-125-3"></span>**[constr\_5502] Introduction of new [EcucParameterValue](#page-123-0)s of type [EcucFunc](#page-64-1)[tionNameDef](#page-64-1) at post-build time** dIn case a new [EcucParameterValue](#page-123-0)s of type [EcucFunctionNameDef](#page-64-1) (see [\[TPS\\_ECUC\\_02033\]](#page-64-5)) is introduced at post-build time, it's value shall be one of the existing function names (e.g. callouts). This means that it

For the storage of values of parameters which do not have a numerical representation

<span id="page-125-2"></span>**[TPS\_ECUC\_02126] Values for parameter types stored in the element [EcucTex-](#page-126-3)**

The actual value is stored in the element [value](#page-126-4) as [VerbatimString](#page-315-0) and shall conform to the definition of the ECU Configuration Parameter Definition which is referenced in the [definition](#page-124-0) element. The restrictions on the textual representation specified in section [2.3.5.4,](#page-62-0) section [2.3.5.5,](#page-63-0) section [2.3.5.6](#page-64-0) and section [2.3.5.7](#page-65-0) are applicable to

In case the value of the [EcucTextualParamValue](#page-126-3) shall be affected by the variant handling, the existence of the individual alternative [EcucTextualParamValue](#page-126-3) elements shall be made variant. The value element itself can not be affected by variant

126 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

is not allowed to introduce new functions at post-build time.c*()*

the element [EcucTextualParamValue](#page-126-3) shall be used.

• [EcucAbstractStringParamDef](#page-62-1) and its sub-classes

shall be stored in the element [EcucTextualParamValue](#page-126-3).c*()*

**[tualParamValue](#page-126-3)** d Values for parameter types

• [EcucEnumerationParamDef](#page-65-1)

the corresponding value specifications.

handling.

before the post-build updates.

<span id="page-125-0"></span>**2.4.4.1 Textual Parameter Value**

<span id="page-126-3"></span>*Class* **EcucTextualParamValue**

<span id="page-126-0"></span>[SymbolDef](#page-64-2) for example [2.14.](#page-64-3)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-126-1"></span>[NameDef](#page-64-1) for example [2.15.](#page-64-4)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-126-2"></span>[tionParamDef](#page-65-1) for example [2.16.](#page-67-2)

**<VALUE>**CompatibilityMode**</VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**Example 2.34**

**Example 2.35**

**Example 2.36**

*Aggregated by* [EcucContainerValue.](#page-118-0)[parameterValue](#page-118-3)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base ARObject*, *[EcucIndexableValue](#page-109-2)*, *[EcucParameterValue](#page-123-0)*

*Attribute Type Mult. Kind Note*

**2.4.4.1.1 Examples of EcucTextualParamValue**

**<VALUE>**MyPimInitValuesLightMaster**</VALUE>**

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

RteGeneration/RteGenerationMode**</DEFINITION-REF>**

<span id="page-126-4"></span>value [VerbatimString](#page-315-0) 0..1 attr Value of the parameter, not subject to variant handling. **Table 2.50: EcucTextualParamValue**

Example [2.34](#page-126-0) depicts the configuration description of definition type [EcucLinker-](#page-64-2)

**<DEFINITION-REF DEST=**"ECUC-LINKER-SYMBOL-DEF"**>**/AUTOSAR/EcucDefs/Rte/ Resource/Pim/RtePimInitializationSymbol**</DEFINITION-REF>**

Example [2.35](#page-126-1) depicts the configuration description of definition type [EcucFunction-](#page-64-1)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

Example [2.36](#page-126-2) depicts the configuration description of definition type [EcucEnumera-](#page-65-1)

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

127 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-127-0"></span>**2.4.4.2 Numerical Parameter Value**

*Class* **EcucNumericalParamValue**

*Aggregated by* [EcucContainerValue.](#page-118-0)[parameterValue](#page-118-3)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base ARObject*, *[EcucIndexableValue](#page-109-2)*, *[EcucParameterValue](#page-123-0)*

*Attribute Type Mult. Kind Note*

**2.4.4.2.1 Examples of EcucNumericalParamValue**

**<VALUE>**Eep\_VendorXY\_JobEndNotification**</VALUE>**

[2.3.4.1\)](#page-43-0).

*[ECUC\\_00080\)](#page-246-18)*

**Example 2.37**

**Example 2.38**

<span id="page-127-2"></span>[ParamDef](#page-57-1) for example [2.11.](#page-58-1)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

<span id="page-127-3"></span>[gerParamDef](#page-59-1) for example [2.12.](#page-59-5)

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

If the value of a configuration parameter shall be provided as subject to variant handling the element [EcucNumericalParamValue](#page-127-1) shall be used. The [value](#page-127-4) element of [EcucNumericalParamValue](#page-127-1) is defined as <<atpVariation>> (see section

<span id="page-127-4"></span>value Numerical 0..1 attr Value which is subject to variant handling.

**Table 2.51: EcucNumericalParamValue**

<span id="page-127-5"></span>**[TPS\_ECUC\_02142] Variable value of [EcucNumericalParamValue](#page-127-1).[value](#page-127-4)** d The value of [EcucNumericalParamValue](#page-127-1).[value](#page-127-4) is subject to variant handling.c*[\(RS\\_-](#page-246-18)*

Example [2.37](#page-127-2) depicts the configuration description of definition type [EcucBoolean-](#page-57-1)

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Example [2.38](#page-127-3) depicts the configuration description of definition type [EcucInte-](#page-59-1)

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/EcucDefs/Eep/ EepInitConfiguration/EepJobEndNotification**</DEFINITION-REF>**

128 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

RteGeneration/RteDevErrorDetect**</DEFINITION-REF>**

<span id="page-127-1"></span>atpVariation: [\[RS\\_ECUC\\_00080\]](#page-246-18) **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

Example [2.39](#page-128-1) depicts the configuration description of definition type [EcucFloat-](#page-60-0)

The only type-specific distinction for the values is the ECU Configuration Parameter

<span id="page-128-5"></span>**[TPS\_ECUC\_02123] The value of the parameter type [EcucAddInfoParamDef](#page-67-1)** d The value of the parameter type [EcucAddInfoParamDef](#page-67-1) shall be provided in the element [EcucAddInfoParamValue](#page-128-3). This allows the usage of formated text (see

<span id="page-128-3"></span>**Table 2.52: EcucAddInfoParamValue**

Example [2.40](#page-128-2) depicts the configuration description of definition type [EcucAddIn-](#page-67-1)

**<DEFINITION-REF DEST=**"ECUC-ADD-INFO-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Dcm/

129 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-FLOAT-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/ RunnableEntityMapping/SchedulingPeriod**</DEFINITION-REF>**

<span id="page-128-1"></span>[ParamDef](#page-60-0) for example [2.13.](#page-62-2)

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

<span id="page-128-0"></span>**2.4.4.3 AddInfo Parameter Value**

*Class* **EcucAddInfoParamValue**

<span id="page-128-2"></span>[foParamDef](#page-67-1) for example [2.17.](#page-67-3)

**<ECUC-ADD-INFO-PARAM-VALUE>**

**</ECUC-ADD-INFO-PARAM-VALUE>**

**Example 2.40**

**<VALUE> <P>**

**</P> </VALUE>**

*Aggregated by* [EcucContainerValue.](#page-118-0)[parameterValue](#page-118-3)

Type [EcucAddInfoParamDef](#page-67-1) (see section [2.3.5.9\)](#page-67-0).

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* This parameter corresponds to EcucAddInfoParamDef. *Base ARObject*, *[EcucIndexableValue](#page-109-2)*, *[EcucParameterValue](#page-123-0)*

*Attribute Type Mult. Kind Note*

DcmConfigSet/Dtc**</DEFINITION-REF>**

**<L-1 L=**"EN"**>**Description of the Dtc 0815.**</L-1>**

AUTOSAR Generic Structure Template [\[4\]](#page-13-3) for further information).c*()*

<span id="page-128-4"></span>value DocumentationBlock 0..1 aggr Holds the content of the formated text.

**<VALUE>**74.8**</VALUE>**

**Example 2.39**

EcucReferenceValue

«atpVariation,atpSplitable» +subContainer 0..\*

0..\*

+referenceValue

«atpVariation,atpSplitable»

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

<span id="page-129-0"></span>**2.4.5 References in the ECU Configuration Metamodel**

+definition 0..1

EcucInstanceReferenceDef + destinationContext: String [0..1] + destinationType: String [0..1]

EcucForeignReferenceDef + destinationType: String [0..1]

EcucAbstractExternalReferenceDef

EcucCommonAttributes EcucAbstractReferenceDef + withAuto: Boolean [0..1]

EcucChoiceReferenceDef

fined **at code generation time**.c*()*

the ECU Configuration Value description.c*()*

**generation time**.c*()*

EcucAbstractInternalReferenceDef + requiresSymbolicNameValue: Boolean [0..1]

EcucUriReferenceDef

EcucReferenceDef

elements.

Figure [2.29](#page-129-1) depicts the ECU Configuration Metamodel to reference other description

ECU Configuration Parameter Definition ECU Configuration Parameter Values

<span id="page-129-1"></span>**Figure 2.29: Parameter references**

<span id="page-129-2"></span>**[constr\_3597] [EcucAbstractReferenceValue](#page-130-0).[definition](#page-130-1) always required** dThe attribute [EcucAbstractReferenceValue](#page-130-0).[definition](#page-130-1) shall always be de-

<span id="page-129-3"></span>**[constr\_3598] [EcucInstanceReferenceValue](#page-133-1).[value](#page-133-2) always required** dThe attribute [EcucInstanceReferenceValue](#page-133-1).[value](#page-133-2) shall always be defined **at code**

<span id="page-129-4"></span>**[constr\_3599] [EcucReferenceValue](#page-131-0).[value](#page-131-1) always required** dThe attribute [Ecu](#page-131-0)[cReferenceValue](#page-131-0).[value](#page-131-1) shall always be defined **at code generation time**.c*()*

**[TPS\_ECUC\_03032] Generalization of all reference types** d The metamodel class [EcucAbstractReferenceValue](#page-130-0) acts as the generalization of all reference types in

130 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucIndexableValue EcucContainerValue

AUTOSAR CP R23-11

EcucIndexableValue EcucAbstractReferenceValue + isAutoValue: Boolean [0..1]

AtpFeature

«instanceRef» +value 0..1

EcucInstanceReferenceValue

<span id="page-130-0"></span>model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

Value subclasses in the ECU Configuration Parameter

If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which

If isAutoValue is not present the default is "false".

are mere design notes.

reference these values.

Definition.

0..1 ref Reference to the definition of this EcucAbstractReference

**Tags:** xml.sequenceOffset=-10

isAutoValue can be set to "true".

**[TPS\_ECUC\_03039] [EcucAbstractReferenceValue](#page-130-0) [definition](#page-130-1) reference** d The reference [definition](#page-130-1) assigns the [EcucAbstractReferenceValue](#page-130-0)[23](#page-130-2) to the

<span id="page-130-3"></span>**[TPS\_ECUC\_03030] [EcucAbstractReferenceDef](#page-70-1)s with [lowerMultiplicity](#page-44-1)** < **1 and the effect on the corresponding [EcucAbstractReferenceValue](#page-130-0)s** d If a [EcucAbstractReferenceDef](#page-70-1) has specified a [lowerMultiplicity](#page-44-1) < 1 an according [EcucAbstractReferenceValue](#page-130-0) may be omitted in the ECU Configuration

Value description because of being treated as optional.c*[\(RS\\_ECUC\\_00055\)](#page-246-6)*

*Note* Abstract class to be used as common parent for all reference values in the ECU Configuration

annotation Annotation \* aggr Possibility to provide additional notes while defining a

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

**Table 2.53: EcucAbstractReferenceValue**

<span id="page-130-4"></span>**[TPS\_ECUC\_03027] [EcucReferenceValue](#page-131-0) provides the mechanism to reference model elements that are [Referrable](#page-304-0)** d The metamodel class [EcucRefer](#page-131-0)[enceValue](#page-131-0) provides the mechanism to reference to any model element of type [Re-](#page-304-0)

<span id="page-130-5"></span>**[TPS\_ECUC\_03028] [EcucReferenceValue](#page-131-0) describes [EcucReferenceDef](#page-72-0)s, [EcucChoiceReferenceDef](#page-73-1)s, and [EcucForeignReferenceDef](#page-74-1)s in the Ecu Configuration Value description** d [EcucReferenceValue](#page-131-0) provides the means to describe all kinds of reference definitions except an [EcucInstanceReferenceDef](#page-76-0),

131 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

which is described by [\[TPS\\_ECUC\\_03033\]](#page-133-3) in more detail.c*()*

according [EcucAbstractReferenceDef](#page-70-1) it is depending on.c*()*

*Class EcucAbstractReferenceValue* (abstract)

Description. *Base ARObject*, *[EcucIndexableValue](#page-109-2)*

*Aggregated by* [EcucContainerValue.](#page-118-0)[referenceValue](#page-118-4)

<span id="page-130-1"></span>definition [EcucAbstractReference](#page-70-1) [Def](#page-70-1)

[ferrable](#page-304-0).c*[\(RS\\_ECUC\\_00072\)](#page-246-15)*

<span id="page-130-2"></span><sup>23</sup>and all its descendants

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Subclasses* [EcucInstanceReferenceValue,](#page-133-1) [EcucReferenceValue](#page-131-0)

*Attribute Type Mult. Kind Note*

**[TPS\_ECUC\_03029] [EcucChoiceReferenceDef](#page-73-1) translates to a [EcucRefer](#page-131-0)[enceValue](#page-131-0) in the ECU Configuration Value description** d A [EcucChoiceRef](#page-73-1)[erenceDef](#page-73-1) translates to a [EcucReferenceValue](#page-131-0) in the ECU Configuration Value description because the choice has to be resolved in that description. Therefore no

*Note* Used to represent a configuration value that has a parameter definition of type EcucAbstractReference Def (used for all of its specializations excluding EcucInstanceReferenceDef).

<span id="page-131-0"></span>**Table 2.54: EcucReferenceValue**

<span id="page-131-2"></span>**[TPS\_ECUC\_08049] The value of [EcucAbstractReferenceValue](#page-130-0) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-130-0) instances of [EcucAbstractRe](#page-70-1)[ferenceDef](#page-70-1)s with [PreCompile](#page-51-3) or [Link](#page-51-4) [valueConfigClass](#page-48-0).[configClass](#page-50-0) in the [VariantPostBuild](#page-52-2) [valueConfigClass](#page-48-0).[configVariant](#page-50-1) within identical [Ecuc-](#page-118-0)[ContainerValue](#page-118-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0) is the same) is the same in ECU configu-

<span id="page-131-3"></span>**[TPS\_ECUC\_08050] The value of [EcucAbstractReferenceValue](#page-130-0) instances in different post-build variants** dECU configuration tools shall check that the value of [EcucAbstractReferenceValue](#page-130-0) instances of [EcucAbstractReferenceDef](#page-70-1)s with [postBuildVariantValue](#page-47-2) set to false within identical [EcucContainer-](#page-118-0)[Value](#page-118-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucMod](#page-109-0)[uleConfigurationValues](#page-109-0) is the same) is the same in all variation points bound at

<span id="page-131-4"></span>**[TPS\_ECUC\_08051] The number of [EcucAbstractReferenceValue](#page-130-0) instances in post-build time updated ECU configurations** dECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-130-0) instances of [EcucAb](#page-70-1)[stractReferenceDef](#page-70-1)s with [PreCompile](#page-51-3) or [Link](#page-51-4) [multiplicityConfigClass](#page-47-3)[.](#page-50-0) [configClass](#page-50-0) in the [VariantPostBuild](#page-52-2) [multiplicityConfigClass](#page-47-3).[config-](#page-50-1)[Variant](#page-50-1) within identical [EcucContainerValue](#page-118-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the [EcucModuleConfigurationValues](#page-109-0) is the

<span id="page-131-5"></span>**[TPS\_ECUC\_08052] The number of [EcucAbstractReferenceValue](#page-130-0) instances in different post-build variants** dECU configuration tools shall check that the number of [EcucAbstractReferenceValue](#page-130-0) instances of [EcucAbstractReferenceDef](#page-70-1)s with [postBuildVariantMultiplicity](#page-47-0) set to false within identical [EcucParam](#page-123-0)[eterValue](#page-123-0)s (the qualified [shortName](#page-305-0) path starting from the [shortName](#page-305-0) of the

132 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

same) is the same in ECU configurations updated at post-build time.c*()*

<span id="page-131-1"></span>value [Referrable](#page-304-0) 0..1 ref Specifies the destination of the reference.

special configuration Value description type is introduced.c*()*

*Base ARObject*, *[EcucAbstractReferenceValue](#page-130-0)*, *[EcucIndexableValue](#page-109-2)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Class* **EcucReferenceValue**

*Aggregated by* [EcucContainerValue.](#page-118-0)[referenceValue](#page-118-4)

rations updated at post-build time.c*()*

post-build time.c*()*

[EcucModuleConfigurationValues](#page-109-0) is the same) is the same in all variation points

**[TPS\_ECUC\_02093] Referenced containers shall be part of the same [Ecuc-](#page-107-0)[ValueCollection](#page-107-0) as the reference itself** d If a [EcucAbstractReferenceValue](#page-130-0) references a container within some [EcucModuleConfigurationValues](#page-109-0) the referenced container shall be part of a [EcucModuleConfigurationValues](#page-109-0) which is it-

According to figure [2.25](#page-106-2) a [EcucModuleConfigurationValues](#page-109-0) is part of the [Ecuc-](#page-107-0)

The following examples will picture that [EcucReferenceValue](#page-131-0) can be used to represent most of the specializations of [EcucAbstractReferenceDef](#page-70-1) (namely [EcucReferenceDef](#page-72-0), [EcucChoiceReferenceDef](#page-73-1), and [EcucForeignRefer-](#page-74-1)

Example [2.41](#page-132-0) depicts the configuration description of definition type [EcucRefer-](#page-72-0)

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/myOs/myOsScheduleTable1**</**

Example [2.42](#page-132-1) depicts the configuration description of definition type [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1) for example [2.19.](#page-74-3) To illustrate the usage of a [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1) in more detail, this example takes advantage of the fact that a PortPin may be used in several modes at once. Therefore it has multiple references

**<DEFINITION-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Port/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/mySpi/aSpiExternalDevice1**</**

Example [2.43](#page-132-2) depicts the configuration description of definition type [EcucForeign-](#page-74-1)

133 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Os/ OsApplication/OsAppScheduleTableRef**</DEFINITION-REF>**

bound at post-build time.c*()*

<span id="page-132-0"></span>[enceDef](#page-72-0) for example [2.18.](#page-72-3)

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

<span id="page-132-1"></span>of different type.

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

<span id="page-132-2"></span>[ReferenceDef](#page-74-1) for example [2.20.](#page-75-1)

PortPin/PortPinMode**</DEFINITION-REF>**

**Example 2.42**

**Example 2.43**

[enceDef](#page-74-1)).

**Example 2.41**

self part of the [EcucValueCollection](#page-107-0).c*()*

[ValueCollection](#page-107-0) if it is referenced with the [ecucValue](#page-107-1) role.

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/

Due to the formalization of prototypes in the AUTOSAR Templates (see [\[4\]](#page-13-3)) the reference to the instance of a prototype needs to declare the complete context in which the

<span id="page-133-3"></span>**[TPS\_ECUC\_03033] [EcucInstanceReferenceValue](#page-133-1) provides the mechanism to reference an instance of a prototype** d The metamodel class [EcucIn](#page-133-1)[stanceReferenceValue](#page-133-1) provides the mechanism to reference to an actual instance of a prototype. This is achieved by specifying a relation with the stereotype

In figure [2.30](#page-133-4) the detailed modeling of the [EcucInstanceReferenceValue](#page-133-1)

EcucInstanceReferenceValue

<span id="page-133-4"></span>AnyInstanceRef +value 0..1

<span id="page-133-1"></span>**Figure 2.30: Instance Reference Value details**

<span id="page-133-2"></span>value AtpFeature 0..1 iref InstanceReference representation in the ECU

**Table 2.55: EcucInstanceReferenceValue**

134 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucAbstractReferenceValue

AtpInstanceRef

Configuration.

**InstanceRef implemented by:** [AnyInstanceRef](#page-288-0)

**<VALUE-REF DEST=**"FRAME"**>**/SystemDescription/SystemFrameNo42**</VALUE-REF>**

Communication/FrameMapping/SystemFrame**</DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

instance is residing.

<span id="page-133-0"></span>**2.4.5.1 Instance Reference Values**

<<*instanceRef*>>.c*[\(RS\\_ECUC\\_00072\)](#page-246-15)*

<<*instanceRef*>> is specified.

*Class* **EcucInstanceReferenceValue**

*Aggregated by* [EcucContainerValue.](#page-118-0)[referenceValue](#page-118-4)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* InstanceReference representation in the ECU Configuration. *Base ARObject*, *[EcucAbstractReferenceValue](#page-130-0)*, *[EcucIndexableValue](#page-109-2)*

*Attribute Type Mult. Kind Note*

Example [2.44](#page-134-1) depicts the configuration description of definition type [EcucIn](#page-76-0)[stanceReferenceDef](#page-76-0) for example [2.21.](#page-77-0) As one can see in the example the reference value is decomposed of the context path of the instance and the reference to

**<DEFINITION-REF DEST=**"ECUC-INSTANCE-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/ DataMappings/DataSRMapping/DataElementPrototypeRef**</DEFINITION-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SoftwareComponents/

**<CONTEXT-ELEMENT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SoftwareComponents/

The usage of [ImplementationDataType](#page-298-1)s within an [AnyInstanceRef](#page-288-0) is described

<span id="page-134-2"></span>**[constr\_3217] Symbolic name reference shall point only to containers with a symbolic name value defined** dIf an [EcucReferenceValue](#page-131-0) exists that refers in the role [definition](#page-130-1) to an [EcucAbstractInternalReferenceDef](#page-70-2) with the attribute [requiresSymbolicNameValue](#page-71-2) set to true, then the [EcucContainerValue](#page-118-0) that is the target of the reference shall refer to an [EcucParamConfContainerDef](#page-38-0) in the role [definition](#page-130-1) that contains a definition of an [EcucParameterDef](#page-56-0) where the attribute [symbolicNameValue](#page-56-1) exists and is set to true. The [EcucContainerValue](#page-118-0) shall define an [EcucParameterValue](#page-123-0) that refers to an [EcucParameterDef](#page-56-0) where the

Note: In other words if a symbolic name reference points to a container this container

Please note that [\[constr\\_3217\]](#page-134-2) also applies to [EcucReferenceValue](#page-131-0)s of [Ecu](#page-80-1)[cUriReferenceDef](#page-80-1)s although the target of the reference is determined by matching

<span id="page-134-4"></span>**[TPS\_ECUC\_03037] The [shortName](#page-305-0) of the referenced container provides the symbolic name in the implementation** d The [shortName](#page-305-0) of the referenced [des](#page-72-1)[tination](#page-72-1) is expected to be the provided symbolic name in the implementation later on. Therefore the code generator of the providing module has the responsibility to

135 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

RootComposition/DoorFr**</CONTEXT-ELEMENT-REF>**

DoorType/DoorAntennaReceiver**</CONTEXT-ELEMENT-REF> <TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/PortInterfaces/ DoorAntennaInterface/AntennaStatus**</TARGET-REF>**

<span id="page-134-1"></span>the instance itself.

**<VALUE-IREF>**

**</VALUE-IREF>**

[destinationUri](#page-80-2).

<span id="page-134-3"></span><sup>24</sup>The one that is referenced to

in detail in [\[4\]](#page-13-3).

**<ECUC-INSTANCE-REFERENCE-VALUE>**

**</ECUC-INSTANCE-REFERENCE-VALUE>**

<span id="page-134-0"></span>**2.4.5.2 Representation of Symbolic Names**

shall have a symbolic name value defined.

attribute [symbolicNameValue](#page-56-1) exists and is set to true.c*()*

associate the provided symbolic name[24](#page-134-3) to its actual value.c*()*

**Example 2.44**

<span id="page-135-2"></span>**[TPS\_ECUC\_02107] Values of parameters with the [symbolicNameValue](#page-56-1) set to TRUE that are assigned by the configuration editor or module generator shall be stored in the XML file** d Configuration parameter values which represent symbolic name values shall be stored in the corresponding XML file after the configuration editor

Example [2.45](#page-135-0) depicts the configuration description of definition type [EcucRefer](#page-72-0)[enceDef](#page-72-0) with [requiresSymbolicNameValue](#page-71-2) set to true for example [2.22.](#page-79-1) To give a better impression how the referencing mechanism and code generation may work the [EcucModuleConfigurationValues](#page-109-0) of the using and the providing mod-

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/CorTst**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/CorTst/CorTstDemEventParameterRefs**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ECUC/myDem/

<span id="page-135-1"></span>**[TPS\_ECUC\_02108] Rule for the creation of #define symbols in the header file for parameters with the [symbolicNameValue](#page-56-1) set to TRUE** dThe values of [EcucParameterDef](#page-56-0)s with effective configuration class [PreCompile](#page-51-3) and [symbol](#page-56-1)[icNameValue](#page-56-1) set to TRUE shall be generated into the header file of the declaring

136 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**–** or the [apiServicePrefix](#page-31-7) for Complex Driver Modules

**–** or the [apiServicePrefix](#page-31-7) for Xfrm Modules

**–** the module implementation prefix {Mip} of the declaring BSW Module (ac-

CORTST\_E\_CORE\_FAILURE\_1**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ CorTst/CorTstDemEventParameterRefs/CORTST\_E\_CORE\_FAILURE**</**

**<SHORT-NAME>**Dem\_PLL\_lock\_error**</SHORT-NAME>**

or module generator assigned the actual value.c*()*

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**myCorTst**</SHORT-NAME>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

module as #defines. The symbol shall be composed of

cording to BswModuleList [\[12\]](#page-13-11))

• followed by the literal "Conf\_" followed by

**</ECUC-REFERENCE-VALUE>**

<span id="page-135-0"></span>ules are shown here.

**Example 2.45**

**<CONTAINERS>**

**</CONTAINERS>**

• either

ComHandleId: EcucIntegerParamDef withAuto = true symbolicNameValue = true

min = 0 max = 65535

• the [shortName](#page-305-0) of the [EcucParamConfContainerDef](#page-38-0) of the declaring module

• the [shortName](#page-305-0) of the [EcucContainerValue](#page-118-0) container which holds the sym-

Taking the specification requirements above the configuration snippet results in the according symbolic name definition in the header file of the providing Dem module:

Especially in case of production error reporting this pattern is used extensively: The integrator has the freedom to call the DemEventParameter container name arbitrarily. In general it is reasonable to name the DemEventParameter like the actual production error (e.g. FLS\_E\_ERASE\_FAILED), however there are use-cases where the same production error shall be reported for several instances / channels individually, thus it is required to distinguish between these different production error occurrences (e.g. FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1 where FRIF\_E\_NIT\_CH\_A is the production error name and \_CLUSTER\_1 encodes one specific FlexRay cluster). This needs to be kept in mind when accessing the production error symbolic name from the reporting module,

Dem\_SetEventStatus(DemConf\_DemEventParameter\_FRIF\_E\_NIT\_CH\_A\_CLUSTER\_1, DEM\_EVENT\_STATUS\_PASSED);

In figure [2.31](#page-136-0) another example of a symbolic name value configuration setup is shown.

ComMPncComSignalRef: EcucReferenceDef requiresSymbolicNameValue = true

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

+destination

+destination

DbgComSignalRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 2.31: Example of ComSignal symbolic name definition**

137 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

The example [2.46](#page-136-1) shows a possible value description for this definition.

+reference

<span id="page-136-0"></span>+reference

#define DemConf\_DemEventParameter\_CORTST\_E\_CORE\_FAILURE\_1 17

followed by "\_" followed by

c*()*

...

...

e.g. FrIf shall call:

<span id="page-136-1"></span>**Example 2.46**

ComConfig: EcucParamConfContainerDef

DbgAddInfoComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**<ECUC-CONTAINER-VALUE>**

ComMPncComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

bolicNameValue configuration parameter value.

**<SHORT-NAME>**myComConfig**</SHORT-NAME>**

**<SHORT-NAME>**PNC\_02**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<SHORT-NAME>**Debuging\_Sig5**</SHORT-NAME>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

#define ComConf\_ComSignal\_PNC\_02 231

#define ComConf\_ComSignal\_Debuging\_Sig5 245

ComM: Com\_SendSignal(ComConf\_ComSignal\_PNC\_02, value)

**2.4.5.2.1 Invalid configuration due to symbolic name values**

Dgb: Com\_SendSignal(ComConf\_ComSignal\_Debuging\_Sig5, value)

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

Com module using these symbols:

**<VALUE>**245**</VALUE>**

**<VALUE>**231**</VALUE>**

EcucDefs/Com/ComConfig**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

EcucDefs/Com/ComConfig/ComSignal**</DEFINITION-REF>**

This leads to the generation of the following definitions in the Com header file:

Such that the other BSW Modules - which include the Com header file - can call the

<span id="page-137-0"></span>**[TPS\_ECUC\_06074] Invalid configuration due to symbolic name values** dDue to the hierarchical structure of the [EcucParameterValue](#page-123-0)s or the existence of post-build variants, it is possible that the same [shortName](#page-305-0) is the base for multiple [symbol](#page-56-1)[icNameValue](#page-56-1) definitions. If the respective value is equal in all occurrences of the [shortName](#page-305-0) according to [\[TPS\\_ECUC\\_02108\]](#page-135-1), the generation of the #define shall

138 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucDefs/Com/ComConfig/ComSignal/ComHandleId**</DEFINITION-**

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

only be done once. If the respective value is different in any of the occurrences of the

Example [2.32](#page-138-0) shows a valid and an invalid configuration due to the existence of post-

DEFINITION Valid Icu configuration Invalid Icu configuration

[shortName](#page-305-0) according to [\[TPS\\_ECUC\\_02108\]](#page-135-1), the configuration is invalid.c*()*

IcuConfigSet: EcucContainerValue

MyIcu1: EcucModuleConfigurationValues

> IcuChannel0: EcucContainerValue

> > :VariationPoint

IcuChannelId: EcucNumericalParamValue value = 0

:PostBuildVariantCondition value = 1

IcuChannelId: EcucNumericalParamValue value = 0

:VariationPoint

:PostBuildVariantCondition value = 0

The *valid* example in figure [2.32](#page-138-0) does lead to the following definition:

**figurations due to the existence of post-build variations**

#define IcuConf\_IcuChannel\_IcuChannel0 0

#define IcuConf\_IcuChannel\_IcuChannel0 0 #define IcuConf\_IcuChannel\_IcuChannel0 1

:PostBuildVariantCriterion

The *invalid* example in figure [2.32](#page-138-0) would possibly lead to the following definitions:

where a different value would be assigned to the same symbol. This is an invalid

139 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-138-0"></span>**Figure 2.32: SymbolicNameValues and the generation of #defines: valid and invalid con-**

build variations.

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IcuConfigSet: EcucParamConfContainerDef

+container

+subContainer

IcuChannelId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

configuration.

+parameter

Channel\_02: EcucContainerValue

Foo2: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 3

Example [2.33](#page-139-0) and [2.34](#page-140-0) shows a valid and an invalid configuration due to the hierarchi-

Channel\_01: EcucContainerValue

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 2

DEFINITION Valid CanNm Configuration

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 1

**Figure 2.33: SymbolicNameValues and the generation of #defines: valid configuration**

140 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

cal structure of the EcucParameterValues.

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId: EcucIntegerParamDef

**due to the hierarchical structure of the EcucParameterValues**

<span id="page-139-0"></span>min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

CanNmChannelConfig: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

AUTOSAR CP R23-11

Bar2: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 4

Channel\_02: EcucContainerValue

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 3

DEFINITION Invalid CanNm Configuration

Foo: EcucContainerValue

CanNmRxPduId: EcucNumericalParamValue value = 1

**Figure 2.34: SymbolicNameValues and the generation of #defines: invalid configuration**

The *invalid* example in figure [2.34](#page-140-0) would possibly lead to the following definitions:

where different values would be assigned to the same symbol. The value 1 would be redefined to 3 and the value 2 would be redefined to 4. This is an invalid configuration.

141 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Channel\_01: EcucContainerValue

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 2

CanNmChannelConfig: EcucParamConfContainerDef

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanNmTxConfirmationPduId: EcucIntegerParamDef

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2

#define CanNmConf\_CanNmRxPdu\_Foo2 3 #define CanNmConf\_CanNmTxPdu\_Bar2 4

#define CanNmConf\_CanNmRxPdu\_Foo 1 #define CanNmConf\_CanNmTxPdu\_Bar 2 #define CanNmConf\_CanNmRxPdu\_Foo 3 #define CanNmConf\_CanNmTxPdu\_Bar 4

**due to the hierarchical structure of the EcucParameterValues**

The *valid* example in figure [2.33](#page-139-0) does lead to the following definition:

<span id="page-140-0"></span>min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanNmRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

AUTOSAR CP R23-11

Bar: EcucContainerValue

CanNmTxConfirmationId: EcucNumericalParamValue value = 4

<span id="page-141-0"></span>**2.4.5.3 Rules for references in the ECUC Parameter Value description**

STMD VSMD

Refine

VendorY/CanDrv

VendorZ/CanDrv

module instances according to the same module definition.c*()*

module instance.c*()*

CanGeneral

CanTrcvRef

CanTrcvContainer

instance.

CanDrv

ration instances.

<span id="page-141-2"></span>**[TPS\_ECUC\_06047] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in the same module definition** dFor reference definitions that refer to container definitions in the same module definition the references on the value side shall only refer to container instances of this

The example in figure [2.35](#page-141-1) defines a reference inside the CanDrv module. Thus the values can only refer to container instances within the respective CanDrv configuration

CanGeneral

CanTrcvContainer

CanTrcvRef

CanGeneral

<span id="page-141-1"></span>CanTrcvContainer

**Figure 2.35: Reference inside a module**

<span id="page-141-3"></span>**[TPS\_ECUC\_06048] References in the ECUC Parameter Value description with reference definitions that refer to container definitions in different module definitions** dFor reference definitions that refer to container definitions in a different module definition the references on the value side may refer to container instances of different

The example in figure [2.36](#page-142-1) defines a reference between the CanIf and the CanDrv module. Thus the values can refer to container instances of different CanDrv configu-

142 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CanTrcvRef

AUTOSAR CP R23-11

Values

CanTrcvRef: /MyCanVendorY/Ytrcv

CanDrv: MyCanVendorY CanGeneral: Ygeneral

CanDrv: MyCanVendorZ CanGeneral: Zgeneral CanTrcvRef: /MyCanVendorZ/Ztrcv CavTrcvContainer: Ztrcv

CavTrcvContainer: Ytrcv

CanIf: MyCanIf CanIfDriverRef:

CanDrv: MyCanVendorY CanGeneral: Ygeneral

CanDrv: MyCanVendorZ CanGeneral: Zgeneral

CanIf

CanDrv

CanIfDriverRef

DEST-REF

CanGeneral

STMD VSMD

Refine

Refine

Refine

[Def](#page-56-0) has a [EcucDerivationSpecification](#page-86-0).c*()*

formula the value is still available.

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

<span id="page-142-2"></span>[2.24.](#page-93-0)

**Example 2.47**

VendorX/CanIf

VendorY/CanDrv

VendorZ/CanDrv

<span id="page-142-0"></span>**2.4.6 Derived Parameters in an ECU Configuration Description**

CanIfDriverRef

CanGeneral

<span id="page-142-1"></span>CanGeneral

**Figure 2.36: Reference between modules**

<span id="page-142-3"></span>**[TPS\_ECUC\_03021] [EcucParameterDef](#page-56-0)s with [EcucDerivationSpecifica](#page-86-0)[tion](#page-86-0) result in a [EcucNumericalParamValue](#page-127-1) in the ECUC Value description** d Providing the configuration value for an instance of an [EcucParameterDef](#page-56-0) which has as [EcucDerivationSpecification](#page-86-0) results in a [EcucNumericalParamValue](#page-127-1).c*()*

<span id="page-142-4"></span>**[TPS\_ECUC\_02125] Value of parameters with a defined derivation specification** d The value of a parameter shall be provided even when the defining [EcucParameter-](#page-56-0)

In this way it is guaranteed that even when a tool does not support the derivation

With the storage of the value it is also possible to implement consistency checks

Example [2.47](#page-142-2) depicts the configuration description of derived parameters for example

whether the actually provided value matches the result of the derivation formula.

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Com/ ComConfig/ComGwMapping/CheckConsistency**</DEFINITION-REF>**

143 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR CP R23-11

Values

/MyCanVendorY/Ygeneral or /MyCanVendorZ/Zgeneral

<span id="page-143-0"></span>**2.4.7 Using Variant Handling to Cope with Several Binding Times in the ECU**

The goal of this feature is to provide modeling support to handle several binding times of the ECU Configuration Value Description in one model. The idea is to utilize Variant Handling approach to allow different values and/or different number of instances of certain configuration parameters in different variation points bound at post-build time (referred to as post-build variants). In order to achieve this, at least one [PostBuildVariantCriterion](#page-303-1) shall be declared in order to define a common selecting element for different post-build variants. The variants are specified using different [PostBuildVariantCriterionValue](#page-304-1)s. An example of one criterion with

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

**<VARIANT-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/EcucDemo/

<span id="page-143-2"></span>**[TPS\_ECUC\_08011] Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW modules with different post-build variants** dFor the name mangling of symbols of different post-build variants (configuration sets) of one BSW module, the

where <Mip> is the module implementation prefix according to [SWS\_BSW\_00102], <[PredefinedVariant](#page-304-2).[shortName](#page-305-0)> is the [shortName](#page-305-0) of the [PredefinedVari](#page-304-2)[ant](#page-304-2) referenced by [EcucPostBuildVariantRef](#page-169-1) reference in the [EcucPostBuild-](#page-169-2)

In case of pure post-build configuration without post-build variants, the optional suffix

144 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Configuration Value Description**

**<SHORT-NAME>**PostBuildConfigSet**</SHORT-NAME>**

**<SHORT-NAME>**PostBuildVariants**</SHORT-NAME> <POST-BUILD-VARIANT-CRITERION-VALUES> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> <POST-BUILD-VARIANT-CRITERION-VALUE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE> </POST-BUILD-VARIANT-CRITERION-VALUES> </POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

[Variants](#page-169-2) container of the respective module.

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

PostBuildConfigSet**</VARIANT-CRITERION-REF>**

<Mip>\_ConfigType <Mip>\_Config[\_<PredefinedVariant.shortName>]

\_<PredefinedVariant.shortName> shall be omitted.c*[\(RS\\_ECUC\\_00086\)](#page-247-1)*

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

<span id="page-143-1"></span>two values is shown in [2.48:](#page-143-1)

**<POST-BUILD-VARIANT-CRITERION>**

**</POST-BUILD-VARIANT-CRITERION>**

**<VALUE>**1**</VALUE>**

**<VALUE>**2**</VALUE>**

following pattern shall be used:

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

+parameter

+parameter

+parameter

min = 0 max = 1024

<span id="page-144-0"></span>**2.4.7.1 Example of ECU configuration using Variant Handling**

part of the Adc module configuration parameters is taken (see Figure [2.37\)](#page-144-1).

AdcChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AdcGeneral: EcucParamConfContainerDef (from ADC)

+container +parameter

(from ADC)

**Figure 2.37: Example of Parameters Configuration Using Variant Handling**

The AdcDevErrorDetect parameter of the AdcGeneral container and the Adc-ChannelLimitCheck parameter of the AdcChannel container shall have the same value in all post-build variants (i.e. [postBuildVariantValue](#page-47-2) is set to false) while the AdcChannelId and the AdcChannelResolution parameters of the AdcChannel container can have different values in different post-build variants (i.e. [post-](#page-47-2)[BuildVariantValue](#page-47-2) is set to true). All parameters shall have the same number of instances in different post-build variants (i.e. [postBuildVariantMultiplicity](#page-47-0) is set to false). The container AdcGeneral cannot change its number of instances between different variants (i.e. [postBuildVariantMultiplicity](#page-36-0) attribute set to false) while the container AdcChannel can (i.e. [postBuildVariantMultiplic-](#page-36-0)

<span id="page-144-1"></span>+subContainer

<span id="page-144-2"></span>[ity](#page-36-0) attribute set to true). This is depicted in Example [2.49.](#page-144-2)

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<ECUC-MODULE-DEF UUID=**"ECUC:c03229fe-4dca-445e-a47c-1ae11e6c1832"**>**

**<POST-BUILD-VARIANT-SUPPORT>**true**</POST-BUILD-VARIANT-SUPPORT>**

**<SUPPORTED-CONFIG-VARIANT>**VARIANT-POST-BUILD**</SUPPORTED-CONFIG-VARIANT> <SUPPORTED-CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</SUPPORTED-CONFIG-VARIANT**

145 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Adc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

(from ADC)

AdcConfigSet: EcucParamConfContainerDef

+container

+subContainer

**Example 2.49**

**>**

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<SUPPORTED-CONFIG-VARIANTS>**

(from ADC)

AdcHwUnit: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from ADC)

This section contains an example of how ECU configuration parameters with [post-](#page-47-2)[BuildVariantValue](#page-47-2) and [postBuildVariantMultiplicity](#page-47-0) attributes set to true or false inside containers with [postBuildVariantMultiplicity](#page-36-0) attribute set to true / false can be configured using Variant Handling. As an example, a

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

146 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<VALUE-CONFIG-CLASSES>**

**</VALUE-CONFIG-CLASSES>**

**</ECUC-INTEGER-PARAM-DEF>**

-8711-6d4b429215b3"**>**

**<MAX>**1024**</MAX> <MIN>**0**</MIN>**

**<DESC>**

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:fc6e0617-8c73-4b71-b09e-

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:c67e7c58-3daf-455b-a213

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE> <POST-BUILD-VARIANT-MULTIPLICITY>**false**</POST-BUILD-VARIANT-**

**<ECUC-PARAM-CONF-CONTAINER-DEF UUID=**"ECUC:bfd7d43b-017d-4755-9

**<POST-BUILD-VARIANT-MULTIPLICITY>**true**</POST-BUILD-VARIANT-**

**<ECUC-INTEGER-PARAM-DEF UUID=**"ECUC:482b876b-9787-4e46-875a

**<POST-BUILD-VARIANT-VALUE>**true**</POST-BUILD-VARIANT-VALUE>**

**<CONFIG-VARIANT>**VARIANT-POST-BUILD**</CONFIG-VARIANT>**

**<CONFIG-VARIANT>**VARIANT-PRE-COMPILE**</CONFIG-VARIANT>**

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

147 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<VALUE-CONFIG-CLASSES>**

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

148 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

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

Similarly, the parameters with fixed value in all post-build variants inside containers with possible different number of instances in different variants (i.e. [postBuildVari](#page-36-0)[antMultiplicity](#page-36-0) is set to true) also do not need to be duplicated in every variant. Instead they should be defined only once which also guarantees that the value of these parameters are the same in all variants (see AdcChannelLimitCheck parameter in

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

149 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-149-0"></span>variants, left and right, in Example [2.52\)](#page-149-0)..

**<SHORT-NAME>**myHwUnit**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

AdcConfigSet/AdcHwUnit**</DEFINITION-REF>**

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

> **CRITERION-REF> <VALUE>**1**</VALUE>**

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

**CRITERION-REF>**

**<!-- PostBuildFrontLeft --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<SHORT-NAME>**myChannel1**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VARIATION-POINT>**

**</VARIATION-POINT> <VALUE>**10**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VARIATION-POINT>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**theAdc**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

However for parameters which may have different value in different post-build variants (i.e. [postBuildVariantValue](#page-47-2) is set to true), the [PostBuildVariantCrite](#page-303-1)[rion](#page-303-1) shall be referenced in order to define the common selector. A specific value for the selector is defined for each post-build variant to specify to which variant this parameter value is associated to (see AdcChannelResolution parameter in two post-build

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/ Adc/AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution**</**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution**</**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-

150 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

CRITERION"**>**/EcucDemo/PostBuildConfigSet**</MATCHING-**

**</CONTAINERS>**

**Example 2.52**

**<CONTAINERS>**

**<VALUE>**2**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**</VARIATION-POINT> <VALUE>**40**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**theAdc**</SHORT-NAME>**

**<SHORT-NAME>**myChannel5**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

> **<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

> > **<VALUE>**2**</VALUE>**

**DEFINITION-REF> <VARIATION-POINT>**

**<VALUE>**1**</VALUE>**

**<VALUE>**5**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

<span id="page-150-0"></span>[2.53\)](#page-150-0).

**Example 2.53**

**<CONTAINERS>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

If one container shall be used in all post-build variants (e.g. because there are precompile configurations pointing to this container), it shall not define a variation point and thus indicate its "pre-compile" nature. In case a container exists only in some post-build variants, it shall define a variation point. Also all included elements shall then define the respective variation point (see AdcChannel container in Example

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/EcucDemo/Adc**</DEFINITION-REF>**

AdcConfigSet/AdcHwUnit/AdcChannel**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelLimitCheck**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/EcucDemo/Adc/ AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelResolution**</**

151 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

AdcConfigSet/AdcHwUnit/AdcChannel/AdcChannelId**</DEFINITION-REF**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION" **>**/EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

**<MATCHING-CRITERION-REF DEST=**"POST-BUILD-VARIANT-CRITERION"**>**/ EcucDemo/PostBuildConfigSet**</MATCHING-CRITERION-REF>**

152 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**</VARIATION-POINT> <VALUE>**30**</VALUE>**

**<VALUE>**2**</VALUE>**

**</PARAMETER-VALUES> <VARIATION-POINT>**

**</VARIATION-POINT> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</CONTAINERS>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<POST-BUILD-VARIANT-CONDITIONS> <POST-BUILD-VARIANT-CONDITION>**

**<!-- PostBuildFrontRight --> </POST-BUILD-VARIANT-CONDITION> </POST-BUILD-VARIANT-CONDITIONS>**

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

153 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

generate the ECU Configuration Parameter Definition XML file. [1](#page-152-2)

**implications**

scribed in section [3.4.](#page-186-0)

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

**–** Boolean: Some parameters have been defined as enumeration or #define where the actual information stored is of type boolean. In those cases

**–** Float: Some parameters store a time value as integer where it is stated that this is a time in e.g. micro-seconds. If the time specified is an absolute time it has been formalized as a float in seconds. If the time is a factor of

The configuration parameters are structured into containers which can hold parameters, references and other containers. Beside the graphical visualization in UML dia-

In the following table one container is specified which holds two parameters and also

**Post-build time** –

**Post-build time** –

5

154 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-153-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

they have been modeled as boolean.

<span id="page-153-0"></span>**3.1.1 ECU Configuration Parameter Definition table**

two additional containers as an example.

**SWS Item [ECUC\_MA\_00001] Container Name** ContainerName

**SWS Item [ECUC\_MA\_00002] Parameter Name** ParameterName1 **Parent Container** [ContainerName](#page-153-1) **Description** Parameter description

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MA\_00003] Parameter Name** ParameterName1 **Parent Container** [ContainerName](#page-153-1)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** aggregatingContainerName **Description** Container description

some given time-base the integer is preserved.

grams, tables are used to specify the structure of the parameters.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Parameter description

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 64

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency** Container1 0..1 Optional sub-container Container2 0..\* Optional sub-container

For a detailed description of the elements in the tables please refer to chapter [2.](#page-19-0)

155 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Default value**

<span id="page-155-0"></span>**3.2 AUTOSAR Stack Overview**

modules. This architecture is depicted in figure [3.1.](#page-155-1)

The software architecture of an AUTOSAR ECU has been divided into several parts to allow independent modules with clean definitions of the interfaces between the different

<span id="page-155-1"></span>**Figure 3.1: ECU Architecture Overview [\[13\]](#page-13-12)**

The Application SW-Components are located at the top and can gain access to the

156 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

rest of the ECU and also to other ECUs only through the RTE.

RTE

V2X

+ CellurarV2xDriver + ChineseV2xManager + ChineseV2xMessage + ChineseV2xNetwork + ChineseV2xSecurity + V2XBasicTransport + V2XFacilities + V2XGeoNetworking + V2XManagement + V2XDataManager

AUTOSARParameterDefinition: EcucDefinitionCollection

+ ADC + DIO + ICU + Ocu + PORT + PWM + SPI

> Arti + Arti + ArtiGeneric + ArtiHardware + ArtiOs + ArtiRte + ArtiValues

<span id="page-156-0"></span>**Figure 3.2: AUTOSAR Parameter Definition Overview**

The RTE provides the encapsulation of communication and basic services to the Application SW-Components, so it is possible to map the Application SW-Components

The Basic Software Modules are located below the RTE. The Basic Software itself is divided into the subgroups: System Services, Memory, Communication and IO HW-

Among other, the Operating System (OS), the Watchdog manager and the Diagnostic

The Memory subgroup contains modules to provide access to the non-volatile memo-

In the Communication subgroup the whole AUTOSAR communication stack (COM-Stack) is specified including the COM, Network Management and the communication

The top-level structure of the AUTOSARParameterDefinition is shown in figure

157 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Abstraction. The Complex Drivers are also located below the RTE.

services are located in the System Services subgroup.

IO

COM-Stack + Mirror + SecOC + Can + Com + Dds + LdCom + Ethernet + Firewall + FlexRay + IpduMplex + J1939 + Lin + PduR + LSduR + Xcp

Services + HTTMSS + Tm + Xfrm + Crc + Csm + Dcm + Dem + Det + FiM + OS + StbM + Watchdog + ChrgM

+ NetworkManagement

Mode\_Mgm + BswM + ComM + EcuM

between different ECUs.

ries, namely Flash and EEPROM.

drivers.

[3.2.](#page-156-0)

Memory + EA + EEPROM + FEE + Flash + Mem + MemAcc + MemoryInterface + Nvm + BndM

AUTOSAR CP R23-11

Misc

+ SwCluC + CryIf + CryptoDrv + Cdd + CorTst + EcuC + Dlt + FlsTst + GPT + MCU + RamTst + MemMap + KeyM + IKE + IdsM

The container AUTOSARParameterDefinition is the top-level element of the AUTOSAR ECU Configuration Parameter Definition structure. Inside this container references to the diverse configuration container definitions for the different SW modules

The upper multiplicities defined in the context of each [EcucModuleDef](#page-31-1) directly impact the instantiation of the specific modules. If [EcucModuleDef](#page-31-1).[upperMultiplicity](#page-45-0) is set to 1 this means that the respective module can only appear once in an AUTOSAR BSW stack. If the value of [EcucModuleDef](#page-31-1).[upperMultiplicity](#page-45-0) is greater than 1

**Description** Top level container for the definition of AUTOSAR configuration parameters. All of the

Adc 0..1 Configuration of the Adc (Analog Digital Conversion) module. Arti 0..1 The Arti Module serves as a superordinate container collecting

BswM 0..1 Configuration of the BswM (Basic SW Mode Manager) module. CV2x 0..\* Configuration of the CV2x module (Cellular V2X Driver). Can 0..\* This container holds the configuration of a single CAN Driver.

structure.

CanTSyn 0..1 Configuration of the Synchronized Time-base Manager (StbM)

CanTp 0..1 Configuration of the CanTp (CAN Transport Protocol) module. CanTrcv 0..\* Configuration of the CanTrcv (CAN Transceiver driver) module. [Cdd](#page-196-0) 0..\* The CDD module describes the minimal requirements that are

ComM 0..1 Configuration of the ComM (Communications Manager) module.

BndM 0..1 Configuration of the BulkNvDataManager module.

CanIf 0..1 This container includes all necessary configuration

CanNm 0..1 Configuration Parameters for the Can Nm module.

ChrgM 0..1 Configuration of the Charging Manager module.

CnV2xM 0..1 Configuration of the CnV2xM module. CnV2xMsg 0..1 Configuration of the CnV2xMsg module. CnV2xNet 0..1 Configuration of the CnV2xMsg module. CnV2xSec 0..1 Configuration of the CnV2xSec module. Com 0..1 Configuration of the AUTOSAR COM module.

CorTst 0..1 Configuration of the CorTst module.

CryIf 0..1 Configuration of the Crypto Interface.

Crc 0..1 Configuration of the Crc (Crc routines) module.

Crypto 0..\* Configuration of the Crypto (CryptoDriver) module

Csm 0..1 Configuration of the Csm (CryptoServiceManager) module. 5

158 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CanSM 0..1 Configuration of the CanSM module

parameter definitions for the different modules are contained in this container.

all information and parameters concerning ARTI.

sub-containers according the CAN Interface configuration

module with respect to global time handling on CAN.

surrounding standardized BSW modules.

necessary for the configuration of a CDD with respect to the

(i.e. 0..\*) the module can be multiply instantiated.

**Module Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_EcuC\_00084] ECU Conf. Name** AUTOSARParameterDefinition

are defined.

**Included Modules**

notification. On one side the application functions are specified and in general it can be decided whether Dlt shall be called at

module shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a

module. Its multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template. When no EEPROM driver is present then

module with respect to global time handling on Ethernet.

Its multiplicity describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no flash driver is present then the multiplicity is

'virtually' unlimited number of erase cycles.

configuration information.

the multiplicity is 0.

4

Dcm 0..1 Configuration of the Dcm (Diagnostic Communications Manager) module.

Dem 0..1 Configuration of the Dem (Diagnostic Event Manager) module.

each call of Det.

Det 0..1 Det configuration includes the functions to be called at

DoIP 0..1 Configuration of the DoIP (Diagnostic over IP) module. Ea 0..1 Configuration of the Ea (EEPROM Abstraction) module. The

[EcuC](#page-161-2) 0..1 Virtual module to collect ECU Configuration specific / global

EcuM 0..1 Configuration of the EcuM (ECU State Manager) module. Eep 0..\* Configuration of the Eep (internal or external EEPROM driver)

Eth 0..\* Configuration of the Eth (Ethernet Driver) module. EthIf 0..1 Configuration of the EthIf (Ethernet Interface) module.

EthTrcv 0..\* Configuration of Ethernet Transceiver Driver module

EthSwt 0..\* Configuration of the EthSwt (Ethernet Switch Driver) module. EthTSyn 0..1 Configuration of the Synchronized Time-base Manager (StbM)

Fee 0..1 Configuration of the Fee (Flash EEPROM Emulation) module. FiM 0..1 Configuration of the FiM (Function Inhibition Manager) module.

Fls 0..\* Configuration of the Fls (internal or external flash driver) module.

0.

module.

FrTSyn 0..1 This represents the specific configuration variant for the TSyn on Flexray.

5

159 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

according to ISO 10681-2.

FrArTp 0..1 Configuration of the FrArTp (FlexRay Transport Protocol)

FrTp 0..1 Configuration of the FlexRay Transport Protocol module

FrIf 0..1 Configuration of the FrIf (FlexRay Interface) module.

EthSM 0..1 Configuration of the Ethernet State Manager

Firewall 0..1 Configuration of the Firewall module.

FlsTst 0..1 Configuration of the FlsTst module.

FrNm 0..1 The Flexray Nm module

Fr 0..\* Configuration of the Fr (FlexRay driver) module.

FrSM 0..1 Configuration of the FlexRay State Manager

Dio 0..1 Configuration of the Dio (Digital IO) module. Dlt 0..1 Configuration of the Dlt (Log&Trace) module.

**Module Name Multiplicity Scope / Dependency**

Dds 0..1 Configuration of the Dds module.

**Included Modules**

4

FrTrcv 0..\* Configuration of the FrTrcv (FlexRay Transceiver driver) module. Gpt 0..1 Configuration of the Gpt (General Purpose Timer) module. HTTMS 0..1 Configuration of the Hardware Test Management start up and

shutdown (HTMSS) module.

**Module Name Multiplicity Scope / Dependency**

IEEE1722Tp 0..1 Configuration of the IEEE1722Tp module. IKE 0..1 Description for the Internet Key Exchange.

IdsM 0..1 Configuration of the IdsM module.

LSduR 0..1 Configuration of the LSduR module.

J1939Dcm 0..1 The SAE J1939 Dcm module

Icu 0..1 Configuration of the Icu (Input Capture Unit) module.

IpduM 0..1 Configuration of the IpduM (Ipdu Multiplexer) module.

J1939Rm 0..1 Configuration of the J1939 Request Manager.

LdCom 0..1 Configuration of the AUTOSAR LdCom module. Lin 0..\* Configuration of the Lin (LIN driver) module. LinIf 0..1 Configuration of the LinIf (LIN Interface) module. LinSM 0..1 Configuration of the Lin State Manager module. LinTp 0..1 Configuration of the LIN Transport Protocol. LinTrcv 0..\* Configuration of LIN Transceiver Driver module Mcu 0..1 Configuration of the Mcu (Microcontroller Unit) module. Mem 0..\* Configuration of the Mem driver (internal or external memory

J1939Nm 0..1 Configuration of the J1939 Network Management module.

KeyM 0..1 Configuration of the Mcu (Microcontroller Unit) module.

J1939Tp 0..1 Configuration of the J1939Tp (J1939 Transport Protocol) module.

driver) module.

the upper layer.

shared memory resource.

MemAcc 0..1 The MemAcc (Memory Access module) coordinates the memory

MemIf 0..1 Configuration of the MemIf (Memory Abstraction Interface) module.

MemMap 0..1 Configuration of the Memory Mapping module. Mirror 0..1 Configuration of the Bus Mirroring module.

Port 0..1 Configuration of the Port module.

RamTst 0..1 Configuration of the RamTst module.

Mka 0..1 Configuration of the MACsec Key Agreement module. Nm 0..1 The Generic Network Management Interface module NvM 0..1 Configuration of the NvM (NvRam Manager) module. Ocu 0..1 Configuration of Ocu (Output Compare Unit) module. Os 0..1 Configuration of the Os (Operating System) module. PduR 0..1 Configuration of the PduR (PDU Router) module.

Pwm 0..\* Configuration of Pwm (Pulse Width Modulation) module.

Rte 0..1 Configuration of the Rte (Runtime Environment) module. 5

160 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Its multiplicity describes the actual number of Mem drivers.

access by multiple users in order to avoid conflicts with this

The module abstracts from the memory device specific addressing scheme and provides a logical addressing scheme to

There will be one container for each Mem driver.

**Included Modules**

4

SecOC 0..1 Configuration of the SecOC (SecureOnboardCommunication) module.

Spi 0..1 Configuration of the Spi (Serial Peripheral Interface) module. StbM 0..1 Configuration of the Synchronized Time-base Manager (StbM) module.

configuration information.

Sd 0..1 Configuration of the Service Discovery module.

SomeIpTp 0..1 Configuration of the SomeIpTp module.

V2xDM 0..1 Configuration of the V2XDM module V2xFac 0..1 Configuration of the V2xFac module.

Xcp 0..1 Configuration of the XCP module Xfrm 0..\* Configuration of the Xfrm module.

SoAd 0..1 Configuration of the SoAd (Socket Adaptor) module.

SwCluC 0..1 Module to collect Software Cluster Connection specific

V2xBtp 0..1 Configuration of the V2xBtp (Vehicle-2-X Basic Transport)

V2xGn 0..1 Configuration of the V2xGn (Vehicle-2-X Geo Networking)

V2xM 0..1 Configuration of the V2xM (V2XManagement) module. WEth 0..\* Configuration of the WEth (Wireless Ethernet Driver) module.

WEthTrcv 0..\* Configuration of Ethernet Transceiver Driver module Wdg 0..\* Configuration of the Wdg (Watchdog driver) module. WdgIf 0..1 Configuration of the WdgIf (Watchdog Interface) module. WdgM 0..1 Configuration of the WdgM (Watchdog Manager) module.

module.

module.

161 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

TcpIp 0..1 Configuration of the TcpIp (TCP/IP stack) module. Tm 0..1 Configuration of the Time Service module. UdpNm 0..1 Configuration of the UdpNm module.

**Module Name Multiplicity Scope / Dependency**

**Included Modules**

<span id="page-161-0"></span>**3.3 Virtual Module EcuC**

**Module Name** EcuC

**Post-Build Variant Support** true

**SWS Item [ECUC\_EcuC\_00008]**

**SWS Item [ECUC\_EcuC\_00061] Container Name** EcucConfigSet

**Parent Container** [EcuC](#page-161-2)

<span id="page-161-1"></span>**3.3.1 Hardware description**

[EcucHardware](#page-162-0) has been introduced.

**Configuration Parameters**

**Included Containers**

Parameter Definition.

**Included Containers**

In the configuration of an ECU there is information which needs to be shared between multiple BSW Modules. Since it can not be defined who owns this shared information the *virtual* module [EcuC](#page-161-2) has been introduced to the AUTOSAR ECU Configuration

**Description** Virtual module to collect ECU Configuration specific / global configuration

[EcucConfigSet](#page-161-3) 0..1 This container contains the configuration parameters and sub

[EcucUnitGroupAssignment](#page-172-1) 0..1 Collection of UnitGroup references to support the generation of

[EcucVariationResolver](#page-171-0) 0..1 Collection of PredefinedVariant elements containing definition of

**Description** This container contains the configuration parameters and sub containers of the global

[EcucPduCollection](#page-175-0) 0..1 Collection of all Pdu objects flowing through the Com-Stack.

In order to allow the unique description and access to hardware resources the

162 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[EcucPostBuildVariants](#page-169-2) 0..1 Collection of toplevel PostBuildSelectable variants. The

containers of the global PduCollection.

<span id="page-161-3"></span>the variability during ECU Configuration.

will be <Mip>\_Config.

ASAM MCD file.

PredefinedVariants linked inside this container will determine how many PostBuildSelectableVariants exist. If this container exist the name pattern for initialization of BSW modules will be <Mip>\_Config\_<PredefinedVariant.shortName>. If this container does not exist the name pattern for initialization of BSW modlues

values for SwSystemconst which shall be applied when resolving

<span id="page-161-2"></span>information.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EcucHardware](#page-162-0) 1 Hardware definition of this Ecu.

PduCollection.

**Container Name Multiplicity Scope / Dependency**

[EcucPartitionCollection](#page-165-0) 0..1 Collection of Partitions defined for this ECU.

**Container Name Multiplicity Scope / Dependency**

The [EcucHardware](#page-162-0) and [EcucCoreDefinition](#page-162-1) containers are always present even if the content is only required in multi-core systems. This allows an easier migration of

One section of the [EcucHardware](#page-162-0) is concerned with the definition of computation cores and the assignment of unique [EcucCoreId](#page-162-2)s to these cores. Additionally it is possible to refer to the Ecu Resource Template [HwElement](#page-295-1) which represents the core

> EcucCoreId: EcucIntegerParamDef

upperMultiplicity = 1 lowerMultiplicity = 0 destinationType = HW-ELEMENT

EcucCoreHwRef: EcucForeignReferenceDef

<span id="page-162-0"></span>**Figure 3.3: Description of ECU Hardware**

<span id="page-162-2"></span><span id="page-162-1"></span>5

163 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

min = 0 max = 65535

+parameter

+reference

**SWS Item [ECUC\_EcuC\_00056] Container Name** EcucHardware

**SWS Item [ECUC\_EcuC\_00057] Container Name** EcucCoreDefinition **Parent Container** [EcucHardware](#page-162-0)

**SWS Item [ECUC\_EcuC\_00058]**

**Type** EcucIntegerParamDef

**Parameter Name** EcucCoreId **Parent Container** [EcucCoreDefinition](#page-162-1) **Description** ID of the core.

**Multiplicity** 1

**Description** Definition of one Core on this Ecu.

**Description** Hardware definition of this Ecu.

**Container Name Multiplicity Scope / Dependency**

[EcucCoreDefinition](#page-162-1) 1..\* Definition of one Core on this Ecu.

projects to multi-core systems.

EcucHardware: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Parent Container** [EcuC](#page-161-2)

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

+subContainer

in hardware.

AUTOSAR CP R23-11

ARElement HwDescriptionEntity HwElement

Ecu Resource Template

4

**Link time** –

**Post-build time** –

**Description** Optional reference to the HwElement of HwCategory ProcessingUnit that represents this Core in the ECU Resource Template.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

In order to support *memory-partitioning* and *multi-core* the notion of a *EcucPartition*

The EcuC Module can have one [EcucPartitionCollection](#page-165-0) which can hold an arbitrary number of [EcucPartition](#page-165-1) elements. The *memory-partitioning* enables to create protection boundaries around groups of SWCs. The allocation of SWCs to [EcucPartition](#page-165-1)s is possible via the [EcucPartitionSoftwareComponentIn](#page-167-0)[stanceRef](#page-167-0) reference to SW Component instances. An [EcucPartition](#page-165-1) is implemented by an OS-Application within the OS. Therefore the mapping of SWCs to parti-

164 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**SWS Item [ECUC\_EcuC\_00059] Parameter Name** EcucCoreHwRef **Parent Container** [EcucCoreDefinition](#page-162-1)

**Type** Foreign reference to HW-ELEMENT

has been introduced into the EcuC virtual Module.

tions restricts the runnable to task mapping as shown in figure [3.4.](#page-164-0)

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-163-0"></span>**3.3.2 Definition of Partitions**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Value Configuration Class**

**Scope / Dependency**

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

OsAppTaskRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

AtpPrototype

SwComponentPrototype

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PartitionCanBeRestarted: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

destinationType = ECU-PARTITION

EcucEcuPartitionRef: EcucForeignReferenceDef

EcucDefaultBswPartition: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+parameter

+reference

+parameter

+container

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucPartitionId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

> EcucPartitionCoreRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-164-0"></span>**Figure 3.4: Definition of Partitions on one ECU**

165 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+reference

+parameter

EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+reference

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucPartitionSoftwareComponentInstanceRef: EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

upperMultiplicity = \* lowerMultiplicity = 0

+reference

EcucPartitionCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

EcuPartition + execInUserMode: Boolean [0..1]

Identifiable

VARIANT-POST-BUILD

**SWS Item [ECUC\_EcuC\_00007] Container Name** EcucPartitionCollection

**SWS Item [ECUC\_EcuC\_00005]**

**Parent Container** [EcucPartitionCollection](#page-165-0)

**SWS Item [ECUC\_EcuC\_00037] Parameter Name** EcucDefaultBswPartition

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EcuC\_00085] Parameter Name** EcucPartitionId **Parent Container** [EcucPartition](#page-165-1) **Description** ID of the partition.

**Type** EcucIntegerParamDef

**Parent Container** [EcucPartition](#page-165-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Container Name** EcucPartition

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Collection of Partitions defined for this ECU.

**Container Name Multiplicity Scope / Dependency**

Os-Application.

[EcucPartition](#page-165-1) 0..\* Definition of one Partition on this ECU. One Partition will be

**Description** Definition of one Partition on this ECU. One Partition will be implemented using one

**Link time** –

**Post-build time** –

**Description** Denotes the default BSW partition. This partition will host all BSW Modules, which are not explicitly mapped to a different partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

166 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-165-1"></span><span id="page-165-0"></span>implemented using one Os-Application.

**Pre-compile time** X VARIANT-PRE-COMPILE,

For partitions other than the default BSW partition this parameter can be omitted.

**Parent Container** [EcuC](#page-161-2)

**Configuration Parameters**

**Included Containers**

4

**Link time** –

**Post-build time** –

**Description** Specifies the requirement whether the Partition can be restarted. If set to true all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This maps the abstract partition of the Bsw Module to a concrete Partition existing in

5

167 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Description** Reference to the EcuPartition to define the link to the partition described in the System

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

software executing in this partition shall be capable of handling a restart.

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [EcucPartition](#page-165-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 0..1

**Scope / Dependency** scope: ECU

**Parent Container** [EcucPartition](#page-165-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EcuC\_00068]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**SWS Item [ECUC\_EcuC\_00006] Parameter Name** PartitionCanBeRestarted

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EcuC\_00083] Parameter Name** EcucEcuPartitionRef **Parent Container** [EcucPartition](#page-165-1)

description.

**Parameter Name** EcucPartitionBswModuleDistinguishedPartition

the ECU.

**Type** Foreign reference to BSW-DISTINGUISHED-PARTITION

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Type** Foreign reference to ECU-PARTITION

**Tags:** atp.Status=draft

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the core definition. This reference is used to describe to which core the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References the SW Component instances from the Ecu Extract that shall be executed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ROOT-SW-COMPOSITION-PROTOTYPE

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

of a partition (BSW) defines a reference to the [EcucPartition](#page-165-1) element.

The design principle is that after the creation of a partition the software (SWC) is mapped to this partition. In the second step the BSW is configured and every member

168 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

EcucPartition is bound.

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EcucPartition](#page-165-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**SWS Item [ECUC\_EcuC\_00036]**

**Parameter Name** EcucPartitionSoftwareComponentInstanceRef

<span id="page-167-0"></span>in this partition.

**Type** Instance reference to SW-COMPONENT-PROTOTYPE context:

**SWS Item [ECUC\_EcuC\_00086] Parameter Name** EcucPartitionCoreRef **Parent Container** [EcucPartition](#page-165-1)

**Type** Reference to [EcucCoreDefinition](#page-162-1)

**Scope / Dependency**

One example is the Os module: The Os-Application is used to implement one Partition, therefore there shall be a reference from each Os-Application to one Partition which

Another example is the interaction of a SWC with the ComM: A SWC running in a partition other than the BSW modules is requesting full communication at the ComM. If now the partition which the SWC is running in will be stopped due to an partition violation there is now an outstanding full communication request at the ComM which will prohibit a network to be sent to sleep. With the provided configuration means it is

The interaction between [EcucPartition](#page-165-1) and [EcucCoreDefinition](#page-162-1) is done via

EcucPartitionBswModuleDistinguishedPartition: EcucForeignReferenceDef destinationType = BSW-DISTINGUISHED-PARTITION

AtpPrototype

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SwComponentPrototype

SW Component Template

+reference

specifies which partition this Os-Application is implementing.

possible to implement counter measures for such use-cases.

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PartitionCanBeRestarted: EcucBooleanParamDef

upperMultiplicity = \* lowerMultiplicity = 0

EcucDefaultBswPartition: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 3.5: Interaction between [EcucPartition](#page-165-1) and [EcucCoreDefinition](#page-162-1)**

169 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

the OsApplicationCoreRef of OsApplication.

+container

+reference

EcucPartitionSoftwareComponentInstanceRef: EcucInstanceReferenceDef destinationType = SW-COMPONENT-PROTOTYPE

+destination

+parameter

+parameter

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

upperMultiplicity = \* lowerMultiplicity = 0

+reference

min = 0 max = 65535

EcucCoreId: EcucIntegerParamDef

EcucPartitionCollection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

Referrable

BswDistinguishedPartition

BSW Module Description Template

Generic Structure Template

EcucPostBuildVariantRef: EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

PredefinedVariant

PostBuildVariantCriterionValueSet

PostBuildVariantCriterionValue

ARElement AtpDefinition PostBuildVariantCriterion

«atpVariation» + value: Integer

+variantCriterion 1

<span id="page-169-2"></span>inside this container will determine how many PostBuildSelectableVariants exist. If this container exist the name pattern for initialization of BSW modules will be <Mip>\_ Config\_<PredefinedVariant.shortName>. If this container does not exist the name

lowerMultiplicity = 1 upperMultiplicity = \*

+postBuildVariantCriterionValueSet 0..\*

+postBuildVariantCriterionValue 0..\*

ARElement

+includedVariant 0..\*

ARElement

For each post-build variant (post-build configuration set) there exists exactly one "toplevel" [PredefinedVariant](#page-304-2) that is valid for all post-build capable BSW modules. This means that every module which supports post-build variants (previously known as postbuild selectable configuration sets) will need to have configurations for every single defined [PredefinedVariant](#page-304-2) that is referenced by [EcucPostBuildVariantRef](#page-169-1).

+reference

**Figure 3.6: Collection of toplevel PostBuildSelectable variants**

**Description** Collection of toplevel PostBuildSelectable variants. The PredefinedVariants linked

<span id="page-169-1"></span>5

170 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

pattern for initialization of BSW modlues will be <Mip>\_Config.

EcucPostBuildVariants: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**SWS Item [ECUC\_EcuC\_00070] Container Name** EcucPostBuildVariants

**SWS Item [ECUC\_EcuC\_00071] Parameter Name** EcucPostBuildVariantRef **Parent Container** [EcucPostBuildVariants](#page-169-2)

**Parent Container** [EcuC](#page-161-2)

**Configuration Parameters**

<span id="page-169-0"></span>**3.3.3 PostBuild Variants**

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

4 **Description** Reference to a PredefinedVariant that defines one toplevel postBuild configuration set

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

tion.

**No Included Containers**

[shortName](#page-305-0)s to be different.

<span id="page-170-0"></span>**3.3.4 Variation Resolver Description**

**Type** Foreign reference to PREDEFINED-VARIANT

[BuildVariantRef](#page-169-1)s shall have different [shortName](#page-305-0)s.c*()*

here shall contain only PostBuildVariantCriterionValueSets.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-170-1"></span>**[constr\_3307] ShortNames of [PredefinedVariant](#page-304-2)s referenced by [EcucPost-](#page-169-1)[BuildVariantRef](#page-169-1)s** dAll [PredefinedVariant](#page-304-2)s that are referenced by [EcucPost-](#page-169-1)

[PredefinedVariant](#page-304-2)s may exist in different packages and thus have the same [shortName](#page-305-0). The generation of symbols in [EcucPostBuildVariants](#page-169-2) requires these

In order to support the variant handling approach (see Generic Structure Template [\[4\]](#page-13-3)) the already given values of system constants are specified in using the collection [SwSystemconstantValueSet](#page-312-0). In the [EcuC](#page-161-2) the applicable [SwSystemconstant-](#page-312-0)[ValueSet](#page-312-0) elements are referenced indirectly via the [PredefinedVariant](#page-304-2) collec-

171 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

(covering all post-build capable BSW modules). PredefinedVariants that are referenced

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucVariationResolver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

GenericStructureTemplate

PredefinedVariant

+includedVariant 0..\*

PredefinedVariantRef: EcucForeignReferenceDef destinationType = PREDEFINED-VARIANT

**Figure 3.7: Description of Variation Resolver**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

172 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-171-0"></span>Systemconst which shall be applied when resolving the variability during ECU

**Description** Collection of PredefinedVariant elements containing definition of values for Sw

Configuration.

**Type** Foreign reference to PREDEFINED-VARIANT

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

**SWS Item [ECUC\_EcuC\_00009] Container Name** EcucVariationResolver

**SWS Item [ECUC\_EcuC\_00010] Parameter Name** PredefinedVariantRef **Parent Container** [EcucVariationResolver](#page-171-0)

**Parent Container** [EcuC](#page-161-2)

**Description** – **Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

SwSystemconstantValueSet

+swSystemconstantValueSet 0..\*

SwSystemconstValue

+swSystemconstantValue 0..\*

ARElement AtpDefinition SwSystemconst

«atpVariation» + value: Numerical

+swSystemconst 1

AUTOSAR CP R23-11

ARElement

ARElement

4

To support the generation of ASAM MCD files [UnitGroup](#page-313-0)s may be selected in the EcuC that are relevant for the MCD system. Please note that the [EcucUnitGroupAs](#page-172-1)[signment](#page-172-1) can be used to control the generation of the A2L file in a way that the units

+container

**Figure 3.8: Assignment of UnitGroups**

**Description** Collection of UnitGroup references to support the generation of ASAM MCD file.

**Description** Optional reference to the UnitGroup to support the generation of ASAM MCD file.

5

173 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

These UnitGroups are selecting a set of units for a specific country.

ARElement

<span id="page-172-1"></span>UnitGroup

EcucUnitGroupAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucUnitGroupRef: EcucForeignReferenceDef

upperMultiplicity = \* lowerMultiplicity = 1 destinationType = UNIT-GROUP

+reference

used for calculation are replaced by application domain specific units.

EcuC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**SWS Item [ECUC\_EcuC\_00063] Container Name** EcucUnitGroupAssignment

**SWS Item [ECUC\_EcuC\_00062] Parameter Name** EcucUnitGroupRef

**Parent Container** [EcucUnitGroupAssignment](#page-172-1)

**Type** Foreign reference to UNIT-GROUP

**Parent Container** [EcuC](#page-161-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Scope / Dependency**

**No Included Containers**

<span id="page-172-0"></span>**3.3.5 UnitGroup Assignment**

. Therefore a generic [Pdu](#page-176-0) container

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

In order to support the synchronization of Handle IDs (see section [3.4.1\)](#page-186-1) two modules

has been defined which does not belong to any module but is defined in the [EcuC](#page-161-2)

Since the Pdu flowing through the COM-Stack does not belong to an individual module, the "virtual" module [EcuC](#page-161-2) has been introduced in the ECU Configuration. This module is used to collect configuration information not associated with any specific

The [EcucPduCollection](#page-175-0) may contain several "global" [Pdu](#page-176-0) objects as shown in figure [3.9.](#page-174-0) Each [Pdu](#page-176-0) may either represent a [FrameTriggering](#page-294-1) (for [Pdu](#page-302-0)s not going through the Pdu Router: [UserDefinedPdu](#page-313-1)s, [NmPdu](#page-301-2)s and [NPdu](#page-300-3)s) or [PduTrigger](#page-302-1)[ing](#page-302-1) (for all other [Pdu](#page-302-0)s) belonging to the specific ECU from the AUTOSAR System Description[\[1\]](#page-13-0) (ECU Extract). Therefore there is an optional reference to either [FrameTriggering](#page-294-1) (SysTPduToFrameTriggeringRef) or [PduTriggering](#page-302-1) (SysTPduToPduTriggeringRef) element in the System Template. Either SysT-PduToFrameTriggeringRef or SysTPduToPduTriggeringRef shall be used.

<span id="page-173-1"></span><sup>2</sup>For the aspect of the configuration it does not matter what kind of Pdu it is, i.e. I-PDU, L-PDU or

174 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

module.

N-PDU.

**No Included Containers**

<span id="page-173-0"></span>**3.3.6 Definition of Pdus**

standardized module.

need to be able to refer to the same Pdu object[2](#page-173-1)

UINT8: EcucEnumerationLiteralDef

UINT16: EcucEnumerationLiteralDef

UINT32: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

EcucPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPduDedicatedPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

DynamicLength: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPduDefaultPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPduDedicatedPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

+reference

<span id="page-174-0"></span>lowerMultiplicity = 1 upperMultiplicity = 1

EcucPduDedicatedPartitionBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

**Figure 3.9: Generic Pdu Container**

175 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+reference

+reference

+parameter

+subContainer

+subContainer +destination

SysTPduToFrameTriggeringRef: EcucForeignReferenceDef

destinationType = FRAME-TRIGGERING

destinationType = PDU-TRIGGERING

SysTPduToPduTriggeringRef: EcucForeignReferenceDef

PduLengthTypeEnum: EcucEnumerationParamDef

MetaDataType: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MetaDataTypeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

PduIdTypeEnum: EcucEnumerationParamDef

+parameter +literal

System Template

FrameTriggering

PduTriggering

J1939Requestable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeepLocalPduBuffer: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+parameter

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Identifiable

Identifiable

AUTOSAR CP R23-11

EcuC Values

EcucModuleConfigurationValues

ARElement

**SWS Item [ECUC\_EcuC\_00002] Container Name** EcucPduCollection **Parent Container** [EcucConfigSet](#page-161-3)

**SWS Item [ECUC\_EcuC\_00041] Parameter Name** PduIdTypeEnum **Parent Container** [EcucPduCollection](#page-175-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_EcuC\_00042] Parameter Name** PduLengthTypeEnum **Parent Container** [EcucPduCollection](#page-175-0)

**Type** EcucEnumerationParamDef

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency**

**Range**

**Scope / Dependency**

**Included Containers**

**Description** Collection of all Pdu objects flowing through the Com-Stack.

details.

**Range** UINT16 –

**Description** The PduIdType is used within the entire AUTOSAR Com Stack except for bus drivers.

UINT8 –

**Description** The PduLengthType is used within the entire AUTOSAR Com Stack except for bus

SWS\_CommunicationStackTypes for more details.

[MetaDataType](#page-181-0) 0..\* Meta data serves to transport information through the AUTOSAR

[Pdu](#page-176-0) 0..\* One Pdu flowing through the COM-Stack. This Pdu is used by all

176 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

content of the meta data.

UINT16 – UINT32 –

UINT8 –

<span id="page-175-0"></span>The size of this global type depends on the maximum number of PDUs used within one software module. If no software module deals with more PDUs that 256, this type can be set to uint8. If at least one software module handles more than 256 PDUs, this type shall be set to uint16. See AUTOSAR\_SWS\_CommunicationStackTypes for more

drivers. The size of this global type depends on the maximum length of PDUs to be sent by an ECU. If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is 255 bytes, therefore uint8). If segmentation is used it depends on the maximum length of a segmented N-SDU (in general uint16 is used). See AUTOSAR\_

> layers. It is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines the

Com-Stack modules to agree on referencing the same Pdu.

**SWS Item [ECUC\_EcuC\_00001]**

**SWS Item [ECUC\_EcuC\_00078] Parameter Name** DynamicLength

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EcuC\_00072] Parameter Name** J1939Requestable

**Type** EcucBooleanParamDef

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Description** One Pdu flowing through the COM-Stack. This Pdu is used by all Com-Stack modules to agree on referencing the same Pdu.

**Link time** –

**Description** This parameter defines whether the Pdu has dynamic length (true) or not (false).

**Link time** –

**Link time** –

**Link time** –

**Link time** –

177 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Description** Pdu can be triggered by the J1939 request message.

<span id="page-176-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Please note that the usage of this attribute is restricted by [constr\_3448].

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EcucPduCollection](#page-175-0)

**Container Name** Pdu

**Post-Build Variant Multiplicity** true

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EcuC\_00087] Parameter Name** KeepLocalPduBuffer

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EcuC\_00003]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**SWS Item [ECUC\_EcuC\_00082] Parameter Name** EcucPduDefaultPartitionRef

**Type** Reference to [EcucPartition](#page-165-1)

**Parameter Name** PduLength **Parent Container** [Pdu](#page-176-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Description** This parameter defines whether a module that handles the PDU would keep a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Length of the Pdu in bytes. It should be noted that in former AUTOSAR releases (Rel

**Link time** –

**Description** Reference to EcucPartition, where the according Pdu is assigned to.

**Link time** –

**Post-build time** –

5

178 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-177-0"></span>2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1) this parameter was defined in bits.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

• until a confirmation or release-rx-buffer function call arrives (KeepLocalPduBuffer =

• if a temporary local buffer is released after transmission or rx indication return (Keep

temporary local buffer

**Tags:** atp.Status=draft

LocalPduBuffer = FALSE).

TRUE) or

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

4

**Link time** –

<span id="page-178-0"></span>**Post-build time** –

**Description** Reference to meta data that is transported in the Pdu through the AUTOSAR layers.

**Link time** –

**Post-build time** –

SysTPduToPduTriggeringRef exists.

**Link time** –

**Link time** –

**Scope / Dependency** dependency: SysTPduToFrameTriggeringRef shall be used for UserDefinedPdus, Nm

be used if SysTPduToPduTriggeringRef exists.

**Description** Reference to the PduTriggering from the SystemTemplate which this Pdu represents.

5

179 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

TPduToFrameTriggeringRef shall be used.

**Description** Reference to the FrameTriggering from the SystemTemplate which this Pdu belongs to.

SysTPduToFrameTriggeringRef shall be used for UserDefinedPdus, NmPdus and NPdus which are not going through the Pdu Router. This reference shall not be used if

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Pdus and NPdus which are not going through the Pdu Router. This reference shall not

SysTPduToPduTriggeringRef shall be used for all Pdus except UserDefinedPdus, Nm Pdus and NPdus which are not going through the Pdu Router. For these Pdus, Sys

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [Pdu](#page-176-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**SWS Item [ECUC\_EcuC\_00077] Parameter Name** MetaDataTypeRef

**Type** Reference to [MetaDataType](#page-181-0)

**SWS Item [ECUC\_EcuC\_00052]**

**SWS Item [ECUC\_EcuC\_00054] Parameter Name** SysTPduToPduTriggeringRef

**Type** Foreign reference to PDU-TRIGGERING

**Parameter Name** SysTPduToFrameTriggeringRef

**Type** Foreign reference to FRAME-TRIGGERING

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Link time** –

**Container Name Multiplicity Scope / Dependency**

**Description** Module specific container for Pdu to partition assignment.

**SWS Item [ECUC\_EcuC\_00079] Container Name** EcucPduDedicatedPartition

**SWS Item [ECUC\_EcuC\_00080]**

**Parent Container** [EcucPduDedicatedPartition](#page-179-0)

**Parameter Name** EcucPduDedicatedPartitionBswModuleRef

**Parent Container** [Pdu](#page-176-0)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EcuC\_00081]**

**Parameter Name** EcucPduDedicatedPartitionRef **Parent Container** [EcucPduDedicatedPartition](#page-179-0)

**Type** Reference to [EcucPartition](#page-165-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Scope / Dependency** dependency: SysTPduToPduTriggeringRef shall be used for all Pdus except User

[EcucPduDedicatedPartition](#page-179-0) 0..\* Module specific container for Pdu to partition assignment.

**Link time** –

**Post-build time** –

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

respective module.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Module specific reference to EcucPartition, where the according Pdu is assigned to.

**Link time** –

5

180 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Description** Reference to BSW module, for which the according dedicated Pdu assignment is valid.

**Pre-compile time** X All Variants

The dedicated partition reference shall overrule the default partition reference for the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

reference shall not be used if SysTPduToFrameTriggeringRef exists.

<span id="page-179-0"></span>**Pre-compile time** X All Variants

DefinedPdus, NmPdus and NPdus which are not going through the Pdu Router. This

**Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

PRIORITY\_8: EcucEnumerationLiteralDef SOURCE\_ADDRESS\_16: EcucEnumerationLiteralDef TARGET\_ADDRESS\_16: EcucEnumerationLiteralDef ADDRESS\_EXTENSION\_8: EcucEnumerationLiteralDef SOCKET\_CONNECTION\_ID\_16: EcucEnumerationLiteralDef LIN\_NAD\_8: EcucEnumerationLiteralDef CAN\_ID\_32: EcucEnumerationLiteralDef ETHERNET\_MAC\_64: EcucEnumerationLiteralDef PRIORITY\_16: EcucEnumerationLiteralDef VLAN\_16: EcucEnumerationLiteralDef SDUTYPE\_8: EcucEnumerationLiteralDef ACCEPTANCEFIELD\_32: EcucEnumerationLiteralDef

4

<span id="page-180-1"></span>**[TPS\_ECUC\_06030] Invalid [PduLength](#page-177-0) parameter value configuration** dConfiguring the [PduLength](#page-177-0) larger than the underlying layer supports results in

Meta-Data of [Pdu](#page-176-0)s is supported by a large number of modules of the AUTOSAR communication stack. The Meta-Data transports information through the layers, that is in general abstracted by the layered architecture. The content of the Meta-Data is defined by [MetaDataType](#page-181-0) and the relation to a [Pdu](#page-176-0) is created by the [MetaDataTypeRef](#page-178-0).

+literal

+literal

+literal +literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 3.10: Pdu Meta-Data**

181 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+literal

+literal

MetaDataItemLength: EcucIntegerParamDef min = 1 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

MetaDataItemType: EcucEnumerationParamDef

**Post-build time** –

**Scope / Dependency** scope: local

**No Included Containers**

an invalid configuration.c*()*

<span id="page-180-0"></span>**3.3.7 Pdu Meta-Data**

MetaDataType: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MetaDataItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+subContainer

LISTELEM\_PTR: EcucEnumerationLiteralDef

IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR: EcucEnumerationLiteralDef TIMETUPLE\_TYPE\_PTR: EcucEnumerationLiteralDef

IEEE1722TP\_TX\_IEC68133\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_IEC68133\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_AAF\_PCM\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_AAF\_PCM\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_AAF\_AES3\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_AAF\_AES3\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_RVF\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_RVF\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_TX\_CRF\_PTR: EcucEnumerationLiteralDef IEEE1722TP\_RX\_CRF\_PTR: EcucEnumerationLiteralDef MESSAGE\_TIMESTAMP\_64: EcucEnumerationLiteralDef MESSAGE\_TIMESTAMP\_VALID\_8: EcucEnumerationLiteralDef CAN\_ID\_PROPS\_8: EcucEnumerationLiteralDef

MetaDataItemType: EcucEnumerationParamDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_EcuC\_00073] Container Name** MetaDataType **Parent Container** [EcucPduCollection](#page-175-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Figure 3.11: Pdu Meta-Data used for IEEE1722Tp**

**Pre-compile time** X All Variants

<span id="page-181-0"></span>transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the PDU. This container defines

is contained in meta data of a Pdu.

meta data items. This container represents a meta data item that

**Description** Meta data serves to transport information through the AUTOSAR layers. It is

**Link time** –

**Post-build time** –

[MetaDataItem](#page-182-0) 1..\* The content of meta data in a Pdu consists of an ordered list of

182 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

the content of the meta data.

+literal

+literal

+literal

+literal +literal

+literal

+literal

+literal

+literal

**SWS Item [ECUC\_EcuC\_00074]**

**SWS Item [ECUC\_EcuC\_00075] Parameter Name** MetaDataItemLength **Parent Container** [MetaDataItem](#page-182-0)

**Type** EcucIntegerParamDef

**Description** The content of meta data in a Pdu consists of an ordered list of meta data items. This

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ACCEPTANCEFIELD\_32 Acceptance field of CAN XL. Size: 32 bits. ADDRESS\_EXTENSION\_8 Address extension field (N\_AE) of the mixed

CAN\_ID\_32 CAN ID according to ISO 11898-2, either 29 bits

Size: 32 bits.

addressing modes with 11bit and 29bit CAN ID of

or 11 bits. Encoding according to Can\_IdType.

ISO 15765-2. Size: 8 bits.

**Attributes:** requiresIndex=true

**Description** This parameter defines the length of a meta data item in bytes.

**Description** This parameter defines the type of a meta data item.

**Link time** –

<span id="page-182-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

183 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-182-0"></span>container represents a meta data item that is contained in meta data of a Pdu.

**Container Name** MetaDataItem **Parent Container** [MetaDataType](#page-181-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_EcuC\_00076] Parameter Name** MetaDataItemType **Parent Container** [MetaDataItem](#page-182-0)

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Value Configuration Class**

• bit 0 == rtr (remote transmission request)

Please note: eff (extended frame format) and fdf (CAN Flexible Data-rate (FD) format) are encoded within the CAN\_ID\_32 at the two most

not used by the producer and ignored by the

Represents the runtime values for a common stream header field, provided as pointer to an IEEE1722Tp\_CommonStreamHeaderType.

Represents the runtime values of an AAF stream with PCM encapsulation, provided as pointer to an IEEE1722Tp\_RxAafAes3Type. Used for reception, which is forwarded to an IEEE1722

Represents the runtime values of an AAF stream with PCM encapsulation, provided as pointer to an IEEE1722Tp\_RxAafPcmType. Used for reception, which is forwarded to an IEEE1722

provided as pointer to an IEEE1722Tp\_RxCrf Type. Used for reception, which is forwarded to

Represents the runtime values of an IEC68133 stream with SPH not set, provided as pointer to an IEEE1722Tp\_RxIec68133CipNoSphType. Used for reception, which is forwarded to an

Represents the runtime values of an IEC68133 stream with SPH set, provided as pointer to an IEEE1722Tp\_RxIec68133CipWithSphType. Used for reception, which is forwarded to an

Represents the runtime values of an IEC68133/ IIDC stream, provided as pointer to an IEEE1722Tp\_RxIec68133IidcType. Used for reception, which is forwarded to an IEEE1722

an IEEE1722 data stream consumer.

IEEE1722 data stream consumer.

IEEE1722 data stream consumer.

• bit 1 == brs (bit rate switch) • bit 2 == esi (error state indicator)

• bit 3-7 == reserved

**Tags:** atp.Status=draft

data stream consumer. **Tags:** atp.Status=draft

data stream consumer. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

data stream consumer. **Tags:** atp.Status=draft

IEEE1722TP\_RX\_CRF\_PTR Represents the runtime values of a CRF stream,

significant bits. **Tags:** atp.Status=draft

ETHERNET\_MAC\_64 For 48bit MAC addresses the upper 16 bit are

consumer.

4

IEEE1722TP\_COMMON\_ STREAM\_HEADER\_PTR

IEEE1722TP\_RX\_AAF\_AES3\_

IEEE1722TP\_RX\_AAF\_PCM\_

IEEE1722TP\_RX\_IEC68133\_ CIP\_NO\_SPH\_PTR

IEEE1722TP\_RX\_IEC68133\_ CIP\_WITH\_SPH\_PTR

IEEE1722TP\_RX\_IEC68133\_

5

184 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

IIDC\_PTR

PTR

PTR

CAN\_ID\_PROPS\_8 Encode CAN specific information as bit field:

Represents the runtime values of an IEC68133 stream, provided as pointer to an IEEE1722Tp\_ RxIec68133Type. Used for reception, which is forwarded to an IEEE1722 data stream

provided as pointer to an IEEE1722Tp\_RxRvf Type. Used for reception, which is forwarded to

an IEEE1722 data stream consumer.

Represents the runtime values for an AAF stream with AES3 encapsulation, provided as pointer to an IEEE1722Tp\_TxAafAes3Type. Used for transmission by an IEEE1722 data

Represents the runtime values for an AAF stream with PCM encapsulation, provided as pointer to an IEEE1722Tp\_TxAafPcmType. Used for transmission by an IEEE1722 data stream

provided as pointer to an IEEE1722Tp\_TxCrf Type. Used for transmission by an IEEE1722

Represents the runtime values for an IEC68133 stream with SPH not set, provided as pointer to an IEEE1722Tp\_TxIec68133CipNoSphType. Used for transmission by an IEEE1722 data

Represents the runtime values for an IEC68133 stream with SPH set, provided as pointer to an IEEE1722Tp\_TxIec68133CipWithSphType. Used for transmission by an IEEE1722 data stream

Represents the runtime values for an IEC68133/ IIDC, provided as pointer to an IEEE1722Tp\_Tx Iec68133IidcType. Used for transmission by an

Represents the runtime values for an IEC68133 stream, provided as pointer to an IEEE1722Tp\_ TxIec68133Type. Used for transmission by an

stream, provided as pointer to an IEEE1722Tp\_ TxRvfType. Used for transmission by an IEEE1722 data stream producer.

consumer.

IEEE1722TP\_RX\_RVF\_PTR Represents the runtime values of an RVF stream,

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

data stream producer. **Tags:** atp.Status=draft

stream provider. **Tags:** atp.Status=draft

provider.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

protocol. Size: 8 bits.

IEEE1722TP\_TX\_RVF\_PTR Represents the runtime values for an RVF

LIN\_NAD\_8 LIN node address as used in the LIN transport

IEEE1722 data stream provider.

IEEE1722 data stream provider.

stream provider. **Tags:** atp.Status=draft

provider.

IEEE1722TP\_TX\_CRF\_PTR Represents the runtime values for a CRF stream,

4

IEEE1722TP\_RX\_IEC68133\_

IEEE1722TP\_TX\_AAF\_AES3\_

IEEE1722TP\_TX\_AAF\_PCM\_

IEEE1722TP\_TX\_IEC68133\_ CIP\_NO\_SPH\_PTR

IEEE1722TP\_TX\_IEC68133\_ CIP\_WITH\_SPH\_PTR

IEEE1722TP\_TX\_IEC68133\_

IEEE1722TP\_TX\_IEC68133\_

5

185 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

IIDC\_PTR

PTR

PTR

PTR

PTR

StackTypes. Used to produce a single linked list to support for example hardware supported data transfer within the communication stack.

nanoseconds. E.g. Used to convey the timestamp of a received IEEE1722 ACF-message to an IEEE1722 application.

Represents a bit to indicate whether the MESSAGE\_TIMESTAMP\_64 contains valid data. E.g. Used to convey validity bit of an received IEEE1722 ACF-message to an IEEE1722

transport protocol messages, or of SAE J1939

protocol messages, or destination address of SAE J1939 messages. Size: 16 bits.

provided by ComStackTypes. Used to forward ingress and egress time stamps to the upper

4

MESSAGE\_TIMESTAMP\_

VALID\_8

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

LISTELEM\_PTR Pointer to ListElemStructType provided by Com

MESSAGE\_TIMESTAMP\_64 Represents the message creation time in

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

parameter. Size: 8 bits.

messages. Size: 16 bits.

**Tags:** atp.Status=draft

application.

PRIORITY\_8 Priority field of SAE J1939 IDs, or Ethernet QoS

TARGET\_ADDRESS\_16 Target address of CanTp, FrTp, or DoIP transport

TIMETUPLE\_TYPE\_PTR Represents a pointer to a TimeTupleType

layer.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[Length](#page-182-1). [MetaDataItem](#page-182-0)s with greater [MetaDataItemLength](#page-182-1) going first.c*()*

<span id="page-185-0"></span>**[constr\_5059] Ordering of [MetaDataItem](#page-182-0)s of a [MetaDataType](#page-181-0)** dThe [Meta-](#page-182-0)[DataItem](#page-182-0)s of a [MetaDataType](#page-181-0) shall be ordered according to their [MetaDataItem-](#page-182-1)

Rationale for the existence of [\[constr\\_5059\]](#page-185-0): This ensures that all [MetaDataItem](#page-182-0)s will be properly aligned without any padding between individual [MetaDataItem](#page-182-0)s.

<span id="page-185-1"></span>**[TPS\_ECUC\_06086] Relevance of the order of [MetaDataItem](#page-182-0)s of an [Meta-](#page-181-0)[DataType](#page-181-0)** dThe order of [MetaDataItem](#page-182-0)s of an [MetaDataType](#page-181-0) defines the order and position of the meta data items in the meta data array of the respective [Pdu](#page-176-0).c*()*

186 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

VLAN\_16 VLAN ID of Ethernet or VCID of CAN XL. Size: 16 bits.

PRIORITY\_16 CAN XL Priority ID. Size: 16 bits.

SDUTYPE\_8 SDU type of CAN XL. Size: 8 bits. SOCKET\_CONNECTION\_ID\_16 SoAd socket connection ID. Size: 16 bits. SOURCE\_ADDRESS\_16 Source address of CanTp, FrTp, or DoIP

<span id="page-186-0"></span>**3.4 COM-Stack configuration**

<span id="page-186-1"></span>**3.4.1 Handle IDs**

<span id="page-186-2"></span>**3.4.1.1 Handle ID concept**

between adjacent modules:

A typical API call is for instance:

and Can driver are not.

To cope with the complexity of the COM-Stack configuration, reoccurring patterns have been applied which will be described in this section. Only the patterns, together with some examples, are shown. To get detailed specification of the configuration for each individual module please refer to the actual BSW SWS documents of these modules.

<span id="page-186-3"></span>**Figure 3.12: Interfaces in the COM-Stack [\[13\]](#page-13-12)**

In figure [3.12](#page-186-3) a detailed view of the COM-Stack modules and their interaction is shown.

The API definitions in the COM-Stack utilize two concepts to achieve the interaction

• Pointers to Pdu data buffer (the Pdu data buffer contains the actual communicated information, depending on the actual layer the interaction happens)

<span id="page-186-4"></span><sup>3</sup>Modules are called adjacent if they share an interface, so PduR and Com are adjacent, while PduR

187 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

There are several kinds of interactions between adjacent[3](#page-186-4) modules.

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

188 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

section [3.4.1.2](#page-187-0) for details on the specification).

choice of the values.

those requests:

• PduR\_ComTransmit(...)

• PduR\_DcmTransmit(...)

ID but are requested via different APIs.

face layer (CanIf, FrIf, LinIf).

unique handle ID.

defined.

• CanIf\_Transmit(...)

<span id="page-187-0"></span>**3.4.1.2 Definition of Handle IDs**

request Handle Id. This is a difference to previous releases of AUTOSAR where the Tx

The ECU Configuration Value description (which holds the actual values of configuration parameters) is structured according to the individual BSW Module instances. Therefore the ECU Configuration Parameter Definition is also structured in this way.

In figure [3.13](#page-188-0) an exemplary definition of a partial Can Interface transmit configuration

+parameter

<span id="page-188-0"></span>**Figure 3.13: Example of Can Interface Tx configuration**

The configuration of the module CanIf may contain several CanIfTxPduConfig ob-

Each CanIfTxPduConfig object contains information on one Pdu which is coming from an upper layer (e.g. PduR or Nm) and is going to some Can driver. In this example the CanIfCanTxPduCanId and CanIfCanTxPduDlc are specified for each to be transmitted Pdu. There is a similar structure needed for the receive use-case as

Additionally the parameter CanIfCanTxPduId is specified. This integer parameter will later hold the actual value for the handle ID. So the handle ID value is stored inside

Since the handle ID CanIfCanTxPduId is part of the container CanIfTxPduConfig

The described example only applies for the communication between CanIf and Upper Layer modules. CanDrv does not support the handle ID concept and indicates TxCon-

189 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+parameter

CanIfTxPduId: EcucIntegerParamDef

CanIfTxPduCanId: EcucIntegerParamDef

symbolicNameValue = true

max = 4294967295 withAuto = true

min = 0

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

confirmation was called with the same Handle Id.

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

the structure of the defining module.

the semantics of the symbolic names can be applied.

firmation using the PduId passed during Can\_Write().

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfInitCfg: EcucParamConfContainerDef

is shown.

jects.

well.

<span id="page-189-2"></span>**[TPS\_ECUC\_02106] Handle Id which needs to be shared between several modules** d If a configuration parameter holds a handle Id which needs to be shared between

Thus it is required that all handle Id values are accessible via a symbolic name refer-

During the configuration of a module, information for each Pdu flowing through this module is created (see again figure [3.13:](#page-188-0) CanIfTxPduConfig) which hold modulespecific configuration information. Now each of these "local" Pdu configurations needs to be related to a "global" Pdu element (see section [3.3.6\)](#page-173-0) representing information flowing through the COM-Stack. This is done by introducing a [EcucReferenceDef](#page-72-0)

In figure [3.14](#page-189-1) this relationship is shown for the PduRDestPdu and the CanIfTxP-

+reference

+parameter

<span id="page-189-1"></span>**Figure 3.14: Transmission from PduR to CanIf**

There are two reasons why the "global" [Pdu](#page-176-0) has been introduced and why all "local"

• When doing the configuration of module PduR only the "global" [Pdu](#page-176-0) needs to be present, there is no need for the "local" Pdu in the CanIf to be present yet.

• The References are stored in the "local" Pdu structure, so changes applied do

Taking the structure shown in figure [3.14](#page-189-1) it is now possible to generate both modules.

The CanIf (automatic) configuration editor collects all "local" CanIfTxPduConfigs and generates/stores the values for their handle ID in CanIfCanTxPduId. If the CanIf needs to know where the Pdu transmit request is coming from it can follow the

190 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CanIfTxPduId: EcucIntegerParamDef

min = 0 max = 4294967295 withAuto = true symbolicNameValue = true

CanIfTxPduRef: EcucReferenceDef

+destination +reference

PduRDestPduRef: EcucReferenceDef +destination

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

only influence the structure of the changed module.

several modules it shall have the [symbolicNameValue](#page-56-1) = true set.c*()*

ence (see section [3.4.1.4\)](#page-190-0).

duConfig.

CanIfInitCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

PduRRoutingPaths: EcucParamConfContainerDef

<span id="page-189-0"></span>**3.4.1.3 Agreement on Handle IDs**

from the "local" Pdu to the "global" [Pdu](#page-176-0).

+subContainer

Pdus have to point to the "global" [Pdu](#page-176-0) only.

+subContainer

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef

PduIdRef to the "global" [Pdu](#page-176-0) and then "query" all references pointing to that [Pdu](#page-176-0). By following those references in reversed direction the transmitting module can be found.

The PduR generator has to know which handle ID to use for each Pdu that has to be sent to the CanIf. To get the actual handle ID value the mechanism is the same in the CanIf use-case: follow the "global" [Pdu](#page-176-0) reference and "query" the modules pointing to that "global" [Pdu](#page-176-0). Then find the module(s) type this [Pdu](#page-176-0) is going to be transmitted to.

With this approach a high degree of decoupling has been achieved between the configuration information of the involved modules. Even when modules are adjacent and need to share information like handle ID, the references between the modules are al-

The usage of handle Ids together with symbolic names is targeting several use-cases for the methodology of configuring adjacent modules. For the definition of possible

For the discussion of the Handle Id use-cases two basic approaches can be distinguished when dividing the methodology into the steps configuration editing and module

It is assumed that the configuration and generation of the whole stack is done using different tools (possibly from different vendors) which might implement one of the two

In order to support the definition whether a parameter value shall be provided by the user or whether it will be calculated by the editor / generator tooling the attribute [withAuto](#page-56-2) has been introduced to the [EcucParameterDef](#page-56-0) (see section [2.3.5\)](#page-54-0).

In requirement [\[TPS\\_ECUC\\_02106\]](#page-189-2) it is required that all handle Ids are represented as [symbolicNameValue](#page-56-1) = true configuration parameters thus decoupling the value

In requirement [\[TPS\\_ECUC\\_02107\]](#page-135-2) it is required that the assigned values are stored in the XML (latest after module generation) so the assigned values are documented. In case the assignment of values has to be performed at a later point in time again (with updated input information) the non affected values can be preserved. It is also needed

In requirement [\[TPS\\_ECUC\\_02108\]](#page-135-1) it is required that the handle Id values are always generated into the module's header file. With this approach it is possible to freely

191 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

In case of a multicast there might be several modules to send the same Pdu to.

ways indirect using the "global" [Pdu](#page-176-0) elements.

<span id="page-190-0"></span>**3.4.1.4 Handle IDs with symbolic names**

generation:

from its usage.

to support debugging.

approaches mentioned above.

configuration approaches please refer to section [B.1.1.](#page-248-2)

• Handle Ids assigned by the configuration editor

• Handle Ids assigned by the module generator

choose the configuration approach of the adjacent modules.

This approach has significant effect on the methodology due to the circular dependencies between the adjacent modules( Com sends to the PduR using PduR handle Ids, PduR indicates to Com using Com handle Ids). Therefore the configuration of all adjacent modules has to be re-visited in case some handle Id changes happen. This contributes to the approach that FIRST the *configuration* of the stack is performed and

An example of this approach is provided below: By adding the attribute [symbolic-](#page-56-1)[NameValue](#page-56-1) = true to the parameter holding the handle ID (in figure [3.14](#page-189-1) this is the parameter CanIfTxPduId) the code generator doing the CanIf will generate a #de-

According to [\[TPS\\_ECUC\\_02108\]](#page-135-1) the name of the symbol is composed of the module abbreviation <MA> of the declaring BSW Module followed by the literal "Conf\_" followed by the shortName of the EcucParamConfContainerDef of the declaring module followed by the shortName of the EcucContainerValue container which holds the symbolicNameValue configuration parameter value. The value is the actual number

The benefit is that the generator of the PduR does not need to wait for the CanIf to be configured completely and handle IDs are generated. If the CanIf publishes the symbolic names for the handle IDs, the PduR can expect those symbolic names and

CanIf\_Transmit( CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985, PduPtr

Therefore the PduR can be generated as soon as its own configuration is finished and there is no need to wait for the CanIf to be finished completely. However, at least the "local" Pdu in the CanIf has to be already created to allow this, because the name of

Of course the PduR can only be compiled after the CanIf has been generated as well, but with the utilization of the symbolic names together with handle IDs an even higher

In this section several use-cases of the PduR are described from the configuration point of view. The focus is on the interaction of the PduR configuration with the configuration of the other COM-Stack modules. Therefore only some configuration parameters are

192 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

#define CanIfConf\_CanIfTxPduCfg\_Pdu\_2345634\_985 17

generate the PduR code using those symbolic names.

the symbol has to be fetched from this configuration.

<span id="page-191-0"></span>**3.4.2 Configuration examples for the Pdu Router**

actually shown in these examples.

degree of decoupling in the configuration process is achieved.

SECOND the *generation* is triggered.

fine in the CanIf\_cfg.h file.

assigned to that handle ID.

For example in PduR.c:

)

For example in CanIf\_cfg.h:

<span id="page-192-0"></span>**3.4.2.1 Tx from Com to CanIf**

only need for one global Pdu object System\_Pdu.

parameter value of CanIfCanTxPduId.

ComIPdu: EcucContainerValue

PduRRoutingPath: EcucContainerValue

CanIfTxPduConfig: EcucContainerValue

In the example in figure [3.15](#page-192-1) a Pdu is sent from the Com module – via the Pdu Router – to the Can Interface. Since this one Pdu is handed over through these layers there is

The Com module's configuration points to the System\_Pdu to indicate which Pdu shall be sent. The actual Handle Id which has to be used in the API call will however be defined by the PduR in the parameter PduRSrcPdu::HandleId. In this example the

Then, since the CanIf is pointing to the same System\_Pdu the PduR can be configured to send this Pdu to the CanIf. The Handle Id is defined in the CanIf configuration in the

> SrcPduRef: EcucReferenceValue

> > value = 23

DestPduRef: EcucReferenceValue

HandleId: EcucNumericalParamValue

Com module has to use the Hanlde Id 23 to transmit this Pdu to the PduR.

PduIdRef: EcucReferenceValue

PduRSrcPdu: EcucContainerValue

PduRDestPdu: EcucContainerValue

PduIdRef: EcucReferenceValue

CanIfCanTxPduId: EcucNumericalParamValue

**Figure 3.15: Tx from Com to CanIf example**

193 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-192-1"></span>value = 6

AUTOSAR CP R23-11

System\_Pdu: EcucContainerValue

<span id="page-193-0"></span>**3.4.2.2 Rx from CanIf to Com**

configuration.

ComIPdu: EcucContainerValue

PduRRoutingPath: EcucContainerValue

CanIfCanRxPduId: EcucContainerValue

In the example in figure [3.16](#page-193-1) the reception use-case from the CanIf to the Com module is configured. Here the Handle Ids are defined in the PduR and the Com module's

> SrcPduRef: EcucReferenceValue

> DestPduRef: EcucReferenceValue

> > value = 17

HandleId: EcucNumericalParamValue

PduIdRef: EcucReferenceValue

ComRxIPduHandleId: EcucNumericalParamValue

PduRSrcPdu: EcucContainerValue

<span id="page-193-1"></span>PduIdRef: EcucReferenceValue

**Figure 3.16: Rx from CanIf to Com example**

194 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

PduRDestPdu: EcucContainerValue

value = 3

AUTOSAR CP R23-11

System\_Pdu: EcucContainerValue

<span id="page-194-0"></span>**3.4.2.3 Gateway from CanIf to FrIf**

CanIfCanRxPduId: EcucContainerValue

PduRRoutingPath: EcucContainerValue

FrIfTxPdu: EcucContainerValue

System\_Pdu objects the gateway is configured.

PduIdRef: EcucReferenceValue

PduRSrcPdu: EcucContainerValue

PduRDestPdu: EcucContainerValue

PduIdRef: EcucReferenceValue

<span id="page-194-2"></span>value = 2

<span id="page-194-1"></span>**3.4.3 Communication Channel IDs**

*ID*s are configured per module.

HandleId: EcucNumericalParamValue

**Figure 3.17: Gateway from CanIf to FrIf example**

For the configuration of the control path modules (e.g. Communication manager, state managers, network managers) the respective channels are identified using a unique *Communication Channel ID* approach. This is different than the configuration of the *Pdu Handle ID*s of the COM-Stack (see section [3.4.1\)](#page-186-1) where individual *Pdu Handle*

195 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

In the example in figure [3.17](#page-194-2) the gateway use-case is shown. Since there are two Pdus involved there are two System\_Pdu objects defined: one which is representing the Can Pdu and one which represents the Fr Pdu. Via the references to these two

> SrcPduRef: EcucReferenceValue

> > value = 17

DestPduRef: EcucReferenceValue

HandleId: EcucNumericalParamValue

AUTOSAR CP R23-11

System\_Can\_Pdu: EcucContainerValue

System\_Fr\_Pdu: EcucContainerValue

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true (from CanNm) CanSMComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true (from CanSM)

CanSMManagerNetwork: EcucParamConfContainerDef

(from CanSM)

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

NmComMChannelRef: EcucReferenceDef requiresSymbolicNameValue = true (from NmChannelConfig)

(from NmChannelConfig)

NmChannelConfig: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

+reference

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> ComMChannelId: EcucIntegerParamDef

+parameter

+destination +destination

<span id="page-195-1"></span>**Figure 3.18: Example of Channel interaction between ComM, Can and Nm**

In figure [3.18](#page-195-1) the ComMChannel defines a global communication channel and provides the Communication Channel ID of this channel in the parameter value ComMChannelId. Other modules using communication channels (e.g. Nm, CanSM, CanNm, ...) refer to the ComMChannel and can utilize the Communication Channel ID in two ways:

• the module does not store the value of the Communication Channel ID itself but always relies on the value provided by the ComM module (like shown for CanNm).

• the module replicates the value of the Communication Channel ID and requires that the replicated id value is equal to the one provided by ComM module (like

The CDD module describes the minimal requirements that are necessary for the configuration of a Complex Driver with respect to the surrounding standardized BSW mod-

<span id="page-195-2"></span>**[TPS\_ECUC\_06031] Interaction of Complex Driver with standardized AUTOSAR BSW modules** dIf a Complex Driver wants to interact with a surrounding standardized BSW module it has to define a Vendor Specific Module Definition from the Standardized CDD Module Definition. The rules that shall be followed when generating the Vendor

196 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Both approaches are currently used in the COM-Stack configuration.

Specific Module Definition are described by [\[TPS\\_ECUC\\_06038\]](#page-231-0).c*()*

+destination

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

shown for Nm and CanSM).

<span id="page-195-0"></span>**3.5 CDD module**

ules.

As defined in [\[TPS\\_ECUC\\_06001\]](#page-231-1) the [shortName](#page-305-0) of a VSMD module shall be the same as the [shortName](#page-305-0) of the StMD. According to this requirement the [shortName](#page-305-0)

<span id="page-196-1"></span>**[TPS\_ECUC\_06036] Distinction of module definitions of Complex Drivers** dTo distinguish module definitions of Complex Drivers from each other the package structure

<span id="page-196-2"></span>**[TPS\_ECUC\_06037] [apiServicePrefix](#page-31-7) attribute for Complex Driver module and Xfrm module** dThe module abbreviation of a Complex Driver and Xfrm Module

<span id="page-196-3"></span>**[constr\_3023] Usage of [apiServicePrefix](#page-31-7)** dThe attribute [apiServicePrefix](#page-31-7) is mandatory for VSMDs derived from the CDD and Xfrm StMD. The attribute shall not

Consider a Complex Driver named "MyCdd". The VSMD of this Complex Driver has to be derived from the CDD StMD. The [shortName](#page-305-0) of the module definition of this Complex Driver has to be equal to "Cdd". The [apiServicePrefix](#page-31-7) attribute is mandatory

Note that the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor specific ones (see

**Description** The CDD module describes the minimal requirements that are necessary for the

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CddEcucPartitionInteraction](#page-198-0) 0..1 This optional container holds the partition interaction

[CddGeneral](#page-197-0) 0..1 Contains the general configuration parameters of the module.

197 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

configuration.

<span id="page-196-0"></span>configuration of a CDD with respect to the surrounding standardized BSW

of the module definition of a Complex Driver is always "Cdd".

shall be equal to its [apiServicePrefix](#page-31-7) attribute.c*()*

be provided for VSMDs derived from any other StMDs.c*()*

**SWS Item [ECUC\_Cdd\_00016]**

**Module Name** Cdd

**Post-Build Variant Support** true

for the VSMD of this Complex Driver and has to be equal to "MyCdd".

modules.

[CddComStackContribution](#page-199-1) 0..1 Contribution of COM Stack modules.

[CddGlobalTimeContribution](#page-220-1) 0..1 Contribution of Global Time modules.

**Container Name Multiplicity Scope / Dependency**

shall be used.c*()*

[\[TPS\\_ECUC\\_02139\]](#page-241-1)).

**Included Containers**

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

CddInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 CddModuleId: EcucIntegerParamDef min = 255 max = 4095 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

CddComStackContribution: EcucParamConfContainerDef

CddEcucPartitionInteraction: EcucParamConfContainerDef

CddGlobalTimeContribution: EcucParamConfContainerDef

<span id="page-197-0"></span>**Figure 3.19: Cdd Module**

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

198 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Pre-compile time** X All Variants

+destination

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

+container

+container

**SWS Item [ECUC\_Cdd\_00083]**

**SWS Item [ECUC\_Cdd\_00084] Parameter Name** CddInstanceId **Parent Container** [CddGeneral](#page-197-0)

**Type** EcucIntegerParamDef

**Container Name** CddGeneral **Parent Container** [Cdd](#page-196-0)

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

CddEcucPartitionRef: EcucReferenceDef

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

CddGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Contains the general configuration parameters of the module.

have the Id 0.

Cdd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \* AUTOSAR CP R23-11

CddPartitionStoppedFunctionName: EcucFunctionNameDef

**SWS Item [ECUC\_Cdd\_00085] Parameter Name** CddModuleId **Parent Container** [CddGeneral](#page-197-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range** 255 .. 4095 **Default value** 255 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Cdd\_00038] Container Name** CddEcucPartitionInteraction

**SWS Item [ECUC\_Cdd\_00040]**

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_Cdd\_00039] Parameter Name** CddEcucPartitionRef **Parent Container** [CddEcucPartitionInteraction](#page-198-0)

**Type** Reference to [EcucPartition](#page-165-1)

**Parameter Name** CddPartitionStoppedFunctionName **Parent Container** [CddEcucPartitionInteraction](#page-198-0)

stopped.

**Parent Container** [Cdd](#page-196-0)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency**

**Scope / Dependency**

**No Included Containers**

**Description** Specifies the ModuleId of this module.

<span id="page-198-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-198-0"></span>**Post-build time** –

stricted to the value 255 and to the range of values 2048..4095.c*()*

**Description** This optional container holds the partition interaction configuration.

<span id="page-198-2"></span>**[constr\_5108] [CddModuleId](#page-198-1) range restriction** dThe range of [CddModuleId](#page-198-1) is re-

**Description** Function name to be called when the partition which is triggering the Complex Driver is

**Description** Reference to the "EcucPartition" which executes the software which triggers the CDD.

199 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-199-1"></span>Complex Driver that serves as the UpperLayer of the Com

Complex Driver that serves as the LowerLayer of the Generic

Complex Driver that serves as the LowerLayer of the L-Sdu

Complex Driver that serves as the UpperLayer of the L-Sdu

Complex Driver that serves as the LowerLayer of the Pdu Router

Complex Driver that serves as the UpperLayer of the Pdu Router

Complex Driver that serves as the UpperLayer of the SoAd

Complex Driver that serves as the LowerLayer of the

Communication Manager module.

0..1 Parameters that are necessary for the configuration of a

**SWS Item [ECUC\_Cdd\_00017] Container Name** CddComStackContribution

**Description** Contribution of COM Stack modules.

**Container Name Multiplicity Scope / Dependency**

[CddJ1939RmContribution](#page-219-1) 0..1 Contribution of J1939Rm module

[CddComIfUpperLayerContribution](#page-211-1) 0..1 Parameters that are necessary for the configuration of a

[CddComMLowerLayerContribution](#page-213-1) 0..1 Parameters that are necessary for the configuration of a

[CddLSduRLowerLayerContribution](#page-209-0) 0..1 Parameters that are necessary for the configuration of a

[CddLSduRUpperLayerContribution](#page-207-0) 0..1 Parameters that are necessary for the configuration of a

[CddPduRLowerLayerContribution](#page-202-0) 0..1 Parameters that are necessary for the configuration of a

[CddPduRUpperLayerContribution](#page-202-1) 0..1 Parameters that are necessary for the configuration of a

[CddSoAdUpperLayerContribution](#page-216-0) 0..1 Parameters that are necessary for the configuration of a

Interface module.

NM module.

Router module. **Tags:** atp.Status=draft

Router module. **Tags:** atp.Status=draft

module.

module.

module.

The following sections describe particular COM stack modules and the interaction with

In the AUTOSAR COM Stack upper and lower layer Complex Drivers are allowed to access the Pdu Router. In both cases the Pdus that are exchanged between the CDD and the Pdu Router shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a HandleId. Figure [3.20](#page-200-0) shows an example of a Complex Driver between the CanIf and the PduR and one Complex Driver

200 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Parent Container** [Cdd](#page-196-0)

**Configuration Parameters**

[CddGenericNmLowerLayer](#page-214-1)

Complex Drivers.

<span id="page-199-0"></span>**3.5.1 Pdu Router**

above the PduR.

[Contribution](#page-214-1)

**Included Containers**

<span id="page-200-0"></span>**Figure 3.20: CDD Example**

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

201 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Figure [3.21](#page-201-0) shows the CDD contribution in the configuration model.

tence of the respective APIs in the *Cdd*.

CddComIfUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddComIfUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddComIfHandleId: EcucIntegerParamDef

CddComIfPduRef: EcucReferenceDef

CddComIfHandleId: EcucIntegerParamDef

CddComIfPduRef: EcucReferenceDef

CddPduRLowerLayerHandleId: EcucIntegerParamDef

CddPduRLowerLayerPduRef: EcucReferenceDef CddPduRLowerLayerHandleId: EcucIntegerParamDef

+destination

+destination

+destination

+destination

+destination

+destination

CddPduRLowerLayerPduRef: EcucReferenceDef

CddPduRUpperLayerHandleId: EcucIntegerParamDef

CddPduRUpperLayerPduRef: EcucReferenceDef CddPduRUpperLayerHandleId: EcucIntegerParamDef

CddPduRUpperLayerPduRef: EcucReferenceDef

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+reference

+parameter

+reference

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

<span id="page-201-0"></span>**Figure 3.21: PduR and Com Interface contribution**

202 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+reference

+reference

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

CddPduRLowerLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

CddPduRLowerLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddPduRLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IF: EcucEnumerationLiteralDef

TP: EcucEnumerationLiteralDef

+literal

+literal

CddPduRApiType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 3.22: Configuration of the CDD interface API type**

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the UpperLayer of the Pdu Router module.

[CddPduRUpperLayerRxPdu](#page-204-0) 0..\* This container specifies Rx PDUs that are exchanged between

[CddPduRUpperLayerTxPdu](#page-203-0) 0..\* This container specifies Tx PDUs that are exchanged between

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the Pdu Router module.

203 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-202-1"></span>the CDD and the standardized BSW module.

<span id="page-202-0"></span>the CDD and the standardized BSW module.

CddPduRUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddPduRLowerLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddSoAdUpperLayerTxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerRxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Cdd\_00026]**

**SWS Item [ECUC\_Cdd\_00022]**

**Container Name** CddPduRLowerLayerContribution **Parent Container** [CddComStackContribution](#page-199-1)

**Container Name** CddPduRUpperLayerContribution **Parent Container** [CddComStackContribution](#page-199-1)

**Container Name Multiplicity Scope / Dependency**

CddPduRUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00028] Parameter Name** CddPduRUpperLayerPduRef **Parent Container** [CddPduRUpperLayerTxPdu](#page-203-0)

**Type** Reference to [Pdu](#page-176-0)

**Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Cdd\_00027] Container Name** CddPduRUpperLayerTxPdu **Parent Container** [CddPduRUpperLayerContribution](#page-202-1)

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Parent Container** [CddPduRUpperLayerTxPdu](#page-203-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00029]**

**Parameter Name** CddPduRUpperLayerHandleId **Parent Container** [CddPduRUpperLayerTxPdu](#page-203-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

[CddPduRLowerLayerRxPdu](#page-205-0) 0..\* This container specifies Rx PDUs that are exchanged between

[CddPduRLowerLayerTxPdu](#page-204-1) 0..\* This container specifies Tx PDUs that are exchanged between

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

204 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

the CDD and the standardized BSW module.

<span id="page-203-0"></span>the CDD and the standardized BSW module.

**SWS Item [ECUC\_Cdd\_00043] Container Name** CddPduRUpperLayerRxPdu **Parent Container** [CddPduRUpperLayerContribution](#page-202-1)

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Parent Container** [CddPduRUpperLayerRxPdu](#page-204-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00045]**

**Parameter Name** CddPduRUpperLayerHandleId **Parent Container** [CddPduRUpperLayerRxPdu](#page-204-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00044] Parameter Name** CddPduRUpperLayerPduRef **Parent Container** [CddPduRUpperLayerRxPdu](#page-204-0)

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00023] Container Name** CddPduRLowerLayerTxPdu **Parent Container** [CddPduRLowerLayerContribution](#page-202-0)

**Scope / Dependency**

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the

<span id="page-204-0"></span>standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

<span id="page-204-1"></span>5

205 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

4

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the

206 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-205-0"></span>standardized BSW module.

standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00024] Parameter Name** CddPduRLowerLayerPduRef **Parent Container** [CddPduRLowerLayerTxPdu](#page-204-1)

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00046] Container Name** CddPduRLowerLayerRxPdu **Parent Container** [CddPduRLowerLayerContribution](#page-202-0)

**Scope / Dependency**

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Parent Container** [CddPduRLowerLayerTxPdu](#page-204-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00025]**

**Parameter Name** CddPduRLowerLayerHandleId **Parent Container** [CddPduRLowerLayerTxPdu](#page-204-1)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

<span id="page-206-0"></span>**3.5.2 L-Sdu Router**

[tribution](#page-209-0).

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00047] Parameter Name** CddPduRLowerLayerPduRef **Parent Container** [CddPduRLowerLayerRxPdu](#page-205-0)

**Type** Reference to [Pdu](#page-176-0)

**Scope / Dependency**

**Parent Container** [CddPduRLowerLayerRxPdu](#page-205-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00048]**

**Parameter Name** CddPduRLowerLayerHandleId **Parent Container** [CddPduRLowerLayerRxPdu](#page-205-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

**Description** This parameter configures the type of the CDD interface (IF/TP)

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

Complex Drivers, which interact with the L-Sdu Router module, define their contribution using the [CddLSduRUpperLayerContribution](#page-207-0) and [CddLSduRLowerLayerCon-](#page-209-0)

207 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CddLSduRLowerLayerHandleId: EcucIntegerParamDef

CddLSduRLowerLayerHandleId: EcucIntegerParamDef

+destination

+destination

+destination

+destination

CddLSduRUpperLayerHandleId: EcucIntegerParamDef

CddLSduRUpperLayerHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

an upper layer CDD and the L-Sdu Router.

an upper layer CDD and the L-Sdu Router.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-207-0"></span>+parameter

**Figure 3.23: IEEE1722Tp Stream contribution**

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the UpperLayer of the L-Sdu Router module.

[CddLSduRUpperLayerRxPdu](#page-208-0) 0..\* This container specifies Rx PDUs that are exchanged between

[CddLSduRUpperLayerTxPdu](#page-208-1) 0..\* This container specifies Tx PDUs that are exchanged between

208 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+parameter

CddLSduRUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CddLSduRUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddLSduRUpperLayerPduRef: EcucReferenceDef

CddLSduRLowerLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+reference

CddLSduRLowerLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Tags:** atp.Status=draft

+subContainer

**SWS Item [ECUC\_Cdd\_00092]**

**Parent Container** [CddComStackContribution](#page-199-1)

**Container Name** CddLSduRUpperLayerContribution

**Container Name Multiplicity Scope / Dependency**

+subContainer

+subContainer

+subContainer

CddLSduRLowerLayerPduRef: EcucReferenceDef

CddLSduRLowerLayerPduRef: EcucReferenceDef

CddLSduRUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+reference

CddLSduRUpperLayerPduRef: EcucReferenceDef

CddLSduRLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Configuration Parameters**

**Included Containers**

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_Cdd\_00086] Container Name** CddLSduRUpperLayerTxPdu **Parent Container** [CddLSduRUpperLayerContribution](#page-207-0)

**SWS Item [ECUC\_Cdd\_00090]**

**Parameter Name** CddLSduRUpperLayerHandleId **Parent Container** [CddLSduRUpperLayerTxPdu](#page-208-1)

**Description** ECU wide unique, symbolic handle for the Pdu.

withAuto = true

COM-Stack.

**Tags:** atp.Status=draft

<span id="page-208-0"></span>and the L-Sdu Router. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container specifies Rx PDUs that are exchanged between an upper layer CDD

5

209 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: ECU

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_Cdd\_00089]**

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00087]**

**SWS Item [ECUC\_Cdd\_00091]**

**Parameter Name** CddLSduRUpperLayerHandleId **Parent Container** [CddLSduRUpperLayerRxPdu](#page-208-0)

**Container Name** CddLSduRUpperLayerRxPdu **Parent Container** [CddLSduRUpperLayerContribution](#page-207-0)

**Parameter Name** CddLSduRUpperLayerPduRef **Parent Container** [CddLSduRUpperLayerTxPdu](#page-208-1)

**Description** This container specifies Tx PDUs that are exchanged between an upper layer CDD and

<span id="page-208-1"></span>the L-Sdu Router. **Tags:** atp.Status=draft

4

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the L-Sdu Router module.

[CddLSduRLowerLayerRxPdu](#page-210-0) 0..\* This container specifies Rx PDUs that are exchanged between a

[CddLSduRLowerLayerTxPdu](#page-209-1) 0..\* This container specifies Tx PDUs that are exchanged between a

**Description** This container specifies Tx PDUs that are exchanged between a lower layer CDD and

210 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

lower layer CDD and the L-Sdu Router.

lower layer CDD and the L-Sdu Router.

**Tags:** atp.Status=draft

<span id="page-209-1"></span>**Tags:** atp.Status=draft

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Tags:** atp.Status=draft

<span id="page-209-0"></span>**Tags:** atp.Status=draft

the L-Sdu Router. **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00088]**

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00099]**

**SWS Item [ECUC\_Cdd\_00093] Container Name** CddLSduRLowerLayerTxPdu **Parent Container** [CddLSduRLowerLayerContribution](#page-209-0)

**Parent Container** [CddComStackContribution](#page-199-1)

**Container Name** CddLSduRLowerLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CddLSduRUpperLayerPduRef **Parent Container** [CddLSduRUpperLayerRxPdu](#page-208-0)

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**SWS Item [ECUC\_Cdd\_00097]**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00096]**

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00094]**

**SWS Item [ECUC\_Cdd\_00098]**

**Parameter Name** CddLSduRLowerLayerHandleId **Parent Container** [CddLSduRLowerLayerRxPdu](#page-210-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

211 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Container Name** CddLSduRLowerLayerRxPdu **Parent Container** [CddLSduRLowerLayerContribution](#page-209-0)

**Parameter Name** CddLSduRLowerLayerPduRef **Parent Container** [CddLSduRLowerLayerTxPdu](#page-209-1)

**Parameter Name** CddLSduRLowerLayerHandleId **Parent Container** [CddLSduRLowerLayerTxPdu](#page-209-1)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Tags:** atp.Status=draft

<span id="page-210-0"></span>the L-Sdu Router. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container specifies Rx PDUs that are exchanged between a lower layer CDD and

**SWS Item [ECUC\_Cdd\_00095]**

**Type** Reference to [Pdu](#page-176-0)

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**Post-Build Variant Value** false

<span id="page-211-0"></span>**3.5.3 COM Interface modules**

tence of the respective APIs in the *Cdd*.

**SWS Item [ECUC\_Cdd\_00018]**

**SWS Item [ECUC\_Cdd\_00019] Container Name** CddComIfUpperLayerTxPdu **Parent Container** [CddComIfUpperLayerContribution](#page-211-1)

**Container Name** CddComIfUpperLayerContribution **Parent Container** [CddComStackContribution](#page-199-1)

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CddLSduRLowerLayerPduRef **Parent Container** [CddLSduRLowerLayerRxPdu](#page-210-0)

COM-Stack.

**Tags:** atp.Status=draft

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

A Complex Driver is not allowed to access the COM Stack modules FrDrv, CanDrv and LinDrv. For these modules there is no more than one user. Therefore the lower layer of the COM Stack Bus Interface modules (FrIf, LinIf, CanIf) is not regarded in the CDD module. Upper layer Complex Drivers are allowed to access the interface of these modules. Equal to the PduRContribution the CddComIfUpperLayerContribution of the Complex Driver implies a reference to the global Pdu and the definition of

a HandleId. Figure [3.21](#page-201-0) shows the CDD contribution in the configuration model.

Note that the optional presence of the *TxPdu* and *RxPdu* does not influence the exis-

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the UpperLayer of the Com Interface module.

[CddComIfUpperLayerRxPdu](#page-212-0) 0..\* This container specifies Rx PDUs that are exchanged between

[CddComIfUpperLayerTxPdu](#page-211-2) 0..\* This container specifies Tx PDUs that are exchanged between

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the

212 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

standardized BSW module.

<span id="page-211-1"></span>the CDD and the standardized BSW module.

<span id="page-211-2"></span>the CDD and the standardized BSW module.

**SWS Item [ECUC\_Cdd\_00021] Parameter Name** CddComIfHandleId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00050] Parameter Name** CddComIfPduRef

**Parent Container** [CddComIfUpperLayerRxPdu](#page-212-0)

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00020] Parameter Name** CddComIfPduRef

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00049] Container Name** CddComIfUpperLayerRxPdu **Parent Container** [CddComIfUpperLayerContribution](#page-211-1)

**SWS Item [ECUC\_Cdd\_00051] Parameter Name** CddComIfHandleId

**Parent Container** [CddComIfUpperLayerRxPdu](#page-212-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Parent Container** [CddComIfUpperLayerTxPdu](#page-211-2)

**Parent Container** [CddComIfUpperLayerTxPdu](#page-211-2)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the

<span id="page-212-0"></span>standardized BSW module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

5

213 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

CddComMLowerLayerChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CddComMLowerLayerChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

<span id="page-213-2"></span><span id="page-213-1"></span>+destination

4

Complex Drivers are allowed to access the Communication Manager on the upper layer. The contribution of the lower layer Complex Driver implies for each channel a reference to to the unique handle to identify one certain network handle in the ComM

> CddComMLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

**Figure 3.24: ComM lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the Communication Manager module.

[CddComMLowerLayerChannel](#page-213-2) 1..\* This container contains the network specific parameters.

214 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ComMChannel: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 256

**Multiplicity** 1

**Scope / Dependency**

configuration.

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**No Included Containers**

**Post-Build Variant Value** false

<span id="page-213-0"></span>**3.5.4 Communication Manager**

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Cdd\_00030]**

**SWS Item [ECUC\_Cdd\_00031]**

**Container Name** CddComMLowerLayerChannel **Parent Container** [CddComMLowerLayerContribution](#page-213-1)

**Container Name** CddComMLowerLayerContribution **Parent Container** [CddComStackContribution](#page-199-1)

**Container Name Multiplicity Scope / Dependency**

**Description** This container contains the network specific parameters.

**Type** Reference to [Pdu](#page-176-0)

CddGenericNmLowerLayerChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CddGenericNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

**SWS Item [ECUC\_Cdd\_00032]**

**Multiplicity** 1

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Configuration Parameters**

[CddGenericNmLowerLayer](#page-214-2)

**Included Containers**

[Channel](#page-214-2)

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

<span id="page-214-0"></span>**3.5.5 Generic Network Management**

**SWS Item [ECUC\_Cdd\_00033]**

**SWS Item [ECUC\_Cdd\_00034]**

**Container Name** CddGenericNmLowerLayerChannel **Parent Container** [CddGenericNmLowerLayerContribution](#page-214-1)

**Parent Container** [CddComStackContribution](#page-199-1)

**Container Name** CddGenericNmLowerLayerContribution

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CddComMLowerLayerChannelRef **Parent Container** [CddComMLowerLayerChannel](#page-213-2)

**Type** Symbolic name reference to ComMChannel

tion a reference to the respective NM channel handle.

**Description** Unique handle to identify one certain network. Reference to one of the network handles configured for the ComM.

Complex Drivers are allowed to access the GenericNm module on the upper layer. The contribution of the lower layer Complex Driver implies in each NmChannel configura-

> CddGenericNmLowerLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**Figure 3.25: GenericNm lower layer contribution**

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as the LowerLayer of the Generic NM module.

<span id="page-214-2"></span>5

215 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

1..\* NM Channel specific configuration parameters.

<span id="page-214-1"></span>+destination

4

**Description** This reference points to the unique channel defined by the ComMChannel and

Complex Drivers are allowed to access the SoAd module on the upper layer. The Pdus that are exchanged between the CDD and the SoAd shall be configured. The contribution of the Complex Driver implies a reference to the global Pdu and the definition of a

216 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

HandleId. Figure [3.26](#page-216-1) shows the CDD contribution in the configuration model.

provides access to the unique channel index value in ComMChannelId.

**Description** NM Channel specific configuration parameters.

**Parameter Name** CddGenericNmComMNetworkHandleRef **Parent Container** [CddGenericNmLowerLayerChannel](#page-214-2)

**Type** Symbolic name reference to ComMChannel

**SWS Item [ECUC\_Cdd\_00035]**

**Configuration Parameters**

**Scope / Dependency**

**No Included Containers**

<span id="page-215-0"></span>**3.5.6 Socket Adaptor**

**Multiplicity** 1

**Post-Build Variant Value** false

CddSoAdUpperLayerContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

**SWS Item [ECUC\_Cdd\_00060]**

**Configuration Parameters**

**Included Containers**

**Container Name** CddSoAdUpperLayerContribution **Parent Container** [CddComStackContribution](#page-199-1)

**Container Name Multiplicity Scope / Dependency**

CddComStackContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CddSoAdUpperLayerTxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddSoAdUpperLayerPduRef: EcucReferenceDef

+reference +destination

CddSoAdUpperLayerHandleId: EcucIntegerParamDef

IF: EcucEnumerationLiteralDef

TP: EcucEnumerationLiteralDef

CddSoAdUpperLayerHandleId: EcucIntegerParamDef

the CDD and the standardized BSW module.

the CDD and the standardized BSW module.

CddSoAdUpperLayerPduRef: EcucReferenceDef

+destination

<span id="page-216-0"></span>min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-216-1"></span>+parameter

**Figure 3.26: SoAd contribution**

**Description** Parameters that are necessary for the configuration of a Complex Driver that serves as

[CddSoAdUpperLayerRxPdu](#page-217-0) 0..\* This container specifies Rx PDUs that are exchanged between

[CddSoAdUpperLayerTxPdu](#page-217-1) 0..\* This container specifies Tx PDUs that are exchanged between

217 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

the UpperLayer of the SoAd module.

+reference

+literal

+literal

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

CddSoAdUpperLayerRxPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CddPduRApiType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_Cdd\_00061] Container Name** CddSoAdUpperLayerTxPdu **Parent Container** [CddSoAdUpperLayerContribution](#page-216-0)

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Parent Container** [CddSoAdUpperLayerTxPdu](#page-217-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00064]**

**Parameter Name** CddSoAdUpperLayerHandleId **Parent Container** [CddSoAdUpperLayerTxPdu](#page-217-1)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00063] Parameter Name** CddSoAdUpperLayerPduRef **Parent Container** [CddSoAdUpperLayerTxPdu](#page-217-1)

**Type** Reference to [Pdu](#page-176-0)

**SWS Item [ECUC\_Cdd\_00062] Container Name** CddSoAdUpperLayerRxPdu **Parent Container** [CddSoAdUpperLayerContribution](#page-216-0)

**Scope / Dependency**

**Description** This container specifies Tx PDUs that are exchanged between the CDD and the

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

<span id="page-217-0"></span>5

218 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-217-1"></span>standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

4

**Description** This container specifies Rx PDUs that are exchanged between the CDD and the

standardized BSW module.

**Description** This parameter configures the type of the CDD interface (IF/TP)

TP –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

219 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** withAuto = true

**SWS Item [ECUC\_Cdd\_00065] Parameter Name** CddSoAdUpperLayerPduRef **Parent Container** [CddSoAdUpperLayerRxPdu](#page-217-0)

**Type** Reference to [Pdu](#page-176-0)

**Scope / Dependency**

**SWS Item [ECUC\_Cdd\_00052] Parameter Name** CddPduRApiType

**Parent Container** [CddSoAdUpperLayerRxPdu](#page-217-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Cdd\_00066]**

**Parameter Name** CddSoAdUpperLayerHandleId **Parent Container** [CddSoAdUpperLayerRxPdu](#page-217-0)

**Description** ECU wide unique, symbolic handle for the Pdu.

COM-Stack.

**Range** IF –

The J1939Rm provides a CDD interface with several callout functions. To be able to generate a header file for a CDD that can in turn be included in J1939Rm to make the

**Description** Defines whether the <User>\_AckIndication callback function is implemented.

**Description** Defines whether the <User>\_RequestIndication callback function is implemented.

**Description** Defines whether the <User>\_RequestTimeoutIndication callback function is

<span id="page-219-2"></span>**[TPS\_ECUC\_06093] J1939Rm callback functions** dThe prototypes of the configured J1939Rm callback functions shall be exported to a header file named

220 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

callout prototypes available a J1939Rm CDD contribution is available.

<span id="page-219-1"></span>**SWS Item [ECUC\_Cdd\_00079] Container Name** CddJ1939RmContribution **Parent Container** [CddComStackContribution](#page-199-1) **Description** Contribution of J1939Rm module

**SWS Item [ECUC\_Cdd\_00081] Parameter Name** CddJ1939RmAckIndication **Parent Container** [CddJ1939RmContribution](#page-219-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Cdd\_00080]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Cdd\_00082]**

**Parent Container** [CddJ1939RmContribution](#page-219-1)

**Type** EcucBooleanParamDef

**Parameter Name** CddJ1939RmRequestTimeoutIndication

implemented.

**Parameter Name** CddJ1939RmRequestIndication **Parent Container** [CddJ1939RmContribution](#page-219-1)

<span id="page-219-0"></span>**3.5.7 J1939Rm**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

<apiServicePrefix>\_J1939Rm.h.c*()*

**No Included Containers**

CddSynSynchronizedTimeBaseRef: EcucReferenceDef requiresSymbolicNameValue = true

> CddGlobalTimeDomainId: EcucIntegerParamDef

min = 0 max = 31

+destination

CddGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

CddGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeSlavePduRef: EcucReferenceDef

+reference

+subContainer

<span id="page-220-2"></span><span id="page-220-1"></span>CddComIfUpperLayerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Figure 3.27: Global time contribution**

221 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-220-0"></span>**3.5.8 Global Time Synchronization**

Cdd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

CddGlobalTimeTxPeriod: EcucFloatParamDef

+parameter

min = 0.0

Complex Drivers, which implement Timebase Providers for Global Time Synchroniza-

tion, are allowed to access the StbM to manage the synchronized time-bases.

CddGlobalTimeContribution: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CddGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

Figure [3.27](#page-220-2) shows the CDD contribution in the configuration model.

+container

+subContainer

CddGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CddGlobalTimeMasterPduRef: EcucReferenceDef

+reference

+destination

**Description** Contribution of Global Time modules.

**SWS Item [ECUC\_Cdd\_00068] Container Name** CddGlobalTimeContribution

**Parent Container** [Cdd](#page-196-0)

**Configuration Parameters**

CddComIfUpperLayerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CddGlobalTimeContribution can administrate several global time domains at the same time that in itself form a hierarchy of

is required to have exactly one global time master. This master

required to have at least one time slave. The configured ECU

may or may not exist on the configured ECU.

<span id="page-221-1"></span>may or may not represent a time slave.

exactly one global time master. This master may or may not exist on the configured

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false **Scope / Dependency** scope: local

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Cdd\_00069] Container Name** CddGlobalTimeDomain **Parent Container** [CddGlobalTimeContribution](#page-220-1)

**SWS Item [ECUC\_Cdd\_00071] Parameter Name** CddGlobalTimeDomainId **Parent Container** [CddGlobalTimeDomain](#page-221-0) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Cdd\_00070]**

**Parent Container** [CddGlobalTimeDomain](#page-221-0)

**SWS Item [ECUC\_Cdd\_00072] Container Name** CddGlobalTimeMaster **Parent Container** [CddGlobalTimeDomain](#page-221-0)

**Parameter Name** CddSynSynchronizedTimeBaseRef

**Description** Mandatory reference to the required synchronized time-base.

[CddGlobalTimeMaster](#page-221-1) 0..1 Configuration of the global time master. Each global time domain

[CddGlobalTimeSlave](#page-222-0) 0..1 Configuration of a global time slave. Each global time domain is

**Description** Configuration of the global time master. Each global time domain is required to have

222 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Container Name Multiplicity Scope / Dependency**

ECU.

[CddGlobalTimeDomain](#page-221-0) 1..\* This represents the existence of a CDD global time domain. The

**Description** This represents the existence of a CDD global time domain. The CddGlobalTime

form a hierarchy of domains and sub-domains.

<span id="page-221-0"></span>domains and sub-domains.

Contribution can administrate several global time domains at the same time that in itself

**SWS Item [ECUC\_Cdd\_00074] Parameter Name** CddGlobalTimeTxPeriod **Parent Container** [CddGlobalTimeMaster](#page-221-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Cdd\_00073] Container Name** CddGlobalTimeSlave **Parent Container** [CddGlobalTimeDomain](#page-221-0)

**SWS Item [ECUC\_Cdd\_00075] Container Name** CddGlobalTimeMasterPdu **Parent Container** [CddGlobalTimeMaster](#page-221-1)

**SWS Item [ECUC\_Cdd\_00076]**

**Parameter Name** CddGlobalTimeMasterPduRef **Parent Container** [CddGlobalTimeMasterPdu](#page-222-1)

**Multiplicity** 1

**Included Containers**

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Description** This represents configuration of the TX period. Unit: seconds

[CddGlobalTimeMasterPdu](#page-222-1) 0..1 This container encloses the configuration of the PDU that is

**Description** Configuration of a global time slave. Each global time domain is required to have at

[CddGlobalTimeSlavePdu](#page-223-1) 0..1 This container encloses the configuration of the PDU that is

**Description** This container encloses the configuration of the PDU that is supposed to contain the

**Description** This represents the reference to the Pdu taken to transmit the global time information.

5

223 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

global time information.

information.

supposed to contain the global time information.

<span id="page-222-0"></span>using Pdus for carrying timeSync information.

least one time slave. The configured ECU may or may not represent a time slave.

supposed to contain the global time information.

<span id="page-222-1"></span>using Pdus for carrying timeSync information.

Please note that the configuration of CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are using Pdus for carrying timeSync

The global time master of a global time domain is the sender of this Pdu.

Please note that the configuration of CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are

Please note that the configuration of CddGlobalTimeMasterPdu is optional and shall only be used for Complex Drivers that are

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

4

**Description** This container encloses the configuration of the PDU that is supposed to contain the

**Description** This represents the reference to the Pdu taken to transmit the global time information. All the time slaves are supposed to receive the Pdu.

<span id="page-223-0"></span>**3.6 EcuM configuration to initialize post-build capable BSW Mod-**

The EcuMDriverInitItem contains EcuMModuleRef references to configurations [\(](#page-109-0) [EcucModuleConfigurationValues](#page-109-0)) of module instances which shall be initialized

[EcucModuleConfigurationValues](#page-109-0) may contain [VariationPoint](#page-314-0)s. In order to initialize a post-build capable BSW module the reference in the [VariationPoint](#page-314-0) to the [PostBuildVariantCriterion](#page-303-1) with the right [PostBuildVariantCriteri-](#page-304-1)

Which [PredefinedVariant](#page-304-2)s exist is defined by [EcucPostBuildVariants](#page-169-2) as de-

224 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Please note that the configuration of CddGlobalTimeSlavePdu is optional and shall only be used for Complex Drivers that are using Pdus for carrying timeSync information.

<span id="page-223-1"></span>global time information.

**Multiplicity** 1

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

**ules**

scribed in section [3.3.3.](#page-169-0)

by EcuM.

**Multiplicity** 1

**Post-Build Variant Value** false **Scope / Dependency** scope: local

**Post-Build Variant Value** false **Scope / Dependency** scope: local

**SWS Item [ECUC\_Cdd\_00077] Container Name** CddGlobalTimeSlavePdu **Parent Container** [CddGlobalTimeSlave](#page-222-0)

**SWS Item [ECUC\_Cdd\_00078] Parameter Name** CddGlobalTimeSlavePduRef **Parent Container** [CddGlobalTimeSlavePdu](#page-223-1)

[onValue](#page-304-1) shall be used (see section [2.4.7\)](#page-143-0).

**Type** Reference to [CddComIfUpperLayerRxPdu](#page-212-0)

**Type** Reference to [CddComIfUpperLayerTxPdu](#page-211-2)

<span id="page-224-0"></span>**3.7 Optional reporting of Production Errors and Extended Produc-**

The reporting of Production errors from any BSW Module to the Dem is configurable (see figure [2.16](#page-79-0) for an example). The respective [EcucReferenceDef](#page-72-0)s with the attribute [requiresSymbolicNameValue](#page-71-2) set to true from the reporting module to the

<span id="page-224-3"></span>**[TPS\_ECUC\_02143] Optional configuration of Production Error and Extended Production Error reporting** dThe configuration of Production Error and Extended Production Error reporting is optional for the reporting BSW module. Due to further functional requirements in the reporting BSW Module it may still be required to detect the Production Error or Extended Production Error and behave accordingly, even when the

Another possibility is to configure and report the Production Error or Extended Production Error to the Dem and then filter inside the Dem configuration the behavior for this

Typically the time related parameters in AUTOSAR are given as float values. Nevertheless for some parameters the unit [ticks] is required. The advantage of having ticks in the ECU configuration is that the final value is already known before the code generator is called. Otherwise it depends on the implementer of the code generator what

<span id="page-224-2"></span>**[TPS\_ECUC\_08010] Ticks in the Ecuc Parameter Value description** dAn error shall be generated if the generated number of ticks with the current main cycle does not

225 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-224-1"></span>**3.8 Converting time parameters of main functions to ticks**

**tion Errors**

final value is calculated.

match the desired timing.c*()*

DemEventParameter are optional.

reporting to the Dem is not configured.c*()*

DemEventParameter such that it will not have an effect.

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

min = 0 max = 4294967295

min = 0 max = 255

min = 0 max = 255

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255

<span id="page-225-0"></span>**3.9 Clock Tree Configuration**

erties independent of the hardware.

McuModuleConfiguration: EcucParamConfContainerDef

Mcu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

+container

Hz) is provided.

know the actual hardware specific parameters.

In the standardized ECU Configuration Parameter Definition only HW independent parameters can be specified. Since the clock tree is highly HW dependent the MCU clock reference point has been introduced which allows an abstract description of clock prop-

Thus the details of the clock tree configuration shall be hardware/vendor specific additions to the MCU Driver Configuration added by the implementor of the MCU Driver. This means, that other drivers (possibly vendor specific), such as CAN Driver, need a mechanism to derive the correct settings for their timing registers, since they do not

The MCU module defines a container [McuClockReferencePoint](#page-226-0) (multiplicity 1..\*). In this container a parameter McuClockReferencePointFrequency (type float, in

> McuRamSectorSettingConf: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 3.28: MCU Setting**

226 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

+subContainer

+subContainer

+subContainer

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

McuClockSettingConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**SWS Item [ECUC\_Mcu\_00174] Container Name** McuClockReferencePoint **Parent Container** McuClockSettingConfig

**SWS Item [ECUC\_Mcu\_00175]**

**Type** EcucFloatParamDef

**Parent Container** [McuClockReferencePoint](#page-226-0)

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

further by setting local prescalers and dividers.

that can be connected physically to that peripheral.

defined.

**Parameter Name** McuClockReferencePointFrequency

**Description** This container defines a reference point in the Mcu Clock tree. It defines the frequency

**Description** This is the frequency for the specific instance of the McuClockReferencePoint container. It shall be given in Hz.

**Link time** –

The ECU integrator and/or MCU configuration/generation tool need to derive from those required output frequencies - together with other parameters such as input clock frequency - how its internal settings for prescalers, muxes, etc. need to be configured.

The users of clock frequencies (e.g. CanDrv, LinDrv, PWM) define in their configuration a reference to the container [McuClockReferencePoint](#page-226-0) that allows them to select which input clock they choose. In that container the modules generator will find the frequency to use as input frequency (value of parameter McuClockReference-PointFrequency). The users of clock frequencies might need to adjust the clock

The configuration editor for the peripheral module (i.e. CanDrv configuration editor) can support the integrator by only allowing a selection of those clock reference points

The design guideline is that all settings until the MCU clock reference point are under the responsibility of the MCU Driver (see figure [3.29\)](#page-227-0). Further adjustments on the clock

227 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

frequency are under the responsibility of the specific user peripheral's driver.

<span id="page-226-0"></span>which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is used), there is one frequency to be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-227-0"></span>**Figure 3.29: Clocktree example**

228 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

BSW Module Vendor-Specific Configuration Parameter Definition

Basic Software Module Developer

0..1

<span id="page-228-0"></span>**4 Rules to follow in different configuration activities**

chapter 3.6.1.3).

**ized module definitions**

<span id="page-228-2"></span>AUTOSAR Standardized ECU Configuration Parameter Definition

breviated StMD in this chapter) is depicted in figure [4.1.](#page-228-2)

Basic Software Designer

specific containers and references (marked with red color).

This chapter defines rules relevant for the relation between standardized module definitions and vendor specific module definitions, rules for building the base ECU configuration Value description and rules for configuration editors. The generation of the base ECU configuration Value description as a part of the ECU configuration process is explained in the AUTOSAR Methodology ( [\[2\]](#page-13-1), chapter 2.7.3 and

<span id="page-228-1"></span>**4.1 Deriving vendor specific module definitions from standard-**

The basic relationship between the Vendor Specific Module Definition (abbreviated with VSMD in this chapter) and Standardized Module Definition (ab-

> Define Vendor Specific Module Definition

**Figure 4.1: Generating Vendor Specific Module Definitions (per module)**

Please note that also a pure VSMD which has no counterpart in the StMD is allowed to exist. Vendor specific parameters/containers/references with no relationship to StMD may also be available in a VSMD. Figure [4.2](#page-229-0) shows an example with pure vendor

229 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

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

pure vendor specific container

CanIf

CanDrv

**Example 4.1 <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

CanIfDriverRef

DEST-REF

CanGeneral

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

230 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/CanDrv/CanGeneral**</DESTINATION-REF>**

STMD VSMD

Refine

Refine

<span id="page-229-1"></span>In example [4.1](#page-229-1) the StMD of the two modules of figure [4.2](#page-229-0) is defined.

VendorX/CanIf

VendorY/CanDrv

<span id="page-229-0"></span>**Figure 4.2: Relation between STMD and VSMD**

AUTOSAR CP R23-11

DEST-REF (2)

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

<span id="page-230-0"></span>specific container CanDrvTrcvContainer has been introduced.

In Example [4.2](#page-230-0) the VSMD of a CanDrv implementation is shown. Here a vendor

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/CanDrv/CanGeneral**</DESTINATION-REF>**

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ VendorY/CanDrv/CanTrcvChannel**</DESTINATION-REF>**

In Example [4.3](#page-230-1) the VSMD of a CanIf implementation is shown. The implicitly refined reference CanIfDriverRef still has the DESTINATION-REF in the VSMD pointing to

Additionally the pure vendor specific reference CanIfTrcvRef has been introduced which points to the vendor specific container CanDrvTrcvContainer using the

231 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-230-1"></span>DESTINATION-REF with a fully qualified vendor specific short-name path.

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

**<ELEMENTS>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS> </ECUC-MODULE-DEF>**

*[ECUC\\_00002\)](#page-246-19)*

*[00086\)](#page-247-1)*

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**CanDrv**</SHORT-NAME>**

CanDrv**</REFINED-MODULE-DEF-REF>**

**<SHORT-NAME>**CanGeneral**</SHORT-NAME>**

**<SHORT-NAME>**CanTrcvChannel**</SHORT-NAME>**

**<ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF> <ECUC-PARAM-CONF-CONTAINER-DEF>**

**</ECUC-PARAM-CONF-CONTAINER-DEF>**

conforms to its AUTOSAR specification.c*()*

[figVariant](#page-31-6) in the StMD.c*()*

begins with "/VendorY/Can".c*()*

**<REFINED-MODULE-DEF-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

<span id="page-231-0"></span>**[TPS\_ECUC\_06038] Rules to validate a BSW module implementation** dThe following rules shall be checked by tools that validate whether a SW module implementation

<span id="page-231-3"></span>• **[TPS\_ECUC\_01001] [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of modules in the VSMD** dThe [lowerMultiplicity](#page-44-1) of the module in the VSMD shall be equal or bigger to what is defined in the StMD. The [upperMultiplic](#page-45-0)[ity](#page-45-0) of that module shall be equal or less to what is defined in the StMD. StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult.c*[\(RS\\_-](#page-246-19)*

<span id="page-231-1"></span>• **[TPS\_ECUC\_06001] [shortName](#page-305-0) of a VSMD module** dThe [shortName](#page-305-0) of a VSMD module shall be the same as the [shortName](#page-305-0) of the StMD.c*[\(RS\\_ECUC\\_-](#page-247-1)*

<span id="page-231-2"></span>• **[TPS\_ECUC\_06049] Restriction of [supportedConfigVariant](#page-31-6)s in the VSMD** dThe supported [EcucModuleDef](#page-31-1).[supportedConfigVariant](#page-31-6) shall be restricted in the VSMD to the actually supported configuration variants of this implementation. This can be a subset of the [EcucModuleDef](#page-31-1).[supportedCon-](#page-31-6)

• **[TPS\_ECUC\_06003] Package structure of the VSMD** dThe package structure of the VSMD has to be different than "/AUTOSAR/EcucDefs/" so that it is possible to distinguish the standardized from the vendor specific module definitions. Example [4.4](#page-232-0) shows the difference between the VSMD and StMD. The package structure of the vendor specific CanIf module definition begins with "/VendorX/- CanIf" and the package structure of the vendor specific CanDrv module definition

<span id="page-231-4"></span>• **[TPS\_ECUC\_06015] DESTINATION-REF in the VSMD** dThe DESTINATION-REF in the VSMD shall point to the standardized AUTOSAR short-name path (e.g. /AUTOSAR/EcucDefs/Can/CanController) if the reference definition has an

232 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

STMD counterpart. In this case the vendor specific short-name path (e.g. /VendorX/Can) shall not be used. Example [4.4](#page-232-0) shows a DESTINATION-REF from the CanIf module provided from VendorX to the CanDrv module provided by VendorY. The DESTINATION-REF content is not changed from "/AUTOSAR/EcucDefs/..."

<span id="page-232-1"></span>• **[TPS\_ECUC\_06046] Vendor specific reference definition with no counterpart in the STMD** dA pure vendor specific reference definition (which has no

In either case it is possible to use the fully qualified vendor specific short-name path for the DESTINATION-REF. Only for the first option (reference to standardized container) it is alternatively possible to use the standardized AUTOSAR

**–** to a standardized container (has a counterpart in the STMD) or

in the VSMD.c*()*

short-name path.c*()*

<span id="page-232-0"></span>**Example 4.4**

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

233 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**<DESTINATION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Can/CanGeneral**</DESTINATION-REF>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<ECUC-MODULE-DEF>**

**<CONTAINERS>**

**<REFERENCES>**

**</REFERENCES>**

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</CONTAINERS> </ECUC-MODULE-DEF> <ECUC-MODULE-DEF>**

**<CONTAINERS>**

**</CONTAINERS>**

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

For all [EcucContainerDef](#page-35-0)s and [EcucParameterDef](#page-56-0)s and [EcucAbstractRef-](#page-70-1)

234 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-233-0"></span>• **[TPS\_ECUC\_06007] Elements defined in the StMD shall be present in the VSMD** dElements defined in the StMD shall be present in the VSMD and shall

[erenceDef](#page-70-1)s defined within the [EcucModuleDef](#page-31-1) in the StMD, it holds:

CanIf VendorX XML:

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

**<PARAMETERS> <!-- ... --> </PARAMETERS>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

CanDrv VendorY XML:

**<AR-PACKAGE>**

**<ELEMENTS>**

not be omitted, even if the [upperMultiplicity](#page-45-0) of an element in the VSMD is

<span id="page-234-0"></span>• **[TPS\_ECUC\_06008] [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of elements in the VSMD** dThe [lowerMultiplicity](#page-44-1) of an element in the VSMD shall be bigger or equal and the [upperMultiplicity](#page-45-0) shall be equal or less

StMD lowerMult ≤ VSMD lowerMult ≤ VSMD upperMult ≤ StMD upperMult.c*()*

<span id="page-234-2"></span>• **[TPS\_ECUC\_08006] The value of the [EcucContainerDef](#page-35-0).[multiplicity-](#page-35-2)[ConfigClass](#page-35-2) attribute in the VSMD in case it is defined in the StMD** dIf the [multiplicityConfigClass](#page-35-2) attribute of an [EcucContainerDef](#page-35-0) is defined in the StMD and its [upperMultiplicity](#page-45-0) is greater than [lowerMulti](#page-44-1)[plicity](#page-44-1), [multiplicityConfigClass](#page-35-2).[configClass](#page-50-0) for each [multiplic](#page-35-2)[ityConfigClass](#page-35-2).[configVariant](#page-50-1) in the VSMD shall be the same or higher (where [PreCompile](#page-51-3) is considered to be the lowest and [PostBuild](#page-51-5) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-31-6) of the corresponding [EcucModuleDef](#page-31-1).c

<span id="page-234-3"></span>• **[TPS\_ECUC\_08036] The value of the [EcucParameterDef](#page-56-0).[valueCon](#page-48-0)[figClass](#page-48-0) and the [EcucAbstractReferenceDef](#page-70-1).[valueConfigClass](#page-48-0) attributes in the VSMD in case they are not defined in the StMD** dIf the [value-](#page-48-0)[ConfigClass](#page-48-0) attribute for an [EcucParameterDef](#page-56-0) or an [EcucAbstractRe](#page-70-1)[ferenceDef](#page-70-1) is not defined in the StMD, it shall be defined in the VSMD for all

<span id="page-234-4"></span>• **[TPS\_ECUC\_08037] The value of the [EcucParameterDef](#page-56-0).[multiplicity-](#page-47-3)[ConfigClass](#page-47-3) and the [EcucAbstractReferenceDef](#page-70-1).[multiplicityCon](#page-47-3)[figClass](#page-47-3) attributes in the VSMD in case they are not defined in the StMD** dIf the [multiplicityConfigClass](#page-47-3) attribute for an [EcucParameterDef](#page-56-0) or an [EcucAbstractReferenceDef](#page-70-1) is not defined in the StMD, it shall be defined in the VSMD for all [EcucParameterDef](#page-56-0)s and [EcucAbstractReferenceDef](#page-70-1)s.c

<span id="page-234-5"></span>• **[TPS\_ECUC\_08038] The value of the [EcucParameterDef](#page-56-0).[valueCon](#page-48-0)[figClass](#page-48-0) and the [EcucAbstractReferenceDef](#page-70-1).[valueConfigClass](#page-48-0) attributes in the VSMD in case they are defined in the StMD** dIf the [valueCon](#page-48-0)[figClass](#page-48-0) attribute for an [EcucParameterDef](#page-56-0) or an [EcucAbstractRefer](#page-70-1)[enceDef](#page-70-1) is defined in the StMD, [valueConfigClass](#page-48-0).[configClass](#page-50-0) for each [valueConfigClass](#page-48-0).[configVariant](#page-50-1) in the VSMD shall be the same or higher

235 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[EcucParameterDef](#page-56-0)s and [EcucAbstractReferenceDef](#page-70-1)s.c*()*

<span id="page-234-1"></span>**[TPS\_ECUC\_08005] The value of the [EcucContainerDef](#page-35-0).[multiplicity-](#page-35-2)[ConfigClass](#page-35-2) attribute in the VSMD in case it is not defined in the StMD** dIf the [multiplicityConfigClass](#page-35-2) attribute of an [EcucContainerDef](#page-35-0) is not defined in the StMD, it shall be defined in the VSMD for all [EcucContainerDef](#page-35-0)s that have [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1). This in-

set to 0.c*[\(RS\\_ECUC\\_00002,](#page-246-19) [RS\\_ECUC\\_00055,](#page-246-6) [RS\\_ECUC\\_00070\)](#page-246-7)*

cludes vendor specific [EcucContainerDef](#page-35-0)s.c*()*

than in the StMD:

*()*

*()*

(where [PreCompile](#page-51-3) is considered to be the lowest and [PostBuild](#page-51-5) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVariant](#page-31-6) of the corresponding [EcucModuleDef](#page-31-1).c

<span id="page-235-3"></span>• **[TPS\_ECUC\_08039] The value of the [EcucParameterDef](#page-56-0).[multiplicity-](#page-47-3)[ConfigClass](#page-47-3) and the [EcucAbstractReferenceDef](#page-70-1).[multiplicityCon](#page-47-3)[figClass](#page-47-3) attributes in the VSMD in case they are defined in the StMD** dIf the [multiplicityConfigClass](#page-47-3) attribute for an [EcucParameterDef](#page-56-0) or an [Ecu](#page-70-1)[cAbstractReferenceDef](#page-70-1) is defined in the StMD, [multiplicityConfig-](#page-47-3)[Class](#page-47-3).[configClass](#page-50-0) for each [multiplicityConfigClass](#page-47-3).[configVari](#page-50-1)[ant](#page-50-1) in the VSMD shall be the same or higher (where [PreCompile](#page-51-3) is considered to be the lowest and [PostBuild](#page-51-5) the highest) as in the StMD with respect to the selected subset defined by the actually implemented [supportedConfigVari-](#page-31-6)

<span id="page-235-0"></span>• **[TPS\_ECUC\_08021] The value of the [EcucModuleDef](#page-31-1).[postBuildVari](#page-31-4)[antSupport](#page-31-4) attribute in the VSMD in case it is not defined in the StMD** dIf the [postBuildVariantSupport](#page-31-4) attribute for an [EcucModuleDef](#page-31-1) is not defined in the StMD, the corresponding VSMD can set it to either false or true.c

<span id="page-235-4"></span>• **[TPS\_ECUC\_08041] The value of the [EcucModuleDef](#page-31-1).[postBuildVari](#page-31-4)[antSupport](#page-31-4) attribute in the VSMD in case it set to false in the StMD** dIf the [postBuildVariantSupport](#page-31-4) attribute for an [EcucModuleDef](#page-31-1) is set to false,

This means that if the value of the [postBuildVariantSupport](#page-31-4) attribute for one BSW module is set to false in the StMD, this BSW module does not support

<span id="page-235-5"></span>• **[TPS\_ECUC\_08042] The value of the [EcucModuleDef](#page-31-1).[postBuildVari](#page-31-4)[antSupport](#page-31-4) attribute in the VSMD in case it is set to true in the StMD** dIf the [postBuildVariantSupport](#page-31-4) attribute for an [EcucModuleDef](#page-31-1) is set to

This means that if the value of the [postBuildVariantSupport](#page-31-4) attribute for one BSW module is set to true in the StMD, this BSW module supports variation

<span id="page-235-1"></span>• **[TPS\_ECUC\_08025] The value of the [EcucContainerDef](#page-35-0).[postBuildVari](#page-36-0)[antMultiplicity](#page-36-0) attribute in the VSMD in case it is not defined in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantMultiplicity](#page-36-0) attribute of an [EcucContainerDef](#page-35-0) in this [EcucModuleDef](#page-31-1) in the StMD is not defined, it shall be defined in the VSMD for all [EcucContainerDef](#page-35-0)s that have [upperMultiplicity](#page-45-0) greater than [low](#page-44-1)[erMultiplicity](#page-44-1). This includes vendor specific [EcucContainerDef](#page-35-0)s.c*()*

<span id="page-235-2"></span>• **[TPS\_ECUC\_08026] The value of the [EcucContainerDef](#page-35-0).[postBuildVari](#page-36-0)[antMultiplicity](#page-36-0) attribute in the VSMD in case it is set to false in the**

236 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

true, the corresponding VSMD can set it to either false or true.c*()*

points bound at post-build time which may or may not be used.

[ant](#page-31-6) of the corresponding [EcucModuleDef](#page-31-1).c*()*

the corresponding VSMD shall also set it to false.c*()*

variation points bound at post-build time.

*()*

*()*

**StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantMultiplicity](#page-36-0) attribute of an [EcucContainerDef](#page-35-0) in this [EcucModuleDef](#page-31-1) in the StMD is set to false, the corresponding VSMD may

<span id="page-236-0"></span>• **[TPS\_ECUC\_08027] The value of the [EcucContainerDef](#page-35-0).[postBuildVari](#page-36-0)[antMultiplicity](#page-36-0) in the VSMD in case it is set to true in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [post-](#page-36-0)[BuildVariantMultiplicity](#page-36-0) attribute of an [EcucContainerDef](#page-35-0) in this [EcucModuleDef](#page-31-1) in the StMD is set to true, the corresponding VSMD shall

<span id="page-236-1"></span>• **[TPS\_ECUC\_08028] The value of the [EcucParameterDef](#page-56-0).[postBuildVari](#page-47-0)[antMultiplicity](#page-47-0) and the [EcucAbstractReferenceDef](#page-70-1).[postBuild-](#page-47-0)[VariantMultiplicity](#page-47-0) attributes in the VSMD in case they are not defined in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantMultiplicity](#page-47-0) for an [EcucParam](#page-56-0)[eterDef](#page-56-0) or an [EcucAbstractReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-56-0)s and [EcucAbstractReferenceDef](#page-70-1)s that have [upperMultiplicity](#page-45-0) greater than [lowerMultiplicity](#page-44-1). This includes vendor specific [EcucParameter-](#page-56-0)

<span id="page-236-2"></span>• **[TPS\_ECUC\_08029] The value of the [EcucParameterDef](#page-56-0).[postBuild-](#page-47-2)[VariantValue](#page-47-2) and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVari](#page-47-2)[antValue](#page-47-2) attributes in the VSMD in case they are not defined in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantValue](#page-47-2) for an [EcucParameterDef](#page-56-0) or an [EcucAbstrac](#page-70-1)[tReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the StMD is not defined, it shall be defined in the VSMD for all [EcucParameterDef](#page-56-0)s and [EcucAbstractRefer](#page-70-1)[enceDef](#page-70-1)s. This includes vendor specific [EcucParameterDef](#page-56-0)s and [EcucAb-](#page-70-1)

<span id="page-236-3"></span>• **[TPS\_ECUC\_08030] The value of the [EcucParameterDef](#page-56-0).[postBuild-](#page-47-2)[VariantValue](#page-47-2) and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVari](#page-47-2)[antValue](#page-47-2) attributes in the VSMD in case they are set to false in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantValue](#page-47-2) for an [EcucParameterDef](#page-56-0) or an [EcucAbstrac](#page-70-1)[tReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the StMD is set to false, the cor-

<span id="page-236-4"></span>• **[TPS\_ECUC\_08031] The value of the [EcucParameterDef](#page-56-0).[postBuildVari](#page-47-0)[antMultiplicity](#page-47-0) and the [EcucAbstractReferenceDef](#page-70-1).[postBuild-](#page-47-0)[VariantMultiplicity](#page-47-0) attributes in the VSMD in case they are set to false in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantMultiplicity](#page-47-0) for an [EcucParam](#page-56-0)[eterDef](#page-56-0) or an [EcucAbstractReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the

237 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

responding VSMD may set it to either false or true.c*()*

set it to either false or true (if [\[constr\\_5506\]](#page-37-2) is fulfilled).c*()*

[Def](#page-56-0)s and [EcucAbstractReferenceDef](#page-70-1)s.c*()*

[stractReferenceDef](#page-70-1)s.c*()*

also set it to true.c*()*

StMD is set to false, the corresponding VSMD may set it to either false or

<span id="page-237-1"></span>• **[TPS\_ECUC\_08032] The value of the [EcucParameterDef](#page-56-0).[postBuild-](#page-47-2)[VariantValue](#page-47-2) and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVari](#page-47-2)[antValue](#page-47-2) attributes in the VSMD in case they are set to true in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantValue](#page-47-2) for an [EcucParameterDef](#page-56-0) or an [EcucAbstrac](#page-70-1)[tReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the StMD is set to true, the corre-

<span id="page-237-2"></span>• **[TPS\_ECUC\_08033] The value of the [EcucParameterDef](#page-56-0).[postBuildVari](#page-47-0)[antMultiplicity](#page-47-0) and the [EcucAbstractReferenceDef](#page-70-1).[postBuild-](#page-47-0)[VariantMultiplicity](#page-47-0) attributes in the VSMD in case they are set to true in the StMD** dIf the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) is set to true and the [postBuildVariantMultiplicity](#page-47-0) for an [EcucParameter-](#page-56-0)[Def](#page-56-0) or an [EcucAbstractReferenceDef](#page-70-1) in this [EcucModuleDef](#page-31-1) in the StMD

• **[TPS\_ECUC\_01034] ShortName of elements in the VSMD that are taken over from the StMD** dElements taken over from the StMD to the VSMD shall use exactly the same [shortName](#page-305-0), since the short name identifies the element. This

<span id="page-237-5"></span>• **[TPS\_ECUC\_01035] UUID of elements in the VSMD that are taken over from the StMD** dElements taken over from the StMD to the VSMD shall have unique [uuid](#page-297-3) in each Value description. Thus a new [uuid](#page-297-3) might be generated when

<span id="page-237-3"></span>• **[TPS\_ECUC\_01005] Origin attribute of parameters in the VSMD that are taken over from the StMD** dThe [origin](#page-47-4) attribute shall not be changed for any parameter taken over from the StMD, even when attributes of the parameter are

• **[TPS\_ECUC\_01006] DefaultValues of parameters in the VSMD** dThe de-

<span id="page-237-4"></span>• **[TPS\_ECUC\_01007] min, max values of parameters in the VSMD** dThe min values specified in the VSMD shall be bigger or equal, the max value shall be

c*()* StMD minValue ≤ VSMD minValue ≤ VSMD maxValue ≤ StMD maxValue.

<span id="page-237-0"></span>• **[TPS\_ECUC\_06045] min, max values of parameters in the VSMD in case that the min or max value in the StMD is set to infinite** dIf the min value equals *-inf* or the max value equals *inf* in the StMD the min/max values in the VSMD shall be replaced with the actually supported min/max values for this implementation.c

• **[TPS\_ECUC\_01009] Calculation of derived parameters in the StMD may change in the VSMD** dFor derived parameters defined in the StMD, the values

238 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

faultValue attribute may be changed (or added, if missing).c*()*

less or equal than the corresponding value specified in the StMD:

is set to true, the corresponding VSMD shall also set it to true.c*()*

holds for container definitions and individual parameters.c*()*

sponding VSMD shall also set it to true.c*()*

taking over an element.c*()*

modified in the VSMD.c*()*

*()*

true.c*()*

of the [calculationFormula](#page-86-2) and calculationLanguage may change in the

<span id="page-238-0"></span>• **[TPS\_ECUC\_01011] Vendor specific [choice](#page-40-1)s in [EcucChoiceContain](#page-40-0)[erDef](#page-40-0)s** dAdditional vendor specific [choice](#page-40-1)s (i.e. aggregated [EcucParam-](#page-38-0)[ConfContainerDef](#page-38-0)s) may be added to [EcucChoiceContainerDef](#page-40-0)s in the

<span id="page-238-1"></span>• **[TPS\_ECUC\_01013] Vendor specific [destination](#page-73-2)s in [EcucChoiceRef](#page-73-1)[erenceDef](#page-73-1)s** dAdditional vendor specific references may be added for [Ecuc-](#page-73-1)

<span id="page-238-2"></span>• **[TPS\_ECUC\_01014] Addition of vendor specific parameter definitions, container definitions and references** dAdditional vendor specific parameter definitions, container definitions and references shall be added to the VSMD according

<span id="page-238-3"></span>• **[TPS\_ECUC\_01015] Origin attribute in vendor specific elements** dThe [ori](#page-47-4)[gin](#page-47-4) attribute of vendor specific additional elements shall contain the name of the

• **[TPS\_ECUC\_02084] Addition of vendor specific [EcucEnumerationLiter](#page-66-1)[alDef](#page-66-1)s to an [EcucEnumerationParamDef](#page-65-1) from the StMD** dFor an [EcucEnu](#page-65-1)[merationParamDef](#page-65-1) from the StMD there can be additional [EcucEnumera](#page-66-1)[tionLiteralDef](#page-66-1)s added in the VSMD if the [scope](#page-45-3) of the [EcucEnumera-](#page-65-1)

<span id="page-238-4"></span>• **[TPS\_ECUC\_05002] Creation of VSMD from the StMD** dInduce VSMD into the StMD in a simplified manner, so that the configuration can be carried out without

<span id="page-238-5"></span>• **[TPS\_ECUC\_05003] [desc](#page-297-0) field of parameters in VSMD** dThe [desc](#page-297-0) in VSMD can be used to specify detailed information about the respective parameter.c

<span id="page-238-6"></span>• **[TPS\_ECUC\_02134] [requiresIndex](#page-47-5) setting in the VSMD** dThe [re-](#page-47-5)

<span id="page-238-7"></span>• **[TPS\_ECUC\_02137] [EcucValidationCondition](#page-102-1)s from the StMD shall be taken over to the VSMD.** dIf the StMD defines any [ecucValidationCond](#page-44-3)s

<span id="page-238-8"></span>• **[TPS\_ECUC\_02138] Addition of vendor specific [EcucValidationCondi](#page-102-1)[tion](#page-102-1)s** dAdditional [ecucValidationCond](#page-44-3)s may be added to the VSMD. Semantically they shall provide more restrictive validation conditions than the ones

Figure [4.3](#page-240-0) shows an overview about rules, which shall be checked by tools that validate whether a SW module implementation conforms to its AUTOSAR specification. In this

239 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ChoiceReferenceDef](#page-73-1)s in the VSMD.c*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

to the alphabetical order.c*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

vendor that defines the element.c*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

[quiresIndex](#page-47-5) setting may be changed in the VSMD.c*()*

VSMD.c*()*

VSMD.c*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

[tionParamDef](#page-65-1) is [local](#page-45-5).c*()*

*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

defined in the StMD.c*()*

any disarray.c*[\(RS\\_ECUC\\_00002\)](#page-246-19)*

they shall be taken to the VSMD.c*()*

example three parameters are defined in the StMD.

The multiplicity in each of these parameter definitions specifies how often a parameter is allowed to occur in the ECU Configuration Value description. In the VSMD optional elements (with [lowerMultiplicity](#page-44-1) = 0) shall be present, but the [lowerMulti](#page-44-1)[plicity](#page-44-1) and [upperMultiplicity](#page-45-0) may be set to 0, as it happens with parameter A (1). The [lowerMultiplicity](#page-44-1) of parameters in the VSMD shall be bigger or equal than in the StMD (1, 2, 3). The [upperMultiplicity](#page-45-0) of parameters in the VSMD shall be equal (2) or less (1, 3) than in the StMD. New vendor specific parameters may

The VSMD defines which parameters are available in which container and what kind of

<span id="page-239-0"></span>**[TPS\_ECUC\_06009] Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero** dIf the [upperMultiplicity](#page-45-0) of a parameter definition in the VSMD is 0, the parameter may be omitted in the parameter Value description. If such a parameter exists in the param-

<span id="page-239-1"></span>**[TPS\_ECUC\_06010] Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero** dIf the [lowerMultiplicity](#page-44-1) of a parameter definition is bigger than 0, the pa-

<span id="page-239-3"></span>**[TPS\_ECUC\_06011] Missing parameters in the Ecuc Parameter Value description**

<span id="page-239-4"></span>**[TPS\_ECUC\_06012]Parameters without parameter definitions in the Ecuc Parameter Value description** dIf Parameters without parameter definitions exist this shall be

<span id="page-239-2"></span>**[TPS\_ECUC\_06013] Number of parameters in the Ecuc Parameter Value description** dThe number of parameters in the ECUC Value description shall not exceed the [upperMultiplicity](#page-45-0) of the parameter definition in the VSMD (7).c*[\(RS\\_ECUC\\_-](#page-246-8)*

240 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

eter Value description it shall be ignored by the tool (5).c*[\(RS\\_ECUC\\_00082\)](#page-246-8)*

rameter shall exist in the parameter Value description (6).c*[\(RS\\_ECUC\\_00082\)](#page-246-8)*

dMissing parameters shall be detected by tools (8).c*()*

reported latest during code generation (9).c*()*

*[00082\)](#page-246-8)*

also be added in the VSMD (4).

restrictions are to be respected.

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

specific ones.

Param A 0..1

Param B 1..1

Param C 0..\*

**<SHORT-NAME>**ClockRate**</SHORT-NAME> <ORIGIN>**AUTOSAR\_ECUC**</ORIGIN>**

**<ORIGIN>**VendorXYZ\_v1.3**</ORIGIN>**

**<SHORT-NAME>**VendorExtensionEnabled**</SHORT-NAME>**

Standardized MD VSMD

Container

<span id="page-240-1"></span>Example [4.5](#page-240-1) depicts the usage of VSMD in case of parameter definition.

<span id="page-240-2"></span>Example [4.6](#page-240-2) depicts the usage of VSMD in case of parameter description.

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/VendorXY/Mcu/ McuGeneralConfiguration/ClockRate**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/VendorXY/Mcu/

McuGeneralConfiguration/VendorExtensionEnabled**</DEFINITION-REF>**

In case of a CDD module the configuration parameters for the VSMD of CDD do not specify any configuration class. It is up to the implementor of the specific CDD to define the configuration class for all configuration parameters - standardized and vendor

241 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Param A 0..0 Param B 1..1

1

2

3

4

<span id="page-240-0"></span>**Figure 4.3: Relation between standardized module definition and vendor specific module**

Param C 0..255

Param D 1..1

AUTOSAR CP R23-11

Container

<span id="page-241-1"></span>**[TPS\_ECUC\_02139] Definition of configuration classes for all CDD configuration parameters and references** dFor the CDD module the standardized configuration parameters do not specify any configuration class. It is up to the implementor of the specific CDD module to define the configuration class for all configuration parameters

<span id="page-241-2"></span>**[TPS\_ECUC\_02144] Definition of supported config variants for CDD** dFor the CDD module the standardized configuration does not specify any supported configuration variants. It is up to the implementor of the specific CDD module to define the configu-

The AUTOSAR Methodology ( [\[2\]](#page-13-1), chapter 2.7.3 and chapter 3.6.1.3) defines the activity how to generate the base ECU configuration Value description. The following rules

• **[TPS\_ECUC\_01016] Generation of instances for mandatory definitions** dFor mandatory containers, parameters and references (i.e. with [lowerMultiplic](#page-44-1)[ity](#page-44-1) > 0 in their definition) at least the number of instances defined by the [low-](#page-44-1)

E.g. the configuration of a CAN controller may contain the configuration of one or more hardware objects, depending on the hardware. The configuration of hardware objects is done in a subcontainer. Since at least one hardware object is always present, one instance of this subcontainer always has to be present and shall be generated together with the enclosing container for the CAN controller.

• **[TPS\_ECUC\_01017] Generation of instances for optional definitions** dFor optional containers, parameters and references (i.e. with [lowerMultiplicity](#page-44-1)

E.g. the configuration may contain the definition of RX PDUs in a subcontainer. One subcontainer instance is defined for each PDU received. Since there may be no RX PDUs, it is well possible that no container instance needs to be generated.

• **[TPS\_ECUC\_01018] Generation of instances for container definitions with variable multiplicity** dFor containers with variable multiplicity (i.e. [lowerMul](#page-44-1)[tiplicity](#page-44-1) < [upperMultiplicity](#page-45-0)), any number of instances between lower and upper multiplicity may be generated. (additional instances may be added

E.g., continuing the previous example, several instances may be generated if the definition of RX PDUs can be derived from the ECU extract of System description. If the ECU receives several frames on a CAN bus, at least one RX PDU is

242 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ration variant in the VSMD (therefore [\[TPS\\_ECUC\\_06049\]](#page-231-2) does not apply).c*()*

<span id="page-241-0"></span>**4.2 Rules for building the Base ECU configuration**

apply during generation of the base ECU configuration for a module:

= 0 in their definition), no instances may be generated.c*()*

during editing of the configuration Value description).c*()*

normally present per received frame.

[erMultiplicity](#page-44-1) shall be generated.c*()*

- standardized and vendor specific ones in the VSMD.c*()*

<span id="page-242-0"></span>• **[TPS\_ECUC\_01019] Setting of the initial values for configuration parameters** dFor the setting of the initial values for configuration parameters, the following

**– [TPS\_ECUC\_01020] Values fixed by the implementation as defined in the Vendor Specific Pre-configured Configuration Value description** dSince the module implementation fixes those configuration parameters, those values shall be included in the base ECU configuration Value descrip-

<span id="page-242-1"></span>**– [TPS\_ECUC\_01021] Values derived from the ECU extract of the system configuration.** dThe ECU extract may define the basis for the Ecu configuration Value description, e.g. for COM stack configuration, the system description provides configuration information for bus speed, frame definitions etc, which can be taken over into the ECU configuration Value description. This derivation of the Ecu configuration Value description from the ECU extract of the system configuration shall take place according to the mapping rules defined in annex D "Harmonization between Upstream Templates and ECU Configuration" of [\[1\]](#page-13-0).c*()* E.g. The signal definitions relevant for the COM stack can be derived from the ECU extract of system configuration. One container instance with all relevant parameter values taken from the system

**– [TPS\_ECUC\_01022] Values provided by the implementor in the BSWMD in the Vendor Specific Recommended Configuration Value description.** dImplementors may provide configuration settings in the BSWMD provided with their implementation. This allows the implementor to provide the integrator with his hints which values might be most useful for his implementa-

**– [TPS\_ECUC\_01023] Default values provided as part of the parameter definition.** dSince each configuration parameter is defined only once, all instances of the parameter will have the same initial value when the default

**[TPS\_ECUC\_01024] Generation of parameters without an initial value** dIf no initial value can be derived from any of these sources for a parameter, the

<span id="page-242-2"></span>**[TPS\_ECUC\_04004] Iterative development of the ECU Configuration Value description** dIf an existing ECU Configuration Value description exist and an updated ECU Extract of System Configuration or BSW Module Description is released the existing ECU Configuration Value Description shall be taken into consideration when updating to a new version of ECU Configuration Value description, i.e, the Generate Base ECU Configuration Value description activity shall consist of a merge functionality. This functionality is optional since the first time an ECU Configuration Value description is generated there is no existing

243 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

sources shall be used (in decreasing priority)c*()*

tion and shall not be changed in later editing.c*()*

configuration will be generated for each signal.

tion of the module on a specific ECU.c*()*

values is taken as input to the base configuration.c*()*

parameter will be generated without an initial value.c*()*

ECU Configuration Value description.c*()*

ARElement

EcucModuleConfigurationValues

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

Implementation

EcucValueCollection

«atpVariation,atpSplitable» +ecucValue 0..\*

+ ecucDefEdition: RevisionLabelString [0..1]

BswImplementation

+ postBuildVariantUsed: Boolean [0..1]

+moduleDescription 0..1

+ arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

<span id="page-243-0"></span>**4.3 Rules for navigating in Ecu Configuration Artifacts**

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

+definition 0..1

**Figure 4.4: Ecu Configuration Artifacts**

element and subsequently the [vendorSpecificModuleDef](#page-289-3).c*()*

ments which are referenced by the [EcucValueCollection](#page-107-0).c*()*

teract with using the definition references.

<span id="page-243-1"></span>**4.4 Post-build Time Consistency**

compile and link-time configuration is used.

<span id="page-243-2"></span>• **[TPS\_ECUC\_06039] [BswImplementation](#page-289-0) and [vendorSpecificMod](#page-289-3)[uleDef](#page-289-3) shall be known by tools** dThe tool knows his [BswImplementation](#page-289-0)

<span id="page-243-3"></span>• **[TPS\_ECUC\_06040] [EcucValueCollection](#page-107-0) is the input for tools** dThe tool shall get the [EcucValueCollection](#page-107-0) as input information. Please note that the input can be provided as multiple files and can be structured in an arbitrary

<span id="page-243-4"></span>• **[TPS\_ECUC\_06041] Tools shall respect the [EcucModuleConfigura](#page-109-0)[tionValues](#page-109-0) elements that are referenced by the [EcucValueCollection](#page-107-0)** d. The tool shall respect only those [EcucModuleConfigurationValues](#page-109-0) ele-

<span id="page-243-5"></span>• **[TPS\_ECUC\_06042] Tools interaction with [EcucModuleConfigurationVa](#page-109-0)[lues](#page-109-0)** dThe tool shall directly interact only with those [EcucModuleConfigu](#page-109-0)[rationValues](#page-109-0) elements whose definition reference is equal to the [vendor-](#page-289-3)[SpecificModuleDef](#page-289-3) reference from the [BswImplementation](#page-289-0).c*()* Example: If two CAN drivers from different vendors are to be configured with respective tools each tool can find the [EcucModuleConfigurationValues](#page-109-0) to directly in-

When generating a post-build configuration, it shall be assured that the correct pre-

244 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

EcucModuleDef

+ supportedConfigVariant: EcucConfigurationVariantEnum [0..\*]

+vendorSpecificModuleDef 0..\*

+ apiServicePrefix: CIdentifier [0..1] + postBuildVariantSupport: Boolean [0..1]

package structure.c*()*

The following rules apply for tools that are navigating in Ecu Configuration Artifacts:

AUTOSAR CP R23-11

ARElement

During initialization, it shall be possible to determine if the pre-compile and link-time configurations matches the post-build configuration (e.g. this can be done by placing a checksum based on the pre-compile and link-time configuration parameters in the pre-compile and link-time configuration and also placing the same checksum in the

Note that pre-compile and link time configuration parameters that are part of the containers that are introduced at post-build time (according to [\[TPS\\_ECUC\\_08002\]](#page-125-1)) shall

In addition to this, additional check may be applied in order to assure that the compati-

245 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

post-build configuration which are then compared).

not be considered for the consistency check.

ble version of the configuration generator is used.

<span id="page-245-0"></span>**A Reference Material**

<span id="page-245-1"></span>**A.1 Abbreviations**

*Abbreviation meaning*

ECUC Value descrip-

generation time".

ment of these.

<span id="page-245-3"></span>**A.3 Requirements Tracing**

tion

ECUC ECU Configuration

ECUC Value ECU Configuration Value StMD Standardized Module Definition VSMD Vendor Specific Module Definition

<span id="page-245-2"></span>**A.2 Imposition Times of Constraints**

This chapter contains some relevant reference material for this specification.

fication and that are not part of the official AUTOSAR Glossary [\[6\]](#page-13-6).

ECUC ParamDef ECU Configuration Parameter Definition

This section describes abbreviations that are specific to the ECU Configuration Speci-

Following abbreviations are mentioned that are specifically used in this specification:

**Table A.1: Abbreviations used in the scope of this Document**

Constraints in this document have different actual imposition times. Some parts of the document are considered when defining a ECU Configuration Parameter Definition (either a STANDARDIZED\_MODULE\_DEFINITION or a VEN-DOR\_SPECIFIC\_MODULE\_DEFINITION). In such cases the imposition time is de-

Another imposition time considers the time when the ECU Configuration Values are used to generate code. In such cases the imposition time is described as "at code

From the appearance of an imposition time that only applies to the *AUTOSAR classic platform* in the text of a constraint in this document, it **shall not be concluded that the**

The following table references the requirements specified in [\[14\]](#page-13-13) and links to the fulfill-

246 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

scribed as "when the ECU Configuration Parameter definition is complete".

**constraint is exclusively applicable to the** *AUTOSAR classic platform*.

ECU Configuration Value Description

[\[TPS\\_ECUC\\_01001\]](#page-231-3) [\[TPS\\_ECUC\\_01011\]](#page-238-0) [\[TPS\\_ECUC\\_01013\]](#page-238-1) [\[TPS\\_ECUC\\_01014\]](#page-238-2) [\[TPS\\_ECUC\\_01015\]](#page-238-3) [\[TPS\\_ECUC\\_05002\]](#page-238-4) [\[TPS\\_ECUC\\_05003\]](#page-238-5) [\[TPS\\_ECUC\\_06007\]](#page-233-0)

[\[TPS\\_ECUC\\_02008\]](#page-43-2) [\[TPS\\_ECUC\\_02059\]](#page-31-8)

[\[TPS\\_ECUC\\_02065\]](#page-24-3) [\[TPS\\_ECUC\\_06087\]](#page-60-3)

[\[TPS\\_ECUC\\_02008\]](#page-43-2) [\[TPS\\_ECUC\\_02009\]](#page-43-4) [\[TPS\\_ECUC\\_03010\]](#page-123-2) [\[TPS\\_ECUC\\_03011\]](#page-117-1) [\[TPS\\_ECUC\\_03030\]](#page-130-3) [\[TPS\\_ECUC\\_06007\]](#page-233-0)

[\[TPS\\_ECUC\\_02008\]](#page-43-2) [\[TPS\\_ECUC\\_02009\]](#page-43-4)

[\[TPS\\_ECUC\\_02039\]](#page-71-3) [\[TPS\\_ECUC\\_03027\]](#page-130-4)

[\[TPS\\_ECUC\\_02119\]](#page-108-1) [\[TPS\\_ECUC\\_02120\]](#page-118-5)

[\[TPS\\_ECUC\\_02110\]](#page-43-5) [\[TPS\\_ECUC\\_06009\]](#page-239-0) [\[TPS\\_ECUC\\_06010\]](#page-239-1) [\[TPS\\_ECUC\\_06013\]](#page-239-2)

[\[TPS\\_ECUC\\_02111\]](#page-57-4) [\[TPS\\_ECUC\\_02112\]](#page-62-4) [\[TPS\\_ECUC\\_02114\]](#page-58-3) [\[TPS\\_ECUC\\_02115\]](#page-60-4)

[\[TPS\\_ECUC\\_02019\]](#page-49-5)

[\[TPS\\_ECUC\\_02016\]](#page-49-6)

[\[TPS\\_ECUC\\_02003\]](#page-24-2)

[\[TPS\\_ECUC\\_02016\]](#page-49-6)

[\[TPS\\_ECUC\\_02017\]](#page-49-7)

[\[TPS\\_ECUC\\_02001\]](#page-20-2)

[\[TPS\\_ECUC\\_02000\]](#page-20-3)

[\[TPS\\_ECUC\\_02001\]](#page-20-2)

[\[TPS\\_ECUC\\_06007\]](#page-233-0)

[\[TPS\\_ECUC\\_02124\]](#page-248-3)

[\[TPS\\_ECUC\\_03033\]](#page-133-3)

[\[TPS\\_ECUC\\_02087\]](#page-254-0)

[\[TPS\\_ECUC\\_02124\]](#page-248-3)

[\[TPS\\_ECUC\\_06014\]](#page-254-1)

[\[TPS\\_ECUC\\_02141\]](#page-108-2)

[\[TPS\\_ECUC\\_06016\]](#page-43-6)

5

247 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Requirement Description Satisfied by**

Configuration Parameters

different configuration classes

shall be the root for the whole configuration information of an

<span id="page-246-20"></span>**[RS\_ECUC\_00043]** Duplication free description [\[TPS\\_ECUC\\_02124\]](#page-248-3)

<span id="page-246-12"></span>**[RS\_ECUC\_00048]** Link time configuration of BSW [\[TPS\\_ECUC\\_02018\]](#page-49-8)

shall be tool process-able

Parameter Definition

mandatory and optional configuration parameters

AUTOSAR Generic Structure Template document

according to the AUTOSAR XML Schema Production Rules

<span id="page-246-19"></span>**[RS\_ECUC\_00002]** Support of vendor-specific ECU

<span id="page-246-13"></span>**[RS\_ECUC\_00008]** Post-build time configuration of BSW

<span id="page-246-9"></span>**[RS\_ECUC\_00012]** One description mechanism for

<span id="page-246-3"></span>**[RS\_ECUC\_00032]** ECU Configuration Description

ECU

<span id="page-246-10"></span>**[RS\_ECUC\_00046]** Support definition of configuration class

<span id="page-246-11"></span>**[RS\_ECUC\_00047]** Pre-compile time configuration of BSW

<span id="page-246-1"></span>**[RS\_ECUC\_00049]** ECU Configuration description

<span id="page-246-4"></span>**[RS\_ECUC\_00050]** Specify ECU Configuration

<span id="page-246-6"></span>**[RS\_ECUC\_00055]** Support standardization of

<span id="page-246-0"></span>**[RS\_ECUC\_00065]** Development according to the

<span id="page-246-2"></span>**[RS\_ECUC\_00066]** Transformation of ECUC model

<span id="page-246-7"></span>**[RS\_ECUC\_00070]** Support mandatory and optional containers

<span id="page-246-21"></span>**[RS\_ECUC\_00071]** Support for Generic Configuration Editor

<span id="page-246-23"></span>**[RS\_ECUC\_00073]** Support Service Configuration of

Configuration

on a specific ECU

Parameter definition

<span id="page-246-24"></span>**[RS\_ECUC\_00076]** Support the configuration of which

<span id="page-246-17"></span>**[RS\_ECUC\_00078]** Variable existence of container on value side

dependent containers

AUTOSAR SW Components

AUTOSAR Services are available

<span id="page-246-18"></span>**[RS\_ECUC\_00080]** Variable value [\[TPS\\_ECUC\\_02142\]](#page-127-5)

multiplicity in ECU Configuration

Configuration Parameter definition

<span id="page-246-16"></span>**[RS\_ECUC\_00079]** Variable existence of value [\[TPS\\_ECUC\\_02121\]](#page-118-6) [\[TPS\\_ECUC\\_02122\]](#page-118-7)

<span id="page-246-15"></span>**[RS\_ECUC\_00072]** Support for referencing from

<span id="page-246-22"></span>**[RS\_ECUC\_00074]** Support Sequential ECU

<span id="page-246-8"></span>**[RS\_ECUC\_00082]** Variable lower and upper

<span id="page-246-14"></span>**[RS\_ECUC\_00083]** Variable default value in ECU

<span id="page-246-5"></span>**[RS\_ECUC\_00015]** Configuration of multiple instances of BSW modules

[\[TPS\\_ECUC\\_02116\]](#page-58-4) [\[TPS\\_ECUC\\_02117\]](#page-60-5)

[\[TPS\\_ECUC\\_06001\]](#page-231-1) [\[TPS\\_ECUC\\_08011\]](#page-143-2)

4

**Table A.2: RequirementsTracing**

248 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Requirement Description Satisfied by**

ECU Configuration Parameter

provide naming conventions for

<span id="page-247-0"></span>**[RS\_ECUC\_00084]** Variable min and max ranges in

definition

<span id="page-247-1"></span>**[RS\_ECUC\_00086]** The TPS\_ECUConfiguration shall

public symbols.

<span id="page-248-0"></span>**B Possible Implementations for the Configuration**

part of the AUTOSAR, but can be helpful and give some guidance.

<span id="page-248-2"></span>**B.1.1 Alternative Configuration Editor Approaches**

*[ECUC\\_00043,](#page-246-20) [RS\\_ECUC\\_00071,](#page-246-21) [RS\\_ECUC\\_00074\)](#page-246-22)*

s/parameters with variable multiplicity).

strengths and weaknesses.

the point of reference, the backbone of the process.

sor vendors providing specialized debuggers for their own micros).

This chapter contains description of alternative approaches and information that is not

<span id="page-248-3"></span>**[TPS\_ECUC\_02124] Tooling approaches that are supported by the ECUC parameter definition and ECUC Value description** dThe ECUC parameter definitions and ECUC Value descriptions are designed to support a variety of different tooling ap-

In the following, the different approaches that have been considered during the development of the specification are introduced. These tooling approaches are supported by ECUC parameter definition and ECUC Value description. Other approaches might be consistent with this specification, but have not been considered explicitly.c*[\(RS\\_-](#page-246-20)*

Tool suppliers have a high degree of freedom in the approach their tools may take to

ECU Configuration tools might consist of a single monolithic editor capable of manipulating all aspects of ECU Configuration, it could be a core tool framework that takes plug-in components to manipulate particular aspects of ECU Configuration, it might be a set of specialized tools each capable of configuring a particular type or subset of software modules or, probably more likely, software vendors could supply individual custom tools to configure only the code blocks that they supply (similar to microproces-

Common to the different tool approaches is that each configuration editor shall be capable of reading an (possibly incomplete) ECU Configuration Value descrip-

The modification may include changed values of ECU Configuration values and added instances of containers with all included ECU Configuration Values (only for container-

In every case, the ECU Configuration Value description is expected to be

The sections below look at some possible tool forms and identify some of their

249 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

tion and writing back its modified configuration results in the same format.

**Steps**

proaches.

ECU Configuration.

<span id="page-248-1"></span>**B.1 Alternative Approaches**

**.h OS Configuration Header**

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

<span id="page-249-0"></span>**B.1.1.1 Custom Editors (Informative)**

**Configure COM**

**AUTOSAR COM Configuration Editor**

> **Configure OS**

<span id="page-249-1"></span>**AUTOSAR OS Configuration Editor**

scription could be expressed and supported in the tool.

training and experience required to become proficient.

**Configure RTE**

**AUTOSAR RTE Configuration Editor**

> **.XML ECU Configuration Values**

**Figure B.1: Custom Editors and Generators**

In the custom editors approach as shown in figure [B.1,](#page-249-1) each BSW module is delivered bundled with a custom configuration editor and a generator (E.g. in figure [B.1](#page-249-1) the

These tools can be optimized to the particular task of configuring one BSW module and would likely be quite powerful. The complex dependencies between the BSW module configuration and other configuration items in the ECU Configuration Value de-

Each vendor of a BSW module would need to provide a tool. System and ECU engineers would require a large number of tools to deal with the range of BSW modules. Each tool would probably have an individual look and feel and this could increase the

250 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR RTE Configuration Editor and AUTOSAR RTE Generator).

<span id="page-250-0"></span>**B.1.1.2 Generic Tools (Informative)**

**AUTOSAR Generic Configuration Editor**

between generic tools.

**Configure SPI**

**.XML Configuration Parameter Definition for ADC** 

> **Configure EEPROM**

<span id="page-250-1"></span>**.XML Configuration Parameter Definition for** 

for all parameters in the ECU Configuration Value description.

**Figure B.2: Generic Configuration Editor**

An AUTOSAR Generic Configuration Editor as shown in figure [B.2](#page-250-1) would be able to configure any parameter defined in Configuration Parameter Definitions. It would read those definitions and provide a generic interface to edit values

It would only be able to resolve the relatively simple dependencies explicitly defined in the Configuration Parameter Definitions. Only a limited number of editors would be required, maybe only one, and the look and feel is less likely to vary greatly

Training and tooling costs are therefore likely to be lower. Examples of such tools that already exist are tresos, GENy, DAvE and MICROSAR. On the generation side, either a generic generator may be used, or custom generators for the individual modules.

251 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Configure DIO** 

**.XML Configuration Parameter Definition for DIO** 

AUTOSAR CP R23-11

**.h EEPROM Configuration Header**

**.c EEPROM Configuration Code**

**Generate EEPROM** 

**AUTOSAR EEPROM Generator**

**Generate SPI**

**.XML ECU Configuration Values**

**AUTOSAR Generic Generator**

**Generate DIO** 

> **.h SPI Configuration Header**

> **.c SPI Configuration Code**

**.h DIO Configuration Header**

**.c DIO Configuration Code**

EcuC1

<span id="page-251-0"></span>**B.1.1.3 Tools Framework (Informative)**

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

Instruments and the Eclipse framework.

<span id="page-251-1"></span>**B.1.2 Alternative Generation Approaches**

ECU Configuration Framework

<span id="page-251-2"></span>**Figure B.3: Framework Tools**

The tool framework as shown in figure [B.3](#page-251-2) is a cross between custom tools and generic tools where dedicated configuration steps (OS, COM, MCAL, etc.) are integrated as

The heart of the tool would be a framework that provides certain core services such as importing and exporting data from standard file formats, maintaining standard internal data structures and providing an HMI to the user. This ensures that the ECU Configuration Value description is read, interpreted and written in a defined

The frame could also monitor and control the user / project work flow. It provides a low initial tooling and training investment. The power of the approach would be the ability

These would allow very sophisticated features, potentially dedicated to one BSW module, to be added by individual suppliers. Additionally, it would be possible to add generic plug-ins that addressed a specific aspect of configuration across all BSW modules. This approach relies upon a standard framework: multiple framework standards could

An example of this kind of tool is the LabVIEW test and measurement tool from National

As stated before, the ECU Configuration Value description is the only configuration source that stores the configuration parameters for all modules of an

However, for several modules such as OS, existing configuration languages have already been established. Those languages probably will in future still be used for

252 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

non-AUTOSAR systems. Thus, modules that are used both for AUTOSAR and non-

AUTOSAR systems shall support different configuration languages in parallel.

**Extract OIL Generate** 

**Figure B.4: Module generator implementation alternatives, example for OS**

In a fully AUTOSAR based approach, the generator reads in the ECU Configuration Value Description and output the relevant source code directly in one step,

To support reuse of existing generator tools, this single step can be split into two steps. Then the first activity is to extract all OS configuration information from the ECU Configuration Value description using an AUTOSAR OS to OIL Rewriter and to store it in the format used by the legacy tools (OIL file in the

The existing OSEK OS Generator may then read the intermediate format to generate the code. However, the intermediate format shall **not** be changed by any legacy configuration tools, since those changes would possibly make the overall configuration inconsistent, and since changes would be lost with the next generation of the interme-

<span id="page-252-1"></span>**[TPS\_ECUC\_01025] Generate and extract activities are fully automatic** dThus, none of the activities (extract, generate) shall include any engineering step with decisions taken by an engineer. They are fully automatic, since all input driving these steps

253 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**OIL file**

**OSEK OIL based OS** 

**OSEK OS Generator**

This can be implemented in different ways, as shown in figure [B.4.](#page-252-0)

**Generate OS**

{xor}

**AUTOSAR OS to OIL Rewriter**

<span id="page-252-0"></span>**AUTOSAR OS Generator**

supported by a AUTOSAR OS Generator in the example given.

is included in the ECU Configuration Value Description.c*()*

**.XML ECU Configuration Values**

example chosen).

diate format.

AUTOSAR CP R23-11

**.h OS Configuration Header**

**.c OS Configuration Code**

<span id="page-253-0"></span>**C AUTOSAR Service Components**

figure [C.1](#page-253-1) *EcuTopLevelCompositionPrototype*).

<span id="page-253-1"></span>Service B

EcuTopLevelCompositionPrototype

be provided.

**Configuration**

atpSplitable.

In the ECU Extract of the System Configuration only application Software Components are considered, while RTE and all BSW modules are not taken into account. In contrast, the ECU Configuration needs to consider all aspects of the ECU software, therefore means to support the addition of the BSW and RTE need to

To support this, the ECU Configuration Description allows the ECU extract to be extended by adding AUTOSAR Service prototypes and assembly connectors establishing the connections between applications and AUTOSAR service components (see

AUTOSAR Services are modules like the NvRam Manager, the Watchdog Manager, the ECU State Manager, etc., which possess the characteristic trait that they interact

Service A Module prototype

**Figure C.1: Structure of the EcuTopLevelCompositionPrototype introduced in the ECU**

To enable the extension of the existing ECU Extract towards a complete software system in the ECU Configuration, the aggregation of [SwComponentPro](#page-306-0)[totype](#page-306-0) and [SwConnector](#page-306-1) by [CompositionSwComponentType](#page-290-1) is stereotyped

This is shown in figure [C.2.](#page-254-2) Making these aggregations atpSplitable allows the addition of AUTOSAR service component prototypes and connector prototypes to the [CompositionSwComponentType](#page-290-1) contained in the ECU extract during the ECU integration without changing the artifacts which had been delivered as ECU extract.

254 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

with application software components using standardized AUTOSAR interfaces.

SwComponentType

AtpStructureElement SwConnector

«atpVariation,atpSplitable» +connector 0..\*

ARElement

ARElement AtpStructureElement UploadableDesignElement

EcucValueCollection

+ecuExtract 0..1

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString [0..1]

> AtpPrototype Identifiable

CompositionSwComponentType

<span id="page-254-2"></span>**Figure C.2: Splittable aggregations of SwComponentPrototype and SwConnector**

<span id="page-254-0"></span>**[TPS\_ECUC\_02087] Creation of [ServiceSwComponentType](#page-305-1)s** dWhen generating the AUTOSAR Service SW-Components the actual *service needs*[1](#page-254-3) expressed by the

For each AUTOSAR service required, a [ServiceSwComponentType](#page-305-1) shall be created complete with an appropriate number of ports to enable the connection of all application component ports expressing the needs for the AUTOSAR service.c*[\(RS\\_ECUC\\_00073\)](#page-246-23)*

<span id="page-254-1"></span>**[TPS\_ECUC\_06014] Content of [CompositionSwComponentType](#page-290-1) in the ECU Configuration** dThe [CompositionSwComponentType](#page-290-1) in the ECU Configuration shall contain, additionally to prototypes of all application SW-Components running on the ECU as contained in the ECU Extract, [SwComponentPrototype](#page-306-0)s for all required AUTOSAR Service modules and [AssemblySwConnector](#page-288-1)s for the required connections between the Application SW-Component ports and the AUTOSAR Service mod-

<span id="page-254-3"></span><sup>1</sup>The *needs* of the Application SW-Components are defined in the SW-Component description in the

255 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

AtpPrototype

+softwareComposition

+rootSoftwareComposition 0..1

SwComponentPrototype

Application SW-Components are collected.

ule's ports.c*[\(RS\\_ECUC\\_00076\)](#page-246-24)*

[ServiceNeeds](#page-305-2) section.

«atpVariation,atpSplitable» +component 0..\*

RootSwCompositionPrototype

«atpVariation,atpSplitable»

«isOfType»

0..1 {redefines atpType}

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[15\]](#page-13-14)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

256 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-255-0"></span>**D Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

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

257 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

plying a model transformation. This transformation creates an enhanced model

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

258 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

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

259 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

<span id="page-259-0"></span>**E Change History**

meta-mode elements.

<span id="page-259-3"></span>**E.1.2 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-259-1"></span>**E.1 Change History between AUTOSAR R4.0.1 against R3.1.5**

In the course of preparing AUTOSAR Release 4.0 some of the existing meta-model elements have been renamed for a better clarity and consistency with respect to other

[ecuc\_sws\_1031] The requirement from chapter [B.1.1](#page-248-2) has been changed to

[ecuc\_sws\_2046] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2048] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2049] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2050] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2051] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2052] Removed due to changes on the derived parameter structure. [ecuc\_sws\_2053] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3022] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3023] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3024] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3025] Removed due to changes on the derived parameter structure. [ecuc\_sws\_3026] Removed due to changes on the derived parameter structure. [ecuc\_sws\_1008] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5004] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5005] Removed due to changes on the derived parameter structure. [ecuc\_sws\_5006] Removed due to changes on the derived parameter structure.

[ecuc\_sws\_2085] Removed due to changes in Ecu Extract description. [ecuc\_sws\_2086] Removed due to changes in Ecu Extract description.

[ecuc\_sws\_2068] Replaced requirement by [\[TPS\\_ECUC\\_02012\]](#page-40-3). [ecuc\_sws\_1000] Replaced requirement by [\[TPS\\_ECUC\\_06038\]](#page-231-0).

of derivation rules.

of derivation rules. [ecuc\_sws\_1010] Removed for clarification of derivation rules. [ecuc\_sws\_1012] Removed for clarification of derivation rules.

itives).

[ecuc\_sws\_2045] EcuC Parameter Definitions can also be manually generated.

[ecuc\_sws\_2113] currently not supported by the Variant Handling concept (aggregation of Prim-

[ecuc\_sws\_1002] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-233-0) and [\[TPS\\_ECUC\\_06008\]](#page-234-0) for clarification

[ecuc\_sws\_1003] Replaced with [\[TPS\\_ECUC\\_06007\]](#page-233-0) and [\[TPS\\_ECUC\\_06008\]](#page-234-0) for clarification

260 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02124\]](#page-248-3) because there were two requirements for this Id.

<span id="page-259-2"></span>**E.1.1 Renamed Meta-Model Elements for AUTOSAR Release 4.0**

[ecuc\_sws\_3000] Removed type specific value definitions. [ecuc\_sws\_3001] Removed type specific value definitions. [ecuc\_sws\_3002] Removed type specific value definitions. [ecuc\_sws\_3003] Removed type specific value definitions. [ecuc\_sws\_3041] Removed type specific value definitions. [ecuc\_sws\_3005] Removed type specific value definitions.

**Table E.1: Deleted SWS Items**

[\[TPS\\_ECUC\\_02031\]](#page-63-4) Restriction on the length of EcucLinkerSymbolDef values and defaultValue [\[TPS\\_ECUC\\_02108\]](#page-135-1) Rule for the creation of #define symbols in the header file for parameters with

[\[TPS\\_ECUC\\_03021\]](#page-142-3) EcucParameterDefs with EcucDerivationSpecification result in a EcucNumer-

[\[TPS\\_ECUC\\_02000\]](#page-20-3) Modeling of ECU Configuration Value and ECU Configuration Parameter Def-

icalParamValue in the ECUC Value description

[\[TPS\\_ECUC\\_03007\]](#page-122-1) Attribute value stores the configuration value in XML-based description [\[TPS\\_ECUC\\_03034\]](#page-123-3) Each parameter in an Ecuc Configuration Value description shall have a value [\[TPS\\_ECUC\\_03010\]](#page-123-2) Parameters that are declared as optional in the ECU Configuration Definition may be left out in the ECU Configuration Value description [\[TPS\\_ECUC\\_03040\]](#page-59-7) The value of an EcucNumericalParamValue shall be unambiguously an integer

[\[TPS\\_ECUC\\_02107\]](#page-135-2) Values of parameters with the symbolicNameValue set to TRUE that are as-

[\[TPS\\_ECUC\\_02001\]](#page-20-2) Transformation of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels to schema definitions

[\[TPS\\_ECUC\\_02012\]](#page-40-3) Allowed choice of available to be chosen containers in the ECU Configuration

**Table E.2: Changed SWS Items**

[\[TPS\\_ECUC\\_02110\]](#page-43-5) Variable lower and upper multiplicity in ECU Configuration Parameter definition

261 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06004\]](#page-25-2) AdminData field in ECU Configuration Parameter Definition XML file

[\[TPS\\_ECUC\\_02009\]](#page-43-4) Expression of optionality of containers, parameters and references

signed by the configuration editor or module generator shall be stored in the

the symbolicNameValue set to TRUE

<span id="page-260-0"></span>**E.1.3 Changed SWS Items**

*SWS Item Heading*

[TPS\_ECUC\_-

01032]

[\[TPS\\_ECUC\\_02029\]](#page-62-5) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02030\]](#page-63-3) Programming language identifier limitations

[ecuc\_sws\_5001] Refined because of unclear requirement.

[\[TPS\\_ECUC\\_02087\]](#page-254-0) Creation of ServiceSwComponentTypes

inition metamodels [ecuc\_sws\_2084] Incompatible inter module queries. [ecuc\_sws\_6002] Incompatible inter module queries.

Link time configuration

[\[TPS\\_ECUC\\_02030\]](#page-63-3) Programming language identifier limitations

[\[TPS\\_ECUC\\_02002\]](#page-23-4) Generic structure of all AUTOSAR templates

[\[TPS\\_ECUC\\_02067\]](#page-40-4) Multiplicity of the to be chosen containers

Value description

[\[TPS\\_ECUC\\_02029\]](#page-62-5) Subclasses of EcucAbstractStringParamDef [\[TPS\\_ECUC\\_02087\]](#page-254-0) Creation of ServiceSwComponentTypes

[\[TPS\\_ECUC\\_02047\]](#page-87-2) Derivation of parameter values

[\[TPS\\_ECUC\\_02095\]](#page-32-1) VSMD refines the StMD

value

XML file

<span id="page-260-1"></span>**E.1.4 Added SWS Items**

*SWS Item Heading*

[\[TPS\\_ECUC\\_02111\]](#page-57-4) Variable default value in EcucBooleanParamDef [\[TPS\\_ECUC\\_02112\]](#page-62-4) Variable default value in EcucAbstractStringParamDef

[\[TPS\\_ECUC\\_02114\]](#page-58-3) Variable default value in EcucIntegerParamDef [\[TPS\\_ECUC\\_02115\]](#page-60-4) Variable default value in EcucFloatParamDef [\[TPS\\_ECUC\\_02116\]](#page-58-4) Variable min, max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_02117\]](#page-60-5) Variable min, max values in EcucFloatParamDef [\[TPS\\_ECUC\\_02119\]](#page-108-1) Variable existence of container on value side

[\[TPS\\_ECUC\\_02123\]](#page-128-5) The value of the parameter type EcucAddInfoParamDef

[\[TPS\\_ECUC\\_02125\]](#page-142-4) Value of parameters with a defined derivation specification

ECU Configuration Value description

[\[TPS\\_ECUC\\_02127\]](#page-57-3) Possible values for EcucBooleanParamDef parameters

[\[TPS\\_ECUC\\_02130\]](#page-23-5) Standardized Module Definition package structure

ECUC Value description

[\[TPS\\_ECUC\\_02124\]](#page-248-3) Tooling approaches that are supported by the ECUC parameter definition and

[\[TPS\\_ECUC\\_02126\]](#page-125-2) Values for parameter types stored in the element EcucTextualParamValue

[\[TPS\\_ECUC\\_06014\]](#page-254-1) Content of CompositionSwComponentType in the ECU Configuration

[\[TPS\\_ECUC\\_06016\]](#page-43-6) Countably infinite number of containers, parameters and references in the

[\[TPS\\_ECUC\\_06019\]](#page-89-2) Output of the refvalue function if the EcucDefinitionElement points to a not

[\[TPS\\_ECUC\\_06020\]](#page-89-3) Output of the refvalue function if no element in the ECU Configuration Value

[\[TPS\\_ECUC\\_06022\]](#page-89-5) Output of the deref function in case the first input parameter is a reference

[\[TPS\\_ECUC\\_06029\]](#page-91-2) Output of the count function in case the input parameter set is empty

[\[TPS\\_ECUC\\_06031\]](#page-195-2) Interaction of Complex Driver with standardized AUTOSAR BSW modules

262 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

existing element in the ECU Configuration Parameter Definition

Existence of upperMultiplicityInfinite and upperMultiplicity is mutually exclusive

[ecuc\_sws\_2113] Implement Variant Handling Concept.

[\[TPS\\_ECUC\\_02120\]](#page-118-5) Variable subContainers [\[TPS\\_ECUC\\_02121\]](#page-118-6) Variable parameterValues [\[TPS\\_ECUC\\_02122\]](#page-118-7) Variable referenceValues

[\[TPS\\_ECUC\\_02118\]](#page-67-4) EcucAddInfoParamDef properties

[\[TPS\\_ECUC\\_02128\]](#page-87-3) Formal description of the derivation [\[TPS\\_ECUC\\_02129\]](#page-87-4) Informal description of the derivation

[\[TPS\\_ECUC\\_06015\]](#page-231-4) DESTINATION-REF in the VSMD

[\[TPS\\_ECUC\\_06018\]](#page-89-1) Input and Output of the refvalue function

description is found [\[TPS\\_ECUC\\_06021\]](#page-89-4) Input and Output of the deref function

[\[TPS\\_ECUC\\_06024\]](#page-90-4) Input of the value function [\[TPS\\_ECUC\\_06025\]](#page-90-5) Output of the value function

[\[TPS\\_ECUC\\_06027\]](#page-91-0) Input of the count function [\[TPS\\_ECUC\\_06028\]](#page-91-1) Output of the count function

[\[TPS\\_ECUC\\_06034\]](#page-60-7) Special float values

[\[TPS\\_ECUC\\_06043\]](#page-33-1) EcucModuleDef categories

[\[TPS\\_ECUC\\_06023\]](#page-90-3) Cases where the deref function reports an error

[\[TPS\\_ECUC\\_06026\]](#page-90-6) Cases where the value function reports an error

[\[TPS\\_ECUC\\_06030\]](#page-180-1) Invalid PduLength parameter value configuration

[\[TPS\\_ECUC\\_06032\]](#page-58-5) Min and max values in EcucIntegerParamDef [\[TPS\\_ECUC\\_06033\]](#page-60-6) Min and max values in EcucFloatParamDef

Link time configuration

[\[TPS\\_ECUC\\_06044\]](#page-33-2) refinedModuleDef reference in the StMD

[\[TPS\\_ECUC\\_06036\]](#page-196-1) Distinction of module definitions of Complex Drivers [\[TPS\\_ECUC\\_06037\]](#page-196-2) apiServicePrefix attribute for Complex Driver modules [\[TPS\\_ECUC\\_06038\]](#page-231-0) Rules to validate a BSW module implementation

[TPS\_ECUC\_-

[TPS\_ECUC\_-

01032]

06017]

[\[TPS\\_ECUC\\_06035\]](#page-62-6) Regular expression

<span id="page-262-1"></span>**E.2.1 Changed SWS Items**

*SWS Item Heading*

<span id="page-262-2"></span>**E.2.2 Added SWS Items**

*SWS Item Heading*

<span id="page-262-4"></span>**E.3.1 Deleted SWS Items**

*SWS Item Rationale*

[\[TPS\\_ECUC\\_02095\]](#page-32-1) VSMD refines the StMD

[\[TPS\\_ECUC\\_06006\]](#page-63-5) EcucLinkerSymbolDef properties

scription

[\[TPS\\_ECUC\\_02072\]](#page-58-6) Signed EcucIntegerParamDef value range

[\[TPS\\_ECUC\\_02131\]](#page-66-4) Origin information in literal definitions

[\[TPS\\_ECUC\\_06043\]](#page-33-1) EcucModuleDef categories

[\[TPS\\_ECUC\\_06040\]](#page-243-3) EcucValueCollection is the input for tools

[\[TPS\\_ECUC\\_06044\]](#page-33-2) refinedModuleDef reference in the StMD

[ecuc\_sws\_5001] Removed because it was unclear.

in the StMD is set to infinite

[\[TPS\\_ECUC\\_06007\]](#page-233-0) Elements defined in the StMD shall be present in the VSMD [\[TPS\\_ECUC\\_06008\]](#page-234-0) lowerMultiplicity and upperMultiplicity of elements in the VSMD

[\[TPS\\_ECUC\\_06011\]](#page-239-3) Missing parameters in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_06013\]](#page-239-2) Number of parameters in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_06009\]](#page-239-0) Existence of a parameter in the Ecuc Parameter Value description in case the upperMultiplicity of the parameter definition is zero [\[TPS\\_ECUC\\_06010\]](#page-239-1) Existence of a parameter in the Ecuc Parameter Value description in case the lowerMultiplicity of the parameter definition is bigger than zero

[\[TPS\\_ECUC\\_06012\]](#page-239-4) Parameters without parameter definitions in the Ecuc Parameter Value de-

**Table E.3: Added SWS Items**

**Table E.4: Changed SWS Items**

[\[TPS\\_ECUC\\_06039\]](#page-243-2) BswImplementation and vendorSpecificModuleDef shall be known by tools

erenced by the EcucValueCollection [\[TPS\\_ECUC\\_06042\]](#page-243-5) Tools interaction with EcucModuleConfigurationValues

[\[TPS\\_ECUC\\_06041\]](#page-243-4) Tools shall respect the EcucModuleConfigurationValues elements that are ref-

[\[TPS\\_ECUC\\_06045\]](#page-237-0) min, max values of parameters in the VSMD in case that the min or max value

**Table E.5: Added SWS Items**

263 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-262-3"></span>**E.3 Change History between AUTOSAR R4.0.3 against R4.0.2**

<span id="page-262-0"></span>**E.2 Change History between AUTOSAR R4.0.2 against R4.0.1**

**Table E.6: Deleted SWS Items**

[\[TPS\\_ECUC\\_02108\]](#page-135-1) Rule for the creation of #define symbols in the header file for parameters with

**Table E.7: Changed SWS Items**

cated within a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06046\]](#page-232-1) Vendor specific reference definition with no counterpart in the STMD

Supported configuration variants in the VSMD

VSMD Configuration variant "VariantLinkTime"

VSMD Configuration variant "VariantPreCompile"

VSMD Configuration variant "VariantPostBuildLoadable"

VSMD Configuration variant "VariantPostBuildSelectable"

264 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06049\]](#page-231-2) Restriction of supportedConfigVariants in the VSMD

[\[TPS\\_ECUC\\_06059\]](#page-90-9) Cases where the strValue function reports an error

[\[TPS\\_ECUC\\_06062\]](#page-91-5) Cases where the valueAt function reports an error

in the StMD

[\[TPS\\_ECUC\\_06057\]](#page-90-7) Input of the strValue function [\[TPS\\_ECUC\\_06058\]](#page-90-8) Output of the strValue function

[\[TPS\\_ECUC\\_06060\]](#page-91-3) Input of the valueAt function [\[TPS\\_ECUC\\_06061\]](#page-91-4) Output of the valueAt function

enceDef in VSMD

upperMultiplicity of a multipleConfigurationContainer

[\[TPS\\_ECUC\\_06047\]](#page-141-2) References in the ECUC Parameter Value description with reference defini-

[\[TPS\\_ECUC\\_06048\]](#page-141-3) References in the ECUC Parameter Value description with reference defini-

tions that refer to container definitions in the same module definition

tions that refer to container definitions in different module definitions

Removal of standardized EcucEnumerationLiteralDefs in the VSMD

The postBuildChangeable attribute shall only be set to true for containers lo-

supportedConfigVariants in the VSMD in case VariantPostBuild is supported

ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

[\[TPS\\_ECUC\\_02082\]](#page-75-4) Specification of the destinationType in a EcucInstanceReferenceDef [\[TPS\\_ECUC\\_02083\]](#page-76-3) Specification of the destinationContext in a EcucInstanceReferenceDef

[\[TPS\\_ECUC\\_06037\]](#page-196-2) apiServicePrefix attribute for Complex Driver modules

the symbolicNameValue set to TRUE

<span id="page-263-0"></span>**E.3.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-263-1"></span>**E.3.3 Added SWS Items**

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

06002]

[\[TPS\\_ECUC\\_02041\]](#page-74-5) EcucForeignReferenceDef properties

[\[TPS\\_ECUC\\_06015\]](#page-231-4) DESTINATION-REF in the VSMD [\[TPS\\_ECUC\\_06025\]](#page-90-5) Output of the value function

[\[TPS\\_ECUC\\_06063\]](#page-91-6) Input of the strValueAt function [\[TPS\\_ECUC\\_06064\]](#page-91-7) Output of the strValueAt function

structures

[\[constr\\_3022\]](#page-33-3) EcucModuleDef category restriction

[\[constr\\_3023\]](#page-196-3) Usage of apiServicePrefix

[TPS\_ECUC\_-

[TPS\_ECUC\_-

<span id="page-264-0"></span>**E.3.4 Added Constraints**

<span id="page-264-2"></span>**E.4.1 Deleted SWS Items**

*SWS Item Rationale*

<span id="page-264-3"></span>**E.4.2 Changed SWS Items**

*SWS Item Heading*

[TPS\_ECUC\_-

06051]

**Number Heading**

06071]

06073]

[\[TPS\\_ECUC\\_06065\]](#page-91-8) Cases where the strValueAt function reports an error [\[TPS\\_ECUC\\_06066\]](#page-108-3) Order of Container-, Parameter- and Reference-Values [\[TPS\\_ECUC\\_06067\]](#page-108-4) Sorting criteria for Containers on the Values side [\[TPS\\_ECUC\\_06068\]](#page-108-5) Sorting criteria for References on the Values side [\[TPS\\_ECUC\\_06069\]](#page-109-3) Sorting criteria for Parameters on the Values side [\[TPS\\_ECUC\\_06070\]](#page-23-6) Sorting of Ecu Configuration Parameter Definitions

[\[TPS\\_ECUC\\_06074\]](#page-137-0) Invalid configuration due to symbolic name values

[\[TPS\\_ECUC\\_06067\]](#page-108-4) Sorting criteria for Containers on the Values side

[\[TPS\\_ECUC\\_02040\]](#page-73-4) EcucChoiceReferenceDef properties

enceDef in VSMD

ECU Configuration Editor shall be able to read parameter values in any order

The ECU Configuration Editor shall be able to work with arbitrary package

[\[TPS\\_ECUC\\_06072\]](#page-109-4) Container-, Parameter-, and Reference-Values with requiresIndex set to true

**Table E.8: Added SWS Items**

**Table E.9: Added Constraints in R4.0.3**

**Table E.10: Deleted SWS Items**

[\[TPS\\_ECUC\\_06072\]](#page-109-4) Container-, Parameter-, and Reference-Values with requiresIndex set to true [\[TPS\\_ECUC\\_02039\]](#page-71-3) References between containers are established with the EcucReferenceDef

**Table E.11: Changed SWS Items**

265 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ImplementationConfigClass of an EcucParameterDef or EcucAbstractRefer-

<span id="page-264-1"></span>**E.4 Change History between AUTOSAR R4.1.1 against R4.0.3**

<span id="page-265-0"></span>**E.4.3 Added SWS Items**

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

[TPS\_ECUC\_-

<span id="page-265-1"></span>**E.4.4 Added Constraints**

08001]

08004]

08007]

08008]

08009]

*SWS Item Heading*

[\[TPS\\_ECUC\\_02134\]](#page-238-6) requiresIndex setting in the VSMD [\[TPS\\_ECUC\\_02135\]](#page-101-1) Validation of EcucValidationCondition

references

able containers

Containers

time

StMD

StMD

StMD

[\[TPS\\_ECUC\\_02136\]](#page-101-2) Validation of multiple EcucValidationConditions

[\[TPS\\_ECUC\\_02138\]](#page-238-8) Addition of vendor specific EcucValidationConditions

loadable configuration set

[\[TPS\\_ECUC\\_08010\]](#page-224-2) Ticks in the Ecuc Parameter Value description

[\[TPS\\_ECUC\\_02144\]](#page-241-2) Definition of supported config variants for CDD

build Bsw modules

reporting

[\[constr\\_3509\]](#page-46-2) Applicability of [scope](#page-45-3) attribute

[\[constr\\_5500\]](#page-36-3) Applicability of postBuildChangeable attribute

[\[TPS\\_ECUC\\_02141\]](#page-108-2) Variable reference [EcucValueCollection](#page-107-0).[ecucValue](#page-107-1) [\[TPS\\_ECUC\\_02142\]](#page-127-5) Variable value of [EcucNumericalParamValue](#page-127-1).[value](#page-127-4)

[\[TPS\\_ECUC\\_02137\]](#page-238-7) EcucValidationConditions from the StMD shall be taken over to the VSMD.

[\[TPS\\_ECUC\\_02139\]](#page-241-1) Definition of configuration classes for all CDD configuration parameters and

[\[TPS\\_ECUC\\_08002\]](#page-125-1) Introduction of new EcucParamConfContainerDef instances in a post-build

[\[TPS\\_ECUC\\_08003\]](#page-36-2) Usage of postBuildChangeable attribute is independent of aggregated sub-

[\[TPS\\_ECUC\\_08005\]](#page-234-1) postBuildChangeable attribute in the VSMD in case it is not defined in the

[\[TPS\\_ECUC\\_08006\]](#page-234-2) postBuildChangeable attribute in the VSMD in case it is set to false in the

Names of containers inside a multiple configuration set

[\[TPS\\_ECUC\\_08011\]](#page-143-2) Pattern for creating a C symbol used by the EcuM/BswM to initialize post-

[\[TPS\\_ECUC\\_02143\]](#page-224-3) Optional configuration of Production Error and Extended Production Error

**Table E.12: Added SWS Items**

[constr\_5501] [EcucParameterValue](#page-123-0)s and [EcucAbstractReferenceValue](#page-130-0)s in [EcucCon-](#page-118-0)

**Table E.13: Added Constraints in R4.1.1**

266 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[tainerValue](#page-118-0)s that exist in multiple configuration sets

[\[constr\\_5502\]](#page-125-3) [EcucParameterValue](#page-123-0)s of type [EcucFunctionNameDef](#page-64-1) [constr\_5503] [symbolicNameValue](#page-56-1) parameters in post-build configuration sets [\[constr\\_5504\]](#page-36-4) Removing an instance of the [EcucContainerDef](#page-35-0) in post-build time [\[constr\\_5505\]](#page-89-6) Configuration class of the elements of the [EcucQueryExpression](#page-88-2)

portedConfigVariant of VariantPostBuild

Configuration class of parameters and references within postBuildChange-

Changing of values and multiplicities of EcucParameterValues at post-build

postBuildChangeable attribute in the VSMD in case it is set to true in the

Usage of the multiple configuration container in EcucModuleDefs with sup-

<span id="page-266-0"></span>**E.5 Change History between AUTOSAR R4.1.2 against R4.1.1**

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

[tReferenceDef](#page-70-1) in VSMD

[\[TPS\\_ECUC\\_06075\]](#page-65-4) [EcucFunctionNameDef](#page-64-1) shall represent a valid C Identifier

Value descriptions

Deprecated

Removal of standardized [EcucEnumerationLiteralDef](#page-66-1)s in the VSMD

Contradictory to the variant handling approach described in chapter [2.4.7](#page-143-0)

ImplementationConfigClass of an [EcucParameterDef](#page-56-0) or [EcucAbstrac-](#page-70-1)

ECU Configuration Editor shall be able to merge ECU Configuration

**Table E.14: Deleted SWS Items**

**Table E.15: Changed SWS Items**

267 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-266-1"></span>**E.5.1 Deleted SWS Items**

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

[TPS\_ECUC\_-

06051]

04002]

<span id="page-266-2"></span>**E.5.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-266-3"></span>**E.5.3 Added SWS Items**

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

*SWS Item Rationale*

**Table E.16: Added SWS Items**

**Table E.17: Deleted SWS Items**

**Table E.18: Changed SWS Items**

**Table E.19: Changed SWS Items**

[\[constr\\_3092\]](#page-52-4) Usage of EcucImplementationConfigurationClass.configVariant and EcucImplemen-

**Table E.20: Added Constraints in R4.1.3**

268 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-267-5"></span>**E.7 Change History between AUTOSAR R4.2.1 against R4.1.3**

tationConfigurationClass.configClass attributes

[\[TPS\\_ECUC\\_06076\]](#page-32-2) Use cases where the reference [refinedModuleDef](#page-31-5) is mandatory [\[TPS\\_ECUC\\_06077\]](#page-33-4) Use cases where the reference [refinedModuleDef](#page-31-5) is optional

Configuration variants of a BSW module in the ECU Configuration Parameter

Mandatory configuration of CddConfigSet for post build configured CDD

<span id="page-267-0"></span>**E.6 Change History between AUTOSAR R4.1.3 against R4.1.2**

<span id="page-267-1"></span>**E.6.1 Deleted SWS Items**

*SWS Item Heading*

<span id="page-267-2"></span>**E.6.2 Changed SWS Items**

*SWS Item Heading*

<span id="page-267-3"></span>**E.6.3 Added SWS Items**

*SWS Item Heading*

<span id="page-267-4"></span>**E.6.4 Added Constraints**

[\[constr\\_3091\]](#page-50-3) Multiplicity of implementationConfigClass

<span id="page-267-6"></span>**E.7.1 Added Specification Items in 4.2.1**

**Id Heading**

[\[TPS\\_ECUC\\_02095\]](#page-32-1) VSMD refines the StMD

Definition

[TPS\_ECUC\_-

[TPS\_ECUC\_-

02140]

02022]

[\[TPS\\_ECUC\\_06078\]](#page-80-3) [EcucUriReferenceDef](#page-80-1) properties

[tainer](#page-82-8) [\[TPS\\_ECUC\\_08012\]](#page-32-3) Module support for post-build variants

variants

build variants

build variants

uration times

figuration times

[\[TPS\\_ECUC\\_06079\]](#page-83-0) [destinationUriNestingContract](#page-82-4) is set to [targetContainer](#page-82-6)

aggregated [subContainer](#page-38-3)s

[\[TPS\\_ECUC\\_06080\]](#page-83-1) [destinationUriNestingContract](#page-82-4) is set to [leafOfTargetContainer](#page-82-7) [\[TPS\\_ECUC\\_06081\]](#page-83-2) [destinationUriNestingContract](#page-82-4) is set to [vertexOfTargetCon-](#page-82-8)

[\[TPS\\_ECUC\\_08013\]](#page-37-3) Different number of [EcucContainerDef](#page-35-0) instances in different post-build

[\[TPS\\_ECUC\\_08014\]](#page-37-4) Usage of [postBuildVariantMultiplicity](#page-36-0) attribute is independent of

[\[TPS\\_ECUC\\_08015\]](#page-53-1) Different number of [EcucCommonAttributes](#page-47-1)s instances in different post-

[\[TPS\\_ECUC\\_08016\]](#page-53-2) Different values of [EcucCommonAttributes](#page-47-1)s instances in different post-

[\[TPS\\_ECUC\\_08017\]](#page-97-2) Derivation of information from parameter values bound at PreCompile time

attribute in the VSMD in case it is set to false in the StMD

and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantMultiplic-](#page-47-0)

the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantValue](#page-47-2) attributes

the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantValue](#page-47-2) attributes

and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantMultiplic](#page-47-0)[ity](#page-47-0) attributes in the VSMD in case they are set to false in the StMD

the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantValue](#page-47-2) attributes

and the [EcucAbstractReferenceDef](#page-70-1).[postBuildVariantMultiplic-](#page-47-0)

[cAbstractReferenceDef](#page-70-1).[valueConfigClass](#page-48-0) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-70-1).[multiplicityConfigClass](#page-47-3) at-

[ity](#page-47-0) attributes in the VSMD in case they are set to true in the StMD

[ity](#page-47-0) attributes in the VSMD in case they are not defined in the StMD

[\[TPS\\_ECUC\\_08027\]](#page-236-0) The value of the [EcucContainerDef](#page-35-0).[postBuildVariantMultiplicity](#page-36-0) in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08028\]](#page-236-1) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantMultiplicity](#page-47-0)

[\[TPS\\_ECUC\\_08029\]](#page-236-2) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantValue](#page-47-2) and

in the VSMD in case they are not defined in the StMD [\[TPS\\_ECUC\\_08030\]](#page-236-3) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantValue](#page-47-2) and

in the VSMD in case they are set to false in the StMD [\[TPS\\_ECUC\\_08031\]](#page-236-4) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantMultiplicity](#page-47-0)

[\[TPS\\_ECUC\\_08032\]](#page-237-1) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantValue](#page-47-2) and

[\[TPS\\_ECUC\\_08034\]](#page-49-9) Different values of [EcucCommonAttributes](#page-47-1)s instances in different config-

[\[TPS\\_ECUC\\_08035\]](#page-49-10) Different number of instances of [EcucCommonAttributes](#page-47-1)s in different con-

[\[TPS\\_ECUC\\_08036\]](#page-234-3) The value of the [EcucParameterDef](#page-56-0).[valueConfigClass](#page-48-0) and the [Ecu-](#page-70-1)

[\[TPS\\_ECUC\\_08037\]](#page-234-4) The value of the [EcucParameterDef](#page-56-0).[multiplicityConfigClass](#page-47-3)

269 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

tributes in the VSMD in case they are not defined in the StMD

case they are not defined in the StMD

in the VSMD in case they are set to true in the StMD [\[TPS\\_ECUC\\_08033\]](#page-237-2) The value of the [EcucParameterDef](#page-56-0).[postBuildVariantMultiplicity](#page-47-0)

[\[TPS\\_ECUC\\_08018\]](#page-97-3) Derivation of information from parameter values bound at Link time [\[TPS\\_ECUC\\_08019\]](#page-97-4) Derivation of information from parameter values bound at PostBuild time [\[TPS\\_ECUC\\_08021\]](#page-235-0) The value of the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08025\]](#page-235-1) The value of the [EcucContainerDef](#page-35-0).[postBuildVariantMultiplicity](#page-36-0) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08026\]](#page-235-2) The value of the [EcucContainerDef](#page-35-0).[postBuildVariantMultiplicity](#page-36-0)

[\[TPS\\_ECUC\\_08038\]](#page-234-5) The value of the [EcucParameterDef](#page-56-0).[valueConfigClass](#page-48-0) and the [Ecu-](#page-70-1)

[\[TPS\\_ECUC\\_08039\]](#page-235-3) The value of the [EcucParameterDef](#page-56-0).[multiplicityConfigClass](#page-47-3)

[\[TPS\\_ECUC\\_08044\]](#page-117-3) The number of [EcucContainerValue](#page-118-0) instances in different post-build vari-

[\[TPS\\_ECUC\\_08045\]](#page-124-1) The value of [EcucParameterValue](#page-123-0) instances in post-build time updated

[\[TPS\\_ECUC\\_08046\]](#page-124-2) The value of [EcucParameterValue](#page-123-0) instances in different post-build variants [\[TPS\\_ECUC\\_08047\]](#page-124-3) The number of [EcucParameterValue](#page-123-0) instances in post-build time updated

[\[TPS\\_ECUC\\_08048\]](#page-124-4) The number of [EcucParameterValue](#page-123-0) instances in different post-build vari-

[\[TPS\\_ECUC\\_08049\]](#page-131-2) The value of [EcucAbstractReferenceValue](#page-130-0) instances in post-build time

[\[TPS\\_ECUC\\_08050\]](#page-131-3) The value of [EcucAbstractReferenceValue](#page-130-0) instances in different post-

[\[TPS\\_ECUC\\_08051\]](#page-131-4) The number of [EcucAbstractReferenceValue](#page-130-0) instances in post-build

[\[TPS\\_ECUC\\_08052\]](#page-131-5) The number of [EcucAbstractReferenceValue](#page-130-0) instances in different

**Table E.21: Added Traceables in 4.2.1**

[\[TPS\\_ECUC\\_02102\]](#page-52-6) Configuration class selection for parameters and references for supported

[\[TPS\\_ECUC\\_02139\]](#page-241-1) Definition of configuration classes for all CDD configuration parameters and

[\[TPS\\_ECUC\\_06008\]](#page-234-0) [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of elements in the VSMD

270 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06046\]](#page-232-1) Vendor specific reference definition with no counterpart in the STMD

tributes in the VSMD in case they are defined in the StMD [\[TPS\\_ECUC\\_08041\]](#page-235-4) The value of the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) attribute in the VSMD in case it set to false in the StMD [\[TPS\\_ECUC\\_08042\]](#page-235-5) The value of the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) attribute in the VSMD in case it is set to true in the StMD [\[TPS\\_ECUC\\_08043\]](#page-117-2) The number of [EcucContainerValue](#page-118-0) instances in post-build time updated

case they are defined in the StMD

ECU configurations

ECU configurations

ECU configurations

build variants

post-build variants

[\[TPS\\_ECUC\\_02056\]](#page-97-5) Derivation of information from Link parameters [\[TPS\\_ECUC\\_02057\]](#page-97-6) Derivation of information from PostBuild parameters [\[TPS\\_ECUC\\_02058\]](#page-97-7) Derivation of information from PreCompile parameters [\[TPS\\_ECUC\\_02097\]](#page-49-11) Supported configuration variants in the StMD and the VSMD

[\[TPS\\_ECUC\\_02098\]](#page-49-12) StMD Configuration variant "VariantPreCompile" [\[TPS\\_ECUC\\_02099\]](#page-49-13) StMD Configuration variant "VariantLinkTime" [\[TPS\\_ECUC\\_02100\]](#page-49-14) StMD Configuration variant "VariantPostBuild" [\[TPS\\_ECUC\\_02101\]](#page-52-5) [EcucAbstractConfigurationClass](#page-50-2) usage

configuration variants

references [\[TPS\\_ECUC\\_06001\]](#page-231-1) [shortName](#page-305-0) of a VSMD module

updated ECU configurations

time updated ECU configurations

[\[TPS\\_ECUC\\_01021\]](#page-242-1) Values derived from the ECU extract of the system configuration. [\[TPS\\_ECUC\\_02016\]](#page-49-6) Configuration class of parameter and reference definitions

ants

ants

<span id="page-269-0"></span>**E.7.2 Changed Specification Items in 4.2.1**

[\[TPS\\_ECUC\\_02019\]](#page-49-5) Configuration class "PostBuild"

**Id Heading**

[cAbstractReferenceDef](#page-70-1).[valueConfigClass](#page-48-0) attributes in the VSMD in

and the [EcucAbstractReferenceDef](#page-70-1).[multiplicityConfigClass](#page-47-3) at-

[\[TPS\\_ECUC\\_08000\]](#page-36-1) Different number of [EcucContainerDef](#page-35-0) instances in different configuration

[\[TPS\\_ECUC\\_08002\]](#page-125-1) Introduction of new [EcucParamConfContainerDef](#page-38-0) instances in updated

[\[TPS\\_ECUC\\_08003\]](#page-36-2) Usage of [multiplicityConfigClass](#page-35-2).configClass attribute is indepen-

[\[TPS\\_ECUC\\_08005\]](#page-234-1) The value of the [EcucContainerDef](#page-35-0).[multiplicityConfigClass](#page-35-2) attribute in the VSMD in case it is not defined in the StMD [\[TPS\\_ECUC\\_08006\]](#page-234-2) The value of the [EcucContainerDef](#page-35-0).[multiplicityConfigClass](#page-35-2) attribute in the VSMD in case it is defined in the StMD [\[TPS\\_ECUC\\_08011\]](#page-143-2) Pattern for creating a C symbol used by the EcuM/BswM to initialize BSW

**Table E.22: Changed Traceables in 4.2.1**

[TPS\_ECUC\_02081] Parameters or references which are affected may be referenced with the

[TPS\_ECUC\_02092] multipleConfigurationContainer allows several [EcucContainer-](#page-118-0)

[TPS\_ECUC\_03043] Occurrence of multiple configuration containers in the ECUC Value descrip-

[TPS\_ECUC\_03045] Parameter value description structure underneath the multiple configuration

[TPS\_ECUC\_03046] Values of pre-compile time and link time parameters in different configuration

[TPS\_ECUC\_06050] [supportedConfigVariant](#page-31-6)s in the VSMD in case [VariantPostBuild](#page-52-2) is

[TPS\_ECUC\_06051] ImplementationConfigClass of an [EcucParameterDef](#page-56-0) or [EcucAbstrac-](#page-70-1)

[TPS\_ECUC\_08001] Configuration class of parameters and references within

271 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[Value](#page-118-0) elements in the ECU Configuration

[TPS\_ECUC\_02133] [upperMultiplicity](#page-45-0) of a multipleConfigurationContainer [TPS\_ECUC\_02140] Mandatory configuration of CddConfigSet for post build configured CDD

dent of its aggregated [subContainer](#page-38-3)s

modules with different post-build variants

times

<span id="page-270-0"></span>**E.7.3 Deleted Specification Items in 4.2.1**

[TPS\_ECUC\_02076] "NOAffect" affection [TPS\_ECUC\_02077] "PCAffectsLT" affection [TPS\_ECUC\_02078] "PCAffectsPB" affection [TPS\_ECUC\_02079] "PCAffectsLTAndPB" affection

[TPS\_ECUC\_02080] "LTAffectsPB" affection

[TPS\_ECUC\_02104] Valid configuration set names

tion [TPS\_ECUC\_03044] Name of the configuration set

sets

container

[TPS\_ECUC\_03047] [EcucReferenceValue](#page-131-0) in multiple configuration sets

[tReferenceDef](#page-70-1) in VSMD [TPS\_ECUC\_06052] Supported configuration variants in the VSMD [TPS\_ECUC\_06053] VSMD Configuration variant "VariantPreCompile" [TPS\_ECUC\_06054] VSMD Configuration variant "VariantLinkTime"

[TPS\_ECUC\_06055] VSMD Configuration variant "VariantPostBuildLoadable" [TPS\_ECUC\_06056] VSMD Configuration variant "VariantPostBuildSelectable"

postBuildChangeable containers.

supported in the StMD

[TPS\_ECUC\_02105] Uniqueness of configuration set names

[TPS\_ECUC\_03042] Definition of multiple configuration sets

**Id Heading**

post-build configuration

[TPS\_ECUC\_02055] Derivation of information from AUTOSAR Templates

affected reference [TPS\_ECUC\_02091] multipleConfigurationContainer approach

[TPS\_ECUC\_08004] Changing of values and multiplicities of [EcucParameterValue](#page-123-0)s at post-

[TPS\_ECUC\_08007] postBuildChangeable attribute in the VSMD in case it is set to true in the

[TPS\_ECUC\_08008] Usage of the multiple configuration container in [EcucModuleDef](#page-31-1)s with [sup](#page-31-6)[portedConfigVariant](#page-31-6) of [VariantPostBuild](#page-52-2)

**Table E.23: Deleted Traceables in 4.2.1**

[\[constr\\_3119\]](#page-82-9) Necessary content of [EcucDestinationUriDef](#page-81-0)s that are referenced by an [Ecuc-](#page-35-0)

[\[constr\\_3120\]](#page-83-3) Applicable attributes when [destinationUriNestingContract](#page-82-4) is set to [tar-](#page-82-6)

[\[constr\\_5507\]](#page-32-4) Value of [EcucContainerDef](#page-35-0).postBuildVariantMultiplicity if [post-](#page-31-4)

[\[constr\\_5509\]](#page-32-5) Value of postBuildVariantMultiplicity if [postBuildVariantSupport](#page-31-4) is

[\[constr\\_5510\]](#page-32-6) Value of postBuildVariantValue if [postBuildVariantSupport](#page-31-4) is set to

[\[constr\\_5512\]](#page-78-1) postBuildVariantValue attribute of [symbolicNameValue](#page-56-1) parameters

[\[constr\\_5521\]](#page-78-3) [multiplicityConfigClass](#page-47-3) attribute of [symbolicNameValue](#page-56-1) parameters [\[constr\\_5522\]](#page-78-4) postBuildVariantMultiplicity attribute of [symbolicNameValue](#page-56-1) parame-

**Table E.24: Added Constraints in 4.2.1**

[\[constr\\_5502\]](#page-125-3) Introduction of new [EcucParameterValue](#page-123-0)s of type [EcucFunctionNameDef](#page-64-1) at

**Table E.25: Changed Constraints in 4.2.1**

272 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[constr\\_5520\]](#page-78-2) [valueConfigClass](#page-48-0) attribute of [symbolicNameValue](#page-56-1) parameters

[TPS\_ECUC\_08009] Names of containers inside a multiple configuration set

[\[constr\\_5506\]](#page-37-2) Applicability of postBuildVariantMultiplicity attribute

[BuildVariantSupport](#page-31-4) is set to false [\[constr\\_5508\]](#page-54-5) Applicability of postBuildVariantMultiplicity attribute

[\[constr\\_5514\]](#page-50-5) Applicability of the [multiplicityConfigClass](#page-47-3) attribute

[\[constr\\_5523\]](#page-52-7) Allowed [configClass](#page-50-0)es for paired [configVariant](#page-50-1)s

[\[constr\\_3092\]](#page-52-4) Usage of [configVariant](#page-50-1) and [configClass](#page-50-0) attributes [\[constr\\_5500\]](#page-36-3) Applicability of the [multiplicityConfigClass](#page-35-2) attribute

[\[constr\\_5504\]](#page-36-4) Removing an instance of the [EcucContainerDef](#page-35-0) at post-build time

build time

StMD

[ContainerDef](#page-35-0)

[getContainer](#page-82-6)

set to false

false

ters

<span id="page-271-1"></span>**E.7.5 Changed Constraints in 4.2.1**

[\[constr\\_3091\]](#page-50-3) Multiplicity of [valueConfigClass](#page-48-0)

post-build time

<span id="page-271-2"></span>**E.7.6 Deleted Constraints in 4.2.1**

**Id Heading**

**Id Heading**

[\[constr\\_5015\]](#page-50-4) Multiplicity of [multiplicityConfigClass](#page-47-3)

<span id="page-271-0"></span>**E.7.4 Added Constraints in 4.2.1**

**Id Heading**

[constr\_5501] [EcucParameterValue](#page-123-0)s and [EcucAbstractReferenceValue](#page-130-0)s in [EcucCon-](#page-118-0)

**Table E.26: Deleted Constraints in 4.2.1**

[\[TPS\\_ECUC\\_08054\]](#page-123-4) Semantic of an optional parameter that is not present in the ECU Configura-

**Table E.27: Added Traceables in 4.2.2**

[\[TPS\\_ECUC\\_01001\]](#page-231-3) [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of modules in the VSMD

[\[TPS\\_ECUC\\_02108\]](#page-135-1) Rule for the creation of #define symbols in the header file for parameters

[\[TPS\\_ECUC\\_03027\]](#page-130-4) [EcucReferenceValue](#page-131-0) provides the mechanism to reference model ele-

[\[TPS\\_ECUC\\_03033\]](#page-133-3) [EcucInstanceReferenceValue](#page-133-1) provides the mechanism to reference an

[\[TPS\\_ECUC\\_03034\]](#page-123-3) Each parameter in an ECU Configuration Value description shall have a

[\[TPS\\_ECUC\\_06008\]](#page-234-0) [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of elements in the VSMD

**Table E.28: Changed Traceables in 4.2.2**

[\[constr\\_3200\]](#page-46-3) Restriction on values of [EcucDefinitionElement](#page-44-0).[relatedTraceItem](#page-45-4) in the

[\[constr\\_3217\]](#page-134-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table E.29: Added Constraints in 4.2.2**

273 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

with the [symbolicNameValue](#page-56-1) set to TRUE

[tainerValue](#page-118-0)s that exist in multiple configuration sets [constr\_5503] [symbolicNameValue](#page-56-1) parameters in post-build configuration sets

<span id="page-272-0"></span>**E.8 Change History between AUTOSAR R4.2.2 against R4.2.1**

<span id="page-272-1"></span>**E.8.1 Added Specification Items in 4.2.2**

<span id="page-272-2"></span>**E.8.2 Changed Specification Items in 4.2.2**

value

<span id="page-272-3"></span>**E.8.3 Deleted Specification Items in 4.2.2**

<span id="page-272-4"></span>**E.8.4 Added Constraints in 4.2.2**

VSMD

defined

**Id Heading**

none

[\[TPS\\_ECUC\\_08053\]](#page-25-3) AUTOSAR release version in VSMD

tion Value description

[\[TPS\\_ECUC\\_02072\]](#page-58-6) Signed [EcucIntegerParamDef](#page-59-1) value range

ments that are [Referrable](#page-304-0)

instance of a prototype

**Id Heading**

**Id Heading**

<span id="page-273-0"></span>**E.8.5 Changed Constraints in 4.2.2**

[\[constr\\_3022\]](#page-33-3) [EcucModuleDef](#page-31-1) category restriction [\[constr\\_3023\]](#page-196-3) Usage of [apiServicePrefix](#page-31-7)

set to false

<span id="page-273-3"></span>**E.9.1 Added Specification Items in 4.3.0**

<span id="page-273-4"></span>**E.9.2 Changed Specification Items in 4.3.0**

<span id="page-273-5"></span>**E.9.3 Deleted Specification Items in 4.3.0**

[TPS\_ECUC\_02145] Attribute [requiresSymbolicNameValue](#page-71-2) [\[TPS\\_ECUC\\_02146\]](#page-78-5) Symbolic Name Reference properties

[ParamDef](#page-60-0).[max](#page-60-1)

[TPS\_ECUC\_06085] Ordering of [MetaDataItem](#page-182-0)s of an [MetaDataType](#page-181-0)

**Id Heading**

**Id Heading**

false

<span id="page-273-1"></span>**E.8.6 Deleted Constraints in 4.2.2**

none

none

[\[constr\\_5505\]](#page-89-6) Configuration class of the elements of the [EcucQueryExpression](#page-88-2) [\[constr\\_5506\]](#page-37-2) Applicability of [postBuildVariantMultiplicity](#page-36-0) attribute

[BuildVariantSupport](#page-31-4) is set to false

[\[constr\\_5507\]](#page-32-4) Value of [EcucContainerDef](#page-35-0).[postBuildVariantMultiplicity](#page-36-0) if [post-](#page-31-4)

[\[constr\\_5509\]](#page-32-5) Value of [postBuildVariantMultiplicity](#page-47-0) if [postBuildVariantSupport](#page-31-4) is

[\[constr\\_5510\]](#page-32-6) Value of [postBuildVariantValue](#page-47-2) if [postBuildVariantSupport](#page-31-4) is set to

**Table E.30: Changed Constraints in 4.2.2**

<span id="page-273-2"></span>**E.9 Change History between AUTOSAR R4.3.0 against R4.2.2**

[\[TPS\\_ECUC\\_02147\]](#page-111-1) Introducing new post build variants at post build configuration time

[\[TPS\\_ECUC\\_06083\]](#page-61-2) Attribute [EcucFloatParamDef](#page-60-0).[min](#page-61-0).[intervalType](#page-299-1) is not defined [\[TPS\\_ECUC\\_06084\]](#page-61-3) Attribute [EcucFloatParamDef](#page-60-0).[max](#page-60-1).[intervalType](#page-299-1) is not defined

[\[TPS\\_ECUC\\_06086\]](#page-185-1) Relevance of the order of [MetaDataItem](#page-182-0)s of an [MetaDataType](#page-181-0)

[\[TPS\\_ECUC\\_06082\]](#page-61-1) Definition of interval type for [EcucFloatParamDef](#page-60-0).[min](#page-61-0) and [EcucFloat-](#page-60-0)

**Table E.31: Added Traceables in 4.3.0**

[\[TPS\\_ECUC\\_08042\]](#page-235-5) The value of the [EcucModuleDef](#page-31-1).[postBuildVariantSupport](#page-31-4) attribute in the VSMD in case it is set to true in the StMD

**Table E.32: Changed Traceables in 4.3.0**

274 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Id Heading**

<span id="page-274-0"></span>**E.9.4 Added Constraints in 4.3.0**

[antRef](#page-169-1)s

<span id="page-274-1"></span>**E.9.5 Changed Constraints in 4.3.0**

defined

<span id="page-274-2"></span>**E.9.6 Deleted Constraints in 4.3.0**

<span id="page-274-4"></span>**E.10.1 Added Specification Items in 4.3.1**

**Number Heading**

**Id Heading**

none

[NameValue](#page-71-2) set to true

[constr\_3228] EcucSymbolicNameReferenceDef presupposes [requiresSymbolic-](#page-71-2)

[\[constr\\_3233\]](#page-54-3) [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [valueConfig-](#page-48-0)[Class](#page-48-0) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1) [\[constr\\_3234\]](#page-55-1) [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [multiplicity-](#page-47-3)[ConfigClass](#page-47-3) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1) [\[constr\\_3235\]](#page-37-1) [EcucModuleDef](#page-31-1) that relies on [EcucContainerDef](#page-35-0)s with [multiplicityCon](#page-47-3)[figClass](#page-47-3) set to [Link](#page-51-4)/[PostBuild](#page-51-5) of another [EcucModuleDef](#page-31-1) [\[constr\\_3236\]](#page-54-1) [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [postBuildVari-](#page-47-2)

[\[constr\\_3237\]](#page-54-2) [EcucModuleDef](#page-31-1) that relies on [EcucCommonAttributes](#page-47-1) with [postBuildVari](#page-47-0)[antMultiplicity](#page-47-0) set to true of another [EcucModuleDef](#page-31-1) [\[constr\\_3238\]](#page-38-4) [EcucModuleDef](#page-31-1) that relies on [EcucContainerDef](#page-35-0) with [postBuildVariant-](#page-36-0)

[\[constr\\_3307\]](#page-170-1) ShortNames of [PredefinedVariant](#page-304-2)s referenced by [EcucPostBuildVari-](#page-169-1)

**Table E.33: Added Constraints in 4.3.0**

[\[constr\\_3217\]](#page-134-2) Symbolic name reference shall point only to containers with a symbolic name value

**Table E.34: Changed Constraints in 4.3.0**

<span id="page-274-3"></span>**E.10 Change History between AUTOSAR R4.3.0 against R4.3.1**

**Table E.35: Added Specification Items in 4.3.1**

275 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_06087\]](#page-60-3) INF and -INF allowed as defaultValue in EcucFloatParamDef

[antValue](#page-47-2) set to true of another [EcucModuleDef](#page-31-1)

[Multiplicity](#page-36-0) set to true of another [EcucModuleDef](#page-31-1)

**Id Heading**

<span id="page-275-0"></span>**E.10.2 Changed Specification Items in 4.3.1**

<span id="page-275-1"></span>**E.10.3 Deleted Specification Items in 4.3.1**

<span id="page-275-2"></span>**E.10.4 Added Constraints in 4.3.1**

<span id="page-275-3"></span>**E.10.5 Changed Constraints in 4.3.1**

<span id="page-275-4"></span>**E.10.6 Deleted Constraints in 4.3.1**

<span id="page-275-6"></span>**E.11.1 Added Specification Items in 4.4.0**

**Number Heading**

[\[TPS\\_ECUC\\_06074\]](#page-137-0) Invalid configuration due to symbolic name values

**Table E.36: Changed Specification Items in 4.3.1**

<span id="page-275-5"></span>**E.11 Change History between AUTOSAR R4.3.1 against R4.4.0**

**Table E.37: Added Specification Items in 4.4.0**

276 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[TPS\_ECUC\_02148] Replacement for EcucSymbolicNameReferenceDef

**Number Heading**

none

none

none

none

<span id="page-276-0"></span>**E.11.2 Changed Specification Items in 4.4.0**

[\[TPS\\_ECUC\\_02063\]](#page-78-6) Parameters with [symbolicNameValue](#page-56-1) = true

the implementation

[TPS\_ECUC\_02032] EcucSymbolicNameReferenceDef properties

[\[constr\\_3449\]](#page-111-2) Impact of [postBuildVariantUsed](#page-110-4) value set to FALSE

[\[constr\\_3450\]](#page-111-3) [postBuildVariantUsed](#page-110-4) value in case of post build [VariationPoint](#page-314-0)s

striction in case [postBuildVariantSupport](#page-31-4) is set to TRUE

striction in case [postBuildVariantSupport](#page-31-4) is set to FALSE **Table E.40: Added Constraints in 4.4.0**

277 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[EcucModuleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) value setting re-

[EcucModuleConfigurationValues](#page-109-0).[postBuildVariantUsed](#page-110-4) value setting re-

[TPS\_ECUC\_02145] Attribute [requiresSymbolicNameValue](#page-71-2)

scription

<span id="page-276-1"></span>**E.11.3 Deleted Specification Items in 4.4.0**

**Number Heading**

<span id="page-276-2"></span>**E.11.4 Added Constraints in 4.4.0**

<span id="page-276-3"></span>**E.11.5 Changed Constraints in 4.4.0**

**Number Heading**

[\[constr\\_3451\]](#page-112-1)

[\[constr\\_3452\]](#page-112-2)

none

[\[TPS\\_ECUC\\_02147\]](#page-111-1) Introducing new post build variants at post build configuration time

**Table E.38: Changed Specification Items in 4.4.0**

[TPS\_ECUC\_03036] EcucSymbolicNameReferenceDef translates to a [EcucReference-](#page-131-0)[Value](#page-131-0) in the ECU Configuration Value description **Table E.39: Deleted Specification Items in 4.4.0**

Configuration Value description

[EcucReferenceValue](#page-131-0) describes [EcucReferenceDef](#page-72-0)s, [Ecuc-](#page-73-1)[ChoiceReferenceDef](#page-73-1)s, and [EcucForeignReferenceDef](#page-74-1)s in the Ecu

The [shortName](#page-305-0) of the referenced container provides the symbolic name in

Parameters without parameter definitions in the Ecuc Parameter Value de-

**Number Heading**

[\[TPS\\_ECUC\\_03028\]](#page-130-5)

[\[TPS\\_ECUC\\_03037\]](#page-134-4)

[\[TPS\\_ECUC\\_06012\]](#page-239-4)

<span id="page-277-0"></span>**E.11.6 Deleted Constraints in 4.4.0**

[NameValue](#page-71-2) set to true

<span id="page-277-2"></span>**E.12.1 Added Specification Items in 19-11**

[enceDef](#page-74-1)

<span id="page-277-3"></span>**E.12.2 Changed Specification Items in 19-11**

[\[TPS\\_ECUC\\_01007\]](#page-237-4) min, max values of parameters in the VSMD [\[TPS\\_ECUC\\_01025\]](#page-252-1) Generate and extract activities are fully automatic

[\[TPS\\_ECUC\\_06032\]](#page-58-5) Min and max values in [EcucIntegerParamDef](#page-59-1) [\[TPS\\_ECUC\\_06033\]](#page-60-6) Min and max values in [EcucFloatParamDef](#page-60-0)

**Number Heading**

**Number Heading**

[\[TPS\\_ECUC\\_06088\]](#page-75-5)

[\[TPS\\_ECUC\\_06010\]](#page-239-1)

[constr\_3228] EcucSymbolicNameReferenceDef presupposes [requiresSymbolic-](#page-71-2)

**Table E.41: Deleted Constraints in 4.4.0**

<span id="page-277-1"></span>**E.12 Change History between AUTOSAR R4.4.0 against R19-11**

**Table E.42: Added Specification Items in 19-11**

[\[TPS\\_ECUC\\_01001\]](#page-231-3) [lowerMultiplicity](#page-44-1) and [upperMultiplicity](#page-45-0) of modules in the VSMD [\[TPS\\_ECUC\\_01005\]](#page-237-3) Origin attribute of parameters in the VSMD that are taken over from the StMD

[\[TPS\\_ECUC\\_04004\]](#page-242-2) Iterative development of the ECU Configuration Value description

[\[TPS\\_ECUC\\_06031\]](#page-195-2) Interaction of Complex Driver with standardized AUTOSAR BSW modules

**Table E.43: Changed Specification Items in 19-11**

278 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

lowerMultiplicity of the parameter definition is bigger than zero

[\[TPS\\_ECUC\\_01035\]](#page-237-5) UUID of elements in the VSMD that are taken over from the StMD

Specification of the [destinationType](#page-74-2) format in a [EcucForeignRefer-](#page-74-1)

Existence of a parameter in the Ecuc Parameter Value description in case the

**Number Heading**

<span id="page-278-0"></span>**E.12.3 Deleted Specification Items in 19-11**

[TPS\_ECUC\_02148] Replacement for EcucSymbolicNameReferenceDef [TPS\_ECUC\_06085] Ordering of [MetaDataItem](#page-182-0)s of an [MetaDataType](#page-181-0)

[\[constr\\_5059\]](#page-185-0) Ordering of [MetaDataItem](#page-182-0)s of a [MetaDataType](#page-181-0)

**Table E.44: Deleted Specification Items in 19-11**

**Table E.45: Added Constraints in 19-11**

<span id="page-278-4"></span>**E.13 Change History between AUTOSAR R19-11 against R20-11**

**Table E.46: Added Specification Items in R20-11**

279 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[TPS\\_ECUC\\_02149\]](#page-24-4) Existence of [EcucDefinitionCollection](#page-24-0).[module](#page-24-1)

[\[TPS\\_ECUC\\_02151\]](#page-107-3) Existence of [EcucValueCollection](#page-107-0).[ecucValue](#page-107-1) [\[TPS\\_ECUC\\_02152\]](#page-107-4) [EcucModuleConfigurationValues](#page-109-0).[container](#page-110-3)

[\[TPS\\_ECUC\\_02150\]](#page-32-7) Existence of [EcucModuleDef](#page-31-1).[container](#page-31-3)

**Number Heading**

<span id="page-278-1"></span>**E.12.4 Added Constraints in 19-11**

<span id="page-278-2"></span>**E.12.5 Changed Constraints in 19-11**

<span id="page-278-3"></span>**E.12.6 Deleted Constraints in 19-11**

**Number Heading**

<span id="page-278-5"></span>**E.13.1 Added Specification Items in R20-11**

<span id="page-278-6"></span>**E.13.2 Changed Specification Items in R20-11**

**Number Heading**

none

none

none

<span id="page-279-0"></span>**E.13.3 Deleted Specification Items in R20-11**

[TPS\_ECUC\_02088] Configuration Editor shall display the content of the [longName](#page-300-1) to users

Value descriptions

[ConfigurationValues](#page-109-0)

structures

<span id="page-279-1"></span>**E.13.4 Added Constraints in R20-11**

quired

ways required

**Number Heading**

[\[constr\\_3583\]](#page-82-11)

[\[constr\\_3590\]](#page-107-7)

[TPS\_ECUC\_04002] ECU Configuration Editor shall be able to merge ECU Configuration

[TPS\_ECUC\_04003] ECU Configuration Editor shall be able to work with subsets of parameters [TPS\_ECUC\_04005] ECU Configuration Editor shall be able to generate and import [EcucModule-](#page-109-0)

[TPS\_ECUC\_06071] ECU Configuration Editor shall be able to read parameter values in any order [TPS\_ECUC\_06073] The ECU Configuration Editor shall be able to work with arbitrary package

**Table E.47: Deleted Specification Items in R20-11**

[\[constr\\_3570\]](#page-46-4) [EcucDefinitionElement](#page-44-0).[lowerMultiplicity](#page-44-1) always required

[\[constr\\_3573\]](#page-47-8) [EcucAbstractConfigurationClass](#page-50-2).[configClass](#page-50-0) always required [\[constr\\_3574\]](#page-47-9) [EcucAbstractConfigurationClass](#page-50-2).[configVariant](#page-50-1) always required

[\[constr\\_3576\]](#page-69-1) [EcucInstanceReferenceDef](#page-76-0).[destinationContext](#page-76-1) always required [\[constr\\_3577\]](#page-69-2) [EcucInstanceReferenceDef](#page-76-0).[destinationType](#page-76-2) always required [\[constr\\_3578\]](#page-69-3) [EcucForeignReferenceDef](#page-74-1).[destinationType](#page-74-2) always required

[\[constr\\_3581\]](#page-70-5) [EcucDestinationUriDefSet](#page-81-1).[destinationUriDef](#page-81-2) always required [\[constr\\_3582\]](#page-82-10) [EcucDestinationUriDef](#page-81-0).[destinationUriPolicy](#page-81-3) always required

[EcucDestinationUriPolicy](#page-82-0).[destinationUriNestingContract](#page-82-4) always re-

[EcucModuleConfigurationValues](#page-109-0).[implementationConfigVariant](#page-110-0) al-

[\[constr\\_3572\]](#page-47-7) [EcucParameterDef](#page-56-0).[symbolicNameValue](#page-56-1) always required

[\[constr\\_3575\]](#page-55-2) [EcucEnumerationLiteralDef](#page-66-1).[origin](#page-66-2) always required

[\[constr\\_3579\]](#page-70-3) [EcucReferenceDef](#page-72-0).[destination](#page-72-1) always required

[\[constr\\_3584\]](#page-86-5) [EcucQuery](#page-88-0).[ecucQueryExpression](#page-88-1) always required [\[constr\\_3585\]](#page-98-0) [EcucConditionFormula](#page-99-2).[ecucQuery](#page-99-3) always required

[\[constr\\_3588\]](#page-107-5) [EcucValueCollection](#page-107-0).[ecuExtract](#page-107-2) always required

[\[constr\\_3586\]](#page-98-1) [EcucConditionFormula](#page-99-2).[ecucQueryString](#page-99-4) always required

[\[constr\\_3587\]](#page-102-5) [EcucValidationCondition](#page-102-1).[validationFormula](#page-102-3) always required

[\[constr\\_3589\]](#page-107-6) [EcucModuleConfigurationValues](#page-109-0).[ecucDefEdition](#page-110-1) always required

5

280 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[constr\\_3580\]](#page-70-4) [EcucUriReferenceDef](#page-80-1).[destinationUri](#page-80-2) always required

[\[constr\\_3571\]](#page-47-6) [EcucCommonAttributes](#page-47-1).[origin](#page-47-4) always required

**Number Heading**

4

**Table E.48: Added Constraints in R20-11**

<span id="page-280-2"></span>**E.14 Change History between AUTOSAR R20-11 against R21-11**

**Table E.49: Changed Specification Items in R21-11**

281 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[\[constr\\_3591\]](#page-107-8) [EcucModuleConfigurationValues](#page-109-0).[definition](#page-110-2) always required

[\[constr\\_3597\]](#page-129-2) [EcucAbstractReferenceValue](#page-130-0).[definition](#page-130-1) always required

[\[constr\\_3598\]](#page-129-3) [EcucInstanceReferenceValue](#page-133-1).[value](#page-133-2) always required

[\[constr\\_3599\]](#page-129-4) [EcucReferenceValue](#page-131-0).[value](#page-131-1) always required

[\[constr\\_5108\]](#page-198-2) [CddModuleId](#page-198-1) range restriction

<span id="page-280-0"></span>**E.13.5 Changed Constraints in R20-11**

<span id="page-280-1"></span>**E.13.6 Deleted Constraints in R20-11**

<span id="page-280-3"></span>**E.14.1 Added Specification Items in R21-11**

<span id="page-280-4"></span>**E.14.2 Changed Specification Items in R21-11**

[\[TPS\\_ECUC\\_06069\]](#page-109-3) Sorting criteria for Parameters on the Values side

**Number Heading**

none

none

none

[\[constr\\_3592\]](#page-116-2) [EcucContainerValue](#page-118-0).[definition](#page-118-1) always required [\[constr\\_3593\]](#page-116-3) [EcucParameterValue](#page-123-0).[definition](#page-124-0) always required [\[constr\\_3594\]](#page-122-2) [EcucNumericalParamValue](#page-127-1).[value](#page-127-4) always required [\[constr\\_3595\]](#page-122-3) [EcucTextualParamValue](#page-126-3).[value](#page-126-4) always required [\[constr\\_3596\]](#page-122-4) [EcucAddInfoParamValue](#page-128-3).[value](#page-128-4) always required

**Number Heading**

<span id="page-281-0"></span>**E.14.3 Deleted Specification Items in R21-11**

[TPS\_ECUC\_02043] Each [EcucContainerDef](#page-35-0) is [Identifiable](#page-295-0)

**Table E.50: Deleted Specification Items in R21-11**

[\[constr\\_5520\]](#page-78-2) [valueConfigClass](#page-48-0) attribute of [symbolicNameValue](#page-56-1) parameters

**Table E.51: Changed Constraints in R21-11**

<span id="page-281-4"></span>**E.15 Change History between AUTOSAR R21-11 against R22-11**

Multiple aggregation of container trees that include references to other

[subContainer](#page-38-3)s in the same aggregated container tree

**Table E.52: Added Specification Items in R22-11**

282 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Number Heading**

none

none

[TPS\_ECUC\_02006] Container definition

<span id="page-281-1"></span>**E.14.4 Added Constraints in R21-11**

<span id="page-281-2"></span>**E.14.5 Changed Constraints in R21-11**

<span id="page-281-3"></span>**E.14.6 Deleted Constraints in R21-11**

<span id="page-281-5"></span>**E.15.1 Added Specification Items in R22-11**

**Number Heading**

[\[TPS\\_ECUC\\_06089\]](#page-102-4)

**Number Heading**

Expression of optionality of containers, parameters and references in the

Rule for the creation of #define symbols in the header file for parameters

Ecuc Parameter Definition UML model

with the [symbolicNameValue](#page-56-1) set to TRUE

[\[TPS\\_ECUC\\_06037\]](#page-196-2) [apiServicePrefix](#page-31-7) attribute for Complex Driver module and Xfrm module **Table E.53: Changed Specification Items in R22-11**

[TPS\_ECUC\_06017] Existence of [upperMultiplicityInfinite](#page-45-1) and [upperMultiplicity](#page-45-0)

**Table E.54: Deleted Specification Items in R22-11**

[EcucDefinitionElement](#page-44-0).[upperMultiplicity](#page-45-0) or

Existence of [upperMultiplicityInfinite](#page-45-1) and [upperMultiplicity](#page-45-0) is

[EcucDefinitionElement](#page-44-0).[upperMultiplicityInfinite](#page-45-1) always required

Restriction for a reference destination in case of multiple aggregated

**Table E.55: Added Constraints in R22-11**

**Table E.56: Changed Constraints in R22-11**

283 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-282-0"></span>**E.15.2 Changed Specification Items in R22-11**

<span id="page-282-1"></span>**E.15.3 Deleted Specification Items in R22-11**

is mutually exclusive

[EcucParamConfContainerDef](#page-38-0)s

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

[\[constr\\_5325\]](#page-43-7)

[\[constr\\_5342\]](#page-46-5)

[\[constr\\_5345\]](#page-105-0)

<span id="page-282-2"></span>**E.15.4 Added Constraints in R22-11**

mutually exclusive

<span id="page-282-3"></span>**E.15.5 Changed Constraints in R22-11**

[\[constr\\_3023\]](#page-196-3) Usage of [apiServicePrefix](#page-31-7)

[\[TPS\\_ECUC\\_02009\]](#page-43-4)

[\[TPS\\_ECUC\\_02108\]](#page-135-1)

<span id="page-283-0"></span>**E.15.6 Deleted Constraints in R22-11**

<span id="page-283-2"></span>**E.16.1 Added Specification Items in R23-11**

StMD

[\[TPS\\_ECUC\\_06093\]](#page-219-2) J1939Rm callback functions

<span id="page-283-3"></span>**E.16.2 Changed Specification Items in R23-11**

<span id="page-283-4"></span>**E.16.3 Deleted Specification Items in R23-11**

and aggregations of

[EcucAbstractReferenceDef](#page-70-1)

**Number Heading**

**Number Heading**

**Number Heading**

[\[TPS\\_ECUC\\_06091\]](#page-28-1)

[\[TPS\\_ECUC\\_06092\]](#page-28-2)

[\[TPS\\_ECUC\\_02082\]](#page-75-4)

[\[TPS\\_ECUC\\_06082\]](#page-61-1)

[\[TPS\\_ECUC\\_06088\]](#page-75-5)

<span id="page-283-1"></span>**E.16 Change History between AUTOSAR R22-11 against R23-11**

**Table E.57: Added Specification Items in R23-11**

[\[TPS\\_ECUC\\_02042\]](#page-74-6) Specification of the [destinationType](#page-74-2) in a [EcucForeignReferenceDef](#page-74-1)

Specification of the [destinationType](#page-74-2) format in a

**Table E.58: Changed Specification Items in R23-11**

**Table E.59: Deleted Specification Items in R23-11**

284 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Definition of interval type for [EcucFloatParamDef](#page-60-0).[min](#page-61-0) and

[\[TPS\\_ECUC\\_02061\]](#page-76-4) Specification of the destinationType in a EcucInstanceReferenceDef

[EcucInstanceReferenceDef](#page-76-0)

[EcucFloatParamDef](#page-60-0).[max](#page-60-1)

[EcucForeignReferenceDef](#page-74-1)

[TPS\_ECUC\_02015] Origin information in parameter and reference definitions

Specification of the [destinationType](#page-76-2) in a

Matrix of allowed status value combinations of EcucParamConfContainerDef

EcucParameterDef/EcucAbstractReferenceDef/EcucContainerDef in the

Matrix of allowed status value combinations of referenced targets of a

none

<span id="page-284-0"></span>**E.16.4 Added Constraints in R23-11**

<span id="page-284-1"></span>**E.16.5 Changed Constraints in R23-11**

<span id="page-284-2"></span>**E.16.6 Deleted Constraints in R23-11**

[\[constr\\_5365\]](#page-48-2) Origin information in parameter and reference definitions

**Table E.60: Added Constraints in R23-11**

285 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Number Heading**

none

none

<span id="page-285-0"></span>**F Mentioned Class Tables**

<span id="page-285-1"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **ARPackage**

*[Referrable](#page-304-0)*

*Aggregated by* [ARPackage](#page-285-2)[.arPackage,](#page-286-2) [AUTOSAR](#page-286-0)[.arPackage](#page-286-3) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

Set, Unit, [UnitGroup,](#page-313-0) *UploadablePackageElement*, ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

<span id="page-285-2"></span>**Table F.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

5

286 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicabilityInfoSet, Application

> Partition, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModule Description, BswModuleEntry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceToBswModuleEntryBlueprintMapping, Collection, CompuMethod, Consistency NeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CpSoftwareCluster, Cp SoftwareClusterBinaryManifestDescriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResource Pool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, DataConstr, DataExchangePoint, DataTransformation Set, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, [Documentation,](#page-293-2) E2EProfileCompatibilityProps, [Ecuc](#page-24-0) [DefinitionCollection,](#page-24-0) [EcucDestinationUriDefSet,](#page-81-1) [EcucModuleConfigurationValues,](#page-109-0) [EcucModuleDef,](#page-31-1) [Ecuc](#page-107-0) [ValueCollection,](#page-107-0) EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, Flat Map, GeneralPurposeConnection, HwCategory, [HwElement,](#page-295-1) HwType, *IEEE1722TpConnection*, IPSec ConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, ImpositionTime DefinitionGroup, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycle InfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, Os TaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, PortPrototypeBlueprint, [PostBuildVariantCriterion,](#page-303-1) PostBuildVariantCriterionValueSet, [PredefinedVariant,](#page-304-2) RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, SwComponentMapping Constraints, *SwComponentType*, SwRecordLayout, [SwSystemconst,](#page-311-0) [SwSystemconstantValueSet,](#page-312-0) Swc BswMapping, System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, Tcp OptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

**Tags:**

<span id="page-286-5"></span>referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table F.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

<span id="page-286-4"></span>adminData [AdminData](#page-287-0) 0..1 aggr This represents the administrative data of an Autosar file.

<span id="page-286-3"></span>arPackage [ARPackage](#page-285-2) \* aggr This is the top level package in an AUTOSAR model.

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

5

287 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

atp.Splitkey=adminData xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

<span id="page-286-2"></span>arPackage [ARPackage](#page-285-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-286-1"></span>element [PackageableElement](#page-301-0) \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-286-0"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

intended for example to represent disclaimers and legal

Note that information about previous revisions can also be logged here. The entries shall be sorted descendant by date in order to reflect the history. Therefore the most recent entry representing the current version is denoted

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages are derived from. In particular in case of inconsistencies, the information in

represented by the standard model. It can be utilized to

4

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table F.3: AUTOSAR**

*Note* AdminData represents the ability to express administrative information and custom extensions for an

information can be given in general as well as related to a particular company.

file. There are basically the following kinds of meta-data

Beside that a custom extension of model-data is possible by

• The language and/or used languages.

• Document meta-data specific for a company

*Aggregated by* [AUTOSAR](#page-286-0)[.adminData,](#page-286-4) *[Describable](#page-292-1)*[.adminData,](#page-292-2) *[Identifiable](#page-295-0)*[.adminData](#page-296-0)

*Attribute Type Mult. Kind Note*

notes.

<span id="page-287-0"></span>element. This administration information is to be treated as meta-data such as revision id or state of the

• Revision information covering e.g. revision number, state, release date, changes. Note that this

<span id="page-287-1"></span>[DocRevision](#page-292-0) \* aggr This allows to denote information about the current

first. **Tags:**

**Tags:**

language LEnum 0..1 attr This attribute specifies the master language of the

sdg Sdg \* aggr This property allows to keep special data which is not

5

288 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

revision of the object.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=50 xml.typeElement=false xml.typeWrapperElement=false

the master language is priority. **Tags:** xml.sequenceOffset=20

keep e.g. tool specific data. **Stereotypes:** atpSplitable

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

atp.Splitkey=sdg.sdgCaption.shortName

**Tags:** xml.sequenceOffset=20

*Class* **AUTOSAR**

*Class* **AdminData**

*Base ARObject*

docRevision (ordered)

*Package* M2::MSR::AsamHdo::AdminData

• Special data

in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlain Text. The content of each entry can be used for illustration of the language. The used language itself depends on the language attribute in the entry.

**Tags:** xml.sequenceOffset=30

4

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

<span id="page-288-0"></span>**Table F.4: AdminData**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

target AtpFeature 1 ref This is the target of the instance ref.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-290-1)[connector](#page-291-0)

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*[Referrable](#page-304-0)*, *[SwConnector](#page-306-1)*

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

*Aggregated by* Collection.collectedInstance, Collection.sourceInstance, DocumentationContext.feature, [EcucInstance](#page-133-1)

base AtpClassifier 1 ref This is the base from which navigation path begins.

<span id="page-288-1"></span>**Table F.5: AnyInstanceRef**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

**Table F.6: AssemblySwConnector**

289 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

[ReferenceValue](#page-133-1)[.value,](#page-133-2) FlatInstanceDescriptor.ecuExtractReference, FlatInstanceDescriptor.upstream Reference, RptContainer.byPassPoint, RptHook.rptArHook, ViewMap.firstElementInstance, ViewMap.

AtpFeature \* ref This is one step in the navigation path specified by the instance ref.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

InstanceRef

InstanceRef

**InstanceRef implemented by:** PPortInComposition

**InstanceRef implemented by:** RPortInComposition

**Stereotypes:** atpDerived

*Class* **AdminData**

*Class* **AnyInstanceRef**

contextElement (ordered)

*Base ARObject*, *AtpInstanceRef*

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

secondElementInstance *Attribute Type Mult. Kind Note*

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

This relation is made as an association because

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

• the vendor specific EcucModuleDef used in this Bsw Implementation if it represents a single module • several EcucModuleDefs used in this Bsw

Implementation if it represents a cluster of modules

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library **Tags:** xml.roleWrapperElement=true

will translate to Can\_123\_v11r456\_Write.

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

• it follows the pattern of the SWCT

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

*Class* **BswImplementation**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

<span id="page-289-1"></span>[EcucModule](#page-109-0) [ConfigurationValues](#page-109-0)

<span id="page-289-2"></span>[EcucModule](#page-109-0) [ConfigurationValues](#page-109-0)

arRelease Version

preconfigured Configuration

recommended Configuration

vendorSpecific ModuleDef

the same BswBehavior.

*[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:** atp.recommendedPackage=BswImplementations

behavior BswInternalBehavior 0..1 ref The behavior of this implementation.

<span id="page-289-3"></span>[EcucModuleDef](#page-31-1) \* ref Reference to

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *Implementation*, *[MultilanguageReferrable](#page-300-0)*,

<span id="page-289-0"></span>Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

vendorApiInfix [Identifier](#page-298-0) 0..1 attr In driver modules which can be instantiated several times

**Table F.7: BswImplementation**

290 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

SWS>.

upper multiplicity =1.

See also SWS\_BSW\_00102.

AUTOSAR.

value shall be defined when deriving objects from the

define the value of the identifier if the CIdentifier in

For more details refer to TPS\_StandardizationTemplate.

*Primitive* **CIdentifier**

<span id="page-290-0"></span>**Tags:**

xml.xsd.type=string

*Class* **CompositionSwComponentType**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

<span id="page-290-2"></span>[Prototype](#page-306-0)

component [SwComponent](#page-306-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

blueprintValue String 1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

<span id="page-290-1"></span>**Table F.8: CIdentifier**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-306-0)s (that in turn are typed by

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*, *SwComponentType*

SwComponentTypes) as well as [SwConnector](#page-306-1)s for primarily connecting [SwComponentPrototype](#page-306-0)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

question is part of a blueprint.

\* aggr The instantiated components that are part of this composition. The aggregation of

resolved post-build, the deselected

extract during the ECU integration.

supplier for filling the internal structure. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

not scheduled by the RTE.

**Tags:**

5

291 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Point.shortLabel

[SwComponentPrototype](#page-306-0) is subject to variability with the purpose to support the conditional existence of a [SwComponentPrototype](#page-306-0). Please be aware: if the conditional existence of [SwComponentPrototype](#page-306-0)s is

[SwComponentPrototype](#page-306-0)s are still contained in the ECUs build but the instances are inactive in that they are

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the [CompositionSwComponentType](#page-290-1) could be to deliver an empty [CompositionSwComponentType](#page-290-1) to e.g. a

atp.Splitkey=component.shortName, component.variation

**Tags:** xml.attribute=true

*Note* This datatype represents a string, that follows the rules of C-identifiers.

xml.xsd.customType=C-IDENTIFIER xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*

*Attribute Type Mult. Kind Note*

connection among [PortPrototype](#page-303-0)s. They can have

[CompositionSwComponentType](#page-290-1). Details are refined

atp.Splitkey=connector.shortName, connector.variation

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of [CompositionSwComponentType](#page-290-1)s. In this case it would be reasonable to be able to also provide the intended mapping to the [ImplementationDataType](#page-298-1)s. However, this mapping shall be informal and not technically binding for the implementors mainly because

The aggregation of [SwConnector](#page-306-1)s is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with [AssemblySwConnector](#page-288-1)s between ApplicationSwComponentTypes and [ServiceSwComponentType](#page-305-1)s during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

for the used ApplicationDataTypes in

the RTE generator is not concerned about the [CompositionSwComponentType](#page-290-1)s.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner [PortPrototype](#page-303-0) matches then the mapping to [ImplementationDataType](#page-298-1)s is not

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

many roles in the context of a

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

impacting compatibility. **Stereotypes:** atpSplitable

**Tags:**

5

292 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

DataTypeMappingSet \* ref Reference to the DataTypeMappingSet to be applied

**Tags:**

4

<span id="page-291-0"></span>connector [SwConnector](#page-306-1) \* aggr [SwConnector](#page-306-1)s have the principal ability to establish a

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

PhysicalDimensionMappingSet that is applicable in

4

<span id="page-292-1"></span>**Table F.9: CompositionSwComponentType**

*Note* This meta-class represents the ability to add a descriptive documentation to non identifiable elements.

*Subclasses* CyclicTiming, EventControlledTiming, HwElementConnector, HwPinConnector, HwPinGroupConnector, I PduTiming, Ipv4DhcpServerConfiguration, Ipv6DhcpServerConfiguration, PncMapping, Socket Connection, *TransformationComSpecProps*, *TransformationDescription*, *TransformationISignalProps*

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-292-0"></span>**Table F.10: Describable**

*Note* This meta-class represents the ability to maintain information which relates to revision management of

5

293 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

describable object. **Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-20

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

of the Describable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

**Tags:**

<span id="page-292-2"></span>adminData [AdminData](#page-287-0) 0..1 aggr This represents the administrative data for the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

0..1 ref This reference identifies the

the context of the enclosing

[CompositionSwComponentType](#page-290-1). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-290-1).

*Class* **CompositionSwComponentType**

*Class Describable* (abstract)

desc MultiLanguageOverview Paragraph

*Class* **DocRevision**

*Base ARObject*

*Package* M2::MSR::AsamHdo::AdminData

*Aggregated by* [AdminData](#page-287-0)[.docRevision](#page-287-1)

documents or objects.

*Base ARObject*

PhysicalDimension MappingSet

physical Dimension Mapping

issued the current revision of the document or document

4

question was released **Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=60

comparison to its predecessor.

**Tags:** xml.sequenceOffset=20

second predecessor of the object.

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

This attribute is used if the object is the result of a merge process in which two branches are merged in to one new

current file according to the configuration management plan. It is a NameToken until possible states are

predecessor of the object. **Tags:** xml.sequenceOffset=30

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=100 xml.typeElement=false xml.typeWrapperElement=false

fragment.

**Tags:**

revision.

standardized.

means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects

PredefinedChapter 0..1 aggr This is the content of the documentation related to the

specified contexts.

**Tags:** xml.sequenceOffset=200

date DateTime 1 attr This specifies the date and time, when the object in

<span id="page-293-1"></span>issuedBy String 0..1 attr This is the name of an individual or an organization who

modification Modification \* aggr This property represents one particular modification in

<span id="page-293-0"></span>revisionLabel RevisionLabelString 0..1 attr This attribute represents the version number of the object.

revisionLabelP1 RevisionLabelString 0..1 attr This attribute represents the version number of the first

revisionLabelP2 RevisionLabelString 0..1 attr This attribute represents the version number of the

state NameToken 0..1 attr The attribute state represents the current state of the

<span id="page-293-2"></span>**Table F.11: DocRevision**

*Note* This meta-class represents the ability to handle a so called standalone documentation. Standalone

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0) [Element](#page-301-0)*, *[Referrable](#page-304-0)*, *UploadableDesignElement*, *UploadablePackageElement*

context DocumentationContext \* aggr This is the context of the particular documentation.

**Table F.12: Documentation**

294 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

**Tags:** atp.recommendedPackage=Documentations

*Attribute Type Mult. Kind Note*

*Class* **DocRevision**

*Class* **Documentation**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

documentation Content

and instances.

*Attribute Type Mult. Kind Note*

Should not be confused with a static byte length reserved for each frame by some platforms (e.g. FlexRay). The frameLength of zero bytes is allowed. Please consider also TPS\_SYST\_02255.

atpVariation: The content of a frame can be variable.

atp.Splitkey=pduToFrameMapping.shortName, pduTo

different channels. If a frame has no frame triggering, it won't be sent at all. A frame triggering has assigned

References for both the sender and the receiver side shall be included when the system is completely defined.

Triggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be

exactly one frame, which it triggers.

which sends and/or receives the frame.

defined for NmPdus and XCP Pdus. **Stereotypes:** atpSplitable; atpVariation

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

**Stereotypes:** atpSplitable; atpVariation

FrameMapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

*Class Frame* (abstract)

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class FrameTriggering* (abstract)

*Aggregated by PhysicalChannel*.frameTriggering

pduToFrame Mapping

<span id="page-294-0"></span>frame sent on a channel.

*Subclasses AbstractEthernetFrame*, CanFrame, FlexrayFrame, *LinFrame*

*Attribute Type Mult. Kind Note*

in is handled by the Bus interface. *Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* Data frame which is sent over a communication medium. This element describes the pure Layout of a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

frameLength Integer 0..1 attr The used length (in bytes) of the referencing frame.

PduToFrameMapping \* aggr A frames layout as a sequence of Pdus.

<span id="page-294-1"></span>**Table F.13: Frame**

*Note* The FrameTriggering describes the instance of a frame sent on a channel and defines the manner of

*Subclasses* CanFrameTriggering, EthernetFrameTriggering, FlexrayFrameTriggering, LinFrameTriggering

frame [Frame](#page-294-0) 0..1 ref One frame can be triggered several times, e.g. on

pduTriggering [PduTriggering](#page-302-1) \* ref This reference provides the relationship to the Pdu

framePort FramePort \* ref References to the FramePort on every ECU of the system

**Table F.14: FrameTriggering**

295 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Tags:**

triggering (timing information) and identification of a frame on the channel, on which it is sent.

For the same frame, if FrameTriggerings exist on more than one channel of the same cluster the fan-out/

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Tags:**

*Class* **HwElement**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class Identifiable* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

hwElement Connection

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *HwDescriptionEntity*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

hwPinGroup HwPinGroup \* aggr This aggregation is used to describe the connection

nestedElement [HwElement](#page-295-1) \* ref This association is used to establish hierarchies of hw

**Table F.15: HwElement**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

296 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-295-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

possible categories and attributes are defined in HwCategory.

**Tags:** atp.recommendedPackage=HwElements

<span id="page-295-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

HwElementConnector \* aggr This represents one particular connection between two

**Tags:**

**Tags:**

**Tags:**

hardware elements.

xml.sequenceOffset=110

**Stereotypes:** atpSplitable; atpVariation

Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=nestedElement.hwElement, nested

Group.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

xml.sequenceOffset=90

any hierarchy level).

xml.sequenceOffset=70

atp.Splitkey=hwPinGroup.shortName, hwPin

atp.Splitkey=hwElementConnection, hwElement

facilities of a hardware element. Note that hardware

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

4

*Subclasses* [ARPackage,](#page-285-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnected Indicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibit Source, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, Dlt LogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOC*

*ExecutableEntityRefAbstract*, EcuPartition, [EcucContainerValue,](#page-118-0) *[EcucDefinitionElement](#page-44-0)*, [Ecuc](#page-81-0) [DestinationUriDef,](#page-81-0) [EcucEnumerationLiteralDef,](#page-66-1) [EcucQuery,](#page-88-0) [EcucValidationCondition,](#page-102-1) EndToEnd Protection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *[FrameTriggering](#page-294-1)*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttribute Def, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSec Rule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, Lin ScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *Nm Cluster*, NmEcu, *NmNode*, NvBlockDescriptor, *[PackageableElement](#page-301-0)*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, [PduTriggering,](#page-302-1) PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RteEventIn CompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, Secure CommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContext Props, *ServerCallPoint*, *[ServiceNeeds](#page-305-2)*, SignalServiceTranslationElementProps, SignalServiceTranslation

EventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElement*

<span id="page-296-0"></span>adminData [AdminData](#page-287-0) 0..1 aggr This represents the administrative data for the identifiable

5

297 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

Proxy, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

*Reference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, [SwService](#page-311-1) [Arg,](#page-311-1) SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImpl Mapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilter ActionDestPortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, SwitchStreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, SystemSignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftware ClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls CryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPoint

*Class Identifiable* (abstract)

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-297-2"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-297-1"></span>introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table F.16: Identifiable**

298 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-297-3"></span>uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-297-0"></span>desc MultiLanguageOverview Paragraph

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

*Primitive* **Identifier**

**Tags:**

*Class* **ImplementationDataType**

C-code.

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

dynamicArray SizeProfile

isStructWith Optional Element

*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

xml.xsd.type=string

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-298-0"></span>programming languages define for their Identifiers.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

<span id="page-298-1"></span>**Table F.17: Identifier**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-285-1)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

299 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:** xml.attribute=true

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

missing the interval shall be considered as "CLOSED".

**Tags:** xml.attribute=true

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-299-2"></span>**Table F.18: ImplementationDataType**

**Table F.19: IntervalTypeEnum**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType [IntervalTypeEnum](#page-299-2) 0..1 attr This specifies the type of the interval. If the attribute is

**Table F.20: Limit**

300 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

*Enumeration* **IntervalTypeEnum**

*Literal Description*

*Primitive* **Limit**

**Tags:**

<span id="page-299-1"></span>xml.xsd.type=string

*Note* This enumerator specifies the type of an interval. *Aggregated by* [Limit](#page-299-0)[.intervalType,](#page-299-1) LimitValueVariationPoint.intervalType

<span id="page-299-3"></span>closed The area is limited by the value given. The value itself is included. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-299-0"></span>Point but has the additional attribute intervalType.

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

<span id="page-299-4"></span>open The area is limited by the value given. The value itself is not included.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

ImplementationData TypeElement

subElement (ordered)

*Class* **MlFormula**

*Package* M2::MSR::Documentation::BlockElements::Formula

*Base ARObject*, *DocumentViewSelectable*, *Paginateable*

*Attribute Type Mult. Kind Note*

[informalFormula](#page-86-1)

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Referrable](#page-304-0)*

<span id="page-300-1"></span>longName MultilanguageLong Name

<span id="page-300-3"></span>IPdus.

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **NPdu**

*Note* This meta-class represents the ability to express a formula in a documentation. The formula can be

*Aggregated by* DocumentationBlock.formula, [EcucConditionSpecification](#page-99-0)[.informalFormula,](#page-99-7) [EcucDerivationSpecification](#page-86-0)[.](#page-86-1)

formulaCaption Caption 0..1 aggr This element specifies the identification or heading of a

genericMath MultiLanguagePlainText 0..1 aggr this rpresents the semantic and mathematical

lGraphic LGraphic \* aggr This represents a formula as an embedded figure.

texMath MultiLanguagePlainText 0..1 aggr this is the TeX representation of TeX formula. A TeX

verbatim MultiLanguageVerbatim 0..1 aggr this represents a formula using only text and white-space.

<span id="page-300-0"></span>**Table F.21: MlFormula**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table F.22: MultilanguageReferrable**

*Note* This is a Pdu of the Transport Layer. The main purpose of the TP Layer is to segment and reassemble

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

**Table F.23: NPdu**

301 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*[PackageableElement](#page-301-0)*, *[Pdu](#page-302-0)*, *[Referrable](#page-304-0)*, *UploadableDesignElement*, *UploadablePackageElement*

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-295-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

The rendering system can use the representation which is most appropriate.

<span id="page-300-2"></span>expressed by various means. If more than one representation is available, they need to be consistent.

formula.

**Tags:**

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=80

xml.roleWrapperElement=false xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

code or whatever appears approprate. **Tags:** xml.sequenceOffset=50

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

descriptions which are processed by a math-processor.

formula can be processed by a TeX or a LaTeX processor.

It can be used to denote the formula in a kind of pseudo

Data that is transmitted in the NmPdu. The counting of the startPosition starts at the beginning of the NmPdu

not aggregate any ISignalToIPduMappings it still may contain UserData that is set via Nm\_SetUserData(). If the ISignalToIPduMapping exists then the nmDataInformation

this bit-pattern. This attribute can only be used if the nm

regardless whether Cbv or Nid are used.

<span id="page-301-1"></span>DataInformation attribute is set to true.

*Class* **NmPdu**

iSignalToIPdu Mapping

nmData Information

nmVote Information

unusedBit Pattern

*Note* Network Management Pdu

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

*[PackageableElement](#page-301-0)*, *[Pdu](#page-302-0)*, *[Referrable](#page-304-0)*, *UploadableDesignElement*, *UploadablePackageElement*

ISignalToIPduMapping \* aggr This optional aggregation is used to describe NmUser

Boolean 0..1 attr Defines if the Pdu contains NM Data. If the NmPdu does

Boolean 0..1 attr Defines if the Pdu contains NM Vote information.

**Table F.24: NmPdu**

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints

*Base ARObject*, *AbstractNumericalVariationPoint*, *AttributeValueVariationPoint*, *FormulaExpression*, *Sw*

<span id="page-301-0"></span>**Table F.25: NumericalValueVariationPoint**

**Table F.26: PackageableElement**

302 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Note that this class might be used in the extended meta-model only.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Note* This class represents an attribute value variation point for Numerical attributes.

Integer 0..1 attr AUTOSAR COM is filling not used areas of an Pdu with

attribute shall be ignored.

<span id="page-301-2"></span>**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **NumericalValueVariationPoint**

*SystemconstDependentFormula*

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses [ARElement](#page-285-1)*, EnumerationMappingTable, *FibexElement*

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* VariationPointProxy.valueAccess

*Class PackageableElement* (abstract)

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

length (true) or not (false). Please note that the usage of

defined. One I-Pdu can be triggered on different channels (PduR fan-out). The Pdu routing by the PduR is only

Nevertheless is the reference to the Pdu element necessary since the PduTriggering element is also used to specify the sending and receiving connections to Ecu

References for both the sender and the receiver side shall be included when the system is completely defined.

Triggerings that are implemented by the PduTriggering. The reference is optional since no ISignalTriggering can

atp.Splitkey=iSignalTriggering.iSignalTriggering, iSignal

which sends and/or receives the I-PDU.

be defined for DCM and Multiplexed Pdus. **Stereotypes:** atpSplitable; atpVariation

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

allowed for subclasses of IPdu.

this attribute is restricted by [constr\_3448].

The Pdu length of zero bytes is allowed.

(containing a dynamical length signal), this value indicates the maximum data length. It should be noted that in former AUTOSAR releases (Rel 2.1, Rel 3.0, Rel 3.1, Rel 4.0 Rev. 1) this parameter was defined in bits.

*Class Pdu* (abstract)

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **PduTriggering**

*Aggregated by PhysicalChannel*.pduTriggering

hasDynamic Length

iSignal Triggering

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

length UnlimitedInteger 0..1 attr Pdu length in bytes. In case of dynamic length IPdus

**Table F.27: Pdu**

*Note* The PduTriggering describes on which channel the IPdu is transmitted. The Pdu routing by the PduR is

iPdu [Pdu](#page-302-0) 0..1 ref Reference to the Pdu for which the PduTriggering is

iPduPort IPduPort \* ref References to the IPduPort on every ECU of the system

5

303 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

Depending on its relation to entities such channels and clusters it can be unambiguously deduced

If the fan-out is specified between different clusters it shall be handled by the Pdu Router. If the fan-out is specified between different channels of the same cluster it shall be handled by the Bus Interface.

Ports.

ISignalTriggering \* ref This reference provides the relationship to the ISignal

**Tags:**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

whether a fan-out is handled by the Pdu router or the Bus Interface.

<span id="page-302-0"></span>*[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*, *UploadableDesignElement*, *UploadablePackageElement*

Boolean 0..1 attr This attribute defines whether the Pdu has dynamic

*Note* Collection of all Pdus that can be routed through a bus interface.

*Subclasses* GeneralPurposePdu, *IPdu*, [NmPdu,](#page-301-2) [UserDefinedPdu](#page-313-1)

*Attribute Type Mult. Kind Note*

<span id="page-302-1"></span>only allowed for subclasses of IPdu.

*Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

the usage (send, receive) of the also referenced Secured

Obviously, this reference is only applicable if the Pdutriggering also references a SecuredIPdu in the role i

call. Only if all defined TriggerIPduSendConditions evaluate to true (AND associated) the Com\_Trigger

0..1 ref This reference identifies the crypto profile applicable to

\* aggr Defines the trigger for the Com\_TriggerIPDUSend API

IPDUSend API shall be called.

4

<span id="page-303-0"></span>**Table F.28: PduTriggering**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

compuMethod CompuMethod 1 ref The compuMethod specifies the possible values for the

**Table F.30: PostBuildVariantCriterion**

304 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-303-1"></span>**Table F.29: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

IPdu.

Pdu.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

variant criterion serving as an enumerator.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Class* **PduTriggering**

SecOcCryptoService

TriggerIPduSend Condition

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class* **PostBuildVariantCriterion**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling *Note* This class specifies one particular PostBuildVariantSelector.

*[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PostBuildVariantCriterions

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

Mapping

*Class PortPrototype* (abstract)

secOcCrypto Mapping

triggerIPduSend Condition

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

*Class* **PostBuildVariantCriterionValue**

point.

*Base ARObject*

variantCriterion [PostBuildVariant](#page-303-1)

*Class* **PredefinedVariant**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

postBuildVariant CriterionValue

Systemconstant ValueSet

Set

sw

[Criterion](#page-303-1)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Aggregated by* PostBuildVariantCriterionValueSet.postBuildVariantCriterionValue

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

PostBuildVariant CriterionValueSet

[SwSystemconstant](#page-312-0)

[ValueSet](#page-312-0)

*Class Referrable* (abstract)

*Base ARObject*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PredefinedVariants

*Attribute Type Mult. Kind Note*

*Note* This class specifies the value which shall be assigned to a particular variant criterion in order to bind the

annotation Annotation \* aggr This provides the ability to add information why the value

<span id="page-304-2"></span>**Table F.31: PostBuildVariantCriterionValue**

*Note* This specifies one predefined variant. It is characterized by the union of all system constant values and

build variant criterion value sets plus the value sets of the included variants.

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

includedVariant [PredefinedVariant](#page-304-2) \* ref The associated variants are considered part of this

<span id="page-304-0"></span>**Table F.32: PredefinedVariant**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

305 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

value Integer 1 attr This is the particular value of the post-build variant

<span id="page-304-1"></span>variation point. If multiple criterion/value pairs are specified, they all shall match to bind the variation

is set like it is.

criterion.

is specified.

post-build variant criterion values aggregated within all referenced system constant value sets and post

**Tags:**

**Tags:** xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

vh.latestBindingTime=preCompileTime

1 ref This association selects the variant criterion whose value

PredefinedVariant. This means the settings of the included variants are included in the settings of the referencing PredefinedVariant. Nevertheless the included variants might be included in several predefined variants.

\* ref This is the postBuildVariantCriterionValueSet contributing

\* ref This ist the set of Systemconstant Values contributing to

to the predefinded variant.

the predefined variant.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *[MultilanguageReferrable](#page-300-0)*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

configuration of an AUTOSAR Service to which it will be connected. "Abstract needs" means that the

ServiceNeeds, *DiagnosticCapabilityElement*, DltUserNeeds, *DoIpServiceNeeds*, EcuStateMgrUser Needs, ErrorTracerNeeds, FunctionInhibitionAvailabilityNeeds, FunctionInhibitionNeeds, Global SupervisionNeeds, HardwareTestNeeds, IdsMgrCustomTimestampNeeds, IdsMgrNeeds, IndicatorStatus Needs, J1939DcmDm19Support, J1939RmIncomingRequestServiceNeeds, J1939RmOutgoingRequest ServiceNeeds, NvBlockNeeds, SecureOnBoardCommunicationNeeds, SupervisedEntityCheckpoint Needs, SupervisedEntityNeeds, SyncTimeBaseMgrUserNeeds, V2xDataManagerNeeds, V2xFacUser

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-305-2"></span>**Table F.33: Referrable**

*Note* This expresses the abstract needs that a Software Component or Basic Software Module has on the

*Subclasses* BswMgrNeeds, ComMgrUserNeeds, CryptoKeyManagementNeeds, CryptoServiceJobNeeds, Crypto

model abstracts from the Configuration Parameters of the underlying Basic Software.

<span id="page-305-1"></span>**Table F.34: ServiceNeeds**

*Note* ServiceSwComponentType is used for configuring services for a given ECU. Instances of this class are

*Base [ARElement](#page-285-1)*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table F.35: ServiceSwComponentType**

306 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

only to be created in ECU Configuration phase for the specific purpose of the service configuration.

*Type*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*, *Sw*

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-305-0"></span>shortName [Identifier](#page-298-0) 1 attr This specifies an identifying shortName for the object. It

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Class Referrable* (abstract)

*Class ServiceNeeds* (abstract)

shortName Fragment

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Class* **ServiceSwComponentType**

*ComponentType*

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

Needs, V2xMUserNeeds, VendorSpecificServiceNeeds *Aggregated by* BswServiceDependency.serviceNeeds, SwcServiceDependency.serviceNeeds

mapping of unequal named PortInterface elements of the two different PortInterfaces typing the two PortPrototypes which are referenced by the ConnectorPrototype.

*Class* **SwComponentPrototype**

*Class SwConnector* (abstract)

*[Referrable](#page-304-0)*

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

Value

*Base ARObject*

SwDataDefProps covers various aspects:

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-290-1)[component](#page-290-2)

type SwComponentType 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Subclasses* [AssemblySwConnector,](#page-288-1) DelegationSwConnector, PassThroughSwConnector

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-290-1)[connector](#page-291-0)

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0)*

<span id="page-306-1"></span><span id="page-306-0"></span>**Table F.36: SwComponentPrototype**

*Note* The base class for connectors between ports. Connectors have to be identifiable to allow references from

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

mapping PortInterfaceMapping 0..1 ref Reference to a PortInterfaceMapping specifying the

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

307 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-306-2"></span>**Table F.37: SwConnector**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

**Stereotypes:** isOfType

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

the system constraint template.

*Attribute Type Mult. Kind Note*

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, [SwPointerTargetProps.](#page-310-0)[swDataDef](#page-310-1) [Props,](#page-310-1) [SwServiceArg](#page-311-1)[.swDataDefProps,](#page-311-2) [SwSystemconst](#page-311-0)[.swDataDefProps,](#page-311-3) SystemSignal.physicalProps

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

a base type directly **Tags:** xml.sequenceOffset=215

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

...) related to the current data object.

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, *Data*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

308 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

additionalNative TypeQualifier

display Presentation

implementation DataType

*Attribute Type Mult. Kind Note*

DisplayPresentation

AbstractImplementation

Enum

DataType

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

4

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

5

309 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

Note: This atpSplitable property has no atp.Splitkey due

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

to atpVariation (PropertySetPattern).

another data object.

**Stereotypes:** atpSplitable **Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

swIntendedResolution.

4

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

[Identifier](#page-298-0) 0..1 attr This is a keyword identifying the mathematical method to

invoked.

[SwPointerTargetProps](#page-310-0) 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-312-1) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-309-1"></span>Numerical 0..1 attr This represents the size of a Value Block

5

310 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Tags:**

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

<span id="page-309-0"></span>Props

swRecord Layout

swRefresh Timing

<span id="page-309-2"></span>swValueBlock Size

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

of a function pointer definition. Primary use case: function

• In case of a data pointer, it shall specify the category of

• In case of a function pointer, it could be used to denote the category of the referenced BswModuleEntry.

pointer passed as argument to other function.

**Tags:** xml.sequenceOffset=40

**Stereotypes:** atpSplitable

the referenced data.

**Tags:** xml.sequenceOffset=5

atp.Splitkey=swDataDefProps xml.sequenceOffset=30

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-310-0"></span>**Table F.38: SwDataDefProps**

*Note* This element defines, that the data object (which is specified by the aggregating element) contains a

[SwDataDefProps](#page-306-2) 0..1 aggr The properties of the target data type.

**Table F.39: SwPointerTargetProps**

311 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

targetCategory [Identifier](#page-298-0) 0..1 attr This specifies the category of the target:

reference to another data object or to a function in the CPU code. This corresponds to a pointer in the

The attributes of this element describe the category and the detailed properties of the target which is

BswModuleEntry 0..1 ref The referenced BswModuleEntry serves as the signature

**Tags:**

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

more than one dimension.

**Stereotypes:** atpVariation

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::DataDefProperties

either a data description or a function signature.

DataType

*Class* **SwPointerTargetProps**

*Base ARObject*

functionPointer Signature

<span id="page-310-1"></span>swDataDef Props

C-language.

*Aggregated by* [SwDataDefProps.](#page-306-2)[swPointerTargetProps](#page-309-0)

*Attribute Type Mult. Kind Note*

<span id="page-310-2"></span>swValueBlock SizeMult (ordered)

valueAxisData Type

*Class* **SwServiceArg**

direction ArgumentDirection Enum

*Class* **SwSystemconst**

point.

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

constants.

*Package* M2::MSR::DataDictionary::SystemConstant

*[PackageableElement](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

<span id="page-311-2"></span>swDataDef Props

<span id="page-311-3"></span>swDataDef Props

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Referrable](#page-304-0) Aggregated by* BswModuleEntry.argument, BswModuleEntry.returnType *Attribute Type Mult. Kind Note*

<span id="page-311-1"></span>a return value.

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

<span id="page-311-4"></span>swArraysize [ValueList](#page-313-2) 0..1 aggr This turns the argument of the service to an array.

[SwDataDefProps](#page-306-2) 0..1 aggr Data properties of this SwServiceArg.

<span id="page-311-0"></span>**Table F.40: SwServiceArg**

*Note* This element defines a system constant which serves an input to select a particular variation point. In

*Base [ARElement](#page-285-1)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

**Tags:** atp.recommendedPackage=SwSystemconsts

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

shall be "in".

**Tags:**

particular a system constant serves as an operand of the binding function (swSyscond) in a Variation

Note that the binding process can only happen if a value was assigned to to the referenced system

[SwDataDefProps](#page-306-2) 0..1 aggr This denotes the data definition properties of the system

**Tags:**

**Table F.41: SwSystemconst**

312 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

values by a compu method. **Stereotypes:** atpSplitable

atp.Splitkey=swDataDefProps xml.sequenceOffset=40

constant. This supports to express the limits and optionally a conversion within the internal to physical

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Stereotypes:** atpSplitable

atp.Splitkey=swDataDefProps xml.sequenceOffset=30

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction

*Class* **SwSystemconstantValueSet**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **SwTextProps**

*Base ARObject*

sw

Value

arraySize Semantics

Systemconstant

<span id="page-312-0"></span>*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-306-2)[swTextProps](#page-309-1)

Enum

ArraySizeSemantics

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:** atp.recommendedPackage=SwSystemconstantValueSets

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

SwSystemconstValue \* aggr This is one particular value of a system constant.

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

Type.

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

maximum length swMaxTextSize.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

<span id="page-312-1"></span>**Table F.42: SwSystemconstantValueSet**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

baseType SwBaseType 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

<span id="page-312-2"></span>swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table F.43: SwTextProps**

313 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

named "speed".

physical dimension.

*[Element](#page-301-0)*, *[Referrable](#page-304-0)*

*Attribute Type Mult. Kind Note*

describe the communication.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::DataDefProperties *Note* This is a generic list of numerical values.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Pdus

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* **UserDefinedPdu**

*Aggregated by* [ARPackage](#page-285-2)[.element](#page-286-1)

*Class* <<atpMixed>> **ValueList**

*Base ARObject*

*Note* This meta-class represents the ability to specify a logical grouping of units.The category denotes the unit

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*, *[Packageable](#page-301-0)*

unit Unit \* ref This represents one particular unit in the UnitGroup.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-313-1"></span>**Table F.44: UnitGroup**

*Note* UserDefinedPdu allows to describe PDU-based communication over Complex Drivers. If a new BSW

*Base [ARElement](#page-285-1)*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-295-0)*, *[MultilanguageReferrable](#page-300-0)*,

cddType String 0..1 attr This attribute defines the CDD that transmits or receives

<span id="page-313-2"></span>**Table F.45: UserDefinedPdu**

*Aggregated by* RuleBasedAxisCont.swArraysize, RuleBasedValueCont.swArraysize, SwAxisCont.swArraysize, [Sw](#page-311-1)

v Numerical 0..1 attr This is a particular numerical value without variation.

5

314 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ServiceArg.](#page-311-1)[swArraysize,](#page-311-4) SwValueCont.swArraysize

module is added above the BusIf (e.g. a new Nm module) then this Pdu element shall be used to

*[PackageableElement](#page-301-0)*, *[Pdu](#page-302-0)*, *[Referrable](#page-304-0)*, *UploadableDesignElement*, *UploadablePackageElement*

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be defined as well as

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group

Note that the UnitGroup does not ensure the physical compliance of the units. This is maintained by the

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

the UserDefinedIPdu. If several CDDs are defined this attribute is used to distinguish between them.

<span id="page-313-0"></span>system that the referenced units are associated to.

specific unit systems for certain application domains.

**Tags:** atp.recommendedPackage=UnitGroups

4

<span id="page-314-0"></span>**Table F.46: ValueList**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

**Tags:**

variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

DocumentationBlock 0..1 aggr This represents a description that documents how the

from the blueprint.

blueprintCondition.

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

BlueprintGenerator 0..1 aggr This represents a description that documents how the

**Tags:**

point.

sdg Sdg 0..1 aggr An optional special data group is attached to every

shortLabel [Identifier](#page-298-0) 0..1 attr This provides a name to the particular variation point to

5

315 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

**Tags:** xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

the same ShortName.

**Stereotypes:** atpVariation

xml.roleElement=true xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

vh.latestBindingTime=preCompileTime

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Note that variationPoints are not allowed within a

<span id="page-314-1"></span>vf (ordered) Numerical \* attr This is one entry in the list of numerical values

*Class* <<atpMixed>> **ValueList**

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

> PostBuildVariant Condition

blueprint Condition

formalBlueprint Generator

postBuildVariant Condition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

Point. Note that the multiplicity is 0..1 in order to support

value shall be defined when deriving objects from the

element, white space should be preserved by applications. It is defined according to xml:space as

pure postBuild variants. **Tags:** xml.sequenceOffset=30

4

swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

<span id="page-315-0"></span>**Table F.47: VariationPoint**

blueprintValue String 0..1 attr This represents a description that documents how the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table F.48: VerbatimString**

316 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

blueprint. **Tags:**

**Tags:**

atp.Status=draft xml.attribute=true

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.name=space xml.nsPrefix=xml

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive represents a string in which white-space needs to be preserved.

xml.xsd.customType=VERBATIM-STRING

*Class* **VariationPoint**

*Primitive* **VerbatimString**

**Tags:**

xml.xsd.type=string

xml.xsd.whiteSpace=preserve *Attribute Type Mult. Kind Note*

<span id="page-316-0"></span>**G Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[4\]](#page-13-3).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

Point.shortLabel

Point.shortLabel

Point.shortLabel

Value.variationPoint.shortLabel

Label

Label

Label

Pattern)>

[ARPackage](#page-285-2)[.arPackage](#page-286-2) arPackage.shortName, arPackage.variation

[EcucContainerValue](#page-118-0)[.parameterValue](#page-118-3) parameterValue, parameterValue.variation

[EcucContainerValue](#page-118-0)[.referenceValue](#page-118-4) referenceValue, referenceValue.variationPoint.short

[EcucContainerValue](#page-118-0)[.subContainer](#page-118-2) subContainer.shortName, subContainer.variation

[EcucModuleConfigurationValues.](#page-109-0)[container](#page-110-3) container.shortName, container.variationPoint.short

[EcucValueCollection.](#page-107-0)[ecucValue](#page-107-1) ecucValue.ecucModuleConfigurationValues, ecuc

[SwDataDefProps](#page-306-2)[.swPointerTargetProps](#page-309-0) <Not applicable due to atpVariation (PropertySet

**Table G.1: Usage of splitable elements**

317 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration

[ARPackage](#page-285-2)[.referenceBase](#page-286-5) referenceBase.shortLabel

[ARPackage](#page-285-2)[.element](#page-286-1) element.shortName, element.variationPoint.short

and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

[Describable.](#page-292-1)[adminData](#page-292-2) adminData [EcucChoiceContainerDef.](#page-40-0)[choice](#page-40-1) choice.shortName

[EcucEnumerationParamDef.](#page-65-1)[literal](#page-65-3) literal.shortName

[EcucModuleDef.](#page-31-1)[container](#page-31-3) container.shortName [EcucParamConfContainerDef](#page-38-0)[.parameter](#page-38-1) parameter.shortName [EcucParamConfContainerDef](#page-38-0)[.reference](#page-38-2) reference.shortName [EcucParamConfContainerDef](#page-38-0)[.subContainer](#page-38-3) subContainer.shortName

[Identifiable.](#page-295-0)[adminData](#page-296-0) adminData

[SwPointerTargetProps](#page-310-0)[.swDataDefProps](#page-310-1) swDataDefProps [SwServiceArg.](#page-311-1)[swDataDefProps](#page-311-2) swDataDefProps [SwSystemconst](#page-311-0)[.swDataDefProps](#page-311-3) swDataDefProps

<span id="page-317-0"></span>**H Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[4\]](#page-13-3).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

*Variation Point Latest Binding Time* [ARPackage](#page-285-2)[.arPackage](#page-286-2) blueprintDerivationTime [ARPackage](#page-285-2)[.element](#page-286-1) systemDesignTime [EcucAbstractStringParamDef](#page-62-1) codeGenerationTime [EcucBooleanParamDef.](#page-57-1)[defaultValue](#page-57-2) codeGenerationTime

[EcucDefinitionElement.](#page-44-0)[lowerMultiplicity](#page-44-1) codeGenerationTime [EcucDefinitionElement.](#page-44-0)[upperMultiplicity](#page-45-0) codeGenerationTime [EcucDefinitionElement.](#page-44-0)[upperMultiplicityInfinite](#page-45-1) codeGenerationTime [EcucFloatParamDef](#page-60-0)[.defaultValue](#page-60-2) codeGenerationTime [EcucFloatParamDef](#page-60-0)[.max](#page-60-1) codeGenerationTime [EcucFloatParamDef](#page-60-0)[.min](#page-61-0) codeGenerationTime [EcucFunctionNameDef](#page-64-1) codeGenerationTime [EcucIntegerParamDef.](#page-59-1)[defaultValue](#page-59-4) codeGenerationTime [EcucIntegerParamDef.](#page-59-1)[max](#page-59-3) codeGenerationTime [EcucIntegerParamDef.](#page-59-1)[min](#page-59-2) codeGenerationTime [EcucLinkerSymbolDef](#page-64-2) codeGenerationTime

[EcucContainerValue](#page-118-0)[.parameterValue](#page-118-3) postBuild [EcucContainerValue](#page-118-0)[.referenceValue](#page-118-4) postBuild [EcucContainerValue](#page-118-0)[.subContainer](#page-118-2) postBuild

[EcucModuleConfigurationValues.](#page-109-0)[container](#page-110-3) postBuild

[EcucMultilineStringParamDef](#page-63-1) codeGenerationTime [EcucNumericalParamValue](#page-127-1)[.value](#page-127-4) preCompileTime [EcucStringParamDef](#page-63-2) codeGenerationTime [EcucValueCollection.](#page-107-0)[ecucValue](#page-107-1) preCompileTime [SwDataDefProps](#page-306-2) codeGenerationTime [SwDataDefProps](#page-306-2)[.swValueBlockSize](#page-309-2) preCompileTime [SwDataDefProps](#page-306-2)[.swValueBlockSizeMult](#page-310-2) preCompileTime [SwTextProps.](#page-312-1)[swMaxTextSize](#page-312-2) preCompileTime [ValueList.](#page-313-2)[vf](#page-314-1) preCompileTime

**Table H.1: Usage of variation points**

318 of 318 Document ID 87: AUTOSAR\_CP\_TPS\_ECUConfiguration