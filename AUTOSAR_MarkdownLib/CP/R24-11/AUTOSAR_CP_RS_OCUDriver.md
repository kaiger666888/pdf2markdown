**Document Title** Requirements on OCU Driver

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

• Changed Document Status from Final to

• Add section 3 Requirements Tracing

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

5

1 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

**Document Identification No** 614

4

2 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

• Editorial changes

• Editorial changes

• Editorial changes

• Initial Release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-17-0) 18

[A Change history of AUTOSAR traceable items](#page-18-0) 19

[lease R24-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Requirements in R24-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Requirements in R24-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Requirements in R24-11](#page-18-4) . . . . . . . . . . . . . . . . . 19

[lease R23-11](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.2.1 Added Requirements in R23-11](#page-18-6) . . . . . . . . . . . . . . . . . 19 [A.2.2 Changed Requirements in R23-11](#page-18-7) . . . . . . . . . . . . . . . . 19 [A.2.3 Deleted Requirements in R23-11](#page-18-8) . . . . . . . . . . . . . . . . . 19

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-18-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-18-5)

4 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Configuration](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Initialization](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.3 Normal Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.4 Shutdown Operation](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Non-Functional Requirements \(Qualities\)](#page-15-1) . . . . . . . . . . . . . . . . . . 16

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements Guidelines](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies requirements on the Output Compare Unit Driver.

5 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

<span id="page-5-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-17-1)).

Traceability ([\[1\]](#page-17-1)).

specified in [6].

force of these words.

the specification.

different course.

document are to be interpreted as follows.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

• The representation of requirements in AUTOSAR documents follows the table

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

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood

6 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

• In requirements, the following specific semantics are used

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling...)

7 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

this label.

provides.)

another vendor may omit the same item.

<span id="page-6-0"></span>**2.2 Requirements Guidelines**

the following headlines (where applicable):

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

counter a comparison threshold and the action that is done

and restarts automatically to the minimum after reaching the

as a result of the comparison process.

each time the counter increases by one unit.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

Acronym Description

OCU Output Compare Unit

DMA Direct memory access

MCU Microcontroller Unit

Abbreviation Description STD Standard

MCAL Microcontroller Abstraction Layer

UNINIT Uninitialized (= not initialized)

SPAL Standard Peripheral Abstraction Layer

local glossary.

to be known.

The glossary below includes acronyms and abbreviations relevant to OCU Driver that are not included in the AUTOSAR Glossary [\[2\]](#page-17-2). Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR glossary. These must appear in a

OCU channel Represents a logical entity composed of a free running

Compare threshold. Target value that is compared with the content of the counter

As this is a document from professionals for professionals, all other terms are expected

8 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

maximum value.

Free running counter A counter that runs from a minimum to a maximum value

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the OCU Driver.

The driver provides a means to compare two values and act automatically upon com-

This specification specifies the functionality, API and the configuration of the AUTOSAR

Each OCU channel is linked to hardware OCU which belongs to the microcontroller.

The driver provides services for initialization and control of the microcontroller internal OCU peripheral. The OCU module can generate HW signals to drive external devices.

**Figure 4.1: Output Compare Channel**

The 'output' is the action that is actually done upon compare match. A software action

9 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

pare match, allowing therefore speeding up software processes.

The picture below shows the typical representation of an OCU channel.

and/or a hardware action can be performed according to the configuration.

Basic Software module Output Compare driver (OCU).

<span id="page-9-0"></span>**4.2 Functional Requirements**

channel:

Mandatory parameters

• Notification function(s)

Optional parameters

• Count direction

e.g: ADC\_chn1.

*Rationale:* To allow different usage for each channel

<span id="page-9-2"></span>**[SRS\_Ocu\_00002] The OCU driver shall support the following basic static con-**

The OCU driver shall support the following basic static configurations per

• Output signal (internal signal or port pin, if provided by hardware). The

• Hardware event(s) triggered by the channel (if supported by HW). **–** The hardware resource ID: (e.g OCU\_ADC, OCU\_DMA) **–** For each hardware resource the adequate number.

In addition, the OCU driver shall allow the configuration OCU-peripheral

default output level (value after reset) shall be available.

• Optional clock settings if supported by hardware.

10 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

specific settings if supported by hardware.

*Upstream requirements:* [RS\\_BRF\\_01888,](#page-16-1) [RS\\_BRF\\_01904,](#page-16-2) [RS\\_BRF\\_01136](#page-16-3)

• Symbolic name for channel / channel ID.

• Maximum value of the counter • count resolution/frequency

• Default value of the threshold • Assigned hardware channel.

**–** OCU\_LOW/OCU\_HIGH,

<span id="page-9-1"></span>**4.2.1 Configuration**

**figurations per channel**

d

*Description:*

*Dependencies:* –

c

<span id="page-10-2"></span>**[SRS\_Ocu\_00004] After initialization of the OCU driver, all notifications shall be**

All channels shall be stopped. (No counting running).

*Rationale:* To prevent unwanted events after initialization.

*Upstream requirements:* [RS\\_BRF\\_01096,](#page-16-4) [RS\\_BRF\\_01056](#page-16-5)

a valid initialization can be done.

(post-build) during ECU runtime.

default value defined in the configuration of the channel.

<span id="page-10-1"></span>**[SRS\_Ocu\_00005] The OCU Driver shall provide the functionality to de-initialize**

*Description:* The OCU Driver shall provide the functionality to de-initialize OCU driver.

*Use Case:* De-initialization is needed before re-initialization with a valid configuration

*Rationale:* It is necessary to reset the driver specific resources (SFRs, variables ...) before

11 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

After initialization of the OCU driver, all notifications shall be disabled.

In case a channel has an associated output pin, this pin shall be set to the

<span id="page-10-0"></span>**4.2.2 Initialization**

*Upstream requirements:* [RS\\_BRF\\_01096](#page-16-4)

–

–

**disabled**

*Description:*

*Supporting Material:*

**OCU driver**

*Dependencies:* –

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-11-0"></span>**4.2.3 Normal Operation**

d

c

d

c

*Description:*

*Rationale:*

*Dependencies:* –

*Description:*

*Dependencies:* –

**for an OCU channel during runtime**

during runtime.

• disable notification

threshold value)

notification may arise.

<span id="page-11-1"></span>**[SRS\_Ocu\_00006] The OCU driver shall provide a notification for an OCU channel**

The OCU driver shall provide a notification for an OCU channel when the current value of the counter matches the threshold. The notification should be

*Upstream requirements:* [RS\\_BRF\\_01064,](#page-16-6) [RS\\_BRF\\_01968,](#page-16-7) [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01904](#page-16-2)

• The notification function configured as non null pointer

*Rationale:* Upon comparison matches on a channel, an action must be performed. The module that will perform the action needs to be informed. *Use Case:* Upper layers perform actions synchronized to a reference, which is represented

<span id="page-11-2"></span>**[SRS\_Ocu\_00007] The OCU driver shall allow enabling /disabling notifications**

The OCU driver shall allow enabling /disabling notifications for an OCU channel

• enable notification on compare match (current value of the counter equals

Prevents from invoking unwanted notifications (interrupts) and allows selecting the exact point in the execution flow of the software when the first or next

informed to perform a task and can change the current value of the threshold

The following options shall be available for each selected channel:

*Use Case:* When the channel counter matches the defined threshold, the upper layer is

12 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

**when the current value of the counter matches the threshold**

triggered under the following conditions:

• and only if notifications are enabled

by the current value of the threshold

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01152,](#page-16-8) [RS\\_BRF\\_01904](#page-16-2)

<span id="page-12-0"></span>**[SRS\_Ocu\_00008] The OCU driver shall provide services for starting and stop-**

The OCU driver shall provide services for starting and stopping a channel.

Starting a channel means allowing the configured actions to be performed.

Stopping the channel means no more actions shall be triggered.

*Use Case:* An H-bridge is connected to the pin of a channel. The pin must start driving the

<span id="page-12-1"></span>**[SRS\_Ocu\_00009] The OCU driver shall provide a synchronous service for read-**

*Description:* The OCU driver shall provide a synchronous service for reading the value of

*Use Case:* The upper layer reads the current value of the counter and computes the

13 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

The counter value of a channel corresponds to physical information (time, pressure, angular position...) which is used by the upper layer for various

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01096,](#page-16-4) [RS\\_BRF\\_01136](#page-16-3)

*Rationale:* Allow for software to control operations individually on each channel.

bridge only when this one is ready to operate.

**ping a channel**

*Description:*

*Dependencies:* –

**ing the value of the counter**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01904](#page-16-2)

corresponding physical value.

the counter.

purposes.

d

c

d

c

*Rationale:*

*Dependencies:* –

<span id="page-13-0"></span>**[SRS\_Ocu\_00010] The OCU driver shall provide services to modify the value of**

channel. This service shall allow to write for the threshold:

*Rationale:* Provide the upper layer with a means to change dynamically the comparison threshold of a channel to adapt to the running software. *Use Case:* Update the next comparison threshold with a relative value when the counter

<span id="page-13-1"></span>**[SRS\_Ocu\_00011] The OCU driver shall provide a synchronous service to set the**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01152,](#page-16-8) [RS\\_BRF\\_01096,](#page-16-4) [RS\\_BRF\\_01888](#page-16-1)

*Description:* The OCU driver shall provide a synchronous service to set the state of the output pin attached to a channel. This service shall take as a *Rationale:* According to different phases of a system (SHUTDOWN, IDLE...) the output pin

14 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

must have a known state (LOW or HIGH) *Use Case:* Initialize the pin associated to a channel to the relevant level.

Relative value setting needs hardware support.

• or a relative value: with respect to the current counter value • or a relative value: with respect to the current threshold value.

The OCU driver shall provide services to modify the value of the threshold of a

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01152,](#page-16-8) [RS\\_BRF\\_01904](#page-16-2)

• an absolute value

rolls over.

**state of the output pin attached to a channel**

–

**the threshold of a channel**

d

*Description:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c

d

c

<span id="page-14-0"></span>**[SRS\_Ocu\_00012] The OCU driver shall provide a service to set the action that will be performed by the pin attached to a channel upon comparison match**

The OCU driver shall provide a service to preset the action that will be

performed by the pin attached to a channel upon compare match if supported

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-16-5) [RS\\_BRF\\_01152,](#page-16-8) [RS\\_BRF\\_01888](#page-16-1)

• OCU channel

*Use Case:* Generate pulses at the output pin of a channel.

by HW. This service shall take as parameters:

Possible values of the pin action shall be

• Pin action upon comparison (if supported by HW).

OCU\_HIGH, OCU\_LOW, OCU\_TOGGLE, OCU\_DISABLE. *Rationale:* The output pin of a channel must behave in accordance with the system needs.

<span id="page-14-1"></span>**[SRS\_Ocu\_00013] The OCU Driver shall allow configuring the same counter base**

This will allow using several channels in a group.

*Rationale:* Allow synchronizing different actions which have the same reference. *Use Case:* Drive synchronously a pair of switches that are part of an H-bridge.

The configuration shall provide the following parameters

15 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

The OCU Driver shall allow configuring the same counter base and timing to be

used by several channels, if this functionality is supported by hardware.

d

*Description:*

*Dependencies:* –

–

**and timing to be used by several channels**

*Upstream requirements:* [RS\\_BRF\\_01632,](#page-16-9) [RS\\_BRF\\_01904](#page-16-2)

• OCU channels to group

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

–

c

d

<span id="page-15-2"></span>**[SRS\_Ocu\_00014] All units used within the API services of the OCU driver shall**

*Description:* All units used within the API services of the OCU driver shall be of unit ticks.

shall be part of the ECU Abstraction Layer.

*Rationale:* Conversions between the physical units (of the threshold and counter) and ticks

16 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

*Upstream requirements:* [RS\\_BRF\\_02040,](#page-16-10) [RS\\_BRF\\_01904](#page-16-2)

<span id="page-15-1"></span>**4.3 Non-Functional Requirements (Qualities)**

There is no non-functional requirement for the OCU Driver.

**be of unit ticks**

*Use Case:* – *Dependencies:* –

<span id="page-15-0"></span>**4.2.4 Shutdown Operation**

d

c

None.

[\[SRS\\_Ocu\\_00005\]](#page-10-1) [\[SRS\\_Ocu\\_00006\]](#page-11-1) [\[SRS\\_Ocu\\_00007\]](#page-11-2) [\[SRS\\_Ocu\\_00008\]](#page-12-0) [\[SRS\\_Ocu\\_00009\]](#page-12-1) [\[SRS\\_Ocu\\_00010\]](#page-13-0) [\[SRS\\_Ocu\\_00011\]](#page-13-1) [\[SRS\\_Ocu\\_00012\]](#page-14-0)

[\[SRS\\_Ocu\\_00004\]](#page-10-2) [\[SRS\\_Ocu\\_00005\]](#page-10-1) [\[SRS\\_Ocu\\_00008\]](#page-12-0) [\[SRS\\_Ocu\\_00011\]](#page-13-1)

[\[SRS\\_Ocu\\_00002\]](#page-9-2) [\[SRS\\_Ocu\\_00008\]](#page-12-0)

[\[SRS\\_Ocu\\_00007\]](#page-11-2) [\[SRS\\_Ocu\\_00010\]](#page-13-0) [\[SRS\\_Ocu\\_00011\]](#page-13-1) [\[SRS\\_Ocu\\_00012\]](#page-14-0)

[\[SRS\\_Ocu\\_00002\]](#page-9-2) [\[SRS\\_Ocu\\_00011\]](#page-13-1)

[\[SRS\\_Ocu\\_00002\]](#page-9-2) [\[SRS\\_Ocu\\_00006\]](#page-11-1) [\[SRS\\_Ocu\\_00007\]](#page-11-2) [\[SRS\\_Ocu\\_00009\]](#page-12-1) [\[SRS\\_Ocu\\_00010\]](#page-13-0) [\[SRS\\_Ocu\\_00013\]](#page-14-1)

[\[SRS\\_Ocu\\_00006\]](#page-11-1)

[\[SRS\\_Ocu\\_00013\]](#page-14-1)

[\[SRS\\_Ocu\\_00012\]](#page-14-0)

[\[SRS\\_Ocu\\_00014\]](#page-15-2)

[\[SRS\\_Ocu\\_00006\]](#page-11-1)

[\[SRS\\_Ocu\\_00014\]](#page-15-2)

**Table 5.1: Requirements Tracing**

17 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

<span id="page-16-0"></span>**5 Requirements Tracing**

<span id="page-16-5"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-16-6"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-16-4"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-16-3"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-16-8"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-16-9"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

<span id="page-16-1"></span>**[RS\_BRF\_01888]** AUTOSAR microcontroller

<span id="page-16-2"></span>**[RS\_BRF\_01904]** AUTOSAR microcontroller

signals

<span id="page-16-7"></span>**[RS\_BRF\_01968]** AUTOSAR IO Hardware Abstraction

signals

<span id="page-16-10"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE shall

**Requirement Description Satisfied by**

upper layer modules

shutdown of ECUs

system start-up

hardware timers

dynamic reconfiguration

provide standardized interfaces

callback functions in order to access

configured BSW data resolved after

support data consistency of groups of

abstraction shall provide mapping of I/O signals to an output compare unit

abstraction shall provide access to

shall support edge triggered I/O

ensure data consistency

of these.

The following table references the features specified in [\[3\]](#page-17-3) and links to the fulfillments

<span id="page-17-0"></span>**6 References**

<span id="page-17-2"></span>[2] Glossary

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-17-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

18 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver

<span id="page-18-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-18-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-18-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-18-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-18-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-18-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-18-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

none

none

none

none

<span id="page-18-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-18-5"></span>**A.2 Traceable item history of this document according to AU-**

19 of 19 Document ID 614: AUTOSAR\_CP\_RS\_OCUDriver