**Document Title** Project Objectives

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• No content changes

published

• Update of project objectives to reflect AUTOSAR objectives discussed in SC

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

**Document Identification No** 599

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

4

• No content changes

• No content changes

• Editorial changes

"Foundation"–

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

template

• –Migration of document to standard

• Editorial rework of [\[RS\\_PO\\_00005\]](#page-9-0)

• Update of requirement numbering and layout of table according to the new

• Extracted Project Objectives (UID 599) from Main Requirements (UID 054).

• Major rework and update of all Project Objectives to (a) reflect current results and (b) the future focus of the project.

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

2015-07-31 4.2.2

2014-03-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of the Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 The AUTOSAR project objectives](#page-7-0) 8

[3.2 \[RS\\_PO\\_00002\] AUTOSAR shall support the scalability to different ar-](#page-7-2)

[3.4 \[RS\\_PO\\_00010\] AUTOSAR shall support data exchange with non AU-](#page-8-1)

[3.5 \[RS\\_PO\\_00004\] AUTOSAR shall define an open architecture for auto-](#page-9-1)

[3.6 \[RS\\_PO\\_00005\] AUTOSAR shall support the development of depend-](#page-9-2)

[3.7 \[RS\\_PO\\_00007\] AUTOSAR shall enable the collaboration between](#page-10-0)

[3.8 \[RS\\_PO\\_00009\] AUTOSAR shall support applicable international au-](#page-11-0)

[4 References](#page-12-0) 13

[5 Change History](#page-13-0) 14

[5.1 Change History of this document according to AUTOSAR Release](#page-13-1)

[5.2 Change History of this document according to AUTOSAR Release](#page-13-5)

4 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 \[RS\\_PO\\_00001\] AUTOSAR shall support the portability of software.](#page-7-1) . . 8

[3.3 \[RS\\_PO\\_00003\] AUTOSAR shall be domain agnostic.](#page-8-0) . . . . . . . . . . 9

[chitectures and hardware variants.](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8

[TOSAR systems.](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[motive software.](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[able systems.](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[partners.](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[tomotive standards and state-of-the-art technologies.](#page-11-0) . . . . . . . . . . . 12

[R24-11](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Added Requirements in R24-11](#page-13-2) . . . . . . . . . . . . . . . . . 14 [5.1.2 Changed Requirements in R24-11](#page-13-3) . . . . . . . . . . . . . . . . 14 [5.1.3 Deleted Requirements in R24-11](#page-13-4) . . . . . . . . . . . . . . . . . 14

[R23-11](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.1 Added Requirements in R23-11](#page-13-6) . . . . . . . . . . . . . . . . . 14 [5.2.2 Changed Requirements in R23-11](#page-14-0) . . . . . . . . . . . . . . . . 15 [5.2.3 Deleted Requirements in R23-11](#page-14-1) . . . . . . . . . . . . . . . . . 15

**Contents**

<span id="page-4-0"></span>**1 Scope of the Document**

base to derive these specific requirements.

technical product AUTomotive Open System ARchitecture.

TOSAR.

Each AUTOSAR Partner has committed to the top level project objectives (PO) of AU-

The project objectives are the top level requirements of the AUTOSAR standard and get further refined in order to get broken down into the specific technical requirements. For this purpose, the AUTOSAR Project Objectives are established as a fundamental

The term AUTOSAR is used as a synonym of the development partnership and the

5 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

in [TPS\_STDT\_00078], [\[2\]](#page-12-2).

force of these words.

the specification.

different course.

this label.

document are to be interpreted as follows.

Each project objective has its unique identifier starting with the prefix "RS\_PO\_" (for "Requirements of Project Objectives"). For any review annotations, remarks or ques-

In requirements, the following specific semantics are used (taken from Request for

The representation of requirements in AUTOSAR documents follows the table specified

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

6 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

tions, please refer to this unique ID rather than chapter or page numbers.

Comment RFC 2119 [\[1\]](#page-12-1) from the Internet Engineering Task Force IETF).

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

7 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

provides.)

<span id="page-7-0"></span>**3 The AUTOSAR project objectives**

which are not considered in the project objectives.

**ware.**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

–

**and hardware variants.** d

This chapter describes the project objectives of AUTOSAR. They are used as the basis for further refinement into the AUTOSAR Main Requirements which drive the specific technical requirements to build the AUTOSAR standard. Besides these technical requirements, there are non-technical requirements, such as new business model etc.,

<span id="page-7-1"></span>**3.1 [RS\_PO\_00001] AUTOSAR shall support the portability of soft-**

<span id="page-7-3"></span>**[RS\_PO\_00001] AUTOSAR shall support the portability of software.** d

vehicle network and to reuse software.

system scaling and optimization.

*Dependencies:* [\[RS\\_PO\\_00003\]](#page-8-2), [\[RS\\_PO\\_00004\]](#page-9-3), [\[RS\\_PO\\_00007\]](#page-10-1)

**ferent architectures and hardware variants.**

*Description:* AUTOSAR shall enable OEMs and suppliers to deploy software across the

Redevelopment of software is expensive and error prone.

Basic software is reusable across different ECUs and domains.

<span id="page-7-2"></span>**3.2 [RS\_PO\_00002] AUTOSAR shall support the scalability to dif-**

<span id="page-7-4"></span>**[RS\_PO\_00002] AUTOSAR shall support the scalability to different architectures**

*Rationale:* Software functions can be used in ECUs with different hardware characteristics. 5

8 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

adapted to different vehicles, platforms and ECU hardware capabilities.

*Description:* AUTOSAR shall provide mechanisms to develop systems, which can be

Deployment and reuse of software across the vehicle network allows overall

Application software is reusable across different product lines and OEMs.

Scaling and optimizing of vehicle networks by transferring application software.

4

<span id="page-8-0"></span>**3.3 [RS\_PO\_00003] AUTOSAR shall be domain agnostic.**

*Rationale:* A common architecture across the functional domains allows the relocation of

<span id="page-8-1"></span>**3.4 [RS\_PO\_00010] AUTOSAR shall support data exchange with**

<span id="page-8-3"></span>**[RS\_PO\_00010] AUTOSAR shall support data exchange with non AUTOSAR sys-**

9 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

*Description:* AUTOSAR shall support data exchange with non AUTOSAR systems. *Rationale:* It increases the degree of freedom at generating the E/E system. *Use Case:* Communication of AUTOSAR ECUs with infotainment ECUs.

<span id="page-8-2"></span>**[RS\_PO\_00003] AUTOSAR shall be domain agnostic.** d

*Description:* AUTOSAR shall be functional domain agnostic

software components across domains. *Use Case:* Applying the same software systems to multiple areas

different vehicles.

–

*Dependencies:* [\[RS\\_PO\\_00001\]](#page-7-3)

*Dependencies:* [\[RS\\_PO\\_00001\]](#page-7-3)

–

–

**non AUTOSAR systems.**

Integration of an application on a different or updated hardware platform Development of an application which can be configured to be integrated on

*Use Case:*

*Supporting Material:*

*Supporting Material:*

c

**tems.** d

*Supporting Material:*

c

c

*Dependencies:* –

<span id="page-9-1"></span>**3.5 [RS\_PO\_00004] AUTOSAR shall define an open architecture**

<span id="page-9-3"></span>**[RS\_PO\_00004] AUTOSAR shall define an open architecture for automotive soft-**

*Description:* AUTOSAR shall define an open architecture for automotive software which can

<span id="page-9-2"></span>**3.6 [RS\_PO\_00005] AUTOSAR shall support the development of**

<span id="page-9-0"></span>**[RS\_PO\_00005] AUTOSAR shall support the development of dependable sys-**

• Availability: readiness for correct service • Reliability: continuity of correct service • Safety: absence of unreasonable risk

which shall be supported by AUTOSAR.

Dependable systems are characterized by the following attributes:

• Integrity: mechanisms to inhibit improper system alteration • Maintainability: ability to undergo modifications and repairs

5

10 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

• Security: protecting automotive software systems from unauthorized access, use, disclosure, disruption, modification, perusal, inspection, recording or

Findings from the application of AUTOSAR require maintaining AUTOSAR. Future requirements will increase the necessity to further evolve AUTOSAR. Only common functionality will be standardized by AUTOSAR. Therefore the architecture shall be extendable without comprising fundamental principles of

Adaption to new technologies e.g. from silicon industry and software industry,

be maintained, adapted and extended.

Integration of drivers for specific hardware.

**for automotive software.**

the architecture.

*Dependencies:* [\[RS\\_PO\\_00001\]](#page-7-3), [\[RS\\_PO\\_00005\]](#page-9-0)

–

**dependable systems.**

destruction

**ware.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

**tems.** d

*Description:*

4

<span id="page-10-0"></span>**3.7 [RS\_PO\_00007] AUTOSAR shall enable the collaboration be-**

<span id="page-10-1"></span>**[RS\_PO\_00007] AUTOSAR shall enable the collaboration between partners.** d

AUTOSAR shall enable the collaboration between partners by standardized data exchange formats and support the integration of basic software and application software from various partners on a single ECU via a middleware

The automotive domain is characterized by collaborations between various

Coordination of e.g. interface and parameter definitions is an ongoing

In many ECUs software from different suppliers has to be integrated.

*Use Case:* Collaborations between partners (e.g. OEMs, System, Software, Hardware and

11 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

safety and/or availability.

ISO 26262 [\[3\]](#page-12-3),

SAE J3061,

ISO/SAE 21434 [\[5\]](#page-12-5)

UN/ECE/TRANS/WP-29

and across the vehicle network.

challenge in distributed development projects.

Software updates and upgrades. Exchange of hardware platforms.

SOTIF ISO-PAS 21448 [\[4\]](#page-12-4),

Numerous functions in the automotive domain have requirements on functional

Automotive systems are characterized by long product life cycles and short

reaction times when the need for updates and upgrades comes up.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* [\[RS\\_PO\\_00004\]](#page-9-3)

**tween partners.**

*Dependencies:* [\[RS\\_PO\\_00001\]](#page-7-3)

–

partners.

Tool Suppliers).

<span id="page-11-0"></span>**3.8 [RS\_PO\_00009] AUTOSAR shall support applicable interna-**

<span id="page-11-1"></span>**[RS\_PO\_00009] AUTOSAR shall support applicable international automotive**

Enable AUTOSAR to be used in todays and future systems.

Support is required to ensure interoperability with existing standards.

Support of existing and future bus systems (CAN, FlexRay, etc.).

Support of relevant ISO/SAE/IEC Standards and UN-ECE.

12 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

AUTOSAR results should be compliant to relevant standards and applicable

*Description:* AUTOSAR results shall be compliant to existing and applicable international automotive standards and state-of-the-art technologies.

**standards and state-of-the-art technologies.** d

state-of-the-art-technologies.

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

**tional automotive standards and state-of-the-art technologies.**

<span id="page-12-0"></span>**4 References**

http://www.ietf.org/rfc/rfc2119.txt

<span id="page-12-2"></span>[2] Standardization Template

<https://www.iso.org>

<https://www.iso.org>

<https://www.iso.org>

<span id="page-12-1"></span>[1] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-12-3"></span>[3] ISO 26262 (all parts) – Road vehicles – Functional Safety

<span id="page-12-5"></span>[5] ISO 21434:2021 – Road vehicles – Cybersecurity engineering

<span id="page-12-4"></span>[4] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

13 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-13-0"></span>**5 Change History**

**lease R24-11**

none

none

none

appear as hyperlinks in the document.

<span id="page-13-2"></span>**5.1.1 Added Requirements in R24-11**

<span id="page-13-3"></span>**5.1.2 Changed Requirements in R24-11**

<span id="page-13-4"></span>**5.1.3 Deleted Requirements in R24-11**

<span id="page-13-6"></span>**5.2.1 Added Requirements in R23-11**

**lease R23-11**

**Number Heading**

[\[RS\\_PO\\_00002\]](#page-7-4)

[\[RS\\_PO\\_00009\]](#page-11-1)

Please note that the lists in this chapter also include requirement items that have been removed from the specification in a later version. These requirement items do not

<span id="page-13-1"></span>**5.1 Change History of this document according to AUTOSAR Re-**

<span id="page-13-5"></span>**5.2 Change History of this document according to AUTOSAR Re-**

[\[RS\\_PO\\_00004\]](#page-9-3) AUTOSAR shall define an open architecture for automotive software. [\[RS\\_PO\\_00005\]](#page-9-0) AUTOSAR shall support the development of dependable systems.

5

14 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

[\[RS\\_PO\\_00007\]](#page-10-1) AUTOSAR shall enable the collaboration between partners.

state-of-the-art technologies.

AUTOSAR shall support the scalability to different architectures and

AUTOSAR shall support applicable international automotive standards and

[\[RS\\_PO\\_00001\]](#page-7-3) AUTOSAR shall support the portability of software.

hardware variants.

[\[RS\\_PO\\_00003\]](#page-8-2) AUTOSAR shall be domain agnostic.

4

**Table 5.1: Added Requirements in R23-11**

15 of 15 Document ID 599: AUTOSAR\_FO\_RS\_ProjectObjectives

[\[RS\\_PO\\_00010\]](#page-8-3) AUTOSAR shall support data exchange with non AUTOSAR systems.

**Number Heading**

none

none

<span id="page-14-0"></span>**5.2.2 Changed Requirements in R23-11**

<span id="page-14-1"></span>**5.2.3 Deleted Requirements in R23-11**