• Added list of available Imposition Times

• Removed obsolete information

• Editorial and minor changes

• Removed ARTI definitions

ATS and ATR

published

5

1 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

and XmlSchema

• Removed references to

• Removed reference to

• Added abbreviations for AIDSM

• Added abbreviations for DEXT, SECXT,

• Modified abbreviations for MetaModel

TR\_InteroperabilityOfAutosarTools

TR\_SafetyConceptStatusReport

• Changed Document Status from Final to

• Included abbreviations for ARTI

categories (Table 1.2)

• No content changes

**Document Title** Predefined Names in AUTOSAR

**Document Change History**

(Chapter [2\)](#page-16-0)

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 600

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

• Include abbreviations for Name Spaces

• Include Mentioned Class Tables

• Include abbreviations for PDEP

each AUTOSAR document

• Include additional keywords

Basic Software Modules

• editorial changes

• editorial changes

documents

Administration • Initial release

2 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

• Include abbreviations for Acceptance

• Complete list of Module Abbreviation for

• harmonization of keywords with List of

• harmonization of keywords with other

4

Tests

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.3 \[DocumentAbbreviations\] AUTOSAR Document Abbreviations for](#page-9-0)

[2 \[ImpositionTimes\] Imposition Times](#page-16-0) 17

[A Mentioned Class Tables](#page-19-0) 20

[B Change history of AUTOSAR traceable items](#page-23-0) 24

[B.1 Change History of this document according to AUTOSAR Release](#page-23-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-23-5)

4 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

[1.1 \[VirtualModules\] Virtual Modules](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 \[InformationCategories\] AUTOSAR Information Categories](#page-7-0) . . . . . . . . 8

[Trace Prefixes](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[R23-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.1.1 Added Specification Items in R23-11](#page-23-2) . . . . . . . . . . . . . . . 24 [B.1.2 Changed Specification Items in R23-11](#page-23-3) . . . . . . . . . . . . . 24 [B.1.3 Deleted Specification Items in R23-11](#page-23-4) . . . . . . . . . . . . . . 24

[R24-11](#page-23-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.2.1 Added Specification Items in R24-11](#page-23-6) . . . . . . . . . . . . . . . 24 [B.2.2 Changed Specification Items in R24-11](#page-23-7) . . . . . . . . . . . . . 24 [B.2.3 Deleted Specification Items in R24-11](#page-23-8) . . . . . . . . . . . . . . 24

**Contents**

**References**

<span id="page-4-0"></span>[1] General Specification of Basic Software Modules

<span id="page-4-2"></span>[3] Specification of ECU Configuration Parameters (XML) AUTOSAR\_CP\_MOD\_ECUConfigurationParameters

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_MOD\_GeneralDefinitions

<span id="page-4-5"></span>[6] Standardized M1 Models used for the Definition of AUTOSAR

5 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-4-3"></span>[4] Standardization Template

<span id="page-4-4"></span>[5] Generic Structure Template

<span id="page-4-1"></span>[2] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

This document describes various predefined names used in AUTOSAR models and documents. The main purpose of this document is to serve as an entry point to find

Note that the definitions in this document are also available as AUTOSAR XML model. In this model, the predefined names are represented as [Keyword](#page-21-0)s according to [\[4\]](#page-4-3).

**shortName:** a unique name for the abbreviation, taken from [shortName](#page-21-1) of [Keyword](#page-21-0)

**abbrName:** This is the reserved name itself according to [\[4\]](#page-4-3). Note that the name

**longName:** This is the [longName](#page-21-2) for the reserved name (see [\[5\]](#page-4-4) for details about

**Classification, Description** : This is the list of keyword classifications as refer-

6 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

enced e.g. by [TPS\_STDT\_00042] respectively [TPS\_GST\_00017]. In addition to this, [desc](#page-20-0) of the keyword is shown as well in order to understand the purpose

might be rendered with line breaks in order to fit into the table cell. The reserved name in this column never has a white space, so the line breaks shall be ignored.

names which are predefined in AUTOSAR beyond the following documents:

• [\[1\]](#page-4-0) General Specification of Basic Software Modules

They are represented as tables with the following colums:

<span id="page-5-0"></span>**1 Introduction**

[longName](#page-21-2)).

of the reserved name.

• [\[2\]](#page-4-1) Application interfaces

• [\[3\]](#page-4-2) Ecu configuration parameters

<span id="page-6-0"></span>**1.1 [VirtualModules] Virtual Modules**

fined by AUTOSAR (see [TPS\_GST\_00017] in [\[5\]](#page-4-4) ).

AISpecification AISpecification XML Specification of

plementation of a specification provided by AUTOSAR.

word classifications:

c

**[TR\_PDN\_00001] Definition of Virtual Modules** dThis keyword set contains two key-

• **ModuleDesignator**: The [abbrName](#page-21-3) represents a valid module designator de-

• **AUTOSAR-Document**: The [shortName](#page-21-1) represents a module name for the im-

Application Interfaces

*shortName abbrName longName Classification, Description*

EcuC EcuC Ecu Configuration ModuleDesignator

GeneralBlueprints GenBlpr General Blueprints ModuleDesignator

GeneralDefinitions GenDef General Definitions ModuleDesignator

V2X V2X Vehicle-2-X ModuleDesignator

**Table 1.1: Virtual Modules**

7 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR FO R24-11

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

<span id="page-7-0"></span>**1.2 [InformationCategories] AUTOSAR Information Categories**

document provided by AUTOSAR (see [TPS\_STDT\_00050] in [\[4\]](#page-4-3) ).

set contains the following keyword classifications:

ASWS ASWS Abstract SWS Software

[\[4\]](#page-4-3) ).

c

the conventions.

**[TR\_PDN\_00002] Definition of AUTOSAR Information Categories** dThis keyword

• **DocumentCategory**: The keyword ([abbrName](#page-21-3)) represents a valid category of a

• **TraceCategory**: The keyword ([abbrName](#page-21-3)) represents a valid category of a traceable text within a document provided by AUTOSAR (see [TPS\_STDT\_00042] in

• **InternalDocumentCategory**: The keyword ( [abbrName](#page-21-3)) represents a valid category of a document internal to AUTOSAR which is not published but still follows

*shortName abbrName longName Classification, Description*

Specification

EXP EXP Explanation DocumentCategory, TraceCategory

MMOD MetaModel MetaModel DocumentCategory, TraceCategory

MOD MOD Model DocumentCategory, TraceCategory

PRS PRS Protocol Specification DocumentCategory, TraceCategory

RS RS Requirement Specification DocumentCategory, TraceCategory

SRC SRC Source DocumentCategory, TraceCategory

SWS SWS Software Specification DocumentCategory, TraceCategory

TPS TPS Template Specification DocumentCategory, TraceCategory

5

8 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR FO R24-11

DocumentCategory, TraceCategory General Specification of AUTOSAR

Explanatory material discussiong contents already shown in other

Modeled contents (a model or generated from a model) on meta level

Modeled contents (a model or generated from a model) on meta level

for software specifications

Source code artifacts

constraints etc.

Specification of Protocols standardized

Specification of requirements other than

Specification of AUTOSAR Software

Specification of AUTOSAR Templates, containing Meta model information,

Basic Software Modules

documents

2 (Meta-Model)

1 (Model)

by AUTOSAR

4

**Table 1.2: AUTOSAR Information Categories**

9 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

*shortName abbrName longName Classification, Description* TR TR Technical Report DocumentCategory, TraceCategory

AUTOSAR FO R24-11

A general technical report describing arbitrary AUTOSAR related topics

<span id="page-9-0"></span>**1.3 [DocumentAbbreviations] AUTOSAR Document Abbrevia-**

**[TR\_PDN\_00003] Document Abbreviations for Trace Prefixes** dThis keyword set

Note that there are cases where one document uses more than one abbreviation (e.g. [SWMC, SWNR], [MCM, MCG, MCA]). There are also cases where one abbreviation

*shortName abbrName longName Classification, Description* ARTI ARTI AUTOSAR Run-Time Interface DocumentAbbreviation

and Comfort"

Pattern Catalogue

Multimedia and Telematics"

"Occupant and pedestrian

AIChassis AICS Application Interfaces "Chassis" DocumentAbbreviation

AIDPC Application Interface Design

AIDSM Intrusion Detection System Manager

AIHMI Application Interfaces "HMI

Safety"

AISE XML Examples of Application Interfaces

Guide

5

10 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

"Powertrain"

AIOPS Application Interfaces

AIPowertrain AIPT Application Interfaces

AIUserGuide AIUG Application Interfaces User

tion in tracing tags (see [TPS\_STDT\_00042] in [\[5\]](#page-4-4) ).

AIBodyAndComfort AIBC Application Interfaces "Body

• **DocumentAbbreviation**: The [abbrName](#page-21-3) represents a valid document abbrevia-

**tions for Trace Prefixes**

is used across multiple documents (e.g. [BSW]).c

contains the keyword classifications:

AIDesignPattern Catalogue

IntrusionDetection SystemManager

AIHMIMultimediaAnd

Telematics

AIOccupantAnd PedestrianSafety

AISpecification Examples

AUTOSAR FO R24-11

This document explains Interfaces for the "AUTOSAR Run-Time Interface"

This document explains Application Interfaces for "Body and Comfort".

This document explains Application

This document contains Application Interface Design Pattern Catalogue.

This document explains the Intrusion Detection System Manager for Adaptive

This document explains Application Interfaces for "HMI Multimedia And

This document explains Application Interfaces for "Application Interface Occupant and pedestrian Safety".

This document document explains Application Interfaces for "Powertrain".

This represents XML Examples of

This document aims at explaining all relevant details about the AI Table.

DocumentAbbreviation

Interfaces for "Chassis".

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

DocumentAbbreviation

Appplication Interfaces.

DocumentAbbreviation

platform

Telematics".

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

compatibility statement.

DocumentAbbreviation

the Integration of CDD.

Model modeling.

model.

DocumentAbbreviation

Demonstrator Testdata

4

ALEH Application Level Error Handling DocumentAbbreviation

ANM Adaptive Network Management DocumentAbbreviation

APD Adaptive Platform Demonstrator DocumentAbbreviation

ArModC Autosar Model Constraints DocumentAbbreviation

ASR ARXML Serialization Rules DocumentAbbreviation

*shortName abbrName longName Classification, Description*

APDT Adaptive Platform Demonstrator Testdata

Models

Features

Description Template

5

11 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

BSW BSW Basic Software DocumentAbbreviation

BSWMDT Basic Software Module

BSWUMG BSW UML Model Modeling Guide

BSWUML BSWUML Basic Software UML model DocumentAbbreviation

BWCStatement BWC BWC Statement DocumentAbbreviation

CDDG CDD Design And Integration Guideline

Configuration

APMC APMC Adaptive Platform Machine

ATBM ATBM Interaction with Behavioral

BSWAndRTEFeatures BRF AUTOSAR BSW and RTE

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

CDDDesignAnd IntegrationGuideline

Handling

AUTOSAR FO R24-11

This document specifies the technical details of the APMC configuration.

This document explains the Application

Adaptive Platform - to be filled correclty

This specifies the Adaptive Platform

This specifies the Adaptive Platform

This document explains Autosar Model

This document explains how to serialize AUTOSAR models into ARXML files

This document describes interaction

This document specifies the features of the BSW Architecture and the RTE.

requirement specifications. This means that this abbreviation is used throughout all Basic Software Specifications.

This guideline describes the BSW UML

This abbreviation represents the BSW UML model. This means that this abbreviation is used throughout all elements maintained in the BSW UML

This document describes the backward

This guideline describes the Design and

This abbreviation represents the superset of all BSW software

This document specifies how to describe a Basic Software

4

COMMGMT Communication Management DocumentAbbreviation

DEXT Diagnostic Extract Template DocumentAbbreviation

*shortName abbrName longName Classification, Description* CommunicationCan COMCAN Communication on Can DocumentAbbreviation

CommunicationFlexray COMFR Communication on Flexray DocumentAbbreviation

CommunicationLin COMLIN Communication on Lin DocumentAbbreviation

CommunicationViaBus COMVB Communication via a bus DocumentAbbreviation

Diagnostic DIAG Requirements on Diagnostic DocumentAbbreviation

AdaptiveDiagnostics DM Adaptive Diagnostics DocumentAbbreviation

EcuModeManagement ECUMGMT ECU Mode Management DocumentAbbreviation

ErrorDescription ED Error Description DocumentAbbreviation

ExecutionManagement EM Execution Management DocumentAbbreviation

ErrataSheet ERSH Errata Sheet DocumentAbbreviation

FrancaIntegration FCAINT Franca Integration DocumentAbbreviation

5

12 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

Template

Configuration

ECUCP ECU Configuration Parameters DocumentAbbreviation

ECUConfiguration ECUC Specification of ECU

ECUResourceTemplate ECUR Specification of ECU Resource

Communication Management

DiagnosticExtract Template

ECUConfiguration Parameters

AUTOSAR FO R24-11

Relevant for communication on CAN.

Relevant for communication on Flexray.

Relevant for communication on LIN.

Relevant for communication via a bus.

The goal of AUTOSAR WP Diagnostics and this document is to define to what extent elements of the diagnostic basic software have to be configurable and what preliminaries they shall comply with to meet the tailoring requirements. The handling of the legislated OBD and enhanced Diagnostics shall also be

Adaptive Platform - to be filled correclty

This document specifies the technical details of the ECU configuration

Relevant for ECU mode management.

This document explains the Error

Adaptive Platform - to be filled correclty

This document explains the Errata

This document describes the Franca

This document describes ECU Configuration Parameters.

This document specifies diagnostic

Relevant for communication

management.

exchange data.

achieved.

DocumentAbbreviation

DocumentAbbreviation This specifies how to describe Resources of an ECU

Description.

Sheet.

Integration.

DocumentAbbreviation

DocumentAbbreviation

Running Timer.

tests.

4

Acceptance Tests

Exchange Format

GST Generic Structure Template DocumentAbbreviation

*shortName abbrName longName Classification, Description*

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

MainRequirements Main AUTOSAR Main Requirements DocumentAbbreviation

MCAI Unique Names for

Tools Supplement

IRH Interrupt Handling Explanation DocumentAbbreviation

LSA Layered Software Architecture DocumentAbbreviation

Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

5

13 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

Features Feature Feature Specification

FeatureModelExchange

GenericStructure Template

InteroperabilityOf AutosarTools

InteroperabilityOf AutosarTools Supplement

InterruptHandling Explanation

LayeredSoftware Architecture

AIMeasurement CalibrationDiagnostics

Format

AUTOSAR FO R24-11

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

This document describes the Layered

This document specifies the AUTOSAR

This document discusses how to automatically generate display names for measurement, calibration and diagnostic tools (MCD).

on the AUTOSAR Libraries.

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

Management.

DocumentAbbreviation

Model.

internal tracing.

tracing.

tracing.

tracing

4

for Documentation,

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

*shortName abbrName longName Classification, Description*

MCA Assumptions in Unique Names

MCG Generation Rules in Unique

MCM Modeling Rules in Unique

MCR Requirements in Unique Names

Services

Methodology METH AUTOSAR Methodology DocumentAbbreviation

MiscSupport MICS Miscellaneous Support DocumentAbbreviation

MetaModel MM Meta Model DocumentAbbreviation

MMHWABLY Memory Hardware Abstraction Layer

ModeMgm ModeMgm Mode Management DocumentAbbreviation

MemoryServices MEM Requirements on Memory

for Documentation,

Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

MethModR Methodology Model Rules DocumentAbbreviation

MMG Mode Management Guide DocumentAbbreviation

5

14 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AIMeasurement CalibrationDiagnostics\_

AIMeasurement CalibrationDiagnostics\_ GenerationRules

AIMeasurement CalibrationDiagnostics\_ ModelingRules

AIMeasurement CalibrationDiagnostics\_ Requirements

MethodologyModel

MemoryHWAbstraction

ModeManagement

Rules

Layer

Guide

Assumptions

AUTOSAR FO R24-11

This keyword reflects the assumptions how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document internal

This keyword reflects the generation rules how to automatically generate display names for measurement, calibration and diagnostic tools (MCD). The keyword is used for document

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

4

Methodology and Templates

OSI Operating System Interface DocumentAbbreviation

*shortName abbrName longName Classification, Description* MultiCoreGuide MTCG Multi Core Guide DocumentAbbreviation

MTG General Requirements on

Pesistency PER Persistency DocumentAbbreviation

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

5

15 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

SchemaSupp XML Schema Supplement DocumentAbbreviation

SECXT Security Extract Template DocumentAbbreviation

Requirements Requirement Requirements Acceptance

SAE SAE Society of Automotive

SafetyExtensions SAFEX Specifcation of Safety

SPAL SPAL Standard Peripheral Abstraction

MethodologyAnd TemplatesGeneral

OperatingSystem Interface

ReleaseOverviewAnd

RevHistory

XMLSchema Supplement

SecurityExtract Template

AUTOSAR FO R24-11

This guideline describes Multi Core.

This document has the purpose to collect requirements on Methodology and Templates which are relevant for

Adaptive Platform - to be filled correclty

Adaptive Platform - to be filled correclty

This document specifies the AUTOSAR

Requirements for the acceptance tests.

This document specifies the AUTOSAR

This document describes the network standard developed by the Society of

This document specifes how to describe the safety relevant properties and requirements of an AUTOSAR System.

This document explains the XML

This document specifies security

This document contains SomeIp

This document describes the Standard Peripheral Abstraction Layer.

DocumentAbbreviation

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

exchange data.

Examples.

Base items.

Cases.

4

SWCT Software Component Template DocumentAbbreviation

System Modeling Guide

STDT Standardization Template DocumentAbbreviation

UOC Utilization Of Crypto Services DocumentAbbreviation

XMLSPR XML Schema Production Rules DocumentAbbreviation

**Table 1.3: AUTOSAR Document Abbreviations for Trace Prefixes**

16 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

*shortName abbrName longName Classification, Description* SafetyUseCase SUC Safety Use Case DocumentAbbreviation

SWCModeling SWCM Software Component Modeling DocumentAbbreviation

Guide

SWNR Naming Rules in SW-C and

SystemTemplate SYST System Template DocumentAbbreviation

TimingAnalysis TIMAY Specification of Timing Analysis DocumentAbbreviation

TTCAN TTCAN Requirements on TTCAN DocumentAbbreviation

VirtualFunctionalBus VFB Virtual Functional Bus DocumentAbbreviation

XMLSchema XMLSchema XML Schema DocumentAbbreviation

Extensions

SWCModelingGuide SWMG SW-C and System Modeling

TimingExtensions TIMEX Specification of Timing

SoftwareComponent

SWCModelingGuide\_ NamingRules

Standardization Template

UtilizationOfCrypto

XMLSchemaProduction

Services

Rules

Template

AUTOSAR FO R24-11

This document explains the Safety Use

This document describes the modeling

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

This document explains the Utilization

This document describes the Virtual

This document describes the XML

This document describes how a W3C XML schema specification compliant XML schema can be compiled out of the

AUTOSAR meta-model.

DocumentAbbreviation

of Crypto Services.

Functional Bus.

Schema.

model is considered complete such that the generation of the RTE can be executed. *At the time when the RTE is generated*, all constraints that need to be imposed *at the time when the contract phase generation is executed* **and** those that are imposed *at any time in the workflow* also need to be observed. In other words, a constraint that is imposed *at the time when the contract phase generation is executed* shall also be imposed *at*

software-component is ready for generating the contract phase

This imposition time applies to the creation of compositions of software-components. This imposition time is considered optional. In other words, there may be use cases to deliver CompositionSwComponentTypes that violate constraints with this imposition time to another party. But it may also make sense

CompositionSwComponentType that is going to be delivered to another party fulfills the constraints associated with this

This imposition time is applicable to both the AUTOSAR adaptive platform and the AUTOSAR classic platform the at the

This imposition time indicates when the Abstract Platform

This imposition time is aimed at the time when a system description (e.g. SYSTEM\_DESCRIPTION or SYSTEM\_ EXTRACT or ECU\_SYSTEM\_DESCRIPTION) is complete for exchange between parties and is ready as input for Ecu Extract

This imposition time denotes the step in the workflow where the SW\_CLUSTER\_SYSTEM\_DESCRIPTION model is considered complete such that the development and integration of the

ECU\_EXTRACT model is considered complete such that it can

This imposition time denotes the step in the workflow where the pool of resources which can be provided or required by Software Clusters is considered complete such that such that the development and integration of the Software Cluster can start.

This imposition time is aimed at the time when a VFB Timing is

be used as input for the generation of the RTE.

*the time when the RTE is generated*.

software-component can be started.

in some cases to make sure, that a

time when the DEXT is complete.

System Description is complete.

and Com Stack generators.

Software Cluster can start.

IT\_EcuExt ECU\_EXTRACT is completed This imposition time denotes the step in the workflow where the

complete. 5

17 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

binding time.

This imposition time is aimed at the time when a

header files such that the implementation of the

<span id="page-16-0"></span>**2 [ImpositionTimes] Imposition Times**

are defined in [\[6\]](#page-4-5).c

position Time" in following table.

IT\_CpgExe Contract Phase generation is executed

IT\_CompSwcT Creation of the CompositionSw

IT\_Dext Creation of the Diagnostic

IT\_Apsd Creation of the Abstract

finished

IT\_SysDesc SYSTEM\_DESCRIPTION is completed

IT\_SwCluSysDesc SW\_CLUSTER\_SYSTEM\_

IT\_ResPool Definition of the resource pool is finished

IT\_VfbTd VFB Timing Description is completed

Extract is finished

Platform System Description is

DESCRIPTION is completed

ComponentType is finished

*Imposition Time Description Motivation*

<span id="page-16-1"></span>**[TR\_PDN\_00005] [ImpositionTime](#page-20-1)s used in AUTOSAR** dThe [shortName](#page-21-1)s of the [ImpositionTime](#page-20-1)s used in AUTOSAR including their abbreviations and descriptions

Note: The identifiable part of the [ImpositionTime](#page-20-1) is the content of the column "Im-

IT\_RteGen RTE is generated This imposition time denotes the step in the workflow where the

This imposition time is aimed at the time when a Swc Timing is

This imposition time is aimed at the time when a System Timing

This imposition time is aimed at the time when a Bsw Timing is complete. This applies for both the Bsw Module Timing and the

This means that the imposition time of the constraint cannot be unambiguously defined on the level of the abstract meta-class

TimingDescriptionEvent have imposition times associated with them (by means of constraints that refer to the subclasses) and the constraints that apply in the context of the definition of TimingDescriptionEvent shall therefore not contain a concrete imposition time but take over the imposition time from the applicable subclass. Example: subclass TDEventVfb is associated with the imposition time at the time when the VFB

This means that the imposition time is relative to the concrete subclass of TimingExtension (Timing View) in use, namely: - at the time when the VFB Timing Description is complete, - at the time when the Swc Timing Description is complete, - at the time when the System Timing Description is complete, - at the time when the Bsw Timing Description is complete, - at the time when the Ecu Timing Description is complete

The imposition time is associated with the concrete subclass of TimingDescriptionEvent if the constraint is applied to a TimingDescriptionEvent or at the imposition time associated with the concrete subclass of TimingExtension if the constraint is applied to a TimingDescriptionEventChain.

software-component is ready for generating the header files such that the implementation of the software-component can be

This imposition time is aimed at the time when an Executable is finished, i.e. it shall be used in constraints that target the

ProcessDesign is finished, i.e. it shall be used in constraints that target the consistency of the modeling of ProcessDesign.

is finished, i.e. it shall be used in constraints that target the

This imposition time denotes the step in the workflow, where the

This imposition time denotes the step in the workflow, where the manifest is considered complete such that the installation on a

This imposition time is aimed at the time when a

consistency of the modeling of Executable.

consistency of the modeling of GrantDesign.

system design is about to be finished.

sub-system design is about to be finished.

diagnostic design is about to be finished.

machine design is about to be finished.

target platform can be started.

This imposition time is aimed at the time when a Ecu-wide

TimingDescriptionEvent. Sub-classes of

4

complete.

is complete.

started.

IT\_GraDes GrantDesign is completed This imposition time is aimed at the time when a GrantDesign

IT\_SysDes System design is completed This imposition time denotes the step in the workflow, where the

IT\_DiagDes Diagnostic design is completed This imposition time denotes the step in the workflow, where the

IT\_MachDes Machine design is completed This imposition time denotes the step in the workflow, where the

5

18 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

IT\_ProDes ProcessDesign is completed This imposition time is aimed at the time when a

Bsw Composition Timing.

Timing Description is complete.

Timing is complete.

*Imposition Time Description Motivation*

the concrete subclass of Timing DescriptionEvent is applied.

the concrete subclass of Timing

the concrete subclass of Timing DescriptionEvent by condition.

IT\_SwcTd Swc Timing Description is completed

IT\_BswTd Bsw Timing Description is completed

IT\_EcuTd Ecu Timing Description is completed

IT\_SubClasTdEvAss Imposition time associated with

IT\_SubClasTeAss Imposition time associated with

IT\_SubClasTdEv Imposition time associated with

IT\_BefAraApiGen Before the generation of the ara API starts

IT\_DesExe Design of the Executable is completed

IT\_SubSysDes Sub-system design is

IT\_Mani Creation of the manifest is finished

completed

Extension.

IT\_SysTd System Timing Description is completed

4

IT\_FeatMod Feature Model is completed This imposition time denotes the step in the workflow, where the

description of

**Table 2.1: Overview Imposition Times**

19 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

IT\_ValSpec ValueSpecification is applied This imposition time is aimed at the point in time where a

feature model is about to be finished.

and the data object can be checked.

module description is complete.

Log and Trace Extract is about to be finished.

Manifest can be defined during the integration.

ValueSpecification is applied to data object and

This imposition time denotes the step in the workflow, where the

consistency requirements between the ValueSpecification

This imposition time denotes the step in the workflow where the

CpSoftwareClusterBinaryManifestDescriptor is considered complete so that that the Software Cluster Binary

This imposition time is applicable at the time when the BSW

This imposition time denotes the step in the workflow, where the configuration of a functional cluster is considered complete such that the installation on a target platform can be started.

*Imposition Time Description Motivation*

meta-data is finished

module is finished

Cluster is finished

IT\_LogTrace Log and Trace Extract is complete

IT\_BinObjMetaData The definition of binary object

IT\_BswMD Configuration of the BSW

IT\_CfgFc Configuration of Functional

<span id="page-19-0"></span>**A Mentioned Class Tables**

*Base ARObject*, *[MultilanguageReferrable](#page-21-4)*, *[Referrable](#page-21-5)*

*Class Identifiable* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-19-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoService Mapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, DataTransformation, DdsCp Domain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteral Def, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, [ImpositionTime,](#page-20-1) InternalTriggering Point, [Keyword,](#page-21-0) LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKay Participant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitch Point, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ResourceConsumption, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronousTrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

20 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

*Attribute Type Mult. Kind Note*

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

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-20-1"></span>**Table A.1: Identifiable**

**Table A.2: ImpositionTime**

21 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *[Identifiable](#page-19-1)*, *[MultilanguageReferrable](#page-21-4)*, *[Referrable](#page-21-5)*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-20-0"></span>desc MultiLanguageOverview Paragraph

*Class* **ImpositionTime**

*Package* M2::AUTOSARTemplates::GenericStructure::ImpositionTimes *Note* This meta class represents one particular imposition time.

*Aggregated by* ImpositionTimeDefinitionGroup.impositionTime *Attribute Type Mult. Kind Note* – – – – –

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

may consist of digits only.

PREPOSITION

*Class* **Keyword**

*Aggregated by* KeywordSet.keyword

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-19-1)*, *[MultilanguageReferrable](#page-21-4)*, *[Referrable](#page-21-5)*

*Attribute Type Mult. Kind Note*

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-21-5)*

<span id="page-21-2"></span>longName MultilanguageLong Name

*Class Referrable* (abstract)

*Base ARObject*

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-21-3"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-21-4"></span>**Table A.3: Keyword**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-21-5"></span>**Table A.4: MultilanguageReferrable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-21-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

5

22 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *[MultilanguageReferrable](#page-21-4)*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-19-1)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

<span id="page-21-0"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

composed of several shortNameFragments.

**Tags:** xml.sequenceOffset=-90

4

**Table A.5: Referrable**

23 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Class Referrable* (abstract)

shortName Fragment

<span id="page-23-0"></span>**B Change history of AUTOSAR traceable items**

**lease R23-11**

**lease R24-11**

**Number Heading**

none

none

none

none

none

<span id="page-23-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-23-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-23-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-23-6"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-23-7"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-23-8"></span>**B.2.3 Deleted Specification Items in R24-11**

[\[TR\\_PDN\\_00005\]](#page-16-1) [ImpositionTime](#page-20-1)s used in AUTOSAR

<span id="page-23-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

<span id="page-23-5"></span>**B.2 Change History of this document according to AUTOSAR Re-**

**Table B.1: Added Specification Items in R24-11**

24 of 24 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames