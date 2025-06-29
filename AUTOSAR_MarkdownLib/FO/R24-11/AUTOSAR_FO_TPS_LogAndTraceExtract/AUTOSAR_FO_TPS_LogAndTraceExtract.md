• Adapted definition of Strings as

change history

• editorial changes

• Initial Release

Flags

1 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

• Improved descriptions of examples

• Added imposition times to constraints

• Added modeling support for Privacy

• Changed existing statements into formal constraints; for details please see the

networkRepresentation of a DltArgument

<span id="page-0-0"></span>**Document Title** Log And Trace Extract Template

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1024

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Dlt Ecu](#page-8-0) 9

[3 Dlt Message](#page-11-0) 12

[A Examples](#page-20-0) 21

[A.1 Position in Source Code](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.2 Predefined Text](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.3 Example of DLT Arguments for Temperature Measurement](#page-20-3) . . . . . . . . 21 [A.3.1 Measurement without Unit](#page-20-4) . . . . . . . . . . . . . . . . . . . . 21 [A.3.2 Measurement with Reference to a Unit](#page-21-0) . . . . . . . . . . . . . 22

[A.3.3 Measurement that describes the Temperature Distribution in](#page-22-0)

[A.4 Example of a DLT Argument that represents a String](#page-23-0) . . . . . . . . . . . 24 [A.5 Example of a DLT Argument that represents an Enumeration](#page-24-0) . . . . . . 25

[B Imposition Times of Constraints](#page-26-0) 27

[C History of Constraints and Specification Items](#page-27-0) 28

[to AUTOSAR Release R21-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [C.1.1 Added Specification Items in R21-11](#page-27-2) . . . . . . . . . . . . . . . 28 [C.1.2 Changed Specification Items in R21-11](#page-27-3) . . . . . . . . . . . . . 28 [C.1.3 Deleted Specification Items in R21-11](#page-27-4) . . . . . . . . . . . . . . 28 [C.1.4 Added Constraints in R21-11](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [C.1.5 Changed Constraints in R21-11](#page-28-1) . . . . . . . . . . . . . . . . . 29 [C.1.6 Deleted Constraints in R21-11](#page-28-2) . . . . . . . . . . . . . . . . . . 29

[to AUTOSAR Release R22-11](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . 29 [C.2.1 Added Specification Items in R22-11](#page-28-4) . . . . . . . . . . . . . . . 29 [C.2.2 Changed Specification Items in R22-11](#page-28-5) . . . . . . . . . . . . . 29 [C.2.3 Deleted Specification Items in R22-11](#page-29-0) . . . . . . . . . . . . . . 30 [C.2.4 Added Constraints in R22-11](#page-29-1) . . . . . . . . . . . . . . . . . . . 30 [C.2.5 Changed Constraints in R22-11](#page-29-2) . . . . . . . . . . . . . . . . . 30 [C.2.6 Deleted Constraints in R22-11](#page-29-3) . . . . . . . . . . . . . . . . . . 30

[to AUTOSAR Release R23-11](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . 30 [C.3.1 Added Specification Items in R23-11](#page-29-5) . . . . . . . . . . . . . . . 30 [C.3.2 Changed Specification Items in R23-11](#page-29-6) . . . . . . . . . . . . . 30 [C.3.3 Deleted Specification Items in R23-11](#page-30-0) . . . . . . . . . . . . . . 31 [C.3.4 Added Constraints in R23-11](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [C.3.5 Changed Constraints in R23-11](#page-30-2) . . . . . . . . . . . . . . . . . 31

[C.1 Constraint and Specification Item History of this document according](#page-27-1)

[C.2 Constraint and Specification Item History of this document according](#page-28-3)

[C.3 Constraint and Specification Item History of this document according](#page-29-4)

3 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[a Room](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[1.1 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[C.3.6 Deleted Constraints in R23-11](#page-30-3) . . . . . . . . . . . . . . . . . . 31

[to AUTOSAR Release R24-11](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . 31 [C.4.1 Added Specification Items in R24-11](#page-30-5) . . . . . . . . . . . . . . . 31 [C.4.2 Changed Specification Items in R24-11](#page-30-6) . . . . . . . . . . . . . 31 [C.4.3 Deleted Specification Items in R24-11](#page-31-0) . . . . . . . . . . . . . . 32 [C.4.4 Added Constraints in R24-11](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [C.4.5 Changed Constraints in R24-11](#page-31-2) . . . . . . . . . . . . . . . . . 32 [C.4.6 Deleted Constraints in R24-11](#page-31-3) . . . . . . . . . . . . . . . . . . 32

[C.4 Constraint and Specification Item History of this document according](#page-30-4)

[D Mentioned Class Tables](#page-32-0) 33

4 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**References**

<span id="page-4-1"></span>[2] System Template

<span id="page-4-2"></span>[3] Specification of Manifest

<span id="page-4-3"></span>[4] Software Component Template

<span id="page-4-4"></span>[5] Generic Structure Template

<span id="page-4-0"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

5 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_SystemTemplate

The Log and Trace functionality (DLT) in AUTOSAR allows Classic Platform SW-Cs/Modules, Adaptive Platform Applications/Functional Clusters to forward log and trace information onto external Dlt Log Viewers if supported on the underlying plat-

The format of the DLT messages is described in more detail in the Log and Trace

Please note that the configuration of the source of log and trace messages (application

The ARXML format of [DltMessage](#page-12-0)s is described in [Chapter](#page-11-0) [3.](#page-11-0) This format can be used in Classic Platform System Template [\[2\]](#page-4-1) descriptions and Adaptive Platform Manifest [\[3\]](#page-4-2) descriptions to define log and trace messages sent out by Classic Platform

The description of the [DltMessage](#page-12-0) is particularly important to support the Non-Verbose Mode of the Log And Trace Protocol. To reduce the amount of traffic on the bus, no meta data about the interpretation of the [DltMessage](#page-12-0) is transmitted on the communications bus in the Non-Verbose Mode. Instead, the ARXML file that describes the [DltMessage](#page-12-0) holds the information about the interpretation of the [DltMessage](#page-12-0).

The following figure shows the placement of the Log and Trace Extract in the AUTOSAR

6 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

or module that produces the logging information) is described in [Chapter](#page-8-0) [2.](#page-8-0)

SW-Cs/Modules or Adaptive Platform Applications/Functional Clusters.

<span id="page-5-0"></span>**1 Introduction**

Protocol Specification [\[1\]](#page-4-0).

form.

Methodology.

**Figure 1.1: Methodological placement of Log and Trace Extract**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-36-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-36-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

7 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

<span id="page-6-0"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

tool.

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-32-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

8 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

against misconfiguration.

the following meaning:

field.

ventions of the standard.

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

Identifiable

ARElement

UploadableDesignElement DltContext + contextDescription: String [0..1] + contextId: String [0..1]

DltApplication + applicationDescription: String [0..1] + applicationId: String [0..1]

> «atpVariation,atpSplitable» +context 0..\*

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=application.shortName, application.variation

that is used in the log and trace message in more detail.

This chapter describes the [DltEcu](#page-8-1) that represents the Classic Platform "ECU" or Adaptive Platform "Machine" on which [DltApplication](#page-8-2)s are deployed that are generating [DltMessage](#page-12-0)s. The [DltApplication](#page-8-2) and [DltContext](#page-9-0) are used to identify

> +application 0..\*

«atpVariation,atpSplitable»

**Figure 2.1: Modeling of DltEcu**

*Note* This element represents an Ecu or Machine that produces logging and tracing information.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-36-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-8-3"></span>application [DltApplication](#page-8-2) \* aggr Application on DltEcu that provides log or trace data.

<span id="page-8-4"></span>ecuId String 0..1 attr This attribute defines the name of the ECU for use within

<span id="page-8-2"></span>**Table 2.1: DltEcu**

applicationId String 0..1 attr This attribute identifies the SW-C/BSW module in the log

5

9 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Note* This meta-class represents the application from which the log and trace message originates.

**Tags:**

<span id="page-8-6"></span><span id="page-8-5"></span>String 0..1 attr This attribute can be used to describe the applicationId

and trace message.

Point.shortLabel

the Dlt protocol.

<span id="page-8-0"></span>**2 Dlt Ecu**

*Class* **DltEcu**

*Aggregated by* ARPackage.element

*Class* **DltApplication**

*Aggregated by* [DltEcu](#page-8-1)[.application](#page-8-3)

application Description

the source of the log and trace message.

UploadableDesignElement DltEcu + ecuId: String [0..1]

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Base ARObject*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *[Referrable](#page-36-1)*

*Attribute Type Mult. Kind Note*

<span id="page-8-1"></span>**Tags:** atp.recommendedPackage=DltEcus

ARElement

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=context.dltContext, context.variation

used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.dltMessage, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

produced by an application to distinguish functionality.

4

**Table 2.2: DltApplication**

*Note* This meta-class represents the Context that groups Log and Trace Messages that are generated by an

<span id="page-9-2"></span>contextId String 0..1 attr This attribute is used to group log and trace messages

<span id="page-9-4"></span>dltMessage [DltMessage](#page-12-0) \* ref Group of Log and Trace Messages assigned to the Dlt

**Table 2.3: DltContext**

dFor each [DltEcu](#page-8-1), the attribute [ecuId](#page-8-4) shall exist when the Log And Trace Extract is

dEach [DltApplication](#page-8-2) shall reference at least one [DltContext](#page-9-0) in the role [con-](#page-9-1)

dFor each [DltApplication](#page-8-2), the attribute [applicationId](#page-8-5) shall exist when the Log

10 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-36-1)*, *UploadableDesignElement*, *UploadablePackageElement*

**Tags:**

Point.shortLabel

<span id="page-9-3"></span>String 0..1 attr This attribute can be used to describe the contextId that is

Context

**Tags:**

<span id="page-9-1"></span>context [DltContext](#page-9-0) \* ref Definition of ContextIds for the Application.

*Class* **DltApplication**

*Class* **DltContext**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

<span id="page-9-5"></span>**[constr\_5294] Existence of [DltEcu](#page-8-1).[ecuId](#page-8-4)**

<span id="page-9-6"></span>**[constr\_5295] Existence of [DltApplication](#page-8-2).[context](#page-9-1)**

<span id="page-9-7"></span>**[constr\_5296] Existence of [DltApplication](#page-8-2).[applicationId](#page-8-5)**

[text](#page-9-1) when the Log And Trace Extract is created.c

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

And Trace Extract is created.c

**Tags:** atp.recommendedPackage=DltContexts

<span id="page-9-0"></span>application.

*Aggregated by* ARPackage.element

context Description

created.c

<span id="page-10-0"></span>**[constr\_5297] Existence of [DltApplication](#page-8-2).[applicationDescription](#page-8-6)**

dFor each [DltApplication](#page-8-2), the attribute [applicationDescription](#page-8-6) shall exist

dFor each [DltContext](#page-9-0), the attribute [contextId](#page-9-2) shall exist when the Log And Trace

dFor each [DltContext](#page-9-0), the attribute [contextDescription](#page-9-3) shall exist when the

dEach [DltContext](#page-9-0) shall reference at least one [DltMessage](#page-12-0) in the role [dltMessage](#page-9-4)

11 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

Log And Trace Extract is created.c

when the Log And Trace Extract is created.c

Extract is created.c

when the Log And Trace Extract is created.c

<span id="page-10-1"></span>**[constr\_5298] Existence of [DltContext](#page-9-0).[contextId](#page-9-2)**

<span id="page-10-3"></span>**[constr\_5300] Existence of [DltContext](#page-9-0).[dltMessage](#page-9-4)**

<span id="page-10-2"></span>**[constr\_5299] Existence of [DltContext](#page-9-0).[contextDescription](#page-9-3)**

This chapter describes the modeling of [DltMessage](#page-12-0)s. Please note that some information of the Dlt message format that is described in [\[1\]](#page-4-0) like the Message Info and the Number of Arguments can be derived from the [DltMessage](#page-12-0) itself. Other parts in the Dlt message format represent the source of the log or trace messages (e.g. [ecuId](#page-8-4), [applicationId](#page-8-5), [contextId](#page-9-2)) and this information can be derived from the [DltEcu](#page-8-1), the [DltApplication](#page-8-2) that is aggregated by the [DltEcu](#page-8-1) and the [DltContext](#page-9-0) that is

<span id="page-11-0"></span>**3 Dlt Message**

referenced by the [DltApplication](#page-8-2).

ARElement

«atpVariation,atpSplitable»

+application 0..\*

+privacyLevel 0..1

PrivacyLevel + privacyLevel: PositiveInteger [0..1]

> ARElement AtpBlueprint AtpBlueprintable DataConstr

+dataConstr 0..1

> +compuMethod 0..1

UploadableDesignElement DltEcu + ecuId: String [0..1]

AUTOSAR FO R24-11

Identifiable

ARElement

UploadableDesignElement LogAndTraceMessageCollectionSet

«atpVariation,atpSplitable» +dltMessage 0..\*

DltMessage

Identifiable

ARElement

UploadableDesignElement DltContext + contextDescription: String [0..1] + contextId: String [0..1]

DltApplication + applicationDescription: String [0..1] + applicationId: String [0..1]

> «atpVariation,atpSplitable» +context 0..\*

> > DltArgument + length: PositiveInteger [0..1] + optional: Boolean [0..1] + predefinedText: Boolean [0..1] + variableLength: Boolean [0..1]

+dltArgument 0..\*

«atpVariation» SwDataDefProps + displayFormat: DisplayFormatString [0..1]

+networkRepresentation 0..1

ARElement

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+unit 0..1

ARElement AtpBlueprint AtpBlueprintable CompuMethod

+compuMethod 0..1

**Figure 3.1: Modeling of DltMessages**

12 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

+unit 0..1

Identifiable

{ordered}

AtpBlueprint AtpBlueprintable BaseType SwBaseType

+baseType 0..1

+ messageId: PositiveInteger [0..1] + messageLineNumber: PositiveInteger [0..1] + messageSourceFile: String [0..1] + messageTypeInfo: String [0..1]

«atpVariation,atpSplitable» +dltMessage 0..\*

+dltArgumentEntry 0..\*

*Class* **LogAndTraceMessageCollectionSet**

*Note* Collection of DltMessages

*Aggregated by* ARPackage.element

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-12-6"></span>messageLine Number

<span id="page-12-5"></span>File

<span id="page-12-4"></span>Info

messageSource

messageType

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Aggregated by* [LogAndTraceMessageCollectionSet.](#page-12-1)[dltMessage](#page-12-2) *Attribute Type Mult. Kind Note*

sage is represented by one [DltMessage](#page-12-0) element.c

*Imposition time:* [IT\\_LogTrace](#page-26-1)

Extract is created.c

ing information:

<span id="page-12-11"></span>**[constr\_5301] Existence of [DltMessage](#page-12-0).[messageId](#page-12-3)**

*Base ARObject*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *[Referrable](#page-36-1)*

*Note* This element defines a DltMessage.

**Tags:** atp.recommendedPackage=LogAndTraceMessageCollectionSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-36-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-12-2"></span>dltMessage [DltMessage](#page-12-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-12-0"></span>**Table 3.1: LogAndTraceMessageCollectionSet**

messageId PositiveInteger 0..1 attr This attribute defines the unique Id for the DltMessage.

privacyLevel [PrivacyLevel](#page-19-0) 0..1 aggr The Privacy Level helps to identify the Log and Trace

**Table 3.2: DltMessage**

<span id="page-12-10"></span>**[TPS\_DLTXT\_00001] Log or trace message representation** dOne log or trace mes-

dFor each [DltMessage](#page-12-0), the attribute [messageId](#page-12-3) shall exist when the Log And Trace

<span id="page-12-7"></span>**[TPS\_DLTXT\_00002] DLT message** dThe [DltMessage](#page-12-0) is described with the follow-

13 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

• Message Type (MSTP) - shall be derived from [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4)

<span id="page-12-9"></span>String 0..1 attr This attribute describes the message Type

<span id="page-12-1"></span>Set.

**Tags:**

<span id="page-12-8"></span>[DltArgument](#page-13-0) \* aggr Ordered collection of DltArguments in the DltMessage.

<span id="page-12-3"></span>PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.shortName, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

which this log message was called.

content towards the degree of privacy to it.

• Message Info (MSIN) - shall be derived from [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4)

• Source file - shall be derived from [DltMessage](#page-12-0).[messageSourceFile](#page-12-5)

c

to be reused in multiple locations.

*Package* M2::AUTOSARTemplates::LogAndTraceExtract *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *[Referrable](#page-36-1) Aggregated by* [DltArgument](#page-13-0)[.dltArgumentEntry,](#page-13-1) [DltMessage](#page-12-0)[.dltArgument](#page-12-8) *Attribute Type Mult. Kind Note*

*Class* **DltArgument**

<span id="page-13-1"></span>dltArgument Entry

network Representation

[DltMessage](#page-12-0).c

c

• predefined text (static)

• assembled data

• Line Number - shall be derived from [DltMessage](#page-12-0).[messageLineNumber](#page-12-6)

Please note that the source file and the line number described in [\[TPS\\_DLTXT\\_00002\]](#page-12-7) are not applicable to standardized [DltMessage](#page-12-0)s or to [DltMessage](#page-12-0)s that are meant

<span id="page-13-5"></span>length PositiveInteger 0..1 attr Describes the DltArgument length in case of Arrays and

<span id="page-13-4"></span>optional Boolean 0..1 attr This attribute defines whether the argument is optional or

**Table 3.3: DltArgument**

<span id="page-13-7"></span>**[TPS\_DLTXT\_00003] User data of the log or trace message** dThe user data of the log or trace message shall be represented by [DltArgument](#page-13-0)s that are ordered in the

Please note that the Log and Trace Protocol Specification [\[1\]](#page-4-0) is using the terms "Static-

14 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Data" for predefined text and "Non-Static-Data" for assembled data.

<span id="page-13-8"></span>**[TPS\_DLTXT\_00004] [DltArgument](#page-13-0) kinds** dEach [DltArgument](#page-13-0) can be either:

<span id="page-13-2"></span>predefinedText Boolean 0..1 attr This attribute defines whether the DltArgument is a

<span id="page-13-6"></span>variableLength Boolean 0..1 attr This attribute defines whether the length of the Dlt

<span id="page-13-0"></span>[DltArgument](#page-13-0) \* aggr This aggregation is used to describe subElements of a Dlt

<span id="page-13-3"></span>[SwDataDefProps](#page-37-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

Argument that defines a Structure.

Strings in number of BaseTypes.

payload of a DLT message.

predefinedText (Static Data).

not. If set to true, the argument can be omitted from the

Argument is variable (determined at runtime) or not.

<span id="page-14-1"></span>**[TPS\_DLTXT\_00005] predefined text [DltArgument](#page-13-0)** dIf a [DltArgument](#page-13-0) is a predefined text, then the [DltArgument](#page-13-0) shall only contain a [shortName](#page-36-2), a [desc](#page-35-0) and the [predefinedText](#page-13-2). The text shall be placed into the [desc](#page-35-0) field. The [predefined-](#page-13-2)

<span id="page-14-2"></span>**[TPS\_DLTXT\_00006] assembled data [DltArgument](#page-13-0)** dIf a [DltArgument](#page-13-0) represents assembled data then [DltArgument](#page-13-0).[networkRepresentation](#page-13-3).[unit](#page-38-0) and the [Dl-](#page-13-0)

Please note that only the assembled data of the [DltMessage](#page-12-0) is send to external Dlt

<span id="page-14-5"></span>**[TPS\_DLTXT\_00014] Semantics of [DltArgument](#page-13-0).[optional](#page-13-4)** dThe [optional](#page-13-4) attribute defines whether the [DltArgument](#page-13-0) is optional (true) or mandatory (false) in the

dThe [optional](#page-13-4) attribute shall not be set in a [DltArgument](#page-13-0) that represents an array

The meaning of the term "array dimension" in [\[constr\\_5302\]](#page-14-0) refers to [\[constr\\_5364\]](#page-16-0).

<span id="page-14-3"></span>**[TPS\_DLTXT\_00009] Semantics of [DltArgument](#page-13-0).[length](#page-13-5)** dThe [length](#page-13-5) attribute defines the length of the [DltArgument](#page-13-0) of an Array or a String. If the [DltArgument](#page-13-0)[.](#page-13-6) [variableLength](#page-13-6) is set to true this attribute defines the maximum length of the [Dl-](#page-13-0)

Please note that for primitive types like Boolean, Signed Integer, Unsigned Integer, and

dThe [baseTypeSize](#page-32-2) in the [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0) is re-

<span id="page-14-4"></span>**[TPS\_DLTXT\_00010] Semantics of [DltArgument](#page-13-0).[length](#page-13-5) in case of a String** dIf the [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0) is a String which is described with a [SwBaseType](#page-36-3) defined according to [\[TPS\\_DLTXT\\_00007\]](#page-18-0) then the [length](#page-13-5) attribute specifies the number of UTF-8/UTF-16 code points in the String. Please note the size

15 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Float the length of the [DltArgument](#page-13-0) shall be derived from the [baseTypeSize](#page-32-2).

<span id="page-14-6"></span>**[constr\_5303] Restriction of [baseTypeSize](#page-32-2) of a [DltArgument](#page-13-0)**

in bytes depends on the encoding in the corresponding [SwBaseType](#page-36-3).c

[tArgument](#page-13-0).[networkRepresentation](#page-13-3).[baseType](#page-37-1) shall be defined.c

Log Viewers. The "predefined text" is available only in the ARXML File.

<span id="page-14-0"></span>**[constr\_5302] Restriction in usage of [DltArgument](#page-13-0).[optional](#page-13-4) attribute**

[Text](#page-13-2) attribute of the [DltArgument](#page-13-0) shall be set to true.c

Dlt payload.c

dimension.c

[tArgument](#page-13-0).c

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

stricted to 8, 16, 32, and 64 Bits.c

<span id="page-15-0"></span>**[TPS\_DLTXT\_00011] Description of [DltArgument](#page-13-0) with one-dimensional Array type** dA [DltArgument](#page-13-0) that has a one-dimensional Array type is described by a [Dl](#page-13-0)[tArgument](#page-13-0) that has the [length](#page-13-5) attribute set to a value. The data type of the array is

Please note that a [DltArgument](#page-13-0) of type String is described as an Array of characters.

<span id="page-15-1"></span>**[TPS\_DLTXT\_00012] Description of [DltArgument](#page-13-0) with n-dimensional Array type** dA [DltArgument](#page-13-0) that has a n-dimensional Array type is described by a [DltArgu](#page-13-0)[ment](#page-13-0) that aggregates further [DltArgument](#page-13-0)s in the role [dltArgumentEntry](#page-13-1) and all the aggregated [DltArgument](#page-13-0)s have the [length](#page-13-5) attribute set to a value. Each [dltArgumentEntry](#page-13-1) defines one dimension in the Array that is represented by the

The [length](#page-13-5) attribute of the aggregating [DltArgument](#page-13-0) defines the number of dimen-

The [length](#page-13-5) attribute in the [dltArgumentEntry](#page-13-1) defines the number of entries in the

The data type of the Array is described by the [SwBaseType](#page-36-3) in the [networkRepre-](#page-13-3)

dThe [dltArgumentEntry](#page-13-1) that is aggregated by a [DltArgument](#page-13-0) that has the [length](#page-13-5) attribute set to a value (represents an Array) shall not define a [SwBaseType](#page-36-3) in the [networkRepresentation](#page-13-3) since the data type of the Array is described by the [SwBaseType](#page-36-3) in the [networkRepresentation](#page-13-3) of the aggregating [DltArgument](#page-13-0).c

<span id="page-15-2"></span>**[TPS\_DLTXT\_00013] Description of [DltArgument](#page-13-0) with Structure type** dA [DltAr](#page-13-0)[gument](#page-13-0) that has a Structure type is described by a [DltArgument](#page-13-0) that aggregates further [DltArgument](#page-13-0)s in the role [dltArgumentEntry](#page-13-1) and that does not have the

The following table summarizes the modeling of the different Payload data types:

16 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

described by the [SwBaseType](#page-36-3) in the [networkRepresentation](#page-13-3).c

aggregating [DltArgument](#page-13-0).

[sentation](#page-13-3) of the aggregating [DltArgument](#page-13-0).c

<span id="page-15-3"></span>**[constr\_5304] Datatype of an Array**

*Imposition time:* [IT\\_LogTrace](#page-26-1)

[length](#page-13-5) attribute set to a value.c

sions.

dimension.

**DltArgument**

<span id="page-16-1"></span>**[constr\_5363] Allowed usage of attributes for description of payload data types**

**Type length dltArgumentEntry SwBaseType of top level**

**Predefined Text** NA NA NA **primitive Type** NA NA D **String** D NA D **1-dimensional Array** D NA D **n-dimensional Array** D D D **Struct** NA D NA

The following table summarizes the usage of [dltArgumentEntry](#page-13-1):

**Struct member** NA D D **Array dimension** D D NA

The following settings apply in [\[constr\\_5363\]](#page-16-1) and [\[constr\\_5364\]](#page-16-0):

**NA** Attribute is **not applicable** for usage in the scope of this element.

**D** Attribute can be **defined** in the scope of this element.

<span id="page-16-0"></span>**[constr\_5364] Allowed usage of attributes in case of a [dltArgumentEntry](#page-13-1)**

**DltArgumentEntry type length dltArgumentEntry SwBaseType of DltArgumentEntry**

17 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

d

c

d

c

<span id="page-17-0"></span>**[constr\_5098] Allowed [SwDataDefProps](#page-37-0) attributes for [DltArgument](#page-13-0).[net-](#page-13-3)**

Please note that the set of attributes of [SwDataDefProps](#page-37-0) listed in [\[constr\\_5098\]](#page-17-0) rep-

Please note that the [DltMessage](#page-12-0) is not necessary transmitted over the network, even if the [DltArgument](#page-13-0) defines a [networkRepresentation](#page-13-3). The logging information

The [dataConstr](#page-37-4) attribute can be used to describe value ranges of the [DltArgu](#page-13-0)[ment](#page-13-0). More details about Data Constraints can be found in the Software Component Template [\[4\]](#page-4-3). Please note that the Data Constraints are irrelevant for the Dlt Protocol.

The [displayFormat](#page-37-5) attribute defines a format specifier for the display of values in tools. More details about the potential value settings can be found in the Generic

dThe [CompuMethod](#page-33-0) that is used in the [networkRepresentation](#page-13-3) of a [DltArgu-](#page-13-0)

18 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

may be provided onto the communication bus, the console, or to the file system.

<span id="page-17-1"></span>**[constr\_5305] [CompuMethod](#page-33-0) in [DltArgument](#page-13-0).[networkRepresentation](#page-13-3)**

resents the subset that is visible in the *AUTOSAR foundation*.

**NA** Attribute is **not applicable** for usage in the scope of this element.

**D** Attribute can be **defined** in the scope of this element.

The following settings apply in [\[constr\\_5098\]](#page-17-0):

Structure Template [\[5\]](#page-4-4).

*Imposition time:* [IT\\_LogTrace](#page-26-1)

[ment](#page-13-0) is limited to [category](#page-35-1) TEXTTABLE.c

**[workRepresentation](#page-13-3)**

d

c

*Imposition time:* [IT\\_LogTrace](#page-26-1)

**Attributes of [SwDataDefProps](#page-37-0) [networkRepresentation](#page-13-3)**

**[annotation](#page-37-2)** N/A **[baseType](#page-37-1)** D **[compuMethod](#page-37-3)** D **[dataConstr](#page-37-4)** D **[displayFormat](#page-37-5)** D **[displayPresentation](#page-37-6)** N/A **[invalidValue](#page-37-7)** N/A **[swComparisonVariable](#page-37-8)** N/A **[swHostVariable](#page-37-9)** N/A **[swTextProps](#page-37-10)** D **[unit](#page-38-0)** D

With the TEXTTABLE [CompuMethod](#page-33-0) it is possible to define an enumeration as [net](#page-13-3)[workRepresentation](#page-13-3) of a [DltArgument](#page-13-0). More details can be found in the Soft-

<span id="page-18-0"></span>**[TPS\_DLTXT\_00007] Description of a String as [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0)** dIf the [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0) is a String this

defines the encoding of a UTF-8/UTF-16 code point

• [swTextProps](#page-37-10) that references a [SwBaseType](#page-36-3) in the role [baseType](#page-38-1) that in turn

• [baseType](#page-37-1) that defines the underlying storage of a UTF-8/UTF-16 code point

<span id="page-18-1"></span>**[TPS\_DLTXT\_00008] Standardized values of [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4)** dThe following values of attributes [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4) are standardized

19 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

ware Component Template [\[4\]](#page-4-3).

can be described with:

c

by AUTOSAR:

• DLT\_LOG\_OFF

• DLT\_LOG\_FATAL

• DLT\_LOG\_ERROR

• DLT\_LOG\_WARN

• DLT\_LOG\_INFO

• DLT\_LOG\_DEBUG

• DLT\_LOG\_VERBOSE

• DLT\_TRACE\_STATE

• DLT\_NW\_TRACE\_IPC

• DLT\_NW\_TRACE\_CAN

• DLT\_NW\_TRACE\_MOST

• DLT\_NW\_TRACE\_FLEXRAY

• DLT\_NW\_TRACE\_ETHERNET

• DLT\_NW\_TRACE\_SOMEIP

• DLT\_TRACE\_VFB

• DLT\_TRACE\_VARIABLE

• DLT\_TRACE\_FUNCTION\_IN

• DLT\_TRACE\_FUNCTION\_OUT

• DLT\_NW\_TRACE\_0x7

• DLT\_NW\_TRACE\_0x8

• DLT\_NW\_TRACE\_0x9

• DLT\_NW\_TRACE\_0x10

• DLT\_NW\_TRACE\_0x11

• DLT\_NW\_TRACE\_0x12

• DLT\_NW\_TRACE\_0x13

• DLT\_NW\_TRACE\_0x14

• DLT\_NW\_TRACE\_0x15

<span id="page-19-0"></span>*Class* **PrivacyLevel**

*Base ARObject*

*Aggregated by* [DltMessage.](#page-12-0)[privacyLevel](#page-12-9)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

*Imposition time:* [IT\\_LogTrace](#page-26-1)

shall have the category TEXTTABLE.c

tween 0 and 255.c

c

• DLT\_CONTROL\_REQUEST

• DLT\_CONTROL\_RESPONSE

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Note* This meta-class defines the Privacy Level for a Log and Trace content.

Please note that only the values defined in [\[TPS\\_DLTXT\\_00008\]](#page-18-1) are allowed to be used in [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4). Custom values are currently not allowed.

<span id="page-19-2"></span>compuMethod [CompuMethod](#page-33-0) 0..1 ref Reference to CompuMethod of category TEXTTABLE

**Table 3.4: PrivacyLevel**

dThe value of [DltMessage](#page-12-0).[privacyLevel](#page-12-9).[privacyLevel](#page-19-1) shall be in the range be-

dThe [CompuMethod](#page-33-0) that is referenced from [PrivacyLevel](#page-19-0) in the role [compuMethod](#page-19-2)

20 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-19-1"></span>privacyLevel PositiveInteger 0..1 attr The value that represents the privacy level and is

<span id="page-19-3"></span>**[constr\_5340] Range of [DltMessage](#page-12-0).[privacyLevel](#page-12-9).[privacyLevel](#page-19-1)**

<span id="page-19-4"></span>**[constr\_5341] Range of [PrivacyLevel](#page-19-0).[compuMethod](#page-19-2)**

that defines the supported user-defined privacy levels.

transported in the Extension Header.

This chapter provides some examples for the modeling of model elements discussed

A [DltMessage](#page-12-0) can provide information to the position in the source code (in this

**Listing A.1: Example for the definition of the position in source code**

The definition of a [DltArgument](#page-13-0) that represents predefined text is depicted in the

**Listing A.2: Example for the definition of predefined text**

<span id="page-20-3"></span>**A.3 Example of DLT Arguments for Temperature Measurement**

In this section, example definitions of [DltArgument](#page-13-0)s for the purpose of temperature

Of course, there is nothing special in the definition of [DltArgument](#page-13-0)s for temperature

The definition of a [DltArgument](#page-13-0) that represents a **measurement without a unit** is depicted in the example in [Listing](#page-21-1) [A.3.](#page-21-1) The indication that no unit shall be used in this case is provided by the reference to the [Unit](#page-39-0) with the [shortName](#page-36-2) set to "NoUnit".

21 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

measurement, i.e., these examples could directly be mapped to other quantities.

example in [Listing](#page-20-6) [A.2.](#page-20-6) Please note the value of attribute [predefinedText](#page-13-2).

**<SHORT-NAME>**Temperature\_measurement**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Temperature measurement**</L-2>**

**<PREDEFINED-TEXT>**true**</PREDEFINED-TEXT>**

example: line 72 in demo.c) to which it is affiliated, see [Listing](#page-20-5) [A.1.](#page-20-5)

**<MESSAGE-LINE-NUMBER>**72**</MESSAGE-LINE-NUMBER> <MESSAGE-SOURCE-FILE>**demo.c**</MESSAGE-SOURCE-FILE> <MESSAGE-TYPE-INFO>**DLT\_LOG\_DEBUG**</MESSAGE-TYPE-INFO>**

<span id="page-20-0"></span>**A Examples**

in the scope of this document.

<span id="page-20-5"></span>**<MESSAGE-ID>**1**</MESSAGE-ID>**

<span id="page-20-2"></span>**A.2 Predefined Text**

measurement are discussed.

<span id="page-20-4"></span>**A.3.1 Measurement without Unit**

<span id="page-20-6"></span>**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT>**

<span id="page-20-1"></span>**A.1 Position in Source Code**

<span id="page-21-1"></span>**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT>**

picted in [Listing](#page-21-2) [A.4.](#page-21-2)

<span id="page-21-2"></span>**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

<span id="page-21-3"></span>**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT>**

**<NETWORK-REPRESENTATION>**

**</NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**uint8**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**8**</BASE-TYPE-SIZE>**

**<SHORT-NAME>**measurement\_point**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

uint8**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

<span id="page-21-0"></span>**A.3.2 Measurement with Reference to a Unit**

**<SHORT-NAME>**reading**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

float32**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<L-2 L=**"EN"**>**reading**</L-2>**

**<NETWORK-REPRESENTATION>**

**</NETWORK-REPRESENTATION>**

**<L-2 L=**"EN"**>**Temperature measurement**</L-2>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/PhysicalUnits/Units/NoUnit**</UNIT-REF>**

**Listing A.3: Example for a measurement without a unit**

The corresponding [SwBaseType](#page-36-3) used for the [DltArgument](#page-13-0) in this example is de-

**Listing A.4: Example for a measurement without a unit**

The definition of a [DltArgument](#page-13-0) that represents a **measurement with a unit** is depicted in the example in [Listing](#page-21-3) [A.5.](#page-21-3) The difference to the example presented in

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/PhysicalUnits/Units/Kelvin**</UNIT-REF>**

**Listing A.5: Example for a measurement with a unit**

22 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[Section](#page-20-4) [A.3.1](#page-20-4) is the reference to the [Unit](#page-39-0) with the [shortName](#page-36-2) set to "Kelvin".

The corresponding [SwBaseType](#page-36-3) used for the [DltArgument](#page-13-0) in this example is de-

**Listing A.6: Example for a measurement without a unit**

The definition of a [DltArgument](#page-13-0) that that describes the temperature distribution (as

For this example, it is assumed that there are a number of probes distributed in a room

• The number of probes in the in the distribution of the **height** of the room (z-

• The number of probes in the in the distribution of the **depth** of the room (y-

• The number of probes in the in the distribution of the **width** of the room (x-

**<!-- The length attribute in the dltArgumentEntry defines the number**

**<!-- The length attribute in the dltArgumentEntry defines the number**

23 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

In other words, the [DltArgument](#page-13-0) needs to carry 120 individual measurements in total.

<span id="page-22-0"></span>**A.3.3 Measurement that describes the Temperature Distribution in a Room**

a three-dimensional array) in a room is depicted in the example in [Listing](#page-22-2) [A.7.](#page-22-2)

picted in [Listing](#page-22-1) [A.6.](#page-22-1)

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

for spatial temperature measurement:

**<SHORT-NAME>**My\_3dim\_Array\_4x5x6**</SHORT-NAME>**

**<L-2 L=**"EN"**>**HeatMap\_z**</L-2>**

**<L-2 L=**"EN"**>**HeatMap\_y**</L-2>**

**of entries in the dimension. -->**

**of entries in the dimension. -->**

**<L-2 L=**"EN"**>**Heat distribution map of MyRoom**</L-2>**

**<SHORT-NAME>**FirstDim\_ArrayOfLayers**</SHORT-NAME>**

**<SHORT-NAME>**SecondDim\_ArrayOfRows**</SHORT-NAME>**

coordinate) is 4.

coordinate) is 5.

coordinate) is 6.

**<DLT-ARGUMENT-ENTRYS> <DLT-ARGUMENT>**

**<LENGTH>**4**</LENGTH>**

**<LENGTH>**5**</LENGTH>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

<span id="page-22-2"></span>**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

<span id="page-22-1"></span>**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**</DLT-ARGUMENT> </DLT-ARGUMENT-ENTRYS> <LENGTH>**3**</LENGTH>**

**Dimensions. --> <NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</NETWORK-REPRESENTATION>**

**</DLT-ARGUMENT>**

**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**<LENGTH>**32**</LENGTH> <NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

float32**</BASE-TYPE-REF>**

[workRepresentation](#page-13-3).[swTextProps](#page-37-10) is required.

**<SHORT-NAME>**ProcessName**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Process name**</L-2>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-TEXT-PROPS>**

**</SW-TEXT-PROPS>**

**</NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

uint8**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<LENGTH>**6**</LENGTH>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**ThirdDim\_ArrayOfProbes**</SHORT-NAME>**

**<!-- The length attribute in the dltArgumentEntry defines the number**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/PhysicalUnits/Units/Kelvin**</UNIT-REF>**

**Listing A.7: Example for a measurement of temperatur distribution**

This chapter sketches the definition of a [DltArgument](#page-13-0) that represents a string, in which case another reference to an [SwBaseType](#page-36-3) in the role [DltArgument](#page-13-0).[net-](#page-13-3)

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit**</UNIT-REF>**

24 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/BaseTypes/utf8\_codepoint**</**

<span id="page-23-0"></span>**A.4 Example of a DLT Argument that represents a String**

**<!-- The length attribute in the DltArgument defines the number of**

**<L-2 L=**"EN"**>**HeatMap\_x**</L-2>**

**of entries in the dimension. -->**

**Listing A.8: Example of a DltArgument that represents a string**

Please note that the [SwBaseType](#page-36-3) referenced in the role [DltArgument](#page-13-0).[net](#page-13-3)[workRepresentation](#page-13-3).[swTextProps](#page-37-10) intentionally does not define attribute [base-](#page-32-2)[TypeSize](#page-32-2) because its job is only to clarify the encoding of the string, which in this

**Listing A.9: Definition of the encoding of the string**

<span id="page-24-0"></span>**A.5 Example of a DLT Argument that represents an Enumeration**

This chapter sketches the definition of a [DltArgument](#page-13-0) that represents an enumera-

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit**</UNIT-REF>**

**Listing A.10: Example of a DltArgument that represents an enumeration**

The definition of an enumeration on this level requires a reference to a [CompuMethod](#page-33-0)

25 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit**</UNIT-REF>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/CompuMethods/ProcessState**</**

tion. The definition of the [DltArgument](#page-13-0) can be found in [Listing](#page-24-1) [A.10.](#page-24-1)

**</DLT-ARGUMENT>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

<span id="page-24-1"></span>**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT>**

**<LONG-NAME>**

**</LONG-NAME>**

specific case is set to "UTF-8".

**<SHORT-NAME>**utf8\_codepoint**</SHORT-NAME>**

**<BASE-TYPE-ENCODING>**UTF-8**</BASE-TYPE-ENCODING>**

**<CATEGORY>**FIXED\_LENGTH**</CATEGORY>**

**<SHORT-NAME>**State**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<NETWORK-REPRESENTATION>**

**<L-2 L=**"EN"**>**Process State Change**</L-2>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</NETWORK-REPRESENTATION>**

uint32**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

<span id="page-24-2"></span>of [category](#page-35-1), which is sketched in [Listing](#page-24-2) [A.11.](#page-24-2) **<SHORT-NAME>**ProcessState**</SHORT-NAME>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<L-4 L=**"EN"**>**Process state enumeration**</L-4>**

**<DESC>**

**</DESC>**

**</DESC>**

**</DESC>**

**</DESC>**

**</DESC>**

**<COMPU-CONST> <VT>**Idle**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**</COMPU-METHOD>**

**<VT>**Terminating**</VT>**

**<VT>**Terminated**</VT>**

**<VT>**Running**</VT>**

**<VT>**Starting**</VT>**

**<L-2 L=**"EN"**>**Idle Process state**</L-2>**

**<L-2 L=**"EN"**>**Starting Process state**</L-2>**

**<L-2 L=**"EN"**>**Running Process state**</L-2>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT>**

**<L-2 L=**"EN"**>**Terminating Process state**</L-2>**

**<L-2 L=**"EN"**>**Terminated Process state**</L-2>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</UPPER-LIMIT>**

**Listing A.11: Definition of a CompuMethod for an enumeration**

26 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</UPPER-LIMIT>**

This imposition time denotes the step in the workflow, where the

Log and Trace Extract is about to be finished.

<span id="page-26-0"></span>**B Imposition Times of Constraints**

**Imposition Time Description Motivation**

posed.

discussed in the [Table](#page-0-0) [B.1](#page-0-0)

imposition time in [Table](#page-0-0) [B.1.](#page-0-0)

IT\_LogTrace Log and Trace Extract is complete

listed in [Table](#page-0-0) [B.1.](#page-0-0)

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

Some imposition times "include" other imposition times, an example for this relation is

The imposition times that are considered applicable in the scope of this document[1](#page-26-2) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

<span id="page-26-1"></span>**Table B.1: Imposition Times of constraints in this document**

<span id="page-26-2"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

27 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-27-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R21-11**

<span id="page-27-2"></span>**C.1.1 Added Specification Items in R21-11**

[\[TPS\\_DLTXT\\_00001\]](#page-12-10) Log or trace message representation

[\[TPS\\_DLTXT\\_00003\]](#page-13-7) User data of the log or trace message

[\[TPS\\_DLTXT\\_00009\]](#page-14-3) Semantics of [DltArgument](#page-13-0).[length](#page-13-5)

[\[TPS\\_DLTXT\\_00014\]](#page-14-5) Semantics of [DltArgument](#page-13-0).[optional](#page-13-4)

<span id="page-27-3"></span>**C.1.2 Changed Specification Items in R21-11**

<span id="page-27-4"></span>**C.1.3 Deleted Specification Items in R21-11**

none

none

[\[TPS\\_DLTXT\\_00005\]](#page-14-1) predefined text [DltArgument](#page-13-0) [\[TPS\\_DLTXT\\_00006\]](#page-14-2) assembled data [DltArgument](#page-13-0)

**Number Heading**

[\[TPS\\_DLTXT\\_00002\]](#page-12-7) DLT message

[\[TPS\\_DLTXT\\_00004\]](#page-13-8) [DltArgument](#page-13-0) kinds

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-27-1"></span>**C.1 Constraint and Specification Item History of this document**

[\[TPS\\_DLTXT\\_00007\]](#page-18-0) Description of a String as [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0)

**Table C.1: Added Specification Items in R21-11**

28 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[\[TPS\\_DLTXT\\_00008\]](#page-18-1) Standardized values of [DltMessage](#page-12-0).[messageTypeInfo](#page-12-4)

[\[TPS\\_DLTXT\\_00010\]](#page-14-4) Semantics of [DltArgument](#page-13-0).[length](#page-13-5) in case of a String

[\[TPS\\_DLTXT\\_00013\]](#page-15-2) Description of [DltArgument](#page-13-0) with Structure type

[\[TPS\\_DLTXT\\_00011\]](#page-15-0) Description of [DltArgument](#page-13-0) with one-dimensional Array type [\[TPS\\_DLTXT\\_00012\]](#page-15-1) Description of [DltArgument](#page-13-0) with n-dimensional Array type

<span id="page-28-0"></span>**C.1.4 Added Constraints in R21-11**

[\[constr\\_5294\]](#page-9-5) Existence of [DltEcu](#page-8-1).[ecuId](#page-8-4)

[\[constr\\_5304\]](#page-15-3) Datatype of an Array

<span id="page-28-1"></span>**C.1.5 Changed Constraints in R21-11**

<span id="page-28-2"></span>**C.1.6 Deleted Constraints in R21-11**

<span id="page-28-4"></span>**C.2.1 Added Specification Items in R22-11**

<span id="page-28-5"></span>**C.2.2 Changed Specification Items in R22-11**

none

none

none

none

[\[constr\\_5098\]](#page-17-0) Usage of [DltArgument](#page-13-0).[networkRepresentation](#page-13-3)

[\[constr\\_5296\]](#page-9-7) Existence of [DltApplication](#page-8-2).[applicationId](#page-8-5)

[\[constr\\_5299\]](#page-10-2) Existence of [DltContext](#page-9-0).[contextDescription](#page-9-3)

[\[constr\\_5303\]](#page-14-6) Restriction of [baseTypeSize](#page-32-2) of a [DltArgument](#page-13-0)

[\[constr\\_5302\]](#page-14-0) Restriction in usage of [DltArgument](#page-13-0).[optional](#page-13-4) attribute

[\[constr\\_5305\]](#page-17-1) [CompuMethod](#page-33-0) in [DltArgument](#page-13-0).[networkRepresentation](#page-13-3)

**Table C.2: Added Constraints in R21-11**

<span id="page-28-3"></span>**C.2 Constraint and Specification Item History of this document**

29 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**according to AUTOSAR Release R22-11**

[\[constr\\_5297\]](#page-10-0) Existence of [DltApplication](#page-8-2).[applicationDescription](#page-8-6)

[\[constr\\_5295\]](#page-9-6) Existence of [DltApplication](#page-8-2).[context](#page-9-1)

[\[constr\\_5298\]](#page-10-1) Existence of [DltContext](#page-9-0).[contextId](#page-9-2)

[\[constr\\_5300\]](#page-10-3) Existence of [DltContext](#page-9-0).[dltMessage](#page-9-4) [\[constr\\_5301\]](#page-12-11) Existence of [DltMessage](#page-12-0).[messageId](#page-12-3)

**Number Heading**

<span id="page-29-0"></span>**C.2.3 Deleted Specification Items in R22-11**

[\[constr\\_5340\]](#page-19-3) Range of [DltMessage](#page-12-0).[privacyLevel](#page-12-9).[privacyLevel](#page-19-1)

**Table C.3: Added Constraints in R22-11**

Allowed [SwDataDefProps](#page-37-0) attributes for [DltArgument](#page-13-0)[.](#page-13-3)

**Table C.4: Changed Constraints in R22-11**

<span id="page-29-4"></span>**C.3 Constraint and Specification Item History of this document**

30 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[\[constr\\_5341\]](#page-19-4) Range of [PrivacyLevel](#page-19-0).[compuMethod](#page-19-2)

[networkRepresentation](#page-13-3)

[\[constr\\_5302\]](#page-14-0) Restriction in usage of [DltArgument](#page-13-0).[optional](#page-13-4) attribute

**according to AUTOSAR Release R23-11**

<span id="page-29-1"></span>**C.2.4 Added Constraints in R22-11**

<span id="page-29-2"></span>**C.2.5 Changed Constraints in R22-11**

<span id="page-29-3"></span>**C.2.6 Deleted Constraints in R22-11**

<span id="page-29-5"></span>**C.3.1 Added Specification Items in R23-11**

<span id="page-29-6"></span>**C.3.2 Changed Specification Items in R23-11**

**Number Heading**

**Number Heading**

[\[constr\\_5098\]](#page-17-0)

none

none

none

none

<span id="page-30-0"></span>**C.3.3 Deleted Specification Items in R23-11**

[\[constr\\_5363\]](#page-16-1) Allowed usage of attributes for description of payload data types [\[constr\\_5364\]](#page-16-0) Allowed usage of attributes in case of a [dltArgumentEntry](#page-13-1)

**Table C.5: Added Constraints in R23-11**

<span id="page-30-4"></span>**C.4 Constraint and Specification Item History of this document**

[\[TPS\\_DLTXT\\_00007\]](#page-18-0) Description of a String as [networkRepresentation](#page-13-3) of a [DltArgument](#page-13-0)

**Table C.6: Changed Specification Items in R24-11**

31 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[\[TPS\\_DLTXT\\_00010\]](#page-14-4) Semantics of [DltArgument](#page-13-0).[length](#page-13-5) in case of a String

**according to AUTOSAR Release R24-11**

<span id="page-30-1"></span>**C.3.4 Added Constraints in R23-11**

<span id="page-30-2"></span>**C.3.5 Changed Constraints in R23-11**

<span id="page-30-3"></span>**C.3.6 Deleted Constraints in R23-11**

<span id="page-30-5"></span>**C.4.1 Added Specification Items in R24-11**

<span id="page-30-6"></span>**C.4.2 Changed Specification Items in R24-11**

**Number Heading**

**Number Heading**

none

none

none

none

<span id="page-31-0"></span>**C.4.3 Deleted Specification Items in R24-11**

<span id="page-31-1"></span>**C.4.4 Added Constraints in R24-11**

<span id="page-31-2"></span>**C.4.5 Changed Constraints in R24-11**

<span id="page-31-3"></span>**C.4.6 Deleted Constraints in R24-11**

[networkRepresentation](#page-13-3)

Allowed [SwDataDefProps](#page-37-0) attributes for [DltArgument](#page-13-0)[.](#page-13-3)

**Table C.7: Changed Constraints in R24-11**

32 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**Number Heading**

[\[constr\\_5098\]](#page-17-0)

none

none

none

<span id="page-32-0"></span>**D Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-32-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Class* **AUTOSAR**

*Base ARObject*

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

<span id="page-32-2"></span>String

BaseTypeEncoding

fileInfo Comment

baseType Encoding

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table D.1: AUTOSAR**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

5

33 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:** xml.sequenceOffset=20

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

container in bits.

encoded, e.g. in an ECU within a message sequence.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=adminData xml.sequenceOffset=10

directly in the scope of describing specific meta-model semantics.

4

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

atp.Splitkey=compuInternalToPhys

<span id="page-33-0"></span>**Table D.2: BaseTypeDirectDefinition**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-34-0)*, *Multilanguage*

5

34 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-36-1)*

MCM systems.

*Class* **BaseTypeDirectDefinition**

*Class* **CompuMethod**

*Aggregated by* ARPackage.element

compuInternal ToPhys

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

native Declaration

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit [Unit](#page-39-0) 0..1 ref This is the physical unit of the Physical values for which

<span id="page-34-0"></span>**Table D.3: CompuMethod**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoService Mapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, DataTransformation, DdsCp Domain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, [DltApplication,](#page-8-2) [DltArgument,](#page-13-0) [DltMessage,](#page-12-0) DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteral Def, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggering Point, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKay Participant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitch Point, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ResourceConsumption, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronousTrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

35 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

the internal values. **Stereotypes:** atpSplitable

calibration tools.

xml.sequenceOffset=90

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

*Class* **CompuMethod**

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-36-1)*

compuPhysTo Internal

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-35-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table D.4: Identifiable**

36 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

atp.Splitkey=adminData xml.sequenceOffset=-40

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

*Class Identifiable* (abstract)

<span id="page-35-0"></span>desc MultiLanguageOverview Paragraph

*Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class PortPrototype* (abstract)

*Class Referrable* (abstract)

*Base ARObject*

*Class* **SwBaseType**

*Aggregated by* ARPackage.element

*Package* M2::MSR::AsamHdo::BaseTypes

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-36-1)*

shortName Fragment

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

<span id="page-36-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *[Referrable](#page-36-1)*

<span id="page-36-1"></span>**Table D.5: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-36-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-36-3"></span>**Table D.6: Referrable**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-34-0)*,

**Table D.7: SwBaseType**

37 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class* «atpVariation» **SwDataDefProps**

*Base ARObject*

display Presentation

<span id="page-37-8"></span>swComparison Variable

*Package* M2::MSR::DataDictionary::DataDefProperties

Signal.physicalProps

DisplayPresentation

<span id="page-37-7"></span><span id="page-37-6"></span>Enum

*Attribute Type Mult. Kind Note*

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, Cpp

<span id="page-37-2"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

<span id="page-37-1"></span>baseType [SwBaseType](#page-36-3) 0..1 ref Base type associated with the containing data object.

<span id="page-37-3"></span>compuMethod [CompuMethod](#page-33-0) 0..1 ref Computation method associated with the semantics of

<span id="page-37-5"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

<span id="page-37-10"></span>swTextProps [SwTextProps](#page-38-2) 0..1 aggr the specific properties if the data object is a text object.

5

38 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-37-4"></span>dataConstr DataConstr 0..1 ref Data constraint for this data object.

objects of all classes in which SwDataDefProps is aggregated.

**Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-37-0"></span>consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, [DltArgument](#page-13-0)[.networkRepresentation,](#page-13-3) FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

element.

<span id="page-37-9"></span>SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

> objects. **Tags:**

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

**Tags:** xml.sequenceOffset=255

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=120

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

host-variable for a bit variable. Only applicable to bit

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

**Tags:** xml.sequenceOffset=350

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

maximum length swMaxTextSize.

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

4

<span id="page-38-0"></span>unit [Unit](#page-39-0) 0..1 ref Physical unit associated with the semantics of this data

<span id="page-38-2"></span>**Table D.8: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-38-1"></span>baseType [SwBaseType](#page-36-3) 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table D.9: SwTextProps**

39 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-37-0)[swTextProps](#page-37-10)

Enum

ArraySizeSemantics

*Class* **SwTextProps**

*Base ARObject*

arraySize Semantics

*Class* **Unit**

*Package* M2::MSR::AsamHdo::Units

Unit ) are applied as follows:

*Element*, *[Referrable](#page-36-1)*

*Aggregated by* ARPackage.element

displayName SingleLanguageUnit Names

physical Dimension the offset (offsetSiToUnit ) are applied.

**Tags:** atp.recommendedPackage=Units

*Attribute Type Mult. Kind Note*

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-34-0)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset (offsetSiTo

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

PhysicalDimension 0..1 ref This association represents the physical dimension to

factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table D.10: Unit**

40 of 40 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

0..1 aggr This specifies how the unit shall be displayed in

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

<span id="page-39-0"></span>convert one unit into another factor and offset are defined.