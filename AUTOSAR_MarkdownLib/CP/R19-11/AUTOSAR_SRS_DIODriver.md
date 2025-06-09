1 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

**Document Title** Requirements on DIO Driver

**Document Change History**

No content changes

Final to published

Editorial changes

HIS documents Editorial changes

Editorial changes

Editorial changes

traceability

extended

 Requirement IDs changed Updated for requirements

Added SRS\_Dio\_12900

Legal disclaimer revised

Legal disclaimer revised

Document meta information

Small layout adaptations made

Changed Document Status from

Removed references to BMW and

Add section 5 Requirements Tracing

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

**Document Identification No** 191

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0

SPAL V1.0.0

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 15 independent documents

Initial release as a part of the SRS

2 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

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

5 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

**1.1 Constraints**

medium priority.

<span id="page-4-1"></span>This document specifies requirements on the module DIO Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

choosing a different course.

feature the option provides.)

any behavior described with this label.

**2.1 Conventions used**

<span id="page-5-1"></span>unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

for Comment RFC 2119 from the Internet Engineering Task Force IETF)

level of the document in which they are used modifies the force of these words.

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

In requirements, the following specific semantics are used (taken from Request

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirement structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Interrupt Capture Unit

MCU Microcontroller Unit

MCAL Microconroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is

9 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

The DIO driver provides port and channel based read and write access to the internal general purpose I/O ports. The read and write behavior is unbuffered. The basic

DIO port: Represents multiple DIO channels that are grouped by hardware and

Example: Port A (8 bit) of Freescale HC08 DIO channel group: Represents multiple adjoining DIO channels represented by a logical

Example: Port pins 2..6 of an 8 bit port

accessible synchronously (typically controlled by one hardware register).

group. A DIO channel group is a subset of one DIO port, accessible

DIO channel: Represents a single general-purpose digital input/output pin

<span id="page-8-0"></span>**4 Functional Overview**

behavior of this driver is synchronous.

*Expression Explanation*

The following expressions are used within the DIO driver:

synchronously.

<span id="page-8-1"></span>**4.1 DIO Driver**

SRS\_Dio\_12003, SRS\_Dio\_12004, SRS\_Dio\_12005, SRS\_Dio\_12006, SRS\_Dio\_12007, SRS\_Dio\_12008, SRS\_Dio\_12352, SRS\_Dio\_12424,

10 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_01024 AUTOSAR shall provide naming

RS\_BRF\_01864 AUTOSAR microcontroller

I/O ports

rules for public symbols

abstraction shall provide mapping of I/O signals to digital

**Requirement Description Satisfied by**

SRS\_Dio\_12355

SRS\_Dio\_12900

11 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

*Description:* The DIO Driver shall provide a service that writes a selectable number of adjoining bits to an assigned part of a DIO port.

**6.1.1.2.2 [SRS\_Dio\_12004] The DIO Driver shall provide a service that writes a** 

**selectable number of adjoining bits to an assigned part of a DIO port**

The configuration and initialization of the port structure is not part of the DIO driver. This is done by the Port driver (see [SRS\_Port\_12001] Configuration of port pin

*Description:* The DIO driver shall allow the static configuration of the following symbolic

**6.1.1.2.1 [SRS\_Dio\_12003] The DIO Driver shall provide a service that writes a** 

*Description:* The DIO Driver shall provide a service that writes a data word to the

There shall be no influence to the input functionality of the port.

**6.1.1.1.1 [SRS\_Dio\_12355] Symbolic names shall be configured**

 DIO channel names DIO channel group names

 DIO port names *Rationale:* Provide human readable symbolic names for DIO channels

names:

**data word to the assigned DIO port**

*Use Case:* Write access to an entire DIO port.

assigned DIO port.

*Dependencies:* [SRS\_Dio\_12352] General read/write behavior

The operation shall be unbuffered.

<span id="page-10-0"></span>**6 Requirement Specification**

<span id="page-10-1"></span>**6.1 Functional Requirements**

**6.1.1.1 Configuration and Initialization**

<span id="page-10-2"></span>**6.1.1 DIO Driver**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.1.2 Normal Operation**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01864)

*Rationale:* Basic functionality

⌋(RS\_BRF\_01024)

properties).

⌈

⌈

⌈

12 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

The operation shall be unbuffered.

has multiple external assignments.

*Use Case:* Write access to DIO ports with multiple assignments. *Dependencies:* [SRS\_Dio\_12352] General read/write behavior

channels (specific port pins).

*Use Case:* Write access to a particular DIO channel (port pin). *Dependencies:* [SRS\_Dio\_12352] General read/write behavior

**access to single DIO channels**

*Rationale:* Efficient handling of single DIO channels.

**data word from the assigned DIO port**

assigned DIO port.

*Dependencies:* [SRS\_Dio\_12352] General read/write behavior

*Use Case:* Read access to an entire DIO port.

The operation shall be unbuffered.

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**port**

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01864)

*Rationale:* Basic functionality

⌋( RS\_BRF\_01864)

*Rationale:* Basic functionality

⌋( RS\_BRF\_01864)

⌋( RS\_BRF\_01864)

⌈

⌈

⌈

*Rationale:* Allow for simultaneous setting of a group of DIO channels of a DIO port that

**6.1.1.2.3 [SRS\_Dio\_12005] The DIO Driver shall provide a service for write** 

*Description:* The DIO Driver shall provide a service for write access to single DIO

**6.1.1.2.4 [SRS\_Dio\_12006] The DIO Driver shall provide a service for reading a** 

*Description:* The DIO Driver shall provide a service for reading a data word from the

**6.1.1.2.5 [SRS\_Dio\_12007] The DIO Driver shall provide a service for reading a** 

*Description:* The DIO Driver shall provide a service for reading a selectable number of adjoining bits from an assigned part of a DIO port.

The operation shall be unbuffered.

*Use Case:* Read access to DIO ports with multiple assignments. *Dependencies:* [SRS\_Dio\_12352] General read/write behavior

**selectable number of adjoining bits from an assigned part of a DIO** 

There shall be no influence to the output functionality of the port.

13 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

**6.1.1.2.6 [SRS\_Dio\_12008] The DIO Driver shall provide a service for reading** 

*Description:* The DIO Driver shall provide a service for reading one bit of an assigned

*Description:* The DIO Driver shall provide a service to flip (change from 1 to 0 or from 0 to

**6.1.1.2.8 [SRS\_Dio\_12352] The DIO driver shall allow reading from and writing** 

*Description:* The DIO driver shall allow reading from and writing to DIO ports, channel

groups and channels regardless of the configuration of their direction.

output register, but does not appear on the physical port pin.

If a channel configured as input is written to, the value shall be written to the

If a channel configured as output is read, the value of the real pin level is read, if supported by hardware. Otherwise, the value of the port output

Allow presetting of output values before switching the port pin to output

1) one bit of an assigned DIO channel (specific port pin) and return the level

DIO channel (specific port pin). The operation shall be unbuffered.

**6.1.1.2.7 [SRS\_Dio\_12900] The DIO Driver shall provide a service to flip**

The operation shall be unbuffered.

*Use Case:* Read & write access to a particular DIO channel to flip the level.

of the channel after flip.

*Rationale:* Efficient handling of single DIO channels.

*Dependencies:* [SRS\_Dio\_12352] General read/write behavior

**to DIO ports, channel groups and channels**

register is read.

direction.

*Rationale:* Simplify implementation of all DIO read and write services. Allow readback of output pins.

**one bit of an assigned DIO channel**

*Rationale:* Efficient handling of single DIO channels. *Use Case:* Read access to a particular DIO channel. *Dependencies:* [SRS\_Dio\_12352] General read/write behavior

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* See rationale.

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01864)

⌋( RS\_BRF\_01864)

⌋( RS\_BRF\_01864)

14 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

<span id="page-13-0"></span>**6.2 Non-Functional Requirements** 

**6.2.1.1 [SRS\_Dio\_12424] Provide atomicity of DIO access**

functions.

blocked.

actions in an atomic way: DIO ports DIO channels DIO channel groups

*Description:* All re-entrant functions of the DIO Driver shall perform the following access

*Rationale:* Avoid data integrity problems within concurrent access of DIO Driver API

*Use Case:* A specific microcontroller (or a specific compiler) does not provide atomic

access to single port pins. For that reason, the implementation has to use read-modify-write operations on the whole port. Concurrent access to pins of the same port will lead to data integrity problems if concurrent access is not

<span id="page-13-1"></span>**6.2.1 DIO Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01864)

⌈

15 of 15 Document ID 191: AUTOSAR\_SRS\_DIODriver - AUTOSAR confidential -

<span id="page-14-0"></span>**7 References**

<span id="page-14-1"></span>**7.1 Deliverables of AUTOSAR**

**[AUTOSAR\_GLOSSARY]** Glossary, AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

**[TPS\_STDT\_0078]** Software Standardization Template

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture, AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,