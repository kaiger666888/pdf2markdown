• Added abbreviations for DEXT,

• Included abbreviations for ARTI

TR\_InteroperabilityOfAutosarTools • Changed Document Status from

TR\_SafetyConceptStatusReport

• Include abbreviations for Name

• Include Mentioned Class Tables

• Include abbreviations for PDEP

• Include abbreviations for Acceptance

• Complete list of Module Abbreviation for each AUTOSAR document • Include additional keywords

SECXT, ATS and ATR • Modified abbreviations for MetaModel and XmlSchema

• Removed references to

Final to published

Spaces

Tests

1 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

• editorial changes

• Removed reference to

**Document Title** Predefined Names in AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

**Document Identification No** 600

• harmonization of keywords with List

• harmonization of keywords with other

of Basic Software Modules

• editorial changes

documents

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

Administration

Administration Initial release

2 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 \[VirtualModules\] Virtual Modules](#page-6-0) 7

[3 \[InformationCategories\] AUTOSAR Information Categories](#page-7-0) 8

[5 \[NamespaceAbbreviations\] AUTOSAR Name Spaces](#page-16-0) 17

[A Mentioned Class Tables](#page-18-0) 19

4 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

[fixes](#page-9-0) 10

[4 \[DocumentAbbreviations\] AUTOSAR Document Abbreviations for Trace Pre-](#page-9-0)

**Table of Contents**

**References**

<span id="page-4-0"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-4-3"></span>[4] Standardization Template

<span id="page-4-4"></span>[5] Generic Structure Template

<span id="page-4-1"></span>[2] XML Specification of Application Interfaces

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

5 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

<span id="page-4-2"></span>[3] Specification of ECU Configuration Parameters (XML) AUTOSAR\_MOD\_ECUConfigurationParameters

AUTOSAR\_MOD\_AISpecification

This document describes various predefined names used in AUTOSAR models and documents. The main purpose of this document is to serve as an entry point to find

Note that the definitions in this document are also available as AUTOSAR XML model. In this model, the predefined names are represented as [Keyword](#page-19-0)s according to [\[4\]](#page-4-3).

**shortName:** a unique name for the abbreviation, taken from [shortName](#page-20-0) of [Keyword](#page-19-0)

**abbrName:** This is the reserved name itself according to [\[4\]](#page-4-3). Note that the name

**longName:** This is the [longName](#page-20-1) for the reserved name (see [\[5\]](#page-4-4) for details about

**Classification, Description** : This is the list of keyword classifications as refer-

6 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

enced e.g. by [TPS\_STDT\_00042] respectively [TPS\_GST\_0017]. In addition to this, [desc](#page-19-1) of the keyword is shown as well in order to understand the purpose of

might be rendered with line breaks in order to fit into the table cell. The reserved name in this column never has a white space, so the line breaks shall be ignored.

names which are predefined in AUTOSAR beyond the following documents:

<span id="page-5-0"></span>**1 Introduction**

[longName](#page-20-1)).

the reserved name.

• [\[1\]](#page-4-0) Basic software module list

• [\[3\]](#page-4-2) Ecu configuration parameters

They are represented as tables with the following colums:

• [\[2\]](#page-4-1) Application interfaces

<span id="page-6-0"></span>**2 [VirtualModules] Virtual Modules**

word classifications:

c*()*

naming conventions but do not exist as e.g. C-implementations.

fined by AUTOSAR (see [TPS\_GST\_00017] in [\[5\]](#page-4-4) ).

AISpecification AISpecification XML Specification of

plementation of a specification provided by AUTOSAR.

This keyword set defines virtual modules which take the role of module designators in

**[TR\_PDN\_00001] Definition of Virtual Modules** dThis keyword set contains two key-

• **ModuleDesignator**: The [abbrName](#page-19-2) represents a valid module designator de-

• **AUTOSAR-Document**: The [shortName](#page-20-0) represents a module name for the im-

Application Interfaces

*shortName abbrName longName Classification, Description*

Arti Arti AUTOSAR Run-Time Interface ModuleDesignator

EcuC EcuC Ecu Configuration ModuleDesignator

GeneralBlueprints GenBlpr General Blueprints ModuleDesignator

GeneralDefinitions GenDef General Definitions ModuleDesignator

V2X V2X Vehicle-2-X ModuleDesignator

**Table 2.1: Virtual Modules**

7 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

AUTOSAR FO R20-11

Arti is a pseudo module which defines parameters holding run-time information of the application for debugging and

AUTOSAR-Document, Module

This represents the Appplication

EcuC is a pseudo module which defines parameters applicable to all other BSW

Collection of blueprints for AUTOSAR

This represents general elements that can be applied for both, basic (BSW) and application software (ASW), but for which no explicit AUTOSAR Document is maintained. Example for objects in this virtual module are elements such as life cycle definitions, role definitions etc.

V2X is used as a cluster abbreviation by all cross module types used by the Vehicle-2-X communication modules.

tracing.

Designator

Interfaces.

modules.

M1 models.

<span id="page-7-0"></span>**3 [InformationCategories] AUTOSAR Information**

This keyword set denotes abbreviations used e.g. in filenames respectively in trace

**[TR\_PDN\_00002] Definition of AUTOSAR Information Categories** dThis keyword

document provided by AUTOSAR (see [TPS\_STDT\_00050] in [\[4\]](#page-4-3) ).

• **DocumentCategory**: The keyword ([abbrName](#page-19-2)) represents a valid category of a

• **TraceCategory**: The keyword ([abbrName](#page-19-2)) represents a valid category of a traceable text within a document provided by AUTOSAR (see [TPS\_STDT\_00042] in

• **InternalDocumentCategory**: The keyword ( [abbrName](#page-19-2)) represents a valid category of a document internal to AUTOSAR which is not published but still follows

*shortName abbrName longName Classification, Description*

Specification

ATR ATR Acceptance Test Requirement DocumentCategory, TraceCategory

ATS ATS Acceptance Test Specification DocumentCategory, TraceCategory

CONC CONC Concept Document DocumentCategory, TraceCategory

CTCF CTCF Configuration Settings DocumentCategory, TraceCategory

CTSP CTSP Conformance Test Specification DocumentCategory, TraceCategory

EXP EXP Explanation DocumentCategory, TraceCategory

MMOD MetaModel MetaModel DocumentCategory, TraceCategory

5

8 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

**Categories**

set contains the following keyword classifications:

ASWS ASWS Abstract SWS Software

tags.

c*()*

[\[4\]](#page-4-3) ).

the conventions.

AUTOSAR FO R20-11

DocumentCategory, TraceCategory General Specification of AUTOSAR

Specification of requirements for

Test specification and scripts for the execution of acceptance tests

Concept describing planned changes for the next minor or major release

Configuration settings for the execution

Test specification and scripts for the execution of conformance tests

Explanatory material discussiong contents already shown in other

Modeled contents (a model or generated from a model) on meta level

Basic Software Modules

acceptance tests

of conformance Tests

documents

2 (Meta-Model)

4

PD PD Process Description DocumentCategory, TraceCategory

PDEP PDEP Profile of Data Exchange Point DocumentCategory, TraceCategory

PRS PRS Protocol Specification DocumentCategory, TraceCategory

RS RS Requirement Specification DocumentCategory, TraceCategory

SRC SRC Source DocumentCategory, TraceCategory

Specification

SWS SWS Software Specification DocumentCategory, TraceCategory

TPS TPS Template Specification DocumentCategory, TraceCategory

TR TR Technical Report DocumentCategory, TraceCategory

UC UC Use Case Specification TraceCategory

ZAUX ZAUX Auxilary material InternalDocumentCategory

material

5

9 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

TMPL TMPL Template InternalDocumentCategory

SRS SRS Software Requirement

ZGEN ZGEN Generated intermediate

*shortName abbrName longName Classification, Description* MOD MOD Model DocumentCategory, TraceCategory

AUTOSAR FO R20-11

Modeled contents (a model or generated from a model) on meta level

Description of process applied within AUTOSAR standardization activities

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

if it is not an own artifact.

merged with ZSUPP.

InternalDocumentCategory

creation of the standard

data exchange points

for software specifications

Source code artifacts

constraints etc.

by AUTOSAR

1 (Model)

4

**Table 3.1: AUTOSAR Information Categories**

*shortName abbrName longName Classification, Description* ZSUPP ZSUPP Supplemental material InternalDocumentCategory

<span id="page-9-0"></span>**4 [DocumentAbbreviations] AUTOSAR Document**

These keywords represent the abbreviations to indicate documents e.g. in the require-

**[TR\_PDN\_00003] Document Abbreviations for Trace Prefixes** dThis keyword set

Note that there are cases where one document uses more than one abbreviation (e.g. [SWMC, SWNR], [MCM, MCG, MCA]). There are also cases where one abbreviation

*shortName abbrName longName Classification, Description* ARTI ARTI AUTOSAR Run-Time Interface DocumentAbbreviation

and Comfort"

Pattern Catalogue

Multimedia and Telematics"

"Occupant and pedestrian

5

10 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

AIChassis AICS Application Interfaces "Chassis" DocumentAbbreviation

AIDPC Application Interface Design

AIHMI Application Interfaces "HMI

Safety"

AIOPS Application Interfaces

• **DocumentAbbreviation**: The [abbrName](#page-19-2) represents a valid document abbrevia-

**Abbreviations for Trace Prefixes**

tion in tracing tags (see [TPS\_STDT\_00042] in [\[5\]](#page-4-4) ).

is used across multiple documents (e.g. [BSW]).c*()*

AIBodyAndComfort AIBC Application Interfaces "Body

ments tags

AIDesignPattern Catalogue

Telematics

AIOccupantAnd PedestrianSafety

AIHMIMultimediaAnd

contains the keyword classifications:

AUTOSAR FO R20-11

Supplementary material used internally for the creation of the standard

This document explains Interfaces for the "AUTOSAR Run-Time Interface"

This document explains Application Interfaces for "Body and Comfort".

This document explains Application

This document contains Application Interface Design Pattern Catalogue.

This document explains Application Interfaces for "HMI Multimedia And

This document explains Application Interfaces for "Application Interface Occupant and pedestrian Safety".

DocumentAbbreviation

Interfaces for "Chassis".

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

Telematics".

DocumentAbbreviation

DocumentAbbreviation

Appplication Interfaces.

DocumentAbbreviation

Level Error Handling.

Demonstrator

Constraints.

and vice versa.

DocumentAbbreviation

with behavioral models.

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

Model modeling.

DocumentAbbreviation

Demonstrator Testdata

4

ALEH Application Level Error Handling DocumentAbbreviation

ANM Adaptive Network Management DocumentAbbreviation

APD Adaptive Platform Demonstrator DocumentAbbreviation

ArModC Autosar Model Constraints DocumentAbbreviation

ASR ARXML Serialization Rules DocumentAbbreviation

*shortName abbrName longName Classification, Description*

AISE XML Examples of Application Interfaces

Guide

APDT Adaptive Platform Demonstrator Testdata

Models

Features

Description Template

5

11 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

BSW BSW Basic Software DocumentAbbreviation

BSWModuleList BSWML Basic Software Module List DocumentAbbreviation

BSWUMG BSW UML Model Modeling Guide

BSWMDT Basic Software Module

"Powertrain"

AIPowertrain AIPT Application Interfaces

AIUserGuide AIUG Application Interfaces User

ATBM ATBM Interaction with Behavioral

BSWAndRTEFeatures BRF AUTOSAR BSW and RTE

AISpecification Examples

ApplicationLevelError

AdaptiveNetwork Management

AdaptivePlatform Demonstrator

AdaptivePlatform DemonstratorTestdata

AutosarModel Constraints

Rules

ARXMLSerialization

BSWModuleDescription

Template

BSWUMLModel ModelingGuide

Handling

AUTOSAR FO R20-11

This document document explains Application Interfaces for "Powertrain".

This represents XML Examples of

This document aims at explaining all relevant details about the AI Table.

This document explains the Application

Adaptive Platform - to be filled correclty

This specifies the Adaptive Platform

This specifies the Adaptive Platform

This document explains Autosar Model

This document explains how to serialize AUTOSAR models into ARXML files

This document describes interaction

This document specifies the features of the BSW Architecture and the RTE.

requirement specifications. This means that this abbreviation is used throughout all Basic Software Specifications.

This document lists the BSW modules.

This guideline describes the BSW UML

This abbreviation represents the superset of all BSW software

This document specifies how to describe a Basic Software

model.

4

*shortName abbrName longName Classification, Description* BSWUML BSWUML Basic Software UML model DocumentAbbreviation

BWCStatement BWC BWC Statement DocumentAbbreviation

CDDG CDD Design And Integration Guideline

CommunicationCan COMCAN Communication on Can DocumentAbbreviation

CommunicationFlexray COMFR Communication on Flexray DocumentAbbreviation

CommunicationLin COMLIN Communication on Lin DocumentAbbreviation

CommunicationViaBus COMVB Communication via a bus DocumentAbbreviation

Diagnostic DIAG Requirements on Diagnostic DocumentAbbreviation

AdaptiveDiagnostics DM Adaptive Diagnostics DocumentAbbreviation

EcuModeManagement ECUMGMT ECU Mode Management DocumentAbbreviation

Template

5

12 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

Configuration

ECUCP ECU Configuration Parameters DocumentAbbreviation

ECUConfiguration ECUC Specification of ECU

ECUResourceTemplate ECUR Specification of ECU Resource

COMMGMT Communication Management DocumentAbbreviation

DEXT Diagnostic Extract Template DocumentAbbreviation

CDDDesignAnd IntegrationGuideline

Communication Management

DiagnosticExtract Template

ECUConfiguration Parameters

AUTOSAR FO R20-11

This abbreviation represents the BSW UML model. This means that this abbreviation is used throughout all elements maintained in the BSW UML

This document describes the backward

This guideline describes the Design and

Relevant for communication on CAN.

Relevant for communication on Flexray.

Relevant for communication on LIN.

Relevant for communication via a bus.

The goal of AUTOSAR WP Diagnostics and this document is to define to what extent elements of the diagnostic basic software have to be configurable and what preliminaries they shall comply with to meet the tailoring requirements. The handling of the legislated OBD and enhanced Diagnostics shall also be

Adaptive Platform - to be filled correclty

This document specifies the technical details of the ECU configuration

Relevant for ECU mode management.

This document describes ECU Configuration Parameters.

This document specifies diagnostic

Relevant for communication

management.

exchange data.

achieved.

DocumentAbbreviation

DocumentAbbreviation This specifies how to describe Resources of an ECU

compatibility statement.

DocumentAbbreviation

the Integration of CDD.

4

*shortName abbrName longName Classification, Description* ErrorDescription ED Error Description DocumentAbbreviation

ExecutionManagement EM Execution Management DocumentAbbreviation

ErrataSheet ERSH Errata Sheet DocumentAbbreviation

FrancaIntegration FCAINT Franca Integration DocumentAbbreviation

FMDT Specification of Feature Model

FreeRunningTimer FRT Free Running Timer DocumentAbbreviation

Glossary GLOS Glossary DocumentAbbreviation

Gateway GTW Gateway DocumentAbbreviation

HealthManagement HM Health Management DocumentAbbreviation

IOAT Interoperability of AUTOSAR Tools

IOATS Interoperability of AUTOSAR

IOHWAbstraction IOHWAB IO Hardware Abstraction DocumentAbbreviation

SRSLibraries LIBS Requirements on Libraries DocumentAbbreviation

AdaptiveLogAndTrace LOG Adaptive Log and Trace DocumentAbbreviation

5

13 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

Tools Supplement

IRH Interrupt Handling Explanation DocumentAbbreviation

Acceptance Tests

Exchange Format

GST Generic Structure Template DocumentAbbreviation

Features Feature Feature Specification

FeatureModelExchange

GenericStructure Template

InteroperabilityOf AutosarTools

InteroperabilityOf AutosarTools Supplement

InterruptHandling Explanation

Format

AUTOSAR FO R20-11

This document explains the Error

Adaptive Platform - to be filled correclty

This document explains the Errata

This document describes the Franca

Feature Specification of the acceptance

This specifies how to describe the Feature Model Exchange Format.

This document describes the Free

This specifies common aspects applicable to all templates.

DocumentAbbreviation

DocumentAbbreviation

tools.

examples.

Handling.

This document lists all Glossary items.

This document explains the Gateway.

Adaptive Platform - to be filled correclty

This document describes various aspects of interoperability of AUTOSAR

This document contains baseline profiles of data exchange points and

This document describes the IO Hardware Abstraction.

This document explains the Interrupt

This document specifies requirements

Adaptive Platform - to be filled correclty

on the AUTOSAR Libraries.

Description.

Sheet.

tests.

Integration.

DocumentAbbreviation

DocumentAbbreviation

Running Timer.

Software Architecture.

main requirements.

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

memory services.

Methodolgy.

support items.

internal tracing.

tracing.

tracing.

tracing

4

LSA Layered Software Architecture DocumentAbbreviation

Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

*shortName abbrName longName Classification, Description*

MainRequirements Main AUTOSAR Main Requirements DocumentAbbreviation

MCA Assumptions in Unique Names

MCG Generation Rules in Unique

MCM Modeling Rules in Unique

MCR Requirements in Unique Names

Services

Methodology METH AUTOSAR Methodology DocumentAbbreviation

MiscSupport MICS Miscellaneous Support DocumentAbbreviation

MemoryServices MEM Requirements on Memory

for Documentation,

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

MethModR Methodology Model Rules DocumentAbbreviation

5

14 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

for Documentation,

MCAI Unique Names for

LayeredSoftware Architecture

AIMeasurement CalibrationDiagnostics

AIMeasurement CalibrationDiagnostics\_

AIMeasurement CalibrationDiagnostics\_ GenerationRules

AIMeasurement CalibrationDiagnostics\_ ModelingRules

AIMeasurement CalibrationDiagnostics\_ Requirements

MethodologyModel

Rules

Assumptions

AUTOSAR FO R20-11

This document describes the Layered

This document specifies the AUTOSAR

This keyword reflects the assumptions how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This keyword reflects the generation rules how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document

This keyword reflects the modeling rules of how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This keyword reflects the requirments of how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This document specifies requirements on Basic Software Modules of the

This describes the AUTOSAR

This document describes the Methodology Model Rules.

This document contains miscellaneous

This document discusses how to automatically generate display names for measurement, calibration and diagnostic tools (MCD).

DocumentAbbreviation

Model.

Management.

4

MMG Mode Management Guide DocumentAbbreviation

Methodology and Templates

OSI Operating System Interface DocumentAbbreviation

*shortName abbrName longName Classification, Description* MetaModel MM Meta Model DocumentAbbreviation

> MMHWABLY Memory Hardware Abstraction Layer

ModeMgm ModeMgm Mode Management DocumentAbbreviation

MultiCoreGuide MTCG Multi Core Guide DocumentAbbreviation

Pesistency PER Persistency DocumentAbbreviation

PredefinedNames PDN AUTOSAR PredefinedNames DocumentAbbreviation

ProjectObjectives PO AUTOSAR Project Objectives DocumentAbbreviation

ReferenceBase RefBase Reference Base DocumentAbbreviation

Tests

RORH Release Overview And Rev History

RTE RTE Runtime Environment DocumentAbbreviation

Engineers

Extensions

5

15 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

Requirements Requirement Requirements Acceptance

SAE SAE Society of Automotive

SafetyExtensions SAFEX Specifcation of Safety

MTG General Requirements on

MemoryHWAbstraction

ModeManagement

MethodologyAnd TemplatesGeneral

OperatingSystem Interface

ReleaseOverviewAnd

RevHistory

Layer

Guide

AUTOSAR FO R20-11

This document describes the Meta

This document describes the Memory Hardware Abstraction Layer.

This guideline describes the Mode

This document specifies Mode Management in AUTOSAR.

DocumentAbbreviation

more than one document.

This guideline describes Multi Core.

This document has the purpose to collect requirements on Methodology and Templates which are relevant for

Adaptive Platform - to be filled correclty

Adaptive Platform - to be filled correclty

This document specifies the AUTOSAR

Requirements for the acceptance tests.

This document specifies the AUTOSAR

This document describes the network standard developed by the Society of

This document specifes how to describe the safety relevant properties and requirements of an AUTOSAR System.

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

Base items.

4

SchemaSupp XML Schema Supplement DocumentAbbreviation

SECXT Security Extract Template DocumentAbbreviation

SWCT Software Component Template DocumentAbbreviation

System Modeling Guide

STDT Standardization Template DocumentAbbreviation

*shortName abbrName longName Classification, Description*

SomeIpExample SIPEX SomeIp Example DocumentAbbreviation

Layer

SafetyUseCase SUC Safety Use Case DocumentAbbreviation

SWCModeling SWCM Software Component Modeling DocumentAbbreviation

Guide

SWNR Naming Rules in SW-C and

SystemTemplate SYST System Template DocumentAbbreviation

TimingAnalysis TIMAY Specification of Timing Analysis DocumentAbbreviation

TTCAN TTCAN Requirements on TTCAN DocumentAbbreviation

Extensions

5

16 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

SPAL SPAL Standard Peripheral Abstraction

SWCModelingGuide SWMG SW-C and System Modeling

TimingExtensions TIMEX Specification of Timing

XMLSchema Supplement

SecurityExtract Template

SoftwareComponent

SWCModelingGuide\_ NamingRules

Standardization Template

Template

AUTOSAR FO R20-11

This document explains the XML

This document specifies security

This document contains SomeIp

This document describes the Standard Peripheral Abstraction Layer.

This document explains the Safety Use

This document describes the modeling

DocumentAbbreviation

of Software Components.

DocumentAbbreviation

AUTOSAR systems.

systems.

ARXML file.

Analysis.

System.

stack.

DocumentAbbreviation

This document specifies how to describe Software Components.

This document gives guidelines and conventions on using the AUTOSAR model elements in order to build

This document gives guidelines and conventions, in particular the naming rules on using the AUTOSAR model elements in order to build AUTOSAR

This specifies how AUTOSAR Standardization is represented as

This document specifies how to describe AUTOSAR Systems.

This document explains the Timing

This document specifies how to describe the timing of an AUTOSAR

This document specifies the additional TTCAN requirements for the CAN BSW

DocumentAbbreviation

Schema.

exchange data.

Examples.

Cases.

of Crypto Services.

Functional Bus.

Schema.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

To be filled.

4

UOC Utilization Of Crypto Services DocumentAbbreviation

XMLSPR XML Schema Production Rules DocumentAbbreviation

**Table 4.1: AUTOSAR Document Abbreviations for Trace Prefixes**

<span id="page-16-0"></span>**5 [NamespaceAbbreviations] AUTOSAR Name Spaces**

These keywords represent the name space abbreviations of AUTOSAR Adaptive Plat-

**[TR\_PDN\_00004] Document Abbreviations for Name Spaces** dThis keyword set

*shortName abbrName longName Classification, Description* com com Communication Management NamespaceAbbreviation

exec exec Execution Management NamespaceAbbreviation

not\_available not\_available Operating System NamespaceAbbreviation

per per Persistency NamespaceAbbreviation

diag diag Diagnostics NamespaceAbbreviation

log log Log and Trace NamespaceAbbreviation

5

17 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

• **NamespaceAbbreviation**: The [abbrName](#page-19-2) represents a valid name space ab-

*shortName abbrName longName Classification, Description*

VirtualFunctionalBus VFB Virtual Functional Bus DocumentAbbreviation

XMLSchema XMLSchema XML Schema DocumentAbbreviation

UtilizationOfCrypto

XMLSchemaProduction

form Functional Cluster.

breviation).

c*()*

contains the name space definitions:

Services

Rules

AUTOSAR FO R20-11

This document explains the Utilization

This document describes the Virtual

This document describes the XML

This document describes how a W3C XML schema specification compliant XML schema can be compiled out of the

AUTOSAR meta-model.

To be filled.

To be filled.

To be filled.

NamespaceAbbreviation

4

with a cluster name ex:

**Table 5.1: AUTOSAR Name Spaces**

18 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

*shortName abbrName longName Classification, Description* time time Time Synchronisation NamespaceAbbreviation

rest rest REpresentational State Transfer NamespaceAbbreviation

ara::rest)

ara ara Autosar API (in combination

<span id="page-18-0"></span>**A Mentioned Class Tables**

*Base ARObject*, *[MultilanguageReferrable](#page-20-2)*, *[Referrable](#page-20-3)*

*Attribute Type Mult. Kind Note*

*Class Identifiable* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

Technology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig

annotation Annotation \* aggr Possibility to provide additional notes while defining a

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

19 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

<span id="page-18-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperation ArgumentInstance, AutosarVariableInstance, BlockState, *BuildActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOn Artifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, Dlt Message, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FM FeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FM FeatureRestriction, FMFeatureSelection, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, Hw PinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, [Keyword,](#page-19-0) LifeCycleState, Linker, MacMulticastGroup, McDataInstance, Memory Section, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduToFrameMapping, PduTriggering, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, *SdgAttribute*, SdgClass, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextProps, *Service Needs*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTp Channel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxis ParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *TimeBaseResource*, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, Transformation

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.1: Identifiable**

<span id="page-19-0"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-19-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

**Table A.2: Keyword**

20 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-18-1)*, *[MultilanguageReferrable](#page-20-2)*, *[Referrable](#page-20-3) Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

<span id="page-19-1"></span>*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class* **Keyword**

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-20-3)*

<span id="page-20-1"></span>longName MultilanguageLong Name

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-20-3"></span>**Table A.3: MultilanguageReferrable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-20-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-20-2)*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.4: Referrable**

21 of 21 Document ID 600: AUTOSAR\_TR\_PredefinedNames

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-18-1)*, SdgCaption, *TraceReferrable*, *Traceable*

<span id="page-20-2"></span>also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90