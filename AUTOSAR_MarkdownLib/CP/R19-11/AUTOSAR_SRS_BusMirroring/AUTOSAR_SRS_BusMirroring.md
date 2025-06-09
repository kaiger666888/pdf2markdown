**Document Title** Requirements on Bus Mirroring

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Fixed referenced documents • Changed Document Status from

Document ID 874: AUTOSAR\_SRS\_BusMirroring

Final to published

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

1 of 14

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 874

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 14

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions To Be Used](#page-4-0) 5

[3 Acronyms and Abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-12-0) 13

[6 References](#page-13-0) 14

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 Configuration](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.2 Initialization](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Normal Operation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 14

<span id="page-3-0"></span>**1 Scope of Document**

4 of 14

This document specifies requirements on the Bus Mirroring module (Mirror).

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

<span id="page-4-0"></span>**2 Conventions To Be Used**

Traceability.

for Traceability.

5 of 14

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-13-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-13-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

<span id="page-5-0"></span>**3 Acronyms and Abbreviations**

6 of 14

terms that are not defined in the [\[2,](#page-13-2) AUTOSAR glossary].

Currently, the Bus Mirroring module does not define any acronyms, abbreviations, or

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

<span id="page-6-0"></span>**4 Requirements Specification**

the same way, possibly with re-mapped CAN IDs.

<span id="page-6-2"></span>**4.2 Functional Requirements**

mirrored using the Port Mirroring feature of Ethernet switches.

as source and destination bus. *Rationale:* Configuration of the buses participating in the mirroring.

<span id="page-6-1"></span>**4.1 Functional Overview**

communication buses.

such a mirroring.

special CAN IDs.

like I2C or MOST.

<span id="page-6-3"></span>**4.2.1 Configuration**

*Type:* valid

*Description:*

7 of 14

module.

This chapter describes all requirements driving the work to define the Bus Mirroring

Many communication buses in a vehicle are not directly accessible by a tester. The aim of the Bus Mirroring is to enable a tester to listen to the traffic on such internal

To avoid flooding intermediate communication buses by traffic that needs to be rerouted over an internal bus, a filtering shall be configurable on each node involved in

Testers connected via CAN shall receive unmodified CAN frames and LIN frames with

On intermediate CAN buses, the mirrored CAN and LIN frames shall be transmitted in

Testers connected via Ethernet shall receive a stream containing current time, identification, and content of CAN, LIN, and FlexRay frames. Ethernet frames shall be

On intermediate FlexRay, Ethernet, and proprietary buses, the same stream encoding as on external Ethernet connections is used. Proprietary buses are handled by CDDs, and may represent buses that are not controlled directly by AUTOSAR, virtual buses implemented in RAM, or communication buses that are not supported by AUTOSAR

<span id="page-6-4"></span>**[SRS\_Mirror\_00001] The source and destination buses shall be configurable** d

5

— AUTOSAR CONFIDENTIAL —

The Bus Mirroring module shall support configuration of the source buses and the destination buses used for mirroring. A bus shall not be configurable both

Document ID 874: AUTOSAR\_SRS\_BusMirroring

4

The Bus Mirroring module shall support configuration of a set of static frame filters and a number of dynamically assignable frame filters. These filters shall be configurable separately for each source bus. The filters shall be inclusive – if

*Use Case:* Mirroring of CAN/LIN frames to CAN and CAN/LIN/FlexRay frames to

no filter is active, no frames will be mirrored.

*Description:* The Bus Mirroring module shall support configuration of the number of

*Rationale:* The number of output frames that need to be stored strongly depends on the

transmitted frames that shall be queued on each destination bus.

The Bus Mirroring module shall support configuration of the collection method used for each destination bus. Frames are either forwarded and a status frame

Document ID 874: AUTOSAR\_SRS\_BusMirroring

is created, or frames are collected together with status information.

5

— AUTOSAR CONFIDENTIAL —

FlexRay/Ethernet/CDD.

Concept 634 "Bus Mirroring"

**[SRS\_Mirror\_00002] Frame filters shall be configurable** d

Concept 634 "Bus Mirroring"

<span id="page-7-2"></span>**[SRS\_Mirror\_00003] The queue size shall be configurable** d

Concept 634 "Bus Mirroring"

**[SRS\_Mirror\_00004] The collection method shall be configurable** d

*Rationale:* Reduce bus traffic on destination bus.

*Use Case:* Adaptation to actual use case.

use case.

*Use Case:* Adaptation to actual use case.

*Dependencies:* –

<span id="page-7-0"></span>c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

*Supporting Material:*

*Description:*

8 of 14

*Supporting Material:*

*Description:*

*Supporting Material:*

4

<span id="page-8-3"></span>**[SRS\_Mirror\_00016] The re-mapping of CAN IDs and the mapping of LIN PIDs**

applied to remap CAN IDs and map LIN PIDs to new CAN IDs.

*Rationale:* The Bus Mirroring module shall be able to cope with different CAN ID ranges in

*Description:* The Bus Mirroring module shall support configuration of the timings related to

<span id="page-8-1"></span>**[SRS\_Mirror\_00005] The Bus Mirroring module shall provide an interface for**

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

status acquisition, status message transmission, and serialization.

*Description:* The Bus Mirroring module shall support configuration of the rules that are

*Rationale:* The Bus Mirroring module shall make optimal usage of the frame size on the

destination bus.

Concept 634 "Bus Mirroring"

a CAN destination bus.

<span id="page-8-2"></span>**[SRS\_Mirror\_00014] Timings shall be configurable** d

*Rationale:* The optimal timing depends strongly on the use case.

Concept 634 "Bus Mirroring"

Concept 634 "Bus Mirroring"

*Use Case:* Adaptation to actual use case.

*Use Case:* Adaptation to actual use case.

*Use Case:* Adaptation to actual use case.

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

**shall be configurable** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

<span id="page-8-0"></span>**4.2.2 Initialization**

**module initialization** d

*Supporting Material:*

9 of 14

*Supporting Material:*

*Supporting Material:*

The Bus Mirroring module shall provide an interface for initialization of all states and all global variables of the module. Before initialization, the Bus Mirroring

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

<span id="page-9-0"></span>**4.2.3 Normal Operation**

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-9-3"></span>c*[\(RS\\_Main\\_00651\)](#page-12-1)*

**and bus states** d

10 of 14

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

*Use Case:* Collect input frames.

*Rationale:* Basic functionality.

*Use Case:* ECU initialization.

module is inactive.

Concept 634 "Bus Mirroring"

CAN, LIN, and FlexRay frames.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of source buses, see [\[SRS\\_Mirror\\_00001\]](#page-6-4).

*Rationale:* Access to frames from different bus types.

*Rationale:* Reduce bus traffic on destination bus.

[\[SRS\\_Mirror\\_00011\]](#page-11-0).

Concept 634 "Bus Mirroring"

<span id="page-9-1"></span>**[SRS\_Mirror\_00006] The Bus Mirroring module shall collect incoming frames** d

*Description:* The Bus Mirroring module shall provide interfaces for the collection of incoming

<span id="page-9-2"></span>**[SRS\_Mirror\_00007] The Bus Mirroring module shall filter incoming frames** d

frames that match at least one filter shall be mirrored.

*Use Case:* Monitor timeout of the response to a transmitted request message.

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-7-0), and modification of filters, see

**[SRS\_Mirror\_00008] The Bus Mirroring module shall serialize incoming frames**

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

The Bus Mirroring module shall select incoming frames based on filters. If no filter is active, no source frames shall be mirrored. If filters are active, source

*Description:*

*Supporting Material:*

The Bus Mirroring module shall serialize incoming frames using a defined mirroring protocol. The protocol shall have a uniquely identifiable layout, and shall contain the time stamp, identification, and content of collected frames

together with related bus status information.

<span id="page-10-0"></span>**[SRS\_Mirror\_00009] The Bus Mirroring module shall create a status frame** d

*Description:* The Bus Mirroring module shall create a status frame containing information

*Rationale:* Status information is also interesting in CAN-CAN and LIN-CAN mirroring.

<span id="page-10-2"></span>**[SRS\_Mirror\_00013] The Bus Mirroring module shall queue output frames** d

*Description:* The Bus Mirroring module shall queue all outgoing frames (direct CAN frames

*Rationale:* The destination bus cannot always cope with the speed messages are acquired

<span id="page-10-1"></span>**[SRS\_Mirror\_00010] The Bus Mirroring module shall provide an interface to con-**

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

from the source buses. Queueing can solve this problem if it is only temporal.

about irregular states of the source buses.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-7-1).

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00003\]](#page-7-2). *Use Case:* Compensation of message bursts on one or more source buses.

Concept 634 "Bus Mirroring"

or serialized frames).

Concept 634 "Bus Mirroring"

*Use Case:* Mirroring from CAN/LIN to CAN.

*Dependencies:* Configuration of collection method, see [\[SRS\\_Mirror\\_00004\]](#page-7-1). *Use Case:* Mirroring from CAN/LIN/FlexRay to FlexRay/Ethernet/CDD.

*Rationale:* Optimal use of bandwidth on buses with large frames.

Concept 634 "Bus Mirroring"

*Type:* valid

*Description:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

11 of 14

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

**trol the mirroring state** d

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Type:* valid

The Bus Mirroring module shall provide an interface for setting the destination bus, for activation and deactivation of source buses, and for disabling the

*Rationale:* Mirroring is only required in certain circumstances and shall be disabled

**[SRS\_Mirror\_00011] The Bus Mirroring module shall provide an interface to con-**

*Rationale:* To reduce bus load, only the interesting part of the traffic shall be mirrored.

**[SRS\_Mirror\_00012] The Bus Mirroring module shall provide an interface for**

*Description:* The Bus Mirroring module shall provide an interface for de-initialization of the

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

The Bus Mirroring module shall provide an interface for the activation and deactivation of preconfigured filters and for adding new filters and removing

*Type:* valid

*Dependencies:* –

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00651\)](#page-12-1)*

**trol the active filters** d

*Type:* valid

mirroring completely.

Concept 634 "Bus Mirroring"

*Dependencies:* Configuration of filters, see [\[SRS\\_Mirror\\_00002\]](#page-7-0)

Concept 634 "Bus Mirroring"

otherwise.

*Use Case:* Runtime control of mirroring.

them again.

*Use Case:* Runtime control of frame filtering.

module.

*Use Case:* ECU shutdown, ECU degradation.

Concept 634 "Bus Mirroring"

*Rationale:* Basic functionality.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-11-1"></span>c*[\(RS\\_Main\\_00651\)](#page-12-1)*

**module shutdown** d

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-12-1)*

*Supporting Material:*

12 of 14

*Type:* valid

<span id="page-12-0"></span>**5 Requirements Tracing**

13 of 14

The following table references the requirements specified in [\[3\]](#page-13-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

ment this means that this requirement is not fulfilled by this document.

<span id="page-12-1"></span>**[RS\_Main\_00651]** AUTOSAR shall support mirroring of CAN, LIN,

proprietary networks

**Requirement Description Satisfied by**

and FlexRay to CAN, FlexRay, Ethernet, or

AUTOSAR CP R19-11

[\[SRS\\_Mirror\\_00001\]](#page-6-4) [\[SRS\\_Mirror\\_00002\]](#page-7-0) [\[SRS\\_Mirror\\_00003\]](#page-7-2) [\[SRS\\_Mirror\\_00004\]](#page-7-1) [\[SRS\\_Mirror\\_00005\]](#page-8-1) [\[SRS\\_Mirror\\_00006\]](#page-9-1) [\[SRS\\_Mirror\\_00007\]](#page-9-2) [\[SRS\\_Mirror\\_00008\]](#page-9-3) [\[SRS\\_Mirror\\_00009\]](#page-10-0) [\[SRS\\_Mirror\\_00010\]](#page-10-1) [\[SRS\\_Mirror\\_00011\]](#page-11-0) [\[SRS\\_Mirror\\_00012\]](#page-11-1) [\[SRS\\_Mirror\\_00013\]](#page-10-2) [\[SRS\\_Mirror\\_00014\]](#page-8-2) [\[SRS\\_Mirror\\_00016\]](#page-8-3)

<span id="page-13-0"></span>**6 References**

<span id="page-13-2"></span>[2] Glossary

14 of 14

— AUTOSAR CONFIDENTIAL —

Document ID 874: AUTOSAR\_SRS\_BusMirroring

<span id="page-13-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-13-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate