**Document Title** Requirements on Security

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Document Identification No** 979

Extract Template

**Document Change History**

1 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Requirements](#page-9-0) 10

[2.1 Requirements related to Security Events](#page-9-1) . . . . . . . . . . . . . . . . . 10 [\[RS\\_SECXT\\_00001\] Definition of Security Events](#page-9-2) . . . . . . . . . . . . 10 [\[RS\\_SECXT\\_00023\] Definition of Security Sensor ID for a Security Event](#page-9-3) 10 [\[RS\\_SECXT\\_00009\] Support optional Context Data for Security Events](#page-9-4) 10 [\[RS\\_SECXT\\_00002\] Filter Chains for Security Events](#page-10-0) . . . . . . . . . . 11 [\[RS\\_SECXT\\_00003\] Limitation Filtering for Security Events](#page-10-1) . . . . . . . 11 [\[RS\\_SECXT\\_00012\] Pre-Qualification Provision for Security Events](#page-10-2) . . 11 [\[RS\\_SECXT\\_00004\] Association of Security Event with an ECU/Machine](#page-10-3) 11 [\[RS\\_SECXT\\_00008\] Association of Security Event with a Platform Module](#page-11-0) 12

[\[RS\\_SECXT\\_00005\] Association of Security Event with a Communica-](#page-11-1)

[\[RS\\_SECXT\\_00007\] Definition of Default Reporting Modes for Security](#page-12-1)

[\[RS\\_SECXT\\_00018\] Support definition of Severity Levels at Mapping of](#page-12-2)

[2.2 Requirements related to IdsM instances](#page-13-0) . . . . . . . . . . . . . . . . . 14 [\[RS\\_SECXT\\_00013\] Optional Configuration of IdsM Instances](#page-13-1) . . . . . 14 [\[RS\\_SECXT\\_00014\] Optional Configuration of Timestamp Provisioning](#page-13-2) 14 [\[RS\\_SECXT\\_00015\] Configuration of Timestamp Format](#page-14-0) . . . . . . . . 15

[\[RS\\_SECXT\\_00016\] Optional Configuration of Authentication Provision-](#page-14-1)

[\[RS\\_SECXT\\_00017\] Association of Network Configuration to an IdsM](#page-14-2)

[2.3 Requirements related to AUTOSAR Methodology](#page-15-0) . . . . . . . . . . . . 16 [\[RS\\_SECXT\\_00019\] Support definition of IDS scope and system bound-](#page-15-1)

[\[RS\\_SECXT\\_00020\] Support partial and complete exchange of Security](#page-15-2)

[\[RS\\_SECXT\\_00011\] Specification of AUTOSAR Standardized Security](#page-16-0)

[A.1 Constraint History of this Document according to AUTOSAR R20-11](#page-17-1) . 18 [A.1.1 Added Traceables in R20-11](#page-17-2) . . . . . . . . . . . . . . . . . . 18

[A History of Constraints and Specification Items](#page-17-0) 18

3 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

[\[RS\\_SECXT\\_00010\] Derivation of related ECU-C parameters](#page-15-3) . . . . . . 16

[\[RS\\_SECXT\\_00021\] Association of Security Event with an Application](#page-11-2) . 12 [\[RS\\_SECXT\\_00006\] Support the Persistent Storage of Security Events](#page-12-0) 13

[tion Bus](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[Events](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[Security Events](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[ing for Security Event Messages](#page-14-1) . . . . . . . . . . . . . . . . 15

[Instance](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[aries](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[Extract definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16

[Events](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Guidelines](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.4 Requirements Tracing](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

[A.1.2 Changed Traceables in R20-11](#page-17-3) . . . . . . . . . . . . . . . . . 18 [A.1.3 Deleted Traceables in R20-11](#page-17-4) . . . . . . . . . . . . . . . . . 18

4 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

5 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

<span id="page-5-0"></span>**1 Introduction**

cess

Events

chines of a vehicle

<span id="page-5-1"></span>**1.1 Scope of this document**

process when vehicles are already in the field.

This document collects the requirements on the Security Extract Template.

System Manager (IdsM) instances in the ECUs or machines of a vehicle.

terpretation of binary data received from the IdsM instances of vehicles.

In short, the key aspects for the usage of the Security Extract are:

The main purpose of the Security Extract is to define Security Events and their properties as input to the Intrusion Detection System of a vehicle's electronics. The Security Extract can serve as an exchange file to collect the Security Events and their properties from multiple sources during the development process as well as during a maintenance

A Security Extract file is used to configure the Security Events of Intrusion Detection

It may further be used, for example, as input for a "Security Incident and Event Management" (SIEM) system as part of a "Security Operation Center" (SOC) enabling in-

• Collect Security Event definitions from multiple sources during development pro-

• Input to configuration of Security Events for IdsM instances of ECUs and ma-

• Input for SIEM systems enabling interpretation of binary data related to Security

6 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

<span id="page-6-0"></span>**1.2 Document Conventions**

([\[1\]](#page-4-0)).

Traceability ([\[1\]](#page-4-0)).

Existing specifications shall be referenced (in form of a single requirement). Differ-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

ences to these specifications are specified as additional requirements.

All requirements shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

8 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

if it cannot be split up in further requirements.

<span id="page-7-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

Currently no requirements tracing is provided for this document. Requirement tracing

9 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

<span id="page-8-0"></span>**1.4 Requirements Tracing**

will be included in later revision.

<span id="page-9-0"></span>**2 Requirements**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

*Rationale:*

*Supporting Material:*

c*()*

<span id="page-9-1"></span>**2.1 Requirements related to Security Events**

*Description:* The Security Extract shall support the definition and configuration of Security

that processes these events and the associated information.

<span id="page-9-3"></span>**[RS\_SECXT\_00023] Definition of Security Sensor ID for a Security Event** d

*Description:* The Security Extract shall support the definition of a security sensor ID for a

*Rationale:* It shall be possible to associate a security event with the numerical identifier of

<span id="page-9-4"></span>**[RS\_SECXT\_00009] Support optional Context Data for Security Events** d

*Description:* The Security Extract shall support the definition of optional context data specific

10 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

*Rationale:* It shall be possible to configure that a given Security Event is reported with

It shall be possible to convey events and associated information related to security from a sensor (realized as hardware or software) to a software module

<span id="page-9-2"></span>**[RS\_SECXT\_00001] Definition of Security Events** d

Events.

*Use Case:* Report a Security Event

Security Event.

a security sensor. *Use Case:* Identify the source of a Security Event

for a Security Event.

additional context data.

*Use Case:* Report a Security Event with additional context data

<span id="page-10-0"></span>**[RS\_SECXT\_00002] Filter Chains for Security Events** d

<span id="page-10-1"></span>**[RS\_SECXT\_00003] Limitation Filtering for Security Events** d

*Use Case:* Limit Processing Load caused by Security Events

Security Events by the IdsM.

*Use Case:* Report Pre-Qualified Security Events

Events.

Events.

*Use Case:* Filter Security Events

*Description:* The Security Extract shall support the definition of filter chains for Security

*Rationale:* It shall be possible to chain filters for Security Events such that a multi-stage filtering composed of several algorithms can be implemented.

*Description:* The Security Extract shall support the definition of limitation filters for Security

prevent exceeding capabilities of subsequent processing stages.

*Rationale:* It shall be possible to limit further processing of Security Events in order to

<span id="page-10-2"></span>**[RS\_SECXT\_00012] Pre-Qualification Provision for Security Events** d

provided for a specific Security Event or not.

*Description:* The Security Extract shall support the definition whether pre-qualification is

<span id="page-10-3"></span>**[RS\_SECXT\_00004] Association of Security Event with an ECU/Machine** d

11 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

Alternatively to qualification by filtering, a (smart) sensor shall be able to report pre-qualified Security Events that shall directly be processed as qualified

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

*Supporting Material:*

c*()*

*Description:* The Security Extract shall support the definition of a relation between Security Events and the ECU on which they are detected and reported.

*Rationale:* It shall be possible to configure that a given Security Event is reported by a

<span id="page-11-0"></span>**[RS\_SECXT\_00008] Association of Security Event with a Platform Module** d

*Rationale:* It shall be possible to configure that a given Security Event is reported for a

<span id="page-11-1"></span>**[RS\_SECXT\_00005] Association of Security Event with a Communication Bus** d

with regard to the related communication bus.

<span id="page-11-2"></span>**[RS\_SECXT\_00021] Association of Security Event with an Application** d

12 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

given communication bus.

*Use Case:* Report a Security Event for a given communication bus

*Rationale:* It shall be possible to configure that a given Security Event is reported for a

functional cluster (for Adaptive Platform)

given platform module.

*Use Case:* Report a Security Event for a given platform module

The Security Extract shall support the definition of a relation between Security Events and a platform module that is the subject of the security issue. A platform module is a basic software module (for Classic Platform) or a

The Security Extract shall support the definition of a relation between Security Events and a communication bus if the Security Event is used to report issues

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

c*()*

given ECU

*Use Case:* Report a Security Event on a given ECU

The Security Extract shall support the definition of a relation between Security

Events and applications (Software Components for Classic Platform or

Adaptive Applications) that are subject of the security issue.

*Rationale:* It shall be possible to configure that a given Security Event is reported by a

<span id="page-12-0"></span>**[RS\_SECXT\_00006] Support the Persistent Storage of Security Events** d

*Description:* The Security Extract shall support the configuration of persistency for given

*Rationale:* It shall be possible to configure that a given set of Security Events is stored persistently on the ECU where it has been detected.

<span id="page-12-1"></span>**[RS\_SECXT\_00007] Definition of Default Reporting Modes for Security Events** d

*Description:* The Security Extract shall support the configuration of default reporting modes with different levels of details for the Security Events.

<span id="page-12-2"></span>**[RS\_SECXT\_00018] Support definition of Severity Levels at Mapping of Security**

13 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

*Use Case:* Store a Security Event on the ECU where it has been detected

*Use Case:* Report Security Events with different levels of details

given application.

Security Events.

*Use Case:* Report a Security Event for a given application

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c*()*

c*()*

**Events** d

*Description:*

*Supporting Material:*

c*()*

*Description:* The Security Extract shall support the definition of severity levels individually for Security Events when they are mapped to an ECU or a machine.

The Security Extract shall support the optional definition and partial

respective IdsM instance will run on Adaptive or on Classic Platform.

*Rationale:* The Security Extract shall contribute partially to the configuration of IdsM

<span id="page-13-2"></span>**[RS\_SECXT\_00014] Optional Configuration of Timestamp Provisioning** d

*Rationale:* It shall be configurable whether an IdsM instance adds timestamp information

14 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

to its reported Security Events or not. *Use Case:* Optionally report timestamp information for Security Events

configuration of one or multiple IdsM instances independent of whether each

The Security Extract shall support the configuration whether an IdsM instance provides timestamp information for reported Security Events and, if it does, whether this timestamp information is in AUTOSAR standardized format or not.

*Rationale:* It shall be possible to configure the severity levels for Security Events depending on their mapping to IdsM instances. *Use Case:* Report a Security Event with additional severity level information

<span id="page-13-0"></span>**2.2 Requirements related to IdsM instances**

<span id="page-13-1"></span>**[RS\_SECXT\_00013] Optional Configuration of IdsM Instances** d

instances in addition to Security Events *Use Case:* Optionally define and partially configure IdsM instances

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

*Supporting Material:*

c*()*

The Security Extract shall support the configuration which format the IdsM uses

timestamp format can potentially be AUTOSAR standardized, standardized by

For both the AUTOSAR Classic and Adaptive Platforms, the Security Extract shall support the optional configuration of requiring an IdsM instance to add authentication information (i.e. a signature) to all Security Event messages it

For both the AUTOSAR Classic and Adaptive Platforms, the Security Extract Template shall describe how the association of an IdsM instance with its

when adding timestamp information to reported Security Events. The

other authorities, company-standardized or arbitrarily defined.

<span id="page-14-1"></span>**[RS\_SECXT\_00016] Optional Configuration of Authentication Provisioning for**

*Rationale:* The Security Extract shall support the IdsM instance configuration in terms of

*Use Case:* Optionally define and partially configure an IdsM instance on Adaptive Platform

<span id="page-14-2"></span>**[RS\_SECXT\_00017] Association of Network Configuration to an IdsM Instance** d

*Rationale:* The Security Extract shall support the IdsM instance configuration in terms of

15 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

network configuration is to be defined.

*Use Case:* Optionally define and partially configure an IdsM instance

network configuration.

*Rationale:* Different companies and projects are expected to use different timestamp

<span id="page-14-0"></span>**[RS\_SECXT\_00015] Configuration of Timestamp Format** d

formats for reported Security Events *Use Case:* Report timestamp information with configurable format

sends onto a network.

network configuration.

*Type:* draft

*Dependencies:* –

**Security Event Messages** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

c*()*

<span id="page-15-0"></span>**2.3 Requirements related to AUTOSAR Methodology**

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

**definitions** d

*Rationale:*

*Supporting Material:*

*Rationale:*

c*()*

*Type:* draft

*Dependencies:* –

*Type:* draft

c*()*

<span id="page-15-1"></span>**[RS\_SECXT\_00019] Support definition of IDS scope and system boundaries** d

*Description:* The Security Extract shall support the definition of the scope (i.e. the system boundaries) of an IDS under design and implementation.

system-level capabilities of these IDS system parts.

<span id="page-15-2"></span>**[RS\_SECXT\_00020] Support partial and complete exchange of Security Extract**

*Description:* The Security Extract shall support partial as well as complete exchange of its

independently of the others as the IDS design allows.

*Description:* The Security Extract shall support the derivation of ECU-C parameters related

5

16 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

The Security Extract, being on system (M2) level, has to provide the required information to derive the configuration parameters (M1 level) related to Security Events for the IdsM module of an ECU. Regarding the AUTOSAR Methodology, it is therefore similarly used as the Diagnostic Extract or the ECU Extract.

To enable distributed development of an IDS, multiple development partners contribute to a Security Extract file describing the whole IDS design. These contributors need to be able to specify their part of the Security Extract as

definitions between development partners.

<span id="page-15-3"></span>**[RS\_SECXT\_00010] Derivation of related ECU-C parameters** d

to Security Events for the IdsM module.

*Use Case:* System-level description of an IDS

*Use Case:* Distributed development of an IDS

An IDS design typically involves a subset of all ECUs inside a vehicle. Each ECU of this subset shall be able to report individually defined and/or adapted security events. Therefore, for development of an IDS, the Security Extract needs to be able to define all system parts belonging to an IDS and the specific

4

<span id="page-16-0"></span>**[RS\_SECXT\_00011] Specification of AUTOSAR Standardized Security Events** d

*Description:* The Security Extract shall support specification of AUTOSAR standardized

17 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

Together with the introduction of the Intrusion Detection System Manager, AUTOSAR will also provide standardized Security Events for existing BSW modules (Classic Platform) or Functional Clusters (Adaptive Platform). These standardized Security Events shall be specified using the Security Extract Template to enable automatic processing for document generation (single

*Use Case:* Derive ECU-C configuration parameters for IdsM

Security Events.

source principle).

*Use Case:* Specify AUTOSAR standardized Security Events

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

<span id="page-17-0"></span>**A History of Constraints and Specification Items**

**R20-11**

none

none

<span id="page-17-2"></span>**A.1.1 Added Traceables in R20-11**

[\[RS\\_SECXT\\_00001\]](#page-9-2) Security Event

[\[RS\\_SECXT\\_00002\]](#page-10-0) Security Event Filtering

<span id="page-17-3"></span>**A.1.2 Changed Traceables in R20-11**

<span id="page-17-4"></span>**A.1.3 Deleted Traceables in R20-11**

[\[RS\\_SECXT\\_00003\]](#page-10-1) Association of Security Event with an Ecu

[\[RS\\_SECXT\\_00004\]](#page-10-3) Association of Security Event with a communication bus

[\[RS\\_SECXT\\_00007\]](#page-12-1) Association of Security Event with a basic software module

**Table A.1: Added Traceables in R20-11**

18 of 18 Document ID 979: AUTOSAR\_RS\_SecurityExtractTemplate

[\[RS\\_SECXT\\_00005\]](#page-11-1) Support the persistent storage of security events [\[RS\\_SECXT\\_00006\]](#page-12-0) Support different reporting modes for security events

**Number Heading**

<span id="page-17-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**