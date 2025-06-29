<span id="page-0-0"></span>**Document Title** Security Extract Template

**Document Change History**

1 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

• Reporting Security Events

• Filtering of security events

• No content changes

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 980

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Use Cases](#page-9-0) 10

[3 Conceptual Background](#page-10-0) 11

[4 Description of Security Extract Modeling](#page-13-0) 14

3 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[4.1 Overview on Main Model Elements](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [4.2 IdsDesign](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Definition of Security Event](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.1 Properties of a Security Event](#page-17-0) . . . . . . . . . . . . . . . . . 18 [4.3.2 Attributes of Mapped Security Events](#page-18-0) . . . . . . . . . . . . . 19 [4.4 Filtering of Security Events](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.1 Overview on SecurityEventFilterChain](#page-19-1) . . . . . . . . . . . . . 20 [4.4.2 SecurityEventStateFilter](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [4.4.2.1 SecurityEventStateFilter for the Classic Platform](#page-23-0) . . 24 [4.4.2.2 SecurityEventStateFilter for the Adaptive Platform](#page-24-0) . 25 [4.4.3 SecurityEventOneEveryNFilter](#page-24-1) . . . . . . . . . . . . . . . . . 25 [4.4.4 SecurityEventAggregationFilter](#page-25-0) . . . . . . . . . . . . . . . . . 26 [4.4.5 SecurityEventThresholdFilter](#page-26-0) . . . . . . . . . . . . . . . . . . 27 [4.4.6 Final Qualification of a reported Security Event](#page-27-0) . . . . . . . . 28 [4.5 Limitation Filters](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.5.1 Rate Limitation Filter](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [4.5.2 Traffic Limitation Filter](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [4.6 Overview on Security Event Mappings](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [4.6.1 Mapping of Security Events to an IdsM Instance](#page-32-0) . . . . . . . 33 [4.6.1.1 Context Data definition](#page-36-0) . . . . . . . . . . . . . . . . . 37 [4.6.1.2 Default Reporting Mode definition](#page-40-0) . . . . . . . . . . . 41 [4.6.1.3 Persistent Storage definition](#page-41-0) . . . . . . . . . . . . . . 42 [4.6.1.4 Severity Level definition](#page-42-0) . . . . . . . . . . . . . . . . 43 [4.6.1.5 Sensor Instance ID definition](#page-42-1) . . . . . . . . . . . . . 43 [4.6.2 Mapping of Security Events with BSW Module Context](#page-42-2) . . . 43 [4.6.3 Mapping of Security Events with Functional Cluster Context](#page-44-0) . 45

[3.1 Main Development Phases for an IDS](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [3.1.1 Security Analysis Phase](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [3.1.2 IDS Design Phase](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.1.3 IDS Deployment Phase](#page-11-2) . . . . . . . . . . . . . . . . . . . . . 12 [3.1.4 IDS Operational Phase](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 SECXT as Collection and Exchange Format](#page-9-1) . . . . . . . . . . . . . . . 10 [2.2 SECXT as Configuration Format for IdsM](#page-9-2) . . . . . . . . . . . . . . . . 10 [2.3 SECXT as Standardization Format](#page-9-3) . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4.6.4 Mapping of Security Events with Communication Connector](#page-46-0)

[A Reference Material](#page-67-0) 68

[B Examples](#page-69-0) 70

[C Mentioned Class Tables](#page-72-0) 73

[D Upstream Mapping](#page-89-0) 90

[E Splitable Elements in the Scope of this Document](#page-104-0) 105

[F Variation Points in the Scope of this Document](#page-105-0) 106

[G Change history of AUTOSAR traceable items](#page-106-0) 107

[lease R20-11](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [G.1.1 Added Specification Items in R20-11](#page-106-2) . . . . . . . . . . . . . . 107 [G.1.2 Changed Specification Items in R20-11](#page-107-0) . . . . . . . . . . . . 108 [G.1.3 Deleted Specification Items in R20-11](#page-107-1) . . . . . . . . . . . . . 108 [G.1.4 Added Constraints in R20-11](#page-108-0) . . . . . . . . . . . . . . . . . . 109 [G.1.5 Changed Constraints in R20-11](#page-108-1) . . . . . . . . . . . . . . . . 109 [G.1.6 Deleted Constraints in R20-11](#page-108-2) . . . . . . . . . . . . . . . . . 109

[lease R22-11](#page-108-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [G.2.1 Added Specification Items in R22-11](#page-108-4) . . . . . . . . . . . . . . 109 [G.2.2 Changed Specification Items in R22-11](#page-109-0) . . . . . . . . . . . . 110 [G.2.3 Deleted Specification Items in R22-11](#page-109-1) . . . . . . . . . . . . . 110 [G.2.4 Added Constraints in R22-11](#page-109-2) . . . . . . . . . . . . . . . . . . 110 [G.2.5 Changed Constraints in R22-11](#page-109-3) . . . . . . . . . . . . . . . . 110

[G.1 Traceable item history of this document according to AUTOSAR Re-](#page-106-1)

[G.2 Traceable item history of this document according to AUTOSAR Re-](#page-108-3)

4 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[D.1 IdsM](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[A.1 Requirements Tracing](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

B.1 Example for modeling of [SecurityEventContextDataDefinition](#page-69-1) 70

[4.6.5 Mapping of Security Events with Application Context](#page-47-0) . . . . . 48 [4.7 Configuration of an IdsM Instance](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [4.7.1 Attributes of an IdsM Instance](#page-52-0) . . . . . . . . . . . . . . . . . 53 [4.7.1.1 Instance ID of IdsM](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [4.7.1.2 Timestamp in QSEv messages](#page-52-2) . . . . . . . . . . . . 53 [4.7.1.3 Signature Support in QSEv Messages](#page-53-0) . . . . . . . . 54 [4.7.2 Association of Security Events with an IdsM Instance](#page-54-0) . . . . 55 [4.7.3 Network Configuration of an IdsM instance](#page-56-0) . . . . . . . . . . 57 [4.7.3.1 IdsM Network Configuration on Classic Platform](#page-56-1) . . 57 [4.7.3.2 IdsM Network Configuration on Adaptive Platform](#page-57-0) . . 58 [4.7.4 Block States of an IdsM instance on CP](#page-58-0) . . . . . . . . . . . . 59 [4.8 Reporting Security Events](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [4.8.1 Security Event Context Data Identification](#page-59-1) . . . . . . . . . . . 60

[Context](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[G.2.6 Deleted Constraints in R22-11](#page-109-4) . . . . . . . . . . . . . . . . . 110

[lease R23-11](#page-109-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [G.3.1 Added Specification Items in R23-11](#page-109-6) . . . . . . . . . . . . . . 110 [G.3.2 Changed Specification Items in R23-11](#page-109-7) . . . . . . . . . . . . 110 [G.3.3 Deleted Specification Items in R23-11](#page-109-8) . . . . . . . . . . . . . 110 [G.3.4 Added Constraints in R23-11](#page-110-0) . . . . . . . . . . . . . . . . . . 111 [G.3.5 Changed Constraints in R23-11](#page-110-1) . . . . . . . . . . . . . . . . 111 [G.3.6 Deleted Constraints in R23-11](#page-110-2) . . . . . . . . . . . . . . . . . 111 [G.3.7 Added Advisories in R23-11](#page-110-3) . . . . . . . . . . . . . . . . . . 111 [G.3.8 Changed Advisories in R23-11](#page-110-4) . . . . . . . . . . . . . . . . . 111 [G.3.9 Deleted Advisories in R23-11](#page-110-5) . . . . . . . . . . . . . . . . . . 111

[lease R24-11](#page-110-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [G.4.1 Added Specification Items in R24-11](#page-110-7) . . . . . . . . . . . . . . 111 [G.4.2 Changed Specification Items in R24-11](#page-111-0) . . . . . . . . . . . . 112 [G.4.3 Deleted Specification Items in R24-11](#page-111-1) . . . . . . . . . . . . . 112 [G.4.4 Added Constraints in R24-11](#page-112-0) . . . . . . . . . . . . . . . . . . 113 [G.4.5 Changed Constraints in R24-11](#page-112-1) . . . . . . . . . . . . . . . . 113 [G.4.6 Deleted Constraints in R24-11](#page-112-2) . . . . . . . . . . . . . . . . . 113 [G.4.7 Added Advisories in R24-11](#page-112-3) . . . . . . . . . . . . . . . . . . 113 [G.4.8 Changed Advisories in R24-11](#page-112-4) . . . . . . . . . . . . . . . . . 113 [G.4.9 Deleted Advisories in R24-11](#page-112-5) . . . . . . . . . . . . . . . . . . 113

[G.3 Traceable item history of this document according to AUTOSAR Re-](#page-109-5)

[G.4 Traceable item history of this document according to AUTOSAR Re-](#page-110-6)

[H Glossary - Terms and Acronyms](#page-113-0) 114

[I Security Events in Use](#page-115-0) 116

5 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[H.1 Terms](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [H.2 Acronyms](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

**References**

<span id="page-5-1"></span>[2] Diagnostic Extract Template

<span id="page-5-3"></span>[4] Specification of Manifest

<span id="page-5-4"></span>[5] Standardization Template

<span id="page-5-6"></span>[7] Software Component Template

<span id="page-5-7"></span>[8] Specification of Cryptography

<span id="page-5-9"></span>[10] Specification of ECU Configuration

<span id="page-5-11"></span>[12] Security Extract Template

<span id="page-5-12"></span>[13] Generic Structure Template

<span id="page-5-2"></span>[3] System Template

<span id="page-5-0"></span>[1] Specification of Intrusion Detection System Manager

AUTOSAR\_CP\_TPS\_DiagnosticExtractTemplate

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_FO\_MOD\_GeneralDefinitions

AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-5-8"></span>[9] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-5-10"></span>[11] Requirements on Security Extract Template

AUTOSAR\_FO\_RS\_SecurityExtractTemplate

AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

6 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-5-5"></span>[6] Standardized M1 Models used for the Definition of AUTOSAR

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

<span id="page-6-0"></span>**1 Introduction**

The Security Extract Template (SECXT) is part of the Intrusion Detection System (IDS). The elements of an IDS are described in the document SWS\_IntrusionDetectionSystemManager [\[1\]](#page-5-0). In the context of ECU development projects, the SECXT serves multiple use cases that are described in Chapter

The Intrusion Detection System Manager (IdsM) is a Basic Software module (for the AUTOSAR Classic Platform) or a Platform Service (for the AUTOSAR Adaptive Platform) that collects and centrally aggregates security incidents that possibly result from malicious attacks on the vehicle's software, communications or electronics system. In each of the security relevant ECUs or machines within the vehicle, an instance of the IdSM module or service collects and filters security events (optionally including additional data) in order to store them in a local Security Event Memory (Sem) and/or to forward them over the vehicle network to a central Intrusion Detection System Reporter (IdsR). This IdsR might be, for example, located within a telematics unit enabling it to send security reports and associated data via a cellular network to an OEM's Security Operations Center (SOC). This information is then analyzed by the Security Incident and Event Management (SIEM) and, if necessary, used to develop and decide on appropriate defense or mitigation actions

The SECXT specifies the security events and their properties for a vehicle on system level. Similar to the Diagnostic Extract [\[2\]](#page-5-1), it extends the System Template [\[3\]](#page-5-2) and the Manifest [\[4\]](#page-5-3) to enable a formal exchange of security event definitions among an OEM and its various suppliers. The Security Extract as a specific, "standalone" file for security event definitions is in particular useful in view of the reasonable expectation that new approaches or kinds of attacks are identified after SOP of a vehicle. The resulting new or changed security events lead to an updated SECXT file that can subsequently be deployed onto the affected ECUs or machines of a vehicle together with a software update. Additionally, the SECXT file can potentially be used by the SIEM and SOC to interpret incoming reports of the IdsR instances of the vehicles

To summarize, the Security Extract Template defines a standardized AUTOSAR exchange format for defining security events and their properties. The Security Extract (SECXT) is formalized as an ARXML file and applicable for both the AUTOSAR Adaptive and AUTOSAR Classic Platforms in a way similar to a Diagnostic

7 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-6-1"></span>**1.1 Overview**

to counter the attack.

in field.

Extract file.

[2.](#page-9-0)

<span id="page-7-0"></span>**1.2 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

tool.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-85-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-85-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-73-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

8 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

The headers in the table have the following meaning:

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[5\]](#page-5-4)).

ventions of the standard.

Traceability ([\[5\]](#page-5-4)).

guish between class attributes and owned association ends.

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

9 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

The Security Extract primarily serves as collection and exchange format for definition of security events and their system-related properties. Additionally, the SECXT can be used to specify instances of the IdsM module and their system-level configura-

The Security Extract Template has been defined in a way that makes it applicable to both the Classic and the Adaptive Platform of AUTOSAR at the same time. That means, the same Security Extract file can contain definitions that can be applied to an IdsM running on Classic Platform as well as on an IdsM running on Adaptive

Furthermore, the SECXT is also used in the context of AUTOSAR standardization as

During the development of an ECU, the security aspects have also to be taken into account due to new legislative regulations ("Cybersecurity Engineering"). This security engineering process is usually carried out in parallel to the functional development process and usually also leads to identification of possible *indicators* for specific threats that, later in the field, shall be identified, filtered and, if necessary, sent as *qualified security events* (QSEv) via the IdsR to a central SIEM for further analysis and handling.

An IdsR, a SIEM or any other entity that needs information about security events can potentially also use Security Extract files as input for configuration of the security

A part of the Intrusion Detection System standardized by AUTOSAR, the Security Extract Template contains additional elements to specify IdsM instances and their system-level properties such as provisioning of timestamp or authentication (i.e. sig-

The standardized security events for a subset of BSW modules (Classic Platform) and Functional Clusters (Adaptive Platform) are defined within the ARXML file AUTOSAR\_MOD\_GeneralDefinition\_SecurityEvents.arxml which is based on the Security Extract Template and distributed as part of

10 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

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

11 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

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

12 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

vious step towards the real system in hardware and software.

of Upstream Mapping rules, see also Ch. [D\)](#page-89-0).

<span id="page-12-0"></span>**3.1.4 IDS Operational Phase**

used by the end customer.

thus new security events.

IdsR.

The *IDS Operational* phase refers to the running IDS in the field when the vehicle is

This phase is still regarded as part of the development process because it typically involves an *IDS update process* to keep the IDS up to date with new versions of application and platform software as well as with newly identified attack approaches and

During the *IDS update process*, Security Extract files can be used to reconfigure the IdsM instances of the IDS and also to make these reconfigurations known to the

This is a notable difference to other AUTOSAR (M2 level) exchange files (e.g. System Description) which usually do not evolve further after the final configuration of the ECU-HW devices of the vehicle has been specified for SOP. On the other hand, the Security Extract file is expected to be maintained and further extended even after SOP of the vehicle it relates to due to its involvement in the *IDS update process*.

13 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-13-0"></span>**4 Description of Security Extract Modeling**

ARElement

ARElement

UploadableDesignElement

UploadableDesignElement

<span id="page-13-1"></span>**4.1 Overview on Main Model Elements**

IdsDesign

«atpVariation,atpSplitable» +element 0..\*

IdsCommonElement

SecurityEventFilterChain

 -

 - -

+filterChain 0..1

--- 

--

-

These elements have the following purposes:

[element](#page-15-2) of [IdsDesign](#page-15-1).

the IDS under design and to be implemented.

in detail.

ure [4.1.](#page-13-2)

SecurityEventDefinition

In this chapter, the meta-model of the Security Extract Template is described

The Security Extract Template comprises the main elements as shown in Fig-

--- 

--

-

 -

 - -

«atpVariation,atpSplitable»

IdsmProperties IdsmInstance SecurityEventContextMapping

+idsmInstance 0..1

«atpVariation,atpSplitable»

<span id="page-13-2"></span>**Figure 4.1: Main model elements of the Security Extract Template**

• The [IdsDesign](#page-15-1) is the "umbrella" meta-class, i.e. the root element that links together all relevant Security Extract elements to form and define the scope of

• The abstract meta-class [IdsCommonElement](#page-81-0) serves as base class for the Security Extract elements. Its only purpose is to be referenced by the single role

• The meta-class [SecurityEventDefinition](#page-16-1) is derived from [IdsCommonEle](#page-81-0)[ment](#page-81-0) and defines a security event together with its general properties. The

14 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

SecurityEventContextMappingBswModule

SecurityEventContextMappingFunctionalCluster

--- 

--

-

SecurityEventContextMappingCommConnector

IdsMapping

 -

 - -

SecurityEventContextMappingApplication

[SecurityEventDefinition](#page-16-1)s can be provided by different parties of a devel-

• [IdsmInstance](#page-50-0) is derived from [IdsCommonElement](#page-81-0) and specifies an instance

• [IdsmProperties](#page-83-0) is derived from [IdsCommonElement](#page-81-0) and provides a container for definition of functional properties related to [IdsmInstance](#page-50-0)s that can be applied in a re-usable manner by respective referencing. One example is the

• [SecurityEventFilterChain](#page-20-0) is derived from [IdsCommonElement](#page-81-0) and defines the applicability and properties of the various kind of filters that can be applied to reported [SecurityEventDefinition](#page-16-1)s. A reported [SecurityEvent-](#page-16-1)[Definition](#page-16-1) that has successfully passed the whole filter chain becomes a *qualified security event* (but is still subject to the limitation filters of the IdsM). A specific [SecurityEventFilterChain](#page-20-0) applies to a specific collection of [Securi-](#page-16-1)

• The abstract meta-class [IdsMapping](#page-82-0) is derived from [IdsCommonElement](#page-81-0) and serves as base class for [SecurityEventContextMapping](#page-33-0) and possible addi-

• The abstract meta-class [SecurityEventContextMapping](#page-33-0) derived from [IdsMapping](#page-82-0) serves as base class for the various context dependent mapping definition elements for security events. Its only purpose is to be included into an [IdsDesign](#page-15-1) by being referenced in the role [element](#page-15-2). The following concrete

**–** [SecurityEventContextMappingBswModule](#page-43-0) maps [SecurityEvent-](#page-16-1)[Definition](#page-16-1)s to an [IdsmInstance](#page-50-0) defining the executional context of

**–** [SecurityEventContextMappingFunctionalCluster](#page-45-0) maps [Secu](#page-16-1)[rityEventDefinition](#page-16-1)s to an [IdsmInstance](#page-50-0) defining the executional

**–** [SecurityEventContextMappingCommConnector](#page-47-1) maps [Securi](#page-16-1)[tyEventDefinition](#page-16-1)s to an [IdsmInstance](#page-50-0) defining the executional context of their occurrence in relation to a [CommunicationConnector](#page-75-0).

**–** [SecurityEventContextMappingApplication](#page-48-0) maps [Securi](#page-16-1)[tyEventDefinition](#page-16-1)s to an [IdsmInstance](#page-50-0) defining the executional

15 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

meta-classes are derived from [SecurityEventContextMapping](#page-33-0):

context of their occurrence within a functional cluster.

context of their occurrence within application software.

of the IdsM together with its system-level configuration parameters.

limitation of network bandwidth created by an IdsM instance.

[tyEventDefinition](#page-16-1)s as defined by mapping (see Ch. [4.4.1\)](#page-19-1).

tional mapping classes in future releases.

their occurrence within a BSW module.

opment project in multiple Security Extract files.

<span id="page-15-0"></span>**4.2 IdsDesign**

ments.c

Figure [4.1.](#page-13-2)

*Class* **IdsDesign**

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Status:* DRAFT

<span id="page-15-3"></span>**[TPS\_SECXT\_01043] Semantics of [IdsDesign](#page-15-1)**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

atp.recommendedPackage=IdsDesigns

*Attribute Type Mult. Kind Note*

atp.Status=candidate

need to be included into the IDS development process.

*Standardized Security Events* inside the general definitions [\[6\]](#page-5-5).

*Upstream requirements:* [RS\\_SECXT\\_00019,](#page-68-0) [RS\\_SECXT\\_00020,](#page-68-1) [RS\\_SECXT\\_00011](#page-67-2)

dThe meta-class [IdsDesign](#page-15-1) represents a structural container that defines the scope (and thus the system boundaries) of an IDS design and implementation by linking together (through the references in the role [element](#page-15-2) all relevant Security Extract ele-

The [IdsDesign](#page-15-1) linking together all relevant Security Extract elements is depicted in

*Note* This meta-class represents the root element of a SecurityExtract file for IDS development. It defines the

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-15-2"></span>element [IdsCommonElement](#page-81-0) \* ref This reference includes an element with IDS related

**Table 4.1: IdsDesign**

Please note that the meta-classes directly referenced by [IdsDesign](#page-15-1) also inherit from the generic abstract meta-class [ARElement](#page-72-1) and are thus allowed to be instantiated in a self-contained way within any [ARPackage](#page-72-2). This modeling enables the definition and exchange of Security Extract content that is not yet associated with a concrete [Ids-](#page-15-1)[Design](#page-15-1) (e.g. [SecurityEventDefinition](#page-16-1)s related only to a specific functionality as contribution to an IDS under development). One example of such Security Extract content not related to a concrete [IdsDesign](#page-15-1) is the specification of the *AUTOSAR*

16 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-15-1"></span>scope of an IDS to be designed and implemented by referencing all SecurityExtract meta-classes that

**Tags:**

definitions into the IdsDesign.

atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=element.idsCommonElement, element.variationPoint.shortLabel

vh.latestBindingTime=systemDesignTime

MultilanguageReferrable Identifiable

MultiLanguageOverviewParagraph

Name for the SecurityEventDefinition in case there is a

the defined security event. The identification shall be

the security event in order to better support the analysis

atp.Splitkey=securityEventContextDataDefinition.security EventContextDataDefinition, securityEventContextData

atp.Splitkey=eventSymbolName.shortName

unique within the scope of the IDS. **Tags:** atp.Status=candidate

of a possible security threat.

atp.Status=candidate

\* ref Definition of additional context data that is reported with

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Definition.variationPoint.shortLabel

+desc 0..1

<span id="page-16-0"></span>**4.3 Definition of Security Event**

*Upstream requirements:* [RS\\_SECXT\\_00001](#page-67-3)

SecurityEventDefinition + id: PositiveInteger [0..1]

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

[SecurityEventContext](#page-85-2) [DataDefinition](#page-85-2)

UploadableDesignElement IdsCommonElement

*Class* **SecurityEventDefinition**

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

<span id="page-16-2"></span>eventSymbol Name

<span id="page-16-4"></span>securityEvent ContextData Definition

*Status:* DRAFT

cessed by the IdsM.c

<span id="page-16-5"></span>**[TPS\_SECXT\_01001] Semantics of [SecurityEventDefinition](#page-16-1)**

dA [SecurityEventDefinition](#page-16-1) represents the atomic unit of a security-related event with pre-defined properties that is reported by security sensors and further pro-

ARElement CollectableElement

0..1 **Figure 4.2: Modeling of [SecurityEventDefinition](#page-16-1)**

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-16-3"></span>id PositiveInteger 0..1 attr This attribute represents the numerical identification of

**Table 4.2: SecurityEventDefinition**

17 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-16-1"></span>«atpSplitable» +eventSymbolName

*Note* This meta-class defines a security-related event as part of the intrusion detection system.

atp.recommendedPackage=SecurityEventDefinitions

PackageableElement

ImplementationProps SymbolProps

[SymbolProps](#page-88-0) 0..1 aggr This aggregation defines optionally an alternative Event

**Tags:**

**Tags:**

collision of shortNames. **Stereotypes:** atpSplitable

atp.Status=candidate

<span id="page-17-0"></span>**4.3.1 Properties of a Security Event**

*Upstream requirements:* [RS\\_SECXT\\_00001](#page-67-3)

*Status:* DRAFT

EventName as its [shortName](#page-85-3).c

*Status:* DRAFT

within an IDS scope) by its [id](#page-16-3):

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00001](#page-67-3)

[Definition](#page-16-1) that has the same value.c

*Upstream requirements:* [RS\\_SECXT\\_00001](#page-67-3)

<span id="page-17-2"></span>**[TPS\_SECXT\_01002] EventName of [SecurityEventDefinition](#page-16-1)**

dA [SecurityEventDefinition](#page-16-1) shall be named and referred to by a symbolic Event-Name composed of upper-case letters and underscore characters with an abbreviated prefix indicating the source BSW module (Classic Platform) or source functional cluster (Adaptive Platform) of the security event (e.g. KEYM\_CERTIFICATE\_FAILED). In a Security Extract, an instance of a [SecurityEventDefinition](#page-16-1) shall use this

<span id="page-17-1"></span>**[TPS\_SECXT\_01000] Alternative EventName of [SecurityEventDefinition](#page-16-1)**

dIf [SecurityEventDefinition](#page-16-1)s from different sources are merged and a collision of their [shortName](#page-85-3)s is detected, then the aggregated [SymbolProps](#page-88-0) (in the role [eventSymbolName](#page-16-2)) shall be used to define an alternative EventName for the colliding [SecurityEventDefinition](#page-16-1). The EventName defined through the role [eventSym-](#page-16-2)

An instance of [SecurityEventDefinition](#page-16-1) needs to be uniquely identifiable (i.e.

dThe attribute [id](#page-16-3) shall define the numerical value of the [SecurityEventDefini-](#page-16-1)

dWithin the scope of an IDS, i.e. for all [SecurityEventDefinition](#page-16-1)s referenced by the same [IdsDesign](#page-15-1), there shall be no attribute [id](#page-16-3) of any other [SecurityEvent-](#page-16-1)

18 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-17-3"></span>**[TPS\_SECXT\_01003] Semantics of attribute [SecurityEventDefinition](#page-16-1).[id](#page-16-3)**

<span id="page-17-4"></span>**[constr\_5600] Valid interval for attribute [SecurityEventDefinition](#page-16-1).[id](#page-16-3)**

dThe valid interval for attribute [SecurityEventDefinition](#page-16-1).[id](#page-16-3) is 0..65535.c

[tion](#page-16-1) for external identification (i.e. outside the IdsM instance).c

<span id="page-17-5"></span>**[constr\_5601] Uniqueness of [SecurityEventDefinition](#page-16-1).[id](#page-16-3)**

[bolName](#page-16-2) takes precedence over the EventName defined by the [shortName](#page-85-3).c

<span id="page-18-1"></span>**[TPS\_SECXT\_01004] Textual description of [SecurityEventDefinition](#page-16-1)**

dThe [MultiLanguageOverviewParagraph](#page-84-0) aggregated in the role [desc](#page-81-1) by a [Se](#page-16-1)[curityEventDefinition](#page-16-1) shall be used for a brief textual description of the security

These brief textual descriptions of [SecurityEventDefinition](#page-16-1)s can be collected,

Additionally to the general properties of a [SecurityEventDefinition](#page-16-1) described in Ch. [4.3.1,](#page-17-0) there are additional properties of a [SecurityEventDefinition](#page-16-1) that can only be defined in the concrete context of its use, i.e. in particular, when its mapping to an [IdsmInstance](#page-50-0) has been defined (see Ch. [4.6\)](#page-31-0). The additional properties of a [SecurityEventDefinition](#page-16-1) that are dependent on its mapping are defined by the meta-class [SecurityEventContextProps](#page-35-0) and described in detail in Ch. [4.6.1.](#page-32-0)

19 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Status:* DRAFT

for example, into overview tables.

event.c

*Upstream requirements:* [RS\\_SECXT\\_00001](#page-67-3)

<span id="page-18-0"></span>**4.3.2 Attributes of Mapped Security Events**

<span id="page-19-0"></span>**4.4 Filtering of Security Events**

• Filter chain (see Chapter [4.4.1\)](#page-19-1)

• Limitation filters (see Chapter [4.5\)](#page-27-1)

all its [SecurityEventDefinition](#page-16-1)s.

*Upstream requirements:* [RS\\_SECXT\\_00012](#page-67-4)

security events with an empty filter chain.c

<span id="page-19-1"></span>**4.4.1 Overview on SecurityEventFilterChain**

*Status:* DRAFT

*Status:* DRAFT

whether this algorithm

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

These condition checks are performed in sequence as follows:

<span id="page-19-3"></span>**[TPS\_SECXT\_02000] Definition of pre-qualified security events**

• Default reporting mode (see Chapter [4.6.1.2\)](#page-40-0)

reduce possible high rates of incoming security events:

qualified.

In general, reported security events do not immediately become qualified security events but need to pass a set of well-defined condition checks in order to become

After qualified security events have successfully passed these security event specific filters, additional filters that are generic for an IdsM Instance are applied in order to

The reporting mode and filter chain checks (the first two steps documented above) are modeled around the abstract meta-class [SecurityEventContextMapping](#page-33-0) affecting only the referenced [SecurityEventDefinition](#page-16-1)s while the limitation filters (the third step) are modeled separately because it applies to the whole IdsM Instance with

dPre-qualified security events - which are, for example, reported by a smart security sensor (i.e. with advanced detecting and processing capabilities) and to be immediately processed by the IdsM Instance as qualified security events - shall be defined as

Please note that these pre-qualified security events are still subject to limitation filters.

A [SecurityEventFilterChain](#page-20-0) contains the definitions of filtering algorithms that can be applied in a standardized order towards the occurrence of a security event.

dA [SecurityEventFilterChain](#page-20-0) defines for each of the contained filter algorithms

20 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-19-2"></span>**[TPS\_SECXT\_01006] Filtering Semantics of [SecurityEventFilterChain](#page-20-0)**

• shall be applied with the specified filter algorithm parameters or

Identifiable

IdsCommonElement

«enumeration» SecurityEventReportingModeEnum literals

AbstractSecurityEventFilter

«enumeration» SecurityEventContextDataSourceEnum literals

 useFirstContextData useLastContextData

SecurityEventDefinition + id: PositiveInteger [0..1]

> off brief detailed briefBypassingFilters detailedBypassingFilters

Identifiable

+securityEvent 0..1

«atpVariation,atpSplitable»

SecurityEventContextProps

<span id="page-20-0"></span>SecurityEventReportingModeEnum [0..1] + persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEvery

+ defaultReportingMode:

<span id="page-20-1"></span>**Figure 4.3: Modeling of [SecurityEventFilterChain](#page-20-0)**

*Note* This meta-class represents a configurable chain of filters used to qualify security events. The different

5

21 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

NFilter, SecurityEventAggregationFilter, SecurityEventThresholdFilter.

 -

 - -

• shall not be applied.

**[curityEventDefinition](#page-16-1)s** *Status:* DRAFT

[ping](#page-33-0).c

SecurityEventFilterChain

IdsMapping

*Class* **SecurityEventFilterChain**

**Tags:**

--- 

--

-

SecurityEventContextMapping

«atpVariation,atpSplitable»

+filterChain 0..1

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

This mapping is described in detail in Chapter [4.6.](#page-31-0)

+state 0..1 +oneEveryN 0..1

SecurityEventStateFilter IdsCommonElement

 -

 - -

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

atp.recommendedPackage=SecurityFilterChains

atp.Status=candidate

+threshold 0..1

+aggregation 0..1

+mappedSecurityEvent

«atpVariation,atpSplitable»

The order of application of the contained filter algorithms is standardized.c

<span id="page-20-2"></span>**[TPS\_SECXT\_01007] Applicability of [SecurityEventFilterChain](#page-20-0) towards [Se-](#page-16-1)**

dA specific [SecurityEventFilterChain](#page-20-0) shall only be applied to those [Secu](#page-16-1)[rityEventDefinition](#page-16-1)s to which this [SecurityEventFilterChain](#page-20-0) is mapped by derived meta-classes of the abstract meta-class [SecurityEventContextMap-](#page-33-0)

Figure [4.3](#page-20-1) shows an overview on the modeling of the filter chain for security events.

SecurityEventOneEveryNFilter

SecurityEventAggregationFilter

SecurityEventThresholdFilter

SecurityEventContextDataSourceEnum [0..1] + minimumIntervalLength: TimeValue [0..1]

> ---

--

0..\*

-

+ n: PositiveInteger [0..1]

+ contextDataSource:

+ intervalLength: TimeValue [0..1] + thresholdNumber: PositiveInteger [0..1]

4

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-21-2"></span>state [SecurityEventStateFilter](#page-23-1) 0..1 aggr This aggregation represents the state filter in the event

<span id="page-21-1"></span>**Table 4.3: SecurityEventFilterChain**

Note: [AbstractSecurityEventFilter](#page-21-1) serves as abstract meta-class from which concrete meta-classes that represent well-defined filter algorithms are derived. These

*Subclasses* [SecurityEventAggregationFilter,](#page-25-1) [SecurityEventOneEveryNFilter,](#page-24-2) [SecurityEventStateFilter,](#page-23-1) [SecurityEvent](#page-27-2)

**Table 4.4: AbstractSecurityEventFilter**

dThe [SecurityEventStateFilter](#page-23-1) defines a blocking filter of functionality "State Filter" and is applicable to both the Classic and Adaptive Platform. If any of the referenced states (respectively for CP and AP) is active, then the reported [Securi](#page-16-1)[tyEventDefinition](#page-16-1) shall be discarded by the IdsM. For the Classic Platform, the

22 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-21-6"></span>**[TPS\_SECXT\_01008] Semantics of [SecurityEventStateFilter](#page-23-1)**

0..1 aggr This aggregation represents the aggregation filter in the

0..1 aggr This aggregation represents the sampling filter in the filter

0..1 aggr This aggregation represents the threshold filter in the filter

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

filter chain.

chain.

chain.

chain.

*Class* **SecurityEventFilterChain**

*Attribute Type Mult. Kind Note*

well-defined filters contribute to the filter chain.

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class acts as a base class for security event filters.

*Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Class AbstractSecurityEventFilter* (abstract)

[ThresholdFilter](#page-27-2)

<span id="page-21-0"></span>**4.4.2 SecurityEventStateFilter**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

<span id="page-21-4"></span>[AggregationFilter](#page-25-1)

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

<span id="page-21-3"></span>oneEveryN [SecurityEventOneEvery](#page-24-2) [NFilter](#page-24-2)

<span id="page-21-5"></span>threshold [SecurityEventThreshold](#page-27-2) [Filter](#page-27-2)

aggregation [SecurityEvent](#page-25-1)

possible active states are referenced by [blockIfStateActiveCp](#page-23-2). For the Adaptive Platform, the possible active states are referenced by [blockIfStateActiveAp](#page-23-3).c

Please note that the state machines which indicate the currently active state are de-

**[constr\_5613] Unambiguous definition of [SecurityEventStateFilter](#page-23-1) for CP**

dFor [SecurityEventStateFilter](#page-23-1), either the references in the role [blockIfS](#page-23-2)[tateActiveCp](#page-23-2) or the references in the role [blockIfStateActiveAp](#page-23-3) shall be defined in order to ensure the unambiguous applicability of the [SecurityEventState-](#page-23-1)

**[constr\_5615] Restriction of [SecurityEventStateFilter](#page-23-1) referencing [Block-](#page-59-2)**

dFor a [SecurityEventStateFilter](#page-23-1) on the Classic Platform, the references in the role [blockIfStateActiveCp](#page-23-2) shall only reference those [BlockState](#page-59-2)s that are aggregated in the role [blockState](#page-50-1) by the [IdsmInstance](#page-50-0) which is mapped (by [Secu](#page-33-0)[rityEventContextMapping](#page-33-0)) to that [SecurityEventFilterChain](#page-20-0) of which the

In other words, a [SecurityEventStateFilter](#page-23-1) on Classic Platform shall not reference a [BlockState](#page-59-2) in the role [blockIfStateActiveCp](#page-23-2) if this [BlockState](#page-59-2) does not belong to the [IdsmInstance](#page-50-0) to which the [SecurityEventStateFilter](#page-23-1) applies to (by mapping through the enclosing [SecurityEventFilterChain](#page-20-0) and [Se-](#page-33-0)

Please note that [SecurityEventContextMapping](#page-33-0) additionally defines [mappedSe](#page-34-0)[curityEvent](#page-34-0)s. That means that on a given [IdsmInstance](#page-50-0), a [SecurityEvent-](#page-16-1)[Definition](#page-16-1) is always associated (through [SecurityEventContextMapping](#page-33-0)) with none or one specific [SecurityEventFilterChain](#page-20-0). In the latter case, if [Securi](#page-23-1)[tyEventStateFilter](#page-23-1) is part of the [SecurityEventFilterChain](#page-20-0), the [Securi](#page-16-1)[tyEventDefinition](#page-16-1) is in the end mapped to a possibly distinct set of [BlockState](#page-59-2)s with any of these [BlockState](#page-59-2)s - when active - leading to the dropping of the [Secu-](#page-16-1)

23 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

fined differently for the Classic and the Adaptive Platform.

[Filter](#page-23-1) towards the Classic or the Adaptive Platform.c

[SecurityEventStateFilter](#page-23-1) is part of.c

[rityEventDefinition](#page-16-1) during filter evaluation.

[curityEventContextMapping](#page-33-0)).

**or AP**

*Status:* DRAFT

**[State](#page-59-2)s on CP** *Status:* DRAFT

AbstractSecurityEventFilter

FunctionGroupStateInFunctionGroupSetInstanceRef

the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the machine is in one of the block listed states, the IdsM shall discard the reported

**InstanceRef implemented by:** FunctionGroupStateIn

list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the currently active block state in the IdsM is one of the referenced block listed states, the IdsM shall

AtpInstanceRef

SecurityEventStateFilter

**Figure 4.4: Modeling overview of the [SecurityEventStateFilter](#page-23-1)**

*Note* This meta-class represents the configuration of a state filter for security events. The referenced states

*Base ARObject*, *[AbstractSecurityEventFilter](#page-21-1)*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on whether the IdsM instance runs on the Classic or the Adaptive

ModeDeclaration \* iref For the AP, this reference defines the machine states of

security event.

[BlockState](#page-59-2) \* ref For the CP, this reference defines the states of the block

**Table 4.5: SecurityEventStateFilter**

dFor the Classic Platform, if a [SecurityEventDefinition](#page-16-1), that is mapped to the [SecurityEventFilterChain](#page-20-0) to which the [SecurityEventStateFilter](#page-23-1) belongs to, is reported to the IdsM when the currently active [BlockState](#page-59-2) in the IdsM matches one of the [BlockState](#page-59-2)s referenced in the role [blockIfStateActiveCp](#page-23-2),

24 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-23-4"></span>**[TPS\_SECXT\_01045] Semantics of [SecurityEventStateFilter](#page-23-1) for CP**

then the IdsM shall discard the reported [SecurityEventDefinition](#page-16-1).c

<span id="page-23-0"></span>**4.4.2.1 SecurityEventStateFilter for the Classic Platform**

**Tags:** atp.Status=candidate

FunctionGroupSetInstanceRef

discard the reported security event. **Tags:** atp.Status=candidate

AtpStructureElement Identifiable

«instanceRef» +blockIfStateActiveCp 0..\* +blockIfStateActiveAp 0..\* +blockIfStateActiveAp 0..\*

> <span id="page-23-1"></span>ModeDeclaration + value: PositiveInteger [0..1]

Identifiable

*Class* **SecurityEventStateFilter**

Platform).

*Aggregated by* [SecurityEventFilterChain.](#page-20-0)[state](#page-21-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

<span id="page-23-3"></span>blockIfState ActiveAp

<span id="page-23-2"></span>blockIfState ActiveCp

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

BlockState

<span id="page-24-0"></span>**4.4.2.2 SecurityEventStateFilter for the Adaptive Platform**

shall discard the reported [SecurityEventDefinition](#page-16-1).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

<span id="page-24-1"></span>**4.4.3 SecurityEventOneEveryNFilter**

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

*Class* **SecurityEventOneEveryNFilter**

<span id="page-24-2"></span>security events.

*Aggregated by* [SecurityEventFilterChain.](#page-20-0)[oneEveryN](#page-21-3)

passes this filter further down the filter chain.c

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Status:* DRAFT

*Status:* DRAFT

<span id="page-24-5"></span>**[TPS\_SECXT\_01046] Semantics of [SecurityEventStateFilter](#page-23-1) for AP**

<span id="page-24-4"></span>**[TPS\_SECXT\_01009] Semantics of [SecurityEventOneEveryNFilter](#page-24-2)**

d[SecurityEventOneEveryNFilter](#page-24-2) defines a sampling filter of functionality "Forward Every Nth" with N being defined by the attribute [n](#page-24-3). Every [n](#page-24-3)'th security event

<span id="page-24-6"></span>**[constr\_5602] Valid interval for attribute [SecurityEventOneEveryNFilter](#page-24-2).[n](#page-24-3)**

dThe valid interval for attribute [SecurityEventOneEveryNFilter](#page-24-2).[n](#page-24-3) is 1..65535.c

*Note* This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for

<span id="page-24-3"></span>n PositiveInteger 0..1 attr This attribute represents the configuration of the sampling

**Table 4.6: SecurityEventOneEveryNFilter**

25 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

filter, i.e. it configures the parameter "n" that controls how many events (n-1) shall be dropped after a sampled event

until a new sample is created. **Tags:** atp.Status=candidate

*Base ARObject*, *[AbstractSecurityEventFilter](#page-21-1)*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

dFor the Adaptive Platform, if a [SecurityEventDefinition](#page-16-1), that is mapped to the [SecurityEventFilterChain](#page-20-0) to which the [SecurityEventStateFilter](#page-23-1) belongs to, is reported to the IdsM when the currently active machine state matches one of the machine states referenced in the role [blockIfStateActiveAp](#page-23-3), then the IdsM

<span id="page-25-0"></span>**4.4.4 SecurityEventAggregationFilter**

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

[mIntervalLength](#page-25-2) is ]0..INF[ seconds.c

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

*Class* **SecurityEventAggregationFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-20-0)[aggregation](#page-21-4)

[SecurityEventContext](#page-26-1) [DataSourceEnum](#page-26-1)

attached to the resulting aggregated security event.c

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Status:* DRAFT

**[minimumIntervalLength](#page-25-2)**

**[ter](#page-25-1).[contextDataSource](#page-25-3)** *Status:* DRAFT

the filter chain.c

*Status:* DRAFT

<span id="page-25-3"></span>contextData Source

minimum IntervalLength

<span id="page-25-4"></span>**[TPS\_SECXT\_01010] Semantics of [SecurityEventAggregationFilter](#page-25-1)**

d[SecurityEventAggregationFilter](#page-25-1) defines an accumulating filter of functionality "aggregation filter". It counts for each consecutive time interval [minimumInter](#page-25-2)[valLength](#page-25-2) the number of occurrences of the specific [SecurityEventDefinition](#page-16-1). If at the end of a time interval this number is greater than zero, the resulting aggregated security event containing this number and optional context data is passed further down

<span id="page-25-6"></span>**[constr\_5603] Valid interval for attribute [SecurityEventAggregationFilter](#page-25-1)[.](#page-25-2)**

dThe valid interval for attribute [SecurityEventAggregationFilter](#page-25-1).[minimu-](#page-25-2)

<span id="page-25-5"></span>**[TPS\_SECXT\_01011] Semantics of attribute [SecurityEventAggregationFil-](#page-25-1)**

dThe attribute [contextDataSource](#page-25-3) defines whether - in case the qualifying condition of the [SecurityEventAggregationFilter](#page-25-1) is met - the context data of the first or of the last reported [SecurityEventDefinition](#page-16-1) within that time interval shall be

*Note* This meta-class represents the aggregation filter that aggregates all security events occurring within a

**Table 4.7: SecurityEventAggregationFilter**

26 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-25-1"></span>0..1 attr This attributes defines whether the context data of the first

the resulting qualified security event.

**Tags:** atp.Status=candidate

<span id="page-25-2"></span>TimeValue 0..1 attr This attribute represents the configuration of the minimum

or last time-aggregated security event shall be used for

time window in seconds for the aggregation filter.

configured time frame into one (i.e. the last reported) security event.

*Base ARObject*, *[AbstractSecurityEventFilter](#page-21-1)*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Enumeration* **SecurityEventContextDataSourceEnum**

*Literal Description*

**Tags:**

**Tags:**

<span id="page-26-0"></span>**4.4.5 SecurityEventThresholdFilter**

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

*Status:* DRAFT

further down the filter chain.c

[Length](#page-27-3) is ]0..INF[ seconds.c

**[tervalLength](#page-27-3)** *Status:* DRAFT

**[thresholdNumber](#page-27-4)**

[Number](#page-27-4) is 1..INF[.c

*Status:* DRAFT

useFirstContext

useLastContext

Data

Data

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate *Aggregated by* [SecurityEventAggregationFilter.](#page-25-1)[contextDataSource](#page-25-3)

> atp.EnumerationLiteralIndex=0 atp.Status=candidate

> atp.EnumerationLiteralIndex=1 atp.Status=candidate

*Note* This enumeration controls the elements used to creating the resulting qualified security event

<span id="page-26-1"></span>Context data of first received security event shall be used for resulting qualified security event.

Context data of last received security event shall be used for resulting qualified security event.

**Table 4.8: SecurityEventContextDataSourceEnum**

d[SecurityEventThresholdFilter](#page-27-2) defines an accumulating filter of functionality "threshold filter". It discards for each consecutive time interval [intervalLength](#page-27-3) the first [thresholdNumber](#page-27-4)-1 occurrences of the specific [SecurityEventDefinition](#page-16-1). All subsequently reported security events within the same time interval are passed

<span id="page-26-3"></span>**[constr\_5604] Valid interval for attribute [SecurityEventThresholdFilter](#page-27-2).[in-](#page-27-3)**

dThe valid interval for attribute [SecurityEventThresholdFilter](#page-27-2).[interval-](#page-27-3)

<span id="page-26-4"></span>**[constr\_5605] Valid interval for attribute [SecurityEventThresholdFilter](#page-27-2)[.](#page-27-4)**

dThe valid interval for attribute [SecurityEventThresholdFilter](#page-27-2).[threshold-](#page-27-4)

27 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-26-2"></span>**[TPS\_SECXT\_01012] Semantics of [SecurityEventThresholdFilter](#page-27-2)**

*Class* **SecurityEventThresholdFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-20-0)[threshold](#page-21-5)

*Status:* DRAFT

<span id="page-27-1"></span>**4.5 Limitation Filters**

the network. Please refer to Chapter [4.5.](#page-27-1)

network communication in a negative way.

with [SecurityEventDefinition](#page-16-1)s.

<span id="page-27-4"></span>threshold Number

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

the configured time interval) pass the filter.

<span id="page-27-0"></span>**4.4.6 Final Qualification of a reported Security Event**

*Upstream requirements:* [RS\\_SECXT\\_00002,](#page-67-5) [RS\\_SECXT\\_00007](#page-67-6)

*Note* This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable

intervalLength TimeValue 0..1 attr This attribute configures the time interval in seconds for

**Table 4.9: SecurityEventThresholdFilter**

<span id="page-27-5"></span>**[TPS\_SECXT\_01013] Final Qualification of a [SecurityEventDefinition](#page-16-1)**

[terChain](#page-20-0) as configured becomes a **qualified security event (QSEv)**.c

dA reported [SecurityEventDefinition](#page-16-1) that is not blocked by the [defaultRe](#page-35-1)[portingMode](#page-35-1) and that has successfully passed all filters of a [SecurityEventFil-](#page-20-0)

Note: This QSEv is still subject to limitation filtering (if configured) before it is sent onto

Security events might occur in high numbers within a short time. Therefore, limitation filters can be applied if the network bandwidth for sending qualified security event (QSEv) messages needs to be limited in order to not significantly affect the remaining

Since the properties of the limitation filters usually need to be defined dependent on the network connection properties of the ECU on which the IdsM instance runs, the specifically configured limitation filters are associated with an [IdsmInstance](#page-50-0) and not

28 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Base ARObject*, *[AbstractSecurityEventFilter](#page-21-1)*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

<span id="page-27-2"></span>time interval) a configurable number of security events . All subsequently arriving security events (within

<span id="page-27-3"></span>PositiveInteger 0..1 attr This attribute configures the threshold number, i.e. how

one threshold filter operation. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

many security events in the configured time frame are dropped before subsequent events start to pass the filter.

Therefore, the meta-classes representing the limitation filter, [IdsmRateLimitation](#page-29-1) and [IdsmTrafficLimitation](#page-30-0), are aggregated by [IdsmProperties](#page-83-0) as shown in

An [IdsmInstance](#page-50-0) can use specific [IdsmRateLimitation](#page-29-1) and/or [IdsmTraffi](#page-30-0)[cLimitation](#page-30-0) filters by referencing one or both of them in the role [rateLimita-](#page-51-0)

IdsmProperties

AbstractSecurityIdsmInstanceFilter

+trafficLimitationFilter 0..\* +rateLimitationFilter 0..\*

IdsmInstance

**Figure 4.5: Modeling overview on [IdsmProperties](#page-83-0) with filters [IdsmRateLimitation](#page-29-1)**

d[IdsmRateLimitation](#page-29-1) defines a rate limitation filter. During each consecutive time interval [timeInterval](#page-29-2), when the accumulated number of sent QSEv messages exceeds [maxEventsInInterval](#page-29-3) then all subsequent QSEv messages within the same

<span id="page-28-3"></span>**[constr\_5606] Valid interval for attribute [IdsmRateLimitation](#page-29-1).[timeInterval](#page-29-2)**

dThe valid interval for attribute [IdsmRateLimitation](#page-29-1).[timeInterval](#page-29-2) is 0..65535

29 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

--- 

--

-

IdsmRateLimitation + maxEventsInInterval: PositiveInteger

+rateLimitationFilter 0..1

IdsCommonElement

«atpVariation,atpSplitable»

IdsCommonElement

+ timeInterval: Float

 -

 - -

Identifiable

[tionFilter](#page-51-0) or [trafficLimitationFilter](#page-51-1), respectively.

IdsmTrafficLimitation + maxBytesInInterval: PositiveInteger [0..1]

«atpVariation,atpSplitable»

<span id="page-28-1"></span>+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

<span id="page-28-2"></span>**[TPS\_SECXT\_01014] Semantics of [IdsmRateLimitation](#page-29-1)**

time interval are not sent onto the network but discarded.c

**and [IdsmTrafficLimitation](#page-30-0)**

<span id="page-28-0"></span>**4.5.1 Rate Limitation Filter**

*Status:* DRAFT

*Status:* DRAFT

seconds.c

*Upstream requirements:* [RS\\_SECXT\\_00003](#page-67-7)

+ timeInterval: Float [0..1]

+trafficLimitationFilter 0..1

Figure [4.5.](#page-28-1)

<span id="page-29-5"></span>**[constr\_5607] Valid interval for attribute [IdsmRateLimitation](#page-29-1).[maxEventsIn-](#page-29-3)**

dThe valid interval for attribute [IdsmRateLimitation](#page-29-1).[maxEventsInInterval](#page-29-3) is

*Note* This meta-class represents the configuration of a rate limitation filter for security events. This means that

<span id="page-29-2"></span>timeInterval Float 1 attr This attribute configures the length of the time interval in

**Table 4.10: IdsmRateLimitation**

d[IdsmTrafficLimitation](#page-30-0) defines a traffic limitation filter. During each consecutive time interval [timeInterval](#page-30-1), when the accumulated size of sent QSEv messages exceeds [maxBytesInInterval](#page-30-2) then all subsequent QSEv messages within the same

<span id="page-29-6"></span>**[constr\_5608] Valid interval for attribute [IdsmTrafficLimitation](#page-30-0).[timeInter-](#page-30-1)**

dThe valid interval for attribute [IdsmTrafficLimitation](#page-30-0).[timeInterval](#page-30-1) is

30 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

<span id="page-29-1"></span>security events are dropped if the number of events (of any type) processed within a configurable time

PositiveInteger 1 attr This attribute configures the threshold for dropping

interval.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

security events if the number of all processed security events exceeds the threshold in the respective time

seconds for dropping security events if the number of all processed security events exceeds the configurable threshold within the respective time interval.

**[Interval](#page-29-3)**

0..(2<sup>64</sup> − 1).c

<span id="page-29-3"></span>maxEventsIn Interval

**[val](#page-30-1)**

*Status:* DRAFT

0..65535 seconds.c

*Status:* DRAFT

*Class* **IdsmRateLimitation**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [IdsmProperties.](#page-83-0)[rateLimitationFilter](#page-83-1)

<span id="page-29-0"></span>**4.5.2 Traffic Limitation Filter**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00003](#page-67-7)

window is greater than a configurable threshold.

<span id="page-29-4"></span>**[TPS\_SECXT\_01015] Semantics of [IdsmTrafficLimitation](#page-30-0)**

time interval are not sent onto the network but discarded.c

<span id="page-30-3"></span>**[constr\_5609] Valid interval for attribute [IdsmTrafficLimitation](#page-30-0)[.](#page-30-2)**

dThe valid interval for attribute [IdsmTrafficLimitation](#page-30-0).[maxBytesInInterval](#page-30-2)

*Note* This meta-class represents the configuration of a traffic limitation filter for Security Events. This means

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

processed within a configurable time window is greater than a configurable threshold.

<span id="page-30-1"></span>timeInterval Float 0..1 attr This attribute configures the length of the time interval in

**Table 4.11: IdsmTrafficLimitation**

31 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-30-0"></span>that security events are dropped if the size (in terms of bandwidth) of security events (of any type)

PositiveInteger 0..1 attr This attribute configures the threshold for dropping

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

security events if the size of all processed security events exceeds the threshold in the respective time interval.

seconds for dropping security events if the size of all processed security events exceeds the configurable threshold within the respective time interval.

**[maxBytesInInterval](#page-30-2)**

*Class* **IdsmTrafficLimitation**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [IdsmProperties.](#page-83-0)[trafficLimitationFilter](#page-83-2)

*Status:* DRAFT

is 0..(2<sup>64</sup> − 1).c

<span id="page-30-2"></span>maxBytesIn Interval

<span id="page-31-0"></span>**4.6 Overview on Security Event Mappings**

[terChain](#page-20-0) which is applicable for it,

• [SecurityEventContextMappingBswModule](#page-43-0)

• [SecurityEventContextMappingFunctionalCluster](#page-45-0)

the mapping of [SecurityEventDefinition](#page-16-1)s to an [IdsmInstance](#page-50-0).

• [SecurityEventContextMappingCommConnector](#page-47-1)

• [SecurityEventContextMappingApplication](#page-48-0)

poses:

[4.6\)](#page-32-1):

able to report it,

[inition](#page-16-1) can occur.

The mapping of [SecurityEventDefinition](#page-16-1)s serves the following three main pur-

1. to link the [SecurityEventDefinition](#page-16-1) with the [IdsmInstance](#page-50-0) that shall be

2. to associate the [SecurityEventDefinition](#page-16-1) with the [SecurityEventFil-](#page-20-0)

3. to add information on the executional context in which the [SecurityEventDef-](#page-16-1)

To meet these three purposes, the abstract meta-class [SecurityEventCon](#page-33-0)[textMapping](#page-33-0) has the following derived concrete meta-classes (also shown in Figure

These concrete meta-classes add their respective executional context information to

32 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

> IdsCommonElement SecurityEventFilterChain

SecurityEventContextMappingCommConnector

 -

 - -

«atpVariation,atpSplitable»

+filterChain 0..1

 off brief detailed briefBypassingFilters detailedBypassingFilters

«enumeration» SecurityEventReportingModeEnum literals

SecurityEventContextMappingApplication + affectedApplication: String

SecurityEventContextMapping

IdsmInstance

-

!"#

**Figure 4.6: Modeling overview on mapping of security events**

dThe abstract meta-class [SecurityEventContextMapping](#page-33-0) maps the [Securi](#page-16-1)[tyEventDefinition](#page-16-1)s respectively referenced in the role [securityEvent](#page-36-1) by the [SecurityEventContextProps](#page-35-0)s that are aggregated in the role [mappedSecuri-](#page-34-0)

Since the [IdsmInstance](#page-50-0) itself refers to the [EcuInstance](#page-78-0) (for Classic Platform) or to the [IdsmModuleInstantiation](#page-82-1) (for Adaptive Platform) which is again aggregated

33 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

--- 

--

-

 -

 -

 - -

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

> ---

-

--

FibexElement EcuInstance

<span id="page-32-2"></span>**[TPS\_SECXT\_01016] Semantics of [SecurityEventContextMapping](#page-33-0)**

[tyEvent](#page-34-0) to the [IdsmInstance](#page-50-0) referenced in the role [idsmInstance](#page-33-1).c

«atpVariation,atpSplitable»

<span id="page-32-0"></span>**4.6.1 Mapping of Security Events to an IdsM Instance**

<span id="page-32-1"></span>+ecuInstance 0..1

IdsPlatformInstantiation IdsmModuleInstantiation

+idsmModuleInstantiation 0..1

«atpSplitable»

IdsCommonElement

 - -

 -

--- 

 -

 - -

--

-

Identifiable

--- 

--

-

IdsCommonElement

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

«atpVariation,atpSplitable»

+securityEvent 0..1

«atpVariation,atpSplitable»

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

+mappedSecurityEvent 0..\*

«atpVariation,atpSplitable»

+idsmInstance 0..1

SecurityEventContextMappingBswModule + affectedBswModule: String [0..1]

IdsCommonElement IdsMapping

SecurityEventContextMappingFunctionalCluster

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00004](#page-67-8)

+ affectedFunctionalCluster: String

by Machine, the mapping of [SecurityEventDefinition](#page-16-1)s to an [IdsmInstance](#page-50-0) implicitly defines the mapping of these [SecurityEventDefinition](#page-16-1)s to an [EcuIn-](#page-78-0)

SecurityEventContextMapping

**Figure 4.7: Meta-class hierarchy related to [SecurityEventContextMapping](#page-33-0)**

*Note* This meta-class represents the ability to create an association between a collection of security events, an

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *[IdsMapping](#page-82-0)*,

*Subclasses* [SecurityEventContextMappingApplication,](#page-48-0) [SecurityEventContextMappingBswModule,](#page-43-0) [SecurityEvent](#page-47-1) [ContextMappingCommConnector,](#page-47-1) [SecurityEventContextMappingFunctionalCluster](#page-45-0)

<span id="page-33-1"></span>idsmInstance [IdsmInstance](#page-50-0) 0..1 ref This reference defines the IdsmInstance onto which the

5

34 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

IdsM instance which handles the security events and the filter chains applicable to the security events.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *Uploadable*

**Tags:**

**Tags:**

 -

«atpVariation,atpSplitable»

 - -

--- 

--

-

+element 0..\*

SecurityEventContextMappingFunctionalCluster

<span id="page-33-0"></span>+ affectedFunctionalCluster: String

SecurityEventContextMappingCommConnector

SecurityEventContextMappingApplication

ARElement

UploadableDesignElement IdsDesign

+ affectedApplication: String

0..1 ref This reference defines the filter chain to be applied to

Chain.variationPoint.shortLabel

security events are mapped.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Instance.variationPoint.shortLabel

atp.Splitkey=idsmInstance.idsmInstance, idsm

reporting mode).

atp.Status=candidate

atp.Status=candidate

each of the referenced security events (depending on the

atp.Splitkey=filterChain.securityEventFilterChain, filter

[stance](#page-78-0) or to a Machine as well (for CP and AP, respectively).

UploadableDesignElement IdsCommonElement

ARElement

SecurityEventContextMappingBswModule

*Class SecurityEventContextMapping* (abstract) *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*PackageElement*

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

<span id="page-33-2"></span>filterChain [SecurityEventFilter](#page-20-0) [Chain](#page-20-0)

+ affectedBswModule: String [0..1]

IdsMapping

\* aggr This aggregation represents (through further references)

**Stereotypes:** atpSplitable; atpVariation

SecurityEvent.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

the SecurityEventDefinitions to be mapped to an Idsm Instance with additional mapping-dependent properties.

atp.Splitkey=mappedSecurityEvent.shortName, mapped

4

**Table 4.12: SecurityEventContextMapping**

dThe meta-class [SecurityEventContextProps](#page-35-0) aggregated by [SecurityEvent-](#page-33-0)[ContextMapping](#page-33-0) in the role [mappedSecurityEvent](#page-34-0) contains mapping-dependent properties applicable to the [SecurityEventDefinition](#page-16-1) referenced in the role [se](#page-36-1)[curityEvent](#page-36-1). These properties are therefore only relevant in the context of the mapping of this [SecurityEventDefinition](#page-16-1) to the [IdsmInstance](#page-50-0) as specified

35 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-34-1"></span>**[TPS\_SECXT\_01040] Semantics of [SecurityEventContextProps](#page-35-0)**

*Upstream requirements:* [RS\\_SECXT\\_00001,](#page-67-3) [RS\\_SECXT\\_00004](#page-67-8)

**Tags:**

atp.Status=candidate

*Class SecurityEventContextMapping* (abstract)

[SecurityEventContext](#page-35-0)

[Props](#page-35-0)

*Status:* DRAFT

in [\[TPS\\_SECXT\\_01016\]](#page-32-2).c

mappedSecurity

<span id="page-34-0"></span>Event

SecurityEventContextMapping

 -

 - -

--- 

--

«atpVariation» SwDataDefProps

ARElement

+unit 0..1

0..1 attr This attribute defines the default reporting mode for the

referenced security event. **Tags:** atp.Status=candidate

<span id="page-35-0"></span>Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

AtpBlueprint AtpBlueprintable BaseType SwBaseType

+baseType 0..1

-

IdsMapping

IdsCommonElement

IdsCommonElement

Identifiable

Identifiable

--- 

--

-

«atpSplitable» +networkRepresentation

+nestedContextData 0..\*

{ordered}

 -

 - -

0..\*

+mappedSecurityEvent

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable CompuMethod

+compuMethod 0..1

+unit 0..1

**Figure 4.8: Modeling of [SecurityEventContextProps](#page-35-0)**

mapping-dependent properties of this security event valid only for this specific mapping.

5

36 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Note* This meta-class specifies the SecurityEventDefinition to be mapped to an IdsmInstance and adds

0..1

SecurityEventDefinition + id: PositiveInteger [0..1]

«atpVariation,atpSplitable» +securityEvent 0..1

SecurityEventContextDataDefinition + version: PositiveInteger [0..1]

«atpVariation,atpSplitable»

SecurityEventContextDataElement + maxLength: PositiveInteger [0..1]

+contextDataElement

*Class* **SecurityEventContextProps**

default ReportingMode

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

[SecurityEventReporting](#page-40-1)

<span id="page-35-1"></span>[ModeEnum](#page-40-1)

*Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1) Aggregated by [SecurityEventContextMapping](#page-33-0)*[.mappedSecurityEvent](#page-34-0) *Attribute Type Mult. Kind Note*

+securityEventContextDataDefinition 0..\*

«atpVariation,atpSplitable»

0..\* {ordered}

SecurityEventContextProps

+ defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

referenced security event shall be stored persistently by

and enriched by SecurityEventMappingProps with

atp.Splitkey=securityEvent.securityEventDefinition,

security event is. Please note that currently, the severity level meanings of specific integer values is not specified by AUTOSAR but left to the party responsible for the IDS

the mapped IdsmInstance or not. **Tags:** atp.Status=candidate

mapping dependent properties.

atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

securityEvent.variationPoint.shortLabel

detects the referenced security event.

**Tags:** atp.Status=candidate

system design (e.g. the OEM). **Tags:** atp.Status=candidate

vh.latestBindingTime=systemDesignTime

4

<span id="page-36-1"></span>securityEvent [SecurityEventDefinition](#page-16-1) 0..1 ref This reference defines the security event that is mapped

<span id="page-36-3"></span>severity PositiveInteger 0..1 attr This attribute defines how critical/severe the referenced

**Table 4.13: SecurityEventContextProps**

For certain security events, the security sensor can provide additional context data to be reported to the IdsM in order to better support, for example, analysis of a possible

<span id="page-36-5"></span>**[TPS\_SECXT\_01005] Semantics of [SecurityEventContextDataDefinition](#page-85-2)**

dIf additional context data is added to a [SecurityEventDefinition](#page-16-1) when it is reported to the IdsM, then a [SecurityEventContextDataDefinition](#page-85-2) shall be referenced by the [SecurityEventDefinition](#page-16-1) in the role [securityEventContext-](#page-16-4)

Please note that the example in [Section](#page-69-1) [B.1](#page-69-1) shows how a [SecurityEventDefini-](#page-16-1)

37 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[tion](#page-16-1) defines two [version](#page-86-0)s of [SecurityEventContextDataDefinition](#page-85-2).

Boolean 0..1 attr This attribute controls whether qualified reportings of the

**Tags:**

PositiveInteger 0..1 attr This attribute defines the ID of the security sensor that

*Class* **SecurityEventContextProps**

<span id="page-36-0"></span>**4.6.1.1 Context Data definition**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

<span id="page-36-2"></span>persistent Storage

sensorInstance

security threat.

[DataDefinition](#page-16-4).c

<span id="page-36-4"></span>Id

<span id="page-37-0"></span>**[TPS\_SECXT\_04000] [SecurityEventContextDataDefinition](#page-85-2) with aggre-**

d[SecurityEventContextDataDefinition](#page-85-2) is used to describe how context data is structured into [SecurityEventContextDataElement](#page-86-1)s and how the [networkRep](#page-86-2)[resentation](#page-86-2) for each of the [SecurityEventContextDataElement](#page-86-1)s is defined.c

<span id="page-37-1"></span>**[TPS\_SECXT\_04001] [SecurityEventContextDataElement](#page-86-1).[networkRepre-](#page-86-2)**

d[SecurityEventContextDataElement](#page-86-1).[networkRepresentation](#page-86-2) is used to

<span id="page-37-2"></span>**[TPS\_SECXT\_04002] Description of a primitive as [networkRepresentation](#page-86-2) of**

d[SecurityEventContextDataDefinition](#page-85-2) that has a primitive type like Boolean, Signed Integer, Unsigned Integer, and Float shall aggregate one [SecurityEvent-](#page-86-1)[ContextDataElement](#page-86-1) that in turn has a [networkRepresentation](#page-86-2) that references a [SwBaseType](#page-87-0) in the role [baseType](#page-87-1). For primitive types the length of the context data

<span id="page-37-4"></span>**[constr\_9339] SecurityEventContextDataElement.maxLength usage restriction**

dThe [SecurityEventContextDataElement](#page-86-1).[maxLength](#page-86-3) attribute shall only be set if the [SecurityEventContextDataElement](#page-86-1).[networkRepresentation](#page-86-2) defines

<span id="page-37-3"></span>**[TPS\_SECXT\_04003] [SecurityEventContextDataDefinition](#page-85-2) that is struc-**

d[SecurityEventContextDataDefinition](#page-85-2) that is structured shall be described with several [SecurityEventContextDataElement](#page-86-1)s and each of those [Securi-](#page-86-1)

38 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[tyEventContextDataElement](#page-86-1)s shall define a [networkRepresentation](#page-86-2).c

define the network representation of one context data element.c

**gated [SecurityEventContextDataElement](#page-86-1)s**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**[sentation](#page-86-2)**

*Status:* DRAFT

an Array or a String.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

**a [SecurityEventContextDataElement](#page-86-1)**

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

shall be derived from the [baseTypeSize](#page-74-0).c

**tured into [SecurityEventContextDataElement](#page-86-1)s**

<span id="page-38-0"></span>**[TPS\_SECXT\_04004] [SecurityEventContextDataElement](#page-86-1) that is structured**

d[SecurityEventContextDataElement](#page-86-1) that is structured shall aggregate the sub [SecurityEventContextDataElement](#page-86-1)s in the [nestedContextData](#page-86-4) role and each of those nested [SecurityEventContextDataElement](#page-86-1)s shall define a [net-](#page-86-2)

<span id="page-38-1"></span>**[TPS\_SECXT\_04005] Description of a String as [networkRepresentation](#page-86-2) of a**

dA [SecurityEventContextDataElement](#page-86-1) that has a String type shall be described by a reference to a [SwBaseType](#page-87-0) in the [networkRepresentation](#page-86-2) in which the fol-

<span id="page-38-2"></span>**[TPS\_SECXT\_04006] Description of one dimensional array as [networkRepre-](#page-86-2)**

dA [SecurityEventContextDataElement](#page-86-1) that has a one-dimensional Array type shall set the [maxLength](#page-86-3) attribute to a value and the data type of the array shall be

Please note that a [SecurityEventContextDataElement](#page-86-1) of type String is de-

<span id="page-38-3"></span>**[TPS\_SECXT\_04007] Description of a n-dimensional array as [networkRepre-](#page-86-2)**

dA [SecurityEventContextDataElement](#page-86-1) that has a n-dimensional Array type shall aggregate further [SecurityEventContextDataElement](#page-86-1)s in the role [nestedCon](#page-86-4)[textData](#page-86-4) and all the aggregated [nestedContextData](#page-86-4)s shall have the [maxLength](#page-86-3) attribute set to a value. Each [nestedContextData](#page-86-4) defines one dimension in the Array that is represented by the aggregating [SecurityEventContextDataElement](#page-86-1).

39 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

• [baseTypeEncoding](#page-74-1) (according to [TPS\_SWCT\_01845])

described by the [SwBaseType](#page-87-0) in the [networkRepresentation](#page-86-2).c

**[sentation](#page-86-2) of a [SecurityEventContextDataElement](#page-86-1)**

**[sentation](#page-86-2) of a [SecurityEventContextDataElement](#page-86-1)**

**into [SecurityEventContextDataElement](#page-86-1)s**

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

**[SecurityEventContextDataElement](#page-86-1)**

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

*Status:* DRAFT

[workRepresentation](#page-86-2).c

*Status:* DRAFT

lowing elements are set to a value:

• [baseTypeSize](#page-74-0)

*Status:* DRAFT

scribed as an Array of characters.

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

c

• The [maxLength](#page-86-3) attribute of the aggregating [SecurityEventContext-](#page-86-1)

• The [maxLength](#page-86-3) attribute in the [nestedContextData](#page-86-4) defines the maximal

The data type of the Array is described by the [SwBaseType](#page-87-0) in the [networkRepre-](#page-86-2)

dThe [nestedContextData](#page-86-4) that is aggregated by a [SecurityEventContext-](#page-86-1)[DataElement](#page-86-1) that has the [maxLength](#page-86-3) attribute set to a value (represents an Array) shall not define a [SwBaseType](#page-87-0) in the [networkRepresentation](#page-86-2) since the data type of the Array is described by the [SwBaseType](#page-87-0) in the [networkRepresentation](#page-86-2) of the

<span id="page-39-1"></span>**[constr\_9341] CompuMethod in SecurityEventContextDataEle-**

dThe [CompuMethod](#page-76-0) that is used in the [networkRepresentation](#page-86-2) of a [Securi-](#page-86-1)

With the TEXTTABLE [CompuMethod](#page-76-0) it is possible to define an enumeration as [net](#page-86-2)[workRepresentation](#page-86-2) of a [SecurityEventContextDataElement](#page-86-1). More details

<span id="page-39-2"></span>**[constr\_9342] Allowed range of [SecurityEventContextDataDefinition](#page-85-2).[ver-](#page-86-0)**

dThe value given for [SecurityEventContextDataDefinition](#page-85-2).[version](#page-86-0) shall be

40 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[tyEventContextDataElement](#page-86-1) is limited to category TEXTTABLE.c

[sentation](#page-86-2) of the aggregating [SecurityEventContextDataElement](#page-86-1).c

[DataElement](#page-86-1) defines the number of dimensions.

aggregating [SecurityEventContextDataElement](#page-86-1).c

number of entries in the dimension.

<span id="page-39-0"></span>**[constr\_9340] Datatype of an Array**

**ment.networkRepresentation**

*Status:* DRAFT

*Status:* DRAFT

can be found in [\[7\]](#page-5-6).

*Status:* DRAFT

in the range from 0 to 65535.c

**[sion](#page-86-0)**

<span id="page-40-0"></span>**4.6.1.2 Default Reporting Mode definition**

*Upstream requirements:* [RS\\_SECXT\\_00007](#page-67-6)

event are processed further.

*Enumeration* **SecurityEventReportingModeEnum**

*Literal Description*

<span id="page-40-4"></span>briefBypassing Filters

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate *Aggregated by* [SecurityEventContextProps](#page-35-0)[.defaultReportingMode](#page-35-1)

> atp.EnumerationLiteralIndex=1 atp.Status=candidate

> atp.EnumerationLiteralIndex=3 atp.Status=candidate

<span id="page-40-1"></span>existing) is discarded.

**Tags:**

is bypassed. **Tags:**

*Note* This enumeration controls the reporting mode of a security event.

erenced in the role [securityEvent](#page-36-1) as follows:

tional context data (if existing) is discarded.

**[faultReportingMode](#page-35-1)**

discarded.

c

*Status:* DRAFT

<span id="page-40-2"></span>**[TPS\_SECXT\_01017] Semantics of attribute [SecurityEventContextProps](#page-35-0).[de-](#page-35-1)**

dThe attribute [defaultReportingMode](#page-35-1) of [SecurityEventContextProps](#page-35-0) defines the default *reporting mode* applicable to the [SecurityEventDefinition](#page-16-1) ref-

**off:** The reported security event is not processed further by the IdsM and therefore

**brief:** Only the main security event properties such as its ID are processed. Any addi-

**detailed:** The main properties and the context data (if existing) of the reported security

**briefBypassingFilters:** The reported security event without its context data (if existing) is processed further but the [SecurityEventFilterChain](#page-20-0) is bypassed.

**detailedBypassingFilter:** The reported security event including its context data (if ex-

Please note that during runtime of the IdsM, the reporting mode of a specific [Securi-](#page-16-1)

<span id="page-40-3"></span>brief Only the main security event properties such as its ID are processed. Any additional context data (if

5

41 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

The reported security event without its context data (if existing) is processed further but the filter chain

[tyEventDefinition](#page-16-1) can be changed through diagnostic services.

isting) is processed further but the [SecurityEventFilterChain](#page-20-0) is bypassed.

4

The reported security event including its context data (if existing) is processed further but the filter

<span id="page-41-2"></span>detailed The main properties and the context data (if existing) of the reported security event are processed

<span id="page-41-4"></span>off The reported security event is not further processed by the IdsM and therefore discarded.

**Table 4.14: SecurityEventReportingModeEnum**

<span id="page-41-1"></span>**[TPS\_SECXT\_01041] Semantics of attribute [SecurityEventContextProps](#page-35-0)[.](#page-36-2)**

dThe attribute [persistentStorage](#page-36-2) of [SecurityEventContextProps](#page-35-0) defines whether a qualified reporting event of the [SecurityEventDefinition](#page-16-1) referenced in the role [securityEvent](#page-36-1) shall be stored persistently by the [IdsmInstance](#page-50-0) on

**false:** The mapped [IdsmInstance](#page-50-0) *shall not* persistently store qualified reporting

**true:** The mapped [IdsmInstance](#page-50-0) *shall* persistently store qualified reporting events of the [SecurityEventDefinition](#page-16-1) referenced in the role [securityEvent](#page-36-1).

42 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

events of the [SecurityEventDefinition](#page-16-1) referenced in the role [securi-](#page-36-1)

which the referenced [SecurityEventDefinition](#page-16-1) is mapped:

*Enumeration* **SecurityEventReportingModeEnum**

chain is bypassed.

atp.EnumerationLiteralIndex=2 atp.Status=candidate

atp.EnumerationLiteralIndex=4 atp.Status=candidate

atp.EnumerationLiteralIndex=0 atp.Status=candidate

further. **Tags:**

**Tags:**

**Tags:**

<span id="page-41-0"></span>**4.6.1.3 Persistent Storage definition**

*Upstream requirements:* [RS\\_SECXT\\_00006](#page-67-10)

**[persistentStorage](#page-36-2)**

[tyEvent](#page-36-1).

c

*Status:* DRAFT

detailedBypassing

<span id="page-41-3"></span>Filters

<span id="page-42-0"></span>**4.6.1.4 Severity Level definition**

*Status:* DRAFT

[\[TPS\\_SECXT\\_01016\]](#page-32-2).c

**[sensorInstanceId](#page-36-4)**

*Status:* DRAFT

*Status:* DRAFT

mapped [IdsmInstance](#page-50-0).c

*Upstream requirements:* [RS\\_SECXT\\_00008](#page-67-11)

*Upstream requirements:* [RS\\_SECXT\\_00018](#page-68-2)

<span id="page-42-1"></span>**4.6.1.5 Sensor Instance ID definition**

*Upstream requirements:* [RS\\_SECXT\\_00023](#page-68-3)

[stance](#page-50-0) as specified in [\[TPS\\_SECXT\\_01016\]](#page-32-2).c

<span id="page-42-2"></span>**4.6.2 Mapping of Security Events with BSW Module Context**

**[severity](#page-36-3)**

<span id="page-42-4"></span>**[TPS\_SECXT\_01042] Semantics of attribute [SecurityEventContextProps](#page-35-0)[.](#page-36-3)**

dThe attribute [severity](#page-36-3) of [SecurityEventContextProps](#page-35-0) defines the severity level to be applied to the [SecurityEventDefinition](#page-16-1) referenced in the role [se](#page-36-1)[curityEvent](#page-36-1). The specified severity level shall only be relevant for the mapping of this [SecurityEventDefinition](#page-16-1) onto the [IdsmInstance](#page-50-0) as specified in

Please note that the severity level meanings associated with specific positive integer values of the attribute [severity](#page-36-3) is currently not specified by AUTOSAR but has to be

<span id="page-42-5"></span>**[TPS\_SECXT\_01047] Semantics of attribute [SecurityEventContextProps](#page-35-0)[.](#page-36-4)**

dThe attribute [sensorInstanceId](#page-36-4) of [SecurityEventContextProps](#page-35-0) defines numerical identifier of the security sensor that detects the [SecurityEventDefinition](#page-16-1) referenced in the role [securityEvent](#page-36-1). The specified [sensorInstanceId](#page-36-4) shall only be relevant for the mapping of this [SecurityEventDefinition](#page-16-1) onto the [IdsmIn-](#page-50-0)

<span id="page-42-3"></span>**[TPS\_SECXT\_01018]Semantics of [SecurityEventContextMappingBswModule](#page-43-0)**

dFor the Classic Platform, [SecurityEventContextMappingBswModule](#page-43-0) defines that the mapped [SecurityEventDefinition](#page-16-1)s can occur in the executional context of the BSW module defined as name by attribute [affectedBswModule](#page-44-1) on the

43 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

defined by the party responsible for the IDS system design (e.g. an OEM).

<span id="page-43-1"></span>**[TPS\_SECXT\_01019] Mapping of Security Events to Filter Chain by [Securi-](#page-43-0)**

dEach individual [SecurityEventDefinition](#page-16-1) mapped through the [Securi](#page-35-0)[tyEventContextProps](#page-35-0)s aggregated by [SecurityEventContextMappingB](#page-43-0)[swModule](#page-43-0) shall be input to the [SecurityEventFilterChain](#page-20-0) referenced in the role

IdsMapping

IdsCommonElement

and with the executional context of a BSW module in which this IdsM instance can receive reports for

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *[SecurityEventContextMapping](#page-33-0)*, *Uploadable*

<span id="page-43-0"></span>SecurityEventFilterChain

«atpVariation,atpSplitable»

+idsmInstance 0..1

«atpVariation,atpSplitable»

+ecuInstance 0..1

IdsCommonElement

-

--- 

-

--

--- 

--

--- 

--

-

-

FibexElement

 -

 -

 -

 - -

> -

 - -

! 
 "#
 

! 
 "#
 

! 
 

 - -

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

EcuInstance

[filterChain](#page-33-2) by the same [SecurityEventContextMappingBswModule](#page-43-0).c

Identifiable

«atpVariation,atpSplitable»

SecurityEventContextMapping

«atpVariation,atpSplitable» +filterChain 0..1

**Figure 4.9: Modeling of [SecurityEventContextMappingBswModule](#page-43-0)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

5

44 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

atp.recommendedPackage=SecurityEventContextMappingBswModules *Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *[IdsMapping](#page-82-0)*,

«atpVariation,atpSplitable»

**[tyEventContextMappingBswModule](#page-43-0)**

*Upstream requirements:* [RS\\_SECXT\\_00002,](#page-67-5) [RS\\_SECXT\\_00008](#page-67-11)

IdsCommonElement

+securityEvent 0..1

+mappedSecurityEvent 0..\*

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

 - -

! 
 

! 
 "#
 

 -

 - -

--- 

--

-

--- 

--

-

SecurityEventContextMappingBswModule + affectedBswModule: String [0..1]

*Class* **SecurityEventContextMappingBswModule** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

these security events.

atp.Status=candidate

*DesignElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Status:* DRAFT

module in whose executional context a security event can occur. The set of BSW module names is standardized by

4

**Table 4.15: SecurityEventContextMappingBswModule**

<span id="page-44-3"></span>**[TPS\_SECXT\_01020]Semantics of [SecurityEventContextMappingFunction-](#page-45-0)**

dFor the Adaptive Platform, [SecurityEventContextMappingFunctionalClus](#page-45-0)[ter](#page-45-0) defines that the mapped [SecurityEventDefinition](#page-16-1)s can occur in the executional context of the functional cluster defined as name by attribute [affectedFunc-](#page-45-1)

<span id="page-44-2"></span>**[TPS\_SECXT\_01021] Mapping of Security Events to Filter Chain by [Securi-](#page-45-0)**

dEach individual [SecurityEventDefinition](#page-16-1) mapped through the [Securi](#page-35-0)[tyEventContextProps](#page-35-0)s aggregated by [SecurityEventContextMappingFunc](#page-45-0)[tionalCluster](#page-45-0) shall be input to the [SecurityEventFilterChain](#page-20-0) referenced in the role [filterChain](#page-33-2) by the same [SecurityEventContextMappingFunction-](#page-45-0)

45 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-44-0"></span>**4.6.3 Mapping of Security Events with Functional Cluster Context**

String 0..1 attr This attribute is used to identify the name of the BSW

AUTOSAR.

**Tags:** atp.Status=candidate

*Class* **SecurityEventContextMappingBswModule**

<span id="page-44-1"></span>affectedBsw Module

**[alCluster](#page-45-0)**

[alCluster](#page-45-0).c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00008](#page-67-11)

[tionalCluster](#page-45-1) on the mapped [IdsmInstance](#page-50-0).c

**[tyEventContextMappingFunctionalCluster](#page-45-0)**

*Upstream requirements:* [RS\\_SECXT\\_00002,](#page-67-5) [RS\\_SECXT\\_00008](#page-67-11)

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

--

--- 

--

-

-

IdsCommonElement

«atpVariation,atpSplitable» +securityEvent 0..1

«atpVariation,atpSplitable»

Identifiable

<span id="page-45-0"></span>IdsCommonElement

**Figure 4.10: Modeling of [SecurityEventContextMappingFunctionalCluster](#page-45-0)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

atp.recommendedPackage=SecurityEventContextMappingFunctionalClusters *Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *[IdsMapping](#page-82-0)*,

**Table 4.16: SecurityEventContextMappingFunctionalCluster**

46 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

and with the executional context of a functional cluster in which this IdsM instance can receive reports for

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *[SecurityEventContextMapping](#page-33-0)*, *Uploadable*

String 1 attr This attribute is used to identify the name of the functional

by AUTOSAR.

**Tags:** atp.Status=candidate

IdsMapping

«atpVariation,atpSplitable» +idsmInstance 0..1

SecurityEventFilterChain

«atpVariation,atpSplitable» +filterChain 0..1

SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextMapping

*Class* **SecurityEventContextMappingFunctionalCluster** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

*DesignElement*, *UploadablePackageElement*

these security events.

atp.Status=candidate

+mappedSecurityEvent 0..\*

SecurityEventContextMappingFunctionalCluster

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

<span id="page-45-1"></span>affected Functional Cluster

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+ affectedFunctionalCluster: String

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

FibexElement

CommunicationConnector + createEcuWakeupSource: Boolean [0..1] + pncFilterArrayMask: PositiveInteger [0..\*]

+connector \*

{ordered}

<span id="page-46-0"></span>**4.6.4 Mapping of Security Events with Communication Connector Context**

**[nector](#page-47-1)**

[tor](#page-47-1).c

--- 

--

-

[IdsmInstance](#page-50-0).c

*Status:* DRAFT

*Status:* DRAFT

IdsCommonElement

SecurityEventContextProps + defaultReportingMode: SecurityEventReportingModeEnum [0..1]

+mappedSecurityEvent 0..\*

--- 

--

-

SecurityEventDefinition + id: PositiveInteger [0..1]

«atpVariation,atpSplitable»

+securityEvent 0..1

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

 - -

«atpVariation,atpSplitable»

+filterChain 0..1

IdsCommonElement SecurityEventFilterChain

*Upstream requirements:* [RS\\_SECXT\\_00005](#page-67-12)

**[tyEventContextMappingCommConnector](#page-47-1)**

*Upstream requirements:* [RS\\_SECXT\\_00002,](#page-67-5) [RS\\_SECXT\\_00005](#page-67-12)

Identifiable

 -

 - -

«atpVariation,atpSplitable»

SecurityEventContextMapping

<span id="page-46-2"></span>**[TPS\_SECXT\_01022] Semantics of [SecurityEventContextMappingCommCon-](#page-47-1)**

d[SecurityEventContextMappingCommConnector](#page-47-1) defines that the mapped [Se](#page-16-1)[curityEventDefinition](#page-16-1)s can occur in the executional context related to the referenced [CommunicationConnector](#page-75-0) in the role [commConnector](#page-47-2) on the mapped

<span id="page-46-1"></span>**[TPS\_SECXT\_01023] Mapping of Security Events to Filter Chain by [Securi-](#page-47-1)**

dEach individual [SecurityEventDefinition](#page-16-1) mapped through the [Securi](#page-35-0)[tyEventContextProps](#page-35-0)s aggregated by [SecurityEventContextMappingComm-](#page-47-1)[Connector](#page-47-1) shall be input to the [SecurityEventFilterChain](#page-20-0) referenced in the role [filterChain](#page-33-2) by the same [SecurityEventContextMappingCommConnec-](#page-47-1)

IdsMapping

«atpVariation,atpSplitable»

+idsmInstance 0..1

--- 

--

-

**Figure 4.11: Modeling of [SecurityEventContextMappingCommConnector](#page-47-1)**

47 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

IdsCommonElement

--- 

--

-

EcuInstance

--- 

-

--

> -

-

 - -

 -

 -

!"#

«atpVariation,atpSplitable»

 - -

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

«atpVariation,atpSplitable»

+ecuInstance 0..1

SecurityEventContextMappingCommConnector Identifiable

+commConnector

0..\*

«atpVariation,atpSplitable»

 -

 - -

*Class* **SecurityEventContextMappingCommConnector** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00021](#page-68-4)

**[tyEventContextMappingApplication](#page-48-0)**

*Upstream requirements:* [RS\\_SECXT\\_00002,](#page-67-5) [RS\\_SECXT\\_00021](#page-68-4)

comm Connector

**[tion](#page-48-0)**

atp.Status=candidate

<span id="page-47-2"></span>[Communication](#page-75-0) [Connector](#page-75-0)

receive reports for these security events.

*DesignElement*, *UploadablePackageElement*

<span id="page-47-0"></span>**4.6.5 Mapping of Security Events with Application Context**

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

atp.recommendedPackage=SecurityEventContextMappingCommConnectors *Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *[IdsMapping](#page-82-0)*,

and with the executional context related to a CommunicationConnector in which this IdsM instance can

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *[SecurityEventContextMapping](#page-33-0)*, *Uploadable*

be reported.

atp.Status=candidate

**Tags:**

**Table 4.17: SecurityEventContextMappingCommConnector**

<span id="page-47-4"></span>**[TPS\_SECXT\_01024] Semantics of [SecurityEventContextMappingApplica-](#page-48-0)**

d[SecurityEventContextMappingApplication](#page-48-0) defines that the mapped [Secu](#page-16-1)[rityEventDefinition](#page-16-1)s can occur in the executional context of the application defined as name by attribute [affectedApplication](#page-48-1) on the mapped [IdsmInstance](#page-50-0).c

<span id="page-47-3"></span>**[TPS\_SECXT\_01025] Mapping of Security Events to Filter Chain by [Securi-](#page-48-0)**

dEach individual [SecurityEventDefinition](#page-16-1) mapped through the [Securi](#page-35-0)[tyEventContextProps](#page-35-0)s aggregated by [SecurityEventContextMappingAp](#page-48-0)[plication](#page-48-0) shall be input to the [SecurityEventFilterChain](#page-20-0) referenced in the role [filterChain](#page-33-2) by the same [SecurityEventContextMappingApplication](#page-48-0).c

48 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

\* ref This reference identifies the respective Communication

**Stereotypes:** atpSplitable; atpVariation

commConnector.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

<span id="page-47-1"></span>Connector for which the collection of security events can

atp.Splitkey=commConnector.communicationConnector,

> -

> > -

! 
 "#
 

 - -

IdsMapping

IdsCommonElement

--- 

--

-

--- 

--

application in whose executional context a security event can occur. This application can be, for example, a name of a Software Component (for CP) or a Software Cluster

-

IdsCommonElement

FibexElement

--- 

-

-

 -

 - -

! 
 "#
 

 -

 - -

! 
 

--

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+idsmInstance 0..1

**Figure 4.12: Modeling of [SecurityEventContextMappingApplication](#page-48-0)**

*Note* This meta-class represents the ability to associate a collection of security events with an IdsM instance

which this IdsM instance can receive reports for these security events.

atp.recommendedPackage=SecurityEventContextMappingApplications *Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *[IdsMapping](#page-82-0)*,

+ecuInstance 0..1

<span id="page-48-0"></span>SecurityEventFilterChain

and with the executional context of an application (e.g. name of SWC on CP or name of SWCL on AP) in

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *[SecurityEventContextMapping](#page-33-0)*, *Uploadable*

name (for AP).

**Tags:** atp.Status=candidate

<span id="page-48-1"></span>String 1 attr This attribute is used to identify the name of the

**Table 4.18: SecurityEventContextMappingApplication**

49 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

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

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Class* **SecurityEventContextMappingApplication** *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

atp.Status=candidate

*DesignElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

+ affectedApplication: String

+ persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

> -

 - -

! 
 

! 
 "#
 

 -

 - -

--- 

--

-

--- 

--

affected Application

-

<span id="page-49-0"></span>**4.7 Configuration of an IdsM Instance**

and on the Adaptive Platform (see [4.7.3\)](#page-56-0).

Extract definitions are stated in Appendix [D.](#page-89-0)

*Upstream requirements:* [RS\\_SECXT\\_00013](#page-68-5)

*Status:* DRAFT

*Status:* DRAFT

to run is unambiguously defined.c

[uleInstantiation](#page-51-2).c

**[stance](#page-50-0)**

*Status:* DRAFT

<span id="page-49-1"></span>**[TPS\_SECXT\_01026] Semantics of [IdsmInstance](#page-50-0) on CP**

<span id="page-49-2"></span>**[TPS\_SECXT\_01027] Semantics of [IdsmInstance](#page-50-0) on AP**

*Upstream requirements:* [RS\\_SECXT\\_00013,](#page-68-5) [RS\\_SECXT\\_00010](#page-67-13)

the IdsM instance.

The Security Extract Template allows for definition of IdsM instances that can be individually deployed on an ECU instance (Classic Platform) or a machine (Adaptive Platform). An [IdsmInstance](#page-50-0) can be further attributed with system-level functional properties and put into relation with the [SecurityEventDefinition](#page-16-1)s relevant to

The network configuration for an IdsM instance is handled differently on the Classic

dOn the Classic Platform, the [IdsmInstance](#page-50-0) represents an instance of the IdsM that

Please note that certain ECU configuration parameters for an [IdsmInstance](#page-50-0) on the Classic Platform can be derived from definitions of a Security Extract. These ECU configuration parameters and their upstream mappings to specific Security

dOn the Adaptive Platform, the [IdsmInstance](#page-50-0) represents an instance of the IdsM as defined by [IdsmModuleInstantiation](#page-82-1) which is referenced in the role [idsmMod-](#page-51-2)

<span id="page-49-3"></span>**[constr\_5610] Unambiguous definition of execution platform for an [IdsmIn-](#page-50-0)**

dFor the meta-class [IdsmInstance](#page-50-0), either the reference in the role [ecuInstance](#page-50-2) or the reference in the role [idsmModuleInstantiation](#page-51-2) shall be defined in order to ensure that the platform (Classic or Adaptive) on which an [IdsmInstance](#page-50-0) is targeted

50 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

runs on the [EcuInstance](#page-78-0) which is referenced in the role [ecuInstance](#page-50-2).c

PlatformModuleEndpointConfiguration

PlatformModuleEthernetEndpointConfiguration

RemoteEndpointConfiguration + ipv4Address: Ip4AddressString [0..1] + ipv6Address: Ip6AddressString [0..1] + tcpPort: PositiveInteger [0..1] + udpPort: PositiveInteger [0..1]

+remoteConfig 0..\*

ARElement

IdsCommonElement

--- 

-

-

EcuInstance

+ecuInstance 0..1

«atpVariation,atpSplitable»

*Class* **IdsmInstance**

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

--  -

FibexElement

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

 -

! 
 "#
 

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

IdsmInstance

- -\$ -

-

%

 - -

<span id="page-50-0"></span>**Figure 4.13: Modeling overview of [IdsmInstance](#page-50-0)**

*Note* This meta-class provides the ability to create a relation between an EcuInstance and a specific class of

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-50-1"></span>blockState [BlockState](#page-59-2) \* aggr This reference defines the BlockState in the collection

<span id="page-50-2"></span>ecuInstance [EcuInstance](#page-78-0) 0..1 ref This reference identifies the EcuInstance whose security

<span id="page-50-3"></span>idsmInstanceId PositiveInteger 0..1 attr This attribute is used to provide a source identification in

5

51 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

atp.recommendedPackage=IdsmInstanceToEcuInstanceMappings

filters for security events that apply for all security events reported on the referenced EcuInstance.

BlockStateSet.

of filters.

**Tags:**

**Tags:** atp.Status=candidate

atp.Status=candidate

**Tags:** atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=ecuInstance.ecuInstance, ecu Instance.variationPoint.shortLabel

vh.latestBindingTime=systemDesignTime

the context of reporting security events..

events (of any type) shall be limited by the specific class

 -

BlockState

Identifiable

0..\*

+networkInterface

0..\*

--

NonOsModuleInstantiation IdsPlatformInstantiation

IdsmModuleInstantiation

+idsmModuleInstantiation 0..1 +blockState

«atpSplitable»

 - -

4

machine.

[IdsmRateLimitation](#page-29-1) 0..1 ref This reference identifies the applicable rate limitation filter

**Tags:**

**Tags:**

Platform.

Platform.

String 0..1 attr The existence of this attribute specifies that the IdsM shall

avoid collisions.

[IdsmTrafficLimitation](#page-30-0) 0..1 ref This reference identifies the applicable traffic limitation

**Tags:**

**Table 4.19: IdsmInstance**

52 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**Tags:** atp.Status=candidate

atp.Status=candidate

**Tags:**

**Tags:**

0..1 ref This reference identifies the meta-class that defines the

atp.Splitkey=idsmModuleInstantiation

**Stereotypes:** atpSplitable; atpVariation

LimitationFilter.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

0..1 aggr The existence of this aggregation specifies that the IdsM

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Status=candidate

**Stereotypes:** atpSplitable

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

atp.Status=candidate

atp.Splitkey=signatureSupportAp

0..1 aggr The existence of this aggregation specifies that the IdsM

attributes for the IdsM configuration on a specific

for all security events on the related EcuInstance.

atp.Splitkey=rateLimitationFilter.idsmRateLimitation, rate

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Adaptive

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Classic

add a timestamp to the QSEv messages it sends onto the network. I.e., if this attribute does not exist, no timestamp

*Class* **IdsmInstance**

<span id="page-51-2"></span>[IdsmModule](#page-82-1) [Instantiation](#page-82-1)

[IdsmSignatureSupport](#page-83-3)

[IdsmSignatureSupport](#page-83-4)

<span id="page-51-5"></span>[Ap](#page-83-3)

<span id="page-51-4"></span>[Cp](#page-83-4)

idsmModule Instantiation

<span id="page-51-0"></span>rateLimitation Filter

signature SupportAp

signature SupportCp

<span id="page-51-3"></span>timestamp Format

trafficLimitation

<span id="page-51-1"></span>Filter

<span id="page-52-0"></span>**4.7.1 Attributes of an IdsM Instance**

<span id="page-52-1"></span>**4.7.1.1 Instance ID of IdsM**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

it sends onto the network:

c

*Upstream requirements:* [RS\\_SECXT\\_00013](#page-68-5)

<span id="page-52-2"></span>**4.7.1.2 Timestamp in QSEv messages**

*Upstream requirements:* [RS\\_SECXT\\_00014](#page-68-6)

*Upstream requirements:* [RS\\_SECXT\\_00015](#page-68-7)

specific name fragment to avoid collisions.

tional properties.

the IdsM instance.c

For both platforms, the attributes of [IdsmInstance](#page-50-0) further defines system-level func-

<span id="page-52-3"></span>**[TPS\_SECXT\_01028] Semantics of attribute [IdsmInstance](#page-50-0).[idsmInstanceId](#page-50-3)**

dThe attribute [idsmInstanceId](#page-50-3) of [IdsmInstance](#page-50-0) defines the assigned identifier for

<span id="page-52-4"></span>**[TPS\_SECXT\_01029] Definition of timestamp support for an [IdsmInstance](#page-50-0)**

[IdsmInstance](#page-50-0) shall add no timestamp to the QSEv messages.c

• Any other string defines a proprietary timestamp format.

dThe existence of the attribute [timestampFormat](#page-51-3) of [IdsmInstance](#page-50-0) defines that the [IdsmInstance](#page-50-0) shall add timestamp data to the QSEv messages it sends onto the network. That means, if no attribute [timestampFormat](#page-51-3) is defined, then the

<span id="page-52-5"></span>**[TPS\_SECXT\_01030] Semantics of attribute [IdsmInstance](#page-50-0).[timestampFormat](#page-51-3)**

dThe content of the attribute [timestampFormat](#page-51-3) of [IdsmInstance](#page-50-0) defines the format of the timestamp data that the [IdsmInstance](#page-50-0) shall add to the QSEv messages

• The string AUTOSAR specifies that the AUTOSAR standardized timestamp format shall be used (based on the AUTOSAR Synchronized Time-Base Manager).

Note: A string defining a proprietary timestamp format shall be prefixed by a company-

53 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

IdsCommonElement

Identifiable

IdsmSignatureSupportAp

«atpSplitable»

CryptoDeployment::CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+keySlot 0..1

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

+ cryptoPrimitive: String

+signatureSupportAp 0..1

<span id="page-53-0"></span>**4.7.1.3 Signature Support in QSEv Messages**

add no signature information to the QSEv messages.c

IdsmSignatureSupportCp

«atpSplitable»

ARElement

SecureCommunication::CryptoServiceKey

+ keyGeneration: CryptoServiceKeyGenerationEnum [0..1]

<span id="page-53-2"></span>**[TPS\_SECXT\_01032] Semantics of [IdsmSignatureSupportCp](#page-83-4)**

of signature support for the aggregating [IdsmInstance](#page-50-0):

fines the cryptographic algorithm to be used.

UploadableDesignElement

+signatureSupportCp 0..1

+ algorithmFamily: String [0..1]

+ keyStorageType: String [0..1] + length: PositiveInteger [0..1]

be used for configuration of signature calculation.

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00016](#page-68-8)

SecureCommunication:: CryptoServicePrimitive + algorithmFamily: String [0..1] + algorithmMode: String [0..1] + algorithmSecondaryFamily: String [0..1]

+authentication 0..1

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00016](#page-68-8)

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

<span id="page-53-1"></span>**[TPS\_SECXT\_01031] Definition of signature support for an [IdsmInstance](#page-50-0)**

dFor an [IdsmInstance](#page-50-0), the existence of the reference in the role [signatureSup](#page-51-4)[portCp](#page-51-4) (for the Classic Platform) or in the role [signatureSupportAp](#page-51-5) (for the Adaptive Platform) defines that the [IdsmInstance](#page-50-0) shall add signature information (i.e. cryptographic authentication) to the QSEv messages it sends onto the network. That means, if neither of these two reference roles exists, then the [IdsmInstance](#page-50-0) shall

IdsmInstance

ARElement

**Figure 4.14: Modeling overview on signature support for an [IdsmInstance](#page-50-0)**

Depending on whether the [IdsmInstance](#page-50-0) is deployed on the Classic or the Adaptive Platform, either [IdsmSignatureSupportCp](#page-83-4) or [IdsmSignatureSupportAp](#page-83-3) shall

dFor the Classic Platform, [IdsmSignatureSupportCp](#page-83-4) represents the configuration

54 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

• The reference in the role [authentication](#page-84-1) to [CryptoServicePrimitive](#page-78-1) de-

UploadableDesignElement

+cryptoServiceKey 0..1

• The reference in the role [cryptoServiceKey](#page-84-2) to [CryptoServiceKey](#page-77-0) defines

dFor the Adaptive Platform, [IdsmSignatureSupportAp](#page-83-3) represents the configuration

• The attribute [cryptoPrimitive](#page-83-5) defines the cryptographic algorithm to be used as specified by the Cryptographic Primitives Naming Convention in

• The reference in the role [keySlot](#page-83-6) to [CryptoKeySlot](#page-76-1) defines the cryptographic

<span id="page-54-2"></span>**[constr\_5611] Unambiguous configuration of platform-dependent signature sup-**

dFor the meta-class [IdsmInstance](#page-50-0), either the aggregation of [IdsmSignatureSup](#page-83-4)[portCp](#page-83-4) or of [IdsmSignatureSupportAp](#page-83-3) shall be defined in order to ensure that the

An IdsM instance needs to be configured regarding the security events it shall handle. The Security Extract Template supports this configuration by enabling the identification of all [SecurityEventDefinition](#page-16-1)s that are applicable to an [IdsmIn-](#page-50-0)

All [SecurityEventDefinition](#page-16-1)s that need to be configured for a specific [IdsmIn](#page-50-0)[stance](#page-50-0) shall be identified by the relations of an [IdsmInstance](#page-50-0) to the following de-

• [SecurityEventContextMappingFunctionalCluster](#page-45-0) for Adaptive Plat-

• [SecurityEventContextMappingCommConnector](#page-47-1) for both Classic and

55 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

platform-dependent signature support is unambiguously configured.c

<span id="page-54-0"></span>**4.7.2 Association of Security Events with an IdsM Instance**

rived concrete meta-classes of [SecurityEventContextMapping](#page-33-0):

• [SecurityEventContextMappingBswModule](#page-43-0) for Classic Platform

<span id="page-54-1"></span>**[TPS\_SECXT\_01033] Semantics of [IdsmSignatureSupportAp](#page-83-3)**

of signature support for the aggregating [IdsmInstance](#page-50-0):

the cryptographic key to be used.

*Upstream requirements:* [RS\\_SECXT\\_00016](#page-68-8)

*Status:* DRAFT

c

c

[\[8\]](#page-5-7).

*Status:* DRAFT

[stance](#page-50-0).

form

Adaptive Platforms

key to be used.

**port for an [IdsmInstance](#page-50-0)**

• [SecurityEventContextMappingApplication](#page-48-0) for both Classic and Adap-

<span id="page-55-0"></span>**[TPS\_SECXT\_01034] Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0) through [SecurityEventContextMappingBswModule](#page-43-0) on CP**

dFor all [SecurityEventContextMappingBswModule](#page-43-0) on the Classic Platform referencing in the role [idsmInstance](#page-33-1) the same [IdsmInstance](#page-50-0), the collection of all [SecurityEventDefinition](#page-16-1)s referenced by their respective [SecurityEventCon](#page-35-0)[textProps](#page-35-0) aggregated in the role [mappedSecurityEvent](#page-34-0) shall be configured in

<span id="page-55-1"></span>**[TPS\_SECXT\_01035] Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0) through [SecurityEventContextMappingFunctionalCluster](#page-45-0)**

dFor all [SecurityEventContextMappingFunctionalCluster](#page-45-0) on the Adaptive Platform referencing in the role [idsmInstance](#page-33-1) the same [IdsmInstance](#page-50-0), the collection of all [SecurityEventDefinition](#page-16-1)s referenced by their respective [Securi](#page-35-0)[tyEventContextProps](#page-35-0) aggregated in the role [mappedSecurityEvent](#page-34-0) shall be

<span id="page-55-2"></span>**[TPS\_SECXT\_01036] Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0) through [SecurityEventContextMappingCommConnector](#page-47-1)**

dFor all [SecurityEventContextMappingCommConnector](#page-47-1) referencing in the role [idsmInstance](#page-33-1) the same [IdsmInstance](#page-50-0), the collection of all [SecurityEvent-](#page-16-1)[Definition](#page-16-1)s referenced by their respective [SecurityEventContextProps](#page-35-0) aggregated in the role [mappedSecurityEvent](#page-34-0) shall be configured in and thus handled

<span id="page-55-3"></span>**[TPS\_SECXT\_01037] Association of [SecurityEventDefinition](#page-16-1)s with an**

dFor all [SecurityEventContextMappingApplication](#page-48-0) referencing in the role [idsmInstance](#page-33-1) the same [IdsmInstance](#page-50-0), the collection of all [SecurityEvent-](#page-16-1)[Definition](#page-16-1)s referenced by their respective [SecurityEventContextProps](#page-35-0) aggregated in the role [mappedSecurityEvent](#page-34-0) shall be configured in and thus handled

56 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**[IdsmInstance](#page-50-0) through [SecurityEventContextMappingApplication](#page-48-0)**

tive Platforms

**on AP**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

by this [IdsmInstance](#page-50-0).c

by this [IdsmInstance](#page-50-0).c

*Status:* DRAFT

and thus handled by this [IdsmInstance](#page-50-0).c

*Upstream requirements:* [RS\\_SECXT\\_00004,](#page-67-8) [RS\\_SECXT\\_00008](#page-67-11)

*Upstream requirements:* [RS\\_SECXT\\_00004,](#page-67-8) [RS\\_SECXT\\_00008](#page-67-11)

configured in and thus handled by this [IdsmInstance](#page-50-0).c

*Upstream requirements:* [RS\\_SECXT\\_00004,](#page-67-8) [RS\\_SECXT\\_00005](#page-67-12)

*Upstream requirements:* [RS\\_SECXT\\_00004,](#page-67-8) [RS\\_SECXT\\_00021](#page-68-4)

<span id="page-56-0"></span>**4.7.3 Network Configuration of an IdsM instance**

of an IdsM instance is handled differently in both platforms.

<span id="page-56-1"></span>**4.7.3.1 IdsM Network Configuration on Classic Platform**

network addressed to the correct receiver entity.

**ration for an [IdsmInstance](#page-50-0)**

is unambiguously defined.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00017](#page-68-9)

port protocol while the other one shall be not.c

these [GeneralPurposeIPdu](#page-79-0)s with category="IDS".

*Status:* DRAFT

work.

The network configuration of an IdsM instance defines how the IdsM communicates with the AUTOSAR communication stack in order to send QSEv messages onto the

Due to the different nature of Classic and Adaptive Platform, the network configuration

<span id="page-56-3"></span>**[constr\_5612] Unambiguous definition of platform-dependent network configu-**

dFor the meta-class [IdsmInstance](#page-50-0), either the configuration of one [Gener](#page-79-0)[alPurposeIPdu](#page-79-0) with category="IDS" (for the Classic Platform as specified in [\[TPS\\_SECXT\\_01038\]](#page-56-2)) or the network configuration through the reference [idsmMod](#page-51-2)[uleInstantiation](#page-51-2) (for the Adaptive Platform as specified in [\[TPS\\_SECXT\\_01039\]](#page-57-1) shall be defined in order to ensure that the platform-dependent network configuration

An [IdsmInstance](#page-50-0) deployed on a specific [EcuInstance](#page-78-0) uses a [GeneralPurpo](#page-79-0)[seIPdu](#page-79-0) to communicate with the PduR and thus send QSEv messages onto the net-

dOn the Classic Platform, the network configuration of an [IdsmInstance](#page-50-0) is defined implicitly by two [GeneralPurposeIPdu](#page-79-0)s with category="IDS" on the same [EcuInstance](#page-78-0) on which the [IdsmInstance](#page-50-0) is deployed. One of these two [Gener](#page-79-0)[alPurposeIPdu](#page-79-0) with category="IDS" shall also be configured for use by a trans-

Please refer to the System Template [\[3\]](#page-5-2) for more information and constraints on

57 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-56-2"></span>**[TPS\_SECXT\_01038] Network configuration of an [IdsmInstance](#page-50-0) on CP**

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

) "\*+

+ pduCollectionSemantics: PduCollectionSemanticsEnum [0..1] + pduCollectionTrigger: PduCollectionTriggerEnum [0..1]

+ udpChecksumHandling: UdpChecksumCalculationEnum [0..1]

+ differentiatedServiceField: PositiveInteger [0..1]

+staticSocketConnection 0..\*

+ flowLabel: PositiveInteger [0..1] + pathMtuDiscoveryEnabled: Boolean [0..1] + pduCollectionMaxBufferSize: PositiveInteger [0..1] + pduCollectionTimeout: TimeValue [0..1]

+ headerId: PositiveInteger [0..1] + pduCollectionPduTimeout: TimeValue [0..1]

 

+ ttl: PositiveInteger [0..1]

**Figure 4.15: Modeling overview of the network configuration of an [IdsmInstance](#page-50-0) on**

For the Adaptive Platform, the deployment of an [IdsmInstance](#page-50-0) on a specific Machine is defined by [IdsmModuleInstantiation](#page-82-1) as part of the deployment section

dOn the Adaptive Platform, the network configuration of an [IdsmInstance](#page-50-0) shall be defined through the reference of [PlatformModuleEthernetEndpointConfigu](#page-84-3)[ration](#page-84-3) in the role [networkInterface](#page-82-2) by the [IdsmModuleInstantiation](#page-82-1) which in turn is referenced by the [IdsmInstance](#page-50-0) in the role [idsmModuleInstantia-](#page-51-2)

58 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-57-1"></span>**[TPS\_SECXT\_01039] Network configuration of an [IdsmInstance](#page-50-0) on AP**

Identifiable

IdsmInstance

%&- ' \$ 

\$(-

,\$-

 -

-

 

 

 -#\$

 - -

Identifiable

+pduTriggering 0..1

PduTriggering

FibexElement UploadableDesignElement

+iPdu 0..1

<span id="page-57-0"></span>**4.7.3.2 IdsM Network Configuration on Adaptive Platform**

- 

-

-

! " -

+ idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

GeneralPurposeIPdu

IPdu

**Classic Platform**

of the Manifest [\[4\]](#page-5-3).

[tion](#page-51-2).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00017](#page-68-9)

Pdu + hasDynamicLength: Boolean [0..1] + length: UnlimitedInteger [0..1]

ARElement

PlatformModuleEndpointConfiguration

PlatformModuleEthernetEndpointConfiguration

RemoteEndpointConfiguration + ipv4Address: Ip4AddressString [0..1] + ipv6Address: Ip6AddressString [0..1] + tcpPort: PositiveInteger [0..1] + udpPort: PositiveInteger [0..1]

+remoteConfig 0..\*

IdsCommonElement

<span id="page-58-0"></span>**4.7.4 Block States of an IdsM instance on CP**

<span id="page-58-2"></span>**[TPS\_SECXT\_01048] Definition of [BlockState](#page-59-2)s on CP**

<span id="page-58-1"></span>**[TPS\_SECXT\_01044] Semantics of [BlockState](#page-59-2) on CP**

NonOsModuleInstantiation

+networkInterface 0..\*

IdsPlatformInstantiation

**Figure 4.16: Modeling overview of the network configuration of an [IdsmInstance](#page-50-0) on**

dOn the Classic Platform, when a [SecurityEventStateFilter](#page-23-1) is configured as part of a [SecurityEventFilterChain](#page-20-0), then the [BlockState](#page-59-2)s that are required to represent the state machine that controls the [SecurityEventStateFilter](#page-23-1) shall be defined and aggregated by the [IdsmInstance](#page-50-0) which is mapped to the [Securi](#page-20-0)[tyEventFilterChain](#page-20-0). The [BlockState](#page-59-2) shall be identified by its name defined as

Note: Since the [BlockState](#page-59-2)s are named and identified using their respective [short-](#page-85-3)[Name](#page-85-3)s, the uniqueness of their naming within an [IdsmInstance](#page-50-0) is inherently given.

dOn the Classic Platform, a [BlockState](#page-59-2) referenced in the role [blockIfS](#page-23-2)[tateActiveCp](#page-23-2) by a [SecurityEventStateFilter](#page-23-1) indicates to this [Securi](#page-23-1)[tyEventStateFilter](#page-23-1) to discard the reported [SecurityEventDefinition](#page-16-1) when

59 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

IdsmModuleInstantiation

«atpSplitable»

IdsmInstance + idsmInstanceId: PositiveInteger [0..1] + timestampFormat: String [0..1]

+idsmModuleInstantiation 0..1

**Adaptive Platform**

its [shortName](#page-85-3).c

*Status:* DRAFT

*Status:* DRAFT

[BlockState](#page-59-2) is currently active.c

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

*Upstream requirements:* [RS\\_SECXT\\_00002](#page-67-5)

**[constr\_5614] Upper bound for multiplicity of [BlockState](#page-59-2)s aggregated by**

dFor the meta-class [IdsmInstance](#page-50-0), the maximum number of aggregated [Block-](#page-59-2)

Note: The [BlockState](#page-59-2) that is currently active within an [IdsmInstance](#page-50-0) controls whether a [SecurityEventStateFilter](#page-23-1) passes or blocks a reported security event. The logic of the state machine that indicates the [IdsmInstance](#page-50-0)'s active block state needs to be implemented by the Basic Software Mode Manager (BswM) as arbi-

*Note* This meta-class defines a block state that is part of the collection of block states belonging to a specific

**Table 4.20: BlockState**

Some security event context data transport the identification of modeled artifacts using

One example is the identification of a specific [CanCommunicationConnector](#page-75-1) representing one (of potentially many) CAN networks connected to an ECU. If it is important for the security event to identify which [CanCommunicationConnector](#page-75-1) caused the security event to happen, then one [SecurityEventContextDataElement](#page-86-1) will be

At the point in time when a specific security event is reported to the Security Operation Center (SOC) the analysts will need to understand the relation between the numerical encoding ([id](#page-63-0)) and the actual model element which corresponds to that [id](#page-63-0). In the example of the [CanCommunicationConnector](#page-75-1) it can be determined on which physical

60 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-59-2"></span>IdsmInstance. The IdsM shall discard any reported security event that is mapped to a filter chain containing a SecurityEventStateFilter that references the block state which is currently active in the IdsM.

**[IdsmInstance](#page-50-0)** *Status:* DRAFT

tration rules according to [\[9\]](#page-5-8).

*Class* **BlockState**

an numerical encoding.

Please also refer to Ch. [4.4.2.1.](#page-23-0)

*Aggregated by* [IdsmInstance](#page-50-0)[.blockState](#page-50-1)

<span id="page-59-0"></span>**4.8 Reporting Security Events**

defined to transport this id information.

[State](#page-59-2)s in the role [blockState](#page-50-1) shall be 16.c

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-59-1"></span>**4.8.1 Security Event Context Data Identification**

CAN network the cause of the security event happened.

*Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

IdsMapping

Identifiable

SecurityEventContextMapping

SecurityEventContextProps

«atpVariation,atpSplitable»

SecurityEventReportingModeEnum [0..1] + persistentStorage: Boolean [0..1] + sensorInstanceId: PositiveInteger [0..1] + severity: PositiveInteger [0..1]

SecurityEventReportInstanceValue

IdsCommonElement

Identifiable AtpFeature

«instanceRef,atpUriDef» +object 0..1

+ defaultReportingMode:

+mappedSecurityEvent 0..\*

+ id: PositiveInteger [0..1]

Referrable «atpIdentityContrib... + shortName: Identifier

«atpUriDef» +flatObject 0..1

<span id="page-60-0"></span>**[TPS\_SECXT\_03000] Identification of security event context data**

dThe usage of context data for security events, formalized by meta-class [Securi](#page-86-1)[tyEventContextDataElement](#page-86-1) allows an identification of some context data ele-

The identification of the context data element can be explicitly modeled by means of the reference in the role [SecurityEventReportInstanceValue](#page-62-0).[context-](#page-62-1)[DataElementIdentification](#page-62-1) to [SecurityEventContextDataElement](#page-86-1) that in turn refers to its corresponding [SecurityEventReportInstanceDefinition](#page-65-0) in

The model structure described in [\[TPS\\_SECXT\\_03000\]](#page-60-0) is depicted in [Figure](#page-60-1) [4.17.](#page-60-1) Please note that the diagram has intentionally been organized to show the distinction

• model elements that could be used to create standardized content on M1 level

Standardizable model elements Project-specific model elements

«atpVariation,atpSplitable»

<span id="page-60-1"></span>**Figure 4.17: Specification of context data identification**

61 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

«atpVariation,atpSplitable»

*Status:* DRAFT

between

and

IdsCommonElement SecurityEventDefinition + id: PositiveInteger [0..1]

SecurityEventContextDataDefinition + version: PositiveInteger [0..1]

IdsCommonElement

IdsCommonElement

0..1 +securityEventReportInstanceDefinition

0..1

Identifiable

SecurityEventReportInstanceDefinition + contextTypeList: String [0..\*] {ordered} + targetType: String [0..1]

SecurityEventContextDataElement + maxLength: PositiveInteger [0..1]

«atpVariation,atpSplitable»

{ordered}

+contextDataElement 0..\*

+securityEventContextDataDefinition «atpVariation,atpSplitable» 0..\*

«atpSplitable»

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

ments in terms of its origin in the AUTOSAR model.

the role [securityEventReportInstanceDefinition](#page-86-5).c

• model elements that are project-specific on M1 level.

+securityEvent 0..1

+contextDataElementIdentification

The order of the collection [SecurityEventContextDataDefinition](#page-85-2).[context-](#page-86-6)[DataElement](#page-86-6) is significant, hence the qualification as ordered in the modeling of

<span id="page-61-1"></span>**[TPS\_SECXT\_03001] Semantics of meta-class [SecurityEventReportIn-](#page-62-0)**

dMeta-class [SecurityEventReportInstanceValue](#page-62-0) contributes an identification to the context data element by means of the attribute [id](#page-63-0). In addition, two alternative ways of referencing the **actual** model element that is represented by the context

• The reference in the role [flatObject](#page-62-2) can be used to refer to model elements for which a *flat reference* is applicable. An example for this kind of referenced

• The instanceRef in the role [object](#page-63-1) can be used to refer to model elements for which the knowledge of the context is required. An example for this kind of

The usage of the references [SecurityEventReportInstanceValue](#page-62-0).[flatObject](#page-62-2) and [SecurityEventReportInstanceValue](#page-62-0).[object](#page-63-1) is mutually exclusive, as ex-

<span id="page-61-0"></span>**[constr\_12000] Usage of references in the context of [SecurityEventReportIn-](#page-62-0)**

dWithin each [SecurityEventReportInstanceValue](#page-62-0), exactly one of the refer-

62 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

object could be an [CanCommunicationConnector](#page-75-1).

referenced object could be a [PortPrototype](#page-85-0).

the aggregation.

**[stanceValue](#page-62-0)**

c

*Status:* DRAFT

data element value are defined:

plained in [\[constr\\_12000\]](#page-61-0).

**[stanceValue](#page-62-0)**

*Status:* DRAFT

ences in the role

• [object](#page-63-1)

shall exist.c

• [flatObject](#page-62-2)

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

<span id="page-62-3"></span>**[TPS\_SECXT\_03002] Semantics of the reference in the role [SecurityEventRe-](#page-62-0)**

dThe existence of the reference [SecurityEventReportInstanceValue](#page-62-0).[con](#page-62-1)[textDataElementIdentification](#page-62-1) implies that the affected [SecurityEventRe](#page-62-0)[portInstanceValue](#page-62-0).[id](#page-63-0) can be used as the concrete identification of the referenced

This obviously means that the [SecurityEventContextDataElement](#page-86-1) has no directly accessible information about the possible identification it can take. This information can only be retrieved by searching the model for [SecurityEventReportIn](#page-62-0)[stanceValue](#page-62-0) that reference the respective [SecurityEventContextDataEle-](#page-86-1)

The direction of the reference is also motivated by the fact that it reaches from a projectspecific model element to a model element that can be standardized on the M1 level. A reference in the other direction would significantly counter the chance to standardize

It is of course possible that several [SecurityEventReportInstanceValue](#page-62-0)s refer to the same [SecurityEventContextDataElement](#page-86-1), which means that the value transmitted for this [SecurityEventContextDataElement](#page-86-1) can take one of the [id](#page-63-0)s

*Note* This class shall be used to provide information for the identification of security-event context data on the

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-62-2"></span>flatObject [Referrable](#page-85-1) 0..1 ref This reference shall be used if the referenced object can

5

63 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

0..1 ref This reference contributes to the identification of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

directly be referenced using a flat reference.

atp.Splitkey=contextDataElementIdentification.security EventContextDataElement, contextDataElement Identification.variationPoint.shortLabel

context data element.

atp.Status=candidate

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

**Tags:**

of the referencing [SecurityEventReportInstanceValue](#page-62-0)s at run-time.

atp.recommendedPackage=SecurityEventReportInstanceValues

**[portInstanceValue](#page-62-0).[contextDataElementIdentification](#page-62-1)**

*Status:* DRAFT

[ment](#page-86-1).

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

[SecurityEventContextDataElement](#page-86-1).

a [SecurityEventContextDataElement](#page-86-1).c

*Class* **SecurityEventReportInstanceValue**

atp.Status=candidate

<span id="page-62-1"></span>[SecurityEventContext](#page-86-1) [DataElement](#page-86-1)

<span id="page-62-0"></span>value side. **Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

contextData Element Identification

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

identification of the context data element.

can only be identified by an instanceRef.

**InstanceRef implemented by:** [AnyInstanceRef](#page-63-2)

**Tags:** atp.Status=candidate

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

4

<span id="page-63-0"></span>id PositiveInteger 0..1 attr This attribute represents the numerical value used for the

<span id="page-63-1"></span>object AtpFeature 0..1 iref This reference shall be used of the target of the reference

**Table 4.21: SecurityEventReportInstanceValue**

<span id="page-63-3"></span>**[constr\_12001] Existence of attribute [SecurityEventReportInstanceValue](#page-62-0)[.](#page-63-0)**

In "normal" cases, instanceRefs are modeled for a specific purpose and therefore only work if the intended purpose applies. But in the case of the instanceRef in the role [SecurityEventReportInstanceValue](#page-62-0).[object](#page-63-1), the creation of a **strict** modeling for a specific purpose is not possible because there is **only one instanceRef for each**

As a consequence, the role [object](#page-63-1) needs to be very flexible and this requirement can

only be fulfilled by one specific kind of instanceRef, the [AnyInstanceRef](#page-63-2).

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

<span id="page-63-2"></span>instance ref. Refer to the superclass notes for more details.

target AtpFeature 1 ref This is the target of the instance ref.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

*Aggregated by* ApmcInstanceReferenceValue.value, ApmcUpstreamDocInstanceReferenceValue.value, ApmcUri

base AtpClassifier 1 ref This is the base from which navigation path begins.

**Table 4.22: AnyInstanceRef**

Deployments of the [AnyInstanceRef](#page-63-2) in the AUTOSAR meta-model are typically accompanied by a semi-formal description of the concrete instanceRef that is intended

64 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

InstanceReferenceValue.value, Collection.collectedInstance, Collection.sourceInstance, Documentation Context.feature, EcucInstanceReferenceValue.value, FlatInstanceDescriptor.ecuExtractReference, Flat InstanceDescriptor.upstreamReference, RptContainer.byPassPoint, RptHook.rptArHook, [SecurityEvent](#page-62-0) [ReportInstanceValue.](#page-62-0)[object,](#page-63-1) ViewMap.firstElementInstance, ViewMap.secondElementInstance

AtpFeature \* ref This is one step in the navigation path specified by the instance ref.

**Stereotypes:** atpDerived

dFor each [SecurityEventReportInstanceValue](#page-62-0), attribute [id](#page-63-0) shall exist.c

*Class* **SecurityEventReportInstanceValue**

**[id](#page-63-0)**

*Status:* DRAFT

**possible case**.

contextElement (ordered)

for the specific purpose.

*Class* **AnyInstanceRef**

*Base ARObject*, *AtpInstanceRef*

*Attribute Type Mult. Kind Note*

<span id="page-64-0"></span>**[TPS\_SECXT\_03003] Specifying the sequence of context elements in attribute**

dA convention for the semi-formal description of the concrete structural requirements to the usage of the [AnyInstanceRef](#page-63-2) has already been established in [TPS\_ECUC\_- 02083] [\[10\]](#page-5-9). This convention will be taken over in a modified way for the usage within

Instead of just one string that describes the whole collection of context elements, the [contextTypeList](#page-65-1) holds an ordered collection of strings where each element of the

The first element of the collection represents the first context element, and so on. Indications for the multiple occurrence of a context element is indicated by adding a '\*'

<span id="page-64-1"></span>**[TPS\_SECXT\_03004] Semantics of meta-class [SecurityEventReportIn-](#page-65-0)**

dMeta-class [SecurityEventReportInstanceDefinition](#page-65-0) represents the oppor-

• the type of model element that shall become a target of a reference within the

• the structure of the application of an [AnyInstanceRef](#page-63-2) according to

In other words, the existence of [SecurityEventReportInstanceDefinition](#page-65-0) represents a contract for the creation of a [SecurityEventReportInstanceValue](#page-62-0), i.e. the types of the model elements referenced from the [SecurityEventReportIn](#page-62-0)[stanceValue](#page-62-0) shall match the definition done in the context of the [SecurityEven-](#page-65-0)

The contract is applied to a [SecurityEventContextDataElement](#page-86-1) by referencing a [SecurityEventReportInstanceDefinition](#page-65-0) in the role [SecurityEventCon-](#page-86-1)

For example, if a given [SecurityEventReportInstanceDefinition](#page-65-0) sets the attribute [targetType](#page-65-2) to the value CAN-COMMUNICATION-CONNECTOR, the expectation is that a [SecurityEventReportInstanceValue](#page-62-0) that references the [Securi](#page-65-0)[tyEventReportInstanceDefinition](#page-65-0) in the role [contextDataElementIden](#page-62-1)[tification](#page-62-1) will refer to a [CanCommunicationConnector](#page-75-1) in the role [flatObject](#page-62-2).

65 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

to the name of the context element, e.g. SW-COMPONENT-PROTOTYPE\*.c

[\[TPS\\_SECXT\\_03003\]](#page-64-0) in the attribute [contextTypeList](#page-65-1).

[textDataElement](#page-86-1).[securityEventReportInstanceDefinition](#page-86-5).c

**[SecurityEventReportInstanceDefinition](#page-65-0).[contextTypeList](#page-65-1)**

*Status:* DRAFT

the attribute [contextTypeList](#page-65-1).

**[stanceDefinition](#page-65-0)**

tunity to specify

*Status:* DRAFT

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

collection represents one context element.

*Upstream requirements:* [RS\\_SECXT\\_00009](#page-67-9)

attribute [targetType](#page-65-2) and

[tReportInstanceDefinition](#page-65-0).

An AUTOSAR tool can check whether this expectation is fulfilled. But since the contract is based on filling in the value of a string attribute, there is no way to enforce this

*Note* This class shall be used to provide definition-level information for the identification of security-event

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-65-2"></span>targetType String 0..1 attr This attribute shall only be used for the case that an

**Table 4.23: SecurityEventReportInstanceDefinition**

<span id="page-65-3"></span>**[constr\_12002] Existence of attribute [SecurityEventReportInstanceDefini-](#page-65-0)**

dFor each [SecurityEventReportInstanceDefinition](#page-65-0), the attribute [target-](#page-65-2)

Obviously, the attribute [SecurityEventReportInstanceDefinition](#page-65-0).[context-](#page-65-1)

Please find the sketch of a small example for how to use [SecurityEventReportIn](#page-65-0)[stanceDefinition](#page-65-0) and [SecurityEventReportInstanceValue](#page-62-0) in [Figure](#page-66-0) [4.18.](#page-66-0)

In this example, a security event shall be reported that carries the modelled identifica-

A [SecurityEventContextDataElement](#page-86-1) may be associated with a run-time information that is not affiliated with an existing model element. In this case the reference in the role [SecurityEventContextDataElement](#page-86-1).[securityEventRe](#page-86-5)[portInstanceDefinition](#page-86-5) does not exist and it is consequently not allowed that the [SecurityEventContextDataElement](#page-86-1) is referenced from a [SecurityEventRe-](#page-62-0)

66 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

tion of a [CanCommunicationConnector](#page-75-1). Possible values are '1' and '2'.

[portInstanceValue](#page-62-0). This restriction is formalized in [\[constr\\_12003\]](#page-66-1).

<span id="page-65-1"></span>String \* attr This attribute shall only be used for the case that an

the instanceRef.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

<span id="page-65-0"></span>instanceRef is required. The attribute identifies the ordered collection of the type of context elements within

the target element within the instanceRef.

instanceRef is required. The attribute identifies the type of

atp.recommendedPackage=SecurityEventReportInstanceDefinitions

contract on M2 level by means of a constraint.

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

[TypeList](#page-65-1) is only needed if an instanceRef is involved.

*Class* **SecurityEventReportInstanceDefinition**

atp.Status=candidate

context data. **Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

contextTypeList (ordered)

**[tion](#page-65-0).[targetType](#page-65-2)**

*Status:* DRAFT

[Type](#page-65-2) shall exist.c

CanCommunication-Connector *CanBody*

SystemModel

CanCommunication-Connector *CanChassis*

<span id="page-66-1"></span>**[constr\_12003] Existence of reference [SecurityEventReportInstanceValue](#page-62-0)[.](#page-62-1)**

dIn the context of a [SecurityEventContextDataElement](#page-86-1), if the reference in the role [SecurityEventContextDataElement](#page-86-1).[securityEventReportIn](#page-86-5)[stanceDefinition](#page-86-5) does not exist, then the [SecurityEventContextDataEle](#page-86-1)[ment](#page-86-1) shall not be referenced in the role [SecurityEventReportInstanceValue](#page-62-0)[.](#page-62-1)

> SecurityEventReport-InstanceValue *id*=*1*

SecurityEventReport-InstanceValue *id*=*2*

**Figure 4.18: Example usage of [SecurityEventReportInstanceDefinition](#page-65-0) and [Se-](#page-62-0)**

67 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

SecurityEventReportInstanceDefinition *targetType*= "*CAN-COMMUNICATION-CONNECTOR*"

**[contextDataElementIdentification](#page-62-1)**

[contextDataElementIdentification](#page-62-1).c

SecurityEvent-Definition *id=xyz*

SecurityEventContext-DataDefinition *version = 1*

SecurityEventContext-DataElement *ControllerId*

> <span id="page-66-0"></span>SwDataDefProps *uint8*

**[curityEventReportInstanceValue](#page-62-0)**

*Status:* DRAFT

[\[TPS\\_SECXT\\_01002\]](#page-17-2) [\[TPS\\_SECXT\\_01003\]](#page-17-3) [\[TPS\\_SECXT\\_01004\]](#page-18-1) [\[TPS\\_SECXT\\_01040\]](#page-34-1)

[\[TPS\\_SECXT\\_01008\]](#page-21-6) [\[TPS\\_SECXT\\_01009\]](#page-24-4) [\[TPS\\_SECXT\\_01010\]](#page-25-4) [\[TPS\\_SECXT\\_01011\]](#page-25-5) [\[TPS\\_SECXT\\_01012\]](#page-26-2) [\[TPS\\_SECXT\\_01013\]](#page-27-5) [\[TPS\\_SECXT\\_01019\]](#page-43-1) [\[TPS\\_SECXT\\_01021\]](#page-44-2) [\[TPS\\_SECXT\\_01023\]](#page-46-1) [\[TPS\\_SECXT\\_01025\]](#page-47-3) [\[TPS\\_SECXT\\_01044\]](#page-58-1) [\[TPS\\_SECXT\\_01045\]](#page-23-4) [\[TPS\\_SECXT\\_01046\]](#page-24-5) [\[TPS\\_SECXT\\_01048\]](#page-58-2)

[\[TPS\\_SECXT\\_01014\]](#page-28-2) [\[TPS\\_SECXT\\_01015\]](#page-29-4)

[\[TPS\\_SECXT\\_01016\]](#page-32-2) [\[TPS\\_SECXT\\_01034\]](#page-55-0) [\[TPS\\_SECXT\\_01035\]](#page-55-1) [\[TPS\\_SECXT\\_01036\]](#page-55-2) [\[TPS\\_SECXT\\_01037\]](#page-55-3) [\[TPS\\_SECXT\\_01040\]](#page-34-1)

[\[TPS\\_SECXT\\_01022\]](#page-46-2) [\[TPS\\_SECXT\\_01023\]](#page-46-1)

[\[TPS\\_SECXT\\_01013\]](#page-27-5) [\[TPS\\_SECXT\\_01017\]](#page-40-2)

[\[TPS\\_SECXT\\_01018\]](#page-42-3) [\[TPS\\_SECXT\\_01019\]](#page-43-1) [\[TPS\\_SECXT\\_01020\]](#page-44-3) [\[TPS\\_SECXT\\_01021\]](#page-44-2) [\[TPS\\_SECXT\\_01034\]](#page-55-0) [\[TPS\\_SECXT\\_01035\]](#page-55-1)

[\[TPS\\_SECXT\\_01005\]](#page-36-5) [\[TPS\\_SECXT\\_03000\]](#page-60-0) [\[TPS\\_SECXT\\_03001\]](#page-61-1) [\[TPS\\_SECXT\\_03002\]](#page-62-3) [\[TPS\\_SECXT\\_03003\]](#page-64-0) [\[TPS\\_SECXT\\_03004\]](#page-64-1) [\[TPS\\_SECXT\\_04000\]](#page-37-0) [\[TPS\\_SECXT\\_04001\]](#page-37-1) [\[TPS\\_SECXT\\_04002\]](#page-37-2) [\[TPS\\_SECXT\\_04003\]](#page-37-3) [\[TPS\\_SECXT\\_04004\]](#page-38-0) [\[TPS\\_SECXT\\_04005\]](#page-38-1) [\[TPS\\_SECXT\\_04006\]](#page-38-2) [\[TPS\\_SECXT\\_04007\]](#page-38-3)

[\[TPS\\_SECXT\\_01036\]](#page-55-2)

[\[TPS\\_SECXT\\_01041\]](#page-41-1)

[\[TPS\\_SECXT\\_01026\]](#page-49-1)

[\[TPS\\_SECXT\\_01043\]](#page-15-3)

[\[TPS\\_SECXT\\_02000\]](#page-19-3)

5

68 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-67-0"></span>**A Reference Material**

<span id="page-67-1"></span>**A.1 Requirements Tracing**

<span id="page-67-7"></span>**[RS\_SECXT\_00003]** Limitation Filtering for Security Events

<span id="page-67-8"></span>**[RS\_SECXT\_00004]** Association of Security Event with an ECU/Machine

<span id="page-67-12"></span>**[RS\_SECXT\_00005]** Association of Security Event with a

<span id="page-67-10"></span>**[RS\_SECXT\_00006]** Support the Persistent Storage of

<span id="page-67-6"></span>**[RS\_SECXT\_00007]** Definition of Default Reporting Modes for Security Events

<span id="page-67-11"></span>**[RS\_SECXT\_00008]** Association of Security Event with a Platform Module

<span id="page-67-9"></span>**[RS\_SECXT\_00009]** Support optional Context Data for

<span id="page-67-13"></span>**[RS\_SECXT\_00010]** Derivation of related ECU-C

<span id="page-67-2"></span>**[RS\_SECXT\_00011]** Specification of AUTOSAR

<span id="page-67-4"></span>**[RS\_SECXT\_00012]** Pre-Qualification Provision for

Communication Bus

Security Events

Security Events

parameters

Security Events

Standardized Security Events

**Requirement Description Satisfied by**

quirements document [\[11\]](#page-5-10).

a given requirement.

This chapter contains some relevant reference material for this specification.

Requirements against this document are exclusively stated in the corresponding re-

This section references the requirements specified in the corresponding requirements document [\[11\]](#page-5-10) and provides information about individual specification items that fulfill

<span id="page-67-3"></span>**[RS\_SECXT\_00001]** Definition of Security Events [\[TPS\\_SECXT\\_01000\]](#page-17-1) [\[TPS\\_SECXT\\_01001\]](#page-16-5)

<span id="page-67-5"></span>**[RS\_SECXT\_00002]** Filter Chains for Security Events [\[TPS\\_SECXT\\_01006\]](#page-19-2) [\[TPS\\_SECXT\\_01007\]](#page-20-2)

[\[TPS\\_SECXT\\_01026\]](#page-49-1) [\[TPS\\_SECXT\\_01027\]](#page-49-2)

[\[TPS\\_SECXT\\_01031\]](#page-53-1) [\[TPS\\_SECXT\\_01032\]](#page-53-2)

[\[TPS\\_SECXT\\_01038\]](#page-56-2) [\[TPS\\_SECXT\\_01039\]](#page-57-1)

[\[TPS\\_SECXT\\_01024\]](#page-47-4) [\[TPS\\_SECXT\\_01025\]](#page-47-3)

[\[TPS\\_SECXT\\_01028\]](#page-52-3)

[\[TPS\\_SECXT\\_01029\]](#page-52-4)

[\[TPS\\_SECXT\\_01033\]](#page-54-1)

[\[TPS\\_SECXT\\_01042\]](#page-42-4)

[\[TPS\\_SECXT\\_01043\]](#page-15-3)

[\[TPS\\_SECXT\\_01043\]](#page-15-3)

[\[TPS\\_SECXT\\_01037\]](#page-55-3)

[\[TPS\\_SECXT\\_01047\]](#page-42-5)

4

**Table A.1: Requirements Tracing**

69 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**Requirement Description Satisfied by**

<span id="page-68-7"></span>**[RS\_SECXT\_00015]** Configuration of Timestamp Format [\[TPS\\_SECXT\\_01030\]](#page-52-5)

Authentication Provisioning for Security Event Messages

at Mapping of Security Events

exchange of Security Extract

<span id="page-68-5"></span>**[RS\_SECXT\_00013]** Optional Configuration of IdsM Instances

<span id="page-68-8"></span>**[RS\_SECXT\_00016]** Optional Configuration of

<span id="page-68-6"></span>**[RS\_SECXT\_00014]** Optional Configuration of Timestamp Provisioning

<span id="page-68-9"></span>**[RS\_SECXT\_00017]** Association of Network Configuration

<span id="page-68-2"></span>**[RS\_SECXT\_00018]** Support definition of Severity Levels

<span id="page-68-0"></span>**[RS\_SECXT\_00019]** Support definition of IDS scope and

definitions

<span id="page-68-4"></span>**[RS\_SECXT\_00021]** Association of Security Event with an Application

<span id="page-68-3"></span>**[RS\_SECXT\_00023]** Definition of Security Sensor ID for a Security Event

<span id="page-68-1"></span>**[RS\_SECXT\_00020]** Support partial and complete

to an IdsM Instance

system boundaries

This chapter provides some examples for the modeling of model elements discussed

<span id="page-69-1"></span>**B.1 Example for modeling of [SecurityEventContextDataDef-](#page-85-2)**

The following two examples are showing the modeling of a [SecurityEventDefi](#page-16-1)[nition](#page-16-1) named CANIF\_SEV\_RX\_ERROR\_DETECTED that references two [Securi-](#page-85-2)

Both [version](#page-86-0)s define two [SecurityEventContextDataElement](#page-86-1)s named *ControllerId* and *CanError*. The [networkRepresentation](#page-86-2)s of *ControllerId* is the same in both [version](#page-86-0)s. The [networkRepresentation](#page-86-2)s of *CanError* defines an enumeration (modeled as a [CompuMethod](#page-76-0) with [category](#page-80-1) TEXTTABLE). In [version](#page-86-0) = 1 the enumeration contains three literals: CAN\_ERROR\_CHECK\_CRC\_FAILED, CAN\_ERROR\_BUS\_LOCK, CAN\_ERROR\_CHECK\_FORM\_FAILED. In [version](#page-86-0) = 2

70 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-69-0"></span>**B Examples**

in the scope of this document.

**[inition](#page-85-2)**

[tyEventContextDataDefinition](#page-85-2)s:

• version = 1 that is showed in [Figure](#page-70-0) [B.1](#page-70-0) and

• version = 2 that is showed in [Figure](#page-71-0) [B.2](#page-71-0)

the enumeration contains only two of those literals.

ContextProps: SecurityEventContextProps

CANIF\_SEV\_RX\_ERROR\_DETECTED: SecurityEventDefinition

CANIF\_SEV\_RX\_ERROR\_DETECTED\_Ver1: SecurityEventContextDataDefinition

:SwDataDefProps :SwDataDefProps

+contextDataElement

CanError: SecurityEventContextDataElement

+securityEvent

uint8: SwBaseType :CompuMethod

+baseType +compuMethod

:CompuScales :Compu

+compuContent

+compuScale

**Figure B.1: Modeling of [SecurityEventContextDataDefinition](#page-85-2) with version = 1**

71 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

category = TEXTTABLE

:CompuScale

shortLabel = CAN\_ERROR\_BUS\_LOCK

upperLimit = 1 lowerLimit = 1

+compuInternalToPhys

id = 20

+securityEventContextDataDefinition

ControllerId: SecurityEventContextDataElement

+networkRepresentation +networkRepresentation

:CompuScale

shortLabel = CAN\_ERROR\_CHECK\_CRC\_FAILED

:CompuScale shortLabel = CAN\_ERROR\_CHECK\_FORM\_FAILED

upperLimit = 1 lowerLimit = 1

+baseType

<span id="page-70-0"></span>upperLimit = 1 lowerLimit = 1

+compuScale

+compuScale

version = 1

+contextDataElement

ContextProps: SecurityEventContextProps

CANIF\_SEV\_RX\_ERROR\_DETECTED: SecurityEventDefinition

CANIF\_SEV\_RX\_ERROR\_DETECTED\_Ver2: SecurityEventContextDataDefinition

:SwDataDefProps :SwDataDefProps

+contextDataElement

+networkRepresentation

+baseType

:CompuScale

shortLabel = CAN\_ERROR\_CHECK\_CRC\_FAILED

:CompuScale shortLabel = CAN\_ERROR\_CHECK\_FORM\_FAILED

CanError: SecurityEventContextDataElement

+securityEvent

uint8: SwBaseType :CompuMethod

:CompuScales :Compu

**Figure B.2: Modeling of [SecurityEventContextDataDefinition](#page-85-2) with version = 2**

72 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

+compuContent

+compuInternalToPhys

+compuMethod

category = TEXTTABLE

id = 20

+securityEventContextDataDefinition

ControllerId: SecurityEventContextDataElement

> upperLimit = 1 lowerLimit = 1

+baseType

+networkRepresentation

+compuScale

+compuScale

<span id="page-71-0"></span>upperLimit = 1 lowerLimit = 1

version = 2

+contextDataElement

<span id="page-72-0"></span>**C Mentioned Class Tables**

<span id="page-72-1"></span>packages of course).

*PackageElement*, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Class* **ARPackage**

*[Referrable](#page-85-1)*

*Aggregated by* [ARPackage](#page-72-2)[.arPackage,](#page-73-2) [AUTOSAR](#page-73-0)[.arPackage](#page-73-3) *Attribute Type Mult. Kind Note*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicabilityInfoSet, *AutosarData*

<span id="page-72-2"></span>**Table C.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*,

5

73 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, ClientId DefinitionSet, Collection, [CompuMethod,](#page-76-0) ConsistencyNeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, [CryptoServiceKey,](#page-77-0) [CryptoServicePrimitive,](#page-78-1) CryptoServiceQueue, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmp Props, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeature SelectionSet, FirewallRule, GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722 TpConnection*, IPSecConfigProps, *[IdsCommonElement](#page-81-0)*, [IdsDesign,](#page-15-1) ImpositionTimeDefinitionGroup, InterpolationRoutineMappingSet, KeywordSet, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAnd TraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMapping Set, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, PortPrototype Blueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, Rapid PrototypingScenario, SdgDef, *SecureComProps*, SignalServiceTranslationPropsSet, SomeipSdClient EventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTiming Config, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponentType*, Sw RecordLayout, SwSystemconst, SwSystemconstantValueSet, System, SystemSignal, SystemSignal Group, *TimingExtension*, TlvDataIdDefinitionSet, TransformationPropsSet, Unit, UnitGroup, *Uploadable*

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

**Table C.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

<span id="page-73-3"></span>arPackage [ARPackage](#page-72-2) \* aggr This is the top level package in an AUTOSAR model.

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

5

74 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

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

<span id="page-73-2"></span>arPackage [ARPackage](#page-72-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-73-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-73-0"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

intended for example to represent disclaimers and legal

4

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table C.3: AUTOSAR**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

notes.

**Tags:** xml.sequenceOffset=20

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

**Table C.4: BaseTypeDirectDefinition**

75 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

MCM systems.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

*Class* **AUTOSAR**

<span id="page-74-1"></span>baseType Encoding

native Declaration

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

<span id="page-74-0"></span>String

BaseTypeEncoding

*Class* **CanCommunicationConnector**

pncWakeupCan

pncWakeupCan IdExtended

pncWakeupCan IdMask

pncWakeup DataMask

Id

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Can::CanTopology

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

*Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Attribute Type Mult. Kind Note*

Connector, UserDefinedCommunicationConnector *Aggregated by* [EcuInstance.](#page-78-0)[connector,](#page-79-1) MachineDesign.communicationConnector

*Base ARObject*, *AbstractCanCommunicationConnector*, *[CommunicationConnector](#page-75-0)*, *[Identifiable](#page-80-0)*,

PositiveInteger 0..1 attr CAN Identifier used to configure the CAN Transceiver for

Boolean 0..1 attr Defines whether pncWakeupCanId and pncWakeupCanId

ID.

PositiveInteger 0..1 attr Bit mask for CAN Identifier used to configure the CAN

PositiveUnlimitedInteger 0..1 attr Bit mask for CAN Payload used to configure the CAN

Connectors are used to describe the bus interfaces of the ECUs and to specify the sending/receiving behavior. Each CommunicationConnector has a reference to exactly one communicationController. Note: Several CommunicationConnectors can be assigned to one PhysicalChannel in the scope of one

pncWakeupDlc PositiveInteger 0..1 attr Data Length of the remote data frame used to configure

<span id="page-75-0"></span>**Table C.5: CanCommunicationConnector**

*Note* The connection between the referencing ECU and the referenced channel via the referenced controller.

*Subclasses AbstractCanCommunicationConnector*, EthernetCommunicationConnector, FlexrayCommunication

<span id="page-75-1"></span>partial network wakeup.

Mask shall be interpreted as extended or standard CAN

the CAN Transceiver for partial network wakeup in Bytes.

Transceiver for partial network wakeup.

Transceiver for partial network wakeup.

0..1 ref Reference to the communication controller. The

reference to the same controller.

filter mask for the Network Management.

same ECUInstance.

Boolean 0..1 attr If this parameter is available and set to true then a

**Table C.6: CommunicationConnector**

76 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

PositiveInteger \* attr Bit mask for NM-Pdu Payload used to configure the NM

CommunicationConnector and referenced

CommunicationController shall be aggregated by the

The communicationController can be referenced by several CommunicationConnector elements. This is important for the FlexRay Bus. FlexRay communicates via two physical channels. But only one controller in an ECU is responsible for both channels. Thus, two connectors (for channel A and for channel B) shall

channel wakeup source shall be created for the Physical Channel referencing this CommunicationConnector.

*Note* CAN bus specific communication connector attributes.

*MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Attribute Type Mult. Kind Note*

*Class CommunicationConnector* (abstract)

ECU Instance.

Controller

commController Communication

createEcu WakeupSource

pncFilterArray Mask (ordered)

*Aggregated by* [EcuInstance.](#page-78-0)[connector,](#page-79-1) MachineDesign.communicationConnector

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

allocateShadow

Copy

compuInternal ToPhys

compuPhysTo Internal

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-76-0"></span>mathematical representation.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-72-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-80-0)*, *Multilanguage*

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-85-1)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-76-1"></span>**Table C.7: CompuMethod**

5

77 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Attribute Type Mult. Kind Note*

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

provided and larger then 0. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:** atp.Status=candidate

Type and cryptoAlgId.

**Tags:** atp.Status=candidate

applicable crypto algorithm.

development of the respective ECU.

0..1 attr This attribute describes how a the specific cryptographic

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

specific value to the crypto key as part of the system description. This value can then be taken for the

4

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-77-0"></span>**Table C.8: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication

**Tags:** atp.recommendedPackage=CryptoDevelopmentKeys

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

algorithmFamily String 0..1 attr This attribute represent the description of the family of the

5

78 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

ValueSpecification 0..1 aggr This aggregation represents the ability to assign a

key is created.

*Note* This meta-class has the ability to represent a crypto key.

*Attribute Type Mult. Kind Note*

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

*Class* **CryptoKeySlot**

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

*Class* **CryptoServiceKey**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

keyGeneration CryptoServiceKey

GenerationEnum

development Value

cryptographic key shall be stored. AUTOSAR reserves specific values for this attributes but it is possible to insert

AES) of crypto algorithm implemented by the crypto

crypto algorithm implemented by the crypto primitive.

secondary family of crypto algorithm implemented by the

The secondary family is needed for the specification of the hash algorithm for a signature check, e.g. using RSA.

custom values as well.

key in bits.

primitive.

crypto primitive.

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

associatedConsumedProvidedServiceInstance

String 0..1 attr This attribute represents a further description of the

**Tags:**

5

79 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

4

length PositiveInteger 0..1 attr This attribute describes the length of the cryptographic

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

algorithmFamily String 0..1 attr This attribute represents a description of the family (e.g.

algorithmMode String 0..1 attr This attribute represents a description of the mode of the

<span id="page-78-0"></span>**Table C.10: CryptoServicePrimitive**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-78-1"></span>**Table C.9: CryptoServiceKey**

keyStorageType String 0..1 attr This attribute describes where the enclosing

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class has the ability to represent a crypto primitive.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=CryptoPrimitives

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

*Element*, *[Referrable](#page-85-1)*

ConsumedProvided ServiceInstanceGroup

*Attribute Type Mult. Kind Note*

reference to an ECU specified with the ECU resource description.

*Class* **CryptoServiceKey**

*Class* **CryptoServicePrimitive**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Class* **EcuInstance**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

algorithm Secondary Family

associated Consumed Provided ServiceInstance Group

IPdu Groups are applicable for which Communication

available channels will be woken up as soon as at least one channel wakeup occurs. If PNCs are configured, then all PNCs will be requested upon a channel wakeup.

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

inter-Ecu Client/Server communication.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

**Tags:** atp.Status=candidate

each time a PNC is requested.

PNC\_PREPARE\_SLEEP.

and in the ERA.

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

PhysicalChannels which have Nm variant set to FULL

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

4

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

Boolean 0..1 attr If this parameter is available and set to true, then all

**Tags:**

**Tags:**

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 0..1 attr If this parameter is available and set to true then all

firewallRule StateDependentFirewall \* ref Firewall rules defined in the context of an EcuInstance.

pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

<span id="page-79-0"></span>**Table C.11: EcuInstance**

*Note* This element is used for AUTOSAR Pdus without attributes that are routed by the PduR. Please note that the category name of such Pdus is standardized in the AUTOSAR System Template.

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*,

**Table C.12: GeneralPurposeIPdu**

80 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*PackageableElement*, *Pdu*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mult. Kind Note* – – – – –

Point.shortLabel

Connector/ ECU.

\* aggr CommunicationControllers of the ECU.

*Class* **EcuInstance**

commController Communication

<span id="page-79-1"></span>connector [Communication](#page-75-0)

*Class* **GeneralPurposeIPdu**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

Controller

[Connector](#page-75-0)

associatedPdur IPduGroup

channel Synchronous Wakeup

pncPrepare SleepTimer

pnc Synchronous Wakeup

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-80-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

81 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-72-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-80-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*[AbstractSecurityEventFilter](#page-21-1)*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, [BlockState,](#page-59-2) *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, ClientServer Operation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *[Communication](#page-75-0) [Connector](#page-75-0)*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, [CryptoKeySlot,](#page-76-1) *CryptoService Mapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, DataTransformation, DdsCp Domain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteral Def, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggering Point, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKay Participant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitch Point, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ResourceConsumption, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, [SecurityEventContextDataElement,](#page-86-1) [SecurityEventContextProps,](#page-35-0) *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronousTrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-81-0"></span>**Table C.13: Identifiable**

*Note* This meta-class represents a common base class for IDS related elements of the Security Extract. It

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement Subclasses [IdsMapping](#page-82-0)*, [IdsmInstance,](#page-50-0) [IdsmProperties,](#page-83-0) [SecurityEventContextDataDefinition,](#page-85-2) [SecurityEvent](#page-16-1)

does not contribute any specific functionality other than the ability to become the target of a reference.

[Definition,](#page-16-1) [SecurityEventFilterChain,](#page-20-0) [SecurityEventReportInstanceDefinition,](#page-65-0) [SecurityEventReport](#page-62-0)

**Table C.14: IdsCommonElement**

82 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

uuid String 0..1 attr The purpose of this attribute is to provide a globally

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

<span id="page-81-1"></span>*Class Identifiable* (abstract) desc [MultiLanguageOverview](#page-84-0) [Paragraph](#page-84-0)

*Class IdsCommonElement* (abstract)

[InstanceValue](#page-62-0)

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Class IdsMapping* (abstract)

*Subclasses [SecurityEventContextMapping](#page-33-0)*

*Class IdsPlatformInstantiation* (abstract)

detection system.

[PlatformModule](#page-84-3) [EthernetEndpoint](#page-84-3) [Configuration](#page-84-3)

**Tags:** atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note* – – – – –

*Class* **IdsmModuleInstantiation**

*Subclasses* [IdsmModuleInstantiation](#page-82-1)

<span id="page-82-2"></span>network Interface **Tags:** atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

<span id="page-82-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class serves as abstract base class for mappings related to an IDS design.

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-82-3"></span>**Table C.15: IdsMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class acts as an abstract base class for platform modules that implement the intrusion

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-80-0)*,

idsTimeBase TimeBaseResource \* ref This reference identifies the applicable time base

<span id="page-82-1"></span>**Table C.16: IdsPlatformInstantiation**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-80-0)*, *[Ids](#page-82-3) [PlatformInstantiation](#page-82-3)*, *MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-85-1)*

**Table C.17: IdsmModuleInstantiation**

83 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Note* This meta-class defines the attributes for the IdsM configuration on a specific machine.

resource.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=idsTimeBase atp.Status=candidate

**Tags:** atp.Status=candidate

\* ref This association contains the network configuration that shall be applied to an instance of an IDS entity.

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-85-1)*

*Class* **IdsmProperties**

<span id="page-83-0"></span>**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Class* **IdsmSignatureSupportAp**

*Aggregated by* [IdsmInstance](#page-50-0)[.signatureSupportAp](#page-51-5)

*Class* **IdsmSignatureSupportCp**

*Aggregated by* [IdsmInstance](#page-50-0)[.signatureSupportCp](#page-51-4)

*Base ARObject*

*Base ARObject*

<span id="page-83-1"></span>rateLimitation Filter

<span id="page-83-2"></span>trafficLimitation

Filter

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Note* This meta-class provides the ability to aggregate filters for security events.

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-83-3"></span>**Table C.18: IdsmProperties**

*Note* This meta-class defines, for the Adaptive Platform, the cryptographic algorithm and key to be used by the

<span id="page-83-5"></span>cryptoPrimitive String 1 attr This attribute defines the cryptographic algorithm to be

<span id="page-83-6"></span>keySlot [CryptoKeySlot](#page-76-1) 0..1 ref This reference denotes the cryptographic key to be used

<span id="page-83-4"></span>**Table C.19: IdsmSignatureSupportAp**

*Note* This meta-class defines, for the Classic Platform, the cryptographic algorithm and key to be used by the

5

84 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

IdsM instance for providing signature information in QSEv messages.

IdsM instance for providing signature information in QSEv messages.

[IdsmRateLimitation](#page-29-1) \* aggr This aggregation represents the collection of rate

[IdsmTrafficLimitation](#page-30-0) \* aggr This aggregation represents the collection of traffic

SecurityFilterSet.

SecurityFilterSet.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

limitation filters for security events in the enclosing

limitation filters for security events in the enclosing

used for providing authentication information in QSEv messages. The content of this attribute shall comply to the "Cryptographic Primitives Naming Convention".

by the cryptographic algorithm for providing authentication information in QSEv messages.

atp.recommendedPackage=IdsMPropertiess

providing authentication information in QSEv messages.

by the cryptographic algorithm for providing authentication information in QSEv messages.

**Tags:** atp.Status=candidate

<span id="page-84-0"></span>**Tags:** atp.Status=candidate

<span id="page-84-1"></span>[CryptoServiceKey](#page-77-0) 0..1 ref This reference denotes the cryptographic key to be used

Modification.change, Modification.reason, ScaleConstr.desc, SdgCaption.desc, SwRecordLayoutGroup.

**Tags:**

<span id="page-84-3"></span>xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

\* aggr Defintion of remote addresses of peers.

4

authentication [CryptoServicePrimitive](#page-78-1) 0..1 ref This reference dennotes the cryptographic primitives for

**Table C.20: IdsmSignatureSupportCp**

*Aggregated by* Caption.desc, CompuScale.desc, *Describable*.desc, *[Identifiable](#page-80-0)*[.desc,](#page-81-1) LabeledItem.itemLabel,

l2 LOverviewParagraph 1..\* aggr This represents the text in one particular language.

**Table C.21: MultiLanguageOverviewParagraph**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address (local

**Table C.22: PlatformModuleEthernetEndpointConfiguration**

85 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:** atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-85-1)*

*Class* **IdsmSignatureSupportCp**

*Class* **MultiLanguageOverviewParagraph**

*Package* M2::MSR::Documentation::TextModel::MultilanguageData

*Attribute Type Mult. Kind Note*

*Class* **PlatformModuleEthernetEndpointConfiguration**

*Attribute Type Mult. Kind Note*

EthernetCommunication

address) of the communication on a VLAN.

Implementation

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

remoteConfig RemoteEndpoint

Connector

Configuration

communication Connector

*Note* This is the content of a multilingual paragraph in an overview item.

desc, SwRecordLayoutV.desc, VariationPoint.desc

cryptoService

*Base ARObject*

<span id="page-84-2"></span>Key

*Class PortPrototype* (abstract)

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **SecurityEventContextDataDefinition**

atp.Status=candidate

**Tags:**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

<span id="page-85-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

<span id="page-85-1"></span>**Table C.23: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-85-3"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-85-2"></span>**Table C.24: Referrable**

*Note* This meta-class represents the possibility to add context data to the referencing SecurityEventDefinition.

*Base [ARElement](#page-72-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-80-0)*, *[IdsCommonElement](#page-81-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*, *UploadableDesignElement*, *UploadablePackageElement*

5

86 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

atp.recommendedPackage=SecurityEventContextDataDefinitions

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

4

<span id="page-86-0"></span>version PositiveInteger 0..1 attr Version number of the context data. For more details see

**Table C.25: SecurityEventContextDataDefinition**

*Note* This meta-class represents one ContextDataElement in the context of the aggregating SecurityEvent

*Aggregated by* [SecurityEventContextDataDefinition](#page-85-2)[.contextDataElement,](#page-86-6) [SecurityEventContextDataElement.](#page-86-1)[nested](#page-86-4)

maxLength PositiveInteger 0..1 attr Describes the maximal length of the context data in case

\* aggr Description of contained SecurityEventContextData

**Stereotypes:** atpSplitable; atpVariation

DataElement.variationPoint.shortLabel

<span id="page-86-1"></span>the IDSM protocol specfication. **Tags:** atp.Status=candidate

vh.latestBindingTime=systemDesignTime

aggregated.

atp.Status=candidate

of Arrays and Strings. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Status=candidate

context data.

<span id="page-86-2"></span>[SwDataDefProps](#page-87-2) 0..1 aggr Definition of the networkRepresentation of the context data element.

**Tags:**

instance.

**Tags:**

**Table C.26: SecurityEventContextDataElement**

87 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

\* aggr This self-aggregation supports the desription of nested

atp.Splitkey=networkRepresentation

atp.Splitkey=securityEventReportInstanceDefinition

0..1 ref This reference identifies the definition of the report

**Tags:**

Elements. If the SecurityEventContextDataDefintion has a primitive type then only one SecurityEventContextData Element shall be used. If the SecurityEventContextData Defintion is structured into several elements then for each one a SecurityEventContextDataElement shall be

atp.Splitkey=contextDataElement.shortName, context

*Class* **SecurityEventContextDataDefinition**

*Class* **SecurityEventContextDataElement**

<span id="page-86-3"></span>[ContextData](#page-86-4)

ContextDataDefintion. **Tags:** atp.Status=candidate

[SecurityEventContext](#page-86-1) [DataElement](#page-86-1)

[SecurityEventReport](#page-65-0) [InstanceDefinition](#page-65-0)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-80-0)*, *MultilanguageReferrable*, *[Referrable](#page-85-1)*

[SecurityEventContext](#page-86-1) [DataElement](#page-86-1)

<span id="page-86-6"></span>contextData Element (ordered)

<span id="page-86-4"></span>nestedContext Data (ordered)

<span id="page-86-5"></span>securityEvent ReportInstance Definition

network Representation

*Class* **SwBaseType**

*Aggregated by* [ARPackage](#page-72-2)[.element](#page-73-1)

*Base ARObject*

display Presentation

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

Signal.physicalProps

DisplayPresentation

Enum

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-87-0"></span>*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-85-1)*

*Base [ARElement](#page-72-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-80-0)*,

<span id="page-87-2"></span>**Table C.27: SwBaseType**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, DltArgument.networkRepresentation, FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, [SecurityEventContextDataElement.](#page-86-1)[networkRepresentation,](#page-86-2) *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, Cpp

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

<span id="page-87-1"></span>baseType [SwBaseType](#page-87-0) 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-76-0) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

88 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

dataConstr DataConstr 0..1 ref Data constraint for this data object.

objects of all classes in which SwDataDefProps is aggregated.

**Tags:** vh.latestBindingTime=codeGenerationTime

4

element.

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

> objects. **Tags:**

**Tags:** xml.sequenceOffset=255

host-variable for a bit variable. Only applicable to bit

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=120

**Tags:** xml.sequenceOffset=350

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-88-0"></span>**Table C.28: SwDataDefProps**

*Note* If applied to Classic Platform: This meta-class represents the ability to attach with the symbol attribute a

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table C.29: SymbolProps**

89 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

symbolic name that is conform to C language requirements to another meta-class, e.g. AtomicSw ComponentType, that is a potential subject to a name clash on the level of RTE source code. If applied to Adaptive Platform: This meta-class represents the ability to contribute a part of a

*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *PortInterface*.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

namespace, [SecurityEventDefinition.](#page-16-1)[eventSymbolName](#page-16-2)

*Class* «atpVariation» **SwDataDefProps**

swComparison Variable

*Class* **SymbolProps**

namespace.

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-85-1)*

*Attribute Type Mult. Kind Note* – – – – –

full

<span id="page-89-0"></span>**D Upstream Mapping**

to [\[12,](#page-5-11) Security Extract Template].

**BSW Module BSW Context**

Configuration of the IdsM module.

SecurityExtractTemplate::[IdsmInstance](#page-50-0)

**BSW Module BSW Context**

SecurityExtractTemplate::[BlockState](#page-59-2)

identified by its IdsMBlockStateID.

IdsM IdsM/IdsMConfiguration

**BSW Parameter BSW Type**

events that apply for all security events reported on the referenced EcuInstance.

**BSW Parameter BSW Type**

active state is reported by the BswM via IdsM\_BswM\_StateChanged().

references the block state which is currently active in the IdsM.

IdsM ECUC-MODULE-DEF

<span id="page-89-1"></span>**D.1 IdsM**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

**Template Description**

IdsM

This chapter describes the upstream configuration mapping of the BSW Module IdsM,

This meta-class provides the ability to create a relation between an EcuInstance and a specific class of filters for security

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00001]

Configuration of an IdsM blocking state used in the IdsMStateBlockFilter to suspend the collection of security events. The

This meta-class defines a block state that is part of the collection of block states belonging to a specific IdsmInstance. The IdsM shall discard any reported security event that is mapped to a filter chain containing a SecurityEventStateFilter that

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00020]

90 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

The (M2) BlockState is identified by its EventName (shortName or eventSymbolName) which is unique within the enclosing (M2) IdsmInstance and shall be directly mapped to an IdsMBlockState

If "IdsmInstance" shall run on CP, then an "IdsM" EcuC module configuration needs to be created. partial

IdsMBlockState ECUC-PARAM-CONF-CONTAINER-DEF

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

IdsM IdsM/IdsMConfiguration/IdsMEvent

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

referencing module:

**Template Description**

0x0000 - 0x8000

scope of the IDS. **M2 Parameter**

**Template Description**

**Template Description**

IdsM IdsM/IdsMConfiguration

SecurityExtractTemplate::[SecurityEventDefinition](#page-16-1)

IdsM IdsM/IdsMConfiguration/IdsMEvent

**BSW Parameter BSW Type**

are full. Severity 0 is interpreted as the lowest and 255 as the highest severity.

SecurityExtractTemplate::SecurityEventContextProps.[sensorInstanceId](#page-36-4)

**BSW Parameter BSW Type**

IdsMEventSeverity ECUC-INTEGER-PARAM-DEF

This attribute defines the ID of the security sensor that detects the referenced security event.

IdsMExternalEventId ECUC-INTEGER-PARAM-DEF

from a SW-C or a CDD. Generic ID range: 0x8000 - 0xFFFE. 0xFFFF is considered an invalid ID

**BSW Parameter BSW Type**

Configuration of the IdsM Event unit which is reported by a sensor and its parameters.

This meta-class defines a security-related event as part of the intrusion detection system.

IdsMEvent ECUC-PARAM-CONF-CONTAINER-DEF

1:1 mapping full

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00017]

The severity level of a security event. The severity of the event is used for determining the event to be dropped when buffers

**Mapping Rule Mapping Type**

The external security event ID which is reported to the sink.There are two different value ranges depending on the

Standarized SEv ID is defined by the AUTOSAR specification.This ID is usually derived from the SecXT. Standard ID range:

Generic User Event ID is defined by the user. Used when the SEv is not defined by the AUTOSAR specification, for example

This attribute represents the numerical identification of the defined security event. The identification shall be unique within the

5

91 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00082]

1:1 mapping full

full

4

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00032]

This meta-class represents the ability to create an association between a collection of security events, an IdsM instance

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00030]

The reporting mode filter defines the level of detail of the reporting. Whether SEv should be dropped, forwarded with context

- dropped (OFF) - sent without context data (BRIEF) - sent with context data (DETAILED) - sent without context data, ignoring the rest of the filter chain (BRIEF\_BYPASSING\_FILTERS) - sent with context data ignoring the rest of the filter chain

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00036]

92 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

**Mapping Rule Mapping Type**

1:1 mapping full

SecurityExtractTemplate::SecurityEventDefinition.[id](#page-16-3)

IdsM IdsM/IdsMConfiguration/IdsMEvent

SecurityExtractTemplate::[SecurityEventContextMapping](#page-33-0)

IdsM IdsM/IdsMConfiguration/IdsMEvent

**BSW Parameter BSW Type**

data or forwarded without context data. The parameter determines if the SEv is either:

This attribute defines the default reporting mode for the referenced security event.

SecurityExtractTemplate::SecurityEventContextProps.[defaultReportingMode](#page-35-1)

IdsMFilterChain shall be the target of this reference.

**BSW Module BSW Context**

(DETAILED\_BYPASSING\_FILTERS)

**BSW Parameter BSW Type**

IdsMFilterChainRef ECUC-REFERENCE-DEF

which handles the security events and the filter chains applicable to the security events.

The (M2) SecurityEventDefinition (corresponding to the IdsMEvent enclosing this reference) that is referenced by (M2) SecurityEventContextProps which in turn is aggregated by (abstract M2) SecurityEventContextMapping references the (M2) SecurityEventFilterChain whose corresponding

IdsMReportingModeFilter ECUC-ENUMERATION-PARAM-DEF

**BSW Module BSW Context**

Reference to a configured IdsM filter chain.

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**Template Description**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

valid

**Template Description**

valid

**Template Description**

valid

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

SecurityExtractTemplate::SecurityEventReportingModeEnum.[briefBypassingFilters](#page-40-4)

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[detailed](#page-41-2)

**BSW Parameter BSW Type**

BRIEF ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

BRIEF\_BYPASSING\_FILTERS ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

DETAILED ECUC-ENUMERATION-LITERAL-DEF

The main properties and the context data (if existing) of the reported security event are processed further.

1:1 mapping full

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

93 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

The reported security event without its context data (if existing) is processed further but the filter chain is bypassed.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

Only the main security event properties such as its ID are processed. Any additional context data (if existing) is discarded.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[brief](#page-40-3)

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

valid

**Template Description**

valid

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

DETAILED\_BYPASSING\_FILTERS ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

OFF ECUC-ENUMERATION-LITERAL-DEF

1:1 mapping full

SecurityExtractTemplate::SecurityEventReportingModeEnum.[detailedBypassingFilters](#page-41-3)

IdsM IdsM/IdsMConfiguration/IdsMEvent/IdsMReportingModeFilter

The reported security event is not further processed by the IdsM and therefore discarded.

**BSW Parameter BSW Type**

SecurityExtractTemplate::SecurityEventReportingModeEnum.[off](#page-41-4)

IdsM IdsM/IdsMConfiguration/IdsMEvent

If there is only one instance of a sensor, the default ID is 0.

**BSW Parameter BSW Type**

The instance ID of the sensor which reports security events to the IdsM.

SecurityExtractTemplate::SecurityEventContextProps.[sensorInstanceId](#page-36-4)

IdsMSensorInstanceId ECUC-INTEGER-PARAM-DEF

This attribute defines the ID of the security sensor that detects the referenced security event.

The reported security event including its context data (if existing) is processed further but the filter chain is bypassed.

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00031]

94 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

**Mapping Status ECUC Parameter ID**

**Mapping Status ECUC Parameter ID**

**BSW Parameter BSW Type**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**Template Description**

SecurityEventThresholdFilter.

**BSW Module BSW Context**

**BSW Module BSW Context**

IdsM IdsM/IdsMConfiguration

Instance) - Traffic Limitation (per IdsM Instance)

SecurityExtractTemplate::[SecurityEventFilterChain](#page-20-0)

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

**BSW Parameter BSW Type**

whether the IdsM instance runs on the Classic or the Adaptive Platform).

SecurityExtractTemplate::[SecurityEventStateFilter](#page-23-1)

The collection of SEvs during this state will be suspended.

**BSW Parameter BSW Type**

A filter chain is a combination of filters that affects one or more SEvs.

IdsMFilterChain ECUC-PARAM-CONF-CONTAINER-DEF

A filter receives a SEv, checks condition(s) and, e.g. - forwards SEv immediately/later - drops SEv - stores SEv - modifies SEv Consider that the filter order is defined as follows: - Reporting Mode Level (per SEv ID) - Block State (per SEv ID) - Forward Every nth (per SEv ID) - Event Aggregation (per SEv ID) - Event Threshold (per SEv ID) - Event Rate Limitation (per IdsM

This meta-class represents a configurable chain of filters used to qualify security events. The different filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEveryNFilter, SecurityEventAggregationFilter,

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00016]

This meta-class represents the configuration of a state filter for security events. The referenced states represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00021]

5

95 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

1:1 mapping full

IdsMBlockStateFilter ECUC-PARAM-CONF-CONTAINER-DEF

This state filter drops SEvs if the current State reported by the BswM is in this state filter list.

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMBlockStateFilter

IdsMBlockStateReference ECUC-REFERENCE-DEF

**BSW Parameter BSW Type**

full

4 For the CP, this reference defines the states of the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the currently active block state in the IdsM is one of the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00051]

The (M2) reference blockIfStateActiveCp referencing a (M2) BlockState shall be mapped to an Ids MBlockStateReference that references the IdsMBlockState which corresponds to the (M2) Block

IdsMEventAggregationFilter ECUC-PARAM-CONF-CONTAINER-DEF

If there was no incoming SEv until the end of the aggregation time interval, no message will be sent.

All received events of a certain event ID that are received by this filter during a single aggregation time interval are not

Instead, only the last or the first received SEv is stored in an aggregation buffer, depending on the configuration of "Ids

The counter field of the SEv is modified so that it contains the sum of the counter fields of all incoming SEvs during the current aggregation time interval. At the end of the aggregation time interval, the buffered SEv is sent out and the

This meta-class represents the aggregation filter that aggregates all security events occurring within a configured time frame

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00024]

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventAggregationFilter

IdsMContextDataSourceSelector ECUC-ENUMERATION-PARAM-DEF

IDSM\_FILTERS\_CTX\_USE\_FIRST = ContextData of first received SEv is used for resulting QSEv. IDSM\_FILTERS\_CTX\_USE\_LAST = ContextData of last received SEv is used for resulting QSEv.

The resulting SEv from the aggregation filter contains the context data from one of the following two sources:

This attributes defines whether the context data of the first or last time-aggregated security event shall be used for the

5

96 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**BSW Parameter BSW Type**

referenced block listed states, the IdsM shall discard the reported security event.

SecurityExtractTemplate::SecurityEventStateFilter.[blockIfStateActiveCp](#page-23-2)

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

SecurityExtractTemplate::[SecurityEventAggregationFilter](#page-25-1)

**BSW Parameter BSW Type**

**M2 Parameter**

**BSW Description**

forwarded immediately.

MContextDataSourceSelector".

aggregation buffer is cleared.

into one (i.e. the last reported) security event.

**BSW Module BSW Context**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

resulting qualified security event.

**BSW Module BSW Context**

State,.

4

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00026]

**Mapping Rule Mapping Type**

1:1 mapping full

This attribute represents the configuration of the minimum time window in seconds for the aggregation filter.

1:1 mapping full

IdsMEventThresholdFilter ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00025]

During each time interval "IdsMEventThresholdTimeInterval", the filter drops the first "IdsMEventThresholdNumber - 1" SEvs

This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable time interval) a configurable number of security events . All subsequently arriving security events (within the configured time interval) pass

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00027]

5

97 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventThresholdFilter

IdsMEventThresholdNumber ECUC-INTEGER-PARAM-DEF

**BSW Parameter BSW Type**

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventAggregationFilter

IdsMEventAggregationTimeInterval ECUC-FLOAT-PARAM-DEF

SecurityExtractTemplate::SecurityEventAggregationFilter.[minimumIntervalLength](#page-25-2)

SecurityExtractTemplate::SecurityEventAggregationFilter.[contextDataSource](#page-25-3)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

SecurityExtractTemplate::[SecurityEventThresholdFilter](#page-27-2)

**BSW Parameter BSW Type**

and forwards all other incoming SEvs immediately until the end of the time interval.

Length of the aggregation time interval (as float in seconds).

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

the filter. **M2 Parameter**

**Template Description**

4

This parameter assigns the threshold 'p' for each SEv ID affected by this threshold filter. All SEvs ' p-1' are dropped, SEvs

This attribute configures the threshold number, i.e. how many security events in the configured time frame are dropped before

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00028]

1:1 mapping full

IdsMForwardEveryNthFilter ECUC-PARAM-CONF-CONTAINER-DEF

1:1 mapping full

This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for security events.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00022]

98 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

Out of all incoming SEVs, drop all but every nth. Those will be forwarded without modification.

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00029]

1:1 mapping full

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMEventThresholdFilter

IdsMEventThresholdTimeInterval ECUC-FLOAT-PARAM-DEF

This attribute configures the time interval in seconds for one threshold filter operation.

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

**Template Description**

equal or greater than 'p' are forwarded.

subsequent events start to pass the filter.

**BSW Module BSW Context**

**BSW Module BSW Context**

SecurityExtractTemplate::SecurityEventThresholdFilter.[thresholdNumber](#page-27-4)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

SecurityExtractTemplate::SecurityEventThresholdFilter.[intervalLength](#page-27-3)

IdsM IdsM/IdsMConfiguration/IdsMFilterChain

SecurityExtractTemplate::[SecurityEventOneEveryNFilter](#page-24-2)

**BSW Parameter BSW Type**

Length of the threshold time interval (as float in seconds).

**BSW Module BSW Context**

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

Global rate limitation filters for all SEvs.

SecurityExtractTemplate::[IdsmProperties](#page-83-0)

**BSW Module BSW Context**

limit "IdsMRateLimitationMaximumEvents". The limit is measured in number of incoming SEvs.

**BSW Description**

**Template Description**

forwarded.

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

IdsM instance.

**Template Description**

**Template Description**

IdsM IdsM/IdsMConfiguration/IdsMFilterChain/IdsMForwardEveryNthFilter

IdsMNthParameter ECUC-INTEGER-PARAM-DEF

For each SEv ID for which this filter is configured, this parameter assigns the appropriate n. Only 1 from n SEvs will be

This attribute represents the configuration of the sampling filter, i.e. it configures the parameter "n" that controls how many

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00023]

1:1 mapping full

IdsMGlobalRateLimitationFilters ECUC-PARAM-CONF-CONTAINER-DEF

1:1 mapping full

IdsMFilterEventRateLimitation ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00008]

For configurable time intervals of length "IdsMRateLimitationTimeInterval" this filter forwards all the SEvs until reaching the

Until the end of the time interval, all subsequent SEvs are dropped. This is helpful to cap the load that the IdsM generates unto information sinks like the IdsR. This filter is not specific to a single SEv but it applies to all SEvs handled by the current

5

99 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**BSW Parameter BSW Type**

events (n-1) shall be dropped after a sampled event until a new sample is created.

**BSW Parameter BSW Type**

This meta-class provides the ability to aggregate filters for security events.

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters **BSW Parameter BSW Type**

Note: Each possible SEv counts as a single one, regardless of its counter value.

SecurityExtractTemplate::SecurityEventOneEveryNFilter.[n](#page-24-3)

4 This meta-class represents the configuration of a rate limitation filter for security events. This means that security events are dropped if the number of events (of any type) processed within a configurable time window is greater than a configurable

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00053]

This attribute configures the threshold for dropping security events if the number of all processed security events exceeds the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00055]

This attribute configures the length of the time interval in seconds for dropping security events if the number of all processed

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00054]

100 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterEventRateLimitation

IdsMRateLimitationMaximumEvents ECUC-INTEGER-PARAM-DEF

The maximum number of SEvs which are passed on by this filter in a single rate limitation time interval.

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterEventRateLimitation

**BSW Parameter BSW Type**

SecurityExtractTemplate::IdsmRateLimitation.[maxEventsInInterval](#page-29-3)

**BSW Parameter BSW Type**

Time interval length of the event rate limitation filter (as float in seconds). Note: Shall be configured as a multiple of the IdsM main function period.

SecurityExtractTemplate::IdsmRateLimitation.[timeInterval](#page-29-2)

IdsMRateLimitationTimeInterval ECUC-FLOAT-PARAM-DEF

security events exceeds the configurable threshold within the respective time interval.

threshold. **M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**Template Description**

SecurityExtractTemplate::[IdsmRateLimitation](#page-29-1)

**BSW Module BSW Context**

threshold in the respective time interval.

**BSW Module BSW Context**

**BSW Module BSW Context**

The limit is measured in incoming amount of bytes.

SecurityExtractTemplate::[IdsmTrafficLimitation](#page-30-0)

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**Template Description**

greater than a configurable threshold.

**BSW Module BSW Context**

threshold in the respective time interval.

**BSW Module BSW Context**

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters **BSW Parameter BSW Type**

IdsMFilterTrafficLimitation ECUC-PARAM-CONF-CONTAINER-DEF

length of the traffic limitation time interval is configurable in "IdsMTrafficLimitationTimeInterval". This filter is not specific to a single SEv but it applies to all SEvs handled by the current IdsM instance.

The traffic limitation filter forwards all the incoming SEvs until reaching the limit "IdsMTrafficLimitationMaximumBytes".

This filter forwards SEvs only, if the accumulated sizes of all incoming SEvs in the current traffic limitation time interval up until the current SEv is smaller or equal than a configurable maximum number of bytes "IdsMTrafficLimitationMaximumBytes". The

This meta-class represents the configuration of a traffic limitation filter for Security Events. This means that security events are dropped if the size (in terms of bandwidth) of security events (of any type) processed within a configurable time window is

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00056]

This attribute configures the threshold for dropping security events if the size of all processed security events exceeds the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00058]

5

101 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterTrafficLimitation

IdsMTrafficLimitationTimeInterval ECUC-FLOAT-PARAM-DEF

1:1 mapping full

IdsM IdsM/IdsMGeneral/IdsMGlobalRateLimitationFilters/IdsMFilterTrafficLimitation

IdsMTrafficLimitationMaximumBytes ECUC-INTEGER-PARAM-DEF

The maximum number of bytes to be sent out by the IdsM in a single traffic limitation time interval.

**BSW Parameter BSW Type**

SecurityExtractTemplate::IdsmTrafficLimitation.[maxBytesInInterval](#page-30-2)

**BSW Parameter BSW Type**

Note: Shall be configured as a multiple of the IdsM main function period.

Length of the traffic limitation time interval (as float in seconds).

full

4 This attribute configures the length of the time interval in seconds for dropping security events if the size of all processed

**Mapping Rule Mapping Type**

The unique identifier of the sending IdsM instance. This ID helps identifying the origin of a SEv, together with the SEv

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00007]

This meta-class defines, for the Classic Platform, the cryptographic algorithm and key to be used by the IdsM instance for

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00059]

102 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

1:1 mapping full

IdsMSignature ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00057]

1:1 mapping full

security events exceeds the configurable threshold within the respective time interval.

SecurityExtractTemplate::IdsmTrafficLimitation.[timeInterval](#page-30-1)

**BSW Parameter BSW Type**

configuration parameters: ExternalEventId and the IdsMSensorInstanceId.

**BSW Parameter BSW Type**

If this container exists all qualified security events are signed by the crypto service.

If the aggregation in the role (M2) signatureSupportCp exists, then the (M1) subcontainer Ids

MSignature shall be instantiated to hold the respective signature configuration.

SecurityExtractTemplate::IdsmInstance.[idsmInstanceId](#page-50-3)

Note: There is only one IdsM (from the AUTOSAR Classic Platform) instance per ECU.

IdsMInstanceId ECUC-INTEGER-PARAM-DEF

This attribute is used to provide a source identification in the context of reporting security events..

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

providing signature information in QSEv messages.

SecurityExtractTemplate::[IdsmSignatureSupportCp](#page-83-4)

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**Template Description**

full

full

**BSW Module BSW Context**

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

calculated by the crypto services.

specifically for the Classic Platform.

Otherwise, IdsMSignatureSupport = FALSE.

**BSW Module BSW Context** IdsM IdsM/IdsMGeneral

**BSW Description**

**Template Description CryptoServicePrimitive:**

**CryptoServiceKey:**

[CryptoServiceKey](#page-77-0)

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**Template Description**

**M2 Parameter**

IdsM IdsM/IdsMGeneral/IdsMSignature

This meta-class has the ability to represent a crypto primitive.

Primitive and the configured (M2) CryptoServiceKey (if existing).

SecurityExtractTemplate::IdsmInstance.[signatureSupportCp](#page-51-4)

**BSW Parameter BSW Type**

If this container exists a timestamp field is added to all qualified security events.

**BSW Parameter BSW Type**

This meta-class has the ability to represent a crypto key.

**BSW Parameter BSW Type**

IdsMSignatureLength ECUC-INTEGER-PARAM-DEF

SystemTemplate::SecureCommunication::[CryptoServicePrimitive](#page-78-1), SystemTemplate::SecureCommunication:[:](#page-77-0)

**Mapping Rule Mapping Type**

This parameter enables/disables the functionality of sending messages to the network with a signature of encryption

The existence of this aggregation specifies that the IdsM shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00009]

5

103 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00011]

This parameter defines the length of the signature in bytes calculated by the crypto service.

The (M1) IdsMSignatureLength needs to be deduced from the configured (M2) CryptoService

IdsMSignatureSupport ECUC-BOOLEAN-PARAM-DEF

If the aggregation in the role (M2) signatureSupportCp exists, then IdsMSignatureSupport = TRUE.

IdsMTimestamp ECUC-PARAM-CONF-CONTAINER-DEF

full

full

4 The existence of this attribute specifies that the IdsM shall add a timestamp to the QSEv messages it sends onto the network.

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string defines a proprietary timestamp

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to avoid

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00060]

This parameter speciies if the origin of the timestamp is from the AUTOSAR stack or from the application (custom timestamp).

The existence of this attribute specifies that the IdsM shall add a timestamp to the QSEv messages it sends onto the network.

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string defines a proprietary timestamp

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to avoid

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_IdsM\_00012]

104 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

If the (M2) attribute timestampFormat exists, then the (M1) subcontainer IdsMTimestamp shall be

IdsMTimestampOption ECUC-ENUMERATION-PARAM-DEF

I.e., if this attribute does not exist, no timestamp shall be added to the QSEv messages.

SecurityExtractTemplate::IdsmInstance.[timestampFormat](#page-51-3)

instantiated to hold the respective timestamp configuration.

IdsM IdsM/IdsMGeneral/IdsMTimestamp

SecurityExtractTemplate::IdsmInstance.[timestampFormat](#page-51-3)

**BSW Parameter BSW Type**

I.e., if this attribute does not exist, no timestamp shall be added to the QSEv messages.

If (M2) timestampFormat is "AUTOSAR", then IdsMTimeStampOption = "AUTOSAR". Otherwise,

**BSW Module BSW Context**

**BSW Description**

format.

collisions. **M2 Parameter**

**Template Description**

IdsMTimeStampOption = "Custom"

format.

collisions. **M2 Parameter**

<span id="page-104-0"></span>**E Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[13\]](#page-5-12).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [E.1](#page-0-0) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[IdsDesign.](#page-15-1)[element](#page-15-2) element.idsCommonElement, element.variation

[IdsmInstance.](#page-50-0)[ecuInstance](#page-50-2) ecuInstance.ecuInstance, ecuInstance.variation

[IdsmInstance.](#page-50-0)[trafficLimitationFilter](#page-51-1) trafficLimitationFilter.idsmTrafficLimitation, traffic

[SecurityEventContextDataDefinition.](#page-85-2)[contextDataElement](#page-86-6) contextDataElement.shortName, contextData

[SecurityEventContextMapping](#page-33-0)[.filterChain](#page-33-2) filterChain.securityEventFilterChain, filter

[SecurityEventContextMapping](#page-33-0)[.idsmInstance](#page-33-1) idsmInstance.idsmInstance, idsmInstance.variation

[SecurityEventContextMapping](#page-33-0)[.mappedSecurityEvent](#page-34-0) mappedSecurityEvent.shortName, mappedSecurity

[SecurityEventContextMappingCommConnector](#page-47-1)[.commConnector](#page-47-2) commConnector.communicationConnector, comm

[SecurityEventDefinition.](#page-16-1)[securityEventContextDataDefinition](#page-16-4) securityEventContextDataDefinition.securityEvent

[SecurityEventReportInstanceValue.](#page-62-0)[contextDataElementIdentification](#page-62-1) contextDataElementIdentification.securityEvent

**Table E.1: Usage of splitable elements**

105 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[SecurityEventContextProps](#page-35-0)[.securityEvent](#page-36-1) securityEvent.securityEventDefinition, security

[SecurityEventDefinition.](#page-16-1)[eventSymbolName](#page-16-2) eventSymbolName.shortName

[IdsmInstance.](#page-50-0)[rateLimitationFilter](#page-51-0) rateLimitationFilter.idsmRateLimitation, rate

Point.shortLabel

Point.shortLabel

LimitationFilter.variationPoint.shortLabel

LimitationFilter.variationPoint.shortLabel

securityEventReportInstanceDefinition

Element.variationPoint.shortLabel

Chain.variationPoint.shortLabel

Event.variationPoint.shortLabel

Event.variationPoint.shortLabel

Connector.variationPoint.shortLabel

Definition.variationPoint.shortLabel

ContextDataElement, contextDataElement Identification.variationPoint.shortLabel

ContextDataDefinition, securityEventContextData

Point.shortLabel

and the applicable value of the tagged value atp.Splitkey.

[IdsmInstance.](#page-50-0)[idsmModuleInstantiation](#page-51-2) idsmModuleInstantiation

[IdsmInstance.](#page-50-0)[signatureSupportAp](#page-51-5) signatureSupportAp [IdsmInstance.](#page-50-0)[signatureSupportCp](#page-51-4) signatureSupportCp

[SecurityEventContextDataElement.](#page-86-1)[networkRepresentation](#page-86-2) networkRepresentation

[SecurityEventContextDataElement.](#page-86-1)[securityEventReportInstance](#page-86-5)

[Definition](#page-86-5)

*Name of splitable element Splitkey*

<span id="page-105-0"></span>**F Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[13\]](#page-5-12).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [F.1](#page-0-0) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table F.1: Usage of variation points**

106 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*Variation Point Latest Binding Time* [IdsDesign.](#page-15-1)[element](#page-15-2) systemDesignTime [IdsmInstance.](#page-50-0)[ecuInstance](#page-50-2) systemDesignTime [IdsmInstance.](#page-50-0)[rateLimitationFilter](#page-51-0) preCompileTime [IdsmInstance.](#page-50-0)[trafficLimitationFilter](#page-51-1) preCompileTime [SecurityEventContextDataDefinition.](#page-85-2)[contextDataElement](#page-86-6) systemDesignTime [SecurityEventContextMapping](#page-33-0)[.filterChain](#page-33-2) preCompileTime [SecurityEventContextMapping](#page-33-0)[.idsmInstance](#page-33-1) systemDesignTime [SecurityEventContextMapping](#page-33-0)[.mappedSecurityEvent](#page-34-0) preCompileTime [SecurityEventContextMappingCommConnector](#page-47-1)[.commConnector](#page-47-2) preCompileTime [SecurityEventContextProps](#page-35-0)[.securityEvent](#page-36-1) systemDesignTime [SecurityEventDefinition.](#page-16-1)[securityEventContextDataDefinition](#page-16-4) systemDesignTime [SecurityEventReportInstanceValue.](#page-62-0)[contextDataElementIdentification](#page-62-1) systemDesignTime

<span id="page-106-0"></span>**G Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R20-11**

<span id="page-106-2"></span>**G.1.1 Added Specification Items in R20-11**

[\[TPS\\_SECXT\\_01043\]](#page-15-3) Semantics of [IdsDesign](#page-15-1)

[\[TPS\\_SECXT\\_01000\]](#page-17-1) Semantics of SecurityEventSet

[\[TPS\\_SECXT\\_01001\]](#page-16-5) Semantics of [SecurityEventDefinition](#page-16-1) [\[TPS\\_SECXT\\_01002\]](#page-17-2) EventName of [SecurityEventDefinition](#page-16-1)

[\[TPS\\_SECXT\\_01005\]](#page-36-5) Semantics of SecurityEventContextData

[Definition](#page-16-1)s [\[TPS\\_SECXT\\_01008\]](#page-21-6) Semantics of [SecurityEventStateFilter](#page-23-1) [\[TPS\\_SECXT\\_01009\]](#page-24-4) Semantics of [SecurityEventOneEveryNFilter](#page-24-2) [\[TPS\\_SECXT\\_01010\]](#page-25-4) Semantics of [SecurityEventAggregationFilter](#page-25-1)

[DataSource](#page-25-3)

[\[TPS\\_SECXT\\_01014\]](#page-28-2) Semantics of [IdsmRateLimitation](#page-29-1) [\[TPS\\_SECXT\\_01015\]](#page-29-4) Semantics of [IdsmTrafficLimitation](#page-30-0) [\[TPS\\_SECXT\\_01016\]](#page-32-2) Semantics of SecurityEventMapping

[\[TPS\\_SECXT\\_01003\]](#page-17-3) Semantics of attribute [SecurityEventDefinition](#page-16-1).[id](#page-16-3) [\[TPS\\_SECXT\\_01004\]](#page-18-1) Textual description of [SecurityEventDefinition](#page-16-1)

[\[TPS\\_SECXT\\_01006\]](#page-19-2) Filtering Semantics of [SecurityEventFilterChain](#page-20-0)

[\[TPS\\_SECXT\\_01012\]](#page-26-2) Semantics of [SecurityEventThresholdFilter](#page-27-2) [\[TPS\\_SECXT\\_01013\]](#page-27-5) Final Qualification of a [SecurityEventDefinition](#page-16-1)

ModeSecurityEventMapping [\[TPS\\_SECXT\\_01018\]](#page-42-3) Semantics of SecurityEventMappingContextBswModule

ContextFunctionalCluster

[\[TPS\\_SECXT\\_01020\]](#page-44-3) Semantics of SecurityEventMappingContextFunctionalCluster

5

107 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[\[TPS\\_SECXT\\_01022\]](#page-46-2) Semantics of SecurityEventMappingContextCommConnector

ContextBswModule

**Number Heading**

[\[TPS\\_SECXT\\_01007\]](#page-20-2)

[\[TPS\\_SECXT\\_01011\]](#page-25-5)

[\[TPS\\_SECXT\\_01017\]](#page-40-2)

[\[TPS\\_SECXT\\_01019\]](#page-43-1)

[\[TPS\\_SECXT\\_01021\]](#page-44-2)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-106-1"></span>**G.1 Traceable item history of this document according to**

Applicability of [SecurityEventFilterChain](#page-20-0) towards [SecurityEvent-](#page-16-1)

Semantics of attribute [SecurityEventAggregationFilter](#page-25-1).[context-](#page-25-3)

Semantics of attribute SecurityEventMapping.defaultReporting-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

4

ContextCommConnector

ContextApplication

[\[TPS\\_SECXT\\_01028\]](#page-52-3) Semantics of attribute [IdsmInstance](#page-50-0).[idsmInstanceId](#page-50-3) [\[TPS\\_SECXT\\_01029\]](#page-52-4) Semantics of attribute [IdsmInstance](#page-50-0).timestampSupport [\[TPS\\_SECXT\\_01030\]](#page-52-5) Semantics of attribute [IdsmInstance](#page-50-0).[timestampFormat](#page-51-3) [\[TPS\\_SECXT\\_01031\]](#page-53-1) Semantics of attribute [IdsmInstance](#page-50-0).signatureSupport

[\[TPS\\_SECXT\\_01026\]](#page-49-1) Semantics of [IdsmInstance](#page-50-0) on CP [\[TPS\\_SECXT\\_01027\]](#page-49-2) Semantics of [IdsmInstance](#page-50-0) on AP

[\[TPS\\_SECXT\\_01032\]](#page-53-2) Semantics of [IdsmSignatureSupportCp](#page-83-4) [\[TPS\\_SECXT\\_01033\]](#page-54-1) Semantics of [IdsmSignatureSupportAp](#page-83-3)

[\[TPS\\_SECXT\\_01038\]](#page-56-2) Network configuration of an [IdsmInstance](#page-50-0) on CP [\[TPS\\_SECXT\\_01039\]](#page-57-1) Network configuration of an [IdsmInstance](#page-50-0) on AP [\[TPS\\_SECXT\\_01040\]](#page-34-1) Semantics of SecurityEventMappingProps

<span id="page-107-0"></span>**G.1.2 Changed Specification Items in R20-11**

<span id="page-107-1"></span>**G.1.3 Deleted Specification Items in R20-11**

[\[TPS\\_SECXT\\_01024\]](#page-47-4) Semantics of SecurityEventMappingContextApplication

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Mapping of Security Events to Filter Chain by SecurityEventMapping-

Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0)

Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0) through SecurityEventMappingContextFunctionalCluster on AP

Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0)

Association of [SecurityEventDefinition](#page-16-1)s with an [IdsmInstance](#page-50-0)

through SecurityEventMappingContextBswModule on CP

through SecurityEventMappingContextCommConnector

through SecurityEventMappingContextApplication

[\[TPS\\_SECXT\\_01041\]](#page-41-1) Semantics of attribute SecurityEventMapping.persistentStorage [\[TPS\\_SECXT\\_01042\]](#page-42-4) Semantics of attribute SecurityEventMappingProps.severity

**Table G.1: Added Specification Items in R20-11**

108 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

**Number Heading**

[\[TPS\\_SECXT\\_01023\]](#page-46-1)

[\[TPS\\_SECXT\\_01025\]](#page-47-3)

[\[TPS\\_SECXT\\_01034\]](#page-55-0)

[\[TPS\\_SECXT\\_01035\]](#page-55-1)

[\[TPS\\_SECXT\\_01036\]](#page-55-2)

[\[TPS\\_SECXT\\_01037\]](#page-55-3)

none

<span id="page-108-0"></span>**G.1.4 Added Constraints in R20-11**

[ber](#page-27-4)

[\[constr\\_5600\]](#page-17-4) Valid interval for attribute [SecurityEventDefinition](#page-16-1).[id](#page-16-3)

[\[constr\\_5602\]](#page-24-6) Valid interval for attribute [SecurityEventOneEveryNFilter](#page-24-2).[n](#page-24-3)

[\[constr\\_5606\]](#page-28-3) Valid interval for attribute [IdsmRateLimitation](#page-29-1).[timeInterval](#page-29-2)

[\[constr\\_5610\]](#page-49-3) Unambiguous definition of execution platform for an [IdsmInstance](#page-50-0)

[\[constr\\_5607\]](#page-29-5) Valid interval for attribute [IdsmRateLimitation](#page-29-1).[maxEventsInInterval](#page-29-3) [\[constr\\_5608\]](#page-29-6) Valid interval for attribute [IdsmTrafficLimitation](#page-30-0).[timeInterval](#page-30-1)

[\[constr\\_5609\]](#page-30-3) Valid interval for attribute [IdsmTrafficLimitation](#page-30-0).[maxBytesInInterval](#page-30-2)

**Table G.2: Added Constraints in R20-11**

<span id="page-108-3"></span>**G.2 Traceable item history of this document according to**

**Table G.3: Added Specification Items in R22-11**

109 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

Valid interval for attribute [SecurityEventAggregationFilter](#page-25-1).[minimu-](#page-25-2)

Valid interval for attribute [SecurityEventThresholdFilter](#page-27-2).[thresholdNum-](#page-27-4)

Unambiguous configuration of platform-dependent signature support for an

Unambiguous definition of platform-dependent network configuration for an

[\[constr\\_5604\]](#page-26-3) Valid interval for attribute [SecurityEventThresholdFilter](#page-27-2).[intervalLength](#page-27-3)

[\[constr\\_5601\]](#page-17-5) Uniqueness of [SecurityEventDefinition](#page-16-1).[id](#page-16-3)

[mIntervalLength](#page-25-2)

[IdsmInstance](#page-50-0)

[IdsmInstance](#page-50-0)

<span id="page-108-1"></span>**G.1.5 Changed Constraints in R20-11**

<span id="page-108-2"></span>**G.1.6 Deleted Constraints in R20-11**

**AUTOSAR Release R22-11**

<span id="page-108-4"></span>**G.2.1 Added Specification Items in R22-11**

[\[TPS\\_SECXT\\_02000\]](#page-19-3) Definition of pre-qualified security events

**Number Heading**

**Number Heading**

[\[constr\\_5603\]](#page-25-6)

[\[constr\\_5605\]](#page-26-4)

[\[constr\\_5611\]](#page-54-2)

[\[constr\\_5612\]](#page-56-3)

none

<span id="page-109-0"></span>**G.2.2 Changed Specification Items in R22-11**

<span id="page-109-1"></span>**G.2.3 Deleted Specification Items in R22-11**

<span id="page-109-2"></span>**G.2.4 Added Constraints in R22-11**

<span id="page-109-3"></span>**G.2.5 Changed Constraints in R22-11**

<span id="page-109-4"></span>**G.2.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-109-6"></span>**G.3.1 Added Specification Items in R23-11**

<span id="page-109-7"></span>**G.3.2 Changed Specification Items in R23-11**

<span id="page-109-8"></span>**G.3.3 Deleted Specification Items in R23-11**

<span id="page-109-5"></span>**G.3 Traceable item history of this document according to**

110 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

none

none

none

none

none

none

none

<span id="page-110-0"></span>**G.3.4 Added Constraints in R23-11**

<span id="page-110-1"></span>**G.3.5 Changed Constraints in R23-11**

<span id="page-110-2"></span>**G.3.6 Deleted Constraints in R23-11**

<span id="page-110-3"></span>**G.3.7 Added Advisories in R23-11**

<span id="page-110-4"></span>**G.3.8 Changed Advisories in R23-11**

<span id="page-110-5"></span>**G.3.9 Deleted Advisories in R23-11**

**AUTOSAR Release R24-11**

<span id="page-110-7"></span>**G.4.1 Added Specification Items in R24-11**

[\[TPS\\_SECXT\\_03000\]](#page-60-0) Identification of security event context data

**Number Heading**

[\[TPS\\_SECXT\\_03002\]](#page-62-3)

<span id="page-110-6"></span>**G.4 Traceable item history of this document according to**

[\[TPS\\_SECXT\\_03001\]](#page-61-1) Semantics of meta-class [SecurityEventReportInstanceValue](#page-62-0)

5

111 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

Semantics of the reference in the role [SecurityEventReportInstanceValue](#page-62-0)[.](#page-62-1) [contextDataElementIdentification](#page-62-1)

none

none

none

none

none

4

[\[TPS\\_SECXT\\_03004\]](#page-64-1) Semantics of meta-class [SecurityEventReportInstanceDefinition](#page-65-0)

[SecurityEventContextDataElement](#page-86-1)s [\[TPS\\_SECXT\\_04001\]](#page-37-1) [SecurityEventContextDataElement](#page-86-1).[networkRepresentation](#page-86-2)

[SecurityEventContextDataElement](#page-86-1)

[SecurityEventContextDataElement](#page-86-1)s

[SecurityEventContextDataElement](#page-86-1)s

[SecurityEventContextDataElement](#page-86-1)

[SecurityEventContextDataElement](#page-86-1)

[SecurityEventContextDataElement](#page-86-1)

[\[TPS\\_SECXT\\_01005\]](#page-36-5) Semantics of [SecurityEventContextDataDefinition](#page-85-2)

**Table G.4: Added Specification Items in R24-11**

**Table G.5: Changed Specification Items in R24-11**

112 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

Specifying the sequence of context elements in attribute

[SecurityEventContextDataDefinition](#page-85-2) with aggregated

Description of a primitive as [networkRepresentation](#page-86-2) of a

[SecurityEventContextDataDefinition](#page-85-2) that is structured into

Description of one dimensional array as [networkRepresentation](#page-86-2) of a

Description of a n-dimensional array as [networkRepresentation](#page-86-2) of a

[SecurityEventContextDataElement](#page-86-1) that is structured into

Description of a String as [networkRepresentation](#page-86-2) of a

[SecurityEventReportInstanceDefinition](#page-65-0).[contextTypeList](#page-65-1)

**Number Heading**

[\[TPS\\_SECXT\\_03003\]](#page-64-0)

[\[TPS\\_SECXT\\_04000\]](#page-37-0)

[\[TPS\\_SECXT\\_04002\]](#page-37-2)

[\[TPS\\_SECXT\\_04003\]](#page-37-3)

[\[TPS\\_SECXT\\_04004\]](#page-38-0)

[\[TPS\\_SECXT\\_04005\]](#page-38-1)

[\[TPS\\_SECXT\\_04006\]](#page-38-2)

[\[TPS\\_SECXT\\_04007\]](#page-38-3)

none

**Number Heading**

<span id="page-111-0"></span>**G.4.2 Changed Specification Items in R24-11**

<span id="page-111-1"></span>**G.4.3 Deleted Specification Items in R24-11**

<span id="page-112-0"></span>**G.4.4 Added Constraints in R24-11**

[targetType](#page-65-2)

[\[constr\\_9340\]](#page-39-0) Datatype of an Array

<span id="page-112-1"></span>**G.4.5 Changed Constraints in R24-11**

<span id="page-112-2"></span>**G.4.6 Deleted Constraints in R24-11**

<span id="page-112-3"></span>**G.4.7 Added Advisories in R24-11**

<span id="page-112-4"></span>**G.4.8 Changed Advisories in R24-11**

<span id="page-112-5"></span>**G.4.9 Deleted Advisories in R24-11**

[\[constr\\_12000\]](#page-61-0) Usage of references in the context of [SecurityEventReportInstanceValue](#page-62-0)

Existence of attribute [SecurityEventReportInstanceDefinition](#page-65-0)[.](#page-65-2)

Existence of reference [SecurityEventReportInstanceValue](#page-62-0)[.](#page-62-1)

**Table G.6: Added Constraints in R24-11**

113 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

[\[constr\\_9341\]](#page-39-1) CompuMethod in SecurityEventContextDataElement.networkRepresentation [\[constr\\_9342\]](#page-39-2) Allowed range of [SecurityEventContextDataDefinition](#page-85-2).[version](#page-86-0)

[\[constr\\_12001\]](#page-63-3) Existence of attribute [SecurityEventReportInstanceValue](#page-62-0).[id](#page-63-0)

[contextDataElementIdentification](#page-62-1) [\[constr\\_9339\]](#page-37-4) SecurityEventContextDataElement.maxLength usage restriction

**Number Heading**

[\[constr\\_12002\]](#page-65-3)

[\[constr\\_12003\]](#page-66-1)

none

none

none

none

<span id="page-113-0"></span>**H Glossary - Terms and Acronyms**

Filter Chain A set of consecutive filters which is applied to Security Events-Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

Security Extract The Security Extract specifies which security events are handled

Security Event Type A security event type can be identified by its security event type

Security Events Onboard Security Events are instances of security event types

Security Event Memory A user defined diagnostic event memory which is independent of

Qualified Security Events Security events which pass their filter chain are regarded as Qualified Security Events.

Security Operation Centre Organization of security and domain experts who are analyzing

**Table H.1: Terms**

ARXML AUTOSAR XML, i.e. AUTOSAR Extensible Markup Language ECU Electronic Control Unit (in AUTOSAR context, an ECU runs a

ECU-HW Electronic Control Unit Hardware, i.e. the physical housing of one

114 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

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

<span id="page-113-2"></span>**H.2 Acronyms**

<span id="page-113-1"></span>**H.1 Terms**

Manager

porter

**Acronym Description**

SOC Security Operation Centre SOP Start Of Production SWCL Software Cluster

**Table H.2: Acronyms**

115 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

Attempt to install an intermediate certificate.

Attempt to update an intermediate certificate.

A SEv cannot be handled because there are no more event buffers available to process the

The context data of an incoming event cannot be stored because there are no more context

The current traffic exceeds a configured traffic

An error occurred when sending a QSEv via

A security event raised when a QSEv has to be dropped due to insufficient QSEv buffers

A SEv cannot be handled because there are no more event buffers available to process the

The context data of an incoming event cannot be stored because there are no more context

The current traffic exceeds a configured traffic

An error occurred when sending a QSEv via

Signal or group signal is received with

An ethernet datagram was dropped due the

An ethernet datagram was dropped due to

MAC was same as source MAC in an incoming

Depending on the context data this could indicate suspicious CAN activity.

Depending on the context data this could indicate suspicious CAN activity.

A security event raised when a QSEv has to be dropped due to insufficient QSEv buffers

certificate chain was not successful.

event.

limitation.

available.

event.

limitation.

available.

frame.

unexpected value.

double VLAN tag.

invalid CrtlIdx/VLAN.

Ethertype is not known.

PDU.

PDU.

data buffers available.

data buffers available.

<span id="page-115-0"></span>**I Security Events in Use**

The following Table [I.1](#page-0-0) lists all [SecurityEventDefinition](#page-16-1) used in AUTOSAR.

2 KeyM SEV\_CERT\_ROOT\_UPD\_REQ Attempt to update an existing root certificate.

5 KeyM SEV\_CERT\_VERIF\_FAILED A request to verify a certificate against a

1 KeyM SEV\_CERT\_ROOT\_INST\_REQ Attempt to install a root certificate.

*ID Owner Name Description*

3 KeyM SEV\_CERT\_INTERMEDIATE\_INST\_ REQ

4 KeyM SEV\_CERT\_INTERMEDIATE\_UPD\_ REQ

46 IdsM SEV\_IDSM\_NO\_EVENT\_BUFFER\_

47 IdsM SEV\_IDSM\_NO\_CONTEXT\_DATA\_

48 IdsM SEV\_IDSM\_TRAFFIC\_LIMITATION\_

46 AIDSM SEV\_IDSM\_NO\_EVENT\_BUFFER\_

47 AIDSM SEV\_IDSM\_NO\_CONTEXT\_DATA\_

48 AIDSM SEV\_IDSM\_TRAFFIC\_LIMITATION\_

49 AIDSM SEV\_IDSM\_COMMUNICATION\_

89 Com SEV\_COM\_RX\_SIGNAL\_VALUE\_

15 EthIf SEV\_ETH\_DROP\_UNKNOWN\_

16 EthIf SEV\_ETH\_DROP\_VLAN\_DOUBLE\_ TAG

87 AIDSM SEV\_IDSM\_NO\_QUALIFIED\_

49 IdsM SEV\_IDSM\_COMMUNICATION\_

87 IdsM SEV\_IDSM\_NO\_QUALIFIED\_

AVAILABLE

EXCEEDED

AVAILABLE

EXCEEDED

UNEXPECTED

ETHERTYPE

ERROR

BUFFER\_AVAILABLE

ERROR

BUFFER\_AVAILABLE

EVENT\_BUFFER\_AVAILABLE

EVENT\_BUFFER\_AVAILABLE

17 EthIf SEV\_ETH\_DROP\_INV\_VLAN An ethernet datagram was dropped due to an

18 EthIf SEV\_ETH\_DROP\_MAC\_COLLISION Ethernet datagram was dropped because local

5

116 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

19 CANIF SEV\_CAN\_TX\_ERROR\_DETECTED A transmission related error was detected.

20 CANIF SEV\_CAN\_RX\_ERROR\_DETECTED A reception related error was detected.

configuration and was received via a UDP

SoAd dropped a message. The message contains at least one PDU which violates stack configuration and was received via a UDP socket. The violation relates to the length of the PDUs compared to the overall length of the

SoAd received a UDP message which violates stack configuration and was dropped. No suitable socket connection matching to

SoAd rejected a TCP connection. The connection request violates stack configuration.

configuration and was received via a TCP

detected (either received or generated) by TLS.

A TLS connection was successfully

MAC verification of a received PDU failed.

Failed to get freshness value from FvM.

mismatch on IPv4 layer.

mismatch on IPv6 layer.

mismatch on TCP layer.

mismatch on UDP layer.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch within the ICMP protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

4

22 CANIF SEV\_CAN\_ERRORSTATE\_BUSOFF The CAN controller transitioned to state busoff. 6 SoAd SEV\_DROP\_PDU\_RX\_UDP SoAd dropped a PDU. The PDU violates stack

50 SoAd SEV\_DROP\_PDU\_RX\_TCP SoAd dropped a PDU. The PDU violates stack

10 TcpIp SEV\_ARP\_IP\_ADDR\_CONFLICT Received local IP address in ARP reply for

11 TcpIp SEV\_TCP\_DROP\_INV\_PORT Dropped TCP packet because of invalid

12 TcpIp SEV\_UDP\_DROP\_INV\_PORT Dropped UDP packet because of invalid

13 TcpIp SEV\_IPV4\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV4

14 TcpIp SEV\_IPV6\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV6

90 TcpIp SEV\_TLS\_ERROR An alert message (warning or fatal) was

92 TcpIp SEV\_TLS\_CONNECTION\_CLOSED A TLS connection was closed normally.

passive.

socket.

message.

socket.

address.

address.

established.

different MAC.

destination TCP-Port.

destination UDP-Port.

configuration was found.

21 CANIF SEV\_CAN\_ERRORSTATE\_PASSIVE The CAN controller transitioned to state

*ID Owner Name Description*

7 SoAd SEV\_DROP\_MSG\_RX\_UDP\_

8 SoAd SEV\_DROP\_MSG\_RX\_UDP\_

9 SoAd SEV\_REJECTED\_TCP\_

91 TcpIp SEV\_TLS\_CONNECTION\_

44 SecOC SEV\_SECOC\_MAC\_VERIFICATION\_ FAILED

45 SecOC SEV\_SECOC\_FRESHNESS\_NOT\_

51 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

52 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

53 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

54 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

55 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

56 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

57 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

LENGTH

SOCKET

CONNECTION

ESTABLISHED

AVAILABLE

IPV4\_MISMATCH

IPV6\_MISMATCH

ICMP\_MISMATCH

TCP\_MISMATCH

UDP\_MISMATCH

SOMEIP\_MISMATCH

SOMEIPSD\_MISMATCH

5

117 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch on generic inspection level.

A network packet was blocked due to the maximal number of open TCP connections was

A network packet was blocked due to TCP

A network packet was blocked due to an invalid

A network packet was blocked due to the rate

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch within the ICMP protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch on generic inspection level.

A network packet was blocked due to the maximal number of open TCP connections was

A network packet was blocked due to TCP

A network packet was blocked due to an invalid

A network packet was blocked due to the rate

A network packet was blocked due to a rule

ICV generation for a FUP message has failed.

ICV verification of a FUP message has failed.

mismatch in the DoIP protocol.

reached.

timeout.

TCP state transition.

limit was reached.

mismatch on data link layer.

A network packet was blocked due to per-stream filtering in the switch.

mismatch in the DoIP protocol.

reached.

timeout.

TCP state transition.

limit was reached.

mismatch on data link layer.

mismatch on IPv4 layer.

mismatch on IPv6 layer.

mismatch on TCP layer.

mismatch on UDP layer.

4

*ID Owner Name Description*

DDS\_MISMATCH

DOIP\_MISMATCH

TCP\_TIMEOUT

RATELIMIT

GENERIC\_MISMATCH

TCP\_MAXCONNECTIONS

TCP\_STATETRANSITION

DATALINKLAYER\_MISMATCH

PERSTREAMFILTERING

IPV4\_MISMATCH

IPV6\_MISMATCH

ICMP\_MISMATCH

TCP\_MISMATCH

UDP\_MISMATCH

DDS\_MISMATCH

DOIP\_MISMATCH

TCP\_TIMEOUT

RATELIMIT

GENERIC\_MISMATCH

TCP\_MAXCONNECTIONS

TCP\_STATETRANSITION

DATALINKLAYER\_MISMATCH

5

118 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

GENERATION\_FAILED

VERIFICATION\_FAILED

SOMEIP\_MISMATCH

SOMEIPSD\_MISMATCH

58 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

59 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

60 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

61 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

62 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

63 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

64 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

77 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

51 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

52 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

53 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

54 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

55 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

56 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

57 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

58 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

59 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

60 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

61 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

62 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

63 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

64 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

77 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

66 CanTSyn SEV\_TSYN\_CAN\_ICV\_

67 CanTSyn SEV\_TSYN\_CAN\_ICV\_

83 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_BY\_

Failed to get freshness value from FvM.

GlobalTimeFollowUpTimeout).

has failed.

message failed.

message failed.

CKN/CAK).

supported.

failed.

TTL still valid.

Denied) was returned.

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (CanTSyn

ICV generation for a Sync message has failed.

ICV verification of a received Sync message

ICV generation for a Follow\_Up message failed.

Failed to get freshness value from FvM.

ICV verification of a received Follow\_Up

Failed to get freshness value from FvM.

ICV verification of a received Follow\_Up

Failed to get freshness value from FvM.

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

Event triggered when the authentication during the MKA communication has failed (wrong

Event triggered when there is no Cipher Suite

ACL check for a subscribe event group request

SD rejected Offer for a ServiceInstance which is already offered by a different endpoint and

Tester has sent a diagnostic request without meeting the server's security level requirements for that service. NRC 0x33 (securityAccess

GlobalTimeFollowUpTimeout).

GlobalTimeFollowUpTimeout).

communication has expired.

MKA communication is not enable.

Event triggered when during the MKA communication the port number has changed.

ACL check for a service offer failed.

ACL check for a method request failed.

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

ICV generation for a Follow\_Up message failed.

4

*ID Owner Name Description*

NOT\_AVAILABLE

SEQUENCE\_ERROR

GENERATION\_FAILED

VERIFICATION\_FAILED

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

NOT\_AVAILABLE

SEQUENCE\_ERROR

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

SEQUENCE\_ERROR

79 CP\_SWS\_Mka SEV\_MKA\_TIMEOUT Event triggered when the timeout for the MKA

80 CP\_SWS\_Mka SEV\_MKA\_PORT\_NOT\_ENABLED Event triggered when the indicated port for the

5

119 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

68 CanTSyn SEV\_TSYN\_CAN\_FRESHNESS\_

69 CanTSyn SEV\_TSYN\_CAN\_MSG\_

70 FrTSyn SEV\_TSYN\_FR\_ICV\_

71 FrTSyn SEV\_TSYN\_FR\_ICV\_

73 EthTSyn SEV\_TSYN\_ETH\_ICV\_

74 EthTSyn SEV\_TSYN\_ETH\_ICV\_

76 EthTSyn SEV\_TSYN\_ETH\_MSG\_

73 TS SEV\_TSYN\_ETH\_ICV\_

74 TS SEV\_TSYN\_ETH\_ICV\_

76 TS SEV\_TSYN\_ETH\_MSG\_

72 FrTSyn SEV\_TSYN\_FR\_FRESHNESS\_

75 EthTSyn SEV\_TSYN\_ETH\_FRESHNESS\_

75 TS SEV\_TSYN\_ETH\_FRESHNESS\_

78 CP\_SWS\_Mka SEV\_MKA\_AUTHENTICATION\_

81 CP\_SWS\_Mka SEV\_MKA\_CIPHER\_SUITE\_NOT\_

82 CP\_SWS\_Mka SEV\_MKA\_PORT\_NUMBER\_

84 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

85 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

86 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

88 Sd SEV\_SOME\_IP\_SD\_DUPLICATE\_ OFFER

100 Dcm SEV\_UDS\_SECURITY\_ACCESS\_

NEEDED

FAILURE

SUPPORTED

FAILED\_OFFER

FAILED\_EVENT\_SUBSCRIPTION

FAILED\_METHOD\_REQUEST

CHANGE

A diagnostic request was received while the required authentication to execute this service is not given. NRC 0x34 (authentication

Successful unlocked the ECU (via Security

Unlocking of the ECU (via Security Access SID

Succesfully authenticated (via Authentication

Authentication (via Authentication SID 0x29)

Diagnostic data identifier has been written by

requested by SID 0x2E WriteDataByIdentifier,

Data has been written into memory by SID

An upload / download sequence has been requested successfully with SID 0x34 or SID

An upload / download sequence has been requested with SID 0x34 or SID 0x35, but failed

A file transfer sequence has been requested

A file transfer sequence has been requested

The control of a communication has been requested by service SID 0x28 Communication

The control of a communication has been requested by service SID 0x28 Communication

DTC information has been cleared by SID 0x14

by SID 0x14 ClearDiagnosticInformation, but

Control of DTC setting has been requested by service SID 0x85 ControlDTCSetting, but failed.

ECU has been reset by SID 0x11 ECUReset.

The control of a routine has been requested by service SID 0x31 RoutineControl successfully.

The control of a routine has been requested by service SID 0x31 RoutineControl, but failed.

The control of a DTC setting has been requested by service SID 0x85 Control

Writting of Data into memory has been requested by SID 0x3D WriteMemoryBy

SID 0x2E WriteDataByIdentifier

0x3D WriteMemoryByAddress

successfully with SID 0x38.

with SID 0x38, but failed

Control successfully.

Control, but failed.

failed.

ClearDiagnosticInformation.

DTCSetting successfully.

ECUReset, but failed.

Address, but failed

Required) was returned.

Access SID 0x27)

0x27) failed

SID 0x29)

but failed

0x35

failed

4

107 Dcm SEV\_UDS\_WRITE\_DATA\_FAILED Change of Diagnostic data identifier has been

117 Dcm SEV\_UDS\_CLEAR\_DTC\_FAILED Clearing DTC information has been requested

121 Dcm SEV\_UDS\_ECU\_RESET\_FAILED ECU Reset has been requested by SID 0x11

5

120 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*ID Owner Name Description*

NEEDED

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_SUCCESSFUL

TRANSFER\_SUCCESSFUL

CONTROL\_SUCCESSFUL

SETTING\_SUCCESSFUL

SETTING\_FAILED

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_FAILED

TRANSFER\_FAILED

CONTROL\_FAILED

SUCCESSFUL

FAILED

FAILED

101 Dcm SEV\_UDS\_AUTHENTICATION\_

102 Dcm SEV\_UDS\_SECURITY\_ACCESS\_

103 Dcm SEV\_UDS\_SECURITY\_ACCESS\_ FAILED

104 Dcm SEV\_UDS\_AUTHENTICATION\_

105 Dcm SEV\_UDS\_AUTHENTICATION\_

108 Dcm SEV\_UDS\_WRITE\_MEMORY\_

109 Dcm SEV\_UDS\_WRITE\_MEMORY\_

110 Dcm SEV\_UDS\_REQUEST\_UP\_

111 Dcm SEV\_UDS\_REQUEST\_UP\_

112 Dcm SEV\_UDS\_REQUEST\_FILE\_

113 Dcm SEV\_UDS\_REQUEST\_FILE\_

114 Dcm SEV\_UDS\_COMMUNICATION\_

115 Dcm SEV\_UDS\_COMMUNICATION\_

116 Dcm SEV\_UDS\_CLEAR\_DTC\_

118 Dcm SEV\_UDS\_CONTROL\_DTC\_

119 Dcm SEV\_UDS\_CONTROL\_DTC\_

122 Dcm SEV\_UDS\_ROUTINE\_CONTROL\_

123 Dcm SEV\_UDS\_ROUTINE\_CONTROL\_ FAILED

120 Dcm SEV\_UDS\_ECU\_RESET\_

106 Dcm SEV\_UDS\_WRITE\_DATA\_

IOControl operation has been requested by service SID 0x2F InputOutputControlBy

service SID 0x2F InputOutputControlBy

Tester has sent a diagnostic request without meeting the server's security level requirements for that service. NRC 0x33 (securityAccess

A diagnostic request was received while the required authentication to execute this service is not given. NRC 0x34 (authentication

Successful unlocked the ECU (via Security

Unlocking of the ECU (via Security Access SID

Succesfully authenticated (via Authentication

Authentication (via Authentication SID 0x29)

Diagnostic data identifier has been written by

requested by SID 0x2E WriteDataByIdentifier,

An upload / download sequence has been requested successfully with SID 0x34 or SID

An upload / download sequence has been requested with SID 0x34 or SID 0x35, but failed

A file transfer sequence has been requested

A file transfer sequence has been requested

The control of a communication has been requested by service SID 0x28 Communication

The control of a communication has been requested by service SID 0x28 Communication

DTC information has been cleared by SID 0x14

by SID 0x14 ClearDiagnosticInformation, but

Control of DTC setting has been requested by service SID 0x85 ControlDTCSetting, but failed.

ECU has been reset by SID 0x11 ECUReset.

The control of a DTC setting has been requested by service SID 0x85 Control

SID 0x2E WriteDataByIdentifier

successfully with SID 0x38.

with SID 0x38, but failed

Control successfully.

Control, but failed.

failed.

ClearDiagnosticInformation.

DTCSetting successfully.

ECUReset, but failed.

Identifier successfully.

Identifier, but failed.

Denied) was returned.

Required) was returned.

Access SID 0x27)

0x27) failed

SID 0x29)

but failed

0x35

failed

4

125 Dcm SEV\_UDS\_IO\_CONTROL\_FAILED IOControl operation has been requested by

107 DM SEV\_UDS\_WRITE\_DATA\_FAILED Change of Diagnostic data identifier has been

117 DM SEV\_UDS\_CLEAR\_DTC\_FAILED Clearing DTC information has been requested

121 DM SEV\_UDS\_ECU\_RESET\_FAILED ECU Reset has been requested by SID 0x11

5

121 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

*ID Owner Name Description*

SUCCESSFUL

124 Dcm SEV\_UDS\_IO\_CONTROL\_

100 DM SEV\_UDS\_SECURITY\_ACCESS\_

101 DM SEV\_UDS\_AUTHENTICATION\_

102 DM SEV\_UDS\_SECURITY\_ACCESS\_

103 DM SEV\_UDS\_SECURITY\_ACCESS\_ FAILED

104 DM SEV\_UDS\_AUTHENTICATION\_

105 DM SEV\_UDS\_AUTHENTICATION\_

106 DM SEV\_UDS\_WRITE\_DATA\_

110 DM SEV\_UDS\_REQUEST\_UP\_

111 DM SEV\_UDS\_REQUEST\_UP\_

112 DM SEV\_UDS\_REQUEST\_FILE\_

113 DM SEV\_UDS\_REQUEST\_FILE\_

114 DM SEV\_UDS\_COMMUNICATION\_

115 DM SEV\_UDS\_COMMUNICATION\_

116 DM SEV\_UDS\_CLEAR\_DTC\_

118 DM SEV\_UDS\_CONTROL\_DTC\_

119 DM SEV\_UDS\_CONTROL\_DTC\_

120 DM SEV\_UDS\_ECU\_RESET\_

NEEDED

NEEDED

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_SUCCESSFUL

TRANSFER\_SUCCESSFUL

CONTROL\_SUCCESSFUL

SETTING\_SUCCESSFUL

SETTING\_FAILED

SUCCESSFUL

DOWNLOAD\_FAILED

TRANSFER\_FAILED

CONTROL\_FAILED

SUCCESSFUL

FAILED

The control of a routine has been requested by service SID 0x31 RoutineControl successfully.

The control of a routine has been requested by service SID 0x31 RoutineControl, but failed.

Access violation with respect to reporting of

was not successful.

successfully.

checkpoint.

4

93 UCM SEV\_SW\_UPDATE\_FAILED A SW update operation was requested, but it

**Table I.1: Security Events**

122 of 122 Document ID 980: AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

94 UCM SEV\_SW\_UPDATE\_SUCCESS A SW update operation was executed

*ID Owner Name Description*

SUCCESSFUL

CHECKPOINT

122 DM SEV\_UDS\_ROUTINE\_CONTROL\_

123 DM SEV\_UDS\_ROUTINE\_CONTROL\_ FAILED

65 PHM SEV\_ACCESSVIOLATION\_PHM\_