**Document Title** Requirements on Watchdog for

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 852

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 23

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 23

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 How to read this document](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Functional overview](#page-7-0) 8

[5 Requirements traceability](#page-8-0) 9

[6 Requirements specification](#page-11-0) 12

[7 References](#page-22-0) 23

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

[6.1 Functional requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1 Supervision functions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.2 Interface to applications](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [6.1.3 Features related to superision functions](#page-13-0) . . . . . . . . . . . . 14 [6.1.4 Features related to support for watchdogs](#page-15-0) . . . . . . . . . . . 16 [6.1.5 Supported error handling mechanisms](#page-18-0) . . . . . . . . . . . . 19 [6.2 Non functional requirements](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [6.3 Conditions of use of watchdog supervision \(requirements for user\)](#page-21-0) . . 22

[2.1 Conventions to be used](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 23

This document specifies requirements on the Watchdog Supervision of the AUTOSAR

The Watchdog Supervision is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform and it can be implemented by other platforms.

This is a draft specification to indicate the intended scope and direction of discussion to the AUTOSAR development community. This specification has seen less quality measures, less discussions among partners and may, generally, be in a less mature

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

<span id="page-3-0"></span>**1 Scope of this document**

Foundation Platform.

state.

4 of 23

<span id="page-4-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

<span id="page-4-1"></span>**2.1 Conventions to be used**

[\[1\]](#page-22-1).

5 of 23

Traceability [\[1\]](#page-22-1).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

[\[2\]](#page-22-2).

The glossary below includes acronyms and abbreviations relevant to AP\_RS\_WatchdogSupervision that are not included in the AUTOSAR Glossary

Alive Counter An independent data resource in context of a Checkpoint to track

Alive Indication An indication provided by a Checkpoint of a Supervised Entity to

Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

Checkpoint A point in the control flow of a Supervised Entity where the activity

Deadline Supervision Kind of supervision that checks if the execution time between two

Deadline Start Checkpoint A Checkpoint for which Deadline Supervision is configured and

Deadline End Checkpoint A Checkpoint for which Deadline Supervision is configured and

Expired Supervision Cycle A Supervision Cycle where the Alive Supervision has failed its

Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

Graph A set of Checkpoints connected through Transitions, where at

External Transition An External Transition is a transition between two Checkpoints,

— AUTOSAR CONFIDENTIAL —

expected amount of Alive Indications.

pervised Entities.

External Graph Graph that may involve more than one Supervised Entity.

Graph.

Failed Supervision Reference

Cycle

6 of 23

lowed amount of failed reference cycles).

signal its aliveness.

is reported.

chained.

and handle its amount of Alive Indications.

Checkpoints is within minimum/maximum time limit.

which is a starting point for a particular Deadline Supervision.

which is a ending point for a particular Deadline Supervision. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if Deadline Supervision is

two escalation steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the al-

least one of Checkpoints is an Initial Checkpoint and there is a path (through Transitions) between any two Checkpoints of the

where the Checkpoints belong to different Supervised Entities.

A Supervision Reference Cycle that ends with a detected deviation (including tolerances) between the Alive Counter and the

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

Deadline Supervision and Logical Supervision of a single Super-

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

which is updated during each supervision cycle and which is used by the Alive Supervision algorithm to perform the check against

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

the Alive Supervision to perform the check of counted Alive Indi-

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

cations (individually for each Supervised Entity).

Local Supervision Status Status that represents the current result of Alive Supervision,

Logical Supervision Kind of online supervision of software that checks if the soft-

Internal Transition An Internal Transition is a transition between two Checkpoints of

Supervised Entity A software entity which is included in the supervision. A Super-

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an

Supervision Counter An independent data resource in context of a Supervised Entity

Supervision Cycle The time period in which the cyclic Alive Supervision is per-

Supervision Mode An overall state of a microcontroller or vittual machine. Modes

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by

**Table 3.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

counted Alive Indications.

Internal Graph Graph that may not span over several Supervised Entities.

a Supervised Entity.

supervised.

Application.

formed.

power.

SE Supervised Entity.

7 of 23

vised Entity.

code).

The Watchdog Supervision is intended to supervise the application execution with respect to timing constraints (alive and deadline supervision) and with respect to the

1. Supervision of multiple individual supervised entities located on the microcon-

2. Support for parallel and concurrent execution of supervised entities and for mul-

3. Support for different modes of operation, with different behavior of software com-

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

<span id="page-7-0"></span>**4 Functional overview**

tiple instantiation.

8 of 23

ponents depending on mode.

4. Support for different hardware watchdogs.

5. Support for several error handling mechanisms.

required sequence of execution (logical supervision).

The following features are provided by the Watchdog Supervision:

troller, having independent supervision constraints.

The following table references the features specified in [\[3\]](#page-22-3) and links to the fulfillments

**Feature Description Satisfied by**

<span id="page-8-1"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software platform for deeply embedded systems

<span id="page-8-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

related systems.

<span id="page-8-0"></span>**5 Requirements traceability**

of these.

9 of 23

AUTOSAR AP Release 17-03

[\[RS\\_Watchdog\\_09028\]](#page-17-0) [\[RS\\_Watchdog\\_09125\]](#page-11-3) [\[RS\\_Watchdog\\_09159\]](#page-18-1) [\[RS\\_Watchdog\\_09163\]](#page-15-1) [\[RS\\_Watchdog\\_09169\]](#page-19-0) [\[RS\\_Watchdog\\_09222\]](#page-11-4) [\[RS\\_Watchdog\\_09226\]](#page-18-2) [\[RS\\_Watchdog\\_09235\]](#page-12-1) [\[RS\\_Watchdog\\_09237\]](#page-12-2) [\[RS\\_Watchdog\\_09240\]](#page-13-1) [\[RS\\_Watchdog\\_09241\]](#page-14-0) [\[RS\\_Watchdog\\_09242\]](#page-14-1) [\[RS\\_Watchdog\\_09243\]](#page-15-2) [\[RS\\_Watchdog\\_09244\]](#page-15-3) [\[RS\\_Watchdog\\_09245\]](#page-16-0) [\[RS\\_Watchdog\\_09246\]](#page-16-1) [\[RS\\_Watchdog\\_09247\]](#page-17-1) [\[RS\\_Watchdog\\_09248\]](#page-17-2) [\[RS\\_Watchdog\\_09249\]](#page-20-1) [\[RS\\_Watchdog\\_09250\]](#page-19-1) [\[RS\\_Watchdog\\_09251\]](#page-20-2) [\[RS\\_Watchdog\\_09252\]](#page-21-1) [\[RS\\_Watchdog\\_09253\]](#page-13-2) [\[RS\\_Watchdog\\_09254\]](#page-12-3)

[\[RS\\_Watchdog\\_09028\]](#page-17-0) [\[RS\\_Watchdog\\_09125\]](#page-11-3) [\[RS\\_Watchdog\\_09159\]](#page-18-1) [\[RS\\_Watchdog\\_09163\]](#page-15-1) [\[RS\\_Watchdog\\_09169\]](#page-19-0) [\[RS\\_Watchdog\\_09222\]](#page-11-4) [\[RS\\_Watchdog\\_09226\]](#page-18-2) [\[RS\\_Watchdog\\_09235\]](#page-12-1) [\[RS\\_Watchdog\\_09237\]](#page-12-2) [\[RS\\_Watchdog\\_09240\]](#page-13-1) [\[RS\\_Watchdog\\_09241\]](#page-14-0) [\[RS\\_Watchdog\\_09242\]](#page-14-1) [\[RS\\_Watchdog\\_09243\]](#page-15-2) [\[RS\\_Watchdog\\_09244\]](#page-15-3) [\[RS\\_Watchdog\\_09245\]](#page-16-0) [\[RS\\_Watchdog\\_09246\]](#page-16-1) [\[RS\\_Watchdog\\_09247\]](#page-17-1) [\[RS\\_Watchdog\\_09248\]](#page-17-2) [\[RS\\_Watchdog\\_09249\]](#page-20-1) [\[RS\\_Watchdog\\_09250\]](#page-19-1) [\[RS\\_Watchdog\\_09251\]](#page-20-2) [\[RS\\_Watchdog\\_09252\]](#page-21-1) [\[RS\\_Watchdog\\_09253\]](#page-13-2) [\[RS\\_Watchdog\\_09254\]](#page-12-3)

<span id="page-9-0"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-9-1"></span>**[RS\_Main\_00340]** AUTOSAR shall support the observance of timing

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

requirements

10 of 23

AUTOSAR AP Release 17-03

[\[RS\\_Watchdog\\_09028\]](#page-17-0) [\[RS\\_Watchdog\\_09125\]](#page-11-3) [\[RS\\_Watchdog\\_09159\]](#page-18-1) [\[RS\\_Watchdog\\_09163\]](#page-15-1) [\[RS\\_Watchdog\\_09169\]](#page-19-0) [\[RS\\_Watchdog\\_09222\]](#page-11-4) [\[RS\\_Watchdog\\_09226\]](#page-18-2) [\[RS\\_Watchdog\\_09235\]](#page-12-1) [\[RS\\_Watchdog\\_09237\]](#page-12-2) [\[RS\\_Watchdog\\_09240\]](#page-13-1) [\[RS\\_Watchdog\\_09241\]](#page-14-0) [\[RS\\_Watchdog\\_09242\]](#page-14-1) [\[RS\\_Watchdog\\_09243\]](#page-15-2) [\[RS\\_Watchdog\\_09244\]](#page-15-3) [\[RS\\_Watchdog\\_09245\]](#page-16-0) [\[RS\\_Watchdog\\_09246\]](#page-16-1) [\[RS\\_Watchdog\\_09247\]](#page-17-1) [\[RS\\_Watchdog\\_09248\]](#page-17-2) [\[RS\\_Watchdog\\_09249\]](#page-20-1) [\[RS\\_Watchdog\\_09250\]](#page-19-1) [\[RS\\_Watchdog\\_09251\]](#page-20-2) [\[RS\\_Watchdog\\_09252\]](#page-21-1) [\[RS\\_Watchdog\\_09253\]](#page-13-2) [\[RS\\_Watchdog\\_09254\]](#page-12-3)

[\[RS\\_Watchdog\\_09028\]](#page-17-0) [\[RS\\_Watchdog\\_09125\]](#page-11-3) [\[RS\\_Watchdog\\_09159\]](#page-18-1) [\[RS\\_Watchdog\\_09163\]](#page-15-1) [\[RS\\_Watchdog\\_09169\]](#page-19-0) [\[RS\\_Watchdog\\_09222\]](#page-11-4) [\[RS\\_Watchdog\\_09226\]](#page-18-2) [\[RS\\_Watchdog\\_09235\]](#page-12-1) [\[RS\\_Watchdog\\_09237\]](#page-12-2) [\[RS\\_Watchdog\\_09240\]](#page-13-1) [\[RS\\_Watchdog\\_09241\]](#page-14-0) [\[RS\\_Watchdog\\_09242\]](#page-14-1) [\[RS\\_Watchdog\\_09243\]](#page-15-2) [\[RS\\_Watchdog\\_09244\]](#page-15-3) [\[RS\\_Watchdog\\_09245\]](#page-16-0) [\[RS\\_Watchdog\\_09246\]](#page-16-1) [\[RS\\_Watchdog\\_09247\]](#page-17-1) [\[RS\\_Watchdog\\_09248\]](#page-17-2) [\[RS\\_Watchdog\\_09249\]](#page-20-1) [\[RS\\_Watchdog\\_09250\]](#page-19-1) [\[RS\\_Watchdog\\_09251\]](#page-20-2) [\[RS\\_Watchdog\\_09252\]](#page-21-1) [\[RS\\_Watchdog\\_09253\]](#page-13-2) [\[RS\\_Watchdog\\_09254\]](#page-12-3)

<span id="page-10-0"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

11 of 23

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

AUTOSAR AP Release 17-03

[\[RS\\_Watchdog\\_09028\]](#page-17-0) [\[RS\\_Watchdog\\_09169\]](#page-19-0) [\[RS\\_Watchdog\\_09226\]](#page-18-2) [\[RS\\_Watchdog\\_09244\]](#page-15-3) [\[RS\\_Watchdog\\_09245\]](#page-16-0) [\[RS\\_Watchdog\\_09246\]](#page-16-1) [\[RS\\_Watchdog\\_09247\]](#page-17-1) [\[RS\\_Watchdog\\_09248\]](#page-17-2) [\[RS\\_Watchdog\\_09250\]](#page-19-1) [\[RS\\_Watchdog\\_09252\]](#page-21-1)

<span id="page-11-0"></span>**6 Requirements specification**

<span id="page-11-4"></span>**[RS\_Watchdog\_09222] Watchdog supervision shall provide a logical supervision**

the one that is specified. This shall include:

branches shall be entered

is the same as specified/designed.

reached so that the join is performed

condition

Watchdog supervision shall provide a logical supervision, which means a check if the sequence of checkpoints in a supervised entity at runtime is the same as

• start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical

• end of if/else branch (merge node): exactly one of the branches shall be

• fork of the flow into concurrent execution (fork node): all concurrent

• join of the flow of concurrent execution (join node): all concurrent branches shall be reached so that the join is performed.

To detect errors in scheduling, to detect interference or residual errors in supervised software. In particular to ensure that the sequence in the execution

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

<span id="page-11-3"></span>**[RS\_Watchdog\_09125] Watchdog supervision shall provide an alive supervision**

— AUTOSAR CONFIDENTIAL —

Watchdog supervision shall provide a alive supervision, by checking if the frequency of reaching a given checkpoint in a supervised entity matches

To detect errors in scheduling, to detect interference or residual errors in supervised software. In particular, to check if a periodic function is executed

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

periodically according to specification/design.

<span id="page-11-1"></span>**6.1 Functional requirements**

<span id="page-11-2"></span>**6.1.1 Supervision functions**

*Type:* draft

*Description:*

*Rationale:*

*Supporting*

d

*Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

specified limits.

*Description:*

*Rationale:*

12 of 23

d

*Supporting*

**sion** d

*Description:*

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

*Material:* –

<span id="page-12-0"></span>**6.1.2 Interface to applications**

software.

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

*Material:* –

*Description:*

*Supporting*

13 of 23

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

<span id="page-12-1"></span>**[RS\_Watchdog\_09235] Watchdog supervision shall provide a deadline supervi-**

*Rationale:* To detect errors in scheduling, to detect interference or residual errors in

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

**pervised entities to report the currently reached checkpoint.** d

*Rationale:* This is the only way how an application can report its progress.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

**pervised entities informing them about their supervision state.** d

<span id="page-12-2"></span>**[RS\_Watchdog\_09237] Watchdog supervision shall provide an interface to su-**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

<span id="page-12-3"></span>**[RS\_Watchdog\_09254] Watchdog supervision shall provide an interface to su-**

Watchdog supervision shall provide an interface to supervised entities to report the currently reached checkpoint by a supervised entity, taking into account that a given code location can be achieved from different processes, threads or executed on different cores. The interface shall be restricted to authorized

Watchdog supervision shall provide a deadline supervision, by checking if the elapsed time between two checkpoints is within the specified min and max limits, including the detection if the second checkpoint never arrives.

supervised software. In particular, to detect timeouts or loss of deadlines.

Watchdog supervision shall provide an interface informing about supervision

specification of logical, alive or deadline supervision. • current supervision status of each supervised entity

• reason why the last error reactions were performed • upcoming microcontroller or virtual machine reset

This shall be available by notification and by polling.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

<span id="page-13-2"></span>**[RS\_Watchdog\_09253] Watchdog supervision shall support mode-dependent**

Watchdog supervision shall support supervision modes of Supervised entities,

Watchdog supervision shall support the supervision on the transition between

In init mode the init() function is supervised with its checkpoints in run mode, the run() function with other checkpoints of the same Supervised Entity is

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

- a Supervised entity has a different behavior in each supervision mode

Checkpoints belonging to the same or to different Supervision Modes.

- a Supervision mode is shared across all Supervised Entities. - Supervision mode is defined as a hierarchical state machine.

*Rationale:* In different modes, a Supervised Entity can have a different behavior, e.g. other

— AUTOSAR CONFIDENTIAL —

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

*Rationale:* Some applications need to know their health/state.

*Use Case:* Reporting of OK/Failed to supervised entities.

<span id="page-13-0"></span>**6.1.3 Features related to superision functions**

execution path, other timing.

**behavior of Supervised Entities.** d

where

supervised.

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

*Description:*

*Use Case:*

*Supporting*

14 of 23

• which supervised entity failed, i.e. which supervised entity violated its

• current global supervision status of microcontroller or virtual machine

*Type:* draft

state, including:

*Description:*

*Dependencies:* – *Applies to:* AP

*Material:* –

*Supporting*

**[RS\_Watchdog\_09240] Watchdog supervision shall support multiple occur-**

*Use Case:* Multiple occurrences of the same software component launched multiple times,

<span id="page-14-0"></span>**[RS\_Watchdog\_09241] Watchdog supervision shall support multiple instances**

*Use Case:* Parallel/concurrent execution of the same worker threads that execute the

<span id="page-14-1"></span>**[RS\_Watchdog\_09242] Watchdog supervision shall support the supervision**

*Use Case:* Activity chains across several activities, where different activities belong to one

— AUTOSAR CONFIDENTIAL —

deadline) within one supervised entity and across different supervised entities.

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

*Description:* Watchdog supervision shall support the supervision (logical, alive and

or to different POSIX processes.

Watchdog supervision shall support multiple instances of checkpoints in a supervised entity occurrence, where the number of checkpoint instances at

supervised entity occurrences at runtime.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

as separate processes.

**of checkpoints in a supervised entity occurrence.** d

runtime may be variable.

same code.

**within and across supervised entities.** d

Watchdog supervision shall support multiple occurrences of the same supervised entity. Watchdog supervision shall support a variable number of

**rences of the same supervised entity.** d

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*Supporting*

15 of 23

*Description:*

*Supporting*

*Description:*

*Supporting*

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

• preemption of supervised entities

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

**ances for detected errors and configurable delays of error reactions.** d

and configurable delays of error reactions.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

<span id="page-15-0"></span>**6.1.4 Features related to support for watchdogs**

<span id="page-15-1"></span>**[RS\_Watchdog\_09163] Watchdog supervision shall provide configurable toler-**

*Description:* Watchdog supervision shall provide configurable tolerances for detected errors

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming reset.

This section specifies requirements for support of watchdogs. A watchdog is typically a simple hardware entity that expects a simple certain information within a defined time period. It can also be realized by a more complex system, e.g. by another microcon-

**[RS\_Watchdog\_09244] Watchdog supervision shall support timeout watchdogs.**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

**concurrent and parallel execution of supervised entities** d

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

*Material:* –

*Supporting*

<span id="page-15-3"></span>troller.

16 of 23

d

protocol.

*Description:*

*Use Case:*

*Supporting*

<span id="page-15-2"></span>**[RS\_Watchdog\_09243] Watchdog supervision shall support the supervision in**

Watchdog supervision shall support the supervision in concurrent and parallel execution, executed on one or multiple cores or CPUs. It shall support:

• priorities of supervised entities, including dynamic prioritization

Preemptive scheduling (where each process gets one time slice), scheduling with priorities (e.g. for high-prio tasks), scheduling covering priority ceiling

Watchdog supervision shall support simple timeout watchdogs, i.e. watchdogs that require that a value (possibly an alternating value) is written within a

Such hardware watchdogs are broadly available. Moreover, systems exist that apply several watchdogs as a redundancy measure (with a simple timeout

watchdog and a complex question-answer watchdog).

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-16-0"></span>**[RS\_Watchdog\_09245] Watchdog supervision shall support window watchdogs.**

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-16-1"></span>**[RS\_Watchdog\_09246] Watchdog supervision shall support question-answer**

and from the current Watchdog supervision results.

serviced correctly and sends out the next question.

— AUTOSAR CONFIDENTIAL —

Watchdog supervision shall support question-answer watchdogs, i.e. where the response provided to the watchdog depends on question from the watchdog

The question-answer watchdog provides a random value as question, which is used as a seed to the Watchdog supervision. The result of the supervision - the signature - is returned to the external watchdog as answer. Only if the answer is sent in time and matches the expected response, the external watchdog is

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

*Use Case:* Window watchdogs are broadly used in automotive systems.

Watchdog supervision shall support window watchdogs, i.e. where the watchdog requires a correct value to be written within a defined min/max time

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

*Description:*

*Supporting*

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

**watchdogs.** d

*Description:*

*Use Case:*

17 of 23

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

window.

d

defined timeout value.

*Description:*

*Rationale:*

*Supporting*

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-17-1"></span>**[RS\_Watchdog\_09247] Watchdog supervision shall support modes of the hard-**

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-17-2"></span>**[RS\_Watchdog\_09248] Watchdog supervision shall support different watchdog**

Watchdog supervision shall support different watchdog realizations:

• internal hardware watchdog (in the microcontroller)

• an application on a separate microcontroller

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

*Rationale:* Different watchdog realizations already exist on the market. Each of the watchdogs has it advantages and disadvantages.

Watchdog supervision shall support hardware watchdog modes, where by hardware watchdog mode it is meant the set of defined hardware options like

*Supporting*

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

**ware watchdogs.** d

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

**realizations.** d

*Description:*

*Supporting*

*Type:* draft

*Dependencies:* – *Applies to:* AP *Use Case:* –

*Material:* –

<span id="page-17-0"></span>*[RS\\_Main\\_00435\)](#page-10-0)*

18 of 23

*Description:*

*Supporting*

*Type:* draft

current timeout value.

*Use Case:* A watchdog can provide modes like: normal, low, off, sleep.

• external hardware watchdog • separate dedicated chip (ASIC)

**[RS\_Watchdog\_09028] Watchdog supervision shall support multiple watchdogs**

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-18-1"></span>**[RS\_Watchdog\_09159] Watchdog supervision shall report supervision errors.** d

*Description:* As a possible error reaction, watchdog supervision shall report supervision

*Rationale:* Reporting of errors is needed so that they can be logged and analyzed or so

that a centralized error reaction can take place.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

<span id="page-18-2"></span>**[RS\_Watchdog\_09226] Watchdog supervision shall wrongly trigger the serviced**

*Description:* As a possible error reaction, watchdog supervision shall wrongly trigger the

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

errors, providing information on what kind of error was detected.

Reporting that a supervised entity violated its alive supervision, but still within limits. Reporting that the entire microcontroller is in such a bad state that it needs to be reset. Handling of the error reported by Watchdog supervision by

In case the internal watchdog uses the same clock as the CPU, then due to the usage of the same clock, the internal watchdog doesn't recognize the "hang-up" of a system. To achieve a higher robustness an external watchdog is used too.

*Description:* Watchdog supervision shall support multiple watchdogs, of the same or different type, with the same or different configuration. *Rationale:* There are microcontrollers including both an internal and an external watchdog for monitoring the system, as a redundancy mechanism.

d

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Use Case:*

*Supporting*

**watchdogs.** d

19 of 23

<span id="page-18-0"></span>**6.1.5 Supported error handling mechanisms**

others.

serviced watchdogs.

*Use Case:*

*Supporting*

Typical error reaction provided by hardware watchdogs is a quick reset of the

• Immediate generation of a wrong trigger/notification to the watchdog

• Generation of no answer (timeout watchdog and window watchdog)

• Immediate generation of a answer to a question (in case of a

microcontroller. A typical wrong triggering of watchdogs includes:

(timeout watchdog and window watchdog)

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-19-0"></span>**[RS\_Watchdog\_09169] Watchdog supervision shall perform microcontroller re-**

*Rationale:* Apart from wrong triggering of watchdog, this is the second main reaction that

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-19-1"></span>**[RS\_Watchdog\_09250] Watchdog supervision shall change the Supervision**

*Description:* As a possible error reaction, Watchdog supervision shall perform a change in

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

the virtual machine or microcontroller state.

*Use Case:* Reset the microcontroller as a way to recover the error.

*Use Case:* Health manager requesting machine state manager to perform the reset.

As a possible error reaction, watchdog supervision shall perform

• Clean microcontroller reset (e.g. with closing all services, closing

• Quick microcontroller reset for which the worst-case time can be

Watchdog supervision can perform to recover from the faulty system state.

question-answer watchdog)

microcontroller reset, including:

sockets)

determined

*Applies to:* AP

*Use Case:*

*Supporting*

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

*Description:*

*Supporting*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

**Mode.** d

20 of 23

**set.** d

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

<span id="page-20-2"></span>**[RS\_Watchdog\_09251] Watchdog supervision shall restart a Supervised entity.** d

*Description:* As a possible error reaction, Watchdog supervision shall restart a faulty

*Use Case:* In Adaptive Platform, watchdog manager requesting to restart the failed

<span id="page-20-1"></span>**[RS\_Watchdog\_09249] Watchdog supervision shall support building systems**

*Description:* Watchdog supervision shall support building systems with the safety integrity

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340\)](#page-9-1)*

supervised entity occurrence.

software.

<span id="page-20-0"></span>**6.2 Non functional requirements**

level up to ASIL D.

*Use Case:* Building ASIL D automotive systems.

*Supporting*

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

**being up to ASIL D.** d

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* ISO 26262

*Supporting*

21 of 23

*Supporting*

<span id="page-21-0"></span>**6.3 Conditions of use of watchdog supervision (requirements for**

<span id="page-21-1"></span>**[RS\_Watchdog\_09252] At least one watchdog used by the Watchdog supervision**

*Description:* At least one watchdog used by the Watchdog supervision shall be independent (as per ISO 26262) from the monitored microcontroller.

c*[\(RS\\_Main\\_00001,](#page-8-1) [RS\\_Main\\_00010,](#page-8-2) [RS\\_Main\\_00011,](#page-9-0) [RS\\_Main\\_00340,](#page-9-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

Typically, internal hardware watchdogs have the same time basis as the microcontroller. However, there are some ASIL D microcontrollers with an

**shall be independent from the the monitored microcontroller.** d

internal watchdog being independent.

**user)**

*Type:* draft

*Rationale:* – *Dependencies:* – *Applies to:* AP

*Material:* –

*[RS\\_Main\\_00435\)](#page-10-0)*

22 of 23

*Use Case:*

*Supporting*

<span id="page-22-0"></span>**7 References**

<span id="page-22-2"></span>[2] Glossary

23 of 23

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_AdaptiveWatchdog

<span id="page-22-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-22-3"></span>[3] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_StandardizationTemplate