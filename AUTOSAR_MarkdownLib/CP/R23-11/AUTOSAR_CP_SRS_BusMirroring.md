• Changed document name to include

• Added missing requirement for CAN ID

• Changed Document Status from Final to

**Document Title** Requirements on Bus Mirroring

**Document Change History**

"CP"

• Support for CAN XL

and LIN PID mapping

• No content changes

published

• Initial release

1 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

• Added detailed change history

• Fixed referenced documents

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 874

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions To Be Used](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-14-0) 15

[A History of Requirements](#page-15-0) 16

[lease 4.4.0](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.1.1 Added Requirements in 4.4.0](#page-15-2) . . . . . . . . . . . . . . . . . . . 16 [A.1.2 Changed Requirements in 4.4.0](#page-15-3) . . . . . . . . . . . . . . . . . 16 [A.1.3 Deleted Requirements in 4.4.0](#page-15-4) . . . . . . . . . . . . . . . . . . 16

[lease R19-11](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.2.1 Added Requirements in R19-11](#page-15-6) . . . . . . . . . . . . . . . . . 16 [A.2.2 Changed Requirements in R19-11](#page-15-7) . . . . . . . . . . . . . . . . 16 [A.2.3 Deleted Requirements in R19-11](#page-15-8) . . . . . . . . . . . . . . . . . 16

[lease R20-11](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.3.1 Added Requirements in R20-11](#page-16-1) . . . . . . . . . . . . . . . . . 17 [A.3.2 Changed Requirements in R20-11](#page-16-2) . . . . . . . . . . . . . . . . 17 [A.3.3 Deleted Requirements in R20-11](#page-16-3) . . . . . . . . . . . . . . . . . 17

[lease R21-11](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.4.1 Added Requirements in R21-11](#page-16-5) . . . . . . . . . . . . . . . . . 17 [A.4.2 Changed Requirements in R21-11](#page-16-6) . . . . . . . . . . . . . . . . 17 [A.4.3 Deleted Requirements in R21-11](#page-16-7) . . . . . . . . . . . . . . . . . 17

[lease R22-11](#page-16-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.5.1 Added Requirements in R22-11](#page-16-9) . . . . . . . . . . . . . . . . . 17 [A.5.2 Changed Requirements in R22-11](#page-17-0) . . . . . . . . . . . . . . . . 18 [A.5.3 Deleted Requirements in R22-11](#page-17-1) . . . . . . . . . . . . . . . . . 18

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-15-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-15-5)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-16-0)

[A.4 Requirement History of this Document According to AUTOSAR Re-](#page-16-4)

[A.5 Requirement History of this Document According to AUTOSAR Re-](#page-16-8)

3 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Configuration](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 Initialization](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Non-Functional Requirements \(Qualities\)](#page-12-0) . . . . . . . . . . . . . . . . . . 13

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[A.6 Requirement History of this Document According to AUTOSAR Re-](#page-17-2)

[B Not Applicable Requirements](#page-18-0) 19

4 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

[lease R23-11](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.6.1 Added Requirements in R23-11](#page-17-3) . . . . . . . . . . . . . . . . . 18 [A.6.2 Changed Requirements in R23-11](#page-17-4) . . . . . . . . . . . . . . . . 18 [A.6.3 Deleted Requirements in R23-11](#page-17-5) . . . . . . . . . . . . . . . . . 18

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies requirements on the Bus Mirroring module (Mirror).

5 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

<span id="page-5-0"></span>**2 Conventions To Be Used**

for Traceability.

ter Support for Traceability.

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see [\[1,](#page-14-1) AUTOSAR Standardization Template], chapter Support

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see [\[1,](#page-14-1) AUTOSAR Standardization Template], chap-

6 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

There are no special guidelines for requirements for the Bus Mirroring.

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-14-2) AUTOSAR Glossary].

There are no acronyms and abbreviations relevant within this document that are not

7 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

<span id="page-7-0"></span>**4 Requirements Specification**

the same way, possibly with re-mapped CAN IDs.

mirrored using the Port Mirroring feature of Ethernet switches.

as source and destination bus. *Rationale:* Configuration of the buses participating in the mirroring.

XL/FlexRay/Ethernet/CDD.

<span id="page-7-1"></span>**4.1 Functional Overview**

communication buses.

such a mirroring.

special CAN IDs.

AUTOSAR like I2C or MOST.

<span id="page-7-3"></span>**4.2.1 Configuration**

*Dependencies:* –

*Description:*

<span id="page-7-2"></span>**4.2 Functional Requirements**

module.

This chapter describes all requirements driving the work to define the Bus Mirroring

Many communication buses in a vehicle are not directly accessible by a tester. The aim of the Bus Mirroring is to enable a tester to listen to the traffic on such internal

To avoid flooding intermediate communication buses by traffic that needs to be rerouted over an internal bus, a filtering shall be configurable on each node involved in

Testers connected via CAN shall receive unmodified CAN frames and LIN frames with

On intermediate CAN buses, the mirrored CAN and LIN frames shall be transmitted in

Testers connected via Ethernet shall receive a stream containing current time, identification, and content of CAN, LIN, and FlexRay frames. Ethernet frames shall be

On intermediate CAN XL, FlexRay, Ethernet, and proprietary buses, the same stream encoding as on external Ethernet connections is used. Proprietary buses are handled by CDDs, and may represent buses that are not controlled directly by AUTOSAR, virtual buses implemented in RAM, or communication buses that are not supported by

<span id="page-7-4"></span>**[SRS\_Mirror\_00001] The source and destination buses shall be configurable** d

*Use Case:* Mirroring of CAN/LIN frames to CAN and CAN/LIN/FlexRay frames to CAN

5

8 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

The Bus Mirroring module shall support configuration of the source buses and the destination buses used for mirroring. A bus shall not be configurable both

4

The Bus Mirroring module shall support configuration of a set of static frame filters and a number of dynamically assignable frame filters. These filters shall be configurable separately for each source bus. The filters shall be inclusive – if

Concept 634 "Bus Mirroring"

<span id="page-8-0"></span>**[SRS\_Mirror\_00002] Frame filters shall be configurable** d

Concept 634 "Bus Mirroring"

<span id="page-8-2"></span>**[SRS\_Mirror\_00003] The queue size shall be configurable** d

Concept 634 "Bus Mirroring"

Concept 634 "Bus Mirroring"

<span id="page-8-1"></span>**[SRS\_Mirror\_00004] The collection method shall be configurable** d

*Rationale:* Reduce bus traffic on destination bus.

*Use Case:* Adaptation to actual use case.

use case.

*Use Case:* Adaptation to actual use case.

destination bus.

*Use Case:* Adaptation to actual use case.

no filter is active, no frames will be mirrored.

*Description:* The Bus Mirroring module shall support configuration of the number of

*Rationale:* The number of output frames that need to be stored strongly depends on the

transmitted frames that shall be queued on each destination bus.

The Bus Mirroring module shall support configuration of the collection method used for each destination bus. Frames are either forwarded and a status frame

is created, or frames are collected together with status information.

*Rationale:* The Bus Mirroring module shall make optimal usage of the frame size on the

9 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-9-1"></span>**[SRS\_Mirror\_00016] The re-mapping of CAN IDs and the mapping of LIN PIDs**

applied to remap CAN IDs and map LIN PIDs to new CAN IDs.

*Rationale:* The Bus Mirroring module shall be able to cope with different CAN ID ranges in

*Description:* The Bus Mirroring module shall support configuration of the timings related to

<span id="page-9-2"></span>**[SRS\_Mirror\_00005] The Bus Mirroring module shall provide an interface for**

10 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

The Bus Mirroring module shall provide an interface for initialization of all states and all global variables of the module. Before initialization, the Bus Mirroring

status acquisition, status message transmission, and serialization.

*Description:* The Bus Mirroring module shall support configuration of the rules that are

a CAN destination bus.

<span id="page-9-3"></span>**[SRS\_Mirror\_00014] Timings shall be configurable** d

*Rationale:* The optimal timing depends strongly on the use case.

Concept 634 "Bus Mirroring"

module is inactive.

Concept 634 "Bus Mirroring"

Concept 634 "Bus Mirroring"

*Use Case:* Adaptation to actual use case.

*Use Case:* Adaptation to actual use case.

**shall be configurable** d

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

<span id="page-9-0"></span>**4.2.2 Initialization**

**module initialization** d

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Rationale:* Basic functionality.

*Use Case:* ECU initialization.

*Description:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-10-0"></span>**4.2.3 Normal Operation**

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

**and bus states** d

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Use Case:* Collect input frames.

<span id="page-10-1"></span>**[SRS\_Mirror\_00006] The Bus Mirroring module shall collect incoming frames** d

*Description:* The Bus Mirroring module shall provide interfaces for the collection of incoming

<span id="page-10-2"></span>**[SRS\_Mirror\_00007] The Bus Mirroring module shall filter incoming frames** d

frames that match at least one filter shall be mirrored.

*Use Case:* Monitor timeout of the response to a transmitted request message.

together with related bus status information.

*Use Case:* Mirroring from CAN/LIN/FlexRay to CAN XL/FlexRay/Ethernet/CDD.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-8-1).

*Rationale:* Optimal use of bandwidth on buses with large frames.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-8-0), and modification of filters, see

<span id="page-10-3"></span>**[SRS\_Mirror\_00008] The Bus Mirroring module shall serialize incoming frames**

11 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

The Bus Mirroring module shall serialize incoming frames using a defined mirroring protocol. The protocol shall have a uniquely identifiable layout, and shall contain the time stamp, identification, and content of collected frames

The Bus Mirroring module shall select incoming frames based on filters. If no filter is active, no source frames shall be mirrored. If filters are active, source

CAN, LIN, and FlexRay frames.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of source buses, see [\[SRS\\_Mirror\\_00001\]](#page-7-4).

*Rationale:* Access to frames from different bus types.

*Rationale:* Reduce bus traffic on destination bus.

[\[SRS\\_Mirror\\_00011\]](#page-12-1).

Concept 634 "Bus Mirroring"

<span id="page-11-3"></span>**[SRS\_Mirror\_00015] The Bus Mirroring module shall remap LIN PIDs and CAN**

*Description:* The Bus Mirroring module shall remap CAN IDs and shall map LIN PIDs to

<span id="page-11-0"></span>**[SRS\_Mirror\_00009] The Bus Mirroring module shall create a status frame** d

*Description:* The Bus Mirroring module shall create a status frame containing information

*Rationale:* Status information is also interesting in CAN-CAN and LIN-CAN mirroring.

<span id="page-11-2"></span>**[SRS\_Mirror\_00013] The Bus Mirroring module shall queue output frames** d

*Description:* The Bus Mirroring module shall queue all outgoing frames (direct CAN frames

*Rationale:* The destination bus cannot always cope with the speed messages are acquired

<span id="page-11-1"></span>**[SRS\_Mirror\_00010] The Bus Mirroring module shall provide an interface to con-**

*Rationale:* Mirroring is only required in certain circumstances and shall be disabled

5

12 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

from the source buses. Queueing can solve this problem if it is only temporal.

The Bus Mirroring module shall provide an interface for setting the destination bus, for activation and deactivation of source buses, and for disabling the

about irregular states of the source buses.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-8-1).

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00003\]](#page-8-2). *Use Case:* Compensation of message bursts on one or more source buses.

CAN IDs.

*Use Case:* Mirroring from CAN/LIN to CAN.

*Use Case:* Mirroring from CAN/LIN to CAN.

*Rationale:* Avoid conflicts on a CAN destination bus.

*Dependencies:* Configuration of mapping rules, see [\[SRS\\_Mirror\\_00016\]](#page-9-1).

Concept 634 "Bus Mirroring"

Concept 634 "Bus Mirroring"

or serialized frames).

mirroring completely.

otherwise.

Concept 634 "Bus Mirroring"

**IDs** d

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Description:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Dependencies:* –

**trol the mirroring state** d

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

4

<span id="page-12-1"></span>**[SRS\_Mirror\_00011] The Bus Mirroring module shall provide an interface to con-**

*Rationale:* To reduce bus load, only the interesting part of the traffic shall be mirrored.

<span id="page-12-2"></span>**[SRS\_Mirror\_00012] The Bus Mirroring module shall provide an interface for**

*Description:* The Bus Mirroring module shall provide an interface for de-initialization of the

The Bus Mirroring module shall provide an interface for the activation and deactivation of preconfigured filters and for adding new filters and removing

*Use Case:* Runtime control of mirroring.

them again.

*Use Case:* Runtime control of frame filtering.

module.

*Use Case:* ECU shutdown, ECU degradation.

*Rationale:* Basic functionality.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-8-0)

Concept 634 "Bus Mirroring"

Concept 634 "Bus Mirroring"

<span id="page-12-0"></span>**4.3 Non-Functional Requirements (Qualities)**

The Bus Mirroring currently does not have any non-functional requirements.

13 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

**module shutdown** d

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

*Supporting Material:*

c*[\(RS\\_Main\\_00651\)](#page-13-1)*

**trol the active filters** d

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00002\]](#page-8-0) [\[SRS\\_Mirror\\_00003\]](#page-8-2) [\[SRS\\_Mirror\\_00004\]](#page-8-1) [\[SRS\\_Mirror\\_00005\]](#page-9-2) [\[SRS\\_Mirror\\_00006\]](#page-10-1) [\[SRS\\_Mirror\\_00007\]](#page-10-2) [\[SRS\\_Mirror\\_00008\]](#page-10-3) [\[SRS\\_Mirror\\_00009\]](#page-11-0) [\[SRS\\_Mirror\\_00010\]](#page-11-1) [\[SRS\\_Mirror\\_00011\]](#page-12-1) [\[SRS\\_Mirror\\_00012\]](#page-12-2) [\[SRS\\_Mirror\\_00013\]](#page-11-2) [\[SRS\\_Mirror\\_00014\]](#page-9-3) [\[SRS\\_Mirror\\_00015\]](#page-11-3) [\[SRS\\_Mirror\\_00016\]](#page-9-1)

<span id="page-13-0"></span>**5 Requirements Tracing**

Requirements] and links to the fulfillment of these.

<span id="page-13-1"></span>**[RS\_Main\_00651]** AUTOSAR shall support mirroring of

networks

**Requirement Description Satisfied by**

CAN, LIN, and FlexRay to CAN, Flex Ray, Ethernet, or proprietary

The following table references the requirements specified in the [\[3,](#page-14-3) AUTOSAR Main

**Table 5.1: RequirementsTracing**

14 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

<span id="page-14-0"></span>**6 References**

<span id="page-14-2"></span>[2] Glossary

<span id="page-14-1"></span>[1] Standardization Template

<span id="page-14-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

15 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

<span id="page-15-0"></span>**A History of Requirements**

**AUTOSAR Release 4.4.0**

<span id="page-15-2"></span>**A.1.1 Added Requirements in 4.4.0**

<span id="page-15-3"></span>**A.1.2 Changed Requirements in 4.4.0**

<span id="page-15-4"></span>**A.1.3 Deleted Requirements in 4.4.0**

**AUTOSAR Release R19-11**

<span id="page-15-6"></span>**A.2.1 Added Requirements in R19-11**

<span id="page-15-7"></span>**A.2.2 Changed Requirements in R19-11**

<span id="page-15-8"></span>**A.2.3 Deleted Requirements in R19-11**

none

none

none

none

none

as hyperlinks in the document.

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-15-1"></span>**A.1 Requirement History of this Document According to**

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00002\]](#page-8-0) [\[SRS\\_Mirror\\_00003\]](#page-8-2) [\[SRS\\_Mirror\\_00004\]](#page-8-1) [\[SRS\\_Mirror\\_00005\]](#page-9-2) [\[SRS\\_Mirror\\_00006\]](#page-10-1) [\[SRS\\_Mirror\\_00007\]](#page-10-2) [\[SRS\\_Mirror\\_00008\]](#page-10-3) [\[SRS\\_Mirror\\_00009\]](#page-11-0) [\[SRS\\_Mirror\\_00010\]](#page-11-1) [\[SRS\\_Mirror\\_00011\]](#page-12-1) [\[SRS\\_Mirror\\_00012\]](#page-12-2)

<span id="page-15-5"></span>**A.2 Requirement History of this Document According to**

16 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

[\[SRS\\_Mirror\\_00013\]](#page-11-2) [\[SRS\\_Mirror\\_00014\]](#page-9-3) [\[SRS\\_Mirror\\_00016\]](#page-9-1)

<span id="page-16-0"></span>**A.3 Requirement History of this Document According to**

<span id="page-16-4"></span>**A.4 Requirement History of this Document According to**

<span id="page-16-8"></span>**A.5 Requirement History of this Document According to**

17 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

**AUTOSAR Release R20-11**

<span id="page-16-1"></span>**A.3.1 Added Requirements in R20-11**

<span id="page-16-2"></span>**A.3.2 Changed Requirements in R20-11**

<span id="page-16-3"></span>**A.3.3 Deleted Requirements in R20-11**

**AUTOSAR Release R21-11**

<span id="page-16-5"></span>**A.4.1 Added Requirements in R21-11**

<span id="page-16-6"></span>**A.4.2 Changed Requirements in R21-11**

<span id="page-16-7"></span>**A.4.3 Deleted Requirements in R21-11**

**AUTOSAR Release R22-11**

<span id="page-16-9"></span>**A.5.1 Added Requirements in R22-11**

[\[SRS\\_Mirror\\_00015\]](#page-11-3)

none

none

none

none

none

[\[SRS\\_Mirror\\_NA\]](#page-18-1)

<span id="page-17-0"></span>**A.5.2 Changed Requirements in R22-11**

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00008\]](#page-10-3)

<span id="page-17-1"></span>**A.5.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-17-3"></span>**A.6.1 Added Requirements in R23-11**

<span id="page-17-4"></span>**A.6.2 Changed Requirements in R23-11**

<span id="page-17-5"></span>**A.6.3 Deleted Requirements in R23-11**

<span id="page-17-2"></span>**A.6 Requirement History of this Document According to**

18 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring

none

none

none

none

<span id="page-18-0"></span>**B Not Applicable Requirements**

*Main\_00440, RS\_Main\_00450)*

<span id="page-18-1"></span>**[SRS\_Mirror\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*(RS\_Main\_00100, RS\_Main\_00400, RS\_Main\_00430, RS\_Main\_00435, RS\_-*

19 of 19 Document ID 874: AUTOSAR\_CP\_SRS\_BusMirroring