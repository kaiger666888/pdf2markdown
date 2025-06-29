**Document Title** Security Extract Template

**Document Change History**

1 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Filtering of security events

No content changes

Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 980

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Use Cases](#page-9-0) 10

[3 Conceptual Background](#page-10-0) 11

[4 Description of Security Extract Modeling](#page-13-0) 14

3 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[4.1 Overview on Main Model Elements](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [4.2 IdsDesign](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Definition of Security Event](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.1 Properties of a Security Event](#page-16-1) . . . . . . . . . . . . . . . . . 17 [4.3.2 Attributes of Mapped Security Events](#page-17-0) . . . . . . . . . . . . . 18 [4.4 Filtering of Security Events](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.1 Overview on SecurityEventFilterChain](#page-18-1) . . . . . . . . . . . . . 19 [4.4.2 SecurityEventStateFilter](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [4.4.2.1 SecurityEventStateFilter for the Classic Platform](#page-22-0) . . 23 [4.4.2.2 SecurityEventStateFilter for the Adaptive Platform](#page-22-1) . 23 [4.4.3 SecurityEventOneEveryNFilter](#page-22-2) . . . . . . . . . . . . . . . . . 23 [4.4.4 SecurityEventAggregationFilter](#page-23-0) . . . . . . . . . . . . . . . . . 24 [4.4.5 SecurityEventThresholdFilter](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [4.4.6 Final Qualification of a reported Security Event](#page-25-0) . . . . . . . . 26 [4.5 Limitation Filters](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.5.1 Rate Limitation Filter](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [4.5.2 Traffic Limitation Filter](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [4.6 Overview on Security Event Mappings](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [4.6.1 Mapping of Security Events to an IdsM Instance](#page-30-0) . . . . . . . 31 [4.6.1.1 Context Data definition](#page-33-0) . . . . . . . . . . . . . . . . . 34 [4.6.1.2 Default Reporting Mode definition](#page-33-1) . . . . . . . . . . . 34 [4.6.1.3 Persistent Storage definition](#page-35-0) . . . . . . . . . . . . . . 36 [4.6.1.4 Severity Level definition](#page-35-1) . . . . . . . . . . . . . . . . 36 [4.6.1.5 Sensor Instance ID definition](#page-35-2) . . . . . . . . . . . . . 36 [4.6.2 Mapping of Security Events with BSW Module Context](#page-36-0) . . . 37 [4.6.3 Mapping of Security Events with Functional Cluster Context](#page-37-0) . 38

[3.1 Main Development Phases for an IDS](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [3.1.1 Security Analysis Phase](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [3.1.2 IDS Design Phase](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.1.3 IDS Deployment Phase](#page-11-2) . . . . . . . . . . . . . . . . . . . . . 12 [3.1.4 IDS Operational Phase](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13

[2.1 SECXT as Collection and Exchange Format](#page-9-1) . . . . . . . . . . . . . . . 10 [2.2 SECXT as Configuration Format for IdsM](#page-9-2) . . . . . . . . . . . . . . . . 10 [2.3 SECXT as Standardization Format](#page-9-3) . . . . . . . . . . . . . . . . . . . . 10

[1.1 Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Requirements Tracing](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[4.6.4 Mapping of Security Events with Communication Connector](#page-38-0)

[A Mentioned Class Tables](#page-52-0) 53

[B Upstream Mapping](#page-64-0) 65

[C Splitable Elements in the Scope of this Document](#page-81-0) 82

[D Variation Points in the Scope of this Document](#page-82-0) 83

[E History of Constraints and Specification Items](#page-83-0) 84

[to AUTOSAR Release R20-11](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . 84 [E.1.1 Added Traceables in R20-11](#page-83-2) . . . . . . . . . . . . . . . . . . 84 [E.1.2 Changed Traceables in R20-11](#page-84-0) . . . . . . . . . . . . . . . . . 85 [E.1.3 Deleted Traceables in R20-11](#page-84-1) . . . . . . . . . . . . . . . . . 85 [E.1.4 Added Constraints in R20-11](#page-85-0) . . . . . . . . . . . . . . . . . . 86 [E.1.5 Changed Constraints in R20-11](#page-85-1) . . . . . . . . . . . . . . . . 86 [E.1.6 Deleted Constraints in R20-11](#page-85-2) . . . . . . . . . . . . . . . . . 86

[to AUTOSAR Release R22-11](#page-85-3) . . . . . . . . . . . . . . . . . . . . . . . 86 [E.2.1 Added Traceables in R22-11](#page-85-4) . . . . . . . . . . . . . . . . . . 86 [E.2.2 Changed Traceables in R22-11](#page-86-0) . . . . . . . . . . . . . . . . . 87 [E.2.3 Deleted Traceables in R22-11](#page-86-1) . . . . . . . . . . . . . . . . . 87 [E.2.4 Added Constraints in R22-11](#page-86-2) . . . . . . . . . . . . . . . . . . 87 [E.2.5 Changed Constraints in R22-11](#page-86-3) . . . . . . . . . . . . . . . . 87 [E.2.6 Deleted Constraints in R22-11](#page-86-4) . . . . . . . . . . . . . . . . . 87

[E.1 Constraint and Specification Item History of this document according](#page-83-1)

[E.2 Constraint and Specification Item History of this document according](#page-85-3)

[F Glossary - Terms and Acronyms](#page-87-0) 88

4 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[F.1 Terms](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [F.2 Acronyms](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[B.1 Introduction](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.2 IdsM](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[4.6.5 Mapping of Security Events with Application Context](#page-40-0) . . . . . 41 [4.7 Configuration of an IdsM Instance](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [4.7.1 Attributes of an IdsM Instance](#page-44-0) . . . . . . . . . . . . . . . . . 45 [4.7.1.1 Instance ID of IdsM](#page-44-1) . . . . . . . . . . . . . . . . . . . 45 [4.7.1.2 Timestamp in QSEv messages](#page-45-0) . . . . . . . . . . . . 46 [4.7.1.3 Signature Support in QSEv Messages](#page-45-1) . . . . . . . . 46 [4.7.2 Association of Security Events with an IdsM Instance](#page-47-0) . . . . 48 [4.7.3 Network Configuration of an IdsM instance](#page-48-0) . . . . . . . . . . 49 [4.7.3.1 IdsM Network Configuration on Classic Platform](#page-48-1) . . 49 [4.7.3.2 IdsM Network Configuration on Adaptive Platform](#page-49-0) . . 50 [4.7.4 Block States of an IdsM instance on CP](#page-50-0) . . . . . . . . . . . . 51

[Context](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

**References**

<span id="page-4-1"></span>[2] Diagnostic Extract Template

<span id="page-4-3"></span>[4] Specification of Manifest

<span id="page-4-4"></span>[5] Standardization Template

<span id="page-4-6"></span>[7] Specification of Cryptography

<span id="page-4-8"></span>[9] Generic Structure Template

AUTOSAR\_SWS\_Cryptography

<span id="page-4-2"></span>[3] System Template

<span id="page-4-0"></span>[1] Specification of Intrusion Detection System Manager AUTOSAR\_SWS\_IntrusionDetectionSystemManager

AUTOSAR\_TPS\_DiagnosticExtractTemplate

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-4-7"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-4-5"></span>[6] Standardized M1 Models used for the Definition of AUTOSAR

5 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-5-0"></span>**1 Introduction**

The Security Extract Template (SECXT) is part of the Intrusion Detection System (IDS). The elements of an IDS are described in the document SWS\_IntrusionDetectionSystemManager [\[1\]](#page-4-0). In the context of ECU development projects, the SECXT serves multiple use cases that are described in Chapter

The Intrusion Detection System Manager (IdsM) is a Basic Software module (for the AUTOSAR Classic Platform) or a Platform Service (for the AUTOSAR Adaptive Platform) that collects and centrally aggregates security incidents that possibly result from malicious attacks on the vehicle's software, communications or electronics system. In each of the security relevant ECUs or machines within the vehicle, an instance of the IdSM module or service collects and filters security events (optionally including additional data) in order to store them in a local Security Event Memory (Sem) and/or to forward them over the vehicle network to a central Intrusion Detection System Reporter (IdsR). This IdsR might be, for example, located within a telematics unit enabling it to send security reports and associated data via a cellular network to an OEM's Security Operations Center (SOC). This information is then analyzed by the Security Incident and Event Management (SIEM) and, if necessary, used to develop and decide on appropriate defense or mitigation actions

The SECXT specifies the security events and their properties for a vehicle on system level. Similar to the Diagnostic Extract [\[2\]](#page-4-1), it extends the System Template [\[3\]](#page-4-2) and the Manifest [\[4\]](#page-4-3) to enable a formal exchange of security event definitions among an OEM and its various suppliers. The Security Extract as a specific, "standalone" file for security event definitions is in particular useful in view of the reasonable expectation that new approaches or kinds of attacks are identified after SOP of a vehicle. The resulting new or changed security events lead to an updated SECXT file that can subsequently be deployed onto the affected ECUs or machines of a vehicle together with a software update. Additionally, the SECXT file can potentially be used by the SIEM and SOC to interpret incoming reports of the IdsR instances of the vehicles

To summarize, the Security Extract Template defines a standardized AUTOSAR exchange format for defining security events and their properties. The Security Extract (SECXT) is formalized as an ARXML file and applicable for both the AUTOSAR Adaptive and AUTOSAR Classic Platforms in a way similar to a Diagnostic

6 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-5-1"></span>**1.1 Overview**

to counter the attack.

in field.

Extract file.

[2.](#page-9-0)

<span id="page-6-0"></span>**1.2 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

tool.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-62-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-62-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-53-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

7 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

The headers in the table have the following meaning:

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[5\]](#page-4-4)).

ventions of the standard.

<span id="page-7-0"></span>**1.3 Requirements Tracing**

quirements document.

that fulfill a given requirement.

<span id="page-7-1"></span>**Requirement Description Satisfied by**

Traceability ([\[5\]](#page-4-4)).

guish between class attributes and owned association ends.

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

Requirements against this document are exclusively stated in the corresponding re-

The following table [1.1](#page-7-1) references the requirements specified in the corresponding requirements document and provides information about individual specification items

5

8 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[\[TPS\\_SECXT\\_01002\]](#page-16-3) [\[TPS\\_SECXT\\_01003\]](#page-17-2) [\[TPS\\_SECXT\\_01004\]](#page-17-3) [\[TPS\\_SECXT\\_01040\]](#page-32-0)

<span id="page-7-2"></span>**[RS\_SECXT\_00001]** Definition of Security Events [\[TPS\\_SECXT\\_01000\]](#page-17-1) [\[TPS\\_SECXT\\_01001\]](#page-16-2)

[\[TPS\\_SECXT\\_01008\]](#page-20-1) [\[TPS\\_SECXT\\_01009\]](#page-22-3) [\[TPS\\_SECXT\\_01010\]](#page-23-1) [\[TPS\\_SECXT\\_01011\]](#page-23-2) [\[TPS\\_SECXT\\_01012\]](#page-24-1) [\[TPS\\_SECXT\\_01013\]](#page-25-2) [\[TPS\\_SECXT\\_01019\]](#page-36-1) [\[TPS\\_SECXT\\_01021\]](#page-37-1) [\[TPS\\_SECXT\\_01023\]](#page-39-0) [\[TPS\\_SECXT\\_01025\]](#page-40-1) [\[TPS\\_SECXT\\_01044\]](#page-50-1) [\[TPS\\_SECXT\\_01045\]](#page-22-4) [\[TPS\\_SECXT\\_01046\]](#page-22-5) [\[TPS\\_SECXT\\_01048\]](#page-50-2)

[\[TPS\\_SECXT\\_01014\]](#page-26-1) [\[TPS\\_SECXT\\_01015\]](#page-27-1)

[\[TPS\\_SECXT\\_01016\]](#page-30-1) [\[TPS\\_SECXT\\_01034\]](#page-47-1) [\[TPS\\_SECXT\\_01035\]](#page-47-2) [\[TPS\\_SECXT\\_01036\]](#page-47-3) [\[TPS\\_SECXT\\_01037\]](#page-48-2) [\[TPS\\_SECXT\\_01040\]](#page-32-0)

[\[TPS\\_SECXT\\_01022\]](#page-38-1) [\[TPS\\_SECXT\\_01023\]](#page-39-0)

[\[TPS\\_SECXT\\_01013\]](#page-25-2) [\[TPS\\_SECXT\\_01017\]](#page-33-2)

[\[TPS\\_SECXT\\_01018\]](#page-36-2) [\[TPS\\_SECXT\\_01019\]](#page-36-1) [\[TPS\\_SECXT\\_01020\]](#page-37-2) [\[TPS\\_SECXT\\_01021\]](#page-37-1) [\[TPS\\_SECXT\\_01034\]](#page-47-1) [\[TPS\\_SECXT\\_01035\]](#page-47-2)

[\[TPS\\_SECXT\\_01026\]](#page-42-1) [\[TPS\\_SECXT\\_01027\]](#page-42-2)

[\[TPS\\_SECXT\\_01031\]](#page-45-4) [\[TPS\\_SECXT\\_01032\]](#page-46-0)

[\[TPS\\_SECXT\\_01038\]](#page-48-3) [\[TPS\\_SECXT\\_01039\]](#page-49-1)

[\[TPS\\_SECXT\\_01024\]](#page-40-2) [\[TPS\\_SECXT\\_01025\]](#page-40-1)

[\[TPS\\_SECXT\\_01036\]](#page-47-3)

[\[TPS\\_SECXT\\_01041\]](#page-35-3)

[\[TPS\\_SECXT\\_01005\]](#page-33-3)

[\[TPS\\_SECXT\\_01026\]](#page-42-1)

[\[TPS\\_SECXT\\_01043\]](#page-15-1)

[\[TPS\\_SECXT\\_02000\]](#page-18-4)

[\[TPS\\_SECXT\\_01028\]](#page-44-2)

[\[TPS\\_SECXT\\_01029\]](#page-45-2)

[\[TPS\\_SECXT\\_01033\]](#page-46-1)

[\[TPS\\_SECXT\\_01042\]](#page-35-4)

[\[TPS\\_SECXT\\_01043\]](#page-15-1)

[\[TPS\\_SECXT\\_01043\]](#page-15-1)

[\[TPS\\_SECXT\\_01037\]](#page-48-2)

[\[TPS\\_SECXT\\_01047\]](#page-35-5)

**Table 1.1: RequirementsTracing**

9 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

4

<span id="page-8-4"></span>**[RS\_SECXT\_00002]** Filter Chains for Security Events [\[TPS\\_SECXT\\_01006\]](#page-18-2) [\[TPS\\_SECXT\\_01007\]](#page-18-3)

**Requirement Description Satisfied by**

<span id="page-8-6"></span>**[RS\_SECXT\_00003]** Limitation Filtering for Security Events

<span id="page-8-7"></span>**[RS\_SECXT\_00004]** Association of Security Event with an ECU/Machine

<span id="page-8-13"></span>**[RS\_SECXT\_00005]** Association of Security Event with a

<span id="page-8-9"></span>**[RS\_SECXT\_00006]** Support the Persistent Storage of

<span id="page-8-5"></span>**[RS\_SECXT\_00007]** Definition of Default Reporting Modes for Security Events

<span id="page-8-12"></span>**[RS\_SECXT\_00008]** Association of Security Event with a Platform Module

<span id="page-8-8"></span>**[RS\_SECXT\_00009]** Support optional Context Data for

<span id="page-8-16"></span>**[RS\_SECXT\_00010]** Derivation of related ECU-C

<span id="page-8-2"></span>**[RS\_SECXT\_00011]** Specification of AUTOSAR

<span id="page-8-3"></span>**[RS\_SECXT\_00012]** Pre-Qualification Provision for

<span id="page-8-15"></span>**[RS\_SECXT\_00013]** Optional Configuration of IdsM Instances

<span id="page-8-19"></span>**[RS\_SECXT\_00016]** Optional Configuration of

<span id="page-8-17"></span>**[RS\_SECXT\_00014]** Optional Configuration of Timestamp Provisioning

<span id="page-8-20"></span>**[RS\_SECXT\_00017]** Association of Network Configuration

<span id="page-8-10"></span>**[RS\_SECXT\_00018]** Support definition of Severity Levels

<span id="page-8-0"></span>**[RS\_SECXT\_00019]** Support definition of IDS scope and

definitions

<span id="page-8-14"></span>**[RS\_SECXT\_00021]** Association of Security Event with an Application

<span id="page-8-11"></span>**[RS\_SECXT\_00023]** Definition of Security Sensor ID for a Security Event

<span id="page-8-1"></span>**[RS\_SECXT\_00020]** Support partial and complete

to an IdsM Instance

system boundaries

Communication Bus

Security Events

Security Events

Security Events

Standardized Security Events

<span id="page-8-18"></span>**[RS\_SECXT\_00015]** Configuration of Timestamp Format [\[TPS\\_SECXT\\_01030\]](#page-45-3)

Authentication Provisioning for Security Event Messages

at Mapping of Security Events

exchange of Security Extract

parameters

The Security Extract primarily serves as collection and exchange format for definition of security events and their system-related properties. Additionally, the SECXT can be used to specify instances of the IdsM module and their system-level configura-

The Security Extract Template has been defined in a way that makes it applicable to both the Classic and the Adaptive Platform of AUTOSAR at the same time. That means, the same Security Extract file can contain definitions that can be applied to an IdsM running on Classic Platform as well as on an IdsM running on Adaptive

Furthermore, the SECXT is also used in the context of AUTOSAR standardization as

During the development of an ECU, the security aspects have also to be taken into account due to new legislative regulations ("Cybersecurity Engineering"). This security engineering process is usually carried out in parallel to the functional development process and usually also leads to identification of possible *indicators* for specific threats that, later in the field, shall be identified, filtered and, if necessary, sent as *qualified security events* (QSEv) via the IdsR to a central SIEM for further analysis and handling.

An IdsR, a SIEM or any other entity that needs information about security events can potentially also use Security Extract files as input for configuration of the security

A part of the Intrusion Detection System standardized by AUTOSAR, the Security Extract Template contains additional elements to specify IdsM instances and their system-level properties such as provisioning of timestamp or authentication (i.e. sig-

The standardized security events for a subset of BSW modules (Classic Platform) and Functional Clusters (Adaptive Platform) are defined within the ARXML file AUTOSAR\_MOD\_GeneralDefinition\_SecurityEvents.arxml which is based on the Security Extract Template and distributed as part of

10 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

collection format for the *standardized security events*.

<span id="page-9-1"></span>**2.1 SECXT as Collection and Exchange Format**

<span id="page-9-2"></span>**2.2 SECXT as Configuration Format for IdsM**

<span id="page-9-3"></span>**2.3 SECXT as Standardization Format**

AUTOSAR\_MOD\_GeneralDefinitions.zip.

nature) information in the QSEv messages to be sent to the IdsR.

<span id="page-9-0"></span>**2 Use Cases**

events it needs to handle.

tions.

Platform.

<span id="page-10-0"></span>**3 Conceptual Background**

<span id="page-10-1"></span>**3.1 Main Development Phases for an IDS**

described in Chapter [4.](#page-13-0)

1. Security Analysis phase

3. IDS Deployment phase

4. IDS Operational phase

2. IDS Design phase

for a specific vehicle.

[3.1.](#page-10-2)

In this chapter, further background information on the overall concept of the Security Extract file format is given to create a better basis for understanding the meta-model

Typically, an Intrusion Detection System (IDS) is based on the system parts IdsM, IdsR and the Security Operation Center (SOC) as exemplarily depicted in Figure

<span id="page-10-2"></span>**Figure 3.1: Architecture of a distributed Intrusion Detection System**

The Security Extract Template supports all these four phases and can both be used for specification and exchange of IDS related definitions by and between OEMs and their suppliers. Therefore, a Security Extract file has potentially a high number of release cycles starting with security analysis and ending with "end of support"

11 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

The development of such an IDS can be divided into the following main phases:

<span id="page-11-0"></span>**3.1.1 Security Analysis Phase**

Events.

on the network system.

mentioned in Ch. [2.3\)](#page-9-3).

example above).

<span id="page-11-1"></span>**3.1.2 IDS Design Phase**

and the configuration of filters.

<span id="page-11-2"></span>**3.1.3 IDS Deployment Phase**

In the *Security Analysis* phase, the vehicle's electronics and software system is examined and analyzed by security experts to identify and evaluate potential approaches of attacks on the components of the system that could lead to a security breach. In a second step, based on these potential attack approaches, detectable events that deviate from the normal behavior of the system are identified and defined as Security

One example of such a security event is the failed check of a CRC within a received End-to-End protected network message. While one occurrence of such a CRC failure would be explained by random transmission error (e.g. electromagnetic interference), a high number of reports of this security event within a short time and, in particular, only for a certain kind of network messages would arouse suspicion of a malicious attack

The Security Extract Template supports this phase by formalizing the definition of these security events and their attributes (such as the ID). In addition, AUTOSAR also provides standardized security events in Security Extract format (as already

The *IDS Design* phase distributes, customizes and adapts the generic IDS components towards a concrete vehicle electronics and software system taking into consideration the security events identified in the previous phase. For example, IdsM instances are defined for the relevant ECUs and the respective security events are associated with these IdsM instances together with the definition of filters to prevent, for example, reporting of single and therefore harmless security events (like in the CRC failure

In this phase, the Security Extract Template is enriched with the design decisions such as definition of IdsM instances, the mapping of security events onto them

The *IDS Deployment* phase comprises the realization of the IDS Design from the pre-

This phase is supported by the Security Extract Template through definition of IdsM instance deployment onto specific ECU-HW and the possibility to derive ECU configuration parameters for the IdsM modules on the Classic Platform (i.e. definition

12 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

vious step towards the real system in hardware and software.

of Upstream Mapping rules, see also Ch. [B\)](#page-64-0).

<span id="page-12-0"></span>**3.1.4 IDS Operational Phase**

used by the end customer.

thus new security events.

IdsR.

The *IDS Operational* phase refers to the running IDS in the field when the vehicle is

This phase is still regarded as part of the development process because it typically involves an *IDS update process* to keep the IDS up to date with new versions of application and platform software as well as with newly identified attack approaches and

During the *IDS update process*, Security Extract files can be used to reconfigure the IdsM instances of the IDS and also to make these reconfigurations known to the

This is a notable difference to other AUTOSAR (M2 level) exchange files (e.g. System Description) which usually do not evolve further after the final configuration of the ECU-HW devices of the vehicle has been specified for SOP. On the other hand, the Security Extract file is expected to be maintained and further extended even after SOP of the vehicle it relates to due to its involvement in the *IDS update process*.

13 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-13-0"></span>**4 Description of Security Extract Modeling**

ARElement

ARElement

<span id="page-13-1"></span>**4.1 Overview on Main Model Elements**

IdsDesign

«atpVariation,atpSplitable» +element 0..\*

IdsCommonElement

SecurityEventFilterChain

 -

+filterChain 0..1

 - -

--- 

-

These elements have the following purposes:

[element](#page-15-3) of [IdsDesign](#page-15-2).

the IDS under design and to be implemented.

--

in detail.

ure [4.1.](#page-13-2)

SecurityEventDefinition

In this chapter, the meta-model of the Security Extract Template is described

The Security Extract Template comprises the main elements as shown in Fig-

--- 

-

--  -

 - -

«atpVariation,atpSplitable»

IdsmProperties IdsmInstance SecurityEventContextMapping

+idsmInstance 0..1

«atpVariation,atpSplitable»

<span id="page-13-2"></span>**Figure 4.1: Main model elements of the Security Extract Template**

• The [IdsDesign](#page-15-2) is the "umbrella" meta-class, i.e. the root element that links together all relevant Security Extract elements to form and define the scope of

• The abstract meta-class [IdsCommonElement](#page-59-0) serves as base class for the Security Extract elements. Its only purpose is to be referenced by the single role

• The meta-class [SecurityEventDefinition](#page-16-4) is derived from [IdsCommonEle](#page-59-0)[ment](#page-59-0) and defines a security event together with its general properties. The

14 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

SecurityEventContextMappingBswModule

SecurityEventContextMappingFunctionalCluster

--- 

-

--

SecurityEventContextMappingCommConnector

IdsMapping

 -

 - -

SecurityEventContextMappingApplication

[SecurityEventDefinition](#page-16-4)s can be provided by different parties of a devel-

• [IdsmInstance](#page-43-0) is derived from [IdsCommonElement](#page-59-0) and specifies an instance

• [IdsmProperties](#page-60-0) is derived from [IdsCommonElement](#page-59-0) and provides a container for definition of functional properties related to [IdsmInstance](#page-43-0)s that can be applied in a re-usable manner by respective referencing. One example is the

• [SecurityEventFilterChain](#page-19-0) is derived from [IdsCommonElement](#page-59-0) and defines the applicability and properties of the various kind of filters that can be applied to reported [SecurityEventDefinition](#page-16-4)s. A reported [SecurityEvent-](#page-16-4)[Definition](#page-16-4) that has successfully passed the whole filter chain becomes a *qualified security event* (but is still subject to the limitation filters of the IdsM). A specific [SecurityEventFilterChain](#page-19-0) applies to a specific collection of [Securi-](#page-16-4)

• The abstract meta-class [IdsMapping](#page-59-1) is derived from [IdsCommonElement](#page-59-0) and serves as base class for [SecurityEventContextMapping](#page-31-0) and possible addi-

• The abstract meta-class [SecurityEventContextMapping](#page-31-0) derived from [IdsMapping](#page-59-1) serves as base class for the various context dependent mapping definition elements for security events. Its only purpose is to be included into an [IdsDesign](#page-15-2) by being referenced in the role [element](#page-15-3). The following concrete

**–** [SecurityEventContextMappingBswModule](#page-37-3) maps [SecurityEvent-](#page-16-4)[Definition](#page-16-4)s to an [IdsmInstance](#page-43-0) defining the executional context of

**–** [SecurityEventContextMappingFunctionalCluster](#page-38-2) maps [Secu](#page-16-4)[rityEventDefinition](#page-16-4)s to an [IdsmInstance](#page-43-0) defining the executional

**–** [SecurityEventContextMappingCommConnector](#page-39-1) maps [Securi](#page-16-4)[tyEventDefinition](#page-16-4)s to an [IdsmInstance](#page-43-0) defining the executional context of their occurrence in relation to a [CommunicationConnector](#page-54-0).

**–** [SecurityEventContextMappingApplication](#page-41-0) maps [Securi](#page-16-4)[tyEventDefinition](#page-16-4)s to an [IdsmInstance](#page-43-0) defining the executional

15 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

meta-classes are derived from [SecurityEventContextMapping](#page-31-0):

context of their occurrence within a functional cluster.

context of their occurrence within application software.

of the IdsM together with its system-level configuration parameters.

limitation of network bandwidth created by an IdsM instance.

[tyEventDefinition](#page-16-4)s as defined by mapping (see Ch. [4.4.1\)](#page-18-1).

tional mapping classes in future releases.

their occurrence within a BSW module.

opment project in multiple Security Extract files.

<span id="page-15-1"></span>**[TPS\_SECXT\_01043]**{DRAFT} **Semantics of [IdsDesign](#page-15-2)** dThe meta-class [IdsDe](#page-15-2)[sign](#page-15-2) represents a structural container that defines the scope (and thus the system boundaries) of an IDS design and implementation by linking together (through the references in the role [element](#page-15-3) all relevant Security Extract elements.c*[\(RS\\_SECXT\\_00019,](#page-8-0)*

The [IdsDesign](#page-15-2) linking together all relevant Security Extract elements is depicted in

*Note* This meta-class represents the root element of a SecurityExtract file for IDS development. It defines the

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-15-3"></span>element [IdsCommonElement](#page-59-0) \* ref This reference includes an element with IDS related

**Table 4.1: IdsDesign**

Please note that the meta-classes directly referenced by [IdsDesign](#page-15-2) also inherit from the generic abstract meta-class [ARElement](#page-52-1) and are thus allowed to be instantiated in a self-contained way within any [ARPackage](#page-52-2). This modeling enables the definition and exchange of Security Extract content that is not yet associated with a concrete [Ids-](#page-15-2)[Design](#page-15-2) (e.g. [SecurityEventDefinition](#page-16-4)s related only to a specific functionality as contribution to an IDS under development). One example of such Security Extract content not related to a concrete [IdsDesign](#page-15-2) is the specification of the *AUTOSAR*

16 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-15-2"></span>scope of an IDS to be designed and implemented by referencing all SecurityExtract meta-classes that

**Tags:**

definitions into the IdsDesign.

atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=element.idsCommonElement, element.variationPoint.shortLabel

vh.latestBindingTime=systemDesignTime

<span id="page-15-0"></span>**4.2 IdsDesign**

Figure [4.1.](#page-13-2)

*Class* **IdsDesign**

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*[RS\\_SECXT\\_00020,](#page-8-1) [RS\\_SECXT\\_00011\)](#page-8-2)*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

atp.recommendedPackage=IdsDesigns

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Element*, *[Referrable](#page-62-1)*

need to be included into the IDS development process.

*Standardized Security Events* inside the general definitions [\[6\]](#page-4-5).

MultilanguageReferrable Identifiable

MultiLanguageOverviewParagraph

Name for the SecurityEventDefinition in case there is a

the defined security event. The identification shall be

atp.Splitkey=eventSymbolName.shortName

unique within the scope of the IDS. **Tags:**atp.Status=candidate

+desc 0..1

<span id="page-16-0"></span>**4.3 Definition of Security Event**

SecurityEventDefinition + id: PositiveInteger [0..1]

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

atp.Status=candidate

<span id="page-16-1"></span>**4.3.1 Properties of a Security Event**

EventName as its [shortName](#page-62-2).c*[\(RS\\_SECXT\\_00001\)](#page-7-2)*

the IdsM.c*[\(RS\\_SECXT\\_00001\)](#page-7-2)*

*Class* **SecurityEventDefinition**

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-16-5"></span>eventSymbol Name

<span id="page-16-2"></span>**[TPS\_SECXT\_01001]**{DRAFT} **Semantics of [SecurityEventDefinition](#page-16-4)** dA [Se](#page-16-4)[curityEventDefinition](#page-16-4) represents the atomic unit of a security-related event with pre-defined properties that is reported by security sensors and further processed by

0..1

**Figure 4.2: Modeling of [SecurityEventDefinition](#page-16-4)**

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-16-6"></span>id PositiveInteger 0..1 attr This attribute represents the numerical identification of

**Table 4.2: SecurityEventDefinition**

<span id="page-16-3"></span>**[TPS\_SECXT\_01002]**{DRAFT}**EventName of [SecurityEventDefinition](#page-16-4)** dA [Se](#page-16-4)[curityEventDefinition](#page-16-4) shall be named and referred to by a symbolic EventName composed of upper-case letters and underscore characters with an abbreviated prefix indicating the source BSW module (Classic Platform) or source functional cluster (Adaptive Platform) of the security event (e.g. KEYM\_CERTIFICATE\_FAILED). In a Security Extract, an instance of a [SecurityEventDefinition](#page-16-4) shall use this

17 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

PackageableElement

ImplementationProps SymbolProps

[SymbolProps](#page-63-0) 0..1 aggr This aggregation defines optionally an alternative Event

**Tags:**

collision of shortNames. **Stereotypes:** atpSplitable

atp.Status=candidate

IdsCommonElement ARElement CollectableElement

<span id="page-16-4"></span>«atpSplitable» +eventSymbolName

*Note* This meta-class defines a security-related event as part of the intrusion detection system.

atp.recommendedPackage=SecurityEventDefinitions

<span id="page-17-1"></span>**[TPS\_SECXT\_01000]**{DRAFT} **Alternative EventName of [SecurityEventDefi](#page-16-4)[nition](#page-16-4)** dIf [SecurityEventDefinition](#page-16-4)s from different sources are merged and a collision of their [shortName](#page-62-2)s is detected, then the aggregated [SymbolProps](#page-63-0) (in the role [eventSymbolName](#page-16-5)) shall be used to define an alternative EventName for the colliding [SecurityEventDefinition](#page-16-4). The EventName defined through the role [eventSymbolName](#page-16-5) takes precedence over the EventName defined by the [short-](#page-62-2)

An instance of [SecurityEventDefinition](#page-16-4) needs to be uniquely identifiable (i.e.

<span id="page-17-2"></span>**[TPS\_SECXT\_01003]**{DRAFT} **Semantics of attribute [SecurityEventDefini](#page-16-4)[tion](#page-16-4).[id](#page-16-6)** dThe attribute [id](#page-16-6) shall define the numerical value of the [SecurityEvent-](#page-16-4)[Definition](#page-16-4) for external identification (i.e. outside the IdsM instance).c*[\(RS\\_SECXT\\_-](#page-7-2)*

<span id="page-17-4"></span>**[constr\_5600]**{DRAFT} **Valid interval for attribute [SecurityEventDefinition](#page-16-4)[.](#page-16-6) [id](#page-16-6)** dThe valid interval for attribute [SecurityEventDefinition](#page-16-4).[id](#page-16-6) is 0..65535.c*()*

<span id="page-17-5"></span>**[constr\_5601]**{DRAFT} **Uniqueness of [SecurityEventDefinition](#page-16-4).[id](#page-16-6)** dWithin the scope of an IDS, i.e. for all [SecurityEventDefinition](#page-16-4)s referenced by the same [IdsDesign](#page-15-2), there shall be no attribute [id](#page-16-6) of any other [SecurityEventDefi-](#page-16-4)

<span id="page-17-3"></span>**[TPS\_SECXT\_01004]**{DRAFT} **Textual description of [SecurityEventDefini](#page-16-4)[tion](#page-16-4)** dThe [MultiLanguageOverviewParagraph](#page-61-0) aggregated in the role [desc](#page-58-0) by a [SecurityEventDefinition](#page-16-4) shall be used for a brief textual description of the

These brief textual descriptions of [SecurityEventDefinition](#page-16-4)s can be collected,

Additionally to the general properties of a [SecurityEventDefinition](#page-16-4) described in Ch. [4.3.1,](#page-16-1) there are additional properties of a [SecurityEventDefinition](#page-16-4) that can only be defined in the concrete context of its use, i.e. in particular, when its mapping to an [IdsmInstance](#page-43-0) has been defined (see Ch. [4.6\)](#page-29-0). The additional properties of a [SecurityEventDefinition](#page-16-4) that are dependent on its mapping are defined by the meta-class [SecurityEventContextProps](#page-32-1) and described in detail in Ch. [4.6.1.](#page-30-0)

18 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[Name](#page-62-2).c*[\(RS\\_SECXT\\_00001\)](#page-7-2)*

within an IDS scope) by its [id](#page-16-6):

[nition](#page-16-4) that has the same value.c*()*

security event.c*[\(RS\\_SECXT\\_00001\)](#page-7-2)*

<span id="page-17-0"></span>**4.3.2 Attributes of Mapped Security Events**

for example, into overview tables.

*[00001\)](#page-7-2)*

<span id="page-18-0"></span>**4.4 Filtering of Security Events**

• Filter chain (see Chapter [4.4.1\)](#page-18-1)

• Limitation filters (see Chapter [4.5\)](#page-25-1)

all its [SecurityEventDefinition](#page-16-4)s.

These condition checks are performed in sequence as follows:

• Default reporting mode (see Chapter [4.6.1.2\)](#page-33-1)

reduce possible high rates of incoming security events:

events with an empty filter chain.c*[\(RS\\_SECXT\\_00012\)](#page-8-3)*

<span id="page-18-1"></span>**4.4.1 Overview on SecurityEventFilterChain**

gorithms whether this algorithm

• shall not be applied.

*[SECXT\\_00002\)](#page-8-4)*

qualified.

In general, reported security events do not immediately become qualified security events but need to pass a set of well-defined condition checks in order to become

After qualified security events have successfully passed these security event specific filters, additional filters that are generic for an IdsM Instance are applied in order to

The reporting mode and filter chain checks (the first two steps documented above) are modeled around the abstract meta-class [SecurityEventContextMapping](#page-31-0) affecting only the referenced [SecurityEventDefinition](#page-16-4)s while the limitation filters (the third step) are modeled separately because it applies to the whole IdsM Instance with

<span id="page-18-4"></span>**[TPS\_SECXT\_02000]**{DRAFT} **Definition of pre-qualified security events** dPrequalified security events - which are, for example, reported by a smart security sensor (i.e. with advanced detecting and processing capabilities) and to be immediately processed by the IdsM Instance as qualified security events - shall be defined as security

Please note that these pre-qualified security events are still subject to limitation filters.

A [SecurityEventFilterChain](#page-19-0) contains the definitions of filtering algorithms that can be applied in a standardized order towards the occurrence of a security event.

<span id="page-18-2"></span>**[TPS\_SECXT\_01006]**{DRAFT} **Filtering Semantics of [SecurityEventFilter-](#page-19-0)[Chain](#page-19-0)** dA [SecurityEventFilterChain](#page-19-0) defines for each of the contained filter al-

The order of application of the contained filter algorithms is standardized.c*[\(RS\\_-](#page-8-4)*

<span id="page-18-3"></span>**[TPS\_SECXT\_01007]**{DRAFT} **Applicability of [SecurityEventFilterChain](#page-19-0) towards [SecurityEventDefinition](#page-16-4)s** dA specific [SecurityEventFilterChain](#page-19-0)

19 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

• shall be applied with the specified filter algorithm parameters or

Identifiable

IdsCommonElement

«enumeration» SecurityEventReportingModeEnum

AbstractSecurityEventFilter

«enumeration» SecurityEventContextDataSourceEnum

 useFirstContextData useLastContextData

SecurityEventDefinition + id: PositiveInteger [0..1]

> off brief detailed briefBypassingFilters detailedBypassingFilters

Identifiable

0..1 aggr This aggregation represents the aggregation filter in the

0..1 aggr This aggregation represents the sampling filter in the filter

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

+securityEvent 0..1

«atpVariation,atpSplitable»

SecurityEventContextProps

<span id="page-19-0"></span>SecurityEventReportingModeEnum [0..1] + persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEvery

filter chain.

chain.

chain.

+ defaultReportingMode:

**Figure 4.3: Modeling of [SecurityEventFilterChain](#page-19-0)**

*Note* This meta-class represents a configurable chain of filters used to qualify security events. The different

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-19-2"></span>state [SecurityEventStateFilter](#page-21-0) 0..1 aggr This aggregation represents the state filter in the event

5

20 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

NFilter, SecurityEventAggregationFilter, SecurityEventThresholdFilter.

 -

 - -

shall only be applied to those [SecurityEventDefinition](#page-16-4)s to which this [Securi](#page-19-0)[tyEventFilterChain](#page-19-0) is mapped by derived meta-classes of the abstract meta-class

Figure [4.3](#page-19-1) shows an overview on the modeling of the filter chain for security events.

SecurityEventOneEveryNFilter

SecurityEventAggregationFilter

SecurityEventThresholdFilter

SecurityEventContextDataSourceEnum [0..1] + minimumIntervalLength: TimeValue [0..1]

> ---

-

--

0..\*

+ n: PositiveInteger [0..1]

+ contextDataSource:

+ intervalLength: TimeValue [0..1] + thresholdNumber: PositiveInteger [0..1]

[SecurityEventContextMapping](#page-31-0).c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

This mapping is described in detail in Chapter [4.6.](#page-29-0)

+state 0..1

+oneEveryN 0..1

+aggregation 0..1

> +threshold 0..1

SecurityEventFilterChain

IdsMapping

*Class* **SecurityEventFilterChain**

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-19-3"></span>oneEveryN [SecurityEventOneEvery](#page-23-4) [NFilter](#page-23-4)

aggregation [SecurityEvent](#page-23-3)

--- 

-

--

SecurityEventContextMapping

«atpVariation,atpSplitable»

+filterChain 0..1

SecurityEventStateFilter IdsCommonElement

 -

<span id="page-19-1"></span>«atpVariation,atpSplitable»

+mappedSecurityEvent

 - -

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SecurityFilterChains

atp.Status=candidate

<span id="page-19-4"></span>[AggregationFilter](#page-23-3)

0..1 aggr This aggregation represents the threshold filter in the filter

**Tags:**atp.Status=candidate

4

<span id="page-20-2"></span>**Table 4.3: SecurityEventFilterChain**

Note: [AbstractSecurityEventFilter](#page-20-2) serves as abstract meta-class from which concrete meta-classes that represent well-defined filter algorithms are derived. These

*Subclasses* [SecurityEventAggregationFilter,](#page-23-3) [SecurityEventOneEveryNFilter,](#page-23-4) [SecurityEventStateFilter,](#page-21-0) [SecurityEvent](#page-25-3)

**Table 4.4: AbstractSecurityEventFilter**

<span id="page-20-1"></span>**[TPS\_SECXT\_01008]**{DRAFT} **Semantics of [SecurityEventStateFilter](#page-21-0)** dThe [SecurityEventStateFilter](#page-21-0) defines a blocking filter of functionality "State Filter" and is applicable to both the Classic and Adaptive Platform. If any of the referenced states (respectively for CP and AP) is active, then the reported [SecurityEventDef](#page-16-4)[inition](#page-16-4) shall be discarded by the IdsM. For the Classic Platform, the possible active states are referenced by [blockIfStateActiveCp](#page-22-6). For the Adaptive Platform, the possible active states are referenced by [blockIfStateActiveAp](#page-21-1).c*[\(RS\\_SECXT\\_-](#page-8-4)*

Please note that the state machines which indicate the currently active state are de-

**[constr\_5613]**{DRAFT} **Unambiguous definition of [SecurityEventStateFilter](#page-21-0) for CP or AP** dFor [SecurityEventStateFilter](#page-21-0), either the references in the role [blockIfStateActiveCp](#page-22-6) or the references in the role [blockIfStateActiveAp](#page-21-1) shall be defined in order to ensure the unambiguous applicability of the [Securi-](#page-21-0)

**[constr\_5615]**{DRAFT} **Restriction of [SecurityEventStateFilter](#page-21-0) referencing [BlockState](#page-51-0)s on CP** dFor a [SecurityEventStateFilter](#page-21-0) on the Classic Platform, the references in the role [blockIfStateActiveCp](#page-22-6) shall only reference those [BlockState](#page-51-0)s that are aggregated in the role [blockState](#page-43-1) by the [IdsmInstance](#page-43-0)

21 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[tyEventStateFilter](#page-21-0) towards the Classic or the Adaptive Platform.c*()*

chain.

<span id="page-20-3"></span>*Class* **SecurityEventFilterChain** threshold [SecurityEventThreshold](#page-25-3) [Filter](#page-25-3)

well-defined filters contribute to the filter chain.

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=candidate

*Note* This meta-class acts as a base class for security event filters.

*Base ARObject*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

fined differently for the Classic and the Adaptive Platform.

*Class AbstractSecurityEventFilter* (abstract)

[ThresholdFilter](#page-25-3)

<span id="page-20-0"></span>**4.4.2 SecurityEventStateFilter**

*[00002\)](#page-8-4)*

AbstractSecurityEventFilter

FunctionGroupStateInFunctionGroupSetInstanceRef

the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the machine is in one of the block listed states, the IdsM shall discard the reported

**InstanceRef implemented by:**FunctionGroupStateIn

AtpInstanceRef

which is mapped (by [SecurityEventContextMapping](#page-31-0)) to that [SecurityEvent-](#page-19-0)

In other words, a [SecurityEventStateFilter](#page-21-0) on Classic Platform shall not reference a [BlockState](#page-51-0) in the role [blockIfStateActiveCp](#page-22-6) if this [BlockState](#page-51-0) does not belong to the [IdsmInstance](#page-43-0) to which the [SecurityEventStateFilter](#page-21-0) applies to (by mapping through the enclosing [SecurityEventFilterChain](#page-19-0) and [Se-](#page-31-0)

Please note that [SecurityEventContextMapping](#page-31-0) additionally defines [mappedSe](#page-31-1)[curityEvent](#page-31-1)s. That means that on a given [IdsmInstance](#page-43-0), a [SecurityEvent-](#page-16-4)[Definition](#page-16-4) is always associated (through [SecurityEventContextMapping](#page-31-0)) with none or one specific [SecurityEventFilterChain](#page-19-0). In the latter case, if [Securi](#page-21-0)[tyEventStateFilter](#page-21-0) is part of the [SecurityEventFilterChain](#page-19-0), the [Securi](#page-16-4)[tyEventDefinition](#page-16-4) is in the end mapped to a possibly distinct set of [BlockState](#page-51-0)s with any of these [BlockState](#page-51-0)s - when active - leading to the dropping of the [Secu-](#page-16-4)

SecurityEventStateFilter

**Figure 4.4: Modeling overview of the [SecurityEventStateFilter](#page-21-0)**

*Note* This meta-class represents the configuration of a state filter for security events. The referenced states

5

22 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Base ARObject*, *[AbstractSecurityEventFilter](#page-20-2)*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on whether the IdsM instance runs on the Classic or the Adaptive

ModeDeclaration \* iref For the AP, this reference defines the machine states of

security event.

**Tags:**atp.Status=candidate

FunctionGroupSetInstanceRef

AtpStructureElement Identifiable

«instanceRef» +blockIfStateActiveCp 0..\* +blockIfStateActiveAp 0..\* +blockIfStateActiveAp 0..\*

> <span id="page-21-0"></span>ModeDeclaration + value: PositiveInteger [0..1]

[FilterChain](#page-19-0) of which the [SecurityEventStateFilter](#page-21-0) is part of.c*()*

[curityEventContextMapping](#page-31-0)).

Identifiable

*Class* **SecurityEventStateFilter**

Platform).

*Aggregated by* [SecurityEventFilterChain.](#page-19-0)[state](#page-19-2)

<span id="page-21-1"></span>blockIfState ActiveAp

BlockState

[rityEventDefinition](#page-16-4) during filter evaluation.

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the currently active block state in the IdsM is one of the referenced block listed states, the IdsM shall

discard the reported security event.

**Tags:**atp.Status=candidate

4

**Table 4.5: SecurityEventStateFilter**

<span id="page-22-4"></span>**[TPS\_SECXT\_01045]**{DRAFT} **Semantics of [SecurityEventStateFilter](#page-21-0) for CP** dFor the Classic Platform, if a [SecurityEventDefinition](#page-16-4), that is mapped to the [SecurityEventFilterChain](#page-19-0) to which the [SecurityEventStateFilter](#page-21-0) belongs to, is reported to the IdsM when the currently active [BlockState](#page-51-0) in the IdsM matches one of the [BlockState](#page-51-0)s referenced in the role [blockIfStateAc](#page-22-6)[tiveCp](#page-22-6), then the IdsM shall discard the reported [SecurityEventDefinition](#page-16-4).c

<span id="page-22-5"></span>**[TPS\_SECXT\_01046]**{DRAFT}**Semantics of [SecurityEventStateFilter](#page-21-0) for AP** dFor the Adaptive Platform, if a [SecurityEventDefinition](#page-16-4), that is mapped to the [SecurityEventFilterChain](#page-19-0) to which the [SecurityEventStateFilter](#page-21-0) belongs to, is reported to the IdsM when the currently active machine state matches one of the machine states referenced in the role [blockIfStateActiveAp](#page-21-1), then the IdsM

<span id="page-22-3"></span>**[TPS\_SECXT\_01009]**{DRAFT} **Semantics of [SecurityEventOneEveryNFilter](#page-23-4)** d[SecurityEventOneEveryNFilter](#page-23-4) defines a sampling filter of functionality "Forward Every Nth" with N being defined by the attribute [n](#page-23-5). Every [n](#page-23-5)'th security event

<span id="page-22-7"></span>**[constr\_5602]**{DRAFT} **Valid interval for attribute [SecurityEventOneEveryN-](#page-23-4)[Filter](#page-23-4).[n](#page-23-5)** dThe valid interval for attribute [SecurityEventOneEveryNFilter](#page-23-4).[n](#page-23-5) is

23 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

shall discard the reported [SecurityEventDefinition](#page-16-4).c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

<span id="page-22-0"></span>**4.4.2.1 SecurityEventStateFilter for the Classic Platform**

<span id="page-22-1"></span>**4.4.2.2 SecurityEventStateFilter for the Adaptive Platform**

passes this filter further down the filter chain.c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

[BlockState](#page-51-0) \* ref For the CP, this reference defines the states of the block

*Class* **SecurityEventStateFilter**

<span id="page-22-6"></span>blockIfState ActiveCp

*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

1..65535.c*()*

<span id="page-22-2"></span>**4.4.3 SecurityEventOneEveryNFilter**

filter, i.e. it configures the parameter "n" that controls how many events (n-1) shall be dropped after a sampled event

until a new sample is created. **Tags:**atp.Status=candidate

*Class* **SecurityEventOneEveryNFilter**

<span id="page-23-4"></span>security events.

*Aggregated by* [SecurityEventFilterChain.](#page-19-0)[oneEveryN](#page-19-3)

<span id="page-23-0"></span>**4.4.4 SecurityEventAggregationFilter**

event.c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

*Class* **SecurityEventAggregationFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-19-0)[aggregation](#page-19-4)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

further down the filter chain.c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for

<span id="page-23-5"></span>n PositiveInteger 0..1 attr This attribute represents the configuration of the sampling

**Table 4.6: SecurityEventOneEveryNFilter**

<span id="page-23-1"></span>**[TPS\_SECXT\_01010]**{DRAFT} **Semantics of [SecurityEventAggregationFil](#page-23-3)[ter](#page-23-3)** d[SecurityEventAggregationFilter](#page-23-3) defines an accumulating filter of functionality "aggregation filter". It counts for each consecutive time interval [minimu](#page-24-2)[mIntervalLength](#page-24-2) the number of occurrences of the specific [SecurityEventDef](#page-16-4)[inition](#page-16-4). If at the end of a time interval this number is greater than zero, the resulting aggregated security event containing this number and optional context data is passed

<span id="page-23-6"></span>**[constr\_5603]**{DRAFT} **Valid interval for attribute [SecurityEventAggregation-](#page-23-3)[Filter](#page-23-3).[minimumIntervalLength](#page-24-2)** dThe valid interval for attribute [SecurityEven-](#page-23-3)

<span id="page-23-2"></span>**[TPS\_SECXT\_01011]**{DRAFT} **Semantics of attribute [SecurityEventAggrega](#page-23-3)[tionFilter](#page-23-3).[contextDataSource](#page-24-3)** dThe attribute [contextDataSource](#page-24-3) defines whether - in case the qualifying condition of the [SecurityEventAggregationFil](#page-23-3)[ter](#page-23-3) is met - the context data of the first or of the last reported [SecurityEventDefi](#page-16-4)[nition](#page-16-4) within that time interval shall be attached to the resulting aggregated security

*Note* This meta-class represents the aggregation filter that aggregates all security events occurring within a

<span id="page-23-3"></span>5

24 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

configured time frame into one (i.e. the last reported) security event.

*Base ARObject*, *[AbstractSecurityEventFilter](#page-20-2)*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

[tAggregationFilter](#page-23-3).[minimumIntervalLength](#page-24-2) is ]0..INF[ seconds.c*()*

*Base ARObject*, *[AbstractSecurityEventFilter](#page-20-2)*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

0..1 attr This attributes defines whether the context data of the first

the resulting qualified security event.

<span id="page-24-4"></span>**Tags:**atp.Status=candidate

or last time-aggregated security event shall be used for

time window in seconds for the aggregation filter.

4

**Table 4.7: SecurityEventAggregationFilter**

*Note* This enumeration controls the elements used to creating the resulting qualified security event

<span id="page-24-2"></span>TimeValue 0..1 attr This attribute represents the configuration of the minimum

Context data of first received security event shall be used for resulting qualified security event.

Context data of last received security event shall be used for resulting qualified security event.

**Table 4.8: SecurityEventContextDataSourceEnum**

<span id="page-24-1"></span>**[TPS\_SECXT\_01012]**{DRAFT} **Semantics of [SecurityEventThresholdFilter](#page-25-3)** d[SecurityEventThresholdFilter](#page-25-3) defines an accumulating filter of functionality "threshold filter". It discards for each consecutive time interval [intervalLength](#page-25-4) the first [thresholdNumber](#page-25-5)-1 occurrences of the specific [SecurityEventDefinition](#page-16-4). All subsequently reported security events within the same time interval are passed

<span id="page-24-5"></span>**[constr\_5604]**{DRAFT} **Valid interval for attribute [SecurityEventThreshold-](#page-25-3)[Filter](#page-25-3).[intervalLength](#page-25-4)** dThe valid interval for attribute [SecurityEventThresh-](#page-25-3)

<span id="page-24-6"></span>**[constr\_5605]**{DRAFT} **Valid interval for attribute [SecurityEventThresh](#page-25-3)[oldFilter](#page-25-3).[thresholdNumber](#page-25-5)** dThe valid interval for attribute [SecurityEvent-](#page-25-3)

25 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Class* **SecurityEventAggregationFilter**

[SecurityEventContext](#page-24-4) [DataSourceEnum](#page-24-4)

*Enumeration* **SecurityEventContextDataSourceEnum**

*Literal Description*

**Tags:**

**Tags:**

<span id="page-24-0"></span>**4.4.5 SecurityEventThresholdFilter**

further down the filter chain.c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

[oldFilter](#page-25-3).[intervalLength](#page-25-4) is ]0..INF[ seconds.c*()*

[ThresholdFilter](#page-25-3).[thresholdNumber](#page-25-5) is 1..INF[.c*()*

useFirstContext

useLastContext

Data

Data

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate *Aggregated by* [SecurityEventAggregationFilter.](#page-23-3)[contextDataSource](#page-24-3)

> atp.EnumerationLiteralIndex=0 atp.Status=candidate

> atp.EnumerationLiteralIndex=1 atp.Status=candidate

<span id="page-24-3"></span>contextData Source

minimum IntervalLength

*Class* **SecurityEventThresholdFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-19-0)[threshold](#page-20-3)

*[SECXT\\_00002,](#page-8-4) [RS\\_SECXT\\_00007\)](#page-8-5)*

<span id="page-25-1"></span>**4.5 Limitation Filters**

the network. Please refer to Chapter [4.5.](#page-25-1)

network communication in a negative way.

with [SecurityEventDefinition](#page-16-4)s.

Figure [4.5.](#page-26-2)

<span id="page-25-5"></span>threshold Number

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

the configured time interval) pass the filter.

<span id="page-25-0"></span>**4.4.6 Final Qualification of a reported Security Event**

*Note* This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable

intervalLength TimeValue 0..1 attr This attribute configures the time interval in seconds for

**Table 4.9: SecurityEventThresholdFilter**

<span id="page-25-2"></span>**[TPS\_SECXT\_01013]**{DRAFT} **Final Qualification of a [SecurityEventDefini](#page-16-4)[tion](#page-16-4)** dA reported [SecurityEventDefinition](#page-16-4) that is not blocked by the [default-](#page-32-2)[ReportingMode](#page-32-2) and that has successfully passed all filters of a [SecurityEvent-](#page-19-0)[FilterChain](#page-19-0) as configured becomes a **qualified security event (QSEv)**.c*[\(RS\\_-](#page-8-4)*

Note: This QSEv is still subject to limitation filtering (if configured) before it is sent onto

Security events might occur in high numbers within a short time. Therefore, limitation filters can be applied if the network bandwidth for sending qualified security event (QSEv) messages needs to be limited in order to not significantly affect the remaining

Since the properties of the limitation filters usually need to be defined dependent on the network connection properties of the ECU on which the IdsM instance runs, the specifically configured limitation filters are associated with an [IdsmInstance](#page-43-0) and not

Therefore, the meta-classes representing the limitation filter, [IdsmRateLimitation](#page-27-2) and [IdsmTrafficLimitation](#page-27-3), are aggregated by [IdsmProperties](#page-60-0) as shown in

26 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Base ARObject*, *[AbstractSecurityEventFilter](#page-20-2)*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

<span id="page-25-3"></span>time interval) a configurable number of security events . All subsequently arriving security events (within

<span id="page-25-4"></span>PositiveInteger 0..1 attr This attribute configures the threshold number, i.e. how

one threshold filter operation. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

many security events in the configured time frame are dropped before subsequent events start to pass the filter.

An [IdsmInstance](#page-43-0) can use specific [IdsmRateLimitation](#page-27-2) and/or [IdsmTraffi](#page-27-3)[cLimitation](#page-27-3) filters by referencing one or both of them in the role [rateLimita-](#page-43-2)

IdsmProperties

AbstractSecurityIdsmInstanceFilter

IdsmInstance

**Figure 4.5: Modeling overview on [IdsmProperties](#page-60-0) with filters [IdsmRateLimitation](#page-27-2)**

<span id="page-26-1"></span>**[TPS\_SECXT\_01014]**{DRAFT} **Semantics of [IdsmRateLimitation](#page-27-2)** d[IdsmRate-](#page-27-2)[Limitation](#page-27-2) defines a rate limitation filter. During each consecutive time interval [timeInterval](#page-27-4), when the accumulated number of sent QSEv messages exceeds [maxEventsInInterval](#page-27-5) then all subsequent QSEv messages within the same time

<span id="page-26-3"></span>**[constr\_5606]**{DRAFT} **Valid interval for attribute [IdsmRateLimitation](#page-27-2)[.](#page-27-4) [timeInterval](#page-27-4)** dThe valid interval for attribute [IdsmRateLimitation](#page-27-2).[timeInter-](#page-27-4)

<span id="page-26-4"></span>**[constr\_5607]**{DRAFT} **Valid interval for attribute [IdsmRateLimitation](#page-27-2).[max-](#page-27-5)[EventsInInterval](#page-27-5)** dThe valid interval for attribute [IdsmRateLimitation](#page-27-2).[max-](#page-27-5)

27 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

interval are not sent onto the network but discarded.c*[\(RS\\_SECXT\\_00003\)](#page-8-6)*

--- 

-

--

IdsmRateLimitation + maxEventsInInterval: PositiveInteger

+rateLimitationFilter 0..\*

+rateLimitationFilter 0..1

IdsCommonElement

«atpVariation,atpSplitable»

IdsCommonElement

+ timeInterval: Float

 -

 - -

Identifiable

[tionFilter](#page-43-2) or [trafficLimitationFilter](#page-44-3), respectively.

IdsmTrafficLimitation + maxBytesInInterval: PositiveInteger [0..1]

«atpVariation,atpSplitable»

<span id="page-26-2"></span>+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

+ timeInterval: Float [0..1]

+trafficLimitationFilter 0..\*

+trafficLimitationFilter 0..1

**and [IdsmTrafficLimitation](#page-27-3)**

<span id="page-26-0"></span>**4.5.1 Rate Limitation Filter**

[val](#page-27-4) is 0..65535 seconds.c*()*

[EventsInInterval](#page-27-5) is 0..(2<sup>64</sup> − 1).c*()*

security events if the number of all processed security events exceeds the threshold in the respective time

seconds for dropping security events if the number of all processed security events exceeds the configurable threshold within the respective time interval.

*Class* **IdsmRateLimitation**

<span id="page-27-5"></span>maxEventsIn Interval

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [IdsmProperties.](#page-60-0)[rateLimitationFilter](#page-60-1)

<span id="page-27-0"></span>**4.5.2 Traffic Limitation Filter**

[terval](#page-28-0) is 0..65535 seconds.c*()*

*Class* **IdsmTrafficLimitation**

[maxBytesInInterval](#page-28-1) is 0..(2<sup>64</sup> − 1).c*()*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [IdsmProperties.](#page-60-0)[trafficLimitationFilter](#page-60-2)

window is greater than a configurable threshold.

*Note* This meta-class represents the configuration of a rate limitation filter for security events. This means that

<span id="page-27-4"></span>timeInterval Float 1 attr This attribute configures the length of the time interval in

**Table 4.10: IdsmRateLimitation**

<span id="page-27-1"></span>**[TPS\_SECXT\_01015]**{DRAFT} **Semantics of [IdsmTrafficLimitation](#page-27-3)** d[Idsm-](#page-27-3)[TrafficLimitation](#page-27-3) defines a traffic limitation filter. During each consecutive time interval [timeInterval](#page-28-0), when the accumulated size of sent QSEv messages exceeds [maxBytesInInterval](#page-28-1) then all subsequent QSEv messages within the same time in-

<span id="page-27-6"></span>**[constr\_5608]**{DRAFT} **Valid interval for attribute [IdsmTrafficLimitation](#page-27-3)[.](#page-28-0) [timeInterval](#page-28-0)** dThe valid interval for attribute [IdsmTrafficLimitation](#page-27-3).[timeIn-](#page-28-0)

<span id="page-27-7"></span>**[constr\_5609]**{DRAFT} **Valid interval for attribute [IdsmTrafficLimitation](#page-27-3)[.](#page-28-1) [maxBytesInInterval](#page-28-1)** dThe valid interval for attribute [IdsmTrafficLimitation](#page-27-3)[.](#page-28-1)

*Note* This meta-class represents the configuration of a traffic limitation filter for Security Events. This means

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

processed within a configurable time window is greater than a configurable threshold.

5

28 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-27-3"></span>that security events are dropped if the size (in terms of bandwidth) of security events (of any type)

terval are not sent onto the network but discarded.c*[\(RS\\_SECXT\\_00003\)](#page-8-6)*

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

<span id="page-27-2"></span>security events are dropped if the number of events (of any type) processed within a configurable time

PositiveInteger 1 attr This attribute configures the threshold for dropping

interval.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

security events if the size of all processed security events exceeds the threshold in the respective time interval.

seconds for dropping security events if the size of all processed security events exceeds the configurable threshold within the respective time interval.

4

<span id="page-28-0"></span>timeInterval Float 0..1 attr This attribute configures the length of the time interval in

**Table 4.11: IdsmTrafficLimitation**

29 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

PositiveInteger 0..1 attr This attribute configures the threshold for dropping

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

*Class* **IdsmTrafficLimitation**

<span id="page-28-1"></span>maxBytesIn Interval

<span id="page-29-0"></span>**4.6 Overview on Security Event Mappings**

[terChain](#page-19-0) which is applicable for it,

• [SecurityEventContextMappingBswModule](#page-37-3)

• [SecurityEventContextMappingFunctionalCluster](#page-38-2)

the mapping of [SecurityEventDefinition](#page-16-4)s to an [IdsmInstance](#page-43-0).

• [SecurityEventContextMappingCommConnector](#page-39-1)

• [SecurityEventContextMappingApplication](#page-41-0)

poses:

[4.6\)](#page-30-2):

able to report it,

[inition](#page-16-4) can occur.

The mapping of [SecurityEventDefinition](#page-16-4)s serves the following three main pur-

1. to link the [SecurityEventDefinition](#page-16-4) with the [IdsmInstance](#page-43-0) that shall be

2. to associate the [SecurityEventDefinition](#page-16-4) with the [SecurityEventFil-](#page-19-0)

3. to add information on the executional context in which the [SecurityEventDef-](#page-16-4)

To meet these three purposes, the abstract meta-class [SecurityEventCon](#page-31-0)[textMapping](#page-31-0) has the following derived concrete meta-classes (also shown in Figure

These concrete meta-classes add their respective executional context information to

30 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

> IdsCommonElement SecurityEventFilterChain

SecurityEventContextMappingCommConnector

 -

«atpVariation,atpSplitable»

+filterChain 0..1

 - -

> off brief detailed briefBypassingFilters detailedBypassingFilters

«enumeration» SecurityEventReportingModeEnum

SecurityEventContextMappingApplication + affectedApplication: String

SecurityEventContextMapping

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+securityEvent 0..1

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

IdsmInstance

--- 

-

 -

 -

 - -

!"#

**Figure 4.6: Modeling overview on mapping of security events**

<span id="page-30-1"></span>**[TPS\_SECXT\_01016]**{DRAFT} **Semantics of [SecurityEventContextMapping](#page-31-0)** dThe abstract meta-class [SecurityEventContextMapping](#page-31-0) maps the [Securi](#page-16-4)[tyEventDefinition](#page-16-4)s respectively referenced in the role [securityEvent](#page-33-4) by the [SecurityEventContextProps](#page-32-1)s that are aggregated in the role [mappedSecu](#page-31-1)[rityEvent](#page-31-1) to the [IdsmInstance](#page-43-0) referenced in the role [idsmInstance](#page-31-2).c*[\(RS\\_-](#page-8-7)*

Since the [IdsmInstance](#page-43-0) itself refers to the [EcuInstance](#page-56-0) (for Classic Platform) or to the [IdsmModuleInstantiation](#page-60-3) (for Adaptive Platform) which is again aggregated by Machine, the mapping of [SecurityEventDefinition](#page-16-4)s to an [IdsmInstance](#page-43-0) implicitly defines the mapping of these [SecurityEventDefinition](#page-16-4)s to an [EcuIn-](#page-56-0)

31 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

 -

--

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

«atpVariation,atpSplitable»

+mappedSecurityEvent 0..\*

+idsmInstance 0..1

--- 

--

«atpVariation,atpSplitable»

<span id="page-30-0"></span>**4.6.1 Mapping of Security Events to an IdsM Instance**

[stance](#page-56-0) or to a Machine as well (for CP and AP, respectively).

<span id="page-30-2"></span>+ecuInstance 0..1

-

FibexElement EcuInstance

IdsPlatformInstantiation IdsmModuleInstantiation

+idsmModuleInstantiation 0..1

«atpSplitable»

IdsCommonElement

 -

--- 

-

--

 -

 - -

 - -

Identifiable

--- 

-

--

IdsCommonElement SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextMappingBswModule + affectedBswModule: String [0..1]

IdsCommonElement IdsMapping

SecurityEventContextMappingFunctionalCluster

+ affectedFunctionalCluster: String

*[SECXT\\_00004\)](#page-8-7)*

SecurityEventContextMappingApplication

ARElement

IdsDesign

+ affectedApplication: String

0..1 ref This reference defines the filter chain to be applied to

Chain.variationPoint.shortLabel

security events are mapped.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

\* aggr This aggregation represents (through further references)

**Stereotypes:** atpSplitable; atpVariation

SecurityEvent.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

Instance.variationPoint.shortLabel

atp.Splitkey=idsmInstance.idsmInstance, idsm

the SecurityEventDefinitions to be mapped to an Idsm Instance with additional mapping-dependent properties.

atp.Splitkey=mappedSecurityEvent.shortName, mapped

reporting mode).

atp.Status=candidate

atp.Status=candidate

atp.Status=candidate

**Tags:**

**Tags:**

**Tags:**

**Table 4.12: SecurityEventContextMapping**

32 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

each of the referenced security events (depending on the

atp.Splitkey=filterChain.securityEventFilterChain, filter

SecurityEventContextMapping

**Figure 4.7: Meta-class hierarchy related to [SecurityEventContextMapping](#page-31-0)**

*Note* This meta-class represents the ability to create an association between a collection of security events, an

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *[IdsMapping](#page-59-1)*,

*Subclasses* [SecurityEventContextMappingApplication,](#page-41-0) [SecurityEventContextMappingBswModule,](#page-37-3) [SecurityEvent](#page-39-1) [ContextMappingCommConnector,](#page-39-1) [SecurityEventContextMappingFunctionalCluster](#page-38-2)

<span id="page-31-2"></span>idsmInstance [IdsmInstance](#page-43-0) 0..1 ref This reference defines the IdsmInstance onto which the

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1)*

IdsM instance which handles the security events and the filter chains applicable to the security events.

 -

 - -

«atpVariation,atpSplitable»

--- 

-

--

+element 0..\*

SecurityEventContextMappingFunctionalCluster

<span id="page-31-0"></span>+ affectedFunctionalCluster: String

ARElement IdsCommonElement

SecurityEventContextMappingCommConnector

SecurityEventContextMappingBswModule

*Class SecurityEventContextMapping* (abstract) *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

[SecurityEventContext](#page-32-1)

[Props](#page-32-1)

+ affectedBswModule: String [0..1]

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-31-3"></span>filterChain [SecurityEventFilter](#page-19-0) [Chain](#page-19-0)

mappedSecurity

<span id="page-31-1"></span>Event

IdsMapping

SecurityEventContextMapping

 -

 - -

IdsMapping

<span id="page-32-0"></span>**[TPS\_SECXT\_01040]**{DRAFT} **Semantics of [SecurityEventContextProps](#page-32-1)** dThe meta-class [SecurityEventContextProps](#page-32-1) aggregated by [SecurityEventCon](#page-31-0)[textMapping](#page-31-0) in the role [mappedSecurityEvent](#page-31-1) contains mapping-dependent properties applicable to the [SecurityEventDefinition](#page-16-4) referenced in the role [securityEvent](#page-33-4). These properties are therefore only relevant in the context of the mapping of this [SecurityEventDefinition](#page-16-4) to the [IdsmInstance](#page-43-0) as specified in

[\[TPS\\_SECXT\\_01016\]](#page-30-1).c*[\(RS\\_SECXT\\_00001,](#page-7-2) [RS\\_SECXT\\_00004\)](#page-8-7)*

SecurityEventContextProps

+ defaultReportingMode: SecurityEventReportingModeEnum [0..1]

*Class* **SecurityEventContextProps**

<span id="page-32-4"></span>contextData [SecurityEventContext](#page-62-3) [Data](#page-62-3)

default ReportingMode

<span id="page-32-3"></span>persistent Storage

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

[SecurityEventReporting](#page-34-0)

<span id="page-32-2"></span>[ModeEnum](#page-34-0)

*Base ARObject*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1) Aggregated by [SecurityEventContextMapping](#page-31-0)*[.mappedSecurityEvent](#page-31-1) *Attribute Type Mult. Kind Note*

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

SecurityEventContextData

«atpVariation,atpSplitable» +contextData 0..1

<span id="page-32-1"></span>IdsCommonElement

«atpVariation,atpSplitable» +securityEvent 0..1

Identifiable

0..\*

**Figure 4.8: Modeling of [SecurityEventContextProps](#page-32-1)**

mapping-dependent properties of this security event valid only for this specific mapping.

**Tags:**

Boolean 0..1 attr This attribute controls whether qualified reportings of the

5

33 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Point.shortLabel atp.Status=candidate

*Note* This meta-class specifies the SecurityEventDefinition to be mapped to an IdsmInstance and adds

--- 

+mappedSecurityEvent

-

--  -

0..1 aggr This aggregation represents the definition of optional context data for security events. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=contextData, contextData.variation

referenced security event shall be stored persistently by

vh.latestBindingTime=systemDesignTime

0..1 attr This attribute defines the default reporting mode for the

the mapped IdsmInstance or not. **Tags:**atp.Status=candidate

referenced security event. **Tags:**atp.Status=candidate

--- 

-

--

 - -

«atpVariation,atpSplitable»

SecurityEventDefinition + id: PositiveInteger [0..1]

and enriched by SecurityEventMappingProps with

atp.Splitkey=securityEvent.securityEventDefinition,

security event is. Please note that currently, the severity level meanings of specific integer values is not specified by AUTOSAR but left to the party responsible for the IDS

mapping dependent properties.

atp.Status=candidate

**Tags:**atp.Status=candidate

system design (e.g. the OEM). **Tags:**atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

securityEvent.variationPoint.shortLabel

detects the referenced security event.

vh.latestBindingTime=systemDesignTime

4

<span id="page-33-4"></span>securityEvent [SecurityEventDefinition](#page-16-4) 0..1 ref This reference defines the security event that is mapped

<span id="page-33-5"></span>severity PositiveInteger 0..1 attr This attribute defines how critical/severe the referenced

**Table 4.13: SecurityEventContextProps**

For certain security events, the security sensor can provide additional context data to be reported to the IdsM in order to better support, for example, analysis of a possible

<span id="page-33-3"></span>**[TPS\_SECXT\_01005]**{DRAFT} **Semantics of [SecurityEventContextData](#page-62-3)** dIf additional context data can be added to a [SecurityEventDefinition](#page-16-4) when it is reported to the IdsM, then [SecurityEventContextData](#page-62-3) shall be aggregated by the [SecurityEventContextProps](#page-32-1) which references the [SecurityEventDefi-](#page-16-4)

Note: The aggregation of [SecurityEventContextData](#page-62-3) by [SecurityEventCon](#page-62-3)[textData](#page-62-3) means that the availability of context data for a [SecurityEventDefini](#page-16-4)[tion](#page-16-4) is defined together with its mapping to an [IdsmInstance](#page-43-0), i.e. during the IDS

Modeling note: The aggregation of [SecurityEventContextData](#page-62-3) which has (in this release) no attributes has been chosen as modeling approach in order to ensure better

<span id="page-33-2"></span>**[TPS\_SECXT\_01017]**{DRAFT} **Semantics of attribute [SecurityEventCon](#page-32-1)[textProps](#page-32-1).[defaultReportingMode](#page-32-2)** dThe attribute [defaultReportingMode](#page-32-2) of

34 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Design phase and not during the Security Analysis phase (according to Ch. [3.1\)](#page-10-1).

[nition](#page-16-4) in the role [securityEvent](#page-33-4).c*[\(RS\\_SECXT\\_00009\)](#page-8-8)*

<span id="page-33-1"></span>**4.6.1.2 Default Reporting Mode definition**

**Tags:**

PositiveInteger 0..1 attr This attribute defines the ID of the security sensor that

*Class* **SecurityEventContextProps**

<span id="page-33-0"></span>**4.6.1.1 Context Data definition**

sensorInstance

security threat.

future extensibility.

<span id="page-33-6"></span>Id

[SecurityEventContextProps](#page-32-1) defines the default *reporting mode* applicable to the [SecurityEventDefinition](#page-16-4) referenced in the role [securityEvent](#page-33-4) as follows:

**off:** The reported security event is not processed further by the IdsM and therefore

**brief:** Only the main security event properties such as its ID are processed. Any addi-

**detailed:** The main properties and the context data (if existing) of the reported security

**briefBypassingFilters:** The reported security event without its context data (if existing) is processed further but the [SecurityEventFilterChain](#page-19-0) is bypassed.

**detailedBypassingFilter:** The reported security event including its context data (if ex-

Please note that during runtime of the IdsM, the reporting mode of a specific [Securi-](#page-16-4)

<span id="page-34-1"></span>brief Only the main security event properties such as its ID are processed. Any additional context data (if

<span id="page-34-3"></span>detailed The main properties and the context data (if existing) of the reported security event are processed

5

35 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

The reported security event without its context data (if existing) is processed further but the filter chain

The reported security event including its context data (if existing) is processed further but the filter

[tyEventDefinition](#page-16-4) can be changed through diagnostic services.

isting) is processed further but the [SecurityEventFilterChain](#page-19-0) is bypassed.

tional context data (if existing) is discarded.

event are processed further.

*Enumeration* **SecurityEventReportingModeEnum**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate *Aggregated by* [SecurityEventContextProps](#page-32-1)[.defaultReportingMode](#page-32-2)

<span id="page-34-0"></span>existing) is discarded.

atp.EnumerationLiteralIndex=1 atp.Status=candidate

atp.EnumerationLiteralIndex=3 atp.Status=candidate

atp.EnumerationLiteralIndex=2 atp.Status=candidate

atp.EnumerationLiteralIndex=4 atp.Status=candidate

chain is bypassed.

**Tags:**

is bypassed. **Tags:**

further. **Tags:**

**Tags:**

*Note* This enumeration controls the reporting mode of a security event.

discarded.

c*[\(RS\\_SECXT\\_00007\)](#page-8-5)*

*Literal Description*

<span id="page-34-2"></span>briefBypassing Filters

detailedBypassing

<span id="page-34-4"></span>Filters

4

**Table 4.14: SecurityEventReportingModeEnum**

<span id="page-35-3"></span>**[TPS\_SECXT\_01041]**{DRAFT} **Semantics of attribute [SecurityEventCon](#page-32-1)[textProps](#page-32-1).[persistentStorage](#page-32-3)** dThe attribute [persistentStorage](#page-32-3) of [Secu](#page-32-1)[rityEventContextProps](#page-32-1) defines whether a qualified reporting event of the [Se](#page-16-4)[curityEventDefinition](#page-16-4) referenced in the role [securityEvent](#page-33-4) shall be stored persistently by the [IdsmInstance](#page-43-0) on which the referenced [SecurityEventDefi-](#page-16-4)

**false:** The mapped [IdsmInstance](#page-43-0) *shall not* persistently store qualified reporting

**true:** The mapped [IdsmInstance](#page-43-0) *shall* persistently store qualified reporting events of the [SecurityEventDefinition](#page-16-4) referenced in the role [securityEvent](#page-33-4).

<span id="page-35-4"></span>**[TPS\_SECXT\_01042]**{DRAFT} **Semantics of attribute [SecurityEventCon](#page-32-1)[textProps](#page-32-1).[severity](#page-33-5)** dThe attribute [severity](#page-33-5) of [SecurityEventCon](#page-32-1)[textProps](#page-32-1) defines the severity level to be applied to the [SecurityEvent-](#page-16-4)[Definition](#page-16-4) referenced in the role [securityEvent](#page-33-4). The specified severity level shall only be relevant for the mapping of this [SecurityEventDefinition](#page-16-4) onto the

Please note that the severity level meanings associated with specific positive integer values of the attribute [severity](#page-33-5) is currently not specified by AUTOSAR but has to be

<span id="page-35-5"></span>**[TPS\_SECXT\_01047]**{DRAFT} **Semantics of attribute [SecurityEventCon](#page-32-1)[textProps](#page-32-1).[sensorInstanceId](#page-33-6)** dThe attribute [sensorInstanceId](#page-33-6) of [Secu](#page-32-1)[rityEventContextProps](#page-32-1) defines numerical identifier of the security sensor

36 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[IdsmInstance](#page-43-0) as specified in [\[TPS\\_SECXT\\_01016\]](#page-30-1).c*[\(RS\\_SECXT\\_00018\)](#page-8-10)*

defined by the party responsible for the IDS system design (e.g. an OEM).

events of the [SecurityEventDefinition](#page-16-4) referenced in the role [securi-](#page-33-4)

<span id="page-35-6"></span>off The reported security event is not further processed by the IdsM and therefore discarded.

*Enumeration* **SecurityEventReportingModeEnum**

atp.EnumerationLiteralIndex=0 atp.Status=candidate

**Tags:**

<span id="page-35-0"></span>**4.6.1.3 Persistent Storage definition**

[nition](#page-16-4) is mapped:

[tyEvent](#page-33-4).

c*[\(RS\\_SECXT\\_00006\)](#page-8-9)*

<span id="page-35-1"></span>**4.6.1.4 Severity Level definition**

<span id="page-35-2"></span>**4.6.1.5 Sensor Instance ID definition**

that detects the [SecurityEventDefinition](#page-16-4) referenced in the role [securi](#page-33-4)[tyEvent](#page-33-4). The specified [sensorInstanceId](#page-33-6) shall only be relevant for the mapping of this [SecurityEventDefinition](#page-16-4) onto the [IdsmInstance](#page-43-0) as specified in

<span id="page-36-2"></span>**[TPS\_SECXT\_01018]**{DRAFT} **Semantics of [SecurityEventContextMapping-](#page-37-3)[BswModule](#page-37-3)** dFor the Classic Platform, [SecurityEventContextMappingBswMod](#page-37-3)[ule](#page-37-3) defines that the mapped [SecurityEventDefinition](#page-16-4)s can occur in the executional context of the BSW module defined as name by attribute [affectedBswModule](#page-37-4)

<span id="page-36-1"></span>**[TPS\_SECXT\_01019]**{DRAFT} **Mapping of Security Events to Filter Chain by [SecurityEventContextMappingBswModule](#page-37-3)** dEach individual [SecurityEvent-](#page-16-4)[Definition](#page-16-4) mapped through the [SecurityEventContextProps](#page-32-1)s aggregated by [SecurityEventContextMappingBswModule](#page-37-3) shall be input to the [Securi](#page-19-0)[tyEventFilterChain](#page-19-0) referenced in the role [filterChain](#page-31-3) by the same [Securi](#page-37-3)[tyEventContextMappingBswModule](#page-37-3).c*[\(RS\\_SECXT\\_00002,](#page-8-4) [RS\\_SECXT\\_00008\)](#page-8-12)*

IdsMapping

«atpVariation,atpSplitable»

+ecuInstance 0..1

IdsCommonElement

SecurityEventFilterChain

«atpVariation,atpSplitable»

+idsmInstance 0..1

IdsCommonElement

-

--- 

--

--- 

-

--

--- 

-

--

-

FibexElement

 -

 -

 -

# - -

> -

# - -

# - -

!"

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

EcuInstance

SecurityEventContextMapping

«atpVariation,atpSplitable» +filterChain 0..1

**Figure 4.9: Modeling of [SecurityEventContextMappingBswModule](#page-37-3)**

37 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+mappedSecurityEvent 0..\*

Identifiable

[\[TPS\\_SECXT\\_01016\]](#page-30-1).c*[\(RS\\_SECXT\\_00023\)](#page-8-11)*

<span id="page-36-0"></span>**4.6.2 Mapping of Security Events with BSW Module Context**

on the mapped [IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00008\)](#page-8-12)*

IdsCommonElement

+securityEvent 0..1

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

# - -

 -

# - -

--- 

-

--- 

-

--

--

> SecurityEventContextMappingBswModule + affectedBswModule: String [0..1]

<span id="page-37-3"></span>module in whose executional context a security event can occur. The set of BSW module names is standardized by

*Class* **SecurityEventContextMappingBswModule** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

these security events.

atp.Status=candidate

*Attribute Type Mult. Kind Note*

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-37-4"></span>affectedBsw Module

*[SECXT\\_00008\)](#page-8-12)*

*[00002,](#page-8-4) [RS\\_SECXT\\_00008\)](#page-8-12)*

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1)*, *[SecurityEventContextMapping](#page-31-0)*

**Table 4.15: SecurityEventContextMappingBswModule**

<span id="page-37-2"></span>**[TPS\_SECXT\_01020]**{DRAFT} **Semantics of [SecurityEventContextMapping-](#page-38-2)[FunctionalCluster](#page-38-2)** dFor the Adaptive Platform, [SecurityEventContextMap](#page-38-2)[pingFunctionalCluster](#page-38-2) defines that the mapped [SecurityEventDefinition](#page-16-4)s can occur in the executional context of the functional cluster defined as name by attribute [affectedFunctionalCluster](#page-38-3) on the mapped [IdsmInstance](#page-43-0).c*[\(RS\\_-](#page-8-12)*

<span id="page-37-1"></span>**[TPS\_SECXT\_01021]**{DRAFT} **Mapping of Security Events to Filter Chain by [SecurityEventContextMappingFunctionalCluster](#page-38-2)** dEach individual [Secu](#page-16-4)[rityEventDefinition](#page-16-4) mapped through the [SecurityEventContextProps](#page-32-1)s aggregated by [SecurityEventContextMappingFunctionalCluster](#page-38-2) shall be input to the [SecurityEventFilterChain](#page-19-0) referenced in the role [filterChain](#page-31-3) by the same [SecurityEventContextMappingFunctionalCluster](#page-38-2).c*[\(RS\\_SECXT\\_-](#page-8-4)*

38 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-37-0"></span>**4.6.3 Mapping of Security Events with Functional Cluster Context**

atp.recommendedPackage=SecurityEventContextMappingBswModules *Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *[IdsMapping](#page-59-1)*,

and with the executional context of a BSW module in which this IdsM instance can receive reports for

String 0..1 attr This attribute is used to identify the name of the BSW

AUTOSAR.

**Tags:**atp.Status=candidate

> -

 - -

 -

 - -

cluster in whose executional context a security event can occur. The set of functional cluster names is standardized

IdsPlatformInstantiation IdsmModuleInstantiation

IdsCommonElement

«atpSplitable»

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

+idsmModuleInstantiation 0..1

--- 

-

--

--- 

-

--

IdsCommonElement

«atpVariation,atpSplitable» +securityEvent 0..1

«atpVariation,atpSplitable»

Identifiable

<span id="page-38-2"></span>IdsCommonElement SecurityEventFilterChain

**Figure 4.10: Modeling of [SecurityEventContextMappingFunctionalCluster](#page-38-2)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

atp.recommendedPackage=SecurityEventContextMappingFunctionalClusters *Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *[IdsMapping](#page-59-1)*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1)*, *[SecurityEventContextMapping](#page-31-0)*

**Table 4.16: SecurityEventContextMappingFunctionalCluster**

<span id="page-38-1"></span>**[TPS\_SECXT\_01022]**{DRAFT} **Semantics of [SecurityEventContextMapping-](#page-39-1)[CommConnector](#page-39-1)** d[SecurityEventContextMappingCommConnector](#page-39-1) defines that the mapped [SecurityEventDefinition](#page-16-4)s can occur in the executional context related to the referenced [CommunicationConnector](#page-54-0) in the role [commConnector](#page-40-3) on

39 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-38-0"></span>**4.6.4 Mapping of Security Events with Communication Connector Context**

and with the executional context of a functional cluster in which this IdsM instance can receive reports for

String 1 attr This attribute is used to identify the name of the functional

by AUTOSAR.

**Tags:**atp.Status=candidate

«atpVariation,atpSplitable» +filterChain 0..1

IdsMapping

«atpVariation,atpSplitable» +idsmInstance 0..1

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextMapping

*Class* **SecurityEventContextMappingFunctionalCluster** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

the mapped [IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00005\)](#page-8-13)*

these security events.

atp.Status=candidate

+mappedSecurityEvent 0..\*

SecurityEventContextMappingFunctionalCluster

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-38-3"></span>affected Functional Cluster

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+ affectedFunctionalCluster: String

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

CommunicationConnector + createEcuWakeupSource: Boolean [0..1] + pncFilterArrayMask: PositiveInteger [0..\*]

{ordered}

FibexElement

<span id="page-39-0"></span>**[TPS\_SECXT\_01023]**{DRAFT} **Mapping of Security Events to Filter Chain by [SecurityEventContextMappingCommConnector](#page-39-1)** dEach individual [Securi](#page-16-4)[tyEventDefinition](#page-16-4) mapped through the [SecurityEventContextProps](#page-32-1)s aggregated by [SecurityEventContextMappingCommConnector](#page-39-1) shall be input to the [SecurityEventFilterChain](#page-19-0) referenced in the role [filterChain](#page-31-3) by the same [SecurityEventContextMappingCommConnector](#page-39-1).c*[\(RS\\_SECXT\\_00002,](#page-8-4)*

IdsMapping

«atpVariation,atpSplitable»

+idsmInstance 0..1

--- 

-

+filterChain 0..1 +connector \*

**Figure 4.11: Modeling of [SecurityEventContextMappingCommConnector](#page-39-1)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

atp.recommendedPackage=SecurityEventContextMappingCommConnectors *Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *[IdsMapping](#page-59-1)*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1)*, *[SecurityEventContextMapping](#page-31-0)*

5

40 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

and with the executional context related to a CommunicationConnector in which this IdsM instance can

-- IdsCommonElement

--- 

-

-- EcuInstance

--- 

--

-

-

 -

 -

 -

 - -

!"#

«atpVariation,atpSplitable»

 - -

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

«atpVariation,atpSplitable»

+ecuInstance 0..1

SecurityEventContextMappingCommConnector Identifiable

+commConnector

0..\*

<span id="page-39-1"></span>«atpVariation,atpSplitable»

 -

 - -

*[RS\\_SECXT\\_00005\)](#page-8-13)*

SecurityEventDefinition + id: PositiveInteger [0..1]

«atpVariation,atpSplitable»

+securityEvent 0..1

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

IdsCommonElement SecurityEventFilterChain

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

atp.Status=candidate

 - -

«atpVariation,atpSplitable»

--- 

-

-- IdsCommonElement

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+mappedSecurityEvent 0..\*

--- 

-

--

SecurityEventContextMapping

*Class* **SecurityEventContextMappingCommConnector** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

receive reports for these security events.

Identifiable

 -

 - -

«atpVariation,atpSplitable»

4

**Table 4.17: SecurityEventContextMappingCommConnector**

<span id="page-40-2"></span>**[TPS\_SECXT\_01024]**{DRAFT} **Semantics of [SecurityEventContextMappin](#page-41-0)[gApplication](#page-41-0)** d[SecurityEventContextMappingApplication](#page-41-0) defines that the mapped [SecurityEventDefinition](#page-16-4)s can occur in the executional context of the application defined as name by attribute [affectedApplication](#page-41-1) on the mapped

<span id="page-40-1"></span>**[TPS\_SECXT\_01025]**{DRAFT} **Mapping of Security Events to Filter Chain by [SecurityEventContextMappingApplication](#page-41-0)** dEach individual [Securi](#page-16-4)[tyEventDefinition](#page-16-4) mapped through the [SecurityEventContextProps](#page-32-1)s aggregated by [SecurityEventContextMappingApplication](#page-41-0) shall be input to the [SecurityEventFilterChain](#page-19-0) referenced in the role [filterChain](#page-31-3) by the same [SecurityEventContextMappingApplication](#page-41-0).c*[\(RS\\_SECXT\\_00002,](#page-8-4) [RS\\_-](#page-8-14)*

41 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-40-0"></span>**4.6.5 Mapping of Security Events with Application Context**

be reported.

atp.Status=candidate

**Tags:**

\* ref This reference identifies the respective Communication

**Stereotypes:** atpSplitable; atpVariation

commConnector.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

Connector for which the collection of security events can

atp.Splitkey=commConnector.communicationConnector,

*Class* **SecurityEventContextMappingCommConnector**

<span id="page-40-3"></span>[Communication](#page-54-0) [Connector](#page-54-0)

[IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00021\)](#page-8-14)*

*[SECXT\\_00021\)](#page-8-14)*

comm Connector

> -

> > -

# - -

!"

IdsMapping

IdsCommonElement

--- 

-

--- 

-

--

application in whose executional context a security event can occur. This application can be, for example, a name of a Software Component (for CP) or a Software Cluster

--

IdsCommonElement

FibexElement

--- 

--

-

-

 -

 -

# - -

# - -

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+idsmInstance 0..1

**Figure 4.12: Modeling of [SecurityEventContextMappingApplication](#page-41-0)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1)*, *[SecurityEventContextMapping](#page-31-0)*

<span id="page-41-1"></span>String 1 attr This attribute is used to identify the name of the

**Table 4.18: SecurityEventContextMappingApplication**

42 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

name (for AP).

**Tags:**atp.Status=candidate

which this IdsM instance can receive reports for these security events.

atp.recommendedPackage=SecurityEventContextMappingApplications *Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *[IdsMapping](#page-59-1)*,

+ecuInstance 0..1

<span id="page-41-0"></span>SecurityEventFilterChain

and with the executional context of an application (e.g. name of SWC on CP or name of SWCL on AP) in

«atpVariation,atpSplitable» +filterChain 0..1

EcuInstance

IdsCommonElement

+securityEvent 0..1

SecurityEventContextMapping

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+mappedSecurityEvent 0..\*

Identifiable

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

SecurityEventContextMappingApplication

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Class* **SecurityEventContextMappingApplication** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

atp.Status=candidate

*Attribute Type Mult. Kind Note*

+ affectedApplication: String

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

# - -

 -

# - -

--- 

-

--- 

-

--

affected Application

--

<span id="page-42-0"></span>**4.7 Configuration of an IdsM Instance**

and on the Adaptive Platform (see [4.7.3\)](#page-48-0).

Extract definitions are stated in Appendix [B.](#page-64-0)

[stance](#page-43-0) is targeted to run is unambiguously defined.c*()*

IdsmModuleInstantiation

+idsmModuleInstantiation 0..1 +blockState

«atpSplitable»

IdsmInstance

--\$

--

-

% !"

NonOsModuleInstantiation IdsPlatformInstantiation

[tiation](#page-43-4).c*[\(RS\\_SECXT\\_00013\)](#page-8-15)*

the IdsM instance.

*[RS\\_SECXT\\_00010\)](#page-8-16)*

--- 

--

-

 -

FibexElement

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

 -

# - -

!"

EcuInstance

+ecuInstance 0..1

«atpVariation,atpSplitable»

 -

The Security Extract Template allows for definition of IdsM instances that can be individually deployed on an ECU instance (Classic Platform) or a machine (Adaptive Platform). An [IdsmInstance](#page-43-0) can be further attributed with system-level functional properties and put into relation with the [SecurityEventDefinition](#page-16-4)s relevant to

The network configuration for an IdsM instance is handled differently on the Classic

<span id="page-42-1"></span>**[TPS\_SECXT\_01026]**{DRAFT} **Semantics of [IdsmInstance](#page-43-0) on CP** dOn the Classic Platform, the [IdsmInstance](#page-43-0) represents an instance of the IdsM that runs on the [EcuInstance](#page-56-0) which is referenced in the role [ecuInstance](#page-43-3).c*[\(RS\\_SECXT\\_00013,](#page-8-15)*

Please note that certain ECU configuration parameters for an [IdsmInstance](#page-43-0) on the Classic Platform can be derived from definitions of a Security Extract. These ECU configuration parameters and their upstream mappings to specific Security

<span id="page-42-2"></span>**[TPS\_SECXT\_01027]**{DRAFT} **Semantics of [IdsmInstance](#page-43-0) on AP** dOn the Adaptive Platform, the [IdsmInstance](#page-43-0) represents an instance of the IdsM as defined by [IdsmModuleInstantiation](#page-60-3) which is referenced in the role [idsmModuleInstan-](#page-43-4)

<span id="page-42-3"></span>**[constr\_5610]**{DRAFT} **Unambiguous definition of execution platform for an [IdsmInstance](#page-43-0)** dFor the meta-class [IdsmInstance](#page-43-0), either the reference in the role [ecuInstance](#page-43-3) or the reference in the role [idsmModuleInstantiation](#page-43-4) shall be defined in order to ensure that the platform (Classic or Adaptive) on which an [IdsmIn-](#page-43-0)

> -

Identifiable

0..\*

+networkInterface

0..\*

BlockState

 -

# - -

**Figure 4.13: Modeling overview of [IdsmInstance](#page-43-0)**

43 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

IdsCommonElement

ARElement

PlatformModuleEndpointConfiguration

PlatformModuleEthernetEndpointConfiguration + ipv4MulticastIpAddress: Ip4AddressString [0..1] + ipv6MulticastIpAddress: Ip6AddressString [0..1]

*Class* **IdsmInstance**

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

<span id="page-43-5"></span><span id="page-43-4"></span>[IdsmModule](#page-60-3) [Instantiation](#page-60-3)

[IdsmSignatureSupport](#page-60-4)

<span id="page-43-6"></span>[Ap](#page-60-4)

idsmModule Instantiation

<span id="page-43-2"></span>rateLimitation Filter

signature SupportAp

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Note* This meta-class provides the ability to create a relation between an EcuInstance and a specific class of

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-43-1"></span>blockState [BlockState](#page-51-0) \* aggr This reference defines the BlockState in the collection

<span id="page-43-3"></span>ecuInstance [EcuInstance](#page-56-0) 0..1 ref This reference identifies the EcuInstance whose security

idsmInstanceId PositiveInteger 0..1 attr This attribute is used to provide a source identification in

atp.recommendedPackage=IdsmInstanceToEcuInstanceMappings

<span id="page-43-0"></span>filters for security events that apply for all security events reported on the referenced EcuInstance.

BlockStateSet.

of filters.

**Tags:**

machine.

[IdsmRateLimitation](#page-27-2) 0..1 ref This reference identifies the applicable rate limitation filter

**Tags:**

**Tags:**

Platform.

**Tags:**

5

44 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**Tags:**atp.Status=candidate

atp.Status=candidate

**Tags:**atp.Status=candidate

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Status=candidate

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=signatureSupportAp

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=ecuInstance.ecuInstance, ecu Instance.variationPoint.shortLabel

vh.latestBindingTime=systemDesignTime

the context of reporting security events..

0..1 ref This reference identifies the meta-class that defines the

atp.Splitkey=idsmModuleInstantiation

**Stereotypes:** atpSplitable; atpVariation

LimitationFilter.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

0..1 aggr The existence of this aggregation specifies that the IdsM

attributes for the IdsM configuration on a specific

for all security events on the related EcuInstance.

atp.Splitkey=rateLimitationFilter.idsmRateLimitation, rate

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Adaptive

events (of any type) shall be limited by the specific class

4

Platform.

String 0..1 attr The existence of this attribute specifies that the IdsM shall

avoid collisions.

[IdsmTrafficLimitation](#page-27-3) 0..1 ref This reference identifies the applicable traffic limitation

**Tags:**

**Table 4.19: IdsmInstance**

For both platforms, the attributes of [IdsmInstance](#page-43-0) further defines system-level func-

<span id="page-44-2"></span>**[TPS\_SECXT\_01028]**{DRAFT} **Semantics of attribute [IdsmInstance](#page-43-0).[idsmIn](#page-43-5)[stanceId](#page-43-5)** dThe attribute [idsmInstanceId](#page-43-5) of [IdsmInstance](#page-43-0) defines the assigned

45 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**Tags:**atp.Status=candidate

atp.Status=candidate

**Tags:**

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=signatureSupportCp

shall be added to the QSEv messages.

defines a proprietary timestamp format.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to

filter for all security events on the related EcuInstance.

atp.Splitkey=trafficLimitationFilter.idsmTrafficLimitation, trafficLimitationFilter.variationPoint.shortLabel

0..1 aggr The existence of this aggregation specifies that the IdsM

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Classic

add a timestamp to the QSEv messages it sends onto the network. I.e., if this attribute does not exist, no timestamp

*Class* **IdsmInstance**

[Cp](#page-61-1)

<span id="page-44-5"></span>[IdsmSignatureSupport](#page-61-1)

<span id="page-44-0"></span>**4.7.1 Attributes of an IdsM Instance**

identifier for the IdsM instance.c*[\(RS\\_SECXT\\_00013\)](#page-8-15)*

<span id="page-44-1"></span>**4.7.1.1 Instance ID of IdsM**

signature SupportCp

<span id="page-44-4"></span>timestamp Format

trafficLimitation

tional properties.

<span id="page-44-3"></span>Filter

<span id="page-45-0"></span>**4.7.1.2 Timestamp in QSEv messages**

QSEv messages it sends onto the network:

specific name fragment to avoid collisions.

<span id="page-45-1"></span>**4.7.1.3 Signature Support in QSEv Messages**

• Any other string defines a proprietary timestamp format.

*[SECXT\\_00014\)](#page-8-17)*

c*[\(RS\\_SECXT\\_00015\)](#page-8-18)*

<span id="page-45-2"></span>**[TPS\_SECXT\_01029]**{DRAFT} **Definition of timestamp support for an [IdsmIn](#page-43-0)[stance](#page-43-0)** dThe existence of the attribute [timestampFormat](#page-44-4) of [IdsmInstance](#page-43-0) defines that the [IdsmInstance](#page-43-0) shall add timestamp data to the QSEv messages it sends onto the network. That means, if no attribute [timestampFormat](#page-44-4) is defined, then the [IdsmInstance](#page-43-0) shall add no timestamp to the QSEv messages.c*[\(RS\\_-](#page-8-17)*

<span id="page-45-3"></span>**[TPS\_SECXT\_01030]**{DRAFT} **Semantics of attribute [IdsmInstance](#page-43-0).[times](#page-44-4)[tampFormat](#page-44-4)** dThe content of the attribute [timestampFormat](#page-44-4) of [IdsmInstance](#page-43-0) defines the format of the timestamp data that the [IdsmInstance](#page-43-0) shall add to the

• The string AUTOSAR specifies that the AUTOSAR standardized timestamp format shall be used (based on the AUTOSAR Synchronized Time-Base Manager).

Note: A string defining a proprietary timestamp format shall be prefixed by a company-

<span id="page-45-4"></span>**[TPS\_SECXT\_01031]**{DRAFT} **Definition of signature support for an [IdsmIn](#page-43-0)[stance](#page-43-0)** dFor an [IdsmInstance](#page-43-0), the existence of the reference in the role [signa](#page-44-5)[tureSupportCp](#page-44-5) (for the Classic Platform) or in the role [signatureSupportAp](#page-43-6) (for the Adaptive Platform) defines that the [IdsmInstance](#page-43-0) shall add signature information (i.e. cryptographic authentication) to the QSEv messages it sends onto the network. That means, if neither of these two reference roles exists, then the [IdsmInstance](#page-43-0)

shall add no signature information to the QSEv messages.c*[\(RS\\_SECXT\\_00016\)](#page-8-19)*

46 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Identifiable

IdsCommonElement

IdsmSignatureSupportAp

«atpSplitable»

CryptoDeployment::CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+keySlot 0..1

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

+ cryptoPrimitive: String

+signatureSupportAp 0..1

IdsmInstance

ARElement

**Figure 4.14: Modeling overview on signature support for an [IdsmInstance](#page-43-0)**

Depending on whether the [IdsmInstance](#page-43-0) is deployed on the Classic or the Adaptive Platform, either [IdsmSignatureSupportCp](#page-61-1) or [IdsmSignatureSupportAp](#page-60-4) shall

<span id="page-46-0"></span>**[TPS\_SECXT\_01032]**{DRAFT} **Semantics of [IdsmSignatureSupportCp](#page-61-1)** dFor the Classic Platform, [IdsmSignatureSupportCp](#page-61-1) represents the configuration of signa-

• The reference in the role [authentication](#page-61-2) to [CryptoServicePrimitive](#page-55-0) de-

• The reference in the role [cryptoServiceKey](#page-61-3) to [CryptoServiceKey](#page-55-1) defines

<span id="page-46-1"></span>**[TPS\_SECXT\_01033]**{DRAFT} **Semantics of [IdsmSignatureSupportAp](#page-60-4)** dFor the Adaptive Platform, [IdsmSignatureSupportAp](#page-60-4) represents the configuration of sig-

• The attribute [cryptoPrimitive](#page-60-5) defines the cryptographic algorithm to be used as specified by the Cryptographic Primitives Naming Convention in

• The reference in the role [keySlot](#page-60-6) to [CryptoKeySlot](#page-54-1) defines the cryptographic

47 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

+cryptoServiceKey 0..1

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

SecureCommunication:: CryptoServicePrimitive + algorithmFamily: String [0..1] + algorithmMode: String [0..1] + algorithmSecondaryFamily: String [0..1]

+authentication 0..1

+ algorithmFamily: String

+ keyStorageType: String [0..1] + length: PositiveInteger

be used for configuration of signature calculation.

ture support for the aggregating [IdsmInstance](#page-43-0):

the cryptographic key to be used.

c*[\(RS\\_SECXT\\_00016\)](#page-8-19)*

key to be used.

c*[\(RS\\_SECXT\\_00016\)](#page-8-19)*

[\[7\]](#page-4-6).

fines the cryptographic algorithm to be used.

nature support for the aggregating [IdsmInstance](#page-43-0):

IdsmSignatureSupportCp

«atpSplitable»

+signatureSupportCp 0..1

ARElement

SecureCommunication::CryptoServiceKey

+ keyGeneration: CryptoServiceKeyGenerationEnum [0..1]

<span id="page-47-4"></span>**[constr\_5611]**{DRAFT} **Unambiguous configuration of platform-dependent signature support for an [IdsmInstance](#page-43-0)** dFor the meta-class [IdsmInstance](#page-43-0), either the aggregation of [IdsmSignatureSupportCp](#page-61-1) or of [IdsmSignatureSupportAp](#page-60-4) shall be defined in order to ensure that the platform-dependent signature support is

An IdsM instance needs to be configured regarding the security events it shall handle. The Security Extract Template supports this configuration by enabling the identification of all [SecurityEventDefinition](#page-16-4)s that are applicable to an [IdsmIn-](#page-43-0)

All [SecurityEventDefinition](#page-16-4)s that need to be configured for a specific [IdsmIn](#page-43-0)[stance](#page-43-0) shall be identified by the relations of an [IdsmInstance](#page-43-0) to the following de-

• [SecurityEventContextMappingFunctionalCluster](#page-38-2) for Adaptive Plat-

• [SecurityEventContextMappingCommConnector](#page-39-1) for both Classic and

• [SecurityEventContextMappingApplication](#page-41-0) for both Classic and Adap-

<span id="page-47-1"></span>**[TPS\_SECXT\_01034]**{DRAFT} **Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0) through [SecurityEventContextMappingBswModule](#page-37-3) on CP** dFor all [SecurityEventContextMappingBswModule](#page-37-3) on the Classic Platform referencing in the role [idsmInstance](#page-31-2) the same [IdsmInstance](#page-43-0), the collection of all [SecurityEventDefinition](#page-16-4)s referenced by their respective [SecurityEventCon](#page-32-1)[textProps](#page-32-1) aggregated in the role [mappedSecurityEvent](#page-31-1) shall be configured in and thus handled by this [IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00004,](#page-8-7) [RS\\_SECXT\\_00008\)](#page-8-12)*

<span id="page-47-2"></span>**[TPS\_SECXT\_01035]**{DRAFT} **Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0) through [SecurityEventContextMappingFunctional-](#page-38-2)[Cluster](#page-38-2) on AP** dFor all [SecurityEventContextMappingFunctionalCluster](#page-38-2) on the Adaptive Platform referencing in the role [idsmInstance](#page-31-2) the same [IdsmIn](#page-43-0)[stance](#page-43-0), the collection of all [SecurityEventDefinition](#page-16-4)s referenced by their respective [SecurityEventContextProps](#page-32-1) aggregated in the role [mappedSecuri](#page-31-1)[tyEvent](#page-31-1) shall be configured in and thus handled by this [IdsmInstance](#page-43-0).c*[\(RS\\_-](#page-8-7)*

<span id="page-47-3"></span>**[TPS\_SECXT\_01036]**{DRAFT} **Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0) through [SecurityEventContextMappingCommConnector](#page-39-1)** dFor all [SecurityEventContextMappingCommConnector](#page-39-1) referencing in the role

48 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-47-0"></span>**4.7.2 Association of Security Events with an IdsM Instance**

rived concrete meta-classes of [SecurityEventContextMapping](#page-31-0):

• [SecurityEventContextMappingBswModule](#page-37-3) for Classic Platform

unambiguously configured.c*()*

[stance](#page-43-0).

form

Adaptive Platforms

*[SECXT\\_00004,](#page-8-7) [RS\\_SECXT\\_00008\)](#page-8-12)*

tive Platforms

[idsmInstance](#page-31-2) the same [IdsmInstance](#page-43-0), the collection of all [SecurityEvent-](#page-16-4)[Definition](#page-16-4)s referenced by their respective [SecurityEventContextProps](#page-32-1) aggregated in the role [mappedSecurityEvent](#page-31-1) shall be configured in and thus handled

<span id="page-48-2"></span>**[TPS\_SECXT\_01037]**{DRAFT} **Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0) through [SecurityEventContextMappingApplication](#page-41-0)** dFor all [SecurityEventContextMappingApplication](#page-41-0) referencing in the role [idsmInstance](#page-31-2) the same [IdsmInstance](#page-43-0), the collection of all [SecurityEvent-](#page-16-4)[Definition](#page-16-4)s referenced by their respective [SecurityEventContextProps](#page-32-1) aggregated in the role [mappedSecurityEvent](#page-31-1) shall be configured in and thus handled

The network configuration of an IdsM instance defines how the IdsM communicates with the AUTOSAR communication stack in order to send QSEv messages onto the

Due to the different nature of Classic and Adaptive Platform, the network configuration

<span id="page-48-4"></span>**[constr\_5612]**{DRAFT} **Unambiguous definition of platform-dependent network configuration for an [IdsmInstance](#page-43-0)** dFor the meta-class [IdsmInstance](#page-43-0), either the configuration of one [GeneralPurposeIPdu](#page-57-1) with category="IDS" (for the Classic Platform as specified in [\[TPS\\_SECXT\\_01038\]](#page-48-3)) or the network configuration through the reference [idsmModuleInstantiation](#page-43-4) (for the Adaptive Platform as specified in [\[TPS\\_SECXT\\_01039\]](#page-49-1) shall be defined in order to ensure that the platform-dependent

An [IdsmInstance](#page-43-0) deployed on a specific [EcuInstance](#page-56-0) uses a [GeneralPurpo](#page-57-1)[seIPdu](#page-57-1) to communicate with the PduR and thus send QSEv messages onto the net-

<span id="page-48-3"></span>**[TPS\_SECXT\_01038]**{DRAFT} **Network configuration of an [IdsmInstance](#page-43-0) on CP** dOn the Classic Platform, the network configuration of an [IdsmInstance](#page-43-0) is defined implicitly by two [GeneralPurposeIPdu](#page-57-1)s with category="IDS" on the same [EcuInstance](#page-56-0) on which the [IdsmInstance](#page-43-0) is deployed. One of these two [Gener](#page-57-1)[alPurposeIPdu](#page-57-1) with category="IDS" shall also be configured for use by a trans-

Please refer to the System Template [\[3\]](#page-4-2) for more information and constraints on

49 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

by this [IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00004,](#page-8-7) [RS\\_SECXT\\_00005\)](#page-8-13)*

by this [IdsmInstance](#page-43-0).c*[\(RS\\_SECXT\\_00004,](#page-8-7) [RS\\_SECXT\\_00021\)](#page-8-14)*

<span id="page-48-0"></span>**4.7.3 Network Configuration of an IdsM instance**

of an IdsM instance is handled differently in both platforms.

network addressed to the correct receiver entity.

network configuration is unambiguously defined.c*()*

work.

<span id="page-48-1"></span>**4.7.3.1 IdsM Network Configuration on Classic Platform**

port protocol while the other one shall be not.c*[\(RS\\_SECXT\\_00017\)](#page-8-20)*

these [GeneralPurposeIPdu](#page-57-1)s with category="IDS".

FibexElement

Referrable

Identifiable

«atpVariation,atpSplitable» +remoteAddress 0..1

IdsCommonElement

«atpVariation,atpSplitable» +ecuInstance 0..1

EcuInstance

StaticSocketConnection + tcpConnectTimeout: TimeValue [0..1] + tcpRole: TcpRoleEnum [0..1]

«atpVariation,atpSplitable» +iPduIdentifier 0..\*

SocketAddress

«atpVariation,atpSplitable»

SoConIPduIdentifier

+ pduCollectionSemantics: PduCollectionSemanticsEnum [0..1] + pduCollectionTrigger: PduCollectionTriggerEnum [0..1]

+ udpChecksumHandling: UdpChecksumCalculationEnum [0..1]

+ differentiatedServiceField: PositiveInteger [0..1]

+staticSocketConnection 0..\*

+ flowLabel: PositiveInteger [0..1] + pathMtuDiscoveryEnabled: Boolean [0..1] + pduCollectionMaxBufferSize: PositiveInteger [0..1] + pduCollectionTimeout: TimeValue [0..1]

**Figure 4.15: Modeling overview of the network configuration of an [IdsmInstance](#page-43-0) on**

For the Adaptive Platform, the deployment of an [IdsmInstance](#page-43-0) on a specific Machine is defined by [IdsmModuleInstantiation](#page-60-3) as part of the deployment section

<span id="page-49-1"></span>**[TPS\_SECXT\_01039]**{DRAFT} **Network configuration of an [IdsmInstance](#page-43-0) on AP** dOn the Adaptive Platform, the network configuration of an [IdsmInstance](#page-43-0) shall be defined through the reference of [PlatformModuleEthernetEndpointConfigu](#page-61-4)[ration](#page-61-4) in the role [networkInterface](#page-59-2) by the [IdsmModuleInstantiation](#page-60-3) which in turn is referenced by the [IdsmInstance](#page-43-0) in the role [idsmModuleInstantia-](#page-43-4)

50 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

+ headerId: PositiveInteger [0..1] + pduCollectionPduTimeout: TimeValue [0..1]

+ ",-

 

Identifiable

IdsmInstance

%&- '

(\$)

\$\*-

 -

-

\$ 

 

 

 -#\$

 - -

Identifiable

+pduTriggering 0..1

PduTriggering

<span id="page-49-0"></span>**4.7.3.2 IdsM Network Configuration on Adaptive Platform**

FibexElement

+iPdu 1

- 

-

-

! " -

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

GeneralPurposeIPdu

IPdu

**Classic Platform**

of the Manifest [\[4\]](#page-4-3).

[tion](#page-43-4).c*[\(RS\\_SECXT\\_00017\)](#page-8-20)*

Pdu + hasDynamicLength: Boolean [0..1] + length: UnlimitedInteger [0..1]

ARElement

PlatformModuleEndpointConfiguration

PlatformModuleEthernetEndpointConfiguration

IdsCommonElement

<span id="page-50-0"></span>**4.7.4 Block States of an IdsM instance on CP**

NonOsModuleInstantiation

+networkInterface 0..\*

+ ipv4MulticastIpAddress: Ip4AddressString [0..1] + ipv6MulticastIpAddress: Ip6AddressString [0..1]

IdsPlatformInstantiation

**Figure 4.16: Modeling overview of the network configuration of an [IdsmInstance](#page-43-0) on**

<span id="page-50-2"></span>**[TPS\_SECXT\_01048]**{DRAFT} **Definition of [BlockState](#page-51-0)s on CP** dOn the Classic Platform, when a [SecurityEventStateFilter](#page-21-0) is configured as part of a [Secu](#page-19-0)[rityEventFilterChain](#page-19-0), then the [BlockState](#page-51-0)s that are required to represent the state machine that controls the [SecurityEventStateFilter](#page-21-0) shall be defined and aggregated by the [IdsmInstance](#page-43-0) which is mapped to the [SecurityEventFilter-](#page-19-0)[Chain](#page-19-0). The [BlockState](#page-51-0) shall be identified by its name defined as its [shortName](#page-62-2).c

Note: Since the [BlockState](#page-51-0)s are named and identified using their respective [short-](#page-62-2)[Name](#page-62-2)s, the uniqueness of their naming within an [IdsmInstance](#page-43-0) is inherently given.

<span id="page-50-1"></span>**[TPS\_SECXT\_01044]**{DRAFT} **Semantics of [BlockState](#page-51-0) on CP** dOn the Classic Platform, a [BlockState](#page-51-0) referenced in the role [blockIfStateActiveCp](#page-22-6) by a [Se](#page-21-0)[curityEventStateFilter](#page-21-0) indicates to this [SecurityEventStateFilter](#page-21-0) to discard the reported [SecurityEventDefinition](#page-16-4) when [BlockState](#page-51-0) is currently ac-

**[constr\_5614]**{DRAFT} **Upper bound for multiplicity of [BlockState](#page-51-0)s aggregated by [IdsmInstance](#page-43-0)** dFor the meta-class [IdsmInstance](#page-43-0), the maximum number of ag-

Note: The [BlockState](#page-51-0) that is currently active within an [IdsmInstance](#page-43-0) controls whether a [SecurityEventStateFilter](#page-21-0) passes or blocks a reported security event. The logic of the state machine that indicates the [IdsmInstance](#page-43-0)'s active block state needs to be implemented by the Basic Software Mode Manager (BswM) as arbi-

51 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

gregated [BlockState](#page-51-0)s in the role [blockState](#page-43-1) shall be 16.c*()*

IdsmModuleInstantiation

«atpSplitable»

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

+idsmModuleInstantiation 0..1

**Adaptive Platform**

*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

tive.c*[\(RS\\_SECXT\\_00002\)](#page-8-4)*

tration rules according to [\[8\]](#page-4-7).

Please also refer to Ch. [4.4.2.1.](#page-22-0)

*Class* **BlockState**

*Aggregated by* [IdsmInstance](#page-43-0)[.blockState](#page-43-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

*Note* This meta-class defines a block state that is part of the collection of block states belonging to a specific

**Table 4.20: BlockState**

52 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-51-0"></span>IdsmInstance. The IdsM shall discard any reported security event that is mapped to a filter chain containing a SecurityEventStateFilter that references the block state which is currently active in the IdsM.

<span id="page-52-0"></span>**A Mentioned Class Tables**

<span id="page-52-1"></span>packages of course).

*Class ARElement* (abstract)

MapSet *Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*[Referrable](#page-62-1)*

*Aggregated by* [ARPackage](#page-52-2)[.arPackage,](#page-53-2) [AUTOSAR](#page-53-0)[.arPackage](#page-53-3) *Attribute Type Mult. Kind Note*

*Class* **ARPackage**

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-1) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, *AutosarDataType*, *BaseType*,

<span id="page-52-2"></span>**Table A.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*,

5

53 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, ConstantSpecification, ConstantSpecification MappingSet, [CryptoServiceKey,](#page-55-1) [CryptoServicePrimitive,](#page-55-0) CryptoServiceQueue, DataConstr, Data ExchangePoint, DataTransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, Diagnostic Connection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibility Props, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FunctionGroupSet, General PurposeConnection, HwCategory, HwElement, HwType, IPSecConfigProps, *[IdsCommonElement](#page-59-0)*, [Ids](#page-15-2) [Design,](#page-15-2) InterpolationRoutineMappingSet, KeywordSet, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, Mc Group, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimension MappingSet, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, Port PrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SoftwareCluster, SomeipSd ClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponent Type*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, System, SystemSignal, System SignalGroup, *TimingExtension*, TlvDataIdDefinitionSet, TransformationPropsSet, Unit, UnitGroup, View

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

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table A.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

<span id="page-53-3"></span>arPackage [ARPackage](#page-52-2) \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table A.3: AUTOSAR**

54 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

**Tags:**xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=referenceBase.shortLabel

<span id="page-53-2"></span>arPackage [ARPackage](#page-52-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-53-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-53-0"></span>**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

channel wakeup source shall be created for the Physical Channel referencing this CommunicationConnector.

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

provided and larger then 0. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

filter mask for the Network Management.

*Class CommunicationConnector* (abstract)

ECU Instance.

createEcu WakeupSource

pncFilterArray Mask (ordered)

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

*Base ARObject*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

**Tags:**atp.ManifestKind=MachineManifest *Base ARObject*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

*Attribute Type Mult. Kind Note*

Connector, UserDefinedCommunicationConnector *Aggregated by* [EcuInstance.](#page-56-0)[connector,](#page-56-1) MachineDesign.communicationConnector

*Note* The connection between the referencing ECU and the referenced channel via the referenced controller.

*Subclasses AbstractCanCommunicationConnector*, EthernetCommunicationConnector, FlexrayCommunication

<span id="page-54-1"></span>**Table A.4: CommunicationConnector**

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

5

55 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

<span id="page-54-0"></span>Connectors are used to describe the bus interfaces of the ECUs and to specify the sending/receiving behavior. Each CommunicationConnector has a reference to exactly one communicationController. Note: Several CommunicationConnectors can be assigned to one PhysicalChannel in the scope of one

Boolean 0..1 attr If this parameter is available and set to true then a

PositiveInteger \* attr Bit mask for NM-Pdu Payload used to configure the NM

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

**Tags:**atp.Status=draft

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

specific value to the crypto key as part of the system description. This value can then be taken for the

cryptographic key shall be stored. AUTOSAR reserves specific values for this attributes but it is possible to insert

AES) of crypto algorithm implemented by the crypto

crypto algorithm implemented by the crypto primitive.

Type and cryptoAlgId.

**Tags:**atp.Status=candidate

applicable crypto algorithm.

development of the respective ECU.

0..1 attr This attribute describes how a the specific cryptographic

0..1 attr This attribute defines whether the keySlot is exclusively

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-55-1"></span>**Table A.5: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class has the ability to represent a crypto primitive.

**Tags:**atp.recommendedPackage=CryptoPrimitives

**Tags:**atp.recommendedPackage=CryptoDevelopmentKeys

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

keyStorageType String 0..1 attr This attribute describes where the enclosing

length PositiveInteger 1 attr This attribute describes the length of the cryptographic

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

algorithmFamily String 0..1 attr This attribute represents a description of the family (e.g.

algorithmMode String 0..1 attr This attribute represents a description of the mode of the

5

56 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-55-0"></span>**Table A.6: CryptoServiceKey**

algorithmFamily String 1 attr This attribute represent the description of the family of the

ValueSpecification 0..1 aggr This aggregation represents the ability to assign a

key is created.

key in bits.

primitive.

custom values as well.

*Note* This meta-class has the ability to represent a crypto key.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-62-1)*

GenerationEnum

*Class* **CryptoKeySlot**

slotType CryptoKeySlotType Enum

*Class* **CryptoServiceKey**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

keyGeneration CryptoServiceKey

*Class* **CryptoServicePrimitive**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Element*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

development Value

secondary family of crypto algorithm implemented by the

The secondary family is needed for the specification of the hash algorithm for a signature check, e.g. using RSA.

4

<span id="page-56-0"></span>**Table A.7: CryptoServicePrimitive**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

5

57 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:**atp.recommendedPackage=EcuInstances

*Element*, *[Referrable](#page-62-1)*

ConsumedProvided ServiceInstanceGroup

*Attribute Type Mult. Kind Note*

reference to an ECU specified with the ECU resource description.

String 0..1 attr This attribute represents a further description of the

**Tags:**

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

**Tags:**

**Tags:**

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Point.shortLabel

Connector/ ECU.

1..\* aggr CommunicationControllers of the ECU.

crypto primitive.

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

inter-Ecu Client/Server communication.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

each time a PNC is requested.

PNC\_PREPARE\_SLEEP.

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

PhysicalChannels which have Nm variant set to FULL

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

IPdu Groups are applicable for which Communication

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

associatedConsumedProvidedServiceInstance

*Class* **CryptoServicePrimitive**

*Class* **EcuInstance**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

commController Communication

<span id="page-56-1"></span>connector [Communication](#page-54-0)

Controller

[Connector](#page-54-0)

algorithm Secondary Family

associated Consumed Provided ServiceInstance Group

associatedPdur IPduGroup

pncPrepare SleepTimer

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

4

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

<span id="page-57-1"></span>**Table A.8: EcuInstance**

*Note* This element is used for AUTOSAR Pdus without attributes that are routed by the PduR. Please note that the category name of such Pdus is standardized in the AUTOSAR System Template.

*Base ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-57-0"></span>**Table A.9: GeneralPurposeIPdu**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-52-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

*PortStructuralElement*, [CryptoKeySlot,](#page-54-1) *CryptoServiceMapping*, DataPrototypeGroup, Data

5

58 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*[AbstractSecurityEventFilter](#page-20-2)*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, [BlockState,](#page-51-0) *BuildActionEntity*, BuildAction Environment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *[CommunicationConnector](#page-54-0)*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *Coupling*

Transformation, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleep OnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FM FeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FM FeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttribute Def, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPdu Mapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, Mac MulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, Mode DeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstance Memory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, Resource Consumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, Rpt ExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *Sdg Attribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, 5

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

**Tags:**atp.recommendedPackage=Pdus

*Element*, *Pdu*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

Boolean 0..1 attr If this parameter is available and set to true then all

and in the ERA.

*Class* **EcuInstance**

*Class* **GeneralPurposeIPdu**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Class Identifiable* (abstract)

pnc Synchronous Wakeup

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.10: Identifiable**

59 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

uuid String 0..1 attr The purpose of this attribute is to provide a globally

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mult. Kind Note*

4 [SecurityEventContextProps,](#page-32-1) *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *Timing Constraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

<span id="page-58-0"></span>desc [MultiLanguageOverview](#page-61-0) [Paragraph](#page-61-0)

*Class IdsCommonElement* (abstract)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=candidate

*Element*, *[Referrable](#page-62-1)*

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Class IdsMapping* (abstract)

*Subclasses [SecurityEventContextMapping](#page-31-0)*

*Class IdsPlatformInstantiation* (abstract)

detection system.

[PlatformModule](#page-61-4) [EthernetEndpoint](#page-61-4) [Configuration](#page-61-4)

*Subclasses* [IdsmModuleInstantiation](#page-60-3)

<span id="page-59-2"></span>network Interface **Tags:**atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Note* This meta-class represents a common base class for IDS related elements of the Security Extract. It

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses [IdsMapping](#page-59-1)*, [IdsmInstance,](#page-43-0) [IdsmProperties,](#page-60-0) [SecurityEventDefinition,](#page-16-4) [SecurityEventFilterChain](#page-19-0)

*Note* This meta-class serves as abstract base class for mappings related to an IDS design.

<span id="page-59-1"></span>**Table A.11: IdsCommonElement**

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-59-3"></span>**Table A.12: IdsMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class acts as an abstract base class for platform modules that implement the intrusion

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-57-0)*,

timeBase TimeBaseResource 0..1 ref This reference identifies the applicable time base

**Table A.13: IdsPlatformInstantiation**

60 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

\* ref This association contains the network configuration that shall be applied to an instance of an IDS entity.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=timeBase.timeBaseResource, time

**Tags:**atp.Status=candidate

Base.variationPoint.shortLabel atp.Status=candidate

resource.

**Tags:**

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-62-1)*

<span id="page-59-0"></span>does not contribute any specific functionality other than the ability to become the target of a reference.

*Class* **IdsmModuleInstantiation**

*Class* **IdsmProperties**

**Tags:**

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

*Class* **IdsmSignatureSupportAp**

*Aggregated by* [IdsmInstance](#page-43-0)[.signatureSupportAp](#page-43-6)

*Base ARObject*

<span id="page-60-1"></span>rateLimitation Filter

trafficLimitation

<span id="page-60-2"></span>Filter

<span id="page-60-3"></span>**Tags:**atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Note* This meta-class provides the ability to aggregate filters for security events.

atp.recommendedPackage=IdsMPropertiess

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-57-0)*, *[Ids](#page-59-3) [PlatformInstantiation](#page-59-3)*, *MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-62-1)*

<span id="page-60-0"></span>**Table A.14: IdsmModuleInstantiation**

*Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *[IdsCommonElement](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-60-4"></span>**Table A.15: IdsmProperties**

*Note* This meta-class defines, for the Adaptive Platform, the cryptographic algorithm and key to be used by the

<span id="page-60-5"></span>cryptoPrimitive String 1 attr This attribute defines the cryptographic algorithm to be

<span id="page-60-6"></span>keySlot [CryptoKeySlot](#page-54-1) 0..1 ref This reference denotes the cryptographic key to be used

**Table A.16: IdsmSignatureSupportAp**

61 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

IdsM instance for providing signature information in QSEv messages.

[IdsmRateLimitation](#page-27-2) \* aggr This aggregation represents the collection of rate

[IdsmTrafficLimitation](#page-27-3) \* aggr This aggregation represents the collection of traffic

SecurityFilterSet.

SecurityFilterSet.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

limitation filters for security events in the enclosing

limitation filters for security events in the enclosing

used for providing authentication information in QSEv messages. The content of this attribute shall comply to the "Cryptographic Primitives Naming Convention".

by the cryptographic algorithm for providing authentication information in QSEv messages.

*Note* This meta-class defines the attributes for the IdsM configuration on a specific machine.

providing authentication information in QSEv messages.

by the cryptographic algorithm for providing authentication information in QSEv messages.

**Tags:**atp.Status=candidate

<span id="page-61-0"></span>**Tags:**atp.Status=candidate

<span id="page-61-2"></span>[CryptoServiceKey](#page-55-1) 0..1 ref This reference denotes the cryptographic key to be used

Modification.change, Modification.reason, ScaleConstr.desc, SdgCaption.desc, SwRecordLayoutGroup.

**Tags:**

<span id="page-61-4"></span>xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

*Class* **IdsmSignatureSupportCp**

*Aggregated by* [IdsmInstance](#page-43-0)[.signatureSupportCp](#page-44-5)

*Class* **MultiLanguageOverviewParagraph**

*Package* M2::MSR::Documentation::TextModel::MultilanguageData

*Attribute Type Mult. Kind Note*

*Class* **PlatformModuleEthernetEndpointConfiguration**

communication on a VLAN.

*Attribute Type Mult. Kind Note*

EthernetCommunication

Implementation

*Aggregated by* [ARPackage](#page-52-2)[.element](#page-53-1)

Connector

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

*Note* This is the content of a multilingual paragraph in an overview item.

desc, SwRecordLayoutV.desc, VariationPoint.desc

*Base ARObject*

*Base ARObject*

cryptoService

<span id="page-61-3"></span>Key

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* This meta-class defines, for the Classic Platform, the cryptographic algorithm and key to be used by the

authentication [CryptoServicePrimitive](#page-55-0) 0..1 ref This reference dennotes the cryptographic primitives for

**Table A.17: IdsmSignatureSupportCp**

*Aggregated by* Caption.desc, CompuScale.desc, *Describable*.desc, *[Identifiable](#page-57-0)*[.desc,](#page-58-0) LabeledItem.itemLabel,

l2 LOverviewParagraph 1..\* aggr This represents the text in one particular language.

**Table A.18: MultiLanguageOverviewParagraph**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

**Table A.19: PlatformModuleEthernetEndpointConfiguration**

62 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:**atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base [ARElement](#page-52-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-62-1)*

<span id="page-61-1"></span>IdsM instance for providing signature information in QSEv messages.

*Class PortPrototype* (abstract)

*Class Referrable* (abstract)

*Class* **SecurityEventContextData**

*Base ARObject*

*Base ARObject*

shortName Fragment

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [SecurityEventContextProps.](#page-32-1)[contextData](#page-32-4)

be provided for this SecurityEventDefinition.

<span id="page-62-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-57-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-1)*

<span id="page-62-1"></span>**Table A.20: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-62-2"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

EventDefinition. If this meta-class does not exist for a SecurityEventDefinition, then no context data shall

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-62-3"></span>**Table A.21: Referrable**

*Note* This meta-class represents the possibility that context data can be attached to the aggregating Security

**Table A.22: SecurityEventContextData**

63 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class* **SymbolProps**

namespace.

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-62-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

namespace, [SecurityEventDefinition.](#page-16-4)[eventSymbolName](#page-16-5)

*Note* If applied to Classic Platform: This meta-class represents the ability to attach with the symbol attribute a

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table A.23: SymbolProps**

64 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-63-0"></span>symbolic name that is conform to C language requirements to another meta-class, e.g. AtomicSw ComponentType, that is a potential subject to a name clash on the level of RTE source code. If applied to Adaptive Platform: This meta-class represents the ability to contribute a part of a

*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *PortInterface*.

<span id="page-64-0"></span>**B Upstream Mapping**

Template and Security Extract Template).

in order to answer typical questions like:

**bsw module:** Name of BSW module

**bsw type:** Type of parameter

mains

**mapping type:**

the needs defined by the systems engineer?

Please note that the tables contain the following columns:

**bsw desc:** Description from the configuration document

**m2 param:** Name of the upstream template parameter

• full: all data can be automatically mapped

**m2 description:** Description from the upstream template definition

• local: no mapping needed since parameter local to BSW

• partial: some data can be automatically mapped but not all

of ECU Extract of System Description?

**bsw context:** Reference to parameter container

**bsw param:** Name of the BSW parameter

This chapter describes the mapping of the ECU Configuration parameters (M1 model) onto the meta-classes and attributes of the AUTOSAR upstream templates (System Template, SW Component Template, ECU Resource Template, Diagnostic Extract

The relationships between upstream templates and ECU Configuration are described

• How shall a supplier use the information in a System Description in order to fulfill

• How is a tool vendor supposed to generate an ECU Configuration Description out

**m2 template:** System Template, SW Component Template, ECU Resource Template

**mapping rule:** Textual description on how to transform between M2 and BSW do-

65 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-64-1"></span>**B.1 Introduction**

full

partial

<span id="page-65-0"></span>**B.2 IdsM**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

SecurityEventContextData.

**BSW Module BSW Context**

Definition. **M2 Parameter**

**Template Description**

**BSW Module BSW Context**

SecurityExtractTemplate::[BlockState](#page-51-0)

identified by its IdsMBlockStateID.

**BSW Module BSW Context**

Buffer that is reserved to store the context data of SEvs.

SecurityExtractTemplate::[SecurityEventContextData](#page-62-3)

IdsM IdsM/IdsMConfiguration

**BSW Parameter BSW Type**

active state is reported by the BswM via IdsM\_BswM\_StateChanged().

IdsM IdsM/IdsMConfiguration/IdsMBufferConfiguration **BSW Parameter BSW Type**

references the block state which is currently active in the IdsM.

IdsMBlockState ECUC-PARAM-CONF-CONTAINER-DEF

Configuration of an IdsM blocking state used in the IdsMStateBlockFilter to suspend the collection of security events. The

This meta-class defines a block state that is part of the collection of block states belonging to a specific IdsmInstance. The IdsM shall discard any reported security event that is mapped to a filter chain containing a SecurityEventStateFilter that

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00020]

The (M2) BlockState is identified by its EventName (shortName or eventSymbolName) which is unique within the enclosing (M2) IdsmInstance and shall be directly mapped to an IdsMBlockState

IdsMContextDataBuffer ECUC-PARAM-CONF-CONTAINER-DEF

Depending on the type of SEv that is processed, there can be significant differences in sizes of the context data.

This meta-class represents the possibility that context data can be attached to the aggregating SecurityEventDefinition. If this meta-class does not exist for a SecurityEventDefinition, then no context data shall be provided for this SecurityEvent

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00046]

5

66 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

In the SECXT, the context data availability is defined per SecurityEventContextProps while in the EcuC of IdsM, the context data buffers are configured "globally"(i.e. IdsM-wide). Therefore, the correct context data buffer configuration for the IdsM needs to be derived from all (M2) Security EventContextProps that are mapped to the (M2) IdsmInstance and which aggregate a (M2)

IdsM IdsM/IdsMConfiguration/IdsMBufferConfiguration/IdsMContextDataBuffer

IdsMContextDataBufferSize ECUC-INTEGER-PARAM-DEF

**BSW Parameter BSW Type**

partial

partial

4

This meta-class represents the possibility that context data can be attached to the aggregating SecurityEventDefinition. If this meta-class does not exist for a SecurityEventDefinition, then no context data shall be provided for this SecurityEvent

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00047]

The number of buffers with the configured buffer size specified in IdsMContextDataBufferSize. It is recommended to

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00048]

5

67 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

This meta-class represents the possibility that context data can be attached to the aggregating SecurityEventDefinition. If this meta-class does not exist for a SecurityEventDefinition, then no context data shall be provided for this SecurityEvent

In the SECXT, the context data availability is defined per SecurityEventContextProps while in the EcuC of IdsM, the context data buffers are configured "globally"(i.e. IdsM-wide). Therefore, the correct context data buffer configuration for the IdsM needs to be derived from all (M2) Security EventContextProps that are mapped to the (M2) IdsmInstance and which aggregate a (M2)

IdsM IdsM/IdsMConfiguration/IdsMBufferConfiguration/IdsMContextDataBuffer

IdsMNumberOfContextDataBuffers ECUC-INTEGER-PARAM-DEF

In the SECXT, the context data availability is defined per SecurityEventContextProps while in the EcuC of IdsM, the context data buffers are configured "globally"(i.e. IdsM-wide). Therefore, the correct context data buffer configuration for the IdsM needs to be derived from all (M2) Security EventContextProps that are mapped to the (M2) IdsmInstance and which aggregate a (M2)

IdsMEvent ECUC-PARAM-CONF-CONTAINER-DEF

**BSW Parameter BSW Type**

configure an appropriate number of buffers depending on the configured SEvs.

SecurityExtractTemplate::[SecurityEventContextData](#page-62-3)

Size of the context data buffer in bytes. It is recommended to configure buffers with an appropriate size depending on the

**BSW Description**

configured SEvs. **Template Description**

SecurityEventContextData.

**BSW Description**

Definition. **M2 Parameter**

**Template Description**

SecurityEventContextData.

**BSW Description**

**Template Description**

**BSW Module BSW Context**

IdsM IdsM/IdsMConfiguration

**BSW Parameter BSW Type**

Configuration of the IdsM Event unit which is reported by a sensor and its parameters.

This meta-class defines a security-related event as part of the intrusion detection system.

**BSW Module BSW Context**

SecurityExtractTemplate::[SecurityEventContextData](#page-62-3)

Definition. **M2 Parameter**

full

4

**Mapping Rule Mapping Type**

The external security event ID which is reported to the sink. There are two different value ranges depending on the

Generic User Event ID is defined by the user. Used when a SW-C / Application references the SEv. Generic ID range:

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00032]

This meta-class represents the ability to create an association between a collection of security events, an IdsM instance

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00030]

68 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

Standarized SEv ID is defined by the AUTOSAR specification. This ID is usually derived from the SecXT. Standard ID range:

This attribute represents the numerical identification of the defined security event. The identification shall be unique within the

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00017]

1:1 mapping full

**M2 Parameter**

**BSW Description**

referencing module:

0x0000 - 0x8000

0x8000 - 0xFFFE.

scope of the IDS. **M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

**Template Description**

0xFFFF is considered an invalid ID

SecurityExtractTemplate::SecurityEventDefinition.[id](#page-16-6)

IdsM IdsM/IdsMConfiguration/IdsMEvent

SecurityExtractTemplate::[SecurityEventContextMapping](#page-31-0)

IdsMFilterChain shall be the target of this reference.

**BSW Parameter BSW Type**

IdsMFilterChainRef ECUC-REFERENCE-DEF

which handles the security events and the filter chains applicable to the security events.

The (M2) SecurityEventDefinition (corresponding to the IdsMEvent enclosing this reference) that is referenced by (M2) SecurityEventContextProps which in turn is aggregated by (abstract M2) SecurityEventContextMapping references the (M2) SecurityEventFilterChain whose corresponding

**BSW Module BSW Context**

Reference to a configured IdsM filter chain.

SecurityExtractTemplate::[SecurityEventDefinition](#page-16-4)

IdsM IdsM/IdsMConfiguration/IdsMEvent

**BSW Parameter BSW Type**

IdsMExternalEventId ECUC-INTEGER-PARAM-DEF

**BSW Module BSW Context**

**BSW Module BSW Context**

(DETAILED\_BYPASSING\_FILTERS)

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

valid

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMEvent

**BSW Parameter BSW Type**

data or forwarded without context data. The parameter determines if the SEv is either:

This attribute defines the default reporting mode for the referenced security event.

SecurityExtractTemplate::SecurityEventContextProps.[defaultReportingMode](#page-32-2)

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

SecurityExtractTemplate::SecurityEventReportingModeEnum.[briefBypassingFilters](#page-34-2)

**BSW Parameter BSW Type**

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[brief](#page-34-1)

IdsMReportingModeFilter ECUC-ENUMERATION-PARAM-DEF

The reporting mode filter defines the level of detail of the reporting. Whether SEv should be dropped, forwarded with context

- dropped (OFF) - sent without context data (BRIEF) - sent with context data (DETAILED) - sent without context data, ignoring the rest of the filter chain (BRIEF\_BYPASSING\_FILTERS) - sent with context data ignoring the rest of the filter chain

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00036]

Only the main security event properties such as its ID are processed. Any additional context data (if existing) is discarded.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

1:1 mapping full

BRIEF ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

BRIEF\_BYPASSING\_FILTERS ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

The reported security event without its context data (if existing) is processed further but the filter chain is bypassed.

**Mapping Rule Mapping Type**

5

69 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

4 **Mapping Status ECUC Parameter ID**

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

**BSW Parameter BSW Type**

DETAILED ECUC-ENUMERATION-LITERAL-DEF

The main properties and the context data (if existing) of the reported security event are processed further.

1:1 mapping full

DETAILED\_BYPASSING\_FILTERS ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

OFF ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

SecurityExtractTemplate::SecurityEventReportingModeEnum.[detailedBypassingFilters](#page-34-4)

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

The reported security event is not further processed by the IdsM and therefore discarded.

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[off](#page-35-6)

The reported security event including its context data (if existing) is processed further but the filter chain is bypassed.

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

5

70 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**Mapping Status ECUC Parameter ID**

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[detailed](#page-34-3)

valid

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

valid

**Template Description**

valid

**Template Description**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

4 **Mapping Status ECUC Parameter ID**

valid

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

SecurityEventThresholdFilter.

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

IdsM IdsM/IdsMConfiguration

Instance) - Traffic Limitation (per IdsM Instance)

SecurityExtractTemplate::[SecurityEventFilterChain](#page-19-0)

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

**BSW Parameter BSW Type**

IdsM IdsM/IdsMConfiguration/IdsMEvent

If there is only one instance of a sensor, the default ID is 0.

**BSW Parameter BSW Type**

The instance ID of the sensor which reports security events to the IdsM.

SecurityExtractTemplate::SecurityEventContextProps.[sensorInstanceId](#page-33-6)

**BSW Parameter BSW Type**

A filter chain is a combination of filters that affects one or more SEvs.

IdsMSensorInstanceId ECUC-INTEGER-PARAM-DEF

This attribute defines the ID of the security sensor that detects the referenced security event.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00031]

A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later - drops SEv - stores SEv - modifies SEv Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM

This meta-class represents a configurable chain of filters used to qualify security events. The different filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEveryNFilter, SecurityEventAggregationFilter,

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00016]

5

71 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsMBlockStateFilter ECUC-PARAM-CONF-CONTAINER-DEF

1:1 mapping full

IdsMFilterChain ECUC-PARAM-CONF-CONTAINER-DEF

full

4

This meta-class represents the configuration of a state filter for security events. The referenced states represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00021]

For the CP, this reference defines the states of the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the currently active block state in the IdsM is one of the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00051]

The (M2) reference blockIfStateActiveCp referencing a (M2) BlockState shall be mapped to an Ids MBlockStateReference that references the IdsMBlockState which corresponds to the (M2) Block

IdsMEventAggregationFilter ECUC-PARAM-CONF-CONTAINER-DEF

If there was no incoming SEv until the end of the aggregation time interval, no message will be sent.

All received events of a certain event ID that are received by this filter during a single aggregation time interval are not

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration of "Ids

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the

5

72 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

This state filter drops SEvs if the current State reported by the BswM is in this state filter list.

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMBlockStateFilter

IdsMBlockStateReference ECUC-REFERENCE-DEF

**BSW Parameter BSW Type**

referenced block listed states, the IdsM shall discard the reported security event.

SecurityExtractTemplate::SecurityEventStateFilter.[blockIfStateActiveCp](#page-22-6)

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

**BSW Parameter BSW Type**

whether the IdsM instance runs on the Classic or the Adaptive Platform).

SecurityExtractTemplate::[SecurityEventStateFilter](#page-21-0)

The collection of SEvs during this state will be suspended.

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

forwarded immediately.

MContextDataSourceSelector".

aggregation buffer is cleared.

**Template Description**

State,.

**Template Description**

**Template Description**

4 This meta-class represents the aggregation filter that aggregates all security events occurring within a configured time frame

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00024]

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventAggregationFilter

IdsMContextDataSourceSelector ECUC-ENUMERATION-PARAM-DEF

IDSM\_FILTERS\_CTX\_USE\_FIRST = ContextData of first received SEv is used for resulting QSEv. IDSM\_FILTERS\_CTX\_USE\_LAST = ContextData of last received SEv is used for resulting QSEv.

The resulting SEv from the aggregation filter contains the context data from one of the following two sources:

This attributes defines whether the context data of the first or last time-aggregated security event shall be used for the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00026]

1:1 mapping full

This attribute represents the configuration of the minimum time window in seconds for the aggregation filter.

1:1 mapping full

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00025]

73 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventAggregationFilter

IdsMEventAggregationTimeInterval ECUC-FLOAT-PARAM-DEF

SecurityExtractTemplate::SecurityEventAggregationFilter.[minimumIntervalLength](#page-24-2)

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventAggregationFilter.[contextDataSource](#page-24-3)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

Length of the aggregation time interval (as float in seconds).

into one (i.e. the last reported) security event.

**BSW Module BSW Context**

SecurityExtractTemplate::[SecurityEventAggregationFilter](#page-23-3)

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

resulting qualified security event.

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

equal or greater than 'p' are forwarded.

subsequent events start to pass the filter.

**BSW Module BSW Context**

**BSW Description**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**Template Description**

the filter. **M2 Parameter**

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

SecurityExtractTemplate::[SecurityEventThresholdFilter](#page-25-3)

**BSW Parameter BSW Type**

and forwards all other incoming SEvs immediately until the end of the time interval.

IdsMEventThresholdFilter ECUC-PARAM-CONF-CONTAINER-DEF

During each time interval "IdsMEventThresholdTimeInterval", the filter drops the first "IdsMEventThresholdNumber - 1" SEvs

This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable time interval) a configurable number of security events . All subsequently arriving security events (within the configured time interval) pass

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00027]

This parameter assigns the threshold 'p' for each SEv ID affected by this threshold filter. All SEvs ' p-1' are dropped, SEvs

This attribute configures the threshold number, i.e. how many security events in the configured time frame are dropped before

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00029]

5

74 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventThresholdFilter

IdsMEventThresholdTimeInterval ECUC-FLOAT-PARAM-DEF

This attribute configures the time interval in seconds for one threshold filter operation.

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventThresholdFilter

IdsMEventThresholdNumber ECUC-INTEGER-PARAM-DEF

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventThresholdFilter.[thresholdNumber](#page-25-5)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

SecurityExtractTemplate::SecurityEventThresholdFilter.[intervalLength](#page-25-4)

Length of the threshold time interval (as float in seconds).

4

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00028]

**Mapping Rule Mapping Type**

1:1 mapping full

IdsMForwardEveryNthFilter ECUC-PARAM-CONF-CONTAINER-DEF

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMForwardEveryNthFilter

IdsMNthParameter ECUC-INTEGER-PARAM-DEF

**BSW Parameter BSW Type**

events (n-1) shall be dropped after a sampled event until a new sample is created.

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventOneEveryNFilter.[n](#page-23-5)

This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for security events.

**Mapping Rule Mapping Type**

For each SEv ID for which this filter is configured, this parameter assigns the appropriate n. Only 1 from n SEvs will be

This attribute represents the configuration of the sampling filter, i.e. it configures the parameter "n" that controls how many

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00023]

5

75 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsMGlobalRateLimitationFilters ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00022]

Out of all incoming SEVs, drop all but every nth. Those will be forwarded without modification.

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

Global rate limitation filters for all SEvs.

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

forwarded.

**M2 Parameter**

**BSW Description**

**Template Description**

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

SecurityExtractTemplate::[SecurityEventOneEveryNFilter](#page-23-4)

**BSW Parameter BSW Type**

4

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00008]

For configurable time intervals of length "IdsMRateLimitationTimeInterval" this filter forwards all the SEvs until reaching the

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current

This meta-class represents the configuration of a rate limitation filter for security events. This means that security events are dropped if the number of events (of any type) processed within a configurable time window is greater than a configurable

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00053]

This attribute configures the threshold for dropping security events if the number of all processed security events exceeds the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00055]

76 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterEventRateLimitation

IdsMRateLimitationMaximumEvents ECUC-INTEGER-PARAM-DEF

The maximum number of SEvs which are passed on by this filter in a single rate limitation time interval.

1:1 mapping full

1:1 mapping full

IdsMFilterEventRateLimitation ECUC-PARAM-CONF-CONTAINER-DEF

This meta-class provides the ability to aggregate filters for security events.

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters **BSW Parameter BSW Type**

Note: Each possible SEv counts as a single one, regardless of its counter value.

**BSW Parameter BSW Type**

SecurityExtractTemplate::IdsmRateLimitation.[maxEventsInInterval](#page-27-5)

**M2 Parameter**

**BSW Description**

IdsM instance.

threshold. **M2 Parameter**

**Template Description**

**BSW Description**

**M2 Parameter**

**Template Description**

SecurityExtractTemplate::[IdsmProperties](#page-60-0)

**BSW Module BSW Context**

limit "IdsMRateLimitationMaximumEvents". The limit is measured in number of incoming SEvs.

SecurityExtractTemplate::[IdsmRateLimitation](#page-27-2)

**BSW Module BSW Context**

threshold in the respective time interval.

**BSW Module BSW Context**

**BSW Module BSW Context**

The limit is measured in incoming amount of bytes.

SecurityExtractTemplate::[IdsmTrafficLimitation](#page-27-3)

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

greater than a configurable threshold.

**BSW Module BSW Context**

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterEventRateLimitation

This attribute configures the length of the time interval in seconds for dropping security events if the number of all processed

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00054]

1:1 mapping full

IdsMFilterTrafficLimitation ECUC-PARAM-CONF-CONTAINER-DEF

length of the traffic limitation time interval is configurable in "IdsMTrafficLimitationTimeInterval". This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM instance.

The traffic limitation filter forwards all the incoming SEvs until reaching the limit "IdsMTrafficLimitationMaximumBytes".

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes "IdsMTrafficLimitationMaximumBytes". The

This meta-class represents the configuration of a traffic limitation filter for Security Events. This means that security events are dropped if the size (in terms of bandwidth) of security events (of any type) processed within a configurable time window is

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00056]

5

77 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterTrafficLimitation

IdsMTrafficLimitationMaximumBytes ECUC-INTEGER-PARAM-DEF

The maximum number of bytes to be sent out by the IdsM in a single traffic limitation time interval.

**BSW Parameter BSW Type**

**BSW Parameter BSW Type**

Time interval length of the event rate limitation filter (as float in seconds). Note: Shall be configured as a multiple of the IdsM main function period.

SecurityExtractTemplate::IdsmRateLimitation.[timeInterval](#page-27-4)

IdsMRateLimitationTimeInterval ECUC-FLOAT-PARAM-DEF

security events exceeds the configurable threshold within the respective time interval.

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters **BSW Parameter BSW Type**

4 This attribute configures the threshold for dropping security events if the size of all processed security events exceeds the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00058]

This attribute configures the length of the time interval in seconds for dropping security events if the size of all processed

**Mapping Rule Mapping Type**

The unique identifier of the sending IdsM instance. This ID helps identifying the origin of a SEv, together with the SEv

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00007]

78 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

1:1 mapping full

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00057]

1:1 mapping full

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterTrafficLimitation

IdsMTrafficLimitationTimeInterval ECUC-FLOAT-PARAM-DEF

security events exceeds the configurable threshold within the respective time interval.

threshold in the respective time interval.

**BSW Module BSW Context**

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

SecurityExtractTemplate::IdsmTrafficLimitation.[maxBytesInInterval](#page-28-1)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

**BSW Parameter BSW Type**

configuration parameters: ExternalEventId and the IdsMSensorInstanceId.

SecurityExtractTemplate::IdsmInstance.[idsmInstanceId](#page-43-5)

Note: There is only one IdsM (from the AUTOSAR Classic Platform) instance per ECU.

IdsMInstanceId ECUC-INTEGER-PARAM-DEF

This attribute is used to provide a source identification in the context of reporting security events..

Length of the traffic limitation time interval (as float in seconds).

SecurityExtractTemplate::IdsmTrafficLimitation.[timeInterval](#page-28-0)

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

full

full

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

providing signature information in QSEv messages.

**BSW Module BSW Context**

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

calculated by the crypto services.

SecurityExtractTemplate::[IdsmSignatureSupportCp](#page-61-1)

IdsM IdsM/IdsMGeneral/IdsMSignature

This meta-class has the ability to represent a crypto primitive.

Primitive and the configured (M2) CryptoServiceKey (if existing).

**BSW Parameter BSW Type**

This meta-class has the ability to represent a crypto key.

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description CryptoServicePrimitive:**

**CryptoServiceKey:**

[CryptoServiceKey](#page-55-1)

**BSW Description**

**Template Description**

**M2 Parameter**

**Template Description**

**BSW Parameter BSW Type**

If this container exists all qualified security events are signed by the crypto service.

If the aggregation in the role (M2) signatureSupportCp exists, then the (M1) subcontainer Ids

IdsMSignatureLength ECUC-INTEGER-PARAM-DEF

This parameter defines the length of the signature in bytes calculated by the crypto service.

The (M1) IdsMSignatureLength needs to be deduced from the configured (M2) CryptoService

IdsMSignatureSupport ECUC-BOOLEAN-PARAM-DEF

MSignature shall be instantiated to hold the respective signature configuration.

**BSW Parameter BSW Type**

IdsMSignature ECUC-PARAM-CONF-CONTAINER-DEF

This meta-class defines, for the Classic Platform, the cryptographic algorithm and key to be used by the IdsM instance for

**Mapping Rule Mapping Type**

SystemTemplate::SecureCommunication::[CryptoServicePrimitive](#page-55-0), SystemTemplate::SecureCommunication:[:](#page-55-1)

**Mapping Rule Mapping Type**

This parameter enables/disables the functionality of sending messages to the network with a signature of encryption

5

79 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00011]

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00059]

full

full

4 The existence of this aggregation specifies that the IdsM shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00009]

The existence of this attribute specifies that the IdsM shall add a timestamp to the QSEv messages it sends onto the network.

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string defines a proprietary timestamp

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to avoid

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00060]

This parameter speciies if the origin of the timestamp is from the AUTOSAR stack or from the application (custom timestamp).

The existence of this attribute specifies that the IdsM shall add a timestamp to the QSEv messages it sends onto the network.

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string defines a proprietary timestamp

5

80 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to avoid

If the (M2) attribute timestampFormat exists, then the (M1) subcontainer IdsMTimestamp shall be

IdsMTimestampOption ECUC-ENUMERATION-PARAM-DEF

If the aggregation in the role (M2) signatureSupportCp exists, then IdsMSignatureSupport = TRUE.

IdsMTimestamp ECUC-PARAM-CONF-CONTAINER-DEF

specifically for the Classic Platform.

Otherwise, IdsMSignatureSupport = FALSE.

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

SecurityExtractTemplate::IdsmInstance.[signatureSupportCp](#page-44-5)

**BSW Parameter BSW Type**

If this container exists a timestamp field is added to all qualified security events.

SecurityExtractTemplate::IdsmInstance.[timestampFormat](#page-44-4)

instantiated to hold the respective timestamp configuration.

IdsM IdsM/IdsMGeneral/IdsMTimestamp

**BSW Parameter BSW Type**

I.e., if this attribute does not exist, no timestamp shall be added to the QSEv messages.

**BSW Module BSW Context**

**BSW Description**

format.

collisions. **M2 Parameter**

**Template Description**

I.e., if this attribute does not exist, no timestamp shall be added to the QSEv messages.

**M2 Parameter**

**BSW Description**

format.

collisions. **M2 Parameter**

**Template Description**

full

4

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00012]

81 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**Mapping Rule Mapping Type**

If (M2) timestampFormat is "AUTOSAR", then IdsMTimeStampOption = "AUTOSAR". Otherwise,

SecurityExtractTemplate::IdsmInstance.[timestampFormat](#page-44-4)

IdsMTimeStampOption = "Custom"

<span id="page-81-0"></span>**C Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[9\]](#page-4-8).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [C.1](#page-81-1) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[IdsDesign.](#page-15-2)[element](#page-15-3) element.idsCommonElement, element.variation

[IdsmInstance.](#page-43-0)[ecuInstance](#page-43-3) ecuInstance.ecuInstance, ecuInstance.variation

[IdsmInstance.](#page-43-0)[trafficLimitationFilter](#page-44-3) trafficLimitationFilter.idsmTrafficLimitation, traffic

[SecurityEventContextMapping](#page-31-0)[.idsmInstance](#page-31-2) idsmInstance.idsmInstance, idsmInstance.variation

[SecurityEventContextMapping](#page-31-0)[.mappedSecurityEvent](#page-31-1) mappedSecurityEvent.shortName, mappedSecurity

[SecurityEventContextMappingCommConnector](#page-39-1)[.commConnector](#page-40-3) commConnector.communicationConnector, comm

[SecurityEventContextProps](#page-32-1)[.contextData](#page-32-4) contextData, contextData.variationPoint.shortLabel [SecurityEventContextProps](#page-32-1)[.securityEvent](#page-33-4) securityEvent.securityEventDefinition, security

**Table C.1: Usage of splitable elements**

82 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[SecurityEventDefinition.](#page-16-4)[eventSymbolName](#page-16-5) eventSymbolName.shortName

[SecurityEventContextMapping](#page-31-0)[.filterChain](#page-31-3) filterChain.securityEventFilterChain, filter

[IdsmInstance.](#page-43-0)[rateLimitationFilter](#page-43-2) rateLimitationFilter.idsmRateLimitation, rate

Point.shortLabel

Point.shortLabel

Point.shortLabel

LimitationFilter.variationPoint.shortLabel

LimitationFilter.variationPoint.shortLabel

Chain.variationPoint.shortLabel

Event.variationPoint.shortLabel

Event.variationPoint.shortLabel

Connector.variationPoint.shortLabel

and the applicable value of the tagged value atp.Splitkey.

[IdsmInstance.](#page-43-0)[idsmModuleInstantiation](#page-43-4) idsmModuleInstantiation

[IdsmInstance.](#page-43-0)[signatureSupportAp](#page-43-6) signatureSupportAp [IdsmInstance.](#page-43-0)[signatureSupportCp](#page-44-5) signatureSupportCp

<span id="page-81-1"></span>*Name of splitable element Splitkey*

<span id="page-82-0"></span>**D Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[9\]](#page-4-8).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [D.1](#page-82-1) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

83 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-82-1"></span>*Variation Point Latest Binding Time* [IdsDesign.](#page-15-2)[element](#page-15-3) systemDesignTime [IdsmInstance.](#page-43-0)[ecuInstance](#page-43-3) systemDesignTime [IdsmInstance.](#page-43-0)[rateLimitationFilter](#page-43-2) preCompileTime [IdsmInstance.](#page-43-0)[trafficLimitationFilter](#page-44-3) preCompileTime [SecurityEventContextMapping](#page-31-0)[.filterChain](#page-31-3) preCompileTime [SecurityEventContextMapping](#page-31-0)[.idsmInstance](#page-31-2) systemDesignTime [SecurityEventContextMapping](#page-31-0)[.mappedSecurityEvent](#page-31-1) preCompileTime [SecurityEventContextMappingCommConnector](#page-39-1)[.commConnector](#page-40-3) preCompileTime [SecurityEventContextProps](#page-32-1)[.contextData](#page-32-4) systemDesignTime [SecurityEventContextProps](#page-32-1)[.securityEvent](#page-33-4) systemDesignTime

<span id="page-83-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R20-11**

<span id="page-83-2"></span>**E.1.1 Added Traceables in R20-11**

001043] Semantics of [IdsDesign](#page-15-2)

[\[TPS\\_SECXT\\_01000\]](#page-17-1) Semantics of SecurityEventSet

[\[TPS\\_SECXT\\_01001\]](#page-16-2) Semantics of [SecurityEventDefinition](#page-16-4) [\[TPS\\_SECXT\\_01002\]](#page-16-3) EventName of [SecurityEventDefinition](#page-16-4)

[\[TPS\\_SECXT\\_01005\]](#page-33-3) Semantics of [SecurityEventContextData](#page-62-3)

[Definition](#page-16-4)s [\[TPS\\_SECXT\\_01008\]](#page-20-1) Semantics of [SecurityEventStateFilter](#page-21-0) [\[TPS\\_SECXT\\_01009\]](#page-22-3) Semantics of [SecurityEventOneEveryNFilter](#page-23-4) [\[TPS\\_SECXT\\_01010\]](#page-23-1) Semantics of [SecurityEventAggregationFilter](#page-23-3)

[DataSource](#page-24-3)

[\[TPS\\_SECXT\\_01014\]](#page-26-1) Semantics of [IdsmRateLimitation](#page-27-2) [\[TPS\\_SECXT\\_01015\]](#page-27-1) Semantics of [IdsmTrafficLimitation](#page-27-3) [\[TPS\\_SECXT\\_01016\]](#page-30-1) Semantics of SecurityEventMapping

Mode

[\[TPS\\_SECXT\\_01003\]](#page-17-2) Semantics of attribute [SecurityEventDefinition](#page-16-4).[id](#page-16-6) [\[TPS\\_SECXT\\_01004\]](#page-17-3) Textual description of [SecurityEventDefinition](#page-16-4)

[\[TPS\\_SECXT\\_01006\]](#page-18-2) Filtering Semantics of [SecurityEventFilterChain](#page-19-0)

[\[TPS\\_SECXT\\_01012\]](#page-24-1) Semantics of [SecurityEventThresholdFilter](#page-25-3) [\[TPS\\_SECXT\\_01013\]](#page-25-2) Final Qualification of a [SecurityEventDefinition](#page-16-4)

ContextBswModule

[\[TPS\\_SECXT\\_01018\]](#page-36-2) Semantics of SecurityEventMappingContextBswModule

ContextFunctionalCluster

[\[TPS\\_SECXT\\_01020\]](#page-37-2) Semantics of SecurityEventMappingContextFunctionalCluster

5

84 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Applicability of [SecurityEventFilterChain](#page-19-0) towards [SecurityEvent-](#page-16-4)

Semantics of attribute [SecurityEventAggregationFilter](#page-23-3).[context-](#page-24-3)

Semantics of attribute SecurityEventMapping.defaultReporting-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

**Number Heading**

[TPS\_SECXT\_-

[\[TPS\\_SECXT\\_01007\]](#page-18-3)

[\[TPS\\_SECXT\\_01011\]](#page-23-2)

[\[TPS\\_SECXT\\_01017\]](#page-33-2)

[\[TPS\\_SECXT\\_01019\]](#page-36-1)

[\[TPS\\_SECXT\\_01021\]](#page-37-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-83-1"></span>**E.1 Constraint and Specification Item History of this document**

4

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0)

Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0) through SecurityEventMappingContextFunctionalCluster on AP

Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0)

Association of [SecurityEventDefinition](#page-16-4)s with an [IdsmInstance](#page-43-0)

through SecurityEventMappingContextBswModule on CP

through SecurityEventMappingContextCommConnector

through SecurityEventMappingContextApplication

[\[TPS\\_SECXT\\_01041\]](#page-35-3) Semantics of attribute SecurityEventMapping.persistentStorage [\[TPS\\_SECXT\\_01042\]](#page-35-4) Semantics of attribute SecurityEventMappingProps.severity

**Table E.1: Added Traceables in R20-11**

85 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

[\[TPS\\_SECXT\\_01022\]](#page-38-1) Semantics of SecurityEventMappingContextCommConnector

[\[TPS\\_SECXT\\_01024\]](#page-40-2) Semantics of SecurityEventMappingContextApplication

ContextCommConnector

ContextApplication

[\[TPS\\_SECXT\\_01028\]](#page-44-2) Semantics of attribute [IdsmInstance](#page-43-0).[idsmInstanceId](#page-43-5) [\[TPS\\_SECXT\\_01029\]](#page-45-2) Semantics of attribute [IdsmInstance](#page-43-0).timestampSupport [\[TPS\\_SECXT\\_01030\]](#page-45-3) Semantics of attribute [IdsmInstance](#page-43-0).[timestampFormat](#page-44-4) [\[TPS\\_SECXT\\_01031\]](#page-45-4) Semantics of attribute [IdsmInstance](#page-43-0).signatureSupport

[\[TPS\\_SECXT\\_01026\]](#page-42-1) Semantics of [IdsmInstance](#page-43-0) on CP [\[TPS\\_SECXT\\_01027\]](#page-42-2) Semantics of [IdsmInstance](#page-43-0) on AP

[\[TPS\\_SECXT\\_01032\]](#page-46-0) Semantics of [IdsmSignatureSupportCp](#page-61-1) [\[TPS\\_SECXT\\_01033\]](#page-46-1) Semantics of [IdsmSignatureSupportAp](#page-60-4)

[\[TPS\\_SECXT\\_01038\]](#page-48-3) Network configuration of an [IdsmInstance](#page-43-0) on CP [\[TPS\\_SECXT\\_01039\]](#page-49-1) Network configuration of an [IdsmInstance](#page-43-0) on AP [\[TPS\\_SECXT\\_01040\]](#page-32-0) Semantics of SecurityEventMappingProps

**Number Heading**

[\[TPS\\_SECXT\\_01023\]](#page-39-0)

[\[TPS\\_SECXT\\_01025\]](#page-40-1)

[\[TPS\\_SECXT\\_01034\]](#page-47-1)

[\[TPS\\_SECXT\\_01035\]](#page-47-2)

[\[TPS\\_SECXT\\_01036\]](#page-47-3)

[\[TPS\\_SECXT\\_01037\]](#page-48-2)

none

none

<span id="page-84-0"></span>**E.1.2 Changed Traceables in R20-11**

<span id="page-84-1"></span>**E.1.3 Deleted Traceables in R20-11**

<span id="page-85-0"></span>**E.1.4 Added Constraints in R20-11**

[ber](#page-25-5)

[\[constr\\_5600\]](#page-17-4) Valid interval for attribute [SecurityEventDefinition](#page-16-4).[id](#page-16-6)

[\[constr\\_5602\]](#page-22-7) Valid interval for attribute [SecurityEventOneEveryNFilter](#page-23-4).[n](#page-23-5)

[\[constr\\_5606\]](#page-26-3) Valid interval for attribute [IdsmRateLimitation](#page-27-2).[timeInterval](#page-27-4)

[\[constr\\_5610\]](#page-42-3) Unambiguous definition of execution platform for an [IdsmInstance](#page-43-0)

[\[constr\\_5607\]](#page-26-4) Valid interval for attribute [IdsmRateLimitation](#page-27-2).[maxEventsInInterval](#page-27-5) [\[constr\\_5608\]](#page-27-6) Valid interval for attribute [IdsmTrafficLimitation](#page-27-3).[timeInterval](#page-28-0)

[\[constr\\_5609\]](#page-27-7) Valid interval for attribute [IdsmTrafficLimitation](#page-27-3).[maxBytesInInterval](#page-28-1)

**Table E.2: Added Constraints in R20-11**

<span id="page-85-3"></span>**E.2 Constraint and Specification Item History of this document**

**Table E.3: Added Traceables in R22-11**

86 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

**according to AUTOSAR Release R22-11**

[\[TPS\\_SECXT\\_02000\]](#page-18-4) Definition of pre-qualified security events

Valid interval for attribute [SecurityEventAggregationFilter](#page-23-3).[minimu-](#page-24-2)

Valid interval for attribute [SecurityEventThresholdFilter](#page-25-3).[thresholdNum-](#page-25-5)

Unambiguous configuration of platform-dependent signature support for an

Unambiguous definition of platform-dependent network configuration for an

[\[constr\\_5604\]](#page-24-5) Valid interval for attribute [SecurityEventThresholdFilter](#page-25-3).[intervalLength](#page-25-4)

[\[constr\\_5601\]](#page-17-5) Uniqueness of [SecurityEventDefinition](#page-16-4).[id](#page-16-6)

[mIntervalLength](#page-24-2)

[IdsmInstance](#page-43-0)

[IdsmInstance](#page-43-0)

<span id="page-85-1"></span>**E.1.5 Changed Constraints in R20-11**

<span id="page-85-2"></span>**E.1.6 Deleted Constraints in R20-11**

<span id="page-85-4"></span>**E.2.1 Added Traceables in R22-11**

**Number Heading**

**Number Heading**

[\[constr\\_5603\]](#page-23-6)

[\[constr\\_5605\]](#page-24-6)

[\[constr\\_5611\]](#page-47-4)

[\[constr\\_5612\]](#page-48-4)

none

none

<span id="page-86-0"></span>**E.2.2 Changed Traceables in R22-11**

<span id="page-86-1"></span>**E.2.3 Deleted Traceables in R22-11**

<span id="page-86-2"></span>**E.2.4 Added Constraints in R22-11**

<span id="page-86-3"></span>**E.2.5 Changed Constraints in R22-11**

<span id="page-86-4"></span>**E.2.6 Deleted Constraints in R22-11**

87 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

none

none

none

none

none

<span id="page-87-0"></span>**F Glossary - Terms and Acronyms**

Filter Chain A set of consecutive filters which is applied to Security Events-Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

Security Extract The Security Extract specifies which security events are handled

Security Event Type A security event type can be identified by its security event type

Security Events Onboard Security Events are instances of security event types

Security Event Memory A user defined diagnostic event memory which is independent of

Qualified Security Events Security events which pass their filter chain are regarded as Qualified Security Events.

Security Operation Centre Organization of security and domain experts who are analyzing

**Table F.1: Terms**

ARXML AUTOSAR XML, i.e. AUTOSAR Extensible Markup Language ECU Electronic Control Unit (in AUTOSAR context, an ECU runs a

ECU-HW Electronic Control Unit Hardware, i.e. the physical housing of one

88 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate

Platform Machines

Security Sensors BSW or SWC which report security events to the Idsm.

the primary diagnostic event memory.

rity events received from Idsm instances.

and share the same security event type ID.

which are reported by BSW or SWC to the IdsM.

Process for handling a confirmed security incident

security events and contributing to mitigation of threats.

single AUTOSAR Basic Software of the Classic Platform)

or more (possibly virtual) Classic Platform ECUs and/or Adaptive

The Intrusion Detection System Manager handles security events

The Intrusion Detection System Reporter handles qualified secu-

ID. Instances of security event types are called security events

by IdsM instances and their configuration parameters.

**Term Description**

Intrusion Detection System

Intrusion Detection System Re-

Security Incident and Event

**Acronym Description**

FC Functional Cluster

SECXT Security Extract SEv Security Event

IDS Intrusion Detection System

QSEv Qualified Security Event Sem Security Event Memory

IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter OEM Original Equipment Manufacturer

SIEM Security Incident and Event Management

Management

<span id="page-87-2"></span>**F.2 Acronyms**

<span id="page-87-1"></span>**F.1 Terms**

Manager

porter

**Acronym Description**

SOC Security Operation Centre SOP Start Of Production SWCL Software Cluster

**Table F.2: Acronyms**

89 of 89 Document ID 980: AUTOSAR\_TPS\_SecurityExtractTemplate