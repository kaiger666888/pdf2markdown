**Document Title** Requirements on Security Extract Template

**Document Change History**

1 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

• No content changes

• No content changes

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 979

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Requirements](#page-9-0) 10

[2.1 Requirements related to Security Events](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [\[RS\\_SECXT\\_00001\] Definition of Security Events](#page-9-2) . . . . . . . . . . . . . 10 [\[RS\\_SECXT\\_00023\] Definition of Security Sensor ID for a Security Event](#page-9-3) 10 [\[RS\\_SECXT\\_00009\] Support optional Context Data for Security Events](#page-9-4) . 10 [\[RS\\_SECXT\\_00002\] Filter Chains for Security Events](#page-10-0) . . . . . . . . . . . 11 [\[RS\\_SECXT\\_00003\] Limitation Filtering for Security Events](#page-10-1) . . . . . . . . 11 [\[RS\\_SECXT\\_00012\] Pre-Qualification Provision for Security Events](#page-10-2) . . . 11 [\[RS\\_SECXT\\_00004\] Association of Security Event with an ECU/Machine](#page-10-3) 11 [\[RS\\_SECXT\\_00008\] Association of Security Event with a Platform Module](#page-11-0) 12

[\[RS\\_SECXT\\_00005\] Association of Security Event with a Communica-](#page-11-1)

[\[RS\\_SECXT\\_00007\] Definition of Default Reporting Modes for Security](#page-12-1)

[\[RS\\_SECXT\\_00018\] Support definition of Severity Levels at Mapping of](#page-12-2)

[2.2 Requirements related to IdsM instances](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [\[RS\\_SECXT\\_00013\] Optional Configuration of IdsM Instances](#page-13-1) . . . . . . 14 [\[RS\\_SECXT\\_00014\] Optional Configuration of Timestamp Provisioning](#page-13-2) . 14 [\[RS\\_SECXT\\_00015\] Configuration of Timestamp Format](#page-13-3) . . . . . . . . . 14

[\[RS\\_SECXT\\_00016\] Optional Configuration of Authentication Provision-](#page-14-0)

[\[RS\\_SECXT\\_00017\] Association of Network Configuration to an IdsM](#page-14-1)

[2.3 Requirements related to AUTOSAR Methodology](#page-14-2) . . . . . . . . . . . . . 15 [\[RS\\_SECXT\\_00019\] Support definition of IDS scope and system bound-](#page-14-3)

[\[RS\\_SECXT\\_00020\] Support partial and complete exchange of Security](#page-15-0)

[\[RS\\_SECXT\\_00011\] Specification of AUTOSAR Standardized Security](#page-15-2)

[A.1 Traceable item history of this document according to AUTOSAR R20-11](#page-17-1) 18 [A.1.1 Added Requirements in R20-11](#page-17-2) . . . . . . . . . . . . . . . . . 18

[A Change history of AUTOSAR traceable items](#page-17-0) 18

3 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

[\[RS\\_SECXT\\_00010\] Derivation of related ECU-C parameters](#page-15-1) . . . . . . . 16

[\[RS\\_SECXT\\_00021\] Association of Security Event with an Application](#page-11-2) . . 12 [\[RS\\_SECXT\\_00006\] Support the Persistent Storage of Security Events](#page-12-0) . 13

[tion Bus](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[Events](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[Security Events](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[ing for Security Event Messages](#page-14-0) . . . . . . . . . . . . . . . . . 15

[Instance](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[aries](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[Extract definitions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[Events](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Guidelines](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.4 Requirements Tracing](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A.1.2 Changed Requirements in R20-11](#page-17-3) . . . . . . . . . . . . . . . . 18 [A.1.3 Deleted Requirements in R20-11](#page-17-4) . . . . . . . . . . . . . . . . . 18 [A.2 Traceable item history of this document according to AUTOSAR R22-11](#page-17-5) 18 [A.2.1 Added Requirements in R22-11](#page-17-6) . . . . . . . . . . . . . . . . . 18 [A.2.2 Changed Requirements in R22-11](#page-17-7) . . . . . . . . . . . . . . . . 18 [A.2.3 Deleted Requirements in R22-11](#page-18-0) . . . . . . . . . . . . . . . . . 19 [A.3 Traceable item history of this document according to AUTOSAR R23-11](#page-18-1) 19 [A.3.1 Added Requirements in R23-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.3.2 Changed Requirements in R23-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.3.3 Deleted Requirements in R23-11](#page-18-4) . . . . . . . . . . . . . . . . . 19

4 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-4-1"></span>[2] Main Requirements

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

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

6 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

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

8 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

if it cannot be split up in further requirements.

<span id="page-7-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

[\[RS\\_SECXT\\_00003\]](#page-10-1) [\[RS\\_SECXT\\_00004\]](#page-10-3) [\[RS\\_SECXT\\_00005\]](#page-11-1) [\[RS\\_SECXT\\_00006\]](#page-12-0) [\[RS\\_SECXT\\_00007\]](#page-12-1) [\[RS\\_SECXT\\_00008\]](#page-11-0) [\[RS\\_SECXT\\_00009\]](#page-9-4) [\[RS\\_SECXT\\_00010\]](#page-15-1) [\[RS\\_SECXT\\_00011\]](#page-15-2) [\[RS\\_SECXT\\_00012\]](#page-10-2) [\[RS\\_SECXT\\_00013\]](#page-13-1) [\[RS\\_SECXT\\_00014\]](#page-13-2) [\[RS\\_SECXT\\_00015\]](#page-13-3) [\[RS\\_SECXT\\_00016\]](#page-14-0) [\[RS\\_SECXT\\_00017\]](#page-14-1) [\[RS\\_SECXT\\_00018\]](#page-12-2) [\[RS\\_SECXT\\_00019\]](#page-14-3) [\[RS\\_SECXT\\_00020\]](#page-15-0) [\[RS\\_SECXT\\_00021\]](#page-11-2) [\[RS\\_SECXT\\_00023\]](#page-9-3)

The following table references the requirements specified in [\[2\]](#page-4-1) and links to the fulfill-

**Table 1.1: RequirementsTracing**

9 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

<span id="page-8-1"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_SECXT\\_00001\]](#page-9-2) [\[RS\\_SECXT\\_00002\]](#page-10-0)

<span id="page-8-0"></span>**1.4 Requirements Tracing**

**Requirement Description Satisfied by**

ment of these.

<span id="page-9-0"></span>**2 Requirements**

*Rationale:*

*Supporting Material:*

d

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Supporting Material:*

*Supporting Material:*

<span id="page-9-1"></span>**2.1 Requirements related to Security Events**

Events.

*Use Case:* Report a Security Event

Security Event.

a security sensor. *Use Case:* Identify the source of a Security Event

for a Security Event.

additional context data.

*Use Case:* Report a Security Event with additional context data

<span id="page-9-2"></span>**[RS\_SECXT\_00001]**{DRAFT} **Definition of Security Events** d

*Description:* The Security Extract shall support the definition and configuration of Security

that processes these events and the associated information.

<span id="page-9-3"></span>**[RS\_SECXT\_00023]**{DRAFT} **Definition of Security Sensor ID for a Security Event**

*Description:* The Security Extract shall support the definition of a security sensor ID for a

*Rationale:* It shall be possible to associate a security event with the numerical identifier of

<span id="page-9-4"></span>**[RS\_SECXT\_00009]**{DRAFT} **Support optional Context Data for Security Events** d

*Description:* The Security Extract shall support the definition of optional context data specific

10 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Rationale:* It shall be possible to configure that a given Security Event is reported with

It shall be possible to convey events and associated information related to security from a sensor (realized as hardware or software) to a software module

<span id="page-10-0"></span>**[RS\_SECXT\_00002]**{DRAFT} **Filter Chains for Security Events** d

Events.

Events.

*Use Case:* Filter Security Events

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

d

*Supporting Material:*

*Description:* The Security Extract shall support the definition of filter chains for Security

*Rationale:* It shall be possible to chain filters for Security Events such that a multi-stage filtering composed of several algorithms can be implemented.

*Description:* The Security Extract shall support the definition of limitation filters for Security

prevent exceeding capabilities of subsequent processing stages.

*Rationale:* It shall be possible to limit further processing of Security Events in order to

<span id="page-10-2"></span>**[RS\_SECXT\_00012]**{DRAFT} **Pre-Qualification Provision for Security Events** d

*Description:* The Security Extract shall support the definition whether pre-qualification is

<span id="page-10-3"></span>**[RS\_SECXT\_00004]**{DRAFT} **Association of Security Event with an ECU/Machine**

*Description:* The Security Extract shall support the definition of a relation between Security Events and the ECU on which they are detected and reported.

5

11 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Rationale:* It shall be possible to configure that a given Security Event is reported by a

Alternatively to qualification by filtering, a (smart) sensor shall be able to report pre-qualified Security Events that shall directly be processed as qualified

provided for a specific Security Event or not.

<span id="page-10-1"></span>**[RS\_SECXT\_00003]**{DRAFT} **Limitation Filtering for Security Events** d

*Use Case:* Limit Processing Load caused by Security Events

Security Events by the IdsM.

*Use Case:* Report Pre-Qualified Security Events

given ECU

*Use Case:* Report a Security Event on a given ECU

4

<span id="page-11-0"></span>**[RS\_SECXT\_00008]**{DRAFT} **Association of Security Event with a Platform Mod-**

*Rationale:* It shall be possible to configure that a given Security Event is reported for a

<span id="page-11-1"></span>**[RS\_SECXT\_00005]**{DRAFT} **Association of Security Event with a Communica-**

with regard to the related communication bus.

*Rationale:* It shall be possible to configure that a given Security Event is reported for a

<span id="page-11-2"></span>**[RS\_SECXT\_00021]**{DRAFT} **Association of Security Event with an Application** d

Adaptive Applications) that are subject of the security issue.

5

12 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Rationale:* It shall be possible to configure that a given Security Event is reported by a

functional cluster (for Adaptive Platform)

given platform module.

given communication bus.

given application.

*Use Case:* Report a Security Event for a given application

*Use Case:* Report a Security Event for a given communication bus

*Use Case:* Report a Security Event for a given platform module

The Security Extract shall support the definition of a relation between Security Events and a platform module that is the subject of the security issue. A platform module is a basic software module (for Classic Platform) or a

The Security Extract shall support the definition of a relation between Security Events and a communication bus if the Security Event is used to report issues

The Security Extract shall support the definition of a relation between Security

Events and applications (Software Components for Classic Platform or

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**tion Bus** d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

**ule** d

4

<span id="page-12-0"></span>**[RS\_SECXT\_00006]**{DRAFT} **Support the Persistent Storage of Security Events** d

*Description:* The Security Extract shall support the configuration of persistency for given

*Rationale:* It shall be possible to configure that a given set of Security Events is stored persistently on the ECU where it has been detected.

<span id="page-12-1"></span>**[RS\_SECXT\_00007]**{DRAFT} **Definition of Default Reporting Modes for Security**

*Description:* The Security Extract shall support the configuration of default reporting modes with different levels of details for the Security Events.

<span id="page-12-2"></span>**[RS\_SECXT\_00018]**{DRAFT} **Support definition of Severity Levels at Mapping of**

*Description:* The Security Extract shall support the definition of severity levels individually for Security Events when they are mapped to an ECU or a machine.

13 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Rationale:* It shall be possible to configure the severity levels for Security Events depending on their mapping to IdsM instances. *Use Case:* Report a Security Event with additional severity level information

*Use Case:* Store a Security Event on the ECU where it has been detected

*Use Case:* Report Security Events with different levels of details

Security Events.

*Supporting Material:*

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

**Security Events** d

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**Events** d

<span id="page-13-0"></span>**2.2 Requirements related to IdsM instances**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

d

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

<span id="page-13-1"></span>**[RS\_SECXT\_00013]**{DRAFT} **Optional Configuration of IdsM Instances** d

*Rationale:* The Security Extract shall contribute partially to the configuration of IdsM

<span id="page-13-2"></span>**[RS\_SECXT\_00014]**{DRAFT} **Optional Configuration of Timestamp Provisioning**

*Rationale:* It shall be configurable whether an IdsM instance adds timestamp information

instances in addition to Security Events *Use Case:* Optionally define and partially configure IdsM instances

to its reported Security Events or not. *Use Case:* Optionally report timestamp information for Security Events

<span id="page-13-3"></span>**[RS\_SECXT\_00015]**{DRAFT} **Configuration of Timestamp Format** d

formats for reported Security Events *Use Case:* Report timestamp information with configurable format

The Security Extract shall support the optional definition and partial

respective IdsM instance will run on Adaptive or on Classic Platform.

configuration of one or multiple IdsM instances independent of whether each

The Security Extract shall support the configuration whether an IdsM instance provides timestamp information for reported Security Events and, if it does, whether this timestamp information is in AUTOSAR standardized format or not.

The Security Extract shall support the configuration which format the IdsM uses

timestamp format can potentially be AUTOSAR standardized, standardized by

when adding timestamp information to reported Security Events. The

other authorities, company-standardized or arbitrarily defined.

14 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Rationale:* Different companies and projects are expected to use different timestamp

<span id="page-14-0"></span>**[RS\_SECXT\_00016]**{DRAFT} **Optional Configuration of Authentication Provision-**

*Rationale:* The Security Extract shall support the IdsM instance configuration in terms of

*Use Case:* Optionally define and partially configure an IdsM instance on Adaptive Platform

<span id="page-14-1"></span>**[RS\_SECXT\_00017]**{DRAFT} **Association of Network Configuration to an IdsM**

*Rationale:* The Security Extract shall support the IdsM instance configuration in terms of

<span id="page-14-3"></span>**[RS\_SECXT\_00019]**{DRAFT} **Support definition of IDS scope and system bound-**

*Description:* The Security Extract shall support the definition of the scope (i.e. the system boundaries) of an IDS under design and implementation.

system-level capabilities of these IDS system parts.

5

15 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

An IDS design typically involves a subset of all ECUs inside a vehicle. Each ECU of this subset shall be able to report individually defined and/or adapted security events. Therefore, for development of an IDS, the Security Extract needs to be able to define all system parts belonging to an IDS and the specific

network configuration is to be defined.

*Use Case:* Optionally define and partially configure an IdsM instance

<span id="page-14-2"></span>**2.3 Requirements related to AUTOSAR Methodology**

For both the AUTOSAR Classic and Adaptive Platforms, the Security Extract shall support the optional configuration of requiring an IdsM instance to add authentication information (i.e. a signature) to all Security Event messages it

For both the AUTOSAR Classic and Adaptive Platforms, the Security Extract Template shall describe how the association of an IdsM instance with its

**ing for Security Event Messages** d

sends onto a network.

network configuration.

network configuration.

*Use Case:* System-level description of an IDS

*Description:*

*Supporting Material:*

**Instance** d

*Description:*

*Supporting Material:*

**aries** d

*Rationale:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

4

<span id="page-15-0"></span>**[RS\_SECXT\_00020]**{DRAFT} **Support partial and complete exchange of Security**

*Description:* The Security Extract shall support partial as well as complete exchange of its

independently of the others as the IDS design allows.

<span id="page-15-1"></span>**[RS\_SECXT\_00010]**{DRAFT} **Derivation of related ECU-C parameters** d

to Security Events for the IdsM module.

*Use Case:* Derive ECU-C configuration parameters for IdsM

Security Events.

source principle).

*Description:* The Security Extract shall support the derivation of ECU-C parameters related

<span id="page-15-2"></span>**[RS\_SECXT\_00011]**{DRAFT} **Specification of AUTOSAR Standardized Security**

5

16 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

Together with the introduction of the Intrusion Detection System Manager, AUTOSAR will also provide standardized Security Events for existing BSW modules (Classic Platform) or Functional Clusters (Adaptive Platform). These standardized Security Events shall be specified using the Security Extract Template to enable automatic processing for document generation (single

*Description:* The Security Extract shall support specification of AUTOSAR standardized

To enable distributed development of an IDS, multiple development partners contribute to a Security Extract file describing the whole IDS design. These contributors need to be able to specify their part of the Security Extract as

The Security Extract, being on system (M2) level, has to provide the required information to derive the configuration parameters (M1 level) related to Security Events for the IdsM module of an ECU. Regarding the AUTOSAR Methodology, it is therefore similarly used as the Diagnostic Extract or the ECU Extract.

definitions between development partners.

*Use Case:* Distributed development of an IDS

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**Events** d

*Rationale:*

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

**Extract definitions** d

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

4

17 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

*Use Case:* Specify AUTOSAR standardized Security Events

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-8-1)*

*Supporting Material:*

<span id="page-17-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR R20-11**

**Number Heading**

[\[RS\\_SECXT\\_00001\]](#page-9-2) Security Event

<span id="page-17-2"></span>**A.1.1 Added Requirements in R20-11**

[\[RS\\_SECXT\\_00002\]](#page-10-0) Security Event Filtering

<span id="page-17-3"></span>**A.1.2 Changed Requirements in R20-11**

<span id="page-17-4"></span>**A.1.3 Deleted Requirements in R20-11**

**AUTOSAR R22-11**

<span id="page-17-6"></span>**A.2.1 Added Requirements in R22-11**

<span id="page-17-7"></span>**A.2.2 Changed Requirements in R22-11**

none

none

none

none

[\[RS\\_SECXT\\_00003\]](#page-10-1) Association of Security Event with an Ecu

[\[RS\\_SECXT\\_00004\]](#page-10-3) Association of Security Event with a communication bus

[\[RS\\_SECXT\\_00007\]](#page-12-1) Association of Security Event with a basic software module

**Table A.1: Added Requirements in R20-11**

<span id="page-17-5"></span>**A.2 Traceable item history of this document according to**

18 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

[\[RS\\_SECXT\\_00005\]](#page-11-1) Support the persistent storage of security events [\[RS\\_SECXT\\_00006\]](#page-12-0) Support different reporting modes for security events

<span id="page-17-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-18-0"></span>**A.2.3 Deleted Requirements in R22-11**

**AUTOSAR R23-11**

<span id="page-18-2"></span>**A.3.1 Added Requirements in R23-11**

<span id="page-18-3"></span>**A.3.2 Changed Requirements in R23-11**

<span id="page-18-4"></span>**A.3.3 Deleted Requirements in R23-11**

<span id="page-18-1"></span>**A.3 Traceable item history of this document according to**

19 of 19 Document ID 979: AUTOSAR\_FO\_RS\_SecurityExtractTemplate

none

none

none

none