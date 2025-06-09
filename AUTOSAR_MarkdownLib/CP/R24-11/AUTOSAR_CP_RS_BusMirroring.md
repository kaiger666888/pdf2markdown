**Document Title** Requirements on Bus Mirroring

**Document Change History**

"CP"

• Added support for CAN FD

• Support for CAN XL

and LIN PID mapping

• No content changes

published

• Initial release

1 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

• Added detailed change history

• Fixed referenced documents

• Changed document name to include

• Added missing requirement for CAN ID

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 874

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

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

[5 Requirements Tracing](#page-15-0) 16

[6 References](#page-16-0) 17

[A Change History of AUTOSAR Traceable Items](#page-17-0) 18

[lease R24-11](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.1.1 Added Requirements in R24-11](#page-17-2) . . . . . . . . . . . . . . . . . 18 [A.1.2 Changed Requirements in R24-11](#page-17-3) . . . . . . . . . . . . . . . . 18 [A.1.3 Deleted Requirements in R24-11](#page-17-4) . . . . . . . . . . . . . . . . . 18

[lease R23-11](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.2.1 Added Requirements in R23-11](#page-17-6) . . . . . . . . . . . . . . . . . 18 [A.2.2 Changed Requirements in R23-11](#page-17-7) . . . . . . . . . . . . . . . . 18 [A.2.3 Deleted Requirements in R23-11](#page-17-8) . . . . . . . . . . . . . . . . . 18

[lease R22-11](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.3.1 Added Requirements in R22-11](#page-18-1) . . . . . . . . . . . . . . . . . 19 [A.3.2 Changed Requirements in R22-11](#page-18-2) . . . . . . . . . . . . . . . . 19 [A.3.3 Deleted Requirements in R22-11](#page-18-3) . . . . . . . . . . . . . . . . . 19

[lease R21-11](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.4.1 Added Requirements in R21-11](#page-18-5) . . . . . . . . . . . . . . . . . 19 [A.4.2 Changed Requirements in R21-11](#page-18-6) . . . . . . . . . . . . . . . . 19 [A.4.3 Deleted Requirements in R21-11](#page-18-7) . . . . . . . . . . . . . . . . . 19

[lease R20-11](#page-18-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.5.1 Added Requirements in R20-11](#page-18-9) . . . . . . . . . . . . . . . . . 19 [A.5.2 Changed Requirements in R20-11](#page-19-0) . . . . . . . . . . . . . . . . 20 [A.5.3 Deleted Requirements in R20-11](#page-19-1) . . . . . . . . . . . . . . . . . 20

[A.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-17-1)

[A.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-17-5)

[A.3 Traceable Item History of this Document According to AUTOSAR Re-](#page-18-0)

[A.4 Traceable Item History of this Document According to AUTOSAR Re-](#page-18-4)

[A.5 Traceable Item History of this Document According to AUTOSAR Re-](#page-18-8)

3 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Configuration](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 Initialization](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.3 Normal Operation](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Non-Functional Requirements \(Qualities\)](#page-14-0) . . . . . . . . . . . . . . . . . . 15

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[A.6 Traceable Item History of this Document According to AUTOSAR Re-](#page-19-2)

[A.7 Traceable Item History of this Document According to AUTOSAR Re-](#page-19-6)

4 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

[lease R19-11](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.6.1 Added Requirements in R19-11](#page-19-3) . . . . . . . . . . . . . . . . . 20 [A.6.2 Changed Requirements in R19-11](#page-19-4) . . . . . . . . . . . . . . . . 20 [A.6.3 Deleted Requirements in R19-11](#page-19-5) . . . . . . . . . . . . . . . . . 20

[lease 4.4.0](#page-19-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.7.1 Added Requirements in 4.4.0](#page-19-7) . . . . . . . . . . . . . . . . . . . 20 [A.7.2 Changed Requirements in 4.4.0](#page-19-8) . . . . . . . . . . . . . . . . . 20 [A.7.3 Deleted Requirements in 4.4.0](#page-20-0) . . . . . . . . . . . . . . . . . . 21

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies requirements on the Bus Mirroring module (Mirror).

5 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

<span id="page-5-0"></span>**2 Conventions To Be Used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

([\[1\]](#page-16-1)).

Traceability ([\[1\]](#page-16-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

There are no special guidelines for requirements for the Bus Mirroring.

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-16-2) AUTOSAR Glossary].

There are no acronyms and abbreviations relevant within this document that are not

7 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

communication buses.

frames with special CAN IDs.

AUTOSAR like I2C or MOST.

<span id="page-7-3"></span>**4.2.1 Configuration**

d

*Description:*

<span id="page-7-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

such a mirroring.

module.

This chapter describes all requirements driving the work to define the Bus Mirroring

Many communication buses in a vehicle are not directly accessible by a tester. The aim of the Bus Mirroring is to enable a tester to listen to the traffic on such internal

To avoid flooding intermediate communication buses by traffic that needs to be rerouted over an internal bus, a filtering shall be configurable on each node involved in

Testers connected via CAN (FD) shall receive unmodified CAN (FD) frames and LIN

On intermediate CAN (FD) buses, the mirrored CAN (FD) and LIN frames shall be

Testers connected via CAN XL or Ethernet shall receive a stream containing current time, identification, and content of CAN (FD), LIN, and FlexRay frames. Ethernet

On intermediate CAN XL, FlexRay, Ethernet, and proprietary buses, the same stream encoding as on external Ethernet connections is used. Proprietary buses are handled by CDDs, and may represent buses that are not controlled directly by AUTOSAR, virtual buses implemented in RAM, or communication buses that are not supported by

<span id="page-7-4"></span>**[SRS\_Mirror\_00001] The source and destination buses shall be configurable**

5

8 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

as source and destination bus.

The Bus Mirroring module shall support configuration of the source buses and the destination buses used for mirroring. A bus shall not be configurable both

frames shall be mirrored using the Port Mirroring feature of Ethernet switches.

transmitted in the same way, possibly with re-mapped CAN IDs.

4

*Use Case:* Mirroring of CAN (FD)/LIN frames to CAN (FD), and of CAN (FD)/LIN/FlexRay

The Bus Mirroring module shall support configuration of a set of static frame filters and a number of dynamically assignable frame filters. These filters shall be configurable separately for each source bus. The filters shall be inclusive – if

*Rationale:* Configuration of the buses participating in the mirroring.

Concept 634 "Bus Mirroring"

<span id="page-8-0"></span>**[SRS\_Mirror\_00002] Frame filters shall be configurable**

*Rationale:* Reduce bus traffic on destination bus.

Concept 634 "Bus Mirroring"

<span id="page-8-1"></span>**[SRS\_Mirror\_00003] The queue size shall be configurable**

Concept 634 "Bus Mirroring"

*Use Case:* Adaptation to actual use case.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

use case.

*Use Case:* Adaptation to actual use case.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

frames to CAN XL/FlexRay/Ethernet/CDD.

no filter is active, no frames will be mirrored.

*Description:* The Bus Mirroring module shall support configuration of the number of

*Rationale:* The number of output frames that need to be stored strongly depends on the

9 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

transmitted frames that shall be queued on each destination bus.

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

<span id="page-9-0"></span>**[SRS\_Mirror\_00004] The collection method shall be configurable**

The Bus Mirroring module shall support configuration of the collection method used for each destination bus. Frames are either forwarded and a status frame

is created, or frames are collected together with status information.

*Rationale:* The Bus Mirroring module shall make optimal usage of the frame size on the

<span id="page-9-1"></span>**[SRS\_Mirror\_00016] The re-mapping of CAN IDs and the mapping of LIN PIDs**

*Description:* The Bus Mirroring module shall support configuration of the rules that are

applied to remap CAN IDs and map LIN PIDs to new CAN IDs.

*Rationale:* The Bus Mirroring module shall be able to cope with different CAN ID ranges in

*Description:* The Bus Mirroring module shall support configuration of the timings related to

10 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

status acquisition, status message transmission, and serialization.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

destination bus.

Concept 634 "Bus Mirroring"

a CAN (FD) destination bus.

Concept 634 "Bus Mirroring"

*Rationale:* The optimal timing depends strongly on the use case.

Concept 634 "Bus Mirroring"

<span id="page-9-2"></span>**[SRS\_Mirror\_00014] Timings shall be configurable**

*Use Case:* Adaptation to actual use case.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Use Case:* Adaptation to actual use case.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Use Case:* Adaptation to actual use case.

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

**shall be configurable**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-10-2"></span>**[SRS\_Mirror\_00005] The Bus Mirroring module shall provide an interface for**

<span id="page-10-3"></span>**[SRS\_Mirror\_00006] The Bus Mirroring module shall collect incoming frames**

*Description:* The Bus Mirroring module shall provide interfaces for the collection of incoming

11 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

CAN (FD), LIN, and FlexRay frames.

*Dependencies:* Configuration of source buses, see [\[SRS\\_Mirror\\_00001\]](#page-7-4).

Concept 634 "Bus Mirroring"

*Rationale:* Access to frames from different bus types.

The Bus Mirroring module shall provide an interface for initialization of all states and all global variables of the module. Before initialization, the Bus Mirroring

<span id="page-10-0"></span>**4.2.2 Initialization**

**module initialization**

*Dependencies:* –

<span id="page-10-1"></span>**4.2.3 Normal Operation**

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Use Case:* Collect input frames.

*Description:*

*Supporting Material:*

d

c

d

c

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Rationale:* Basic functionality.

*Use Case:* ECU initialization.

module is inactive.

Concept 634 "Bus Mirroring"

<span id="page-11-0"></span>**[SRS\_Mirror\_00007] The Bus Mirroring module shall filter incoming frames**

frames that match at least one filter shall be mirrored.

*Use Case:* Monitor timeout of the response to a transmitted request message.

together with related bus status information.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-9-0).

*Rationale:* Optimal use of bandwidth on buses with large frames.

*Use Case:* Mirroring from CAN (FD)/LIN/FlexRay to CAN FD/CAN XL/FlexRay/Ethernet/CDD.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-8-0), and modification of filters, see

<span id="page-11-1"></span>**[SRS\_Mirror\_00008] The Bus Mirroring module shall serialize incoming frames**

<span id="page-11-2"></span>**[SRS\_Mirror\_00015] The Bus Mirroring module shall remap LIN PIDs and CAN**

*Description:* The Bus Mirroring module shall remap CAN IDs and shall map LIN PIDs to

5

12 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

The Bus Mirroring module shall serialize incoming frames using a defined mirroring protocol. The protocol shall have a uniquely identifiable layout, and shall contain the time stamp, identification, and content of collected frames

The Bus Mirroring module shall select incoming frames based on filters. If no filter is active, no source frames shall be mirrored. If filters are active, source

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

CAN IDs.

*Rationale:* Avoid conflicts on a CAN (FD) destination bus.

*Use Case:* Mirroring from CAN (FD)/LIN to CAN (FD).

*Dependencies:* Configuration of mapping rules, see [\[SRS\\_Mirror\\_00016\]](#page-9-1).

*Rationale:* Reduce bus traffic on destination bus.

[\[SRS\\_Mirror\\_00011\]](#page-13-0).

Concept 634 "Bus Mirroring"

d

c

d

c

**IDs**

d

*Description:*

*Supporting Material:*

**and bus states**

*Description:*

*Supporting Material:*

4

<span id="page-12-0"></span>**[SRS\_Mirror\_00009] The Bus Mirroring module shall create a status frame**

*Description:* The Bus Mirroring module shall create a status frame containing information

<span id="page-12-1"></span>**[SRS\_Mirror\_00013] The Bus Mirroring module shall queue output frames**

*Description:* The Bus Mirroring module shall queue all outgoing frames (direct CAN (FD)

*Rationale:* The destination bus cannot always cope with the speed messages are acquired

13 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

from the source buses. Queueing can solve this problem if it is only temporal.

*Rationale:* Status information is also interesting in CAN (FD) to CAN (FD) and LIN to CAN

about irregular states of the source buses.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-9-0).

Concept 634 "Bus Mirroring"

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

(FD) mirroring.

*Use Case:* Mirroring from CAN (FD)/LIN to CAN (FD).

Concept 634 "Bus Mirroring"

frames or serialized frames).

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00003\]](#page-8-1). *Use Case:* Compensation of message bursts on one or more source buses.

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-13-1"></span>**[SRS\_Mirror\_00010] The Bus Mirroring module shall provide an interface to con-**

*Rationale:* Mirroring is only required in certain circumstances and shall be disabled

<span id="page-13-0"></span>**[SRS\_Mirror\_00011] The Bus Mirroring module shall provide an interface to con-**

*Rationale:* To reduce bus load, only the interesting part of the traffic shall be mirrored.

<span id="page-13-2"></span>**[SRS\_Mirror\_00012] The Bus Mirroring module shall provide an interface for**

*Description:* The Bus Mirroring module shall provide an interface for de-initialization of the

5

14 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

The Bus Mirroring module shall provide an interface for the activation and deactivation of preconfigured filters and for adding new filters and removing

The Bus Mirroring module shall provide an interface for setting the destination bus, for activation and deactivation of source buses, and for disabling the

**trol the mirroring state**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**module shutdown**

*Dependencies:* –

*Dependencies:* –

**trol the active filters**

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

mirroring completely.

Concept 634 "Bus Mirroring"

otherwise.

*Use Case:* Runtime control of mirroring.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

them again.

*Use Case:* Runtime control of frame filtering.

*Upstream requirements:* [RS\\_Main\\_00651](#page-15-1)

module.

*Use Case:* ECU shutdown, ECU degradation.

*Rationale:* Basic functionality.

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-8-0)

Concept 634 "Bus Mirroring"

4

Concept 634 "Bus Mirroring"

<span id="page-14-0"></span>**4.3 Non-Functional Requirements (Qualities)**

The Bus Mirroring currently does not have any non-functional requirements.

15 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

*Supporting Material:*

c

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00002\]](#page-8-0) [\[SRS\\_Mirror\\_00003\]](#page-8-1) [\[SRS\\_Mirror\\_00004\]](#page-9-0) [\[SRS\\_Mirror\\_00005\]](#page-10-2) [\[SRS\\_Mirror\\_00006\]](#page-10-3) [\[SRS\\_Mirror\\_00007\]](#page-11-0) [\[SRS\\_Mirror\\_00008\]](#page-11-1) [\[SRS\\_Mirror\\_00009\]](#page-12-0) [\[SRS\\_Mirror\\_00010\]](#page-13-1) [\[SRS\\_Mirror\\_00011\]](#page-13-0) [\[SRS\\_Mirror\\_00012\]](#page-13-2) [\[SRS\\_Mirror\\_00013\]](#page-12-1) [\[SRS\\_Mirror\\_00014\]](#page-9-2) [\[SRS\\_Mirror\\_00015\]](#page-11-2) [\[SRS\\_Mirror\\_00016\]](#page-9-1)

<span id="page-15-0"></span>**5 Requirements Tracing**

Requirements] and links to the fulfillment of these.

<span id="page-15-1"></span>**[RS\_Main\_00651]** AUTOSAR shall support mirroring of

networks

**Requirement Description Satisfied by**

CAN, LIN, and FlexRay to CAN, Flex Ray, Ethernet, or proprietary

The following table references the requirements specified in the [\[3,](#page-16-3) AUTOSAR Main

**Table 5.1: Requirements Tracing**

16 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

<span id="page-16-0"></span>**6 References**

<span id="page-16-2"></span>[2] Glossary

<span id="page-16-1"></span>[1] Standardization Template

<span id="page-16-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

17 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

<span id="page-17-0"></span>**A Change History of AUTOSAR Traceable Items**

as hyperlinks in the document.

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-17-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-17-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-17-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-17-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-17-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-17-8"></span>**A.2.3 Deleted Requirements in R23-11**

[\[SRS\\_Mirror\\_00013\]](#page-12-1) [\[SRS\\_Mirror\\_00015\]](#page-11-2) [\[SRS\\_Mirror\\_00016\]](#page-9-1)

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-17-1"></span>**A.1 Traceable Item History of this Document According to**

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00006\]](#page-10-3) [\[SRS\\_Mirror\\_00008\]](#page-11-1) [\[SRS\\_Mirror\\_00009\]](#page-12-0)

<span id="page-17-5"></span>**A.2 Traceable Item History of this Document According to**

18 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

<span id="page-18-0"></span>**A.3 Traceable Item History of this Document According to**

<span id="page-18-4"></span>**A.4 Traceable Item History of this Document According to**

<span id="page-18-8"></span>**A.5 Traceable Item History of this Document According to**

19 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

**AUTOSAR Release R22-11**

<span id="page-18-1"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-18-2"></span>**A.3.2 Changed Requirements in R22-11**

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00008\]](#page-11-1)

<span id="page-18-3"></span>**A.3.3 Deleted Requirements in R22-11**

**AUTOSAR Release R21-11**

<span id="page-18-5"></span>**A.4.1 Added Requirements in R21-11**

<span id="page-18-6"></span>**A.4.2 Changed Requirements in R21-11**

<span id="page-18-7"></span>**A.4.3 Deleted Requirements in R21-11**

**AUTOSAR Release R20-11**

<span id="page-18-9"></span>**A.5.1 Added Requirements in R20-11**

[\[SRS\\_Mirror\\_00015\]](#page-11-2)

[SRS\_Mirror\_NA]

none

none

none

none

<span id="page-19-0"></span>**A.5.2 Changed Requirements in R20-11**

<span id="page-19-1"></span>**A.5.3 Deleted Requirements in R20-11**

**AUTOSAR Release R19-11**

<span id="page-19-3"></span>**A.6.1 Added Requirements in R19-11**

<span id="page-19-4"></span>**A.6.2 Changed Requirements in R19-11**

<span id="page-19-5"></span>**A.6.3 Deleted Requirements in R19-11**

**AUTOSAR Release 4.4.0**

<span id="page-19-7"></span>**A.7.1 Added Requirements in 4.4.0**

<span id="page-19-8"></span>**A.7.2 Changed Requirements in 4.4.0**

<span id="page-19-2"></span>**A.6 Traceable Item History of this Document According to**

<span id="page-19-6"></span>**A.7 Traceable Item History of this Document According to**

[\[SRS\\_Mirror\\_00001\]](#page-7-4) [\[SRS\\_Mirror\\_00002\]](#page-8-0) [\[SRS\\_Mirror\\_00003\]](#page-8-1) [\[SRS\\_Mirror\\_00004\]](#page-9-0) [\[SRS\\_Mirror\\_00005\]](#page-10-2) [\[SRS\\_Mirror\\_00006\]](#page-10-3) [\[SRS\\_Mirror\\_00007\]](#page-11-0) [\[SRS\\_Mirror\\_00008\]](#page-11-1) [\[SRS\\_Mirror\\_00009\]](#page-12-0) [\[SRS\\_Mirror\\_00010\]](#page-13-1) [\[SRS\\_Mirror\\_00011\]](#page-13-0) [\[SRS\\_Mirror\\_00012\]](#page-13-2)

20 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

[\[SRS\\_Mirror\\_00013\]](#page-12-1) [\[SRS\\_Mirror\\_00014\]](#page-9-2) [\[SRS\\_Mirror\\_00016\]](#page-9-1)

none

none

none

none

none

none

<span id="page-20-0"></span>**A.7.3 Deleted Requirements in 4.4.0**

21 of 21 Document ID 874: AUTOSAR\_CP\_RS\_BusMirroring

none