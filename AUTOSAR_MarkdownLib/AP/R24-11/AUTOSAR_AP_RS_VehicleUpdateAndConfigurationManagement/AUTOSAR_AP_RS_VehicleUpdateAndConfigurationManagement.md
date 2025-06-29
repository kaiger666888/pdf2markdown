and Configuration Management

• Introduced standardized trace points

• Migration of document from standard RS Update And Configuration Management

requirements

**Document Title** Requirements on Vehicle Update

**Document Change History**

1 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1097

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-14-0) 15

[6 References](#page-15-0) 16

[A Appendix](#page-16-0) 17

[B Change history of AUTOSAR traceable items](#page-17-0) 18

[lease R23-11](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [B.1.1 Added Requirements in R23-11](#page-17-2) . . . . . . . . . . . . . . . . . 18 [B.1.2 Changed Requirements in R23-11](#page-17-3) . . . . . . . . . . . . . . . . 18 [B.1.3 Deleted Requirements in R23-11](#page-17-4) . . . . . . . . . . . . . . . . . 18

[lease R24-11](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [B.2.1 Added Requirements in R24-11](#page-18-1) . . . . . . . . . . . . . . . . . 19 [B.2.2 Changed Requirements in R24-11](#page-18-2) . . . . . . . . . . . . . . . . 19 [B.2.3 Deleted Requirements in R24-11](#page-18-3) . . . . . . . . . . . . . . . . . 19

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-17-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-18-0)

3 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Functional Cluster initialization](#page-7-1) . . . . . . . . . . . . . . . . . . 8 [4.2.2 V-UCM](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.3 Update coordination and safety](#page-8-0) . . . . . . . . . . . . . . . . . . 9 [4.2.4 Versions reporting](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.5 History, progress and status](#page-10-1) . . . . . . . . . . . . . . . . . . . 11 [4.2.6 Validation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.7 Standardization of Log and Trace Messages](#page-12-0) . . . . . . . . . . 13 [4.3 Non-Functional Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirements quality](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.2 Requirements identification](#page-4-4) . . . . . . . . . . . . . . . . . . . . 5 [2.2.3 Requirements status](#page-4-5) . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

and removal of software safely and securely.

This document specifies the requirements of the AUTOSAR Adaptive Platform on the Vehicle Update and Configuration Management ([V-UCM](#page-5-1)). The motivation of [V-UCM](#page-5-1) is to provide a standardized way to coordinate within a vehicle the installation, update

4 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

No content, including subchapters.

<span id="page-4-4"></span>**2.2.2 Requirements identification**

<span id="page-4-3"></span>**2.2.1 Requirements quality**

<span id="page-4-5"></span>**2.2.3 Requirements status**

([\[1\]](#page-15-1)).

Traceability ([\[1\]](#page-15-1)).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

**Term Description:**

<span id="page-5-12"></span><span id="page-5-11"></span><span id="page-5-9"></span><span id="page-5-8"></span><span id="page-5-7"></span><span id="page-5-6"></span><span id="page-5-5"></span><span id="page-5-4"></span><span id="page-5-2"></span>Adaptive Application see AUTOSAR TR Glossary AUTOSAR Adaptive Platform see AUTOSAR TR Glossary Functional Cluster see AUTOSAR TR Glossary Service see AUTOSAR TR Glossary Electronic Control Unit see AUTOSAR TR Glossary Machine see AUTOSAR TR Glossary Manifest see AUTOSAR TR Glossary Software Package see AUTOSAR TR Glossary Software Cluster see AUTOSAR TR Glossary Vehicle Package see AUTOSAR TR Glossary Vehicle State Manager see [\[2\]](#page-15-2) AUTOSAR Glossary

refer to the correct document.

ule that are not included in the AUTOSAR TR Glossary.

<span id="page-5-10"></span>UCM Update and Configuration Management

<span id="page-5-3"></span>vehicle Backend Backend is a server hosting Software Packages

The glossary below includes acronyms and abbreviations relevant to the [V-UCM](#page-5-1) mod-

<span id="page-5-1"></span>V-UCM V-UCM is distributing packages and coordinating an update campaign in a

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

Below acronyms and abbreviations relevant for this document are included in the AU-TOSAR TR Glossary. This is to avoid duplicate definition of the technical term. And to

**Table 3.2: Reference to Technical Terms**

6 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-6-0"></span>**4 Requirements Specification**

<span id="page-6-1"></span>**4.1 Functional Overview**

• Interact with [Backend](#page-5-3) to:

[Package](#page-5-5)

campaign

• Recovery in case of failure

in [Vehicle Package](#page-5-5)

**–** Authenticate [Vehicle Package](#page-5-5)

patch them to targeted [ECU](#page-5-7)s

• Interact with [Vehicle State Manager](#page-5-8):

[Cluster](#page-5-9)s involved in the update campaign

• Interact with Human Driver about update campaign:

• Provide information of installed software in vehicle

• Provide information of update campaigns history

fore starting campaign

TOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement.

This chapter describes all requirements driving the work to define the AU-

One of the declared goals of the [AUTOSAR Adaptive Platform](#page-5-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. [V-UCM](#page-5-1) provides services for updating the software and its configuration in a vehicle. [V-UCM](#page-5-1) is coordinating an update campaign within the vehicle. Therefore this document includes requirements on the following functionalities:

**–** Identify [Software Clusters](#page-5-4) that could be updated, installed or removed

**–** Confirm dependencies between [Software Clusters](#page-5-4) within vehicle be-

**–** Inform [Backend](#page-5-3) of needed [Software Packages](#page-5-6), receives them and dis-

**–** Inform which safety conditions that have to be applied according to [Vehicle](#page-5-5)

**–** Share the computed vehicle state to other Applications or [Functional](#page-5-9)

**–** Provides campaign state to trigger interaction with Human during update

**–** Get vehicle modification approval or consent from Human when configured

7 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-7-0"></span>**4.2 Functional Requirements**

<span id="page-7-1"></span>**4.2.1 Functional Cluster initialization**

<span id="page-7-4"></span>**[RS\_VUCM\_00046] [V-UCM](#page-5-1) initialization** *Upstream requirements:* [RS\\_Main\\_00514](#page-14-1)

*Use Case:* Startup of functional cluster

<span id="page-7-3"></span>**[RS\_VUCM\_00038] [V-UCM](#page-5-1) shall interact with driver**

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00011](#page-14-2)

–

*Description:* [V-UCM](#page-5-1) shall be initialized before starting to provide any services.

*Description:* [V-UCM](#page-5-1) shall notify the driver intended actions of the campaign and act

8 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

In order to make sure a vehicle update is performed in a state where the vehicle can safely perform the update if required, driver interaction,

according to the driver's feedback

*Use Case:* Update of safety critical application in a vehicle

acknowledgment and action are needed.

Calling APIs from uninitialized Functional Clusters that depend on prior

initialization cannot be performed properly and may lead to undefined behavior. Therefore the API is only offered after internal initialization is completed.

d

c

d

c

*Rationale:*

*Supporting Material:*

<span id="page-7-2"></span>**4.2.2 V-UCM**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-8-1"></span>**[RS\_VUCM\_00036] [V-UCM](#page-5-1) shall use platform communication services for inter-**

*Rationale:* In order for [V-UCM](#page-5-1) to distribute received [Software Packages](#page-5-6), it needs to

<span id="page-8-2"></span>**[RS\_VUCM\_00043] [V-UCM](#page-5-1) shall orchestrate a software update campaign accord-**

*Rationale:* [V-UCM](#page-5-1) shall be instructed in which sequence and with what conditions an

9 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

To control an update campaign, the [V-UCM](#page-5-1) will get from the [Backend](#page-5-3) the [Vehicle Package](#page-5-5) as unique input. Thus, [V-UCM](#page-5-1) shall be able to parse them and understand how it shall conduct the related update campaign operations.

discover the other [UCM](#page-5-10)s that could perform any modifications within the vehicle.

*Upstream requirements:* [RS\\_Main\\_00011,](#page-14-2) [RS\\_Main\\_00501,](#page-14-3) [RS\\_Main\\_00503](#page-14-4)

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-7)s update

*Upstream requirements:* [RS\\_Main\\_00011,](#page-14-2) [RS\\_Main\\_00150,](#page-14-5) [RS\\_Main\\_00650](#page-14-6)

update shall be performed

*Description:* [V-UCM](#page-5-1) shall know all [UCM](#page-5-10)s reachable in Vehicle.

**acting with [UCM](#page-5-10)s**

*Dependencies:* –

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Status:* DRAFT

–

<span id="page-8-0"></span>**4.2.3 Update coordination and safety**

**ing to the [Vehicle Package](#page-5-5)'s [Manifest](#page-5-11)**

*Status:* DRAFT

*Use Case:* Vehicle update

–

<span id="page-9-0"></span>**[RS\_VUCM\_00035] [V-UCM](#page-5-1) shall coordinate software update in a vehicle across**

<span id="page-9-1"></span>**[RS\_VUCM\_00037] [V-UCM](#page-5-1) shall ensure it is safe to perform any modification to**

*Description:* [V-UCM](#page-5-1) shall start any update, removal or install of [Software Packages](#page-5-6)

10 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

*Rationale:* [Software Package](#page-5-6) can have big or no impact on vehicle safety

have to consider vehicle safety.

depending of safety requirements and kind of [Software Package](#page-5-6)

Performing an update of autonomous driving features will require for instance to have vehicle standing still, closed doors, etc. but a simple service might not

There could be dependencies between [Machine](#page-5-12)s or [ECU](#page-5-7)s that shall be

resolved by a central entity in the vehicle and that require specific processing or

*Upstream requirements:* [RS\\_Main\\_00011,](#page-14-2) [RS\\_Main\\_00503,](#page-14-4) [RS\\_SAF\\_10027](#page-14-7)

[Software Packages](#page-5-6)s in several [ECU](#page-5-7)s

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-7)s update

*Description:* [V-UCM](#page-5-1) is responsible of coordinating the distribution and processing of

**multiple [Electronic Control Unit](#page-5-7)s**

–

*Status:* DRAFT

–

activation ordering

*Upstream requirements:* [RS\\_Main\\_00011,](#page-14-2) [RS\\_SAF\\_10038](#page-14-8)

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Supporting Material:*

**the vehicle**

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-10-2"></span>**[RS\_VUCM\_00033] [V-UCM](#page-5-1) shall support reporting version information of a com-**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-14-5) [RS\\_Main\\_00491,](#page-14-9) [RS\\_Main\\_00503,](#page-14-4) [RS\\_Main\\_00650](#page-14-6)

*Description:* The [V-UCM](#page-5-1) shall provide functionality to retrieve version information describing

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

the software installed in a complete vehicle.

<span id="page-10-3"></span>**[RS\_VUCM\_00034] [V-UCM](#page-5-1) shall record all [V-UCM](#page-5-1)'s action history**

*Description:* [V-UCM](#page-5-1) shall keep history of campaign and aggregate all UCMs history.

*Rationale:* Keeping history can be needed for Legal reasons or to help troubleshoot failing

11 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

Support could be proposed to vehicle driver if an update is failing. Also, failing updates can be critical information for an OEM willing to monitor release of an

*Upstream requirements:* [RS\\_Main\\_00491,](#page-14-9) [RS\\_Main\\_00650](#page-14-6)

updates.

update.

–

through vehicle's lifecycle.

<span id="page-10-0"></span>**4.2.4 Versions reporting**

*Status:* DRAFT

–

<span id="page-10-1"></span>**4.2.5 History, progress and status**

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**plete vehicle**

*Dependencies:* –

*Supporting Material:*

d

c

d

c

<span id="page-11-1"></span>**[RS\_VUCM\_00042][V-UCM](#page-5-1) shall provide an interface to read the state of an update**

*Description:* [V-UCM](#page-5-1) shall inform [Backend](#page-5-3) at what stage is the update campaign for instance

*Rationale:* If a vehicle update is failing, it is important to know which [UCM](#page-5-10) and at what state

<span id="page-11-2"></span>**[RS\_VUCM\_00039] [V-UCM](#page-5-1) shall prevent processing of compromised [Vehicle](#page-5-5)**

*Description:* [V-UCM](#page-5-1) shall verify [Vehicle Packages](#page-5-5) integrity and authenticity using strong

*Rationale:* A [Vehicle Package](#page-5-5) may be subject to attacks during an OTA transmission

*Use Case:* Authentication and consistency check of [Vehicle Package](#page-5-5) prevents any changes to the Adaptive Platform from a malicious package.

12 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

and state of the art cryptographic techniques

**campaign**

d

c

d

c

*Status:* DRAFT

*Use Case:* Vehicle update

*Status:* DRAFT

–

–

*Dependencies:* –

<span id="page-11-0"></span>**4.2.6 Validation**

*Dependencies:* –

*Supporting Material:*

**[Packages](#page-5-5)**

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00491,](#page-14-9) [RS\\_Main\\_01008](#page-14-10)

during and OTA update.

any failure occurred.

*Upstream requirements:* [RS\\_Main\\_00514,](#page-14-1) [RS\\_Main\\_01008](#page-14-10)

<span id="page-12-0"></span>**4.2.7 Standardization of Log and Trace Messages**

*Status:* DRAFT

*Dependencies:* ara::log

d

c

*Rationale:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_01026](#page-14-11)

–

process.

campaign result.

*Use Case:* Tracing of different phases of update campaign.

<span id="page-12-1"></span>**[RS\_VUCM\_00047] [UCM](#page-5-10) shall support standardized trace points**

*Description:* [V-UCM](#page-5-1) shall support standardized trace points during the update campaign

13 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

Providing standardized trace points during update campaign provides information of the ongoing events during different phases of campaign like vehicle package transfer, software package transfer, package processing and

<span id="page-13-0"></span>**4.3 Non-Functional Requirements**

14 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

No content.

[\[RS\\_VUCM\\_00037\]](#page-9-1) [\[RS\\_VUCM\\_00038\]](#page-7-3)

[\[RS\\_VUCM\\_00033\]](#page-10-2) [\[RS\\_VUCM\\_00043\]](#page-8-2)

[\[RS\\_VUCM\\_00033\]](#page-10-2) [\[RS\\_VUCM\\_00035\]](#page-9-0)

[\[RS\\_VUCM\\_00033\]](#page-10-2) [\[RS\\_VUCM\\_00034\]](#page-10-3)

[\[RS\\_VUCM\\_00039\]](#page-11-2) [\[RS\\_VUCM\\_00042\]](#page-11-1)

[\[RS\\_VUCM\\_00043\]](#page-8-2)

[\[RS\\_VUCM\\_00042\]](#page-11-1)

[\[RS\\_VUCM\\_00036\]](#page-8-1)

[\[RS\\_VUCM\\_00036\]](#page-8-1)

[\[RS\\_VUCM\\_00043\]](#page-8-2)

[\[RS\\_VUCM\\_00047\]](#page-12-1)

[\[RS\\_VUCM\\_00035\]](#page-9-0)

[\[RS\\_VUCM\\_00037\]](#page-9-1)

<span id="page-14-0"></span>**5 Requirements Tracing**

<span id="page-14-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-14-3"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts

<span id="page-14-4"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-14-6"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and

<span id="page-14-10"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

<span id="page-14-11"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-14-7"></span>**[RS\_SAF\_10027]** AUTOSAR shall provide mechanisms

<span id="page-14-8"></span>**[RS\_SAF\_10038]** AUTOSAR shall provide mechanisms

configuration.

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

communication and application

download of data and software

communication with off-board entities

profiling on the target and onboard

to support that the safety relevant software is only updated/upgraded in a state that cannot cause a hazardous situation.

to prevent the loss of a valid

software at runtime.

of these.

The following table references the features specified in [\[3\]](#page-15-3) and links to the fulfillments

<span id="page-14-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_VUCM\\_00035\]](#page-9-0) [\[RS\\_VUCM\\_00036\]](#page-8-1)

<span id="page-14-9"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_VUCM\\_00033\]](#page-10-2) [\[RS\\_VUCM\\_00034\]](#page-10-3)

<span id="page-14-1"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_VUCM\\_00039\]](#page-11-2) [\[RS\\_VUCM\\_00046\]](#page-7-4)

**Table 5.1: Requirements Tracing**

15 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-15-0"></span>**6 References**

<span id="page-15-2"></span>[2] Glossary

<span id="page-15-1"></span>[1] Standardization Template

<span id="page-15-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

16 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

17 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

<span id="page-16-0"></span>**A Appendix**

No content.

<span id="page-17-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

<span id="page-17-2"></span>**B.1.1 Added Requirements in R23-11**

**Number Heading**

[\[RS\\_VUCM\\_00035\]](#page-9-0)

[\[RS\\_VUCM\\_00043\]](#page-8-2)

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-17-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[RS\\_VUCM\\_00033\]](#page-10-2) [V-UCM](#page-5-1) shall support reporting version information of a complete vehicle

[\[RS\\_VUCM\\_00036\]](#page-8-1) [V-UCM](#page-5-1) shall use platform communication services for interacting with [UCM](#page-5-10)s [\[RS\\_VUCM\\_00037\]](#page-9-1) [V-UCM](#page-5-1) shall ensure it is safe to perform any modification to the vehicle

[\[RS\\_VUCM\\_00039\]](#page-11-2) [V-UCM](#page-5-1) shall prevent processing of compromised [Vehicle Packages](#page-5-5) [\[RS\\_VUCM\\_00042\]](#page-11-1) [V-UCM](#page-5-1) shall provide an interface to read the state of an update campaign

**Table B.1: Added Requirements in R23-11**

18 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

[V-UCM](#page-5-1) shall coordinate software update in a vehicle across multiple

[V-UCM](#page-5-1) shall orchestrate a software update campaign according to the

[\[RS\\_VUCM\\_00034\]](#page-10-3) [V-UCM](#page-5-1) shall record all [V-UCM](#page-5-1)'s action history

[\[RS\\_VUCM\\_00038\]](#page-7-3) [V-UCM](#page-5-1) shall interact with driver

[\[RS\\_VUCM\\_00046\]](#page-7-4) [V-UCM](#page-5-1) initialization

<span id="page-17-3"></span>**B.1.2 Changed Requirements in R23-11**

<span id="page-17-4"></span>**B.1.3 Deleted Requirements in R23-11**

[Electronic Control Unit](#page-5-7)s

[Vehicle Package](#page-5-5)'s [Manifest](#page-5-11)

<span id="page-18-0"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.2: Added Requirements in R24-11**

19 of 19 Document ID 1097: AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

**TOSAR Release R24-11**

<span id="page-18-2"></span>**B.2.2 Changed Requirements in R24-11**

<span id="page-18-3"></span>**B.2.3 Deleted Requirements in R24-11**

[\[RS\\_VUCM\\_00047\]](#page-12-1) [UCM](#page-5-10) shall support standardized trace points

<span id="page-18-1"></span>**B.2.1 Added Requirements in R24-11**

**Number Heading**

none

none