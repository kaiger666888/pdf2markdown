**Document Title** Predefined Names in AUTOSAR

**Document Change History**

• No content changes

• Editorial and minor changes

• Removed ARTI definitions

ATS and ATR

published

and XmlSchema

• Removed references to

• Removed reference to

• Added abbreviations for AIDSM

• Added abbreviations for DEXT, SECXT,

• Modified abbreviations for MetaModel

TR\_InteroperabilityOfAutosarTools

TR\_SafetyConceptStatusReport

• Include Mentioned Class Tables

• Include abbreviations for PDEP

• Include abbreviations for Name Spaces

• Changed Document Status from Final to

• Included abbreviations for ARTI

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

**Document Identification No** 600

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Include abbreviations for Acceptance

each AUTOSAR document

• Include additional keywords

Basic Software Modules

• editorial changes

• editorial changes

documents

• Complete list of Module Abbreviation for

• harmonization of keywords with List of

• harmonization of keywords with other

4

Administration • Initial release

2 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

Tests

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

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

3 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 \[VirtualModules\] Virtual Modules](#page-6-0) 7

[3 \[InformationCategories\] AUTOSAR Information Categories](#page-7-0) 8

[4 \[DocumentAbbreviations\] AUTOSAR Document Abbreviations for Trace Prefixes1](#page-9-0)0

[A Mentioned Class Tables](#page-16-0) 17

[B Change history of AUTOSAR traceable items](#page-19-0) 20

4 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

[R23-11](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [B.1.1 Added Specification Items in R23-11](#page-19-2) . . . . . . . . . . . . . . . 20 [B.1.2 Changed Specification Items in R23-11](#page-19-3) . . . . . . . . . . . . . 20 [B.1.3 Deleted Specification Items in R23-11](#page-19-4) . . . . . . . . . . . . . . 20

[B.1 Change History of this document according to AUTOSAR Release](#page-19-1)

**Contents**

**References**

<span id="page-4-0"></span>[1] List of Basic Software Modules

<span id="page-4-3"></span>[4] Standardization Template

<span id="page-4-4"></span>[5] Generic Structure Template

AUTOSAR\_CP\_TR\_BSWModuleList

<span id="page-4-1"></span>[2] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

<span id="page-4-2"></span>[3] Specification of ECU Configuration Parameters (XML) AUTOSAR\_CP\_MOD\_ECUConfigurationParameters

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

5 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

This document describes various predefined names used in AUTOSAR models and documents. The main purpose of this document is to serve as an entry point to find

Note that the definitions in this document are also available as AUTOSAR XML model. In this model, the predefined names are represented as [Keyword](#page-17-0)s according to [\[4\]](#page-4-3).

**shortName:** a unique name for the abbreviation, taken from [shortName](#page-18-0) of [Keyword](#page-17-0)

**abbrName:** This is the reserved name itself according to [\[4\]](#page-4-3). Note that the name

**longName:** This is the [longName](#page-18-1) for the reserved name (see [\[5\]](#page-4-4) for details about

**Classification, Description** : This is the list of keyword classifications as refer-

6 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

enced e.g. by [TPS\_STDT\_00042] respectively [TPS\_GST\_00017]. In addition to this, [desc](#page-17-1) of the keyword is shown as well in order to understand the purpose

might be rendered with line breaks in order to fit into the table cell. The reserved name in this column never has a white space, so the line breaks shall be ignored.

names which are predefined in AUTOSAR beyond the following documents:

<span id="page-5-0"></span>**1 Introduction**

[longName](#page-18-1)).

of the reserved name.

• [\[1\]](#page-4-0) Basic software module list

• [\[3\]](#page-4-2) Ecu configuration parameters

They are represented as tables with the following colums:

• [\[2\]](#page-4-1) Application interfaces

<span id="page-6-0"></span>**2 [VirtualModules] Virtual Modules**

AISpecification AISpecification XML Specification of

fined by AUTOSAR (see [TPS\_GST\_00017] in [\[5\]](#page-4-4) ).

plementation of a specification provided by AUTOSAR.

word classifications:

c*()*

**[TR\_PDN\_00001] Definition of Virtual Modules** dThis keyword set contains two key-

• **ModuleDesignator**: The [abbrName](#page-18-2) represents a valid module designator de-

• **AUTOSAR-Document**: The [shortName](#page-18-0) represents a module name for the im-

Application Interfaces

*shortName abbrName longName Classification, Description*

EcuC EcuC Ecu Configuration ModuleDesignator

GeneralBlueprints GenBlpr General Blueprints ModuleDesignator

GeneralDefinitions GenDef General Definitions ModuleDesignator

V2X V2X Vehicle-2-X ModuleDesignator

**Table 2.1: Virtual Modules**

7 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR FO R23-11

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

<span id="page-7-0"></span>**3 [InformationCategories] AUTOSAR Information**

document provided by AUTOSAR (see [TPS\_STDT\_00050] in [\[4\]](#page-4-3) ).

**[TR\_PDN\_00002] Definition of AUTOSAR Information Categories** dThis keyword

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

MMOD MetaModel MetaModel DocumentCategory, TraceCategory

MOD MOD Model DocumentCategory, TraceCategory

5

8 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

**Categories**

the conventions.

[\[4\]](#page-4-3) ).

c*()*

set contains the following keyword classifications:

ASWS ASWS Abstract SWS Software

AUTOSAR FO R23-11

DocumentCategory, TraceCategory General Specification of AUTOSAR

Specification of requirements for

Test specification and scripts for the execution of acceptance tests

Concept describing planned changes for the next minor or major release

Configuration settings for the execution

Test specification and scripts for the execution of conformance tests

Explanatory material discussiong contents already shown in other

Modeled contents (a model or generated from a model) on meta level

Modeled contents (a model or generated from a model) on meta level

Basic Software Modules

acceptance tests

of conformance Tests

documents

2 (Meta-Model)

1 (Model)

data exchange points

for software specifications

Source code artifacts

constraints etc.

by AUTOSAR

4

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

ZSUPP ZSUPP Supplemental material InternalDocumentCategory

**Table 3.1: AUTOSAR Information Categories**

9 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

TMPL TMPL Template InternalDocumentCategory

SRS SRS Software Requirement

ZGEN ZGEN Generated intermediate

*shortName abbrName longName Classification, Description* PD PD Process Description DocumentCategory, TraceCategory

AUTOSAR FO R23-11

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

Supplementary material used internally for the creation of the standard

if it is not an own artifact.

merged with ZSUPP.

InternalDocumentCategory

creation of the standard

<span id="page-9-0"></span>**4 [DocumentAbbreviations] AUTOSAR Document**

**[TR\_PDN\_00003] Document Abbreviations for Trace Prefixes** dThis keyword set

Note that there are cases where one document uses more than one abbreviation (e.g. [SWMC, SWNR], [MCM, MCG, MCA]). There are also cases where one abbreviation

*shortName abbrName longName Classification, Description* ARTI ARTI AUTOSAR Run-Time Interface DocumentAbbreviation

and Comfort"

Pattern Catalogue

Multimedia and Telematics"

"Occupant and pedestrian

ALEH Application Level Error Handling DocumentAbbreviation

5

10 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

AIChassis AICS Application Interfaces "Chassis" DocumentAbbreviation

AIDPC Application Interface Design

AIDSM Intrusion Detection System Manager

AIHMI Application Interfaces "HMI

Safety"

AISE XML Examples of Application Interfaces

Guide

"Powertrain"

AIOPS Application Interfaces

AIPowertrain AIPT Application Interfaces

AIUserGuide AIUG Application Interfaces User

• **DocumentAbbreviation**: The [abbrName](#page-18-2) represents a valid document abbrevia-

**Abbreviations for Trace Prefixes**

tion in tracing tags (see [TPS\_STDT\_00042] in [\[5\]](#page-4-4) ).

is used across multiple documents (e.g. [BSW]).c*()*

AIBodyAndComfort AIBC Application Interfaces "Body

contains the keyword classifications:

AIDesignPattern Catalogue

IntrusionDetection SystemManager

AIHMIMultimediaAnd

Telematics

AIOccupantAnd PedestrianSafety

AISpecification Examples

ApplicationLevelError

Handling

AUTOSAR FO R23-11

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

This document explains the Application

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

Level Error Handling.

platform

Telematics".

4

ANM Adaptive Network Management DocumentAbbreviation

APD Adaptive Platform Demonstrator DocumentAbbreviation

ArModC Autosar Model Constraints DocumentAbbreviation

ASR ARXML Serialization Rules DocumentAbbreviation

*shortName abbrName longName Classification, Description*

APDT Adaptive Platform Demonstrator Testdata

Models

Features

Description Template

BSW BSW Basic Software DocumentAbbreviation

BSWModuleList BSWML Basic Software Module List DocumentAbbreviation

BSWUML BSWUML Basic Software UML model DocumentAbbreviation

BWCStatement BWC BWC Statement DocumentAbbreviation

CDDG CDD Design And Integration Guideline

CommunicationCan COMCAN Communication on Can DocumentAbbreviation

5

11 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

BSWUMG BSW UML Model Modeling Guide

BSWMDT Basic Software Module

ATBM ATBM Interaction with Behavioral

BSWAndRTEFeatures BRF AUTOSAR BSW and RTE

AdaptiveNetwork Management

AdaptivePlatform Demonstrator

AdaptivePlatform DemonstratorTestdata

AutosarModel Constraints

Rules

ARXMLSerialization

BSWModuleDescription

Template

BSWUMLModel ModelingGuide

CDDDesignAnd IntegrationGuideline AUTOSAR FO R23-11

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

This abbreviation represents the BSW UML model. This means that this abbreviation is used throughout all elements maintained in the BSW UML

This document describes the backward

This guideline describes the Design and

Relevant for communication on CAN.

This abbreviation represents the superset of all BSW software

This document specifies how to describe a Basic Software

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

COMMGMT Communication Management DocumentAbbreviation

DEXT Diagnostic Extract Template DocumentAbbreviation

*shortName abbrName longName Classification, Description* CommunicationFlexray COMFR Communication on Flexray DocumentAbbreviation

CommunicationLin COMLIN Communication on Lin DocumentAbbreviation

CommunicationViaBus COMVB Communication via a bus DocumentAbbreviation

Diagnostic DIAG Requirements on Diagnostic DocumentAbbreviation

AdaptiveDiagnostics DM Adaptive Diagnostics DocumentAbbreviation

EcuModeManagement ECUMGMT ECU Mode Management DocumentAbbreviation

ErrorDescription ED Error Description DocumentAbbreviation

ExecutionManagement EM Execution Management DocumentAbbreviation

ErrataSheet ERSH Errata Sheet DocumentAbbreviation

FrancaIntegration FCAINT Franca Integration DocumentAbbreviation

Acceptance Tests

12 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

5

Template

Configuration

ECUCP ECU Configuration Parameters DocumentAbbreviation

ECUConfiguration ECUC Specification of ECU

ECUResourceTemplate ECUR Specification of ECU Resource

Features Feature Feature Specification

Communication Management

DiagnosticExtract Template

ECUConfiguration Parameters

AUTOSAR FO R23-11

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

Feature Specification of the acceptance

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

tests.

Integration.

DocumentAbbreviation

DocumentAbbreviation

Running Timer.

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

4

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

13 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

FeatureModelExchange

GenericStructure Template

InteroperabilityOf AutosarTools

InteroperabilityOf AutosarTools Supplement

InterruptHandling Explanation

LayeredSoftware Architecture

AIMeasurement CalibrationDiagnostics

Format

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

14 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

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

AUTOSAR FO R23-11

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

15 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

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

AUTOSAR FO R23-11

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

**Table 4.1: AUTOSAR Document Abbreviations for Trace Prefixes**

16 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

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

AUTOSAR FO R23-11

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

<span id="page-16-0"></span>**A Mentioned Class Tables**

*Base ARObject*, *[MultilanguageReferrable](#page-18-3)*, *[Referrable](#page-18-4)*

*Class Identifiable* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*,

<span id="page-16-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer

*CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEvent Group, CouplingPort, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, Dlt Argument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *Execution Time*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FM FeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *Heap Usage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722Tp AcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, ImpositionTime, InternalTriggeringPoint, [Keyword,](#page-17-0) LifeCycleState, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEvent ContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess,

directly in the scope of describing specific meta-model semantics.

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

5

17 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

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

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.1: Identifiable**

5

18 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

<span id="page-17-0"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-16-1)*, *[MultilanguageReferrable](#page-18-3)*, *[Referrable](#page-18-4)*

*Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-17-1"></span>desc MultiLanguageOverview Paragraph

*Class* **Keyword**

*Aggregated by* KeywordSet.keyword

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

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

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *[MultilanguageReferrable](#page-18-3)*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.4: Referrable**

19 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-16-1)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Class* **Keyword**

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-18-4)*

<span id="page-18-1"></span>longName MultilanguageLong Name

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

<span id="page-19-0"></span>**B Change history of AUTOSAR traceable items**

**lease R23-11**

none

none

none

<span id="page-19-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-19-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-19-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-19-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

20 of 20 Document ID 600: AUTOSAR\_FO\_TR\_PredefinedNames