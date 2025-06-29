AUTOSAR FO Release 1.5.1

1 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

**Document Change History**

No content changes

Editorial changes

No content changes

No content changes

No content changes

Editorial changes

"Foundation"-- Editorial changes

Editorial changes

Editorial changes

Editorial changes

--Migration of document to standard

Editorial rework of [RS\_PO\_00005]

**Date Release Changed by Change Description**

**Document Title** Project Objectives

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-03-29 1.5.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Document Identification No** 599

**Document Status** Final

**Part of Standard Release** 1.5.1

2018-10-31 1.5.0 AUTOSAR

2018-03-29 1.4.0 AUTOSAR

2017-12-08 1.3.0 AUTOSAR

2017-10-27 1.2.0 AUTOSAR

2017-03-31 1.1.0 AUTOSAR

2016-11-30 1.0.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

AUTOSAR FO Release 1.5.1

No content changes

Editorial changes

new template

054).

Update of requirement numbering

Extracted Project Objectives (UID

 Major rework and update of all Project Objectives to (a) reflect current results and (b) the future

focus of the project.

and layout of table according to the

599) from Main Requirements (UID

2 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2019-03-29 1.5.1 AUTOSAR

2018-10-31 1.5.0 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR FO Release 1.5.1

3 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

AUTOSAR FO Release 1.5.1

4 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

1 [Scope of the document.........................................................................................](#page-4-0) 5 2 [How to read this document...................................................................................](#page-5-0) 6 2.1 Conventions used [.................................................................................................](#page-5-1) 6 3 The AUTOSAR project objectives [........................................................................](#page-6-0) 7 3.1 [\[RS\\_PO\\_00001\] AUTOSAR shall support the transferability of software............](#page-6-1) 7 3.2 [\[RS\\_PO\\_00002\] AUTOSAR shall support the scalability to different vehicle](#page-6-2) 

and platform variants. [...........................................................................................](#page-6-2) 7

[domains.................................................................................................................](#page-6-3) 7

[automotive software..............................................................................................](#page-7-0) 8

[systems.................................................................................................................](#page-7-1) 8

resources. [.............................................................................................................](#page-8-0) 9

[partners.................................................................................................................](#page-8-1) 9

[automotive ECUs................................................................................................](#page-9-0) 10

[automotive standards and state-of-the-art technologies....................................](#page-9-1) 10

4 [References..........................................................................................................](#page-10-0) 11

3.3 [\[RS\\_PO\\_00003\] AUTOSAR shall support a broad variety of functional](#page-6-3) 

3.5 [\[RS\\_PO\\_00005\] AUTOSAR shall support the development of dependable](#page-7-1) 

3.6 [\[RS\\_PO\\_00006\] AUTOSAR shall support sustainable utilization of natural](#page-8-0) 

3.7 [\[RS\\_PO\\_00007\] AUTOSAR shall support the collaboration between various](#page-8-1) 

3.8 [\[RS\\_PO\\_00008\] AUTOSAR shall standardize basic software functionality of](#page-9-0) 

3.4 [\[RS\\_PO\\_00004\] AUTOSAR shall define an open architecture for](#page-7-0) 

3.9 [\[RS\\_PO\\_00009\] AUTOSAR shall support applicable international](#page-9-1) 

**Table of Content**

AUTOSAR FO Release 1.5.1

5 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of the document**

a fundamental base to derive these specific requirements.

technical product AUTomotive Open System ARchitecture.

AUTOSAR.

Each AUTOSAR Partner has committed to the top level project objectives (PO) of

The project objectives are the top level requirements of the AUTOSAR standard and get further refined in order to get broken down into the specific technical requirements. For this purpose, the AUTOSAR Project Objectives are established as

The term AUTOSAR is used as a synonym of the development partnership and the

AUTOSAR FO Release 1.5.1

6 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

choosing a different course.

feature the option provides.)

any behavior described with this label.

<span id="page-5-1"></span>**2.1 Conventions used**

Each project objective has its unique identifier starting with the prefix "RS\_PO\_" (for "Requirements of Project Objectives"). For any review annotations, remarks or

In requirements, the following specific semantics are used (taken from Request for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

The representation of requirements in AUTOSAR documents follows the table

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

level of the document in which they are used modifies the force of these words.

questions, please refer to this unique ID rather than chapter or page numbers.

Comment RFC 2119 from the Internet Engineering Task Force IETF)

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

AUTOSAR FO Release 1.5.1

7 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

<span id="page-6-0"></span>**3 The AUTOSAR project objectives**

**software.**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Applies to:* CP, TC, FO *Dependencies:* RS\_PO\_00008

**functional domains.**

*Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, TC, FO

⌈

⌋ ()

⌈

⌋ ()

⌈

model etc., which are not considered in the project objectives.

scaling and optimization.

**different vehicle and platform variants.**

characteristics.

on different vehicles.

software.

This chapter describes the project objectives of AUTOSAR. They are used as the basis for further refinement into the AUTOSAR Main Requirements which drive the specific technical requirements to build the AUTOSAR standard. Besides these technical requirements, there are non-technical requirements, such as new business

<span id="page-6-1"></span>**3.1 [RS\_PO\_00001] AUTOSAR shall support the transferability of** 

*Description:* AUTOSAR shall enable OEMs and suppliers to transfer software across the vehicle network and to reuse software. *Rationale:* Transferring software across the vehicle network allows overall system

*Use Case:* Application software is reusable across different product lines and OEMs.

*Dependencies:* RS\_PO\_00003, RS\_PO\_00004, RS\_PO\_00007, RS\_PO\_00008

<span id="page-6-2"></span>**3.2 [RS\_PO\_00002] AUTOSAR shall support the scalability to** 

*Description:* AUTOSAR shall provide mechanisms to develop systems, which can be

*Use Case:* Integration of an application on a different or updated hardware platform

<span id="page-6-3"></span>**3.3 [RS\_PO\_00003] AUTOSAR shall support a broad variety of** 

*Rationale:* Software functions can be used in ECUs with different hardware

Redevelopment of software is expensive and error prone.

Scaling and optimizing of vehicle networks by transferring application

adapted to different vehicles, platforms and ECU hardware capabilities.

Development of an application which can be configured to be integrated

Basic software is reusable across different ECUs and domains.

AUTOSAR FO Release 1.5.1

8 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

which shall be supported by AUTOSAR.

*Description:* AUTOSAR shall support a broad variety of domains, this includes but is

occupant and pedestrian safety.

<span id="page-7-0"></span>**3.4 [RS\_PO\_00004] AUTOSAR shall define an open architecture**

*Description:* AUTOSAR shall define an open architecture for automotive software

*Rationale:* Findings from the application of AUTOSAR require maintaining

which can be maintained, adapted and extended.

the architecture shall allow individual extensions.

Integration of drivers for specific hardware.

<span id="page-7-1"></span>**3.5 [RS\_PO\_00005] AUTOSAR shall support the development of** 

 Availability: readiness for correct service Reliability: continuity of correct service Safety: absence of unreasonable risk

 Integrity: mechanisms to inhibit improper system alteration Maintainability: ability to undergo modifications and repairs Security: protecting automotive software systems from

perusal, inspection, recording or destruction

unauthorized access, use, disclosure, disruption, modification,

*Description:* Dependable systems are characterized by the following attributes:

Future requirements will increase the necessity to further evolve

Only common functionality will be standardized by AUTOSAR. Therefore

relocation of software components across domains.

Applying the same software systems to multiple domains.

AUTOSAR shall support data exchange with non AUTOSAR systems.

It increases the degree of freedom at generating the E/E system.

driver assistance systems,

chassis control, and

*Use Case:* Communication of AUTOSAR ECUs with infotainment ECUs.

*Rationale:* A common architecture across the functional domains allows the

not limited to:

*Applies to:* CP, FO

*Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* --

*Type:* Valid

⌋ ()

⌈

⌋ ()

⌈

*Dependencies:* RS\_PO\_00001

**for automotive software.**

AUTOSAR.

AUTOSAR.

*Dependencies:* RS\_PO\_00001, RS\_PO\_00005

**dependable systems.**

*Use Case:* Adaption to new technologies from silicon industry.

body/comfort,

power train,

AUTOSAR FO Release 1.5.1

9 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

challenge in distributed development projects.

*Rationale:* Numerous functions in the automotive domain have requirements on functional safety and/or availability.

*Use Case:* Support x-by-wire systems which have requirements on availability. Software updates and upgrades. Exchange of hardware platforms.

> [http://en.wikipedia.org/wiki/Dependability,](http://en.wikipedia.org/wiki/Dependability) [http://en.wikipedia.org/wiki/Information\\_security](http://en.wikipedia.org/wiki/Information_security)

*Description:* AUTOSAR shall support technologies for sustainable utilization of natural

resources. This includes but is not limited to support of energy efficiency technologies, and renewable energy solutions. *Rationale:* The demand on support for sustainable utilization of natural resources in

reduce electrical power consumption.

energy consumption and exhaust cleaning.

Support of partial or full shut down of ECUs and/ or networks to

Support to build systems to use and handle new energy sources.

standardized data exchange formats and support the integration of basic software and application software from various partners on a single ECU

Coordination of e.g. interface and parameter definitions is an ongoing

In many ECUs software from different suppliers has to be integrated.

Support for sensors and actors to measure and control e.g.

Support of e-mobility to reduce carbon dioxide emission.

<span id="page-8-0"></span>**3.6 [RS\_PO\_00006] AUTOSAR shall support sustainable** 

vehicles is continuously increasing.

<span id="page-8-1"></span>**3.7 [RS\_PO\_00007] AUTOSAR shall support the collaboration** 

*Description:* AUTOSAR shall support the collaboration between various partners by

*Rationale:* The automotive domain is characterized by collaborations between

via a middleware and across the vehicle network.

related.

**utilization of natural resources.**

*Use Case:* This includes but is not limited to

**between various partners.**

*Supporting Material:* [http://en.wikipedia.org/wiki/Sustainable\\_energy](http://en.wikipedia.org/wiki/Sustainable_energy)

various partners.

*Applies to:* AP, FO

*Type:* Valid

*Applies to:* AP, CP, FO

*Dependencies:* --

*Type:* Valid

⌋ ()

⌈

⌋ ()

⌈

*Dependencies:* RS\_PO\_00004 *Supporting Material:* ISO 26262,

Automotive systems are characterized by long product life cycles and short reaction times when the need for updates and upgrades comes up. Most of the systems in the chassis and powertrain domain are safety

AUTOSAR FO Release 1.5.1

10 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

*Use Case:* Collaborations between OEMs, 1st tiers, software suppliers, tool and service providers and semiconductor vendors.

<span id="page-9-0"></span>**3.8 [RS\_PO\_00008] AUTOSAR shall standardize basic software** 

*Description:* The basic software functionality shall be standardized by AUTOSAR. This

**international automotive standards and state-of-the-art** 

*Rationale:* The basic software functionality is similar across different domains.

includes but is not limited to access to NVRAM, diagnostics, communication management, ECU state management and OS.

Basic software functionality can be provided as a product.

The basic software functionality is similar across different OEMs and

international automotive standards and state-of-the-art technologies.

Support is required to ensure interoperability with existing systems.

software from the OEM.

**functionality of automotive ECUs.**

suppliers.

*Use Case:* Reuse of basic software and application software.

*Dependencies:* RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00009

<span id="page-9-1"></span>**3.9 [RS\_PO\_00009] AUTOSAR shall support applicable** 

*Description:* AUTOSAR results shall be compliant to existing and applicable

*Use Case:* Support of existing and future bus systems (CAN, FlexRay, etc.)

*Rationale:* Enable AUTOSAR to be used in todays and future systems.

*Supporting Material:* ISO15765, ISO11898, ISO14229, ISO27145, SAEJ1939

*Applies to:* CP, TC, FO *Dependencies:* RS\_PO\_00001

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Applies to:* AP, CP, TC, FO

**technologies.**

*Applies to:* AP, CP, FO *Dependencies:* RS\_PO\_00008

*Type:* Valid

⌋ ()

⌈

⌋ ()

⌈

⌋ ()

Tier 1 provides the basic software stack and integrates the application

AUTOSAR FO Release 1.5.1

11 of 11 Document ID 599: AUTOSAR\_RS\_ProjectObjectives - AUTOSAR confidential -

<span id="page-10-0"></span>**4 References**

**[Glossary]** AUTOSAR Glossary, AUTOSAR\_TR\_Glossary.pdf

**[ISO 11898]** Road vehicles — Controller area network (CAN)

Network (DoCAN)

**[ISO 26262]** Road vehicles — Functional safety

requirements

Vehicle Network

**[TPS\_STDT]** AUTOSAR Standardization Template,

**[ISO 14229]** Road vehicles — Unified diagnostic services (UDS)

**[IEEEElecEng]** The Electrical Engineering Handbook, Editor R. C. Dorf, CRC Press

**[ISO 15765]** Road vehicles -- Diagnostic communication over Controller Area

**[ISO 27145]** Road vehicles — Implementation of WWH-OBD communication

**[SAE J1939]** Recommended Practice for a Serial Control and Communications

AUTOSAR\_TPS\_StandardizationTemplate.pdf