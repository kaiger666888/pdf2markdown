• Changed existing statements into formal constraints; for details please see the

• Added modeling support for Privacy

change history

• editorial changes

• Initial Release

Flags

**Document Title** Log And Trace Extract Template

**Document Change History**

1 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1024

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Dlt Ecu](#page-7-0) 8

[3 Dlt Message](#page-10-0) 11

[A History of Constraints and Specification Items](#page-24-0) 25

[to AUTOSAR Release R21-11](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.1.1 Added Specification Items in R21-11](#page-24-2) . . . . . . . . . . . . . . . 25 [A.1.2 Changed Specification Items in R21-11](#page-24-3) . . . . . . . . . . . . . 25 [A.1.3 Deleted Specification Items in R21-11](#page-24-4) . . . . . . . . . . . . . . 25 [A.1.4 Added Constraints in R21-11](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [A.1.5 Changed Constraints in R21-11](#page-25-1) . . . . . . . . . . . . . . . . . 26 [A.1.6 Deleted Constraints in R21-11](#page-25-2) . . . . . . . . . . . . . . . . . . 26

[to AUTOSAR Release R22-11](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.2.1 Added Specification Items in R22-11](#page-25-4) . . . . . . . . . . . . . . . 26 [A.2.2 Changed Specification Items in R22-11](#page-25-5) . . . . . . . . . . . . . 26 [A.2.3 Deleted Specification Items in R22-11](#page-26-0) . . . . . . . . . . . . . . 27 [A.2.4 Added Constraints in R22-11](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [A.2.5 Changed Constraints in R22-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [A.2.6 Deleted Constraints in R22-11](#page-26-3) . . . . . . . . . . . . . . . . . . 27

[to AUTOSAR Release R23-11](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.3.1 Added Specification Items in R23-11](#page-26-5) . . . . . . . . . . . . . . . 27 [A.3.2 Changed Specification Items in R23-11](#page-26-6) . . . . . . . . . . . . . 27 [A.3.3 Deleted Specification Items in R23-11](#page-27-0) . . . . . . . . . . . . . . 28 [A.3.4 Added Constraints in R23-11](#page-27-1) . . . . . . . . . . . . . . . . . . . 28 [A.3.5 Changed Constraints in R23-11](#page-27-2) . . . . . . . . . . . . . . . . . 28 [A.3.6 Deleted Constraints in R23-11](#page-27-3) . . . . . . . . . . . . . . . . . . 28

[A.1 Constraint and Specification Item History of this document according](#page-24-1)

[A.2 Constraint and Specification Item History of this document according](#page-25-3)

[A.3 Constraint and Specification Item History of this document according](#page-26-4)

[B Mentioned Class Tables](#page-28-0) 29

3 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[1.1 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

**References**

<span id="page-3-1"></span>[2] System Template

<span id="page-3-2"></span>[3] Specification of Manifest

<span id="page-3-3"></span>[4] Software Component Template

<span id="page-3-4"></span>[5] Generic Structure Template

<span id="page-3-0"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

4 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_SystemTemplate

The Log and Trace functionality (DLT) in AUTOSAR allows Classic Platform SW-Cs/Modules, Adaptive Platform Applications/Functional Clusters to forward log and trace information onto external Dlt Log Viewers if supported on the underlying plat-

The format of the DLT messages is described in more detail in the Log and Trace

Please note that the configuration of the source of log and trace messages (application

The ARXML format of [DltMessage](#page-11-0)s is described in [chapter](#page-10-0) [3.](#page-10-0) This format can be used in Classic Platform System Template [\[2\]](#page-3-1) descriptions and Adaptive Platform Manifest [\[3\]](#page-3-2) descriptions to define log and trace messages sent out by Classic Platform

The description of the [DltMessage](#page-11-0) is particularly important to support the Non-Verbose Mode of the Log And Trace Protocol. To reduce the amount of traffic on the bus, no meta data about the interpretation of the [DltMessage](#page-11-0) is transmitted on the communications bus in the Non-Verbose Mode. Instead, the ARXML file that describes the [DltMessage](#page-11-0) holds the information about the interpretation of the [DltMessage](#page-11-0).

The following figure shows the placement of the Log and Trace Extract in the AUTOSAR

5 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

or module that produces the logging information) is described in [chapter](#page-7-0) [2.](#page-7-0)

SW-Cs/Modules or Adaptive Platform Applications/Functional Clusters.

<span id="page-4-0"></span>**1 Introduction**

Protocol Specification [\[1\]](#page-3-0).

form.

Methodology.

**Figure 1.1: Methodological placement of Log and Trace Extract**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-32-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-32-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

6 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

<span id="page-5-0"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

tool.

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-28-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

7 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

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

This chapter describes the [DltEcu](#page-7-1) that represents the Classic Platform "ECU" or Adaptive Platform "Machine" on which [DltApplication](#page-7-2)s are deployed that are generating [DltMessage](#page-11-0)s. The [DltApplication](#page-7-2) and [DltContext](#page-8-0) are used to identify

> +application 0..\*

«atpVariation,atpSplitable»

**Figure 2.1: Modeling of DltEcu**

*Note* This element represents an Ecu or Machine that produces logging and tracing information.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-32-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-7-3"></span>application [DltApplication](#page-7-2) \* aggr Application on DltEcu that provides log or trace data.

<span id="page-7-4"></span>ecuId String 0..1 attr This attribute defines the name of the ECU for use within

<span id="page-7-2"></span>**Table 2.1: DltEcu**

applicationId String 0..1 attr This attribute identifies the SW-C/BSW module in the log

5

8 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Note* This meta-class represents the application from which the log and trace message originates.

**Tags:**

<span id="page-7-6"></span><span id="page-7-5"></span>String 0..1 attr This attribute can be used to describe the applicationId

and trace message.

Point.shortLabel

the Dlt protocol.

<span id="page-7-0"></span>**2 Dlt Ecu**

*Class* **DltEcu**

*Aggregated by* ARPackage.element

*Class* **DltApplication**

*Aggregated by* [DltEcu](#page-7-1)[.application](#page-7-3)

application Description

the source of the log and trace message.

UploadableDesignElement DltEcu + ecuId: String [0..1]

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Base ARObject*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *[Referrable](#page-32-1)*

*Attribute Type Mult. Kind Note*

<span id="page-7-1"></span>**Tags:** atp.recommendedPackage=DltEcus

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

<span id="page-8-2"></span>contextId String 0..1 attr This attribute is used to group log and trace messages

<span id="page-8-4"></span>dltMessage [DltMessage](#page-11-0) \* ref Group of Log and Trace Messages assigned to the Dlt

**Table 2.3: DltContext**

<span id="page-8-5"></span>**[constr\_5294] Existence of [DltEcu](#page-7-1).[ecuId](#page-7-4)** dFor each [DltEcu](#page-7-1), the attribute [ecuId](#page-7-4)

<span id="page-8-6"></span>**[constr\_5295] Existence of [DltApplication](#page-7-2).[context](#page-8-1)** dEach [DltApplication](#page-7-2) shall reference at least one [DltContext](#page-8-0) in the role [context](#page-8-1) when the Log And Trace

<span id="page-8-7"></span>**[constr\_5296] Existence of [DltApplication](#page-7-2).[applicationId](#page-7-5)** dFor each [DltAp](#page-7-2)[plication](#page-7-2), the attribute [applicationId](#page-7-5) shall exist when the Log And Trace Extract

<span id="page-8-8"></span>**[constr\_5297] Existence of [DltApplication](#page-7-2).[applicationDescription](#page-7-6)** dFor each [DltApplication](#page-7-2), the attribute [applicationDescription](#page-7-6) shall exist when

<span id="page-8-9"></span>**[constr\_5298] Existence of [DltContext](#page-8-0).[contextId](#page-8-2)** dFor each [DltContext](#page-8-0), the

9 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

attribute [contextId](#page-8-2) shall exist when the Log And Trace Extract is created.c*()*

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-32-1)*, *UploadableDesignElement*, *UploadablePackageElement*

**Tags:**

Point.shortLabel

<span id="page-8-3"></span>String 0..1 attr This attribute can be used to describe the contextId that is

Context

**Tags:**

<span id="page-8-1"></span>context [DltContext](#page-8-0) \* ref Definition of ContextIds for the Application.

*Class* **DltApplication**

*Class* **DltContext**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

shall exist when the Log And Trace Extract is created.c*()*

**Tags:** atp.recommendedPackage=DltContexts

<span id="page-8-0"></span>application.

*Aggregated by* ARPackage.element

Extract is created.c*()*

the Log And Trace Extract is created.c*()*

is created.c*()*

context Description

<span id="page-9-0"></span>**[constr\_5299] Existence of [DltContext](#page-8-0).[contextDescription](#page-8-3)** dFor each [Dlt-](#page-8-0)[Context](#page-8-0), the attribute [contextDescription](#page-8-3) shall exist when the Log And Trace

<span id="page-9-1"></span>**[constr\_5300] Existence of [DltContext](#page-8-0).[dltMessage](#page-8-4)** dEach [DltContext](#page-8-0) shall reference at least one [DltMessage](#page-11-0) in the role [dltMessage](#page-8-4) when the Log And Trace

10 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Extract is created.c*()*

Extract is created.c*()*

This chapter describes the modeling of [DltMessage](#page-11-0)s. Please note that some information of the Dlt message format that is described in [\[1\]](#page-3-0) like the Message Info and the Number of Arguments can be derived from the [DltMessage](#page-11-0) itself. Other parts in the Dlt message format represent the source of the log or trace messages (e.g. [ecuId](#page-7-4), [applicationId](#page-7-5), [contextId](#page-8-2)) and this information can be derived from the [DltEcu](#page-7-1), the [DltApplication](#page-7-2) that is aggregated by the [DltEcu](#page-7-1) and the [DltContext](#page-8-0) that is

<span id="page-10-0"></span>**3 Dlt Message**

referenced by the [DltApplication](#page-7-2).

ARElement

PrivacyLevel + privacyLevel: PositiveInteger [0..1]

> ARElement AtpBlueprint AtpBlueprintable DataConstr

+dataConstr 0..1

+privacyLevel 0..1

«atpVariation,atpSplitable»

+application 0..\*

UploadableDesignElement DltEcu + ecuId: String [0..1]

AUTOSAR FO R23-11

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

+dltArgument 0..\* {ordered}

«atpVariation» SwDataDefProps + displayFormat: DisplayFormatString [0..1]

+networkRepresentation 0..1

«atpSplitable»

ARElement

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+unit 0..1

ARElement AtpBlueprint AtpBlueprintable CompuMethod

+unit 0..1

+compuMethod 0..1

**Figure 3.1: Modeling of DltMessages**

11 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

+compuMethod 0..1 Identifiable

AtpBlueprint AtpBlueprintable BaseType SwBaseType

+baseType 0..1

+ messageId: PositiveInteger [0..1] + messageLineNumber: PositiveInteger [0..1] + messageSourceFile: String [0..1] + messageTypeInfo: String [0..1]

+dltArgumentEntry 0..\*

«atpVariation,atpSplitable» +dltMessage 0..\*

*Class* **LogAndTraceMessageCollectionSet**

*Note* Collection of DltMessages

*Aggregated by* ARPackage.element

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-11-6"></span>messageLine Number

<span id="page-11-5"></span>File

<span id="page-11-4"></span>Info

messageSource

messageType

information:

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Aggregated by* [LogAndTraceMessageCollectionSet.](#page-11-1)[dltMessage](#page-11-2) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *[Referrable](#page-32-1)*

sage is represented by one [DltMessage](#page-11-0) element.c*()*

*Note* This element defines a DltMessage.

**Tags:** atp.recommendedPackage=LogAndTraceMessageCollectionSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-32-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-11-2"></span>dltMessage [DltMessage](#page-11-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-11-0"></span>**Table 3.1: LogAndTraceMessageCollectionSet**

messageId PositiveInteger 0..1 attr This attribute defines the unique Id for the DltMessage.

privacyLevel [PrivacyLevel](#page-17-0) 0..1 aggr The Privacy Level helps to identify the Log and Trace

**Table 3.2: DltMessage**

<span id="page-11-10"></span>**[TPS\_DLTXT\_00001] Log or trace message representation** dOne log or trace mes-

<span id="page-11-11"></span>**[constr\_5301] Existence of [DltMessage](#page-11-0).[messageId](#page-11-3)** dFor each [DltMessage](#page-11-0), the

<span id="page-11-7"></span>**[TPS\_DLTXT\_00002] DLT message** dThe [DltMessage](#page-11-0) is described with the following

• Message Type (MSTP) - shall be derived from [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4)

• Message Info (MSIN) - shall be derived from [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4)

• Source file - shall be derived from [DltMessage](#page-11-0).[messageSourceFile](#page-11-5)

• Line Number - shall be derived from [DltMessage](#page-11-0).[messageLineNumber](#page-11-6)

12 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

attribute [messageId](#page-11-3) shall exist when the Log And Trace Extract is created.c*()*

<span id="page-11-9"></span>String 0..1 attr This attribute describes the message Type

<span id="page-11-1"></span>Set.

**Tags:**

<span id="page-11-8"></span>[DltArgument](#page-12-0) \* aggr Ordered collection of DltArguments in the DltMessage.

<span id="page-11-3"></span>PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.shortName, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

which this log message was called.

content towards the degree of privacy to it.

Please note that the source file and the line number described in [\[TPS\\_DLTXT\\_00002\]](#page-11-7) are not applicable to standardized [DltMessage](#page-11-0)s or to [DltMessage](#page-11-0)s that are meant

<span id="page-12-5"></span>length PositiveInteger 0..1 attr Describes the DltArgument length in case of Arrays and

<span id="page-12-4"></span>optional Boolean 0..1 attr This attribute defines whether the argument is optional or

**Table 3.3: DltArgument**

<span id="page-12-7"></span>**[TPS\_DLTXT\_00003] User data of the log or trace message** dThe user data of the log or trace message shall be represented by [DltArgument](#page-12-0)s that are ordered in the

Please note that the Log and Trace Protocol Specification [\[1\]](#page-3-0) is using the terms "Static-

<span id="page-12-9"></span>**[TPS\_DLTXT\_00005] predefined text [DltArgument](#page-12-0)** dIf a [DltArgument](#page-12-0) is a predefined text, then the [DltArgument](#page-12-0) shall only contain a [shortName](#page-32-2), a [desc](#page-31-0) and the [predefinedText](#page-12-2). The text shall be placed into the [desc](#page-31-0) field. The [predefined-](#page-12-2)

<span id="page-12-10"></span>**[TPS\_DLTXT\_00006] assembled data [DltArgument](#page-12-0)** dIf a [DltArgument](#page-12-0) represents assembled data then [DltArgument](#page-12-0).[networkRepresentation](#page-12-3).[unit](#page-34-0) and the [Dl-](#page-12-0)

13 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Data" for predefined text and "Non-Static-Data" for assembled data.

[tArgument](#page-12-0).[networkRepresentation](#page-12-3).[baseType](#page-33-1) shall be defined.c*()*

[Text](#page-12-2) attribute of the [DltArgument](#page-12-0) shall be set to true.c*()*

<span id="page-12-2"></span>predefinedText Boolean 0..1 attr This attribute defines whether the DltArgument is a

<span id="page-12-6"></span>variableLength Boolean 0..1 attr This attribute defines whether the length of the Dlt

<span id="page-12-8"></span>**[TPS\_DLTXT\_00004] [DltArgument](#page-12-0) kinds** dEach [DltArgument](#page-12-0) can be either:

<span id="page-12-0"></span>[DltArgument](#page-12-0) \* aggr This aggregation is used to describe subElements of a Dlt

<span id="page-12-3"></span>[SwDataDefProps](#page-33-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

Argument that defines a Structure.

Strings in number of BaseTypes.

**Tags:** atp.Splitkey=networkRepresentation

not. If set to true, the argument can be omitted from the

Argument is variable (determined at runtime) or not.

**Stereotypes:** atpSplitable

payload of a DLT message.

predefinedText (Static Data).

c*()*

<span id="page-12-1"></span>dltArgument Entry

network Representation

[DltMessage](#page-11-0).c*()*

c*()*

• predefined text (static)

• assembled data

to be reused in multiple locations.

*Package* M2::AUTOSARTemplates::LogAndTraceExtract *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *[Referrable](#page-32-1) Aggregated by* [DltArgument](#page-12-0)[.dltArgumentEntry,](#page-12-1) [DltMessage](#page-11-0)[.dltArgument](#page-11-8) *Attribute Type Mult. Kind Note*

*Class* **DltArgument**

Please note that only the assembled data of the [DltMessage](#page-11-0) is send to external Dlt

<span id="page-13-5"></span>**[TPS\_DLTXT\_00014] Semantics of [DltArgument](#page-12-0).[optional](#page-12-4)** dThe [optional](#page-12-4) attribute defines whether the [DltArgument](#page-12-0) is optional (true) or mandatory (false) in the

<span id="page-13-0"></span>**[constr\_5302] Restriction in usage of [DltArgument](#page-12-0).[optional](#page-12-4) attribute** dThe [optional](#page-12-4) attribute shall not be set in a [DltArgument](#page-12-0) that represents an array di-

The meaning of the term "array dimension" in [\[constr\\_5302\]](#page-13-0) refers to [\[constr\\_5364\]](#page-14-0).

<span id="page-13-1"></span>**[TPS\_DLTXT\_00009] Semantics of [DltArgument](#page-12-0).[length](#page-12-5)** dThe [length](#page-12-5) attribute defines the length of the [DltArgument](#page-12-0) of an Array or a String. If the [DltArgument](#page-12-0)[.](#page-12-6) [variableLength](#page-12-6) is set to true this attribute defines the maximum length of the [Dl-](#page-12-0)

Please note that for primitive types like Boolean, Signed Integer, Unsigned Integer, and

<span id="page-13-6"></span>**[constr\_5303] Restriction of [baseTypeSize](#page-28-2) of a [DltArgument](#page-12-0)** dThe [baseType-](#page-28-2)[Size](#page-28-2) in the [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0) is restricted to 8, 16, 32,

<span id="page-13-2"></span>**[TPS\_DLTXT\_00010] Semantics of [DltArgument](#page-12-0).[length](#page-12-5) in case of a String** dIf the [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0) is a String which is described with a [SwBaseType](#page-32-3) that has a String [baseTypeEncoding](#page-28-3) then the [length](#page-12-5) attribute specifies the text size in characters. Please note the size in bytes depends on the

<span id="page-13-3"></span>**[TPS\_DLTXT\_00011] Description of [DltArgument](#page-12-0) with one-dimensional Array type** dA [DltArgument](#page-12-0) that has a one-dimensional Array type is described by a [Dl](#page-12-0)[tArgument](#page-12-0) that has the [length](#page-12-5) attribute set to a value. The data type of the array is

Please note that a [DltArgument](#page-12-0) of type String is described as an Array of characters.

<span id="page-13-4"></span>**[TPS\_DLTXT\_00012] Description of [DltArgument](#page-12-0) with n-dimensional Array type** dA [DltArgument](#page-12-0) that has a n-dimensional Array type is described by a [DltArgu](#page-12-0)[ment](#page-12-0) that aggregates further [DltArgument](#page-12-0)s in the role [dltArgumentEntry](#page-12-1) and all the aggregated [DltArgument](#page-12-0)s have the [length](#page-12-5) attribute set to a value. Each [dltArgumentEntry](#page-12-1) defines one dimension in the Array that is represented by the

The [length](#page-12-5) attribute of the aggregating [DltArgument](#page-12-0) defines the number of dimen-

The [length](#page-12-5) attribute in the [dltArgumentEntry](#page-12-1) defines the number of entries in the

14 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

described by the [SwBaseType](#page-32-3) in the [networkRepresentation](#page-12-3).c*()*

Float the length of the [DltArgument](#page-12-0) shall be derived from the [baseTypeSize](#page-28-2).

Log Viewers. The "predefined text" is available only in the ARXML File.

Dlt payload.c*()*

mension.c*()*

[tArgument](#page-12-0).c*()*

and 64 Bits.c*()*

encoding in the corresponding [SwBaseType](#page-32-3).c*()*

aggregating [DltArgument](#page-12-0).

sions.

dimension.

**DltArgument**

The data type of the Array is described by the [SwBaseType](#page-32-3) in the [networkRepre-](#page-12-3)

<span id="page-14-4"></span>**[constr\_5304] Datatype of an Array** dThe [dltArgumentEntry](#page-12-1) that is aggregated by a [DltArgument](#page-12-0) that has the [length](#page-12-5) attribute set to a value (represents an Array) shall not define a [SwBaseType](#page-32-3) in the [networkRepresentation](#page-12-3) since the data type of the Array is described by the [SwBaseType](#page-32-3) in the [networkRepresentation](#page-12-3) of the

<span id="page-14-3"></span>**[TPS\_DLTXT\_00013] Description of [DltArgument](#page-12-0) with Structure type** dA [DltAr](#page-12-0)[gument](#page-12-0) that has a Structure type is described by a [DltArgument](#page-12-0) that aggregates further [DltArgument](#page-12-0)s in the role [dltArgumentEntry](#page-12-1) and that does not have the

<span id="page-14-1"></span>**[constr\_5363] Allowed usage of attributes for description of payload data types**

**Type length dltArgumentEntry SwBaseType of top level**

<span id="page-14-0"></span>**[constr\_5364] Allowed usage of attributes in case of a [dltArgumentEntry](#page-12-1)** d

**DltArgumentEntry type length dltArgumentEntry SwBaseType of DltArgumentEntry**

<span id="page-14-2"></span>**[constr\_5098] Allowed [SwDataDefProps](#page-33-0) attributes for [DltArgument](#page-12-0).[net-](#page-12-3)**

15 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**Predefined Text** NA NA NA **primitive Type** NA NA D **String** D NA D **1-dimensional Array** D NA D **n-dimensional Array** D D D **Struct** NA D NA

The following table summarizes the usage of [dltArgumentEntry](#page-12-1):

**Struct member** NA D D **Array dimension** D D NA

The following settings apply in [\[constr\\_5363\]](#page-14-1) and [\[constr\\_5364\]](#page-14-0):

**NA** Attribute is **not applicable** for usage in the scope of this element.

**D** Attribute can be **defined** in the scope of this element.

**Attributes of [SwDataDefProps](#page-33-0) [networkRepresentation](#page-12-3)**

5

**[annotation](#page-33-2)** N/A **[baseType](#page-33-1)** D **[compuMethod](#page-33-3)** D

The following table summarizes the modeling of the different Payload data types:

[sentation](#page-12-3) of the aggregating [DltArgument](#page-12-0).c*()*

aggregating [DltArgument](#page-12-0).c*()*

[length](#page-12-5) attribute set to a value.c*()*

d

c*()*

c*()*

**[workRepresentation](#page-12-3)** d

4

The following settings apply in [\[constr\\_5098\]](#page-14-2):

Structure Template [\[5\]](#page-3-4).

limited to [category](#page-31-1) TEXTTABLE.c*()*

can be described with the two [SwBaseType](#page-32-3) elements:

• [baseTypeEncoding](#page-28-3) (according to [TPS\_SWCT\_01845] [\[4\]](#page-3-3))

ware Component Template [\[4\]](#page-3-3).

• [baseTypeSize](#page-28-2)

c*()*

Please note that the set of attributes of [SwDataDefProps](#page-33-0) listed in [\[constr\\_5098\]](#page-14-2) rep-

Please note that the [DltMessage](#page-11-0) is not necessary transmitted over the network, even if the [DltArgument](#page-12-0) defines a [networkRepresentation](#page-12-3). The logging information

The [dataConstr](#page-33-4) attribute can be used to describe value ranges of the [DltArgu](#page-12-0)[ment](#page-12-0). More details about Data Constraints can be found in the Software Component Template [\[4\]](#page-3-3). Please note that the Data Constraints are irrelevant for the Dlt Protocol.

The [displayFormat](#page-33-5) attribute defines a format specifier for the display of values in tools. More details about the potential value settings can be found in the Generic

<span id="page-15-1"></span>**[constr\_5305] [CompuMethod](#page-29-0) in [DltArgument](#page-12-0).[networkRepresentation](#page-12-3)** dThe [CompuMethod](#page-29-0) that is used in the [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0) is

With the TEXTTABLE [CompuMethod](#page-29-0) it is possible to define an enumeration as [net](#page-12-3)[workRepresentation](#page-12-3) of a [DltArgument](#page-12-0). More details can be found in the Soft-

<span id="page-15-0"></span>**[TPS\_DLTXT\_00007] Description of a String as [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0)** dIf the [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0) is a String this

16 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

may be provided onto the communication bus, the console, or to the file system.

resents the subset that is visible in the *AUTOSAR foundation*.

**NA** Attribute is **not applicable** for usage in the scope of this element.

**D** Attribute can be **defined** in the scope of this element.

**[dataConstr](#page-33-4)** D **[displayFormat](#page-33-5)** D **[displayPresentation](#page-33-6)** N/A **[invalidValue](#page-33-7)** N/A **[swComparisonVariable](#page-33-8)** N/A **[swHostVariable](#page-33-9)** N/A **[swTextProps](#page-33-10)** N/A **[unit](#page-34-0)** D

c*()*

<span id="page-16-0"></span>**[TPS\_DLTXT\_00008] Standardized values of [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4)** dThe following values of attributes [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4) are standardized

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

• DLT\_NW\_TRACE\_0x7

• DLT\_NW\_TRACE\_0x8

• DLT\_NW\_TRACE\_0x9

• DLT\_NW\_TRACE\_0x10

• DLT\_NW\_TRACE\_0x11

• DLT\_NW\_TRACE\_0x12

• DLT\_NW\_TRACE\_0x13

• DLT\_NW\_TRACE\_0x14

• DLT\_NW\_TRACE\_0x15

• DLT\_CONTROL\_REQUEST

17 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

• DLT\_TRACE\_VFB

• DLT\_TRACE\_VARIABLE

• DLT\_TRACE\_FUNCTION\_IN

• DLT\_TRACE\_FUNCTION\_OUT

that defines the supported user-defined privacy levels.

transported in the Extension Header.

• DLT\_CONTROL\_RESPONSE

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Note* This meta-class defines the Privacy Level for a Log and Trace content.

receiver can reassemble all predefined data of this Dlt message:

• assembled data 1 and unit: measurement\_point (no unit)

• position in source code (Line = 72 in demo.c)

• predefined text: "Temperature measurement"

• assembled data 2 and unit: reading (Kelvin)

distribution in a room (Kelvin)

<span id="page-17-0"></span>*Class* **PrivacyLevel**

*Base ARObject*

*Aggregated by* [DltMessage.](#page-11-0)[privacyLevel](#page-11-9)

Please note that only the values defined in [\[TPS\\_DLTXT\\_00008\]](#page-16-0) are allowed to be used in [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4). Custom values are currently not allowed.

<span id="page-17-2"></span>compuMethod [CompuMethod](#page-29-0) 0..1 ref Reference to CompuMethod of category TEXTTABLE

**Table 3.4: PrivacyLevel**

<span id="page-17-3"></span>**[constr\_5340] Range of [DltMessage](#page-11-0).[privacyLevel](#page-11-9).[privacyLevel](#page-17-1)** dThe value of [DltMessage](#page-11-0).[privacyLevel](#page-11-9).[privacyLevel](#page-17-1) shall be in the range between 0 and

<span id="page-17-4"></span>**[constr\_5341] Range of [PrivacyLevel](#page-17-0).[compuMethod](#page-17-2)** dThe [CompuMethod](#page-29-0) that is referenced from [PrivacyLevel](#page-17-0) in the role [compuMethod](#page-17-2) shall have the category

The following example shows an ARXML file that defines a [LogAndTraceMes](#page-11-1)[sageCollectionSet](#page-11-1) with a single [DltMessage](#page-11-0). Based on the [messageId](#page-11-3), the

• assembled data 3 and unit: 3-dimensional array that describes the temperature

18 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-17-1"></span>privacyLevel PositiveInteger 0..1 attr The value that represents the privacy level and is

c*()*

255.c*()*

TEXTTABLE.c*()*

**<?xml version=**"1.0" **encoding=**"utf-8"**?>**

**<SHORT-NAME>**Dlt\_Example**</SHORT-NAME>**

**<SHORT-NAME>**ECU1**</SHORT-NAME>**

**DESCRIPTION>**

**<SHORT-NAME>**App1**</SHORT-NAME>**

**<APPLICATION-ID>**APPL**</APPLICATION-ID>**

**<CONTEXT-DESCRIPTION>**Context 1**</CONTEXT-DESCRIPTION>**

**<DLT-MESSAGE-REF DEST=**"DLT-MESSAGE"**>**/Dlt\_Example/

**<SHORT-NAME>**DltMessageCollectionSetExample**</SHORT-NAME>**

**<SHORT-NAME>**Temperature\_measurement**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Temperature measurement**</L-2>**

**<PREDEFINED-TEXT>**true**</PREDEFINED-TEXT>**

**<SHORT-NAME>**measurement\_point**</SHORT-NAME>**

19 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<L-2 L=**"EN"**>**Temperature measurement**</L-2>**

**<SHORT-NAME>**DltMessageWithID\_1**</SHORT-NAME>**

**<DLT-CONTEXT-REF-CONDITIONAL>**

**DLT-CONTEXT-REF> </DLT-CONTEXT-REF-CONDITIONAL>**

/2001/XMLSchema-instance"**>**

**<APPLICATIONS>**

**<DLT-APPLICATION>**

**<CONTEXTS>**

**</CONTEXTS> </DLT-APPLICATION>**

**<ECU-ID>**ECU1**</ECU-ID>**

**<SHORT-NAME>**CTX1**</SHORT-NAME>**

**<CONTEXT-ID>**CTX1**</CONTEXT-ID>**

**MESSAGE-REF>**

**<DLT-ARGUMENTS> <DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**<DLT-MESSAGE-REF-CONDITIONAL>**

**</DLT-MESSAGE-REF-CONDITIONAL>**

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET>**

**</APPLICATIONS>**

**<DLT-MESSAGES>**

**</DLT-MESSAGES> </DLT-CONTEXT>**

> **<DLT-MESSAGES> <DLT-MESSAGE>**

**</DLT-ECU> <DLT-CONTEXT>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <DLT-ECU>**

**<AUTOSAR xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00052. xsd" **xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3.org

**<APPLICATION-DESCRIPTION>**Application 1**</APPLICATION-**

**<DLT-CONTEXT-REF DEST=**"DLT-CONTEXT"**>**/Dlt\_Example/CTX1**</**

DltMessageCollectionSetExample/DltMessageWithID\_1**</DLT-**

**<NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</UNIT-REF>**

**</NETWORK-REPRESENTATION>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**-->**

**<DESC>**

**</DESC>**

**<DLT-ARGUMENT-ENTRYS> <DLT-ARGUMENT>**

**<LENGTH>**4**</LENGTH>**

**<DESC>**

**</DESC>**

**> </DLT-ARGUMENT>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**reading**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</UNIT-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

distribution in a room"**;**

**-> 120 probes;**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**distributed in a room:**

**z-coordinate);**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/

**<!-- Example for a n-dimensional array:** "temperature

**the room (y-coordinate);**

**the room (x-coordinate);**

**<L-2 L=**"EN"**>**Heat distribution map of MyRoom**</L-2>**

**<SHORT-NAME>**FirstDim\_ArrayOfLayers**</SHORT-NAME>**

**<!-- The length attribute in the dltArgumentEntry**

**defines the number of entries in the dimension. --**

**<SHORT-NAME>**My\_3dim\_Array\_4x5x6**</SHORT-NAME>**

**<L-2 L=**"EN"**>**HeatMap\_z**</L-2>**

20 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**There are a number of temperature probes**

**<L-2 L=**"EN"**>**reading**</L-2>**

**<NETWORK-REPRESENTATION>**

**REF>**

**</NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/

AUTOSAR\_Platform/BaseTypes/uint8**</BASE-TYPE-REF> <UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit

AUTOSAR\_Platform/BaseTypes/float32**</BASE-TYPE-**

**There are 4 layers along the hight of the room (**

**There are 5 rows in a layer along the depth of**

**There are 6 probes in a row along the width of**

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/Kelvin

**<DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**> </DLT-ARGUMENT> <DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**> </DLT-ARGUMENT> </DLT-ARGUMENT-ENTRYS> <LENGTH>**3**</LENGTH>**

**<LENGTH>**5**</LENGTH>**

**<LENGTH>**6**</LENGTH>**

**number of Dimensions. -->**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</UNIT-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<MESSAGE-LINE-NUMBER>**72**</MESSAGE-LINE-NUMBER> <MESSAGE-SOURCE-FILE>**demo.c**</MESSAGE-SOURCE-FILE> <MESSAGE-TYPE-INFO>**DLT\_LOG\_DEBUG**</MESSAGE-TYPE-INFO>**

**Listing 3.1: Example for the definition of a [LogAndTraceMessageCollectionSet](#page-11-1)**

The following example shows an ARXML file in which one [DltArgument](#page-12-0) represents

21 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/

**<NETWORK-REPRESENTATION>**

**REF>**

**</NETWORK-REPRESENTATION>**

**</DLT-ARGUMENT> </DLT-ARGUMENTS>**

**</DLT-MESSAGE> </DLT-MESSAGES>**

**<?xml version=**"1.0" **encoding=**"utf-8"**?>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<MESSAGE-ID>**1**</MESSAGE-ID>**

**</LOG-AND-TRACE-MESSAGE-COLLECTION-SET>**

a String and a second [DltArgument](#page-12-0) represents an Enumeration.

**<SHORT-NAME>**SecondDim\_ArrayOfRows**</SHORT-NAME>**

**<!-- The length attribute in the dltArgumentEntry**

**<SHORT-NAME>**ThirdDim\_ArrayOfProbes**</SHORT-NAME>**

**<!-- The length attribute in the dltArgumentEntry**

**<!-- The length attribute in the DltArgument defines the**

**defines the number of entries in the dimension. --**

**defines the number of entries in the dimension. --**

AUTOSAR\_Platform/BaseTypes/float32**</BASE-TYPE-**

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/Kelvin

**<L-2 L=**"EN"**>**HeatMap\_y**</L-2>**

**<L-2 L=**"EN"**>**HeatMap\_x**</L-2>**

**<AUTOSAR xsi:schemaLocation=**"http://autosar.org/schema/r4.0 AUTOSAR\_00052. xsd" **xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3.org

**<SHORT-NAME>**ProcessId**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</UNIT-REF>**

**</NETWORK-REPRESENTATION>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**ProcessName**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Process name**</L-2>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</UNIT-REF>**

**<SHORT-NAME>**State**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</NETWORK-REPRESENTATION>**

**<NETWORK-REPRESENTATION>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<L-2 L=**"EN"**>**Process State Change**</L-2>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

22 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

Utf8BaseType**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<NETWORK-REPRESENTATION>**

**>**

**<LENGTH>**32**</LENGTH> <NETWORK-REPRESENTATION>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**</DLT-ARGUMENT> <DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**ExecutionManagerProcessStateChangeMsg**</SHORT-NAME**

**<L-2 L=**"EN"**>**Process id as given by the OS**</L-2>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/

AUTOSAR\_Platform/BaseTypes/uint32**</BASE-TYPE-REF**

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/BaseTypes/

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit

**<SHORT-NAME>**TraceMessageExample**</SHORT-NAME>**

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET> <SHORT-NAME>**TraceMessages**</SHORT-NAME>**

/2001/XMLSchema-instance"**>**

**<DLT-MESSAGES> <DLT-MESSAGE>**

**>**

**<DLT-ARGUMENTS> <DLT-ARGUMENT>**

**<DESC>**

**</DESC>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/

/ProcessState**</COMPU-METHOD-REF>**

**>**

**</UNIT-REF>**

**</NETWORK-REPRESENTATION>**

**</DLT-ARGUMENT> </DLT-ARGUMENTS>**

**</DLT-MESSAGE> </DLT-MESSAGES>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**<LONG-NAME>**

**</LONG-NAME>**

**<MESSAGE-ID>**1**</MESSAGE-ID>**

**</LOG-AND-TRACE-MESSAGE-COLLECTION-SET>**

**<SHORT-NAME>**ProcessState**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Process state enumeration**</L-4>**

**<L-2 L=**"EN"**>**Idle Process state**</L-2>**

**<L-2 L=**"EN"**>**Starting Process state**</L-2>**

**<L-2 L=**"EN"**>**Running Process state**</L-2>**

23 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-CONST> <VT>**Idle**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<VT>**Starting**</VT>**

**<COMPU-SCALES> <COMPU-SCALE> <DESC>**

**</DESC>**

**</DESC>**

**</DESC>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<MESSAGE-TYPE-INFO>**DLT\_TRACE\_STATE**</MESSAGE-TYPE-INFO>**

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit**</UNIT-REF>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT>**

AUTOSAR\_Platform/BaseTypes/uint32**</BASE-TYPE-REF**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/CompuMethods

**<UNIT-REF DEST=**"UNIT"**>**/AISpecification/Units/NoUnit

**<UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT>**

**<L-2 L=**"EN"**>**Terminating Process state**</L-2>**

**<L-2 L=**"EN"**>**Terminated Process state**</L-2>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</UPPER-LIMIT>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE> <DESC>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<SHORT-NAME>**BaseTypes**</SHORT-NAME>**

**</COMPU-METHOD>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<AR-PACKAGES>**

**<VT>**Terminating**</VT>**

**<VT>**Terminated**</VT>**

**<SHORT-NAME>**Utf8BaseType**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**8**</BASE-TYPE-SIZE>**

**<SHORT-NAME>**AUTOSAR\_Platform**</SHORT-NAME>**

**<BASE-TYPE-ENCODING>**UTF-8**</BASE-TYPE-ENCODING>**

**Listing 3.2: Example for String and Enumeration DltArguments**

24 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**</DESC>**

**</DESC>**

**<VT>**Running**</VT>**

<span id="page-24-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R21-11**

<span id="page-24-2"></span>**A.1.1 Added Specification Items in R21-11**

[\[TPS\\_DLTXT\\_00001\]](#page-11-10) Log or trace message representation

[\[TPS\\_DLTXT\\_00003\]](#page-12-7) User data of the log or trace message

[\[TPS\\_DLTXT\\_00009\]](#page-13-1) Semantics of [DltArgument](#page-12-0).[length](#page-12-5)

[\[TPS\\_DLTXT\\_00014\]](#page-13-5) Semantics of [DltArgument](#page-12-0).[optional](#page-12-4)

<span id="page-24-3"></span>**A.1.2 Changed Specification Items in R21-11**

<span id="page-24-4"></span>**A.1.3 Deleted Specification Items in R21-11**

none

none

[\[TPS\\_DLTXT\\_00005\]](#page-12-9) predefined text [DltArgument](#page-12-0) [\[TPS\\_DLTXT\\_00006\]](#page-12-10) assembled data [DltArgument](#page-12-0)

**Number Heading**

[\[TPS\\_DLTXT\\_00002\]](#page-11-7) DLT message

[\[TPS\\_DLTXT\\_00004\]](#page-12-8) [DltArgument](#page-12-0) kinds

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-24-1"></span>**A.1 Constraint and Specification Item History of this document**

[\[TPS\\_DLTXT\\_00007\]](#page-15-0) Description of a String as [networkRepresentation](#page-12-3) of a [DltArgument](#page-12-0)

**Table A.1: Added Specification Items in R21-11**

25 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[\[TPS\\_DLTXT\\_00008\]](#page-16-0) Standardized values of [DltMessage](#page-11-0).[messageTypeInfo](#page-11-4)

[\[TPS\\_DLTXT\\_00010\]](#page-13-2) Semantics of [DltArgument](#page-12-0).[length](#page-12-5) in case of a String

[\[TPS\\_DLTXT\\_00013\]](#page-14-3) Description of [DltArgument](#page-12-0) with Structure type

[\[TPS\\_DLTXT\\_00011\]](#page-13-3) Description of [DltArgument](#page-12-0) with one-dimensional Array type [\[TPS\\_DLTXT\\_00012\]](#page-13-4) Description of [DltArgument](#page-12-0) with n-dimensional Array type

<span id="page-25-0"></span>**A.1.4 Added Constraints in R21-11**

[\[constr\\_5294\]](#page-8-5) Existence of [DltEcu](#page-7-1).[ecuId](#page-7-4)

[\[constr\\_5304\]](#page-14-4) Datatype of an Array

<span id="page-25-1"></span>**A.1.5 Changed Constraints in R21-11**

<span id="page-25-2"></span>**A.1.6 Deleted Constraints in R21-11**

<span id="page-25-4"></span>**A.2.1 Added Specification Items in R22-11**

<span id="page-25-5"></span>**A.2.2 Changed Specification Items in R22-11**

none

none

none

none

[\[constr\\_5098\]](#page-14-2) Usage of [DltArgument](#page-12-0).[networkRepresentation](#page-12-3)

[\[constr\\_5296\]](#page-8-7) Existence of [DltApplication](#page-7-2).[applicationId](#page-7-5)

[\[constr\\_5299\]](#page-9-0) Existence of [DltContext](#page-8-0).[contextDescription](#page-8-3)

[\[constr\\_5303\]](#page-13-6) Restriction of [baseTypeSize](#page-28-2) of a [DltArgument](#page-12-0)

[\[constr\\_5302\]](#page-13-0) Restriction in usage of [DltArgument](#page-12-0).[optional](#page-12-4) attribute

[\[constr\\_5305\]](#page-15-1) [CompuMethod](#page-29-0) in [DltArgument](#page-12-0).[networkRepresentation](#page-12-3)

**Table A.2: Added Constraints in R21-11**

<span id="page-25-3"></span>**A.2 Constraint and Specification Item History of this document**

26 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

**according to AUTOSAR Release R22-11**

[\[constr\\_5297\]](#page-8-8) Existence of [DltApplication](#page-7-2).[applicationDescription](#page-7-6)

[\[constr\\_5295\]](#page-8-6) Existence of [DltApplication](#page-7-2).[context](#page-8-1)

[\[constr\\_5298\]](#page-8-9) Existence of [DltContext](#page-8-0).[contextId](#page-8-2)

[\[constr\\_5300\]](#page-9-1) Existence of [DltContext](#page-8-0).[dltMessage](#page-8-4) [\[constr\\_5301\]](#page-11-11) Existence of [DltMessage](#page-11-0).[messageId](#page-11-3)

**Number Heading**

<span id="page-26-0"></span>**A.2.3 Deleted Specification Items in R22-11**

[\[constr\\_5340\]](#page-17-3) Range of [DltMessage](#page-11-0).[privacyLevel](#page-11-9).[privacyLevel](#page-17-1)

**Table A.3: Added Constraints in R22-11**

Allowed [SwDataDefProps](#page-33-0) attributes for [DltArgument](#page-12-0)[.](#page-12-3)

**Table A.4: Changed Constraints in R22-11**

<span id="page-26-4"></span>**A.3 Constraint and Specification Item History of this document**

27 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

[\[constr\\_5341\]](#page-17-4) Range of [PrivacyLevel](#page-17-0).[compuMethod](#page-17-2)

[networkRepresentation](#page-12-3)

[\[constr\\_5302\]](#page-13-0) Restriction in usage of [DltArgument](#page-12-0).[optional](#page-12-4) attribute

**according to AUTOSAR Release R23-11**

<span id="page-26-1"></span>**A.2.4 Added Constraints in R22-11**

<span id="page-26-2"></span>**A.2.5 Changed Constraints in R22-11**

<span id="page-26-3"></span>**A.2.6 Deleted Constraints in R22-11**

<span id="page-26-5"></span>**A.3.1 Added Specification Items in R23-11**

<span id="page-26-6"></span>**A.3.2 Changed Specification Items in R23-11**

**Number Heading**

**Number Heading**

[\[constr\\_5098\]](#page-14-2)

none

none

none

none

<span id="page-27-0"></span>**A.3.3 Deleted Specification Items in R23-11**

[\[constr\\_5363\]](#page-14-1) Allowed usage of attributes for description of payload data types [\[constr\\_5364\]](#page-14-0) Allowed usage of attributes in case of a [dltArgumentEntry](#page-12-1)

**Table A.5: Added Constraints in R23-11**

28 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-27-1"></span>**A.3.4 Added Constraints in R23-11**

<span id="page-27-2"></span>**A.3.5 Changed Constraints in R23-11**

<span id="page-27-3"></span>**A.3.6 Deleted Constraints in R23-11**

**Number Heading**

none

none

none

<span id="page-28-0"></span>**B Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-28-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Class* **AUTOSAR**

*Base ARObject*

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

<span id="page-28-2"></span>String

BaseTypeEncoding

fileInfo Comment

<span id="page-28-3"></span>baseType Encoding

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table B.1: AUTOSAR**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

5

29 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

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

<span id="page-29-0"></span>**Table B.2: BaseTypeDirectDefinition**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-30-0)*, *Multilanguage*

5

30 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-32-1)*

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

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-30-0"></span>**Table B.3: CompuMethod**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer

*CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEvent Group, CouplingPort, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, [DltApplication,](#page-7-2) [Dlt](#page-12-0) [Argument,](#page-12-0) [DltMessage,](#page-11-0) DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *Execution Time*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FM FeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *Heap Usage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722Tp AcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEvent ContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

31 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Attribute Type Mult. Kind Note*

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

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-32-1)*

compuPhysTo Internal

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-31-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table B.4: Identifiable**

32 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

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

<span id="page-31-0"></span>desc MultiLanguageOverview Paragraph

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

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-32-1)*

shortName Fragment

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

<span id="page-32-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-30-0)*, *MultilanguageReferrable*, *[Referrable](#page-32-1)*

<span id="page-32-1"></span>**Table B.5: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-32-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-32-3"></span>**Table B.6: Referrable**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-30-0)*,

**Table B.7: SwBaseType**

33 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class* <<atpVariation>> **SwDataDefProps**

*Base ARObject*

display Presentation

<span id="page-33-8"></span>swComparison Variable

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

DisplayPresentation

<span id="page-33-7"></span><span id="page-33-6"></span>Enum

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, *Data*

<span id="page-33-2"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

<span id="page-33-1"></span>baseType [SwBaseType](#page-32-3) 0..1 ref Base type associated with the containing data object.

<span id="page-33-3"></span>compuMethod [CompuMethod](#page-29-0) 0..1 ref Computation method associated with the semantics of

<span id="page-33-5"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

<span id="page-33-10"></span>swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

5

34 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-33-4"></span>dataConstr DataConstr 0..1 ref Data constraint for this data object.

objects of all classes in which SwDataDefProps is aggregated.

**Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-33-0"></span>consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, [Dlt](#page-12-0) [Argument](#page-12-0)[.networkRepresentation,](#page-12-3) FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, SystemSignal.physicalProps

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

element.

<span id="page-33-9"></span>SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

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

4

<span id="page-34-0"></span>unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table B.8: SwDataDefProps**

35 of 35 Document ID 1024: AUTOSAR\_FO\_TPS\_LogAndTraceExtract

*Class* <<atpVariation>> **SwDataDefProps**