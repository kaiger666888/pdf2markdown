**Document Title** Predefined Names in AUTOSAR

**Document Change History**

• Removed reference to

Spaces

Tests

• editorial changes

• editorial changes

documents

TR\_SafetyConceptStatusReport

• Include abbreviations for Name

• Include Mentioned Class Tables

• Include abbreviations for PDEP

• Include abbreviations for Acceptance

• Complete list of Module Abbreviation for each AUTOSAR document • Include additional keywords

• harmonization of keywords with List

• harmonization of keywords with other

Document ID 600: AUTOSAR\_TR\_PredefinedNames

of Basic Software Modules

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

AUTOSAR Release Management

Administration

Administration Initial release

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 600

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 19

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 600: AUTOSAR\_TR\_PredefinedNames

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 19

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 \[VirtualModules\] Virtual Modules](#page-5-0) 6

[3 \[InformationCategories\] AUTOSAR Information Categories](#page-5-1) 6

[5 \[NamespaceAbbreviations\] AUTOSAR Name Spaces](#page-14-0) 15

[A Mentioned Class Tables](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

Document ID 600: AUTOSAR\_TR\_PredefinedNames

[fixes](#page-8-0) 9

[4 \[DocumentAbbreviations\] AUTOSAR Document Abbreviations for Trace Pre-](#page-8-0)

**Table of Contents**

**References**

4 of 19

<span id="page-3-0"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-3-3"></span>[4] Standardization Template

<span id="page-3-4"></span>[5] Generic Structure Template

<span id="page-3-5"></span>[6] Interoperability of AUTOSAR Tools

<span id="page-3-1"></span>[2] XML Specification of Application Interfaces

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

Document ID 600: AUTOSAR\_TR\_PredefinedNames

<span id="page-3-2"></span>[3] Specification of ECU Configuration Parameters (XML) AUTOSAR\_MOD\_ECUConfigurationParameters

AUTOSAR\_MOD\_AISpecification

This document describes various predefined names used in AUTOSAR models and documents. The main purpose of this document is to serve as an entry point to find

Note that the definitions in this document are also available as AUTOSAR XML model. In this model, the predefined names are represented as [Keyword](#page-17-0)s according to [\[4\]](#page-3-3).

**shortName:** a unique name for the abbreviation, taken from [shortName](#page-18-0) of [Keyword](#page-17-0)

**abbrName:** This is the reserved name itself according to [\[4\]](#page-3-3). Note that the name

**longName:** This is the [longName](#page-18-1) for the reserved name (see [\[5\]](#page-3-4) for details about

**Classification, Description** : This is the list of keyword classifications as refer-

— AUTOSAR CONFIDENTIAL —

Document ID 600: AUTOSAR\_TR\_PredefinedNames

enced e.g. by [TPS\_STDT\_00042] respectively [TPS\_GST\_0017]. In addition to this, [desc](#page-16-1) of the keyword is shown as well in order to understand the purpose of

might be rendered with line breaks in order to fit into the table cell. The reserved name in this column never has a white space, so the line breaks shall be ignored.

names which are predefined in AUTOSAR beyond the following documents:

<span id="page-4-0"></span>**1 Introduction**

[longName](#page-18-1)).

5 of 19

the reserved name.

• [\[1\]](#page-3-0) Basic software module list

• [\[3\]](#page-3-2) Ecu configuration parameters

They are represented as tables with the following colums:

• [\[2\]](#page-3-1) Application interfaces

AUTOSAR-Document, Module

This represents the Appplication

EcuC is a pseudo module which defines parameters applicable to all other BSW

Collection of blueprints for AUTOSAR

This represents general elements that can be applied for both, basic (BSW) and application software (ASW), but for which no explicit AUTOSAR Document is maintained. Example for objects in this virtual module are elements such as life cycle definitions, role definitions etc.

V2X is used as a cluster abbreviation by all cross module types used by the Vehicle-2-X communication modules.

Designator

Interfaces.

modules.

M1 models.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

<span id="page-5-0"></span>**2 [VirtualModules] Virtual Modules**

word classifications:

[\[6\]](#page-3-5) ).

**Categories**

tags.

6 of 19

c*()*

naming conventions but do not exist as e.g. C-implementations.

fined by AUTOSAR (see [TPS\_GST\_00017] in [\[5\]](#page-3-4) ).

AISpecification AISpecification XML Specification of

This keyword set defines virtual modules which take the role of module designators in

**[TR\_PDN\_00001] Definition of Virtual Modules** d This keyword set contains two key-

• **ModuleDesignator**: The [abbrName](#page-18-2) represents a valid module designator de-

• **AUTOSAR-Document**: The [shortName](#page-18-0) represents a module name for the implementation of a specification provided by AUTOSAR (see [TR\_IOAT\_00069] in

Application Interfaces

*shortName abbrName longName Classification, Description*

EcuC EcuC Ecu Configuration ModuleDesignator

GeneralBlueprints GenBlpr General Blueprints ModuleDesignator

GeneralDefinitions GenDef General Definitions ModuleDesignator

V2X V2X Vehicle-2-X ModuleDesignator

<span id="page-5-1"></span>**3 [InformationCategories] AUTOSAR Information**

This keyword set denotes abbreviations used e.g. in filenames respectively in trace

— AUTOSAR CONFIDENTIAL —

**Table 2.1: Virtual Modules**

> DocumentCategory, TraceCategory General Specification of AUTOSAR

Specification of requirements for

Test specification and scripts for the execution of acceptance tests

Concept describing planned changes for the next minor or major release

Configuration settings for the execution

Test specification and scripts for the execution of conformance tests

Explanatory material discussiong contents already shown in other

Modeled contents (a model or generated from a model) on meta level

Modeled contents (a model or generated from a model) on meta level

Description of process applied within AUTOSAR standardization activities

Basic Software Modules

acceptance tests

of conformance Tests

documents

2 (Meta-Model)

1 (Model)

Document ID 600: AUTOSAR\_TR\_PredefinedNames

**[TR\_PDN\_00002] Definition of AUTOSAR Information Categories** d This keyword

document provided by AUTOSAR (see [TPS\_STDT\_00050] in [\[4\]](#page-3-3) ).

• **DocumentCategory**: The keyword ([abbrName](#page-18-2)) represents a valid category of a

• **TraceCategory**: The keyword ([abbrName](#page-18-2)) represents a valid category of a traceable text within a document provided by AUTOSAR (see [TPS\_STDT\_00042] in

• **InternalDocumentCategory**: The keyword ( [abbrName](#page-18-2)) represents a valid category of a document internal to AUTOSAR which is not published but still follows

*shortName abbrName longName Classification, Description*

Specification

ATR ATR Acceptance Test Requirement DocumentCategory, TraceCategory

ATS ATS Acceptance Test Specification DocumentCategory, TraceCategory

CONC CONC Concept Document DocumentCategory, TraceCategory

CTCF CTCF Configuration Settings DocumentCategory, TraceCategory

CTSP CTSP Conformance Test Specification DocumentCategory, TraceCategory

EXP EXP Explanation DocumentCategory, TraceCategory

MMOD MMOD MetaModel DocumentCategory, TraceCategory

MOD MOD Model DocumentCategory, TraceCategory

PD PD Process Description DocumentCategory, TraceCategory

— AUTOSAR CONFIDENTIAL —

5

set contains the following keyword classifications:

ASWS ASWS Abstract SWS Software

[\[4\]](#page-3-3) ).

c*()*

7 of 19

the conventions.

data exchange points

for software specifications

by AUTOSAR

constraints etc.

Contains models that tailor AUTOSAR specifications and templates for specific

Specification of Protocols standardized

Specification of requirements other than

DocumentCategory, TraceCategory Specification of requirements for software specifications

Specification of AUTOSAR Software

Predefined documentation templates

Specification of AUTOSAR Templates, containing Meta model information,

A general technical report describing arbitrary AUTOSAR related topics

Specification of use cases from which requirements are derived. Note that there are documents which maintain the use cases in their requirement spec. So this documentCategory may exist, even

Auxillary files used internally for the creation of the standard. May be

Generated intermediate products which are maintained in the SCM system of AUTOSAR and used internally for the

Supplementary material used internally for the creation of the standard

if it is not an own artifact.

merged with ZSUPP.

InternalDocumentCategory

creation of the standard

Document ID 600: AUTOSAR\_TR\_PredefinedNames

4

PRS PRS Protocol Specification DocumentCategory, TraceCategory

RS RS Requirement Specification DocumentCategory, TraceCategory

Specification

SWS SWS Software Specification DocumentCategory, TraceCategory

TPS TPS Template Specification DocumentCategory, TraceCategory

TR TR Technical Report DocumentCategory, TraceCategory

UC UC Use Case Specification TraceCategory

ZAUX ZAUX Auxilary material InternalDocumentCategory

material

ZSUPP ZSUPP Supplemental material InternalDocumentCategory

**Table 3.1: AUTOSAR Information Categories**

— AUTOSAR CONFIDENTIAL —

TMPL TMPL Template InternalDocumentCategory

SRS SRS Software Requirement

ZGEN ZGEN Generated intermediate

8 of 19

*shortName abbrName longName Classification, Description* PDEP PDEP Profile of Data Exchange Point DocumentCategory, TraceCategory

DocumentAbbreviation

Interfaces for "Chassis".

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

Appplication Interfaces.

DocumentAbbreviation

Level Error Handling.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

Telematics".

This document explains Application Interfaces for "Body and Comfort".

This document explains Application

This document contains Application Interface Design Pattern Catalogue.

This document explains Application Interfaces for "HMI Multimedia And

This document explains Application Interfaces for "Application Interface Occupant and pedestrian Safety".

This document document explains Application Interfaces for "Powertrain".

This represents XML Examples of

This document aims at explaining all relevant details about the AI Table.

This document explains the Application

Adaptive Platform - to be filled correclty

<span id="page-8-0"></span>**4 [DocumentAbbreviations] AUTOSAR Document**

These keywords represent the abbreviations to indicate documents e.g. in the require-

**[TR\_PDN\_00003] Document Abbreviations for Trace Prefixes** d This keyword set

Note that there are cases where one document uses more than one abbreviation (e.g. [SWMC, SWNR], [MCM, MCG, MCA]). There are also cases where one abbreviation

*shortName abbrName longName Classification, Description*

AIChassis AICS Application Interfaces "Chassis" DocumentAbbreviation

AIDPC Application Interface Design

AIHMI Application Interfaces "HMI

Safety"

AISE XML Examples of Application Interfaces

Guide

"Powertrain"

AIOPS Application Interfaces

and Comfort"

Pattern Catalogue

Multimedia and Telematics"

"Occupant and pedestrian

ALEH Application Level Error Handling DocumentAbbreviation

ANM Adaptive Network Management DocumentAbbreviation

5

— AUTOSAR CONFIDENTIAL —

• **DocumentAbbreviation**: The [abbrName](#page-18-2) represents a valid document abbrevia-

**Abbreviations for Trace Prefixes**

tion in tracing tags (see [TPS\_STDT\_00042] in [\[5\]](#page-3-4) ).

is used across multiple documents (e.g. [BSW]). c*()*

AIBodyAndComfort AIBC Application Interfaces "Body

AIPowertrain AIPT Application Interfaces

AIUserGuide AIUG Application Interfaces User

ments tags

AIDesignPattern Catalogue

Telematics

AIOccupantAnd PedestrianSafety

AISpecification Examples

ApplicationLevelError

AdaptiveNetwork Management

Handling

9 of 19

AIHMIMultimediaAnd

contains the keyword classifications:

and vice versa.

Constraints.

and vice versa.

DocumentAbbreviation

with behavioral models.

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

compatibility statement.

DocumentAbbreviation

the Integration of CDD.

Model modeling.

model.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

This document explains how to serialize AUTOSAR models into ARXML files

This document explains Autosar Model

This document explains how to serialize AUTOSAR models into ARXML files

This document describes interaction

This document specifies the features of the BSW Architecture and the RTE.

requirement specifications. This means that this abbreviation is used throughout all Basic Software Specifications.

This document lists the BSW modules.

This guideline describes the BSW UML

This abbreviation represents the BSW UML model. This means that this abbreviation is used throughout all elements maintained in the BSW UML

This document describes the backward

This guideline describes the Design and

Relevant for communication on CAN.

Relevant for communication on Flexray.

Relevant for communication on LIN.

This abbreviation represents the superset of all BSW software

This document specifies how to describe a Basic Software

4

ArModC Autosar Model Constraints DocumentAbbreviation

ASR ARXML Serialization Rules DocumentAbbreviation

*shortName abbrName longName Classification, Description* AdaptivePlatformTypes ASR ARXML Serialization Rules DocumentAbbreviation

Models

Features

Description Template

BSW BSW Basic Software DocumentAbbreviation

BSWModuleList BSWML Basic Software Module List DocumentAbbreviation

BSWUML BSWUML Basic Software UML model DocumentAbbreviation

BWCStatement BWC BWC Statement DocumentAbbreviation

CDDG CDD Design And Integration Guideline

CommunicationCan COMCAN Communication on Can DocumentAbbreviation

CommunicationFlexray COMFR Communication on Flexray DocumentAbbreviation

CommunicationLin COMLIN Communication on Lin DocumentAbbreviation

5

— AUTOSAR CONFIDENTIAL —

BSWUMG BSW UML Model Modeling Guide

BSWMDT Basic Software Module

ATBM ATBM Interaction with Behavioral

BSWAndRTEFeatures BRF AUTOSAR BSW and RTE

AutosarModel Constraints

Rules

ARXMLSerialization

BSWModuleDescription

Template

BSWUMLModel ModelingGuide

CDDDesignAnd IntegrationGuideline

Relevant for communication

Relevant for communication via a bus.

The goal of AUTOSAR WP Diagnostics and this document is to define to what extent elements of the diagnostic basic software have to be configurable and what preliminaries they shall comply with to meet the tailoring requirements. The handling of the legislated OBD and enhanced Diagnostics shall also be

Adaptive Platform - to be filled correclty

This document specifies the technical details of the ECU configuration

Relevant for ECU mode management.

This document explains the Error

Adaptive Platform - to be filled correclty

This document explains the Errata

This document describes the Franca

Feature Specification of the acceptance

This specifies how to describe the Feature Model Exchange Format.

This document describes the Free

This document describes ECU Configuration Parameters.

management.

achieved.

DocumentAbbreviation

DocumentAbbreviation This specifies how to describe Resources of an ECU

Description.

Sheet.

tests.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

Integration.

DocumentAbbreviation

DocumentAbbreviation

Running Timer.

4

COMMGMT Communication Management DocumentAbbreviation

*shortName abbrName longName Classification, Description*

CommunicationViaBus COMVB Communication via a bus DocumentAbbreviation

Diagnostic DIAG Requirements on Diagnostic DocumentAbbreviation

AdaptiveDiagnostics DM Adaptive Diagnostics DocumentAbbreviation

EcuModeManagement ECUMGMT ECU Mode Management DocumentAbbreviation

ErrorDescription ED Error Description DocumentAbbreviation

ExecutionManagement EM Execution Management DocumentAbbreviation

ErrataSheet ERSH Errata Sheet DocumentAbbreviation

FrancaIntegration FCAINT Franca Integration DocumentAbbreviation

FMDT Specification of Feature Model

FreeRunningTimer FRT Free Running Timer DocumentAbbreviation

Acceptance Tests

Exchange Format

5

— AUTOSAR CONFIDENTIAL —

Template

Configuration

ECUCP ECU Configuration Parameters DocumentAbbreviation

ECUConfiguration ECUC Specification of ECU

ECUResourceTemplate ECUR Specification of ECU Resource

Features Feature Feature Specification

Communication Management

ECUConfiguration Parameters

FeatureModelExchange

Format

This document lists all Glossary items.

This document explains the Gateway.

Adaptive Platform - to be filled correclty

This document describes various aspects of interoperability of AUTOSAR

This document contains baseline profiles of data exchange points and

This document describes the IO Hardware Abstraction.

This document explains the Interrupt

This document specifies requirements

Adaptive Platform - to be filled correclty

This document describes the Layered

This document specifies the AUTOSAR

This keyword reflects the assumptions how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This keyword reflects the generation rules how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document

This document discusses how to automatically generate display names for measurement, calibration and diagnostic tools (MCD).

on the AUTOSAR Libraries.

Software Architecture.

main requirements.

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

internal tracing.

tracing

Document ID 600: AUTOSAR\_TR\_PredefinedNames

This specifies common aspects applicable to all templates.

DocumentAbbreviation

DocumentAbbreviation

tools.

examples.

Handling.

4

GST Generic Structure Template DocumentAbbreviation

*shortName abbrName longName Classification, Description* Glossary GLOS Glossary DocumentAbbreviation

Gateway GTW Gateway DocumentAbbreviation

HealthManagement HM Health Management DocumentAbbreviation

IOAT Interoperability of AUTOSAR Tools

IOATS Interoperability of AUTOSAR

IOHWAbstraction IOHWAB IO Hardware Abstraction DocumentAbbreviation

SRSLibraries LIBS Requirements on Libraries DocumentAbbreviation

AdaptiveLogAndTrace LOG Adaptive Log and Trace DocumentAbbreviation

MainRequirements Main AUTOSAR Main Requirements DocumentAbbreviation

MCA Assumptions in Unique Names

MCG Generation Rules in Unique

for Documentation,

MCAI Unique Names for

Tools Supplement

IRH Interrupt Handling Explanation DocumentAbbreviation

LSA Layered Software Architecture DocumentAbbreviation

Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

5

— AUTOSAR CONFIDENTIAL —

GenericStructure Template

InteroperabilityOf AutosarTools

InteroperabilityOf AutosarTools Supplement

InterruptHandling Explanation

LayeredSoftware Architecture

AIMeasurement CalibrationDiagnostics

AIMeasurement CalibrationDiagnostics\_Assumptions

AIMeasurement Calibration

Rules

12 of 19

Diagnostics\_Generation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

memory services.

Methodolgy.

support items.

Management.

DocumentAbbreviation

Model.

tracing.

tracing.

This keyword reflects the modeling rules of how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This keyword reflects the requirments of how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This document specifies requirements on Basic Software Modules of the

This describes the AUTOSAR

This document describes the Methodology Model Rules.

This document contains miscellaneous

This document describes the Meta

This document describes the Memory Hardware Abstraction Layer.

This guideline describes the Mode

This document specifies Mode Management in AUTOSAR.

DocumentAbbreviation

more than one document.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

This guideline describes Multi Core.

This document has the purpose to collect requirements on Methodology and Templates which are relevant for

Adaptive Platform - to be filled correclty

4

for Documentation,

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

MethModR Methodology Model Rules DocumentAbbreviation

MMG Mode Management Guide DocumentAbbreviation

Methodology and Templates

OSI Operating System Interface DocumentAbbreviation

5

— AUTOSAR CONFIDENTIAL —

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

*shortName abbrName longName Classification, Description*

MCR Requirements in Unique Names

Services

Methodology METH AUTOSAR Methodology DocumentAbbreviation

MiscSupport MICS Miscellaneous Support DocumentAbbreviation

MetaModel MM Meta Model DocumentAbbreviation

MMHWABLY Memory Hardware Abstraction Layer

ModeMgm ModeMgm Mode Management DocumentAbbreviation

MultiCoreGuide MTCG Multi Core Guide DocumentAbbreviation

MTG General Requirements on

MemoryServices MEM Requirements on Memory

MCM Modeling Rules in Unique

AIMeasurement Calibration

AIMeasurement CalibrationDiagnostics\_Requirements

MethodologyModel

MemoryHWAbstraction

ModeManagement

MethodologyAnd TemplatesGeneral

OperatingSystem Interface

13 of 19

Rules

Layer

Guide

Rules

Diagnostics\_Modeling

Adaptive Platform - to be filled correclty

This document specifies the AUTOSAR

Requirements for the acceptance tests.

This document specifies the AUTOSAR

This document describes the network standard developed by the Society of

This document specifes how to describe the safety relevant properties and requirements of an AUTOSAR System.

This document explains the XML

This document contains SomeIp

This document describes the Standard Peripheral Abstraction Layer.

This document explains the Safety Use

This document describes the modeling

DocumentAbbreviation

of Software Components.

DocumentAbbreviation

AUTOSAR systems.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

This document specifies how to describe Software Components.

This document gives guidelines and conventions on using the AUTOSAR model elements in order to build

This document contains Reference

This document provides a Release Overview and Rev History.

This document describes various predefined names used in AUTOSAR.

Project Objectives.

DocumentAbbreviation

DocumentAbbreviation

Runtime Environment.

DocumentAbbreviation

Automotive Engineers.

DocumentAbbreviation

Schema.

Examples.

Cases.

Base items.

4

*shortName abbrName longName Classification, Description* Pesistency PER Persistency DocumentAbbreviation

PredefinedNames PDN AUTOSAR PredefinedNames DocumentAbbreviation

ProjectObjectives PO AUTOSAR Project Objectives DocumentAbbreviation

ReferenceBase RefBase Reference Base DocumentAbbreviation

Tests

RORH Release Overview And Rev History

RTE RTE Runtime Environment DocumentAbbreviation

Engineers

Extensions

SomeIpExample SIPEX SomeIp Example DocumentAbbreviation

Layer

SafetyUseCase SUC Safety Use Case DocumentAbbreviation

SWCModeling SWCM Software Component Modeling DocumentAbbreviation

Guide

5

— AUTOSAR CONFIDENTIAL —

SchemaSupp XML Schema Supplement DocumentAbbreviation

SWCT Software Component Template DocumentAbbreviation

Requirements Requirement Requirements Acceptance

SAE SAE Society of Automotive

SafetyExtensions SAFEX Specifcation of Safety

SPAL SPAL Standard Peripheral Abstraction

SWCModelingGuide SWMG SW-C and System Modeling

ReleaseOverviewAnd

RevHistory

XMLSchema Supplement

SoftwareComponent

Template

DocumentAbbreviation

systems.

ARXML file.

Analysis.

System.

stack.

This document gives guidelines and conventions, in particular the naming rules on using the AUTOSAR model elements in order to build AUTOSAR

This specifies how AUTOSAR Standardization is represented as

This document specifies how to describe AUTOSAR Systems.

This document explains the Timing

This document specifies how to describe the timing of an AUTOSAR

This document specifies the additional TTCAN requirements for the CAN BSW

This document explains the Utilization

This document describes the Virtual

This document describes the XML

This document describes how a W3C XML schema specification compliant XML schema can be compiled out of the

AUTOSAR meta-model.

DocumentAbbreviation

of Crypto Services.

Functional Bus.

Schema.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

4

System Modeling Guide

STDT Standardization Template DocumentAbbreviation

UOC Utilization Of Crypto Services DocumentAbbreviation

XMLSPR XML Schema Production Rules DocumentAbbreviation

**Table 4.1: AUTOSAR Document Abbreviations for Trace Prefixes**

<span id="page-14-0"></span>**5 [NamespaceAbbreviations] AUTOSAR Name Spaces**

These keywords represent the name space abbreviations of AUTOSAR Adaptive Plat-

**[TR\_PDN\_00004] Document Abbreviations for Name Spaces** d This keyword set

— AUTOSAR CONFIDENTIAL —

• **NamespaceAbbreviation**: The [abbrName](#page-18-2) represents a valid name space ab-

*shortName abbrName longName Classification, Description*

SWNR Naming Rules in SW-C and

SystemTemplate SYST System Template DocumentAbbreviation

TimingAnalysis TIMAY Specification of Timing Analysis DocumentAbbreviation

TTCAN TTCAN Requirements on TTCAN DocumentAbbreviation

VirtualFunctionalBus VFB Virtual Functional Bus DocumentAbbreviation

XMLSchema XMLS XML Schema DocumentAbbreviation

Extensions

TimingExtensions TIMEX Specification of Timing

SWCModeling Guide\_NamingRules

Standardization Template

UtilizationOfCrypto

XMLSchemaProduction

form Functional Cluster.

breviation).

15 of 19

contains the name space definitions:

Services

Rules

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

NamespaceAbbreviation

*shortName abbrName longName Classification, Description* com com Communication Management NamespaceAbbreviation

exec exec Execution Management NamespaceAbbreviation

not\_available not\_available Operating System NamespaceAbbreviation

per per Persistency NamespaceAbbreviation

diag diag Diagnostics NamespaceAbbreviation

log log Log and Trace NamespaceAbbreviation

time time Time Synchronisation NamespaceAbbreviation

rest rest REpresentational State Transfer NamespaceAbbreviation

ara::rest)

with a cluster name ex:

**Table 5.1: AUTOSAR Name Spaces**

— AUTOSAR CONFIDENTIAL —

ara ara Autosar API (in combination

c*()*

<span id="page-16-0"></span>**A Mentioned Class Tables**

*Base ARObject*, *[MultilanguageReferrable](#page-18-3)*, *[Referrable](#page-18-4)*

*Class Identifiable* (abstract)

Point

<span id="page-16-1"></span>desc MultiLanguageOverview Paragraph

17 of 19

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-16-2"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

CryptoCipherSuite, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

5

— AUTOSAR CONFIDENTIAL —

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

Document ID 600: AUTOSAR\_TR\_PredefinedNames

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939 SharedAddressCluster, J1939TpNode, [Keyword,](#page-17-0) LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceNeeds*, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Structured Req, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

4

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

An example is

**Table A.1: Identifiable**

5

— AUTOSAR CONFIDENTIAL —

<span id="page-17-0"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-16-2)*, *[MultilanguageReferrable](#page-18-3)*, *[Referrable](#page-18-4) Attribute Type Mul. Kind Note*

**Tags:** xml.attribute=true

*Class Identifiable* (abstract)

*Class* **Keyword**

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

Document ID 600: AUTOSAR\_TR\_PredefinedNames

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

may consist of digits only.

PREPOSITION

4

<span id="page-18-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-18-3"></span>**Table A.2: Keyword**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-18-4"></span>**Table A.3: MultilanguageReferrable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-18-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Table A.4: Referrable**

— AUTOSAR CONFIDENTIAL —

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-18-3)*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-16-2)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Class* **Keyword**

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Referrable](#page-18-4)*

<span id="page-18-1"></span>longName MultilanguageLong Name

*Class Referrable* (abstract)

TpConnectionIdent

*Attribute Type Mul. Kind Note*

*Base ARObject*

shortName Fragment