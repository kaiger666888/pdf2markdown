**Document Title** Requirements on DIO Driver

**Document Change History**

• Editorial changes

• Editorial changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

documents

5

1 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

• Changed Document Status from Final to

• Removed references to BMW and HIS

• Add section 5 Requirements Tracing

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

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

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

**Document Identification No** 191

4

• Editorial changes

• Editorial changes

Administration • Added [\[SRS\\_Dio\\_12900\]](#page-11-0)

• Requirement IDs changed

• Legal disclaimer revised

• Legal disclaimer revised

• Updated for requirements traceability

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 15 independent documents for Release 2.0

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

V1.0.0

2 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-14-0) 15

[A Change history of AUTOSAR traceable items](#page-15-0) 16

4 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

[lease R24-11](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.1.1 Added Requirements in R24-11](#page-15-2) . . . . . . . . . . . . . . . . . 16 [A.1.2 Changed Requirements in R24-11](#page-15-3) . . . . . . . . . . . . . . . . 16 [A.1.3 Deleted Requirements in R24-11](#page-15-4) . . . . . . . . . . . . . . . . . 16

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-15-1)

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration and Initialization](#page-8-3) . . . . . . . . . . . . . . . . . . 9 [4.2.2 Normal Operation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Non-Functional Requirements \(Qualities\)](#page-12-0) . . . . . . . . . . . . . . . . . . 13

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements Guidelines](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.3 Requirement structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module DIO Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

<span id="page-5-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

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

6 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

<span id="page-5-1"></span>**2.1 Document Conventions**

<span id="page-5-2"></span>**2.2 Requirements Guidelines**

document are to be interpreted as follows.

([\[1\]](#page-14-1)).

Traceability ([\[1\]](#page-14-1)).

force of these words.

the specification.

different course.

this label.

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

provides.)

<span id="page-6-0"></span>**2.3 Requirement structure**

**Functional Requirements**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-14-2).

**Abbreviation / Acronym: Description:** CS Chip select

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

ICU Interrupt Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

MCAL Microcontroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

The glossary below includes acronyms and abbreviations relevant to DIO Driver that

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

8 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

Often used in the term 'EOL Programming' or 'EOL Configuration'

hardware and accessible synchronously (typically controlled

a logical group. A DIO channel group is a subset of one DIO

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional Overview**

behavior of this driver is synchronous.

<span id="page-8-2"></span>**4.2 Functional Requirements**

<span id="page-8-3"></span>**4.2.1 Configuration and Initialization**

*Upstream requirements:* [RS\\_BRF\\_01024](#page-13-1)

names:

<span id="page-8-4"></span>**[SRS\_Dio\_12355] Symbolic names shall be configured**

• DIO channel names

• DIO port names

• DIO channel group names

erties in [\[3\]](#page-14-3)).

*Description:*

d

The following expressions are used within the DIO driver:

*Expression Explanation*

This chapter describes all requirements driving the work to define the DIO Driver.

The DIO driver provides port and channel based read and write access to the internal general purpose I/O ports. The read and write behavior is unbuffered. The basic

DIO channel Represents a single general-purpose digital input/output pin DIO port Represents multiple DIO channels that are grouped by

DIO channel group Represents multiple adjoining DIO channels represented by

The configuration and initialization of the port structure is not part of the DIO driver. This is done by the Port driver (see [SRS\_Port\_12001] Configuration of port pin prop-

5

9 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

The DIO driver shall allow the static configuration of the following symbolic

by one hardware register).

port, accessible synchronously. Example: Port pins 2..6 of an 8 bit port

Example: Port A (8 bit) of Freescale HC08

4

<span id="page-9-1"></span>**[SRS\_Dio\_12003] The DIO Driver shall provide a service that writes a data word**

<span id="page-9-2"></span>**[SRS\_Dio\_12004] The DIO Driver shall provide a service that writes a selectable**

*Rationale:* Allow for simultaneous setting of a group of DIO channels of a DIO port that

10 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

The DIO Driver shall provide a service that writes a selectable number of adjoining bits to an assigned part of a DIO port. The operation shall be

The DIO Driver shall provide a service that writes a data word to the assigned DIO port. The operation shall be unbuffered. There shall be no influence to the

*Rationale:* Provide human readable symbolic names for DIO channels

*Use Case:* – *Dependencies:* –

<span id="page-9-0"></span>**4.2.2 Normal Operation**

**to the assigned DIO port**

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

–

unbuffered.

input functionality of the port.

*Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

**number of adjoining bits to an assigned part of a DIO port**

has multiple external assignments. *Use Case:* Write access to DIO ports with multiple assignments.

*Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

*Use Case:* Write access to an entire DIO port.

–

*Supporting Material:*

c

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-10-0"></span>**[SRS\_Dio\_12005] The DIO Driver shall provide a service for write access to single**

*Description:* The DIO Driver shall provide a service for write access to single DIO channels

<span id="page-10-1"></span>**[SRS\_Dio\_12006] The DIO Driver shall provide a service for reading a data word**

<span id="page-10-2"></span>**[SRS\_Dio\_12007] The DIO Driver shall provide a service for reading a selectable**

5

11 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

The DIO Driver shall provide a service for reading a selectable number of adjoining bits from an assigned part of a DIO port. The operation shall be

influence to the output functionality of the port.

The DIO Driver shall provide a service for reading a data word from the assigned DIO port. The operation shall be unbuffered. There shall be no

**DIO channels**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

*Rationale:* Basic functionality

unbuffered.

*Use Case:* Read access to an entire DIO port.

*Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

**number of adjoining bits from an assigned part of a DIO port**

*Use Case:* Read access to DIO ports with multiple assignments.

*Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

**from the assigned DIO port**

(specific port pins). *Rationale:* Efficient handling of single DIO channels.

*Use Case:* Write access to a particular DIO channel (port pin). *Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

4

<span id="page-11-1"></span>**[SRS\_Dio\_12008] The DIO Driver shall provide a service for reading one bit of an**

*Description:* The DIO Driver shall provide a service for reading one bit of an assigned DIO channel (specific port pin). The operation shall be unbuffered.

> The DIO Driver shall provide a service to flip (change from 1 to 0 or from 0 to 1) one bit of an assigned DIO channel (specific port pin) and return the level of the

*Supporting Material:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**assigned DIO channel**

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

–

*Rationale:* Efficient handling of single DIO channels. *Use Case:* Read access to a particular DIO channel. *Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

*Rationale:* Efficient handling of single DIO channels.

*Dependencies:* [\[SRS\\_Dio\\_12352\]](#page-12-1) General read/write behavior

<span id="page-11-0"></span>**[SRS\_Dio\_12900] The DIO Driver shall provide a service to flip**

channel after flip. The operation shall be unbuffered.

12 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

*Use Case:* Read & write access to a particular DIO channel to flip the level.

<span id="page-12-1"></span>**[SRS\_Dio\_12352] The DIO driver shall allow reading from and writing to DIO**

The DIO driver shall allow reading from and writing to DIO ports, channel groups and channels regardless of the configuration of their direction. If a channel configured as input is written to, the value shall be written to the output register, but does not appear on the physical port pin. If a channel configured as output is read, the value of the real pin level is read, if supported by hardware. Otherwise, the value of the port output register is read.

Simplify implementation of all DIO read and write services. Allow readback of output pins. Allow presetting of output values before switching the port pin to

All re-entrant functions of the DIO Driver shall perform the following access

A specific microcontroller (or a specific compiler) does not provide atomic access to single port pins. For that reason, the implementation has to use read-modify-write operations on the whole port. Concurrent access to pins of the same port will lead to data integrity problems if concurrent access is not

*Rationale:* Avoid data integrity problems within concurrent access of DIO Driver API

13 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

**ports, channel groups and channels** *Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

output direction.

<span id="page-12-0"></span>**4.3 Non-Functional Requirements (Qualities)**

<span id="page-12-2"></span>**[SRS\_Dio\_12424] Provide atomicity of DIO access**

actions in an atomic way:

• DIO channel groups

• DIO ports • DIO channels

functions.

blocked.

–

*Use Case:* See rationale.

–

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-2)

*Dependencies:* –

d

*Description:*

*Rationale:*

*Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-13-0"></span>**5 Requirements Tracing**

<span id="page-13-2"></span>**[RS\_BRF\_01864]** AUTOSAR microcontroller

**Requirement Description Satisfied by**

abstraction shall provide mapping of I/O signals to digital I/O ports

<span id="page-13-1"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

of these.

The following table references the features specified in [\[4\]](#page-14-4) and links to the fulfillments

**Table 5.1: Requirements Tracing**

14 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

[\[SRS\\_Dio\\_12355\]](#page-8-4)

[\[SRS\\_Dio\\_12900\]](#page-11-0)

[\[SRS\\_Dio\\_12003\]](#page-9-1) [\[SRS\\_Dio\\_12004\]](#page-9-2) [\[SRS\\_Dio\\_12005\]](#page-10-0) [\[SRS\\_Dio\\_12006\]](#page-10-1) [\[SRS\\_Dio\\_12007\]](#page-10-2) [\[SRS\\_Dio\\_12008\]](#page-11-1) [\[SRS\\_Dio\\_12352\]](#page-12-1) [\[SRS\\_Dio\\_12424\]](#page-12-2)

<span id="page-14-0"></span>**6 References**

<span id="page-14-2"></span>[2] Glossary

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_PortDriver

<span id="page-14-4"></span>[4] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-14-3"></span>[3] Requirements on Port Driver

AUTOSAR\_FO\_TPS\_StandardizationTemplate

15 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver

<span id="page-15-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-15-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-15-4"></span>**A.1.3 Deleted Requirements in R24-11**

<span id="page-15-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-15-1"></span>**A.1 Traceable item history of this document according to AU-**

16 of 16 Document ID 191: AUTOSAR\_CP\_RS\_DIODriver