**Document Title** Requirements on Automotive API Gateway

**Document Change History**

1 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1115

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 References](#page-15-0) 16

[A Change history of AUTOSAR traceable items](#page-16-0) 17

3 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

[lease R24-11](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.1.1 Added Requirements in R24-11](#page-16-2) . . . . . . . . . . . . . . . . . 17 [A.1.2 Changed Requirements in R24-11](#page-16-3) . . . . . . . . . . . . . . . . 17 [A.1.3 Deleted Requirements in R24-11](#page-17-0) . . . . . . . . . . . . . . . . . 18

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-16-1)

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.3 Non-Functional Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirements identification](#page-4-3) . . . . . . . . . . . . . . . . . . . . 5

**Contents**

This document specifies requirements of AUTOSAR Automotive API Gateway. It is meant to be independent of any particular implementation providing basic information

AUTOSAR for both Adaptive and Classic platform uses its own methodology. As Automotive API Gateway uses regular ara::com communication with its fields, methods and events semantics for in-vehicle communication it needs to combine it with data-centric

4 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

approach focused around VSS data model and VISS protocol.

<span id="page-3-0"></span>**1 Scope of Document**

about aspects of it to be implemented.

This documents presents requirements for:

• VSS to communication primitives mapping,

• minimal subset of VISS protocol features.

• data type constraints,

• service availability,

• units,

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

5 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

<span id="page-4-3"></span>**2.2.1 Requirements identification**

document are to be interpreted as follows.

([\[1\]](#page-15-1)).

Traceability ([\[1\]](#page-15-1)).

force of these words.

the specification.

different course.

this label.

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

another vendor may omit the same item.

provides.)

No content

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

VSS Vehicle Signal Specification

<span id="page-6-2"></span>VISS The Vehicle Information Service Specification

<span id="page-6-1"></span>VISSv2 The Vehicle Information Service Specification version 2

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Automotive

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

API Gateway Requirements that are not included in the AUTOSAR TR Glossary.

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

• VSS adoption rules,

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

*Use Case:* Access Data

• [VISS](#page-6-2) supported features.

<span id="page-7-2"></span>**4.2 Functional Requirements**

datatypes.

<span id="page-7-4"></span>**[AP\_RS\_AAG\_00010] Datatype Mapping** d

*Use Case:* Access Data; Make Data Accessible

[\[2\]](#page-15-2)

Gateway.

This chapter describes all requirements driving the work to define the Automotive API

The AUTOSAR Adaptive Automotive API Gateway interacts with clients providing the

*Description:* The Automotive API Gateway shall enforce the restrictions defined for the VSS

*Rationale:* Compliance with the external interface is required for clients to Access Data.

*Description:* The Automotive API Gateway shall support the mapping of the VSS datatype of a VSS leaf to a different, compatible datatype within the vehicle.

8 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

[\[2\]](#page-15-2) chapter *Data Entry* defines supported datatypes - including their allowed

The datatypes of VSS and the ones within the AUTOSAR environment are defined separately. The Automotive API Gateway needs to be able to connect these two sides. Which concrete data types are compatible is described as part

[VISSv2](#page-6-1) server. This document therefore includes requirements on

• mapping between VSS and ServiceInterfaces element,

<span id="page-7-3"></span>**[AP\_RS\_AAG\_00001] Enforcement of Datatype Restrictions** d

ranges - as well as restrictions for them.

of the realization of this requirement.

<span id="page-8-0"></span>**[AP\_RS\_AAG\_00011] Unit Mapping** d

[\[2\]](#page-15-2)

<span id="page-8-1"></span>**[AP\_RS\_AAG\_00020] Mapping to Field** d

[\[2\]](#page-15-2)

<span id="page-8-2"></span>**[AP\_RS\_AAG\_00021] Mapping to Event** d

ServiceInterface field.

ServiceInterface event.

*Use Case:* Access Data; Make Data Accessible

<span id="page-8-3"></span>**[AP\_RS\_AAG\_00022] Mapping to Methods** d

[\[2\]](#page-15-2)

*Use Case:* Access Data; Make Data Accessible

*Rationale:*

*Supporting Material:*

c

c

c

*Dependencies:* –

*Rationale:* - *Dependencies:* –

*Rationale:* - *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Description:* The Automotive API Gateway shall support the mapping of the VSS unit of a VSS leaf to a different, compatible unit within the vehicle.

*Description:* The Automotive API Gateway shall support the mapping of a VSS leaf to a

*Description:* The Automotive API Gateway shall support the mapping of a VSS leaf to a

*Description:* The Automotive API Gateway shall support the mapping of a VSS leaf to

ServiceInterface methods that have getter or setter semantics.

too implementation specific. That would have to be solved in an application.

*Rationale:* Mapping to methods that do not have getter or setter semantics is considered

5

9 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

realization of this requirement.

*Use Case:* Access Data; Make Data Accessible

The units of VSS and the ones within the AUTOSAR environment are defined separately. The Automotive API Gateway needs to be able to connect these two sides. Which concrete units are compatible is described as part of the

4

*Description:* The Automotive API Gateway shall support the mapping of a VSS leaf to a part

*Description:* For VSS leaves with a struct type the Automotive API Gateway shall use atomic reading and writing of that leafs' data in its in-vehicle interface.

*Rationale:* VSS intends to only use structs when it is important that the data is read or

*Description:* The Automotive API Gateway shall tolerate VSS leaves that do not have a

accessible a simpler and more convenient process.

10 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

Requiring all VSS leaves to be mapped would hinder incremental mapping and extension of the interface. Allowing missing mappings makes making data

*Use Case:* Access Data; Make Data Accessible

<span id="page-9-0"></span>**[AP\_RS\_AAG\_00023] Mapping to Structured Datatype** d

of a structured data type.

<span id="page-9-1"></span>**[AP\_RS\_AAG\_00024] Mapping of Structured Datatype** d

written in an atomic operation.

*Use Case:* Access Data; Make Data Accessible

*Use Case:* Access Data; Make Data Accessible

<span id="page-9-2"></span>**[AP\_RS\_AAG\_00030] Tolerate Missing Mappings** d

mapping.

*Use Case:* Make Data Accessible

[\[2\]](#page-15-2)

[\[2\]](#page-15-2)

[\[2\]](#page-15-2)

[\[2\]](#page-15-2)

*Supporting Material:*

*Rationale:* - *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Supporting Material:*

c

c

c

<span id="page-10-0"></span>**[AP\_RS\_AAG\_00031] Possible Mapping Targets** d

*Use Case:* Access Data; Make Data Accessible

interfaces.

[\[2\]](#page-15-2)

*Use Case:* Access Data; Make Data Accessible

<span id="page-10-2"></span>**[AP\_RS\_AAG\_00033] Mapping of Functionality** d

*Use Case:* Access Data; Make Data Accessible

<span id="page-10-3"></span>**[AP\_RS\_AAG\_00034] Mapping of Errors** d

cumbersome.

[\[3\]](#page-15-3)

[\[2\]](#page-15-2)

*Rationale:* - *Dependencies:* –

*Rationale:* - *Dependencies:* –

*Rationale:* - *Dependencies:* –

*Dependencies:* –

*Use Case:* Access Data

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

c

c

*Description:* The Automotive API Gateway shall map each VSS leaf to either Service

<span id="page-10-1"></span>**[AP\_RS\_AAG\_00032] Association to Concrete Instance of a Service Interface** d

*Description:* The Automotive API Gateway shall map each VSS leaf to instances of service

*Description:* The Automotive API Gateway shall map a VISS request to corresponding

*Description:* The Automotive API Gateway shall map all errors that can occur on requests to

5

11 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

its required Service Interfaces to a VISS error.

*Rationale:* Accessing data without feedback on errors is unnecessarily complex and

activity on its AUTOSAR-facing interfaces.

Interface fields, events, or methods or not have a mapping for it at all.

4

*Description:* The Automotive API Gateway shall offer a VISSv2 service according to [\[3\]](#page-15-3). *Rationale:* VISS was chosen as the protocol through which the Automotive API is offered.

*Description:* The Automotive API Gateway shall support VISS read requests that address

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Use Case:* Access Data

[\[3\]](#page-15-3)

c

c

c

c

[\[3\]](#page-15-3)

<span id="page-11-0"></span>**[AP\_RS\_AAG\_00040] VISS interface** d

[\[3\]](#page-15-3)

*Dependencies:* [\[AP\\_RS\\_AAG\\_00040\]](#page-11-0)

[\[3\]](#page-15-3)

<span id="page-11-2"></span>**[AP\_RS\_AAG\_00051] VISS Subscriptions** d

*Use Case:* Access Data

*Use Case:* Access Data; Make Data Accessible

<span id="page-11-1"></span>**[AP\_RS\_AAG\_00050] VISS Read of Multiple Leaves** d

*Rationale:* This capability is mandated by the VISS specification.

*Description:* The Automotive API Gateway shall support VISS subscriptions.

comparted to a polling style.

*Rationale:* Subscriptions allow more efficient communication in some scenarios

12 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

multiple VSS leaves.

<span id="page-12-0"></span>**[AP\_RS\_AAG\_00052] Ignore VSS Aggregates** d

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

c

c

c

*Dependencies:* –

*Use Case:* Make Data Accessible

[\[2\]](#page-15-2)

*Dependencies:* [\[AP\\_RS\\_AAG\\_00040\]](#page-11-0)

[\[3\]](#page-15-3)

*Dependencies:* [\[AP\\_RS\\_AAG\\_00040\]](#page-11-0)

[\[3\]](#page-15-3)

*Use Case:* Access Data

*Use Case:* Access Data

<span id="page-12-1"></span>**[AP\_RS\_AAG\_00060] VISS Change Filter** d

<span id="page-12-2"></span>**[AP\_RS\_AAG\_00061] VISS Timebased filter** d

<span id="page-12-3"></span>**[AP\_RS\_AAG\_00062] VISS Server Capabilities** d

innovation.

*Rationale:* This filter is mandated by the VISS specification.

*Rationale:* This filter is mandated by the VISS specification.

*Description:* The Automotive API Gateway shall ignore VSS aggregates.

VSS Aggregates are a relatively complex possibility in VSS that would be difficult to take into account in the Automotive API Gateway. The semantics can in the meanwhile also be expressed with structured datatypes. This is why it was considered acceptable to not support them in the Automotive API Gateway.

*Description:* The Automotive API Gateway shall support the change filter as defined in [\[3\]](#page-15-3).

*Description:* The Automotive API Gateway shall support the timebased filter as defined in [\[3\]](#page-15-3).

*Description:* The Automotive API Gateway shall support the dynamic-metadata filter with the

5

13 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

Information about the server capabilities is essential to allow clients to use the full spectrum of what the server offers. Without this capability the clients would be restricted to the common ground which would disincentivize process and

parameter "server\_capabilities" as defined in [\[3\]](#page-15-3).

4

*Description:* The Automotive API Gateway shall enable clients to measure the freshness of

*Description:* The Automotive API Gateway should implement protections against getting

<span id="page-13-2"></span>**[AP\_RS\_AAG\_00080] Limited Request Rate on AUTOSAR-facing Interfaces** d

14 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

Providers of the interfaces have an interest to make their data accessible, but not to be overloaded. To ensure that, the request rate of the Gateway needs to

*Description:* The Automotive API Gateway shall support configurable limitation of the request rate on its AUTOSAR-facing interfaces.

Without information about the freshness of the signal, a client cannot judge what to do with a received value for a signal. The data would be technically still accessible, but its usefulness cannot be decided without freshness information.

*Use Case:* Access Data

[\[3\]](#page-15-3)

<span id="page-13-0"></span>**[AP\_RS\_AAG\_00063] Signal Freshness** d

a received signal.

<span id="page-13-1"></span>**[AP\_RS\_AAG\_00070] Protection from Overloads** d

overloaded.

be restricted.

*Use Case:* Make Data Accessible

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* –

*Rationale:* - *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Use Case:* Access Data

–

*Use Case:* Access Data

–

c

<span id="page-14-1"></span>**[AP\_RS\_AAG\_00081] Signal to Service Capability** d

and would be slower.

<span id="page-14-0"></span>**4.3 Non-Functional Requirements**

There is no non-functional requirements.

*Use Case:* Access Data inside Classic; Make Data Accessible

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Description:* The Automotive API Gateway shall support a signal to service conversion.

15 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

This capability is required so that the Gateway is able to directly interact with AUTOSAR Classic signals. Without it, a separate conversion application would be required, which would be more complex to model, require more resources,

<span id="page-15-0"></span>**5 References**

<span id="page-15-1"></span>[1] Standardization Template

<span id="page-15-2"></span>[2] Vehicle Signal Specification

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-15-3"></span>[3] Vehicle Information Service Specification - Core

[download/v2.0/VISSv2\\\_Core.pdf](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

[https://covesa.github.io/vehicle\\\_signal\\\_specification/](https://covesa.github.io/vehicle_signal_specification/)

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

16 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

<span id="page-16-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

[\[AP\\_RS\\_AAG\\_00001\]](#page-7-3) Enforcement of Datatype Restrictions

[\[AP\\_RS\\_AAG\\_00023\]](#page-9-0) Mapping to Structured Datatype [\[AP\\_RS\\_AAG\\_00024\]](#page-9-1) Mapping of Structured Datatype [\[AP\\_RS\\_AAG\\_00030\]](#page-9-2) Tolerate Missing Mappings [\[AP\\_RS\\_AAG\\_00031\]](#page-10-0) Possible Mapping Targets

[\[AP\\_RS\\_AAG\\_00033\]](#page-10-2) Mapping of Functionality

[\[AP\\_RS\\_AAG\\_00050\]](#page-11-1) VISS Read of Multiple Leaves

[\[AP\\_RS\\_AAG\\_00034\]](#page-10-3) Mapping of Errors [\[AP\\_RS\\_AAG\\_00040\]](#page-11-0) VISS interface

[\[AP\\_RS\\_AAG\\_00051\]](#page-11-2) VISS Subscriptions [\[AP\\_RS\\_AAG\\_00052\]](#page-12-0) Ignore VSS Aggregates [\[AP\\_RS\\_AAG\\_00060\]](#page-12-1) VISS Change Filter [\[AP\\_RS\\_AAG\\_00061\]](#page-12-2) VISS Timebased filter [\[AP\\_RS\\_AAG\\_00062\]](#page-12-3) VISS Server Capabilities

[\[AP\\_RS\\_AAG\\_00063\]](#page-13-0) Signal Freshness

[\[AP\\_RS\\_AAG\\_00070\]](#page-13-1) Protection from Overloads

[\[AP\\_RS\\_AAG\\_00081\]](#page-14-1) Signal to Service Capability

<span id="page-16-3"></span>**A.1.2 Changed Requirements in R24-11**

none

[\[AP\\_RS\\_AAG\\_00032\]](#page-10-1) Association to Concrete Instance of a Service Interface

[\[AP\\_RS\\_AAG\\_00080\]](#page-13-2) Limited Request Rate on AUTOSAR-facing Interfaces

**Table A.1: Added Requirements in R24-11**

17 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

<span id="page-16-2"></span>**A.1.1 Added Requirements in R24-11**

[\[AP\\_RS\\_AAG\\_00010\]](#page-7-4) Datatype Mapping [\[AP\\_RS\\_AAG\\_00011\]](#page-8-0) Unit Mapping [\[AP\\_RS\\_AAG\\_00020\]](#page-8-1) Mapping to Field [\[AP\\_RS\\_AAG\\_00021\]](#page-8-2) Mapping to Event [\[AP\\_RS\\_AAG\\_00022\]](#page-8-3) Mapping to Methods

**Number Heading**

<span id="page-16-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-17-0"></span>**A.1.3 Deleted Requirements in R24-11**

18 of 18 Document ID 1115: AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

none