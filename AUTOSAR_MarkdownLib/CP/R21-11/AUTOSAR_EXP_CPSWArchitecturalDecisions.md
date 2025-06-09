Software Architectural Decisions

**Document Title** Explanation of Classic Platform

**Document Change History**

1 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1028

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Overview](#page-6-0) 7

[5 Architectural Decisions](#page-7-0) 8

3 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

[5.1 Ordering of structure elements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . 8 [5.2 Header File Cleanup](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

This explanatory document provides additional information on architectural decisions

The main objective of this document is to provide a documentation of architectural decisions made for the AUTOSAR Classic Platform to make such decisions comprehensible and reviewable in the future and ultimately get a more maintainable standard.

This document covers decisions made for the software architecture of the AUTOSAR Classic Platform. The main audience of this document are architects of the AUTOSAR

4 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

Classic Platform as well as members of other working groups.

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

made for the AUTOSAR Classic Platform standard.

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

are not contained in the AUTOSAR glossary [\[1\]](#page-9-0).

There are currently no terms and acronyms which have a local scope and therefore

5 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

<span id="page-5-0"></span>**3 Related Documentation**

EXP\_LayeredSoftwareArchitecture].

This document provides an overview of the architectural decisions that have been made for the AUTOSAR Classic Platform and their rationale. A high-level overview of the current AUTOSAR Classic Platform architecture is provided in [\[2,](#page-9-1)

6 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

This chapter provides an overview of the organization and structure of decisions listed

The decision itself. Impact or direct consequences (for example, changes to interfaces) of the decision are not documented in the normal case. Changes are requested during the roll-out process after the decision has been made.

Lists the assumptions that have been made before making the decision itself. These assumptions are documented in order to be able to review decisions in

Provides an overview of the constraints that were identified to have an impact on possible solutions. The constraints are also documented in order to be

States if the decision has a direct impact on existing applications.

the future and check if some assumptions probably no longer hold.

reference points for future reviews of the decision.

than the decision that has been made.

Lists requirements related to the decision.

**Alternatives** Lists the alternatives that were considered and a rationale why they are worse

7 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

in this document. All decisions are organized in a table as described below.

**Date of approval** Date when the decision has been approved by CF-CCB.

**Rationale** A rationale for the decision. **Category** Category of the decision.

**Remarks** Lists remarks on the decisions.

<span id="page-6-0"></span>**4 Overview**

**Decision**

**Application affected**

**Assumptions**

**Constraints**

**Related requirements**

<span id="page-7-0"></span>**5 Architectural Decisions**

<span id="page-7-1"></span>**5.1 Ordering of structure elements**

compliant.

definitions.

not follow this rule.

**Date of approval** 2017 (before ArcDecision process was introduced)

There shall be only 3 types of headers:

None

<span id="page-7-2"></span>**5.2 Header File Cleanup**

Yes

sic Platform.

**Decision**

**Application affected**

**Assumptions**

**Remarks**

**Related requirements**

**Decision**

**Date of approval** 2021

**Category** None

**Constraints** None

This chapter lists architectural decisions that have been made for the AUTOSAR Clas-

**Rationale** Object code interoperability could be jeopardized by deviating structure type

**Alternatives** The order of structure elements in the SWS is not prescribed by the standard. An implementation is free to do any desired re-ordering.

> 1. The module header (e.g. NvM.h, CanIf.h, EcuM.h, ...) 2. The private header between two modules (e.g. BswM\_Sd.h,

Can\_GeneralTypes.h, ComStackTypes.h, ...)

5

8 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

3. The shared header (e.g. PlatformTypes.h, StandardTypes.h,

5

Adc\_SchM.h, Dcm\_Externals.h, ...)

where no element names are involved at all.

The order of structure elements as defined by the SWS is considered as part of the standard. Implementation specific optimizations, e.g. a re-ordering of structure elements by size to avoid alignment gaps, are therefore not standard

Structure elements are usually accessed via name, which means that the order shouldn't matter. There are however valid use-cases like the initialization of structures without designated initializers (e.g. my\_struct x = {0, 42})

In resource optimized implementations, structure elements are usually ordered by size to avoid alignment gaps. This helps to increase efficiency and reduces memory consumption. Nevertheless some structures defined in AUTOSAR do

4

is however free to have such headers for its own purpose.

• A library cannot have private headers by definition

**Rationale** This is sufficient for an external view to answer the question which header is

**Alternatives** Keep the current BSW implementation focused header file concept.

9 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions

• Shared headers only consist of types and enums (No function

• All header files are self-contained

Rte\_<Mip>.h)

prototypes...)

**Consequences:**

needed by a user.

No

None

**Category** None

**Assumptions** None **Constraints** None

**Remarks** None

**Application affected**

**Related requirements** via <Mip>\_Externals.h

**Rules:**

4 Any additional headers are no longer necessary and are dropped/removed from the SWS. This means that they are no longer standardized. An implementation

• A module which uses types of another BSW in its own interface must consider moving such types into a shared header (Exception: types of service interfaces which are generated by the RTE and are available via

• Shared headers do never depend on other module or private headers • For callouts to integration code or CDDs: The prototypes are available

• The tables for types and APIs (C interface) shall have a line "Available via" to indicate the name of the header which exports the type/function

**References**

<span id="page-9-0"></span>[1] Glossary

AUTOSAR\_TR\_Glossary

<span id="page-9-1"></span>[2] Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

10 of 10 Document ID 1028: AUTOSAR\_EXP\_CPSWArchitecturalDecisions